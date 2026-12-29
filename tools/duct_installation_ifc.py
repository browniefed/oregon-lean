"""Measure the reviewed IFC4 supports and earth clearance of one rigid duct.

The duct is an untyped IfcDuctSegment with its own OregonDuctInstallation
survey, read elsewhere. One DuctInstallation IfcGroup holds, in a single direct
assignment, the duct, every surveyed support and at most one earth surface.
The manifest names the group, the supports (an explicit list even when empty)
and the earth surface (null for none), confirms that layout with
layoutConfirmed and adds positionErrorUm, an absolute error in micrometres for
the position of each box.

Every body is an exact axis-aligned rectangular extrusion. The duct is a
straight run along world X with its width along world Y. Each support box is
the surveyed patch where a strap or wire bears on the duct underside: it spans
the duct width, lies within the run and has its top flush with the duct bottom.
The earth box lies under the whole duct with its top at the ground surface.
The reviewer confirms those conventions, that the earth is level and that the
inventory is complete by confirming the layout. Only measurements are returned.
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


SURVEY_SET = "OregonDuctInstallation"
GROUP = "DuctInstallation"
SUPPORTS = {"DuctStrap": "strap", "DuctWire": "wire"}
EARTH = "EarthSurface"
SURVEY = {"group", "supports", "earth", "layoutConfirmed", "positionErrorUm"}
INVALID = (
    AttributeError,
    IndexError,
    KeyError,
    TypeError,
    RuntimeError,
    ArithmeticError,
)


def _links(obj):
    return [
        rel
        for rel in obj.HasAssignments
        if rel.is_a("IfcRelAssignsToGroup")
        and rel.RelatingGroup.is_a() == "IfcGroup"
        and rel.RelatingGroup.ObjectType == GROUP
    ]


def _member(obj, kind, labels, link, unique):
    """One plain user defined occurrence held by this installation alone."""
    return (
        unique(obj)
        and obj.is_a() == kind
        and obj.PredefinedType == "USERDEFINED"
        and obj.ObjectType in labels
        and _plain(obj)
        and _links(obj) == [link]
    )


def _inventory(duct, entry, unique):
    """Match the listed supports and earth to the group's one assignment."""
    model = duct.file
    ids, earth = entry["supports"], entry["earth"]
    require(
        isinstance(entry["group"], str)
        and (earth is None or isinstance(earth, str))
        and isinstance(ids, list)
        and all(isinstance(key, str) for key in ids),
        "name the group, a list of supports and the earth surface or null",
    )
    listed = [duct.GlobalId, *ids, *([] if earth is None else [earth])]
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
        "match the listed members to one direct assignment of the duct group",
    )
    require(
        unique(duct)
        and duct.is_a() == "IfcDuctSegment"
        and duct.PredefinedType == "RIGIDSEGMENT"
        and _plain(duct)
        and _links(duct) == [link],
        "identify a single untyped IFC4 rigid duct in one installation group",
    )
    _local(duct, SURVEY_SET, unique)
    require(
        all(
            _member(members[key], "IfcDiscreteAccessory", SUPPORTS, link, unique)
            for key in ids
        ),
        "reconcile each support with a duct strap or duct wire accessory",
    )
    kinds = {SUPPORTS[members[key].ObjectType] for key in ids}
    require(len(kinds) < 2, "survey straps or wires without mixing them")
    require(
        earth is None
        or _member(members[earth], "IfcBuildingElementProxy", {EARTH}, link, unique),
        "reconcile the earth with one earth surface proxy",
    )
    # A support or earth left out of every installation is an incomplete survey.
    require(
        all(
            _links(obj)
            for kind, labels in (
                ("IfcDiscreteAccessory", SUPPORTS),
                ("IfcBuildingElementProxy", {EARTH}),
            )
            for obj in model.by_type(kind)
            if obj.ObjectType in labels
        ),
        "assign every duct support and earth surface to an installation group",
    )
    return group, link, members, next(iter(kinds), "none")


