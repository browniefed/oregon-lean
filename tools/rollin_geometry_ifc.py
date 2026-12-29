"""Cardinal IFC4 measurements for DOJ 2010 ADA §608.2.2 and §608.2.2.1.

Reads one standard roll-in shower compartment from exact boxes made by
tools/building_ifc.py: the shower receptor, the rear wall, the two side
walls, the finished floor and one reviewed clearance marker. The receptor
footprint must coincide with the three nominated wall faces, and its fourth
edge is the open face. Across runs parallel to the open face, between the
side wall faces. Inward runs perpendicular to it, from the rear wall face to
the open face. Flat parallel faces make these the distances at the center
points of opposing sides. The entry is the gap between the side wall faces
at the open face, which must stand wholly open. The clearance marker is a
nonphysical rectangular extent on the finished floor that abuts the open
face. Only distances and the conditions this geometry establishes leave this
module. Oregon/Building/AccessibleShower.lean holds every dimensional limit
and decides each check. The manifest may assert context and one absolute
error, never a distance. A lavatory in the clearance (§608.2.2.1 exception),
a partly closed front, recessed receptors, grab bars (§608.3), seats
(§608.4), controls (§608.5), thresholds (§608.7), enclosures (§608.8),
transfer and alternate roll-in compartments need separate review.
"""

from fractions import Fraction
from math import isfinite

