"""Reviewed IFC4 spatial inventory of one building's levels and R-3 dwellings.

Reads only the aggregation tree below one IfcBuilding and compares it with the
reviewer's record. It counts the levels the reviewer identified as above grade
and returns the dwelling spaces; it never infers grade from elevation, applies no
code thresholds and opens no files.
"""

DWELLING = "R3Dwelling"


def require(test, message):
    if not test:
        raise ValueError(message)


def _is(obj, kind):
    try:
        return bool(obj.is_a(kind))
    except (AttributeError, RuntimeError, TypeError):
        return False


def _children(parent):
    """Direct aggregated children; any other decomposition of the parent is rejected."""
    require(
        not parent.IsNestedBy and not parent.Nests,
        "resolve nested spatial decomposition",
    )
    found = []
    for rel in parent.IsDecomposedBy:
        require(
            rel.is_a("IfcRelAggregates"), "expected aggregated spatial decomposition"
        )
        found.extend(rel.RelatedObjects)
    require(
        len({child.id() for child in found}) == len(found),
        "resolve repeated spatial decomposition",
    )
    return found


def _element(obj, kind, message):
    require(_is(obj, kind) and obj.CompositionType == "ELEMENT", message)
    require(len(obj.Decomposes) == 1, "resolve ambiguous spatial decomposition")


def _uncontained(host):
    """Spaces belong in the aggregation tree, so a contained space is a second story."""
    for rel in host.ContainsElements:
        require(
            not any(_is(item, "IfcSpatialElement") for item in rel.RelatedElements),
            "resolve spaces contained outside the aggregation tree",
        )


def _guids(objects, message):
    guids = [obj.GlobalId for obj in objects]
    require(
        all(isinstance(g, str) and g and g == g.strip() for g in guids)
        and len(set(guids)) == len(guids),
        message,
    )
    return guids


def _dwelling(space):
    kind = space.ObjectType
    exact = kind == DWELLING
    loose = isinstance(kind, str) and kind.strip().casefold() == DWELLING.casefold()
    require(
        exact == loose and (not exact or space.PredefinedType == "USERDEFINED"),
        "classify each dwelling as a USERDEFINED R3Dwelling space",
    )
    return exact


def _references(value, message):
    require(
        type(value) is list
        and all(isinstance(ref, str) and ref for ref in value)
        and len(set(value)) == len(value),
        message,
    )
    return set(value)


def inventory(building, entry, trace):
    """Return (stories above grade, dwelling IfcSpaces sorted by GlobalId).

    `entry` is the reviewer's record: `stories` lists every level GlobalId,
    `aboveGrade` the reviewed subset, `units` maps each dwelling GlobalId to its
    private record reference, and `storiesConfirmed` and `unitsConfirmed` are True.
    Other keys belong to the caller. Raises ValueError on anything else.
    """
    require(isinstance(trace, dict), "expected a trace record")
    require(isinstance(entry, dict), "expected a reviewed spatial inventory")
    require(
        _is(building, "IfcBuilding")
        and getattr(getattr(building, "file", None), "schema", None) == "IFC4",
        "expected an IFC4 building",
    )
    require(
        building.CompositionType == "ELEMENT" and len(building.Decomposes) <= 1,
        "resolve ambiguous building decomposition",
    )
    for rel in building.Decomposes:
        parent = rel.RelatingObject
        require(
            _is(parent, "IfcSite") or _is(parent, "IfcProject"),
            "resolve nested building decomposition",
        )

    storeys = _children(building)
    require(storeys, "aggregate the building's levels")
    spaces = []
    for storey in storeys:
        _element(
            storey, "IfcBuildingStorey", "expected only whole levels in the building"
        )
        rooms = _children(storey)
        for room in rooms:
            _element(room, "IfcSpace", "expected only whole spaces in each level")
            require(not _children(room), "resolve nested spaces")
            _uncontained(room)
        _uncontained(storey)
        spaces.extend((room, storey) for room in rooms)
    _uncontained(building)

    levels = _guids(storeys, "expected distinct level identifiers")
    homes = {room.id(): (room, storey) for room, storey in spaces if _dwelling(room)}
    units = [room for room, _ in homes.values()]
    ids = _guids(units, "expected distinct dwelling identifiers")
    units.sort(key=lambda unit: unit.GlobalId)
    require(ids, "identify the reviewed dwellings")

    require(entry.get("storiesConfirmed") is True, "confirm the reviewed levels")
    require(
        _references(entry.get("stories"), "list each level once") == set(levels),
        "account for every level of the building",
    )
    above = _references(entry.get("aboveGrade"), "list each above-grade level once")
    require(above <= set(levels), "identify above-grade levels among the listed levels")

    require(entry.get("unitsConfirmed") is True, "confirm the reviewed dwellings")
    records = entry.get("units")
    require(
        isinstance(records, dict)
        and all(isinstance(guid, str) and guid for guid in records),
        "expected dwelling records by identifier",
    )
    require(records.keys() == set(ids), "account for every dwelling exactly once")
    refs = list(records.values())
    require(
        all(isinstance(ref, str) and ref.strip() for ref in refs)
        and len(set(refs)) == len(refs),
        "give each dwelling its own record reference",
    )

    trace["stories"] = sorted(levels)
    trace["aboveGrade"] = sorted(above)
    trace["units"] = {
        unit.GlobalId: {
            "step": unit.id(),
            "storey": homes[unit.id()][1].GlobalId,
            "recordRef": records[unit.GlobalId],
        }
        for unit in units
    }
    trace["otherSpaces"] = sorted(
        room.GlobalId for room, _ in spaces if room.id() not in homes
    )
    return len(above), units
