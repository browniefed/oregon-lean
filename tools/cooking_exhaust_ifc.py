"""Reconcile reviewed IFC4 cooking exhaust equipment over one electric cooker.

The cooker is an untyped IfcElectricAppliance with its own OregonCookingExhaust
survey, read elsewhere. One CookingExhaust IfcGroup holds, in a single direct
assignment, the cooker, at most one IfcFan naming the exhaust equipment and
every surveyed overhead surface. The manifest names the group, the equipment
(null for none) and the overhead surfaces (an explicit list even when empty),
confirms that layout with layoutConfirmed and adds positionErrorUm, an absolute
error in micrometres for the position of each box.

The roles are returned whenever that inventory reconciles. Measurements are
added for a hood or ductless hood only, and only from exact axis-aligned
rectangular extrusions. Any measurement the geometry cannot support is omitted
and explained in the trace. Width is the world X extent, which the reviewer
confirms by confirming the layout.
"""

from math import ceil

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


SURVEY_SET = "OregonCookingExhaust"
GROUP = "CookingExhaust"
SURFACE = "HoodClearanceSurface"
EQUIPMENT = {
    "Hood": "hood",
    "DuctlessHood": "ductless",
    "Downdraft": "downdraft",
    "Integral": "integral",
}
MEASURED = {"hood", "ductless"}
SURVEY = {"group", "equipment", "overhead", "layoutConfirmed", "positionErrorUm"}
INVALID = (
    AttributeError,
    IndexError,
    KeyError,
    TypeError,
    RuntimeError,
    ArithmeticError,
)


def _member(obj, kind, labels, link, unique):
    """One plain user defined occurrence held by this cooking group alone."""
    return (
        unique(obj)
        and obj.is_a() == kind
        and obj.PredefinedType == "USERDEFINED"
        and obj.ObjectType in labels
        and _plain(obj)
        and _cooking_links(obj) == [link]
    )


def _cooking_links(obj):
    return [
        rel
        for rel in obj.HasAssignments
        if rel.is_a("IfcRelAssignsToGroup")
        and rel.RelatingGroup.is_a() == "IfcGroup"
        and rel.RelatingGroup.ObjectType == GROUP
    ]


def _inventory(cooker, entry, unique):
    """Match the listed equipment and surfaces to the group's one assignment."""
    model = cooker.file
    fan, ids = entry["equipment"], entry["overhead"]
    require(
        isinstance(entry["group"], str)
        and (fan is None or isinstance(fan, str))
        and isinstance(ids, list)
        and all(isinstance(key, str) for key in ids),
        "name the group, the equipment or null and a list of overhead surfaces",
    )
    listed = [cooker.GlobalId, *([] if fan is None else [fan]), *ids]
    require(len(set(listed)) == len(listed), "list each member once")
    group = model.by_guid(entry["group"])
    (link,) = group.IsGroupedBy
    members = {obj.GlobalId: obj for obj in link.RelatedObjects}
    require(
        unique(group, link)
        and group.is_a() == "IfcGroup"
        and group.ObjectType == GROUP
        and not group.HasAssignments
        and not group.IsDecomposedBy
        and not group.Decomposes
        and not group.IsNestedBy
        and not group.Nests
        and link.is_a() == "IfcRelAssignsToGroup"
        and len(members) == len(link.RelatedObjects) == len(listed)
        and set(members) == set(listed),
        "match the listed members to one direct assignment of the cooking group",
    )
    require(
        unique(cooker)
        and cooker.is_a() == "IfcElectricAppliance"
        and cooker.PredefinedType == "ELECTRICCOOKER"
        and _plain(cooker)
        and _cooking_links(cooker) == [link],
        "identify a single untyped IFC4 electric cooker in one cooking group",
    )
    _local(cooker, SURVEY_SET, unique)
    require(
        fan is None or _member(members[fan], "IfcFan", EQUIPMENT, link, unique),
        "reconcile the equipment with one user defined IfcFan",
    )
    require(
        all(
            _member(members[key], "IfcBuildingElementProxy", {SURFACE}, link, unique)
            for key in ids
        ),
        "reconcile each overhead surface with a clearance surface proxy",
    )
    # Equipment or a surface left out of every cooking group is an incomplete survey.
    require(
        all(
            _cooking_links(obj)
            for kind, labels in (
                ("IfcFan", EQUIPMENT),
                ("IfcBuildingElementProxy", {SURFACE}),
            )
            for obj in model.by_type(kind)
            if obj.ObjectType in labels
        ),
        "assign every cooking exhaust fan and clearance surface to a cooking group",
    )
    role = "none" if fan is None else EQUIPMENT[members[fan].ObjectType]
    return group, link, members, role


def _reading(exact, allowance):
    value = round(exact)
    return {"value": value, "error": ceil(allowance + abs(exact - value))}


