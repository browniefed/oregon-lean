"""Read gross area and all interior fixture inputs for one reviewed IFC4 building."""

import re
from fractions import Fraction
from math import ceil, isfinite, ulp

if __package__:
    from .building_ifc import require, review_context
    from .exhaust_fan_ifc import _properties
    from .house_air_ifc import _floor_area, _spatial_nodes
    from .r3_spatial import _references
else:
    from building_ifc import require, review_context
    from exhaust_fan_ifc import _properties
    from house_air_ifc import _floor_area, _spatial_nodes
    from r3_spatial import _references


PSET = "OregonLightingInput"
CONFIRMATIONS = {
    "areaBasisConfirmed",
    "singleInteriorUseConfirmed",
    "noGarageOrExteriorConfirmed",
    "fixturesConfirmed",
}
ERRORS = {"areaErrorMilliFt2", "inputErrorMilliW"}
SUPPLIED_TOTALS = {
    "fixturecount",
    "areamm2",
    "grossmillift2",
    "areamillift2",
    "inputmilliw",
    "inputw",
    "totalinputpower",
}


def _watts(model):
    (project,) = model.by_type("IfcProject")
    (unit,) = [
        u
        for u in project.UnitsInContext.Units
        if getattr(u, "UnitType", None) == "POWERUNIT"
    ]
    require(
        unit.is_a("IfcSIUnit") and unit.Name == "WATT" and unit.Prefix is None,
        "declare project input power in watts",
    )
    return unit


def _input_property(obj, exterior=False):
    """Find the sole occurrence input, including checks for indirect overrides."""
    fixture = obj.is_a("IfcLightFixture")
    sets, readings = [], []
    for link in obj.IsDefinedBy:
        source = link.RelatingPropertyDefinition
        definitions = (
            source.wrappedValue
            if source.is_a("IfcPropertySetDefinitionSet")
            else (source,)
        )
        for definition in definitions:
            if (definition.Name or "").strip().casefold() == PSET.casefold():
                require(
                    fixture and link.RelatedObjects == (obj,),
                    "assign OregonLightingInput to one fixture alone",
                )
                sets.append(definition)
            for prop in _properties(definition):
                name = prop.Name.strip().casefold()
                require(
                    name not in SUPPLIED_TOTALS,
                    "derive gross area, fixture count and input without supplied totals",
                )
                if name in {"isexternal", "exterior"} and (
                    fixture or obj.is_a("IfcSpace")
                ):
                    require(
                        prop.is_a("IfcPropertySingleValue")
                        and prop.NominalValue.is_a("IfcBoolean")
                        and prop.NominalValue.wrappedValue is exterior,
                        "resolve inconsistent interior or exterior lighting designations",
                    )
                if name == "inputpower":
                    readings.append((definition, prop))
                elif fixture:
                    value = getattr(prop, "NominalValue", None)
                    require(
                        name not in {"input", "activepower", "ratedpower", "wattage"}
                        and (value is None or not value.is_a("IfcPowerMeasure")),
                        "resolve competing fixture power readings",
                    )
    if not fixture:
        require(not readings, "supply input power on fixtures alone")
        return
    require(
        len(sets) == 1
        and sets[0].is_a("IfcPropertySet")
        and sets[0].Name == PSET
        and not sets[0].DefinesType
        and len(sets[0].DefinesOccurrence) == 1
        and len(readings) == 1
        and readings[0][0] == sets[0],
        "supply one OregonLightingInput and one InputPower per fixture",
    )
    definition, prop = readings[0]
    require(
        definition.HasProperties == (prop,)
        and prop.Name == "InputPower"
        and prop.is_a("IfcPropertySingleValue")
        and obj.file.get_total_inverses(prop) == 1
        and prop.Unit is None
        and prop.NominalValue.is_a("IfcPowerMeasure"),
        "use a dedicated occurrence IfcPowerMeasure in project watts",
    )
    return definition, prop


