"""Read one IFC4 building cavity and the floors feeding its reviewed air path."""

if __package__:
    from .building_ifc import require, review_context
    from .ductless_disconnect_ifc import _local
    from .inspection_cycle_ifc import _identified
    from .return_air_ifc import _assignment, _links
else:
    from building_ifc import require, review_context
    from ductless_disconnect_ifc import _local
    from inspection_cycle_ifc import _identified
    from return_air_ifc import _assignment, _links

ROLES = {
    "StudCavity": "stud",
    "SolidFloorJoistCavity": "joist",
    "Crawlspace": "crawl",
    "OtherBuildingCavity": "other",
}


def _direct_storey(space, unique):
    (link,) = space.Decomposes
    storey = link.RelatingObject
    require(
        space.is_a() == "IfcSpace"
        and space.CompositionType == "ELEMENT"
        and not space.IsTypedBy
        and not space.IsDecomposedBy
        and not space.Nests
        and not space.IsNestedBy
        and link.is_a() == "IfcRelAggregates"
        and storey.is_a() == "IfcBuildingStorey"
        and storey.CompositionType == "ELEMENT"
        and unique(space, link, storey),
        "use leaf spaces assigned directly to individual building storeys",
    )
    (parent,) = storey.Decomposes
    building = parent.RelatingObject
    require(
        parent.is_a() == "IfcRelAggregates"
        and building.is_a() == "IfcBuilding"
        and unique(parent, building),
        "verify the building that owns the source storey",
    )
    return storey, building


def cavity_air(space, entry, service, trace):
    model = space.file
    unique = _identified(model)
    require(
        model.schema == "IFC4"
        and space.PredefinedType == "USERDEFINED"
        and space.ObjectType in ROLES
        and entry.keys()
        == review_context(entry).keys() | {"sources", "sourcesConfirmed"}
        and entry["sourcesConfirmed"] is True,
        "identify the cavity and confirm the source room inventory",
    )
    _local(space, "OregonCavityAir", unique)
    _, building = _direct_storey(space, unique)
    sources = entry["sources"]
    require(
        isinstance(sources, list)
        and all(isinstance(gid, str) for gid in sources)
        and len({space.GlobalId, *sources}) == len(sources) + 1
        and (service != "none" or not sources),
        "list each distinct source room once and verify the air service",
    )
    (link,) = _links(space, "CavitySources")
    group = link.RelatingGroup
    members = {obj.GlobalId: obj for obj in link.RelatedObjects}
    require(
        _assignment(group, "IfcGroup", "CavitySources", unique) == link
        and set(members) == {space.GlobalId, *sources},
        "match the listed rooms to the cavity source group",
    )
    floors = {}
    for gid in sources:
        room = members[gid]
        floor, owner = _direct_storey(room, unique)
        require(
            owner == building and room.ObjectType not in ROLES,
            "verify a source room in this building",
        )
        floors[gid] = floor.GlobalId
    trace.update(sourceGroup=group.GlobalId, sourceStoreys=floors)
    return {"role": ROLES[space.ObjectType], "sourceLevels": len(set(floors.values()))}
