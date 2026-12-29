"""Measure the reviewed IFC4 roof framing spacing beneath one photovoltaic panel.

Evidence only. No rule is applied, no threshold is compared and no verdict is
drawn.

One untyped IFC4 IfcSolarDevice (SOLARPANEL) has its own individual
OregonPvRoof occurrence record, read by the caller. It must belong directly
and exclusively via a single unweighted IfcRelAssignsToGroup to one standalone
plain IfcGroup with ObjectType PvRoof. That assignment is the only one of the
group and holds exactly the panel and two or more untyped IfcMember
occurrences (RAFTER), each assigned to no other group. The reviewer confirms
that these are exactly the framing members carrying the panel.

Each rafter has one exact rectangular Body extrusion in the project context,
placed by signed permutations of the axes, so it is an axis-aligned box. Its
longest extent must be unambiguous and horizontal, and every rafter must run
along that same world axis with one common overlapping run. Rafters must not
overlap across the framing; touching faces are allowed. The panel's own
geometry is neither needed nor read.

The spacing is the largest distance between adjacent centrelines, measured
horizontally across the framing. The manifest entry carries the review context
plus exactly ``group`` (GlobalId), ``rafters`` (a list of GlobalIds),
``framingConfirmed`` set to True and ``spacingErrorUm``, a natural combined
absolute bound in micrometres on the spacing before integer rounding. The
spacing is rounded down to whole micrometres, adding one to the error when it
was not already whole.
"""

from math import floor

if __package__:
    from .building_ifc import occurrence_set, require, review_context
    from .ductless_disconnect_ifc import _local
    from .exhaust_opening_ifc import _box
    from .inspection_cycle_ifc import _identified
    from .park_lot_ifc import _project
    from .solar_loop_ifc import _component, _groups, _named
else:
    from building_ifc import occurrence_set, require, review_context
    from ductless_disconnect_ifc import _local
    from exhaust_opening_ifc import _box
    from inspection_cycle_ifc import _identified
    from park_lot_ifc import _project
    from solar_loop_ifc import _component, _groups, _named


SURVEY_SET = "OregonPvRoof"
GROUP = "PvRoof"
SURVEY = {"group", "rafters", "framingConfirmed", "spacingErrorUm"}
INVALID = (
    AttributeError,
    IndexError,
    KeyError,
    TypeError,
    RuntimeError,
    ArithmeticError,
)


def _inventory(product, entry):
    unique = _identified(product.file)
    require(
        _component(product, "IfcSolarDevice", "SOLARPANEL", unique),
        "identify one untyped IFC4 solar panel",
    )
    _local(product, SURVEY_SET, unique)
    pset = occurrence_set(product, SURVEY_SET, "IfcPropertySet")
    (definition,) = product.file.get_inverse(pset)
    require(
        _named(product, SURVEY_SET) == [pset]
        and definition.RelatingPropertyDefinition == pset
        and bool(pset.HasProperties),
        "supply one direct PV roof occurrence survey",
    )
    links = _groups(product)
    require(len(links) == 1, "assign the panel exclusively to one PV roof group")
    link = links[0]
    group = link.RelatingGroup
    require(
        unique(link, group)
        and link.is_a() == "IfcRelAssignsToGroup"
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
        "resolve one standalone PV roof group with a single assignment",
    )
    members = {obj.GlobalId: obj for obj in link.RelatedObjects}
    ids = entry["rafters"]
    require(
        len(members) == len(link.RelatedObjects) == len(ids) + 1
        and members.keys() == {product.GlobalId, *ids}
        and unique(*members.values())
        and all(
            _groups(obj) == [link]
            and not obj.HasProjections
            and (obj == product or not _named(obj, SURVEY_SET))
            for obj in members.values()
        ),
        "match every exclusive group member to the reviewed framing inventory",
    )
    rafters = [members[key] for key in ids]
    require(
        all(_component(rafter, "IfcMember", "RAFTER", unique) for rafter in rafters),
        "identify every framing member as one untyped IFC4 rafter",
    )
    return link, rafters


def _survey(product, entry, trace):
    require(
        product.file.schema == "IFC4"
        and isinstance(entry, dict)
        and isinstance(trace, dict)
        and entry.keys() == review_context(entry).keys() | SURVEY
        and entry["framingConfirmed"] is True
        and isinstance(entry["group"], str)
        and isinstance(entry["rafters"], list)
        and len(entry["rafters"]) >= 2
        and all(isinstance(key, str) for key in entry["rafters"])
        and type(entry["spacingErrorUm"]) is int
        and entry["spacingErrorUm"] >= 0,
        "confirm the framing inventory and supply a natural spacing error",
    )
    link, rafters = _inventory(product, entry)
    context, scale_mm, precision_mm = _project(product.file)
    boxes, runs, slack = {}, set(), 0
    for rafter in rafters:
        low, high, conversion = _box(rafter, context, 1000 * scale_mm)
        tolerance = 2000 * precision_mm + conversion
        extents = sorted((b - a, axis) for axis, (a, b) in enumerate(zip(low, high)))
        require(
            extents[0][0] > 2 * tolerance,
            "resolve indistinguishable box faces",
        )
        require(
            extents[2][0] - extents[1][0] > 2 * tolerance,
            "give each rafter one unambiguous long axis",
        )
        runs.add(extents[2][1])
        slack = max(slack, tolerance)
        boxes[rafter.GlobalId] = (low, high)
    require(
        len(runs) == 1 and runs <= {0, 1},
        "run every rafter along the same horizontal world axis",
    )
    (run,) = runs
    across = 1 - run
    require(
        min(high[run] for _, high in boxes.values())
        - max(low[run] for low, _ in boxes.values())
        > 2 * slack,
        "give all rafters one common overlapping run",
    )
    spans = sorted((low[across], high[across]) for low, high in boxes.values())
    left, right = spans[0]
    spacing = 0
    for lo, hi in spans[1:]:
        require(right <= lo, "separate the rafters across the framing")
        spacing = max(spacing, (lo + hi - left - right) / 2)
        left, right = lo, hi
    value = floor(spacing)
    trace.update(
        group=link.RelatingGroup.GlobalId,
        assignment=link.GlobalId,
        rafters=[rafter.GlobalId for rafter in rafters],
        runAxis="XY"[run],
        boxesUm={
            key: [list(map(str, corner)) for corner in corners]
            for key, corners in boxes.items()
        },
    )
    return {
        "framingUm": {
            "value": value,
            "error": entry["spacingErrorUm"] + (value != spacing),
        }
    }


def pv_roof(product, entry, trace):
    """Return the largest adjacent rafter centreline spacing in µm."""
    try:
        return _survey(product, entry, trace)
    except INVALID as exc:
        raise ValueError("invalid IFC PV roof survey") from exc