RULES = ("adaRollInSize", "adaRollInEntry", "adaRollInClearance")
FACES = {"+Y": 0, "-Y": 2}
# One solid each. The side walls and the fittings are lists of solids.
REFERENCES = ("rearWall", "finishedFloor", "clearance")
LISTS = ("sideWalls", "fittings")
# Context a reviewer asserts. Each must be an explicit boolean when present.
REVIEWED = (
    "recordConfirmed",
    "inventoryConfirmed",
    "accessibleRequired",
    "exceptionOrAlternate",
)
CONFIRMATIONS = (
    "scopeConfirmed",
    "exceptionsCleared",
    "boundariesConfirmed",
    "frontOpenConfirmed",
    "clearanceConfirmed",
    "fittingsConfirmed",
)
CONTEXT = ("recordRef", "unitBasis", "showerType")
TEXT = ("source", "edition", *CONTEXT, "face")
ALLOWED = frozenset((*REFERENCES, *LISTS, *REVIEWED, *CONFIRMATIONS, *TEXT, "errorUm"))
# Conditions that only a completed measurement establishes.
ESTABLISHED = {
    "centerpointsConfirmed": True,
    "entryOnFace": True,
    "clearanceAdjacent": True,
    "lavatoryOverlap": False,
}
FLOORS = (("IfcSlab", "FLOOR"), ("IfcCovering", "FLOORING"))
MARKER = ("IfcBuildingElementProxy", "USERDEFINED", "RollInShowerClearance")
# Only these reviewed fittings may stand inside the compartment.
FITTINGS = (
    ("IfcRailing", "USERDEFINED", "GrabBar"),
    ("IfcBuildingElementProxy", "USERDEFINED", "ShowerSeat"),
    ("IfcBuildingElementProxy", "USERDEFINED", "ShowerControls"),
    ("IfcBuildingElementProxy", "USERDEFINED", "ShowerSprayUnit"),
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


def _terminal(obj, kind):
    return obj.is_a("IfcSanitaryTerminal") and obj.PredefinedType == kind


def _matches(obj, role):
    if role == "fixture":
        return _terminal(obj, "SHOWER")
    if role in ("rearWall", "sideWalls"):
        return obj.is_a("IfcWall")
    if role == "finishedFloor":
        return any(
            obj.is_a(kind) and obj.PredefinedType == predefined
            for kind, predefined in FLOORS
        )
    if role == "clearance":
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
    require(a.get("face") in FACES, "confirm the open face in the solid frame")
    require(
        a.get("boundariesConfirmed") is True,
        "confirm the finished wall faces at the center points of opposing sides",
    )
    require(
        a.get("frontOpenConfirmed") is True,
        "confirm the whole front face as the open entry of the compartment",
    )
    require(
        a.get("clearanceConfirmed") is True,
        "confirm the marked clearance and every obstruction inside it",
    )
    sides, fittings = a.get("sideWalls"), a.get("fittings", [])
    require(
        isinstance(sides, list) and len(sides) == 2,
        "identify measurable reference geometry for sideWalls",
    )
    require(
        not fittings or a.get("fittingsConfirmed") is True,
        "confirm the fittings nominated inside the compartment",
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

    receptor = _exact_box(boxes[guid], require)
    frame = (*receptor[:3], (receptor[3] + FACES[a["face"]]) % 4, *receptor[4:])

    def service_spans(key):
        solid = receptor if key == guid else _exact_box(boxes[key], require)
        x, y, z, w, d, h = local_box(frame, solid)
        # The second span increases from the rear wall toward the open face.
        return (x - w / 2, x + w / 2), (y - d / 2, y + d / 2), (z, z + h)

    spans = {key: service_spans(key) for key in ids}
    by_role = {role: key for key, role in ids.items() if role not in LISTS}
    keys = list(spans)
    for i, p in enumerate(keys):
        for q in keys[i + 1 :]:
            require(not _overlap(spans[p], spans[q]), "review interpenetrating solids")

    (left, right), (back, front), (level, rim) = spans[guid]
    rear_t, rear_y, rear_z = spans[by_role["rearWall"]]
    (near_t, near_y, near_z), (far_t, far_y, far_z) = sorted(
        spans[key] for key in sides
    )
    floor_t, floor_y, floor_z = spans[by_role["finishedFloor"]]
    clear_t, clear_y, clear_z = spans[by_role["clearance"]]
    require(
        rear_y[1] == back and near_t[1] == left and far_t[0] == right,
        "reconcile the shower receptor with the nominated wall faces",
    )
    require(
        rear_t[0] <= left and rear_t[1] >= right,
        "verify the rear wall face across the whole compartment",
    )
    require(
        all(y[0] <= back and y[1] >= front for y in (near_y, far_y)),
        "verify both side wall faces from the rear wall to the open face",
    )
    walls = (rear_z, near_z, far_z)
    top = min(z[1] for z in walls)
    require(
        all(z[0] <= level for z in walls) and top > rim,
        "verify the three walls from the finished floor to above the receptor",
    )
    require(
        clear_y[0] == front
        and (
            (clear_t[0] <= left and clear_t[1] >= right)
            or (left <= clear_t[0] and clear_t[1] <= right)
        ),
        "reconcile the marked clearance with the open face",
    )
    require(
        clear_z[0] == level and clear_z[1] >= top,
        "verify the marked clearance from the finished floor to the top of the walls",
    )
    # The marker and the rest of the open face must both stand clear, so a
    # short clearance cannot hide an obstruction of the entry.
    approach = (
        (min(clear_t[0], left), max(clear_t[1], right)),
        clear_y,
        clear_z,
    )
    require(
        floor_z[1] == level
        and floor_t[0] <= approach[0][0]
        and floor_t[1] >= approach[0][1]
        and floor_y[0] <= back
        and floor_y[1] >= clear_y[1],
        "confirm the finished floor below the compartment and the whole clearance",
    )
    compartment = ((left, right), (back, front), (level, top))
    require(
        all(_within(spans[key], compartment) for key in fittings),
        "verify the nominated fittings inside the compartment",
    )

    # Nothing else may enter either extent, or the clear dimensions would
    # be a guess. Shared boundaries do not intrude.
    for key in boxes:
        if key in ids:
            continue
        other = service_spans(key)
        inside = _overlap(other, compartment)
        require(
            not (inside and _terminal(products[key], "SHOWER")),
            "review a compartment holding more than one shower receptor",
        )
        require(not inside, "resolve competing geometry in the compartment")
        ahead = _overlap(other, approach)
        require(
            not (ahead and _terminal(products[key], "WASHHANDBASIN")),
            "review a lavatory within the clearance",
        )
        require(not ahead, "resolve competing geometry in the clearance")

    def reading(value):
        require(value >= 0, "negative measurement")
        whole = int(value)
        return {"value": whole, "error": error + int(value != whole)}

    measured = {
        "acrossUm": right - left,
        "inwardUm": front - back,
        # With the whole face open, the entry is the gap between the side walls.
        "entryUm": far_t[0] - near_t[1],
        "clearanceAcrossUm": clear_t[1] - clear_t[0],
        "clearanceInwardUm": clear_y[1] - clear_y[0],
    }
    trace.update(
        openFace=a["face"],
        references={
            **by_role,
            **{role: list(a[role]) for role in LISTS if a.get(role)},
        },
        **{name: str(value) for name, value in measured.items()},
    )
    trace["references"].pop("fixture")
    return {
        **ESTABLISHED,
        **{name: reading(value) for name, value in measured.items()},
    }


def measure(entries, products, boxes, surveyed):
    """Facts and private details for each nominated shower receptor GlobalId."""
    if __package__:
        from .building_ifc import base_fact, local_box, require, review_context
    else:
        from building_ifc import base_fact, local_box, require, review_context

    require(
        isinstance(entries, dict) and set(entries) <= products.keys(),
        "unknown roll-in shower receptor",
    )

    def owned(a):
        """Solids that belong to one compartment. Walls and floors may be shared."""
        keys = [a.get("clearance")]
        if isinstance(a.get("fittings"), list):
            keys.extend(a["fittings"])
        return [k for k in keys if isinstance(k, str)]

    shared = {}
    for a in entries.values():
        if isinstance(a, dict):
            for key in set(owned(a)):
                shared[key] = shared.get(key, 0) + 1
    facts, details = [], {}
    for guid, a in sorted(entries.items()):
        require(isinstance(a, dict), "supply a roll-in shower geometry record")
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
                "assign each clearance and fitting to one compartment",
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
            fact["accessibleShowerReview"] = record
            facts.append(fact)
    return facts, details
