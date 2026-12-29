"""Cardinal IFC4 measurements for DOJ 2010 ADA §604.8.1.1 compartment size.

Reads one adult wheelchair accessible toilet compartment from exact boxes
made by tools/building_ifc.py: one water closet, the rear wall, the side
wall, the partition on the open side, the closed front (panels and the
closed door), the finished floor and one reviewed clear-space marker. The
marker is a nonphysical rectangular extent whose faces must coincide with
the nominated boundary faces. Width runs perpendicular to the side wall,
between the side wall face and the open-side partition face. Depth runs
perpendicular to the rear wall, between the rear wall face and the closed
front. Only distances leave this module. Oregon/Building/AccessibleToilet.lean
holds every dimensional limit and decides each check. The manifest may assert
context and one absolute error, never a distance. Doors (§604.8.1.2),
approach (§604.8.1.3), toe clearance (§604.8.1.4), ambulatory and children's
compartments need separate review.
"""

from fractions import Fraction
from math import isfinite

RULES = ("adaCompartmentWidth", "adaCompartmentDepth")
FACES = {"+Y": 0, "-Y": 2}
SIDES = {"+X": 1, "-X": -1}
# One solid each. The front and the fittings are lists of solids.
REFERENCES = ("rearWall", "sideWall", "openSide", "finishedFloor", "clearSpace")
LISTS = ("front", "fittings")
# Context a reviewer asserts. Each must be an explicit boolean when present.
REVIEWED = (
    "recordConfirmed",
    "inventoryConfirmed",
    "adultWheelchair",
    "exceptionOrAlternate",
    "wheelchairCompartment",
)
CONFIRMATIONS = (
    "scopeConfirmed",
    "exceptionsCleared",
    "mountingConfirmed",
    "boundariesConfirmed",
    "frontClosedConfirmed",
    "clearSpaceConfirmed",
    "fittingsConfirmed",
)
CONTEXT = ("recordRef", "unitBasis", "mounting")
TEXT = ("source", "edition", *CONTEXT, "face", "wallSide")
ALLOWED = frozenset(
    (*REFERENCES, *LISTS, *REVIEWED, *CONFIRMATIONS, *TEXT, "errorUm")
)
FLOORS = (("IfcSlab", "FLOOR"), ("IfcCovering", "FLOORING"))
MARKER = ("IfcBuildingElementProxy", "USERDEFINED", "WheelchairCompartmentClearSpace")
# Only these reviewed fittings may stand inside the marked extent.
FITTINGS = (
    ("IfcRailing", "USERDEFINED", "GrabBar"),
    ("IfcBuildingElementProxy", "USERDEFINED", "ToiletSeat"),
)
LINKS = (
    "HasOpenings",
    "IsDecomposedBy",
    "IsNestedBy",
    "Decomposes",
    "Nests",
    "IsTypedBy",
)


def _exact(value):
    if isinstance(value, bool):
        raise TypeError("expected numeric coordinate")
    if isinstance(value, (int, Fraction)):
        return Fraction(value)
    if isinstance(value, float) and isfinite(value):
        return Fraction(str(value))
    raise ValueError("expected finite numeric coordinate")


def _exact_box(solid, require):
    x, y, z, turns, *size = solid
    require(type(turns) is int, "expected integer quarter-turns")
    size = [_exact(n) for n in size]
    require(len(size) == 3 and min(size) > 0, "nonpositive box dimension")
    return (_exact(x), _exact(y), _exact(z), turns % 4, *size)


def _overlap(a, b):
    return all(p[0] < q[1] and q[0] < p[1] for p, q in zip(a, b))


def _within(a, b):
    return all(q[0] <= p[0] and p[1] <= q[1] for p, q in zip(a, b))


def _labelled(obj, kinds):
    return any(
        obj.is_a(kind) and obj.PredefinedType == predefined and obj.ObjectType == label
        for kind, predefined, label in kinds
    )


def _is_pan(obj):
    return obj.is_a("IfcSanitaryTerminal") and obj.PredefinedType == "TOILETPAN"


def _matches(obj, role):
    if role == "fixture":
        return _is_pan(obj)
    if role in ("rearWall", "sideWall", "openSide"):
        return obj.is_a("IfcWall")
    if role == "front":
        return obj.is_a("IfcWall") or obj.is_a("IfcDoor")
    if role == "finishedFloor":
        return any(
            obj.is_a(kind) and obj.PredefinedType == predefined
            for kind, predefined in FLOORS
        )
    if role == "clearSpace":
        return _labelled(obj, (MARKER,))
    return _labelled(obj, FITTINGS)


