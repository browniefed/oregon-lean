"""Geometry of one reviewed boiler, its battery peers and a top entry opening.

Only complete, coordinated surveys of upright rectangular bodies are supported.
The manhole annotation's base is the reviewed unobstructed entry footprint.
"""

if __package__:
    from .building_ifc import box, local_box, require, review_context
    from .park_lot_ifc import _project
    from .wiring_support_ifc import _interval
else:
    from building_ifc import box, local_box, require, review_context
    from park_lot_ifc import _project
    from wiring_support_ifc import _interval


def _opening(obj, guid, body, scale, context):
    marks = [
        item
        for item in obj.file.by_type("IfcAnnotation")
        if item.ObjectType == "BoilerTopManhole"
        and item.ObjectPlacement
        and item.ObjectPlacement.is_a("IfcLocalPlacement")
        and item.ObjectPlacement.PlacementRelTo == obj.ObjectPlacement
    ]
    if guid is None and not marks:
        return None
    require(
        len(marks) == 1
        and marks[0].GlobalId == guid
        and len(obj.ObjectPlacement.PlacesObject) == 1,
        "confirm one top opening attached to this boiler's own placement",
    )
    x, y, z, w, d, _ = local_box(body, box(marks[0], scale, context))
    require(
        z == body[6] and 2 * abs(x) + w <= body[4] and 2 * abs(y) + d <= body[5],
        "place the entire entry footprint on the boiler top",
    )
    return x, y, w, d


def _groups(obj):
    return [
        rel
        for rel in obj.HasAssignments
        if rel.is_a("IfcRelAssignsToGroup")
        and rel.RelatingGroup.ObjectType == "BoilerBattery"
    ]


def boiler_bank(obj, entry, trace, boxes, record):
    """Use the main reader's complete surveyed solid set, never a selected subset."""
    require(
        boxes
        and obj.GlobalId in boxes
        and obj.file.schema == "IFC4"
        and obj.is_a("IfcBoiler")
        and set(entry) - review_context(entry).keys()
        == {"peers", "topOpening", "geometryConfirmed", "errorUm"}
        and entry["geometryConfirmed"] is True
        and type(entry["errorUm"]) is int
        and entry["errorUm"] >= 0,
        "confirm coordinated boiler geometry, obstructions and survey error",
    )
    peers = entry["peers"]
    require(
        isinstance(peers, list)
        and all(isinstance(key, str) for key in peers)
        and len(peers) == len(set(peers))
        and obj.GlobalId not in peers
        and set(peers) <= boxes.keys()
        and all(obj.file.by_guid(key).is_a("IfcBoiler") for key in peers),
        "identify each other boiler in the battery once",
    )
    require(
        record.get("inBattery") is bool(peers)
        and record.get("hasManhole") is (entry["topOpening"] is not None),
        "reconcile the reviewed battery and manhole classifications with the model",
    )
    groups = _groups(obj)
    if peers or groups:
        require(
            len(groups) == 1 and peers, "confirm the complete boiler battery assignment"
        )
        group = groups[0]
        members = group.RelatedObjects
        require(
            len(group.RelatingGroup.IsGroupedBy) == 1
            and len(members) == 1 + len(peers)
            and {member.GlobalId for member in members} == {obj.GlobalId, *peers}
            and all(
                member.is_a("IfcBoiler") and _groups(member) == groups
                for member in members
            ),
            "resolve conflicting or missing boiler assignments",
        )
        trace["battery"] = group.RelatingGroup.GlobalId
    context, scale, precision = _project(obj.file)
    body = boxes[obj.GlobalId]
    width, depth, height = body[4:]
    opening = _opening(obj, entry["topOpening"], body, scale * 1000, context)
    sides, bank, overhead = [], [], []
    for key, other in boxes.items():
        if key == obj.GlobalId:
            continue
        x, y, z, w, d, h = local_box(body, other)
        if key in peers:
            require(z == 0, "verify a common base elevation for this battery")
        if z < height and z + h > 0:
            dx = max(0, abs(x) - (w + width) / 2)
            dy = max(0, abs(y) - (d + depth) / 2)
            sides.append((dx * dx + dy * dy, key))
            if key in peers:
                bank.append(sides[-1])
        if opening and z + h > height:
            cx, cy, ow, od = opening
            if 2 * abs(x - cx) < w + ow and 2 * abs(y - cy) < d + od:
                overhead.append((max(0, z - height) ** 2, key))
    # Only report witnessed gaps. An empty search yields no positive clearance.
    result = {}
    for name, candidates in [
        ("minimumSideUm", sides),
        ("nearestBoilerUm", bank),
        ("manholeClearUm", overhead),
    ]:
        if candidates:
            squared, nearest = min(candidates)
            result[name] = _interval(squared, entry["errorUm"] + 2 * precision * 1000)
            trace[name] = {"nearest": nearest, "squaredUm": str(squared)}
    return result
