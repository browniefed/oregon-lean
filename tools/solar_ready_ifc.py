"""Measure the reviewed IFC4 solar ready junction boxes of one panelboard.

Evidence only. No rule is applied, no verdict is drawn, and nothing here
assumes either box is large enough, reachable or wired for anything.

The subject is one untyped IFC4 IfcElectricDistributionBoard
(DISTRIBUTIONBOARD) with its own individual OregonSolarReady property set,
read elsewhere. It must belong directly and exclusively via a single
unweighted IfcRelAssignsToGroup to one standalone plain IfcGroup with
ObjectType SolarReady. That assignment is the only one of the group and holds
exactly the panel and two untyped IfcJunctionBox occurrences, each assigned
to no other group, with ObjectType:

- PanelBox -> panelXUm, panelYUm
- AtticBox -> atticXUm, atticYUm

IFC4 has no JUNCTIONBOX value in IfcJunctionBoxTypeEnum (DATA, POWER,
USERDEFINED, NOTDEFINED), so both boxes carry PredefinedType USERDEFINED.

Each box has one exact rectangular Body extrusion in the project context,
placed by signed permutations of the axes. X and Y are the XDim and YDim of
that IfcRectangleProfileDef, the cross-section normal to the extrusion in the
profile's own axes, whatever the placement. They must be whole micrometres.

The manifest entry carries the review context plus exactly ``group``,
``panelBox`` and ``atticBox`` (GlobalIds), ``groupConfirmed`` set to True and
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


SURVEY_SET = "OregonSolarReady"
GROUP = "SolarReady"
BOXES = {"PanelBox": "panel", "AtticBox": "attic"}
SURVEY = {"group", "panelBox", "atticBox", "groupConfirmed", "dimensionErrorUm"}
INVALID = (
    AttributeError,
    IndexError,
    KeyError,
    TypeError,
    RuntimeError,
    ArithmeticError,
)


def _section(box, context, scale_mm, precision_mm):
    """Profile XDim and YDim of one exact box extrusion, in whole µm."""
    scale = 1000 * scale_mm
    # Validates the whole body and placement chain, not just the profile.
    low, high, conversion = _box(box, context, scale)
    slack = 2000 * precision_mm + conversion
    require(
        min(b - a for a, b in zip(low, high)) > 2 * slack,
        "resolve indistinguishable box faces",
    )
    (solid,) = box.Representation.Representations[0].Items
    profile = solid.SweptArea
    sizes = [Fraction(str(n)) * scale for n in (profile.XDim, profile.YDim)]
    require(
        all(n.denominator == 1 for n in sizes),
        "give each box cross-section in whole micrometres",
    )
    corners = [list(map(str, corner)) for corner in (low, high)]
    return [int(n) for n in sizes], corners


def _survey(product, entry, trace):
    model = product.file
    require(
        model.schema == "IFC4"
        and isinstance(entry, dict)
        and isinstance(trace, dict)
        and entry.keys() == review_context(entry).keys() | SURVEY
        and entry["groupConfirmed"] is True
        and all(
            isinstance(entry[key], str) for key in ("group", "panelBox", "atticBox")
        )
        and type(entry["dimensionErrorUm"]) is int
        and entry["dimensionErrorUm"] >= 0,
        "confirm the solar ready group and give a natural dimension error",
    )
    unique = _identified(model)
    require(
        _component(
            product, "IfcElectricDistributionBoard", "DISTRIBUTIONBOARD", unique
        ),
        "identify one untyped IFC4 distribution board",
    )
    _local(product, SURVEY_SET, unique)
    links = _groups(product)
    require(
        len(links) == 1,
        "assign the panel exclusively to one solar ready group",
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
        "resolve one standalone solar ready group with a single assignment",
    )
    boxes = {member.ObjectType: member for member in members if member != product}
    require(
        boxes.keys() == BOXES.keys()
        and all(
            _component(box, "IfcJunctionBox", "USERDEFINED", unique)
            and _groups(box) == [link]
            and not _named(box, SURVEY_SET)
            for box in boxes.values()
        )
        and boxes["PanelBox"].GlobalId == entry["panelBox"]
        and boxes["AtticBox"].GlobalId == entry["atticBox"],
        "identify the panel and attic junction boxes assigned with the panel",
    )
    context, scale_mm, precision_mm = _project(model)
    error = entry["dimensionErrorUm"]
    survey, corners = {}, {}
    for kind, name in BOXES.items():
        box = boxes[kind]
        (x, y), corners[box.GlobalId] = _section(box, context, scale_mm, precision_mm)
        survey[f"{name}XUm"] = {"value": x, "error": error}
        survey[f"{name}YUm"] = {"value": y, "error": error}
    trace.update(
        group=group.GlobalId,
        assignment=link.GlobalId,
        panelBox=boxes["PanelBox"].GlobalId,
        atticBox=boxes["AtticBox"].GlobalId,
        boxesUm=corners,
    )
    return survey


def solar_ready(product, entry, trace):
    """Return both junction box cross-sections of one reviewed panel."""
    try:
        return _survey(product, entry, trace)
    except INVALID as exc:
        raise ValueError("invalid IFC solar ready survey") from exc