def _survey(guid, a, products, boxes, trace, require, local_box):
    """Readings for one compartment. Raises on anything the profile cannot establish."""
    require(
        set(a) <= ALLOWED,
        "measure distances in the model and remove unsupported manifest fields",
    )
    require(
        all(type(a[k]) is bool for k in (*REVIEWED, *CONFIRMATIONS) if k in a)
        and all(isinstance(a[k], str) for k in TEXT if k in a)
        and all(
            isinstance(a[k], list) and all(isinstance(n, str) for n in a[k])
            for k in LISTS
            if k in a
        ),
        "verify manifest field types",
    )
    reference = a.get("recordRef")
    require(
        isinstance(reference, str)
        and reference.strip()
        and isinstance(a.get("source"), str)
        and a["source"].strip(),
        "identify the survey record and evidence source",
    )
    require(
        a.get("recordConfirmed") is True and a.get("inventoryConfirmed") is True,
        "confirm the survey record and the complete compartment inventory",
    )
    error = a.get("errorUm")
    require(
        type(error) is int and error >= 0,
        "verify the combined absolute error in micrometres",
    )
    require(a.get("face") in FACES, "confirm the fixture front in the solid frame")
    require(
        a.get("wallSide") in SIDES,
        "confirm the side wall direction in the solid frame",
    )
    mounting = a.get("mounting")
    require(
        isinstance(mounting, str) and a.get("mountingConfirmed") is True,
        "confirm whether the water closet is wall hung or floor mounted",
    )
    require(
        a.get("boundariesConfirmed") is True,
        "confirm the finished rear wall, side wall and partition faces",
    )
    require(
        a.get("frontClosedConfirmed") is True,
        "confirm the front solids as the whole closed front of the compartment",
    )
    require(
        a.get("clearSpaceConfirmed") is True,
        "confirm the marked clear extent and every obstruction inside it",
    )
    front, fittings = a.get("front"), a.get("fittings", [])
    require(front, "identify measurable reference geometry for front")
    require(
        not fittings or a.get("fittingsConfirmed") is True,
        "confirm the grab bars and seat nominated inside the compartment",
    )

    ids = {guid: "fixture"}
    nominated = [(role, a.get(role)) for role in REFERENCES]
    nominated += [(role, key) for role in LISTS for key in a.get(role, [])]
    for role, key in nominated:
        require(
            isinstance(key, str) and key in products and key in boxes,
            "identify measurable reference geometry for " + role,
        )
        require(key not in ids, "nominate a distinct solid for each role")
        ids[key] = role
    require(guid in boxes, "unknown fixture geometry")

    for key, role in ids.items():
        obj = products[key]
        require(
            _matches(obj, role) and obj.GlobalId == key,
            "reconcile the IFC class and type with the role " + role,
        )
        require(
            not any(getattr(obj, link, ()) for link in LINKS),
            "check openings, assembled parts and type overrides separately",
        )

    pan = _exact_box(boxes[guid], require)
    frame = (*pan[:3], (pan[3] + FACES[a["face"]]) % 4, *pan[4:])
    sign = SIDES[a["wallSide"]] * (1 if a["face"] == "+Y" else -1)

    def service_spans(key):
        solid = pan if key == guid else _exact_box(boxes[key], require)
        x, y, z, w, d, h = local_box(frame, solid)
        # Lateral distances increase from the fixture centerline toward the side wall.
        t = sign * x
        return (t - w / 2, t + w / 2), (y - d / 2, y + d / 2), (z, z + h)

    spans = {key: service_spans(key) for key in ids}
    by_role = {role: key for key, role in ids.items() if role not in LISTS}
    extent = spans[by_role["clearSpace"]]
    inside = {guid, *fittings}
    keys = list(spans)
    for i, p in enumerate(keys):
        for q in keys[i + 1 :]:
            if ids[p] == "clearSpace" and q in inside:
                continue
            if ids[q] == "clearSpace" and p in inside:
                continue
            require(not _overlap(spans[p], spans[q]), "review interpenetrating solids")

    _, (back, _), (base, _) = spans[guid]
    rear_t, rear_y, rear_z = spans[by_role["rearWall"]]
    side_t, side_y, side_z = spans[by_role["sideWall"]]
    open_t, open_y, open_z = spans[by_role["openSide"]]
    floor_t, floor_y, floor_z = spans[by_role["finishedFloor"]]
    rear, wall, far, level = rear_y[1], side_t[0], open_t[1], floor_z[1]
    panels = sorted(spans[key] for key in front)
    closed = panels[0][1][0]
    require(
        all(y[0] == closed for _, y, _ in panels),
        "verify one plane across the closed front",
    )
    require(
        far < wall and rear < closed,
        "verify the boundaries on the confirmed sides of the fixture",
    )
    require(
        extent[0] == (far, wall) and extent[1] == (rear, closed),
        "reconcile the marked clear extent with the nominated boundary faces",
    )
    require(
        extent[2][0] == level
        and floor_t[0] <= far
        and floor_t[1] >= wall
        and floor_y[0] <= rear
        and floor_y[1] >= closed,
        "confirm the finished floor below the entire clear extent",
    )
    top = extent[2][1]
    require(
        rear_t[0] <= far and rear_t[1] >= wall,
        "verify the rear wall face across the whole compartment",
    )
    require(
        all(y[0] <= rear and y[1] >= closed for y in (side_y, open_y)),
        "verify the side wall and partition faces along the whole compartment",
    )
    reach = far
    for t, _, _ in panels:
        require(t[0] <= reach, "verify the closed front across the whole compartment")
        reach = max(reach, t[1])
    require(reach >= wall, "verify the closed front across the whole compartment")
    require(
        all(z[0] <= level and z[1] >= top for z in (rear_z, side_z)),
        "verify both walls from the finished floor to the top of the clear extent",
    )
    require(
        all(z[0] < top and z[1] > level for z in (open_z, *(p[2] for p in panels))),
        "verify the partitions beside the clear extent",
    )
    require(
        all(_within(spans[key], extent) for key in inside),
        "verify the fixture and its fittings inside the clear extent",
    )
    if mounting == "wallHung":
        require(
            back == rear and base > level,
            "reconcile the fixture solid with the wall-hung classification",
        )
    elif mounting == "floorMounted":
        require(
            base == level,
            "reconcile the fixture solid with the floor-mounted classification",
        )

    # Nothing else may enter the marked extent, or the clear size would be
    # a guess. Shared boundaries do not intrude.
    for key in boxes:
        if key in ids:
            continue
        intrudes = _overlap(service_spans(key), extent)
        require(
            not (intrudes and _is_pan(products[key])),
            "review a compartment holding more than one water closet",
        )
        require(not intrudes, "resolve competing geometry in the clear extent")

    def reading(value):
        require(value >= 0, "negative measurement")
        whole = int(value)
        return {"value": whole, "error": error + int(value != whole)}

    width, depth = wall - far, closed - rear
    trace.update(
        serviceFace=a["face"],
        wallSide=a["wallSide"],
        references={
            **by_role,
            **{role: list(a[role]) for role in LISTS if a.get(role)},
        },
        compartmentWidthUm=str(width),
        compartmentDepthUm=str(depth),
    )
    trace["references"].pop("fixture")
    return {
        "compartmentWidthUm": reading(width),
        "compartmentDepthUm": reading(depth),
    }


