"""Match a power outlet to a surveyed room using its actual IFC containment."""

if __package__:
    from .building_ifc import inspection_record, require, review_context
    from .ductless_disconnect_ifc import _local
    from .inspection_cycle_ifc import _identified
else:
    from building_ifc import inspection_record, require, review_context
    from ductless_disconnect_ifc import _local
    from inspection_cycle_ifc import _identified


def outlet_product(obj, entry, trace):
    model = obj.file
    unique = _identified(model)
    require(
        model.schema == "IFC4"
        and entry.keys() == review_context(entry).keys() | {"space"}
        and obj.PredefinedType == "POWEROUTLET"
        and not obj.IsTypedBy
        and not obj.Nests
        and not obj.Decomposes
        and not obj.ReferencedInStructures,
        "identify a directly contained power outlet",
    )
    (rel,) = obj.ContainedInStructure
    room = rel.RelatingStructure
    require(
        unique(obj, room, rel)
        and room.is_a("IfcSpace")
        and room.GlobalId == entry["space"]
        and rel.RelatedElements.count(obj) == 1
        and not room.IsTypedBy,
        "match the reviewed room to the outlet location",
    )
    _local(obj, "OregonOutletProduct", unique)
    _local(room, "OregonOutletLocation", unique)
    values, _ = inspection_record(
        room,
        "OregonOutletLocation",
        entry["recordRef"],
        {
            "Occupancy": "IfcLabel",
            "OccupancyApproved": "IfcBoolean",
            "CommonAreaScopeConfirmed": "IfcBoolean",
            "WeatherScope": "IfcLabel",
            "PublicAccess": "IfcBoolean",
            "CommonArea": "IfcBoolean",
        },
        trace.setdefault("room", {}),
    )
    trace["space"] = room.GlobalId
    return values
