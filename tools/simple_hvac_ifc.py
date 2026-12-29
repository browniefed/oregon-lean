"""Read the controlled zones and design supply flow of one IFC4 HVAC unit."""

import re
from collections import Counter
from fractions import Fraction
from math import ceil, isfinite, ulp

if __package__:
    from .building_ifc import require, review_context
    from .exhaust_fan_ifc import MILLI_CFM_PER_M3_S, _flow_unit, _properties
    from .r3_spatial import _references
else:
    from building_ifc import require, review_context
    from exhaust_fan_ifc import MILLI_CFM_PER_M3_S, _flow_unit, _properties
    from r3_spatial import _references


PSET = "OregonSupplyDesign"
FLOW = "DesignFlowRate"
REVIEW_KEYS = {"system", "zones", "zonesConfirmed", "flowErrorMilliCfm"}


def _systems(obj):
    return [
        link.RelatingGroup
        for link in obj.HasAssignments
        if link.is_a("IfcRelAssignsToGroup") and link.RelatingGroup.is_a("IfcSystem")
    ]


def _inventory(product, entry):
    """Reconcile all direct assignments, including inventories split across links."""
    systems = _systems(product)
    require(len(systems) == 1, "assign the supply unit to exactly one system")
    system = systems[0]
    require(
        system.is_a() == "IfcDistributionSystem"
        and system.PredefinedType in ("AIRCONDITIONING", "HEATING", "VENTILATION")
        and system.GlobalId == entry.get("system")
        and not _systems(system)
        and not system.IsDecomposedBy
        and not system.Decomposes
        and not system.IsNestedBy
        and not system.Nests,
        "identify a single direct HVAC distribution system",
    )
    members = []
    for link in system.IsGroupedBy:
        require(
            link.is_a() == "IfcRelAssignsToGroup" and link.RelatedObjects,
            "use explicit unweighted system assignments",
        )
        members.extend(link.RelatedObjects)
    require(
        members.count(product) == 1 and len(members) == len(set(members)),
        "assign the equipment and each system member exactly once",
    )
    zones = []
    for obj in members:
        if obj.is_a("IfcZone"):
            require(
                _systems(obj) == [system]
                and not obj.Decomposes
                and not obj.IsDecomposedBy
                and not obj.Nests
                and not obj.IsNestedBy
                and all(
                    member.is_a("IfcSpace")
                    for link in obj.IsGroupedBy
                    for member in link.RelatedObjects
                ),
                "resolve shared or nested controlled zones",
            )
            zones.append(obj.GlobalId)
        else:
            require(
                obj == product
                or (
                    obj.is_a("IfcDistributionElement")
                    and not obj.is_a("IfcUnitaryEquipment")
                ),
                "use one supply unit and explicit IfcZone objects",
            )
    require(
        zones and set(zones) == _references(entry.get("zones"), "list each zone once"),
        "review every controlled zone of the system",
    )
    return system.GlobalId, sorted(zones)


def _design_flow(product):
    """Reject competing readings even in grouped sets or nested quantities."""
    sets, readings = [], []
    for link in product.IsDefinedBy:
        source = link.RelatingPropertyDefinition
        definitions = (
            source.wrappedValue
            if source.is_a("IfcPropertySetDefinitionSet")
            else (source,)
        )
        for definition in definitions:
            if (definition.Name or "").strip().casefold() == PSET.casefold():
                require(
                    link.RelatedObjects == (product,),
                    "assign OregonSupplyDesign to this unit alone",
                )
                sets.append(definition)
            for prop in _properties(definition):
                name = prop.Name.strip().casefold()
                require(
                    name not in ("zonecount", "designflowm3pers")
                    and not name.endswith(("millicfm", "millicfmerror")),
                    "derive zone count and design flow without supplied readings",
                )
                if name == FLOW.casefold():
                    readings.append((definition, prop))
    require(
        len(sets) == 1
        and sets[0].is_a("IfcPropertySet")
        and sets[0].Name == PSET
        and not sets[0].DefinesType
        and len(sets[0].DefinesOccurrence) == 1
        and len(readings) == 1
        and readings[0][0] == sets[0],
        "supply one occurrence OregonSupplyDesign and one DesignFlowRate",
    )
    prop = readings[0][1]
    require(
        sets[0].HasProperties == (prop,)
        and prop.Name == FLOW
        and prop.is_a("IfcPropertySingleValue")
        and product.file.get_total_inverses(prop) == 1
        and prop.Unit is None
        and prop.NominalValue.is_a("IfcVolumetricFlowRateMeasure"),
        "use a dedicated design flow measure in project units",
    )
    return sets[0], prop


def simple_hvac(product, entry, trace):
    """Derive zoneCount and a designMilliCfm reading for the reviewed system."""
    try:
        require(
            product.file.schema == "IFC4"
            and product.is_a("IfcUnitaryEquipment")
            and product.PredefinedType in ("ROOFTOPUNIT", "AIRHANDLER")
            and not product.IsTypedBy
            and not product.IsDeclaredBy
            and isinstance(entry, dict)
            and isinstance(trace, dict),
            "identify an IFC4 rooftop unit or air handler occurrence, review and trace",
        )
        error = entry.get("flowErrorMilliCfm")
        require(
            entry.get("zonesConfirmed") is True
            and type(error) is int
            and error >= 0
            and set(entry) - review_context(entry).keys() == REVIEW_KEYS,
            "confirm the zone inventory and supply only a nonnegative integer flow error",
        )
        system, zones = _inventory(product, entry)
        unit = _flow_unit(product.file)
        definition, prop = _design_flow(product)
        counts = Counter(obj.GlobalId for obj in product.file.by_type("IfcRoot"))
        require(
            all(
                isinstance(key, str)
                and re.fullmatch(r"[0-3][0-9A-Za-z_$]{21}", key)
                and counts[key] == 1
                for key in (product.GlobalId, system, *zones, definition.GlobalId)
            ),
            "identify the unit, system, zones and design set by unique GlobalIds",
        )
        flow = prop.NominalValue.wrappedValue
        require(
            type(flow) is float and isfinite(flow) and flow > 0,
            "verify a finite positive design supply flow",
        )
        # Bound both STEP decimal parsing and rounding to whole milli-CFM.
        exact = Fraction(flow) * MILLI_CFM_PER_M3_S
        value = round(exact)
        rounding = ceil(abs(exact - value) + Fraction(ulp(flow)) * MILLI_CFM_PER_M3_S)
        trace.update(
            system=system,
            zones=zones,
            flowDefinition=definition.GlobalId,
            flowPropertyStepId=prop.id(),
            flowUnitStepId=unit.id(),
            designFlowM3PerS=flow,
            flowErrorMilliCfm=error,
            flowRoundingMilliCfm=rounding,
        )
        return {
            "zoneCount": len(zones),
            "designMilliCfm": {"value": value, "error": error + rounding},
        }
    except (AttributeError, IndexError, TypeError, RuntimeError, OverflowError) as exc:
        raise ValueError("invalid IFC HVAC system or supply flow evidence") from exc
