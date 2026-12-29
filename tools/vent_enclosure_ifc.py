"""Count the reviewed IFC4 rooms that one rigid vent duct may pass through.

The duct is an untyped IfcDuctSegment with its own OregonVentEnclosure survey,
read elsewhere. Every IfcSpace in the model whose ObjectType is OccupiedRoom or
StorageRoom is a room: an untyped, undivided, user defined element space. The
manifest lists every room once, an explicit list even when empty, confirms that
inventory with spacesConfirmed and adds positionErrorUm, an absolute error in
micrometres for the position of each face of each box. No group or other link
between the duct and the rooms is required.

Every body is an exact axis-aligned rectangular extrusion, compared in world
coordinates. A room is intersected when it shares positive volume with the duct
whatever the errors, uncertain when the errors leave that open, and otherwise
clear. Only the two counts are returned.
"""

if __package__:
    from .building_ifc import require, review_context
    from .ductless_disconnect_ifc import _local
    from .exhaust_opening_ifc import _box, _plain
    from .inspection_cycle_ifc import _identified
    from .park_lot_ifc import _project
else:
    from building_ifc import require, review_context
    from ductless_disconnect_ifc import _local
    from exhaust_opening_ifc import _box, _plain
    from inspection_cycle_ifc import _identified
    from park_lot_ifc import _project


SURVEY_SET = "OregonVentEnclosure"
ROOMS = {"OccupiedRoom", "StorageRoom"}
SURVEY = {"spaces", "spacesConfirmed", "positionErrorUm"}
INVALID = (
    AttributeError,
    IndexError,
    KeyError,
    TypeError,
    RuntimeError,
    ArithmeticError,
)


def _room(space):
    """One untyped leaf space; its place in the spatial structure is free."""
    return (
        space.is_a() == "IfcSpace"
        and space.CompositionType == "ELEMENT"
        and space.PredefinedType == "USERDEFINED"
        and not space.IsTypedBy
        and not space.IsDecomposedBy
        and not space.IsNestedBy
        and not space.Nests
    )


def _inventory(duct, entry, unique):
    """Match the listed rooms to every room space in the model."""
    model = duct.file
    ids = entry["spaces"]
    require(
        isinstance(ids, list) and all(isinstance(key, str) for key in ids),
        "list the reviewed room spaces",
    )
    require(len(set(ids)) == len(ids), "list each room once")
    require(
        unique(duct)
        and duct.is_a() == "IfcDuctSegment"
        and duct.PredefinedType == "RIGIDSEGMENT"
        and _plain(duct),
        "identify a single untyped IFC4 rigid duct",
    )
    _local(duct, SURVEY_SET, unique)
    tagged = [s for s in model.by_type("IfcSpace") if s.ObjectType in ROOMS]
    require(unique(*tagged), "identify each room space")
    rooms = {space.GlobalId: space for space in tagged}
    # A room left out of the review is an incomplete survey.
    require(set(rooms) == set(ids), "list every room space in the model")
    require(all(map(_room, tagged)), "use untyped leaf user defined room spaces")
    return [rooms[key] for key in ids]


def _meets(one, two):
    """True, False or None for a shared positive volume that is left open."""
    low, high, own = one
    near, far, other = two
    overlaps = [min(b, d) - max(a, c) for a, b, c, d in zip(low, high, near, far)]
    # A gap lies between one face of each box.
    if any(overlap <= -(own + other) for overlap in overlaps):
        return False
    # An overlap is bounded by faces of either box, or by two of the same box.
    if all(overlap > 2 * max(own, other) for overlap in overlaps):
        return True
    return None


def _survey(duct, entry, trace):
    model = duct.file
    require(
        model.schema == "IFC4"
        and entry.keys() == review_context(entry).keys() | SURVEY
        and entry["spacesConfirmed"] is True,
        "confirm the complete room inventory without overrides",
    )
    extra = entry["positionErrorUm"]
    require(type(extra) is int and extra >= 0, "give a natural position error")
    rooms = _inventory(duct, entry, _identified(model))
    context, scale_mm, precision_mm = _project(model)
    scale = 1000 * scale_mm
    # Bound the 3D norm of the context precision, as for conversion.
    precision = 2000 * precision_mm

    def box(obj):
        low, high, conversion = _box(obj, context, scale)
        slack = precision + conversion
        require(
            min(b - a for a, b in zip(low, high)) > 2 * slack,
            "resolve indistinguishable box faces",
        )
        return low, high, extra + slack

    run = box(duct)
    found = {True: [], None: [], False: []}
    for room in rooms:
        found[_meets(run, box(room))].append(room.GlobalId)
    trace["intersectedRooms"] = found[True]
    trace["uncertainRooms"] = found[None]
    return {"intersectedRooms": len(found[True]), "uncertainRooms": len(found[None])}


def vent_enclosure(product, entry, trace):
    """Return how many rooms the duct certainly and possibly passes through."""
    try:
        return _survey(product, entry, trace)
    except INVALID as exc:
        raise ValueError("invalid IFC vent enclosure survey") from exc
