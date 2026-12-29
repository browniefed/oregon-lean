"""Read one IFC4 building's gross floor area and reviewed storey count."""

import re

if __package__:
    from .building_ifc import require
    from .house_air_ifc import _floor_area, _spatial_nodes
    from .r3_spatial import _references
else:
    from building_ifc import require
    from house_air_ifc import _floor_area, _spatial_nodes
    from r3_spatial import _references


def _storeys(building, reviewed):
    """Match whole direct levels, allowing rooms below each level."""
    require(
        building.CompositionType == "ELEMENT"
        and len(building.Decomposes) <= 1
        and all(
            rel.RelatingObject.is_a("IfcProject") or rel.RelatingObject.is_a("IfcSite")
            for rel in building.Decomposes
        ),
        "identify one whole building without nested or ambiguous parents",
    )
    # An unassigned level could otherwise disappear from both inventories.
    require(
        all(
            len(level.Decomposes) == 1
            and level.Decomposes[0].RelatingObject.is_a("IfcBuilding")
            for level in building.file.by_type("IfcBuildingStorey")
        ),
        "assign each storey directly to one building",
    )
    levels = []
    for node in _spatial_nodes(building):
        if node.is_a("IfcBuildingStorey"):
            require(
                node.CompositionType == "ELEMENT",
                "aggregate only whole storeys",
            )
            levels.append(node.GlobalId)
        elif node.is_a("IfcSpace"):
            require(
                node.Decomposes[0].RelatingObject.is_a("IfcBuildingStorey"),
                "aggregate rooms under their storeys",
            )
    require(
        levels and set(levels) == _references(reviewed, "list each storey once"),
        "review every direct storey of this building",
    )
    return sorted(levels)


def simple_energy(building, entry, trace):
    """Return grossMilliFt2 as a reading and stories as a count of all levels."""
    try:
        require(
            building.is_a("IfcBuilding")
            and building.file.schema == "IFC4"
            and not building.IsTypedBy
            and not building.IsDeclaredBy
            and isinstance(entry, dict)
            and isinstance(trace, dict),
            "identify an IFC4 building, review entry and trace",
        )
        error = entry.get("areaErrorMilliFt2")
        require(
            entry.get("areaBasisConfirmed") is True
            and entry.get("storeysConfirmed") is True
            and type(error) is int
            and error >= 0,
            "confirm the area basis, survey error and complete storey inventory",
        )
        require(
            not {
                "value",
                "error",
                "readings",
                "reading",
                "grossFloorArea",
                "GrossFloorArea",
                "stories",
                "storyCount",
                "storeyCount",
            }.intersection(entry)
            and not any(
                key != "areaErrorMilliFt2"
                and key.endswith(("MilliFt2", "Mm2", "MilliR"))
                for key in entry
            ),
            "derive area and story count from IFC without supplied readings",
        )
        detail = {}
        area = _floor_area(building, error, detail)
        levels = _storeys(building, entry.get("storeys"))
        ids = [obj.GlobalId for obj in building.file.by_type("IfcRoot") if obj.GlobalId]
        require(
            len(ids) == len(set(ids))
            and all(
                isinstance(key, str) and re.fullmatch(r"[0-3][0-9A-Za-z_$]{21}", key)
                for key in (building.GlobalId, detail["areaDefinition"], *levels)
            ),
            "use unique GlobalIds and identify the building, quantity set and storeys",
        )
        trace.update(detail, storeys=levels)
        return {"grossMilliFt2": area, "stories": len(levels)}
    except (AttributeError, IndexError, TypeError, RuntimeError, OverflowError) as exc:
        raise ValueError("invalid IFC building area or storey evidence") from exc
