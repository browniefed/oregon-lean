"""Read the occurrence rating of an IFC4 fan serving its containing space."""

import re
from collections import Counter
from fractions import Fraction
from math import ceil, isfinite, ulp

if __package__:
    from .building_ifc import require
else:
    from building_ifc import require


PSET = "Pset_OregonFanRatings"
FLOW = "RatedFlowRate"
FLOW_OVERRIDES = {"capacitymillicfm", "flowmillicfm", "ratedflowrate"}
MILLI_CFM_PER_M3_S = 60 * 1000 / Fraction("0.3048") ** 3


def _local_space(fan, entry):
    links = fan.ContainedInStructure
    require(
        entry.get("serviceConfirmed") is True
        and len(links) == 1
        and links[0].is_a("IfcRelContainedInSpatialStructure")
        and links[0].RelatedElements.count(fan) == 1
        and not fan.ReferencedInStructures
        and not fan.Decomposes
        and not fan.Nests,
        "confirm a local fan directly contained in one space",
    )
    space = links[0].RelatingStructure
    require(
        space.is_a("IfcSpace") and entry.get("servedSpace") == space.GlobalId,
        "identify the containing IfcSpace as the reviewed served space",
    )
    for link in fan.HasAssignments:
        if link.is_a("IfcRelAssignsToGroup") and link.RelatingGroup.is_a("IfcSystem"):
            require(
                all(
                    rel.RelatedBuildings == (space,)
                    for rel in link.RelatingGroup.ServicesBuildings
                ),
                "resolve remote or shared fan service",
            )
    return space


def _flow_unit(model):
    projects = model.by_type("IfcProject")
    require(len(projects) == 1, "identify one IFC project")
    units = [
        unit
        for unit in projects[0].UnitsInContext.Units
        if getattr(unit, "UnitType", None) == "VOLUMETRICFLOWRATEUNIT"
    ]
    require(len(units) == 1, "declare one project volumetric flow rate unit")
    unit = units[0]
    require(
        unit.is_a("IfcDerivedUnit")
        and unit.UserDefinedType is None
        and len(unit.Elements) == 2
        and all(
            e.is_a("IfcDerivedUnitElement")
            and e.Unit.is_a("IfcSIUnit")
            and e.Unit.Prefix is None
            for e in unit.Elements
        )
        and {(e.Unit.UnitType, e.Unit.Name, e.Exponent) for e in unit.Elements}
        in (
            {("LENGTHUNIT", "METRE", 3), ("TIMEUNIT", "SECOND", -1)},
            {("VOLUMEUNIT", "CUBIC_METRE", 1), ("TIMEUNIT", "SECOND", -1)},
        ),
        "use project flow units of cubic metres per second",
    )
    return unit


def _properties(definition):
    """Include nested properties and quantities when looking for competing data."""
    if definition.is_a("IfcPropertySet"):
        pending = list(definition.HasProperties)
    elif definition.is_a("IfcElementQuantity"):
        pending = list(definition.Quantities)
    else:
        return
    seen = set()
    while pending:
        item = pending.pop()
        require(item.id() not in seen, "resolve repeated or circular fan properties")
        seen.add(item.id())
        yield item
        if item.is_a("IfcComplexProperty"):
            pending.extend(item.HasProperties)
        elif item.is_a("IfcPhysicalComplexQuantity"):
            pending.extend(item.HasQuantities)


def _rating(fan):
    require(not fan.IsTypedBy and not fan.IsDeclaredBy, "resolve fan type overrides")
    sets, readings = [], []
    for link in fan.IsDefinedBy:
        source = link.RelatingPropertyDefinition
        definitions = (
            source.wrappedValue
            if source.is_a("IfcPropertySetDefinitionSet")
            else (source,)
        )
        for definition in definitions:
            if (definition.Name or "").strip().casefold() == PSET.casefold():
                require(
                    link.RelatedObjects == (fan,),
                    "assign the occurrence rating to this fan alone",
                )
                sets.append(definition)
            for prop in _properties(definition):
                if prop.Name.strip().casefold() in FLOW_OVERRIDES:
                    readings.append((definition, prop))
    require(
        len(sets) == 1
        and sets[0].is_a("IfcPropertySet")
        and sets[0].Name == PSET
        and not sets[0].DefinesType
        and len(sets[0].DefinesOccurrence) == 1
        and len(readings) == 1
        and readings[0][0] == sets[0],
        "supply one occurrence Pset_OregonFanRatings and one RatedFlowRate",
    )
    prop = readings[0][1]
    require(
        prop in sets[0].HasProperties
        and prop.Name == FLOW
        and prop.is_a("IfcPropertySingleValue")
        and fan.file.get_total_inverses(prop) == 1
        and prop.Unit is None
        and prop.NominalValue.is_a("IfcVolumetricFlowRateMeasure"),
        "use a single IfcVolumetricFlowRateMeasure without a unit override",
    )
    return sets[0], prop


def fan_ratings(fan, entry, trace):
    """Return rated flow and absolute uncertainty in thousandths of a CFM."""
    try:
        require(
            fan.file.schema == "IFC4"
            and fan.is_a("IfcFan")
            and isinstance(entry, dict)
            and isinstance(trace, dict),
            "identify an IFC4 fan, review entry and trace",
        )
        error = entry.get("flowErrorMilliCfm")
        require(
            type(error) is int
            and error >= 0
            and not any(key.strip().casefold() in FLOW_OVERRIDES for key in entry),
            "supply a nonnegative integer flowErrorMilliCfm without a flow override",
        )
        space = _local_space(fan, entry)
        unit = _flow_unit(fan.file)
        definition, prop = _rating(fan)
        counts = Counter(obj.GlobalId for obj in fan.file.by_type("IfcRoot"))
        require(
            all(
                isinstance(key, str)
                and re.fullmatch(r"[0-3][0-9A-Za-z_$]{21}", key)
                and counts[key] == 1
                for key in (fan.GlobalId, space.GlobalId, definition.GlobalId)
            ),
            "identify the fan, space and rating set by unique GlobalIds",
        )
        flow = prop.NominalValue.wrappedValue
        require(
            type(flow) is float and isfinite(flow) and flow > 0,
            "verify a finite positive fan rating",
        )
        # The international foot is exactly 0.3048 m. Enclose the STEP decimal
        # to binary64 conversion as well as rounding to the nearest milli-CFM.
        exact = Fraction(flow) * MILLI_CFM_PER_M3_S
        value = round(exact)
        rounding = ceil(abs(exact - value) + Fraction(ulp(flow)) * MILLI_CFM_PER_M3_S)
        trace.update(
            servedSpace=space.GlobalId,
            flowDefinition=definition.GlobalId,
            flowPropertyStepId=prop.id(),
            flowUnitStepId=unit.id(),
            ratedFlowM3PerS=flow,
            flowErrorMilliCfm=error,
            flowRoundingMilliCfm=rounding,
        )
        return {"capacityMilliCfm": {"value": value, "error": error + rounding}}
    except (AttributeError, IndexError, TypeError, RuntimeError, OverflowError) as exc:
        raise ValueError("invalid IFC exhaust fan evidence") from exc
