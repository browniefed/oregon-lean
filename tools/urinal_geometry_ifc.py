"""Cardinal IFC4 measurements for DOJ 2010 ADA §605.2 rim height and depth.

Reads one adult wall-hung urinal with its mounting wall, finished floor and
rim from exact boxes made by tools/building_ifc.py. The fixture solid is the
body, flush on the wall face. The rim solid is the lip on the body's front:
its top is the rim and its front is the outer face of the rim. Rim height
runs from the finished floor top to the rim top. Depth runs from the rim
front to the wall face, which is the back of the fixture. Only distances
leave this module. Oregon/Building/AccessibleUrinal.lean holds every
dimensional limit and decides each check. The manifest may assert context and
one absolute error, never a distance. Stall urinals, clear floor space
(§605.3) and flush controls (§605.4) need separate review.
"""

from fractions import Fraction
from math import isfinite

RULES = ("adaUrinalHeight", "adaUrinalDepth")
FACES = {"+Y": 0, "-Y": 2}
REFERENCES = ("wall", "finishedFloor", "rim")
# Context a reviewer asserts. Each must be an explicit boolean when present.
REVIEWED = (
    "recordConfirmed",
    "inventoryConfirmed",
    "accessibleUrinal",
    "exceptionOrAlternate",
)
CONFIRMATIONS = (
    "scopeConfirmed",
    "exceptionsCleared",
    "rimConfirmed",
    "backConfirmed",
    "floorDatumConfirmed",
)
CONTEXT = ("recordRef", "unitBasis", "urinalType")
TEXT = ("source", "edition", *CONTEXT, "face")
ALLOWED = frozenset((*REFERENCES, *REVIEWED, *CONFIRMATIONS, *TEXT, "errorUm"))
FLOORS = (("IfcSlab", "FLOOR"), ("IfcCovering", "FLOORING"))
RIM = ("IfcBuildingElementProxy", "USERDEFINED", "UrinalRim")


def _exact(value):
    if isinstance(value, bool):
        raise TypeError("expected numeric coordinate")
    if isinstance(value, (int, Fraction)):
        return Fraction(value)
    if isinstance(value, float) and isfinite(value):
        return Fraction(str(value))
    raise ValueError("expected finite numeric coordinate")


def _is_rim(obj):
    kind, predefined, label = RIM
    return (
        obj.is_a(kind) and obj.PredefinedType == predefined and obj.ObjectType == label
    )


def _exact_box(solid, require):
    x, y, z, turns, *size = solid
    require(type(turns) is int, "expected integer quarter-turns")
    size = [_exact(n) for n in size]
    require(len(size) == 3 and min(size) > 0, "nonpositive box dimension")
    return (_exact(x), _exact(y), _exact(z), turns % 4, *size)


def _overlap(a, b):
    return all(p[0] < q[1] and q[0] < p[1] for p, q in zip(a, b))


def _touch(a, b):
    return all(p[0] <= q[1] and q[0] <= p[1] for p, q in zip(a, b))


