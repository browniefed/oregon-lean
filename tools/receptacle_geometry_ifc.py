"""Experimental rectangular IfcSpace surveys for the 2026 OESC dwelling checks.

The reviewed body spans the complete outlet search volume, including all
outlets that can serve the space. Each is directly contained by the space
and listed in outlets. accessibleOutlets is a reviewed subset. Local X follows
the common wall and Y measures recess depth. Outdoors the base is the walking
surface, -Y faces the dwelling wall, and for an above-grade deck or porch the
+Y edge marks the outside of the outer framing member. The reviewed outlet
datum is its box centre. The lowest accessible centre supplies the height.

Errors are combined absolute bounds in micrometres. locationUm bounds every
outlet face relative to the search volume, including outlets outside it.
lengthUm and depthUm bound the two full spans. gapUm bounds the face-to-face
gap and receptacleHeightUm bounds each accessible centre above the base.
Lean applies the limits, including disagreement between published units.
"""

from collections import Counter
from fractions import Fraction
from math import ceil

if __package__:
    from .building_ifc import base_fact, box, local_box, require
else:
    from building_ifc import base_fact, box, local_box, require

RULES = {
    "alcove": ("receptacleAlcove", "receptacleHallway"),
    "outdoorSpace": ("receptacleOutdoor", "receptacleHeight"),
}
ROLES = {"alcove": "ReceptacleAlcove", "outdoorSpace": "ReceptacleOutdoorSpace"}
CONFIRMATIONS = (
    "scopeConfirmed",
    "exceptionsCleared",
    "recordConfirmed",
    "inventoryConfirmed",
    "surveyBodyConfirmed",
    "outletLocationsConfirmed",
)
COMMON = {
    *CONFIRMATIONS,
    "source",
    "edition",
    "recordRef",
    "subject",
    "dwellingUnit",
    "outlets",
    "errors",
}


def _ids(value):
    require(
        isinstance(value, list)
        and all(isinstance(k, str) and k.strip() for k in value)
        and len(set(value)) == len(value),
        "list each reviewed outlet exactly once",
    )
    return set(value)


def _plain(obj):
    require(
        not obj.IsTypedBy
        and not obj.IsDecomposedBy
        and not obj.IsNestedBy
        and not obj.Nests
        and obj.Representation.Representations[0].Items[0].SweptArea.ProfileType
        == "AREA",
        "verify a single area extrusion without parts or type overrides",
    )


def _element(key, obj, boxes):
    require(
        obj.GlobalId == key and key in boxes, "identify a measurable physical element"
    )
    _plain(obj)
    require(
        not obj.HasOpenings and not obj.HasProjections and not obj.Decomposes,
        "verify uncut, unassembled elements",
    )
    x, y, z, t, w, d, h = boxes[key]
    require(
        type(t) is int
        and all(type(v) in (int, Fraction) for v in (x, y, z, w, d, h))
        and min(w, d, h) > 0,
        "verify exact upright boxes",
    )
    return boxes[key]


def _inventory(space, region, products, boxes, margin):
    """Require agreement between geometric membership and spatial containment."""
    width, depth, height = region[4:]
    centers = {}
    for key, obj in products.items():
        if not obj.is_a("IfcOutlet"):
            continue
        x, y, z, w, d, h = local_box(region, _element(key, obj, boxes))
        # Signed clearances to the nearest face, doubled for plan half-spans.
        cx, cy = width - 2 * abs(x), depth - 2 * abs(y)
        hosts = [r.RelatingStructure for r in obj.ContainedInStructure]
        if (
            cx + w < -2 * margin
            or cy + d < -2 * margin
            or z + h < -margin
            or z > height + margin
        ):
            require(space not in hosts, "resolve outlet outside its assigned space")
            continue
        require(
            cx - w > 2 * margin
            and cy - d > 2 * margin
            and z > margin
            and z + h < height - margin,
            "resolve outlet crossing or uncertain at a survey boundary",
        )
        require(
            hosts == [space] and obj.PredefinedType == "POWEROUTLET",
            "verify a power outlet contained by this space",
        )
        centers[key] = z + Fraction(h, 2)
    return centers