def _spaces(building):
    """Require every storey and space to belong to this building's direct tree."""
    model = building.file
    require(
        tuple(model.by_type("IfcBuilding")) == (building,)
        and len(building.Decomposes) <= 1
        and all(
            rel.RelatingObject.is_a("IfcSite") or rel.RelatingObject.is_a("IfcProject")
            for rel in building.Decomposes
        ),
        "identify one building with an unambiguous parent",
    )
    nodes = set(_spatial_nodes(building))
    spaces = set(model.by_type("IfcSpace"))
    require(
        nodes == {building, *model.by_type("IfcBuildingStorey"), *spaces}
        and all(node.CompositionType == "ELEMENT" for node in nodes)
        and all(
            space.Decomposes[0].RelatingObject.is_a("IfcBuildingStorey")
            and space.PredefinedType == "INTERNAL"
            and (space.ObjectType or "").strip().casefold()
            not in {"garage", "parking", "parking garage"}
            for space in spaces
        ),
        "aggregate all interior spaces directly under whole building storeys",
    )
    for node in nodes:
        _input_property(node)
    return spaces


def _fixture(light, spaces, exterior=False):
    links = light.ContainedInStructure
    require(
        len(links) == 1
        and links[0].RelatedElements.count(light) == 1
        and links[0].RelatingStructure in spaces
        and not light.ReferencedInStructures
        and not light.Decomposes
        and not light.Nests
        and not light.IsTypedBy
        and not light.IsDeclaredBy,
        "locate each untyped fixture directly in exactly one surveyed space",
    )
    definition, prop = _input_property(light, exterior)
    watts = prop.NominalValue.wrappedValue
    require(
        type(watts) is float and isfinite(watts) and watts > 0,
        "verify positive finite active input power for every fixture",
    )
    return {
        "space": links[0].RelatingStructure.GlobalId,
        "inputDefinition": definition.GlobalId,
        "inputPropertyStepId": prop.id(),
        "inputW": watts,
    }


def simple_lighting(building, entry, trace):
    """Sum project watts once, with a reviewed absolute error for the whole sum."""
    try:
        require(
            building.is_a("IfcBuilding")
            and building.file.schema == "IFC4"
            and not building.IsTypedBy
            and not building.IsDeclaredBy
            and isinstance(entry, dict)
            and isinstance(trace, dict),
            "identify an untyped IFC4 building, review entry and trace",
        )
        require(
            set(entry) - review_context(entry).keys()
            == CONFIRMATIONS | ERRORS | {"fixtures"}
            and all(entry[key] is True for key in CONFIRMATIONS)
            and all(type(entry[key]) is int and entry[key] >= 0 for key in ERRORS),
            "confirm the area basis, single interior use, no garage or exterior lights, "
            "complete fixture inventory and nonnegative integer errors without overrides",
        )
        model = building.file
        ids = [root.GlobalId for root in model.by_type("IfcRoot")]
        require(
            len(ids) == len(set(ids))
            and all(
                isinstance(key, str) and re.fullmatch(r"[0-3][0-9A-Za-z_$]{21}", key)
                for key in ids
            ),
            "use unique IFC GlobalIds for the lighting evidence",
        )
        detail = {}
        area = _floor_area(building, entry["areaErrorMilliFt2"], detail)
        spaces = _spaces(building)
        lights = model.by_type("IfcLightFixture")
        total = lighting_total(model, lights, spaces, entry, detail)
        trace.update(detail)
        return {"grossMilliFt2": area, **total}
    except (AttributeError, IndexError, TypeError, RuntimeError, OverflowError) as exc:
        raise ValueError("invalid IFC lighting inventory or input evidence") from exc


def lighting_total(model, lights, spaces, entry, trace, *, exterior=False):
    """Bound aggregate input for the nominated spatial inventory."""
    unit = _watts(model)
    require(
        lights
        and {light.GlobalId for light in lights}
        == _references(entry["fixtures"], "list each fixture once"),
        "review all light fixtures in the reviewed inventory",
    )
    fixtures = {}
    exact = conversion = Fraction(0)
    for light in sorted(lights, key=lambda obj: obj.GlobalId):
        record = _fixture(light, spaces, exterior)
        fixtures[light.GlobalId] = record
        watts = record["inputW"]
        exact += Fraction(watts) * 1000
        conversion += Fraction(ulp(watts)) * 1000
    # Bound STEP decoding for each input, then round only the total to mW.
    value = round(exact)
    rounding = ceil(abs(exact - value) + conversion)
    error = entry["inputErrorMilliW"]
    trace.update(
        fixtures=fixtures,
        inputUnitStepId=unit.id(),
        inputErrorMilliW=error,
        inputRoundingMilliW=rounding,
    )
    return {
        "inputMilliW": {"value": value, "error": error + rounding},
        "fixtureCount": len(fixtures),
    }