def _survey(guid, a, products, boxes, trace, require, local_box):
    """Readings for one fixture. Raises on anything the profile cannot establish."""
    require(
        set(a) <= ALLOWED,
        "measure distances in the model and remove unsupported manifest fields",
    )
    require(
        all(type(a[k]) is bool for k in (*REVIEWED, *CONFIRMATIONS) if k in a)
        and all(isinstance(a[k], str) for k in TEXT if k in a),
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
        "confirm the survey record and the complete fixture inventory",
    )
    error = a.get("errorUm")
    require(
        type(error) is int and error >= 0,
        "verify the combined absolute error in micrometres",
    )
    require(
        a.get("urinalType") == "wallHung",
        "review stall and other urinal types separately",
    )
    require(a.get("face") in FACES, "confirm the fixture front in the solid frame")
    require(
        a.get("rimConfirmed") is True,
        "confirm that the rim solid ends at the rim top and the outer rim face",
    )
    require(
        a.get("backConfirmed") is True,
        "confirm that the fixture solid ends at the back of the fixture",
    )
    require(
        a.get("floorDatumConfirmed") is True,
        "confirm the finished floor where the user stands at the fixture",
    )

    ids = {guid: "fixture"}
    for role in REFERENCES:
        key = a.get(role)
        require(
            isinstance(key, str) and key in products and key in boxes,
            "identify measurable reference geometry for " + role,
        )
        require(key not in ids, "nominate a distinct solid for each role")
        ids[key] = role
    require(guid in boxes, "unknown fixture geometry")

    for key, role in ids.items():
        obj = products[key]
        if role == "fixture":
            match = obj.is_a("IfcSanitaryTerminal") and obj.PredefinedType == "URINAL"
        elif role == "wall":
            match = obj.is_a("IfcWall")
        elif role == "finishedFloor":
            match = any(
                obj.is_a(kind) and obj.PredefinedType == predefined
                for kind, predefined in FLOORS
            )
        else:
            match = _is_rim(obj)
        require(
            match and obj.GlobalId == key,
            "reconcile the IFC class and type with the role " + role,
        )
        require(
            not any(
                getattr(obj, link, ())
                for link in (
                    "HasOpenings",
                    "IsDecomposedBy",
                    "IsNestedBy",
                    "Decomposes",
                    "Nests",
                    "IsTypedBy",
                )
            ),
            "check openings, assembled parts and type overrides separately",
        )

    body = _exact_box(boxes[guid], require)
    frame = (*body[:3], (body[3] + FACES[a["face"]]) % 4, *body[4:])

    def service_spans(key):
        solid = body if key == guid else _exact_box(boxes[key], require)
        x, y, z, w, d, h = local_box(frame, solid)
        return (x - w / 2, x + w / 2), (y - d / 2, y + d / 2), (z, z + h)

    spans = {role: service_spans(key) for key, role in ids.items()}
    roles = list(spans)
    require(
        not any(
            _overlap(spans[p], spans[q])
            for i, p in enumerate(roles)
            for q in roles[i + 1 :]
        ),
        "review interpenetrating solids",
    )

    (_, half), (back, front), (base, crown) = spans["fixture"]
    wall_t, wall_y, wall_z = spans["wall"]
    floor_t, floor_y, floor_z = spans["finishedFloor"]
    rim_t, rim_y, rim_z = spans["rim"]
    rear, level, lip, top = wall_y[1], floor_z[1], rim_y[1], rim_z[1]
    require(
        rear == back and wall_t[0] <= -half and wall_t[1] >= half,
        "verify the fixture back flush on the wall face across the whole fixture",
    )
    require(
        rim_y[0] == front
        and rim_t[0] >= -half
        and rim_t[1] <= half
        and rim_z[0] >= base
        and top <= crown,
        "verify the rim on the fixture front within the fixture outline",
    )
    require(
        floor_t[0] <= -half
        and floor_t[1] >= half
        and floor_y[0] <= rear
        and floor_y[1] >= lip
        and level <= base,
        "confirm the finished floor below the entire fixture and rim",
    )
    require(
        level < base,
        "reconcile a floor-supported solid with the wall-hung classification",
    )
    require(
        wall_z[0] <= level and wall_z[1] >= crown,
        "verify the wall from the finished floor to the top of the fixture",
    )

    # No other solid may enter the column from the wall face to the rim front,
    # or it would move a datum. Shared boundaries do not intrude.
    column = ((-half, half), (rear, lip), (level, crown))
    # Forward of the rim, another floor layer below the rim raises the floor.
    approach = ((-half, half), (lip, floor_y[1]), (level, top))
    outline = ((-half, half), (rear, lip), (base, crown))
    for key in boxes:
        if key in ids:
            continue
        other = service_spans(key)
        require(
            not _overlap(other, column),
            "resolve competing geometry in the fixture measurement spans",
        )
        obj = products[key]
        require(
            not (
                (obj.is_a("IfcSlab") or obj.is_a("IfcCovering"))
                and _overlap(other, approach)
            ),
            "resolve competing floor layers in front of the fixture",
        )
        # A second lip cannot be dismissed by leaving it unnominated.
        require(
            not (_is_rim(obj) and _touch(other, outline)),
            "classify every rim on the fixture",
        )

    def reading(value):
        require(value >= 0, "negative measurement")
        whole = int(value)
        return {"value": whole, "error": error + int(value != whole)}

    height, depth = top - level, lip - rear
    trace.update(
        serviceFace=a["face"],
        references={role: key for key, role in ids.items() if role != "fixture"},
        rimHeightUm=str(height),
        fixtureDepthUm=str(depth),
    )
    return {
        "rimHeightUm": reading(height),
        "rimToBackConfirmed": True,
        "fixtureDepthUm": reading(depth),
    }


def measure(entries, products, boxes, surveyed):
    """Facts and private details for each nominated urinal GlobalId."""
    if __package__:
        from .building_ifc import base_fact, local_box, require, review_context
    else:
        from building_ifc import base_fact, local_box, require, review_context

    require(
        isinstance(entries, dict) and set(entries) <= products.keys(),
        "unknown urinal",
    )
    shared = {}
    for a in entries.values():
        if isinstance(a, dict):
            key = a.get("rim")
            if isinstance(key, str):
                shared[key] = shared.get(key, 0) + 1
    facts, details = [], {}
    for guid, a in sorted(entries.items()):
        require(isinstance(a, dict), "supply a urinal geometry record")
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
            rim = a.get("rim")
            require(
                not isinstance(rim, str) or (shared[rim] == 1 and rim not in entries),
                "assign each rim to one fixture",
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
            fact["accessibleUrinalReview"] = record
            facts.append(fact)
    return facts, details