def _reading(value, error):
    whole = int(value)
    return {"value": whole, "error": ceil(error + value - whole)}


def _check_walls(region, products, boxes, gap=0):
    """No wall may cut the reviewed footprint or the gap to the dwelling."""
    length, depth, height = region[4:]
    for key, obj in products.items():
        if not obj.is_a("IfcWall"):
            continue
        x, y, z, w, d, h = local_box(region, boxes[key])
        require(
            2 * abs(x) >= length + w
            or 2 * y - d >= depth
            or 2 * y + d <= -depth - 2 * gap
            or z + h <= 0
            or z >= height,
            "resolve competing wall geometry",
        )


def _exterior(a, region, products, boxes, centers, errors, record, trace):
    kind = a.get("space")
    require(kind in ("deck", "porch", "balcony"), "identify the outdoor space")
    record["space"] = kind
    if kind != "balcony":
        require(a.get("grade") in ("atGrade", "aboveGrade"), "verify grade")
        record["grade"] = a["grade"]
    else:
        require("grade" not in a, "omit grade for a balcony")
    raised = record.get("grade") == "aboveGrade"
    require(
        a.get("outerFramingEdgeConfirmed") is True
        if raised
        else "outerFramingEdgeConfirmed" not in a,
        "confirm the +Y outer framing edge only for an above-grade deck or porch",
    )
    key = a.get("dwellingWall")
    wall = products.get(key)
    require(wall and wall.is_a("IfcWall"), "identify the dwelling wall")
    x, y, z, w, d, h = local_box(region, _element(key, wall, boxes))
    length, depth = region[4:6]
    gap = -y - Fraction(depth + d, 2)
    require(
        w > d and 2 * abs(x) + length <= w and z <= 0 < z + h and gap >= 0,
        "verify the dwelling wall across the full -Y edge at walking level",
    )
    _check_walls(region, products, boxes, gap)
    le, de = errors["lengthUm"], errors["depthUm"]
    area = Fraction(length * depth, 1000000)
    # The upper product corner bounds both errors, including their cross term.
    area_error = Fraction((length + le) * (depth + de), 1000000) - area
    record["areaMm2"] = _reading(area, area_error)
    record["gapUm"] = _reading(gap, errors["gapUm"])
    trace.update(
        dwellingWall=key,
        gapUm=str(gap),
        areaMm2=str(area),
        walkingSurfaceUm=str(region[2]),
    )
    if raised:
        record["projectionUm"] = _reading(gap + depth, errors["gapUm"] + de)
        trace["projectionUm"] = str(gap + depth)
    accessible = _ids(a.get("accessibleOutlets"))
    require(accessible <= centers.keys(), "reconcile accessible outlets with inventory")
    record["accessibleReceptacle"] = bool(accessible)
    if accessible:
        lowest = min(centers[k] for k in accessible)
        record["receptacleHeightUm"] = _reading(lowest, errors["receptacleHeightUm"])
        trace["receptacleHeightUm"] = str(lowest)


