"""Measure the reviewed IFC4 plan envelopes of one building PV array and roof.

Evidence only. No rule is applied, no verdict is drawn, and nothing here
assumes the array leaves any pathway, setback or clear roof at all.

The subject is one untyped IFC4 IfcSolarDevice (SOLARPANEL) with its own
individual OregonPvPath property set, read elsewhere. It must belong directly
and exclusively via a single unweighted IfcRelAssignsToGroup to one standalone
plain IfcGroup with ObjectType PvPath. That assignment is the only one of the
group and holds exactly the panel and two untyped IfcBuildingElementProxy
occurrences (USERDEFINED), each assigned to no other group, with ObjectType:

- ArrayPlan -> arrayXUm, arrayYUm
- RoofPlan  -> roofXUm, roofYUm

Both are rectangular plan envelopes supplied by the reviewer on the same axes:
ArrayPlan bounds the whole photovoltaic footprint of a building with a single
array, RoofPlan bounds the total roof projection. Neither is derived here from
any modelled panel, slab or roof.

Each envelope has one exact rectangular Body extrusion in the project context,
placed by signed permutations of the axes and swept along the world vertical,
so it is an axis-aligned box whose plan is a rectangle on the world X and Y
axes. X and Y are the extents of that rectangle along world X and world Y,
whatever the placement or profile turn, and must be whole micrometres. The
array rectangle must lie within the roof rectangle; touching edges are allowed
and nothing is said about how far inside it lies.

The manifest entry carries the review context plus exactly ``group``,
``arrayPlan`` and ``roofPlan`` (GlobalIds), ``plansConfirmed`` set to True and
``dimensionErrorUm``, a natural bound in micrometres on the distance from each
reported dimension to the truth, which is returned unchanged as each error.
"""

from fractions import Fraction

if __package__:
    from .building_ifc import require, review_context
    from .ductless_disconnect_ifc import _local
    from .exhaust_opening_ifc import _box
    from .inspection_cycle_ifc import _identified
    from .park_lot_ifc import _project
    from .solar_loop_ifc import _component, _groups, _named
else:
    from building_ifc import require, review_context
    from ductless_disconnect_ifc import _local
    from exhaust_opening_ifc import _box
    from inspection_cycle_ifc import _identified
    from park_lot_ifc import _project
    from solar_loop_ifc import _component, _groups, _named


SURVEY_SET = "OregonPvPath"
GROUP = "PvPath"
PLANS = {"ArrayPlan": "array", "RoofPlan": "roof"}
SURVEY = {"group", "arrayPlan", "roofPlan", "plansConfirmed", "dimensionErrorUm"}
INVALID = (
    AttributeError,
    IndexError,
    KeyError,
    TypeError,
    RuntimeError,
    ArithmeticError,
)


def _plan(plan, context, scale_mm, precision_mm):
    """World corners of one vertically swept envelope, exactly, in µm."""
    scale = 1000 * scale_mm
    low, high, conversion = _box(plan, context, scale)
    slack = 2000 * precision_mm + conversion
    extents = [b - a for a, b in zip(low, high)]
    require(
        min(extents) > 2 * slack,
        "resolve indistinguishable envelope faces",
    )
    (solid,) = plan.Representation.Representations[0].Items
    require(
        extents[2] == Fraction(str(solid.Depth)) * scale,
        "sweep each plan envelope along the world vertical",
    )
    require(
        all(n.denominator == 1 for n in extents[:2]),
        "give each plan dimension in whole micrometres",
    )
    return low, high


def _survey(product, entry, trace):
    model = product.file
    require(
        model.schema == "IFC4"
        and isinstance(entry, dict)
        and isinstance(trace, dict)
        and entry.keys() == review_context(entry).keys() | SURVEY
        and entry["plansConfirmed"] is True
        and all(
            isinstance(entry[key], str) for key in ("group", "arrayPlan", "roofPlan")
        )
        and type(entry["dimensionErrorUm"]) is int
        and entry["dimensionErrorUm"] >= 0,
        "confirm the plan envelopes and give a natural dimension error",
    )
    unique = _identified(model)
    require(
        _component(product, "IfcSolarDevice", "SOLARPANEL", unique),
        "identify one untyped IFC4 solar panel",
    )
    _local(product, SURVEY_SET, unique)
    links = _groups(product)
    require(
        len(links) == 1,
        "assign the panel exclusively to one PV path group",
    )
    link = links[0]
    group = link.RelatingGroup
    members = list(link.RelatedObjects)
    require(
        unique(link, group)
        and link.is_a() == "IfcRelAssignsToGroup"
        and len(members) == 3
        and len({member.id() for member in members}) == 3
        and link.RelatedObjectsType in (None, "PRODUCT")
        and group.is_a() == "IfcGroup"
        and group.GlobalId == entry["group"]
        and group.ObjectType == GROUP
        and not group.IsTypedBy
        and not group.IsDeclaredBy
        and not group.Decomposes
        and not group.IsDecomposedBy
        and not group.Nests
        and not group.IsNestedBy
        and not group.HasAssignments
        and not _named(group, SURVEY_SET)
        and list(group.IsGroupedBy) == [link],
        "resolve one standalone PV path group with a single assignment",
    )
    plans = {member.ObjectType: member for member in members if member != product}
    require(
        plans.keys() == PLANS.keys()
        and all(
            _component(plan, "IfcBuildingElementProxy", "USERDEFINED", unique)
            and _groups(plan) == [link]
            and not _named(plan, SURVEY_SET)
            for plan in plans.values()
        )
        and plans["ArrayPlan"].GlobalId == entry["arrayPlan"]
        and plans["RoofPlan"].GlobalId == entry["roofPlan"],
        "identify the array and roof plan envelopes assigned with the panel",
    )
    context, scale_mm, precision_mm = _project(model)
    corners = {
        kind: _plan(plans[kind], context, scale_mm, precision_mm) for kind in PLANS
    }
    (array_low, array_high), (roof_low, roof_high) = (
        corners["ArrayPlan"],
        corners["RoofPlan"],
    )
    require(
        all(
            roof_low[axis] <= array_low[axis] and array_high[axis] <= roof_high[axis]
            for axis in (0, 1)
        ),
        "keep the array plan within the roof plan",
    )
    error = entry["dimensionErrorUm"]
    survey = {}
    for kind, name in PLANS.items():
        low, high = corners[kind]
        survey[f"{name}XUm"] = {"value": int(high[0] - low[0]), "error": error}
        survey[f"{name}YUm"] = {"value": int(high[1] - low[1]), "error": error}
    trace.update(
        group=group.GlobalId,
        assignment=link.GlobalId,
        arrayPlan=plans["ArrayPlan"].GlobalId,
        roofPlan=plans["RoofPlan"].GlobalId,
        plansUm={
            plans[kind].GlobalId: [list(map(str, corner)) for corner in corners[kind]]
            for kind in PLANS
        },
    )
    return survey


def pv_path(product, entry, trace):
    """Return the array and roof plan dimensions of one reviewed panel."""
    try:
        return _survey(product, entry, trace)
    except INVALID as exc:
        raise ValueError("invalid IFC PV path survey") from exc