def _extreme(pick, bounds):
    """A reading of the least or greatest of several bounded quantities."""
    exact, lower, upper = (pick(column) for column in zip(*bounds))
    value = round(exact)
    return {"value": value, "error": ceil(max(value - lower, upper - value))}


def _supports(run, bodies, kind):
    """Check each contact patch against the duct, then measure the supports."""
    low, high, own = run
    for near, far, other in bodies:
        allowance = own + other
        require(
            near[1] <= low[1] + allowance and far[1] >= high[1] - allowance,
            "span the duct width with each support contact",
        )
        require(
            near[0] >= low[0] - allowance and far[0] <= high[0] + allowance,
            "keep each support contact within the duct run",
        )
        require(
            abs(far[2] - low[2]) <= allowance,
            "set each support contact flush under the duct bottom",
        )
    bodies = sorted(bodies, key=lambda body: body[0][0] + body[1][0])
    facts, spans = {}, []
    for (near, far, one), (start, end, two) in zip(bodies, bodies[1:]):  # noqa: RUF007 - Python 3.9
        require(start[0] - far[0] >= one + two, "resolve overlapping supports")
        # Each centre moves by at most the bound of its own box.
        span = (start[0] + end[0] - near[0] - far[0]) / 2
        spans.append((span, span - one - two, span + one + two))
    if spans:
        facts["supportSpacingUm"] = _extreme(max, spans)
    if kind == "strap":
        # Each face moves by at most the bound, so an extent by at most twice.
        facts["strapWidthUm"] = _extreme(
            min,
            [
                (far[0] - near[0], far[0] - near[0] - 2 * own, far[0] - near[0] + 2 * own)
                for near, far, own in bodies
            ],
        )
    return facts


def _earth_gap(run, ground):
    """Rise from the earth top to the duct underside, over its whole footprint."""
    low, high, own = run
    near, far, other = ground
    allowance = own + other
    require(
        all(
            near[axis] <= low[axis] + allowance and far[axis] >= high[axis] - allowance
            for axis in (0, 1)
        ),
        "extend the earth surface under the whole duct",
    )
    rise = low[2] - far[2]
    require(rise >= -allowance, "keep the earth surface below the duct underside")
    rise = max(0, rise)
    return _extreme(min, [(rise, rise - allowance, rise + allowance)])


def _survey(duct, entry, trace):
    model = duct.file
    require(
        model.schema == "IFC4"
        and entry.keys() == review_context(entry).keys() | SURVEY
        and entry["layoutConfirmed"] is True,
        "confirm the complete duct installation layout without overrides",
    )
    extra = entry["positionErrorUm"]
    require(type(extra) is int and extra >= 0, "give a natural position error")
    group, link, members, kind = _inventory(duct, entry, _identified(model))
    context, scale_mm, precision_mm = _project(model)
    scale = 1000 * scale_mm
    # Bound the 3D norm of the context precision, as for conversion.
    precision = 2000 * precision_mm
    boxes = {}

    def box(obj):
        low, high, conversion = _box(obj, context, scale)
        slack = precision + conversion
        require(
            min(b - a for a, b in zip(low, high)) > 2 * slack,
            "resolve indistinguishable box faces",
        )
        boxes[obj.GlobalId] = [list(map(str, corner)) for corner in (low, high)]
        return low, high, extra + slack

    run = box(duct)
    result = {"supportKind": kind}
    result.update(
        _supports(run, [box(members[key]) for key in entry["supports"]], kind)
    )
    if entry["earth"] is not None:
        result["earthGapUm"] = _earth_gap(run, box(members[entry["earth"]]))
    trace["group"] = group.GlobalId
    trace["assignment"] = link.GlobalId
    trace["boxesUm"] = boxes
    return result


def duct_installation(product, entry, trace):
    """Return the support kind and the measured spacing, strap width and gap."""
    try:
        return _survey(product, entry, trace)
    except INVALID as exc:
        raise ValueError("invalid IFC duct installation survey") from exc