def _survey(guid, a, products, boxes, scale, context, counts, trace):
    subject = a["subject"]
    alcove = subject == "alcove"
    extra = (
        {"adjoins", "returnsToCommonWall", "hallwayIndependent"}
        if alcove
        else {
            "space",
            "grade",
            "dwellingWall",
            "accessibleOutlets",
            "outerFramingEdgeConfirmed",
        }
    )
    checks = (
        ("commonWallAlongXConfirmed",)
        if alcove
        else (
            "walkingSurfaceAtBaseConfirmed",
            "dwellingWallFaceConfirmed",
            "outletCenterConfirmed",
            "accessibilityConfirmed",
        )
    )
    require(
        set(a) <= COMMON | extra | set(checks),
        "remove unsupported fields and supplied measurements or findings",
    )
    require(
        a.get("edition") == "2026 OESC"
        and all(
            isinstance(a.get(k), str) and a[k].strip() for k in ("source", "recordRef")
        )
        and type(a.get("dwellingUnit")) is bool,
        "verify the 2026 OESC source, record and dwelling context",
    )
    for k in (*CONFIRMATIONS, *checks):
        require(a.get(k) is True, "verify " + k)
    errors = a.get("errors")
    names = {"lengthUm", "depthUm", "locationUm"}
    if not alcove:
        names.add("gapUm")
        if a.get("accessibleOutlets"):
            names.add("receptacleHeightUm")
    require(
        isinstance(errors, dict)
        and set(errors) == names
        and all(type(e) is int and e >= 0 for e in errors.values()),
        "verify combined absolute errors in micrometres",
    )
    space = products[guid]
    require(
        space.GlobalId == guid
        and space.is_a("IfcSpace")
        and space.PredefinedType == "USERDEFINED"
        and space.ObjectType == ROLES[subject]
        and space.CompositionType == "ELEMENT",
        "verify the reviewed IfcSpace survey role",
    )
    region = box(space, scale, context)
    _plain(space)
    length, depth = region[4:6]
    require(
        length > errors["lengthUm"] and depth > errors["depthUm"],
        "verify positive survey spans under uncertainty",
    )
    ids = _ids(a.get("outlets"))
    require(all(counts[k] == 1 for k in ids), "assign each outlet to one survey")
    centers = _inventory(space, region, products, boxes, errors["locationUm"])
    require(ids == centers.keys(), "reconcile all physical outlets with inventory")
    trace.update(
        lengthUm=str(length),
        depthUm=str(depth),
        outletCentersAboveBaseUm={k: str(v) for k, v in centers.items()},
    )
    record = {
        k: a[k]
        for k in (
            "subject",
            "dwellingUnit",
            "recordRef",
            "recordConfirmed",
            "inventoryConfirmed",
        )
    }
    if alcove:
        _check_walls(region, products, boxes)
        require(
            a.get("adjoins") in ("hallway", "foyer", "entry", "landing", "other")
            and type(a.get("returnsToCommonWall")) is bool
            and type(a.get("hallwayIndependent")) is bool,
            "review adjacency, common wall return and independent hallway count",
        )
        record.update(
            adjoins=a["adjoins"],
            returnsToCommonWall=a["returnsToCommonWall"],
            hallwayIndependent=a["hallwayIndependent"],
            alcoveReceptacle=bool(centers),
            alcoveLengthUm=_reading(length, errors["lengthUm"]),
            alcoveDepthUm=_reading(depth, errors["depthUm"]),
        )
    else:
        _exterior(a, region, products, boxes, centers, errors, record, trace)
    return record


def measure(entries, products, boxes, surveyed, scale, context):
    """Emit two determinations and a private trace for each reviewed space."""
    require(
        isinstance(entries, dict) and set(entries) <= products.keys(), "unknown space"
    )
    require(
        all(
            isinstance(a, dict) and a.get("subject") in tuple(RULES)
            for a in entries.values()
        ),
        "identify alcove or outdoorSpace surveys",
    )
    counts = Counter(
        k
        for a in entries.values()
        if isinstance(a.get("outlets"), list)
        for k in a["outlets"]
        if isinstance(k, str)
    )
    facts, details = [], {}
    for guid, a in sorted(entries.items()):
        trace = details[guid] = {}
        try:
            require(surveyed is True, "verify the complete model and all disciplines")
            record = _survey(guid, a, products, boxes, scale, context, counts, trace)
        except (TypeError, ValueError, KeyError, AttributeError, IndexError) as exc:
            trace["problem"] = str(exc)
            record = {}
        metadata = {k: a[k] for k in ("source", "edition") if isinstance(a.get(k), str)}
        metadata.update(
            {
                k: a[k]
                for k in ("scopeConfirmed", "exceptionsCleared")
                if type(a.get(k)) is bool
            }
        )
        for rule in RULES[a["subject"]]:
            fact = base_fact(metadata, guid, rule, "determination", bool(record))
            fact["receptacleReview"] = record
            facts.append(fact)
    return facts, details