def _measure(cooker, hood, surfaces, extra, boxes, omitted):
    """Add each measurement the geometry supports, explaining the others."""
    facts = {}
    wanted = ["cookerWidthUm", "hoodWidthUm", "coversFootprint"]
    if surfaces:
        wanted.append("overheadGapUm")
    try:
        context, scale_mm, precision_mm = _project(cooker.file)
    except (ValueError, *INVALID) as exc:
        omitted.update(dict.fromkeys(wanted, _reason(exc)))
        return facts
    scale = 1000 * scale_mm
    # Bound the 3D norm of the context precision, as for conversion.
    precision = 2000 * precision_mm
    failed = {}

    def box(obj):
        """Corners and position bound, or None once this body is unsupported."""
        key = obj.GlobalId
        try:
            low, high, conversion = _box(obj, context, scale)
            slack = precision + conversion
            require(
                min(b - a for a, b in zip(low, high)) > 2 * slack,
                "resolve indistinguishable box faces",
            )
        except (ValueError, *INVALID) as exc:
            failed[key] = _reason(exc)
            return None
        boxes[key] = [list(map(str, corner)) for corner in (low, high)]
        return low, high, extra + slack

    def skip(name, *objects):
        keys = (obj.GlobalId for obj in objects)
        omitted[name] = next(failed[key] for key in keys if key in failed)

    base, cover = box(cooker), box(hood)
    # Each face moves by at most the bound, so an extent by at most twice.
    for name, obj, body in (
        ("cookerWidthUm", cooker, base),
        ("hoodWidthUm", hood, cover),
    ):
        if body:
            low, high, own = body
            facts[name] = _reading(high[0] - low[0], 2 * own)
        else:
            skip(name, obj)
    if base and cover:
        low, high, own = base
        near, far, other = cover
        allowance = own + other
        # Plan overhang past each cooker edge, then the rise above its top.
        margins = [
            margin
            for axis in (0, 1)
            for margin in (low[axis] - near[axis], far[axis] - high[axis])
        ]
        margins.append(near[2] - high[2])
        if all(margin >= allowance for margin in margins):
            facts["coversFootprint"] = True
        elif any(margin < -allowance for margin in margins):
            facts["coversFootprint"] = False
        else:
            omitted["coversFootprint"] = "resolve a hood edge within the position error"
    else:
        skip("coversFootprint", cooker, hood)
    if surfaces:
        bodies = [box(obj) for obj in surfaces]
        if cover and all(bodies):
            try:
                facts["overheadGapUm"] = _gap(cover, bodies)
            except ValueError as exc:
                omitted["overheadGapUm"] = _reason(exc)
        else:
            skip("overheadGapUm", hood, *surfaces)
    return facts


def _reason(exc):
    return str(exc) or type(exc).__name__


def _gap(cover, bodies):
    """Least rise from the hood top to a surface over the hood footprint."""
    low, high, own = cover
    bounds = []
    for near, far, other in bodies:
        allowance = own + other
        overlaps = [
            min(high[axis], far[axis]) - max(low[axis], near[axis]) for axis in (0, 1)
        ]
        if any(overlap < -allowance for overlap in overlaps):
            continue
        rise = near[2] - high[2]
        require(
            all(overlap > allowance for overlap in overlaps) and rise >= -allowance,
            "resolve an overhead surface beside or below the hood top",
        )
        rise = max(0, rise)
        bounds.append((rise, rise - allowance, rise + allowance))
    require(bounds, "survey an overhead surface over the hood")
    # The least gap lies between the least lower and least upper bounds.
    exact, lower, upper = (min(column) for column in zip(*bounds))
    value = round(exact)
    return {"value": value, "error": ceil(max(value - lower, upper - value))}


def _survey(cooker, entry, trace):
    model = cooker.file
    require(
        model.schema == "IFC4"
        and entry.keys() == review_context(entry).keys() | SURVEY
        and entry["layoutConfirmed"] is True,
        "confirm the complete cooking exhaust layout without overrides",
    )
    extra = entry["positionErrorUm"]
    require(type(extra) is int and extra >= 0, "give a natural position error")
    group, link, members, role = _inventory(cooker, entry, _identified(model))
    result = {"equipment": role, "overheadPresent": bool(entry["overhead"])}
    boxes, omitted = {}, {}
    if role in MEASURED:
        result.update(
            _measure(
                cooker,
                members[entry["equipment"]],
                [members[key] for key in entry["overhead"]],
                extra,
                boxes,
                omitted,
            )
        )
    trace["group"] = group.GlobalId
    trace["assignment"] = link.GlobalId
    trace["boxesUm"] = boxes
    trace["omitted"] = omitted
    return result


def cooking_exhaust(product, entry, trace):
    """Return the exhaust role, overhead presence and supported measurements."""
    try:
        return _survey(product, entry, trace)
    except INVALID as exc:
        raise ValueError("invalid IFC cooking exhaust survey") from exc