def measure(entries, products, boxes, surveyed):
    """Facts and private details for each nominated water closet GlobalId."""
    if __package__:
        from .building_ifc import base_fact, local_box, require, review_context
    else:
        from building_ifc import base_fact, local_box, require, review_context

    require(
        isinstance(entries, dict) and set(entries) <= products.keys(),
        "unknown compartment water closet",
    )

    def owned(a):
        """Solids that belong to one compartment. Walls may be shared."""
        keys = [a.get("clearSpace")]
        for role in LISTS:
            if isinstance(a.get(role), list):
                keys.extend(a[role])
        return [k for k in keys if isinstance(k, str)]

    shared = {}
    for a in entries.values():
        if isinstance(a, dict):
            for key in set(owned(a)):
                shared[key] = shared.get(key, 0) + 1
    facts, details = [], {}
    for guid, a in sorted(entries.items()):
        require(isinstance(a, dict), "supply a compartment geometry record")
        trace = details[guid] = {}
        # Lean decodes the record strictly, so mistyped context is withheld.
        record = {
            k: a.get(k) if type(a.get(k)) is kind else None
            for kind, keys in ((str, CONTEXT), (bool, REVIEWED))
            for k in keys
        }
        try:
            require(
                surveyed is True,
                "verify the complete survey and every discipline in the model",
            )
            require(
                all(shared[key] == 1 and key not in entries for key in owned(a)),
                "assign each clear extent, front and fitting to one compartment",
            )
            readings = _survey(guid, a, products, boxes, trace, require, local_box)
        except (TypeError, ValueError, KeyError, IndexError, AttributeError) as exc:
            trace["problem"] = str(exc)
            readings = {}
        record.update(readings)
        for rule in RULES:
            fact = base_fact(
                review_context(a), guid, rule, "determination", "problem" not in trace
            )
            fact["accessibleToiletReview"] = record
            facts.append(fact)
    return facts, details
