"""Read reviewed gross floor area and bedroom inventory for one IFC4 building."""

import re
from collections import Counter
from fractions import Fraction
from math import ceil, isfinite, ulp

if __package__:
    from .building_ifc import named_values, occurrence_set, require, si_quantity
    from .r3_spatial import _children
else:
    from building_ifc import named_values, occurrence_set, require, si_quantity
    from r3_spatial import _children


BASE = "Qto_BuildingBaseQuantities"
MILLI_FT2_PER_M2 = 1000 / Fraction("0.3048") ** 2


def _check_sources(building, base, area):
    """Reject competing gross areas, including grouped and complex properties."""
    for link in building.IsDefinedBy:
        definition = link.RelatingPropertyDefinition
        definitions = (
            definition.wrappedValue
            if definition.is_a("IfcPropertySetDefinitionSet")
            else (definition,)
        )
        for source in definitions:
            require(
                source == base
                or (source.Name or "").strip().casefold() != BASE.casefold(),
                "resolve duplicate building base quantities",
            )
            if source.is_a("IfcElementQuantity"):
                items = list(source.Quantities)
            elif source.is_a("IfcPropertySet"):
                items = list(source.HasProperties)
            else:
                continue
            seen = set()
            while items:
                item = items.pop()
                require(
                    item.id() not in seen
                    and (
                        item.Name.strip().casefold() != "grossfloorarea"
                        or (source == base and item == area)
                    ),
                    "resolve repeated properties or competing gross areas",
                )
                seen.add(item.id())
                if item.is_a("IfcPhysicalComplexQuantity"):
                    items.extend(item.HasQuantities)
                elif item.is_a("IfcComplexProperty"):
                    items.extend(item.HasProperties)


def _floor_area(building, error, detail):
    (project,) = building.file.by_type("IfcProject")
    base = occurrence_set(building, BASE, "IfcElementQuantity")
    area = named_values(base.Quantities).get("GrossFloorArea")
    require(
        not base.DefinesType
        and len(base.DefinesOccurrence) == 1
        and base.DefinesOccurrence[0].RelatedObjects == (building,)
        and area is not None
        and area.is_a("IfcQuantityArea")
        and area.Unit is None
        and isfinite(area.AreaValue)
        and building.file.get_total_inverses(area) == 1,
        "supply one occurrence GrossFloorArea in project units for this building",
    )
    _check_sources(building, base, area)
    square_metres = si_quantity(area, project, "AREAUNIT", "SQUARE_METRE", {None: 1})
    raw = square_metres * MILLI_FT2_PER_M2
    value = round(raw)
    # Enclose STEP decoding and decimal reconstruction even at an exact midpoint.
    conversion = 2 * Fraction(ulp(area.AreaValue)) * MILLI_FT2_PER_M2
    rounding = ceil(abs(raw - value) + conversion)
    detail.update(
        areaDefinition=base.GlobalId,
        areaStep=area.id(),
        squareMetres=str(square_metres),
        areaErrorMilliFt2=error,
        areaRoundingMilliFt2=rounding,
    )
    return {"value": value, "error": error + rounding}


def _spatial_nodes(obj):
    """Walk only building → [storey →] space, with one path to each child."""
    for link in obj.file.get_inverse(obj):
        if link.is_a("IfcRelContainedInSpatialStructure") or link.is_a(
            "IfcRelReferencedInSpatialStructure"
        ):
            require(
                link.RelatingStructure == obj
                and not any(
                    item.is_a("IfcSpatialElement") for item in link.RelatedElements
                ),
                "use aggregation alone to locate rooms and storeys",
            )
    yield obj
    children = _children(obj)
    if obj.is_a("IfcSpace"):
        require(
            not children and not obj.IsTypedBy and not obj.IsDeclaredBy,
            "resolve nested rooms and room type overrides",
        )
    for child in children:
        require(
            len(child.Decomposes) == 1
            and (
                child.is_a("IfcSpace")
                or (obj.is_a("IfcBuilding") and child.is_a("IfcBuildingStorey"))
            ),
            "aggregate each room once under the building or one storey",
        )
        yield from _spatial_nodes(child)


def _bedrooms(nodes, nominated):
    require(
        isinstance(nominated, list)
        and all(isinstance(key, str) for key in nominated)
        and len(set(nominated)) == len(nominated),
        "list each reviewed bedroom once by GlobalId",
    )
    found = []
    for obj in nodes:
        if (
            obj.is_a("IfcSpace")
            and (obj.ObjectType or "").strip().casefold() == "bedroom"
        ):
            require(obj.ObjectType == "Bedroom", "classify bedrooms as Bedroom")
            found.append(obj.GlobalId)
    require(set(found) == set(nominated), "reconcile all bedrooms in this building")
    return sorted(found)


def house_inputs(building, entry, trace):
    """Return area in thousandths of a square foot and the reviewed bedroom count."""
    try:
        require(
            building.is_a("IfcBuilding")
            and building.file.schema == "IFC4"
            and not building.IsTypedBy
            and not building.IsDeclaredBy
            and len(building.Decomposes) <= 1
            and isinstance(entry, dict)
            and isinstance(trace, dict),
            "identify one IFC4 building, review entry and trace",
        )
        error = entry.get("areaErrorMilliFt2")
        require(
            entry.get("areaBasisConfirmed") is True
            and entry.get("bedroomsConfirmed") is True
            and type(error) is int
            and error >= 0
            and not {
                "areaMilliFt2",
                "bedroomCount",
                "grossFloorArea",
                "GrossFloorArea",
            }.intersection(entry),
            "confirm the area basis, survey error and bedroom inventory without overrides",
        )
        detail = {}
        area = _floor_area(building, error, detail)
        nodes = list(_spatial_nodes(building))
        counts = Counter(obj.GlobalId for obj in building.file.by_type("IfcRoot"))
        keys = [detail["areaDefinition"], *(obj.GlobalId for obj in nodes)]
        require(
            all(
                isinstance(key, str)
                and re.fullmatch(r"[0-3][0-9A-Za-z_$]{21}", key)
                and counts[key] == 1
                for key in keys
            ),
            "identify building evidence by unique GlobalIds",
        )
        bedrooms = _bedrooms(nodes, entry.get("bedrooms"))
        trace.update(detail, bedrooms=bedrooms)
        return {"areaMilliFt2": area, "bedroomCount": len(bedrooms)}
    except (AttributeError, IndexError, TypeError, RuntimeError, OverflowError) as exc:
        raise ValueError("invalid IFC house area or bedroom evidence") from exc
