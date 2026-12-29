"""Cardinal IFC4 measurements for DOJ 2010 ADA §§604.2, 604.4, 604.5.1 and 604.5.2.

Reads one adult wheelchair water closet with its rear wall, side wall, finished
floor, seat and grab bars from exact boxes made by tools/building_ifc.py. Only
distances leave this module. Oregon/Building/AccessibleToilet.lean holds every
dimensional limit and decides each check. The manifest may assert context and
one absolute error, never a distance.
"""

from fractions import Fraction
from math import isfinite

RULES = (
    "adaToiletLocation",
    "adaToiletSeat",
    "adaToiletSideBar",
    "adaToiletRearBar",
)
FACES = {"+Y": 0, "-Y": 2}
SIDES = {"+X": 1, "-X": -1}
REFERENCES = ("rearWall", "sideWall", "finishedFloor", "seat", "sideBar", "rearBar")
BARS = ("sideBar", "rearBar")
# Context a reviewer asserts. Each must be an explicit boolean when present.
REVIEWED = (
    "recordConfirmed",
    "inventoryConfirmed",
    "adultWheelchair",
    "exceptionOrAlternate",
    "sideApproach",
    "sprungSeat",
    "sideBar609",
    "rearBar609",
)
CONFIRMATIONS = (
    "scopeConfirmed",
    "exceptionsCleared",
    "centerlineConfirmed",
    "seatConfirmed",
    "gripEnvelopeConfirmed",
    "sideBarAbsent",
    "rearBarAbsent",
)
TEXT = ("source", "edition", "recordRef", "unitBasis", "face", "wallSide")
ALLOWED = frozenset((*REFERENCES, *REVIEWED, *CONFIRMATIONS, *TEXT, "errorUm"))


def _exact(value):
    if isinstance(value, bool):
        raise TypeError("expected numeric coordinate")
    if isinstance(value, (int, Fraction)):
        return Fraction(value)
    if isinstance(value, float) and isfinite(value):
        return Fraction(str(value))
    raise ValueError("expected finite numeric coordinate")


def _is_bar(obj):
    return (
        obj.is_a("IfcRailing")
        and obj.PredefinedType == "USERDEFINED"
        and obj.ObjectType == "GrabBar"
    )


def _exact_box(solid, require):
    x, y, z, turns, *size = solid
    require(type(turns) is int, "expected integer quarter-turns")
    size = [_exact(n) for n in size]
    require(min(size) > 0, "nonpositive box dimension")
    return (_exact(x), _exact(y), _exact(z), turns % 4, *size)


def _overlap(a, b):
    return all(p[0] < q[1] and q[0] < p[1] for p, q in zip(a, b))


def _survey(guid, a, products, boxes, trace, require, local_box, marker):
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
    require(a.get("face") in FACES, "confirm the fixture front in the solid frame")
    require(
        a.get("wallSide") in SIDES,
        "confirm the side wall direction in the solid frame",
    )
    require(
        a.get("centerlineConfirmed") is True,
        "confirm that the fixture solid is centered on the fixture centerline",
    )
    require(
        a.get("seatConfirmed") is True,
        "confirm that the seat solid ends at the top of the seat",
    )

    if any(a.get(role) is not None for role in BARS):
        require(
            a.get("gripEnvelopeConfirmed") is True,
            "confirm the gripping surfaces exclude brackets and flanges",
        )

    ids = {guid: "fixture"}
    for role in REFERENCES:
        key = a.get(role)
        if role in BARS and key is None:
            require(
                a.get(role + "Absent") is True,
                "identify each grab bar or confirm that none is installed",
            )
            continue
        require(
            isinstance(key, str) and key in products and key in boxes,
            "identify measurable reference geometry for " + role,
        )
        require(key not in ids, "nominate a distinct solid for each role")
        require(
            role not in BARS or a.get(role + "Absent") is not True,
            "reconcile the nominated grab bar with its recorded absence",
        )
        ids[key] = role
    require(guid in boxes, "unknown fixture geometry")

    for key, role in ids.items():
        obj = products[key]
        if role == "fixture":
            match = (
                obj.is_a("IfcSanitaryTerminal") and obj.PredefinedType == "TOILETPAN"
            )
        elif role in ("rearWall", "sideWall"):
            match = obj.is_a("IfcWall")
        elif role == "finishedFloor":
            match = (obj.is_a("IfcSlab") and obj.PredefinedType == "FLOOR") or (
                obj.is_a("IfcCovering") and obj.PredefinedType == "FLOORING"
            )
        elif role == "seat":
            match = (
                obj.is_a("IfcBuildingElementProxy")
                and obj.PredefinedType == "USERDEFINED"
                and obj.ObjectType == "ToiletSeat"
            )
        else:
            match = _is_bar(obj)
        require(match, "reconcile the IFC class and type with the role " + role)
        require(
            not getattr(obj, "HasOpenings", ())
            and not getattr(obj, "IsDecomposedBy", ())
            and not getattr(obj, "IsNestedBy", ()),
            "check openings and assembled parts separately",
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

    (_, half), (_, front), (base, crown) = spans["fixture"]
    rear_t, rear_y, rear_z = spans["rearWall"]
    side_t, side_y, side_z = spans["sideWall"]
    floor_t, floor_y, floor_z = spans["finishedFloor"]
    seat_t, seat_y, seat_z = spans["seat"]
    rear, wall = rear_y[1], side_t[0]
    require(
        rear <= -front and rear_t[0] <= -half and rear_t[1] >= half,
        "verify the rear wall face behind the whole fixture",
    )
    require(
        wall >= half and side_y[0] <= rear and side_y[1] >= front,
        "verify the side wall face beside the whole fixture on the confirmed side",
    )
    require(
        rear_t[1] >= wall,
        "verify that the rear and side walls meet at the fixture corner",
    )
    require(
        floor_t[0] <= -half
        and floor_t[1] >= half
        and floor_y[0] <= -front
        and floor_y[1] >= front
        and floor_z[1] <= base,
        "confirm the finished floor below the entire fixture",
    )
    level = floor_z[1]
    require(
        seat_z[0] == crown
        and seat_t[0] >= -half
        and seat_t[1] <= half
        and seat_y[0] >= -front
        and seat_y[1] <= front,
        "verify the seat resting on the fixture",
    )
    require(
        rear_z[0] <= level
        and side_z[0] <= level
        and rear_z[1] >= seat_z[1]
        and side_z[1] >= seat_z[1],
        "verify both walls from the finished floor to above the seat",
    )

    # Check the pan footprint out to both wall faces, plus the strips from
    # the bars to their reference faces. Shared boundaries do not intrude.
    regions = [((-half, wall), (rear, front), (level, seat_z[1]))]
    if "sideBar" in spans:
        t, y, z = spans["sideBar"]
        regions.append(((t[0], wall), (rear, y[1]), (level, z[1])))
    if "rearBar" in spans:
        t, y, z = spans["rearBar"]
        regions.append((t, (rear, y[1]), (level, z[1])))
    for key in boxes:
        if key in ids or key == marker:
            continue
        other = service_spans(key)
        require(
            not any(_overlap(other, region) for region in regions),
            "resolve competing geometry in the fixture measurement spans",
        )

    def reading(value):
        require(value >= 0, "negative measurement")
        whole = int(value)
        return {"value": whole, "error": error + int(value != whole)}

    record = {
        "rearAndSideWalls": True,
        "centerlineUm": reading(wall),
        "seatTopUm": reading(seat_z[1] - level),
    }
    trace.update(
        serviceFace=a["face"],
        wallSide=a["wallSide"],
        references={role: key for key, role in ids.items() if role != "fixture"},
        centerlineUm=str(wall),
        seatTopUm=str(seat_z[1] - level),
    )

    for role, behind in (("sideBar", (side_y, side_z)), ("rearBar", (rear_t, rear_z))):
        if role not in spans:
            # An installed bar cannot be dismissed by leaving it unnominated.
            # The corner fronting both nominated walls must hold no other bar.
            corner = ((rear_t[0], wall), (rear, side_y[1]))
            for key, obj in products.items():
                if key in ids or key not in boxes or not _is_bar(obj):
                    continue
                lateral, forward, _ = service_spans(key)
                require(
                    not _overlap((lateral, forward), corner),
                    "classify every grab bar in front of the fixture walls",
                )
            record[role + "Provided"] = False
            continue
        bar_t, bar_y, bar_z = spans[role]
        along, across = (bar_y, bar_t) if role == "sideBar" else (bar_t, bar_y)
        length = along[1] - along[0]
        require(
            length > across[1] - across[0] and length > bar_z[1] - bar_z[0],
            "verify one straight horizontal bar parallel to its wall",
        )
        require(
            behind[0][0] <= along[0]
            and along[1] <= behind[0][1]
            and behind[1][0] <= bar_z[0]
            and bar_z[1] <= behind[1][1]
            and bar_z[0] >= level,
            "verify the wall behind the entire grab bar",
        )
        record[role + "Provided"] = True
        if role == "sideBar":
            require(
                bar_t[0] >= half and bar_t[1] <= wall and bar_y[0] >= rear,
                "verify the side bar between the fixture and the side wall",
            )
            record["sideBarStartUm"] = reading(bar_y[0] - rear)
            record["sideBarLengthUm"] = reading(length)
            trace.update(
                sideBarStartUm=str(bar_y[0] - rear), sideBarLengthUm=str(length)
            )
        else:
            require(
                bar_y[0] >= rear and bar_y[1] <= front and bar_t[1] <= wall,
                "verify the rear bar in front of the rear wall face",
            )
            require(
                bar_t[0] <= 0 <= bar_t[1],
                "review a rear bar that does not cross the fixture centerline",
            )
            record["rearWallSideUm"] = reading(bar_t[1])
            record["rearOpenSideUm"] = reading(-bar_t[0])
            trace.update(rearWallSideUm=str(bar_t[1]), rearOpenSideUm=str(-bar_t[0]))
        # The reviewed bar box bounds the gripping surface, excluding brackets.
        top = bar_z[1] - level
        gap = wall - bar_t[1] if role == "sideBar" else bar_y[0] - rear
        require(gap == int(gap), "resolve fractional micrometres in the design gap")
        record[role + "Mounting"] = {"topUm": reading(top), "wallGapUm": reading(gap)}
        trace[role + "Mounting"] = {"topUm": str(top), "wallGapUm": str(gap)}
    return record


def measure(entries, products, boxes, surveyed, *, compartment_markers=None):
    """Facts and private details for each nominated water closet GlobalId."""
    if __package__:
        from .building_ifc import base_fact, local_box, require, review_context
    else:
        from building_ifc import base_fact, local_box, require, review_context

    require(
        isinstance(entries, dict) and set(entries) <= products.keys(),
        "unknown water closet",
    )
    shared = {}
    for a in entries.values():
        if isinstance(a, dict):
            for role in ("seat", *BARS):
                key = a.get(role)
                if isinstance(key, str):
                    shared[key] = shared.get(key, 0) + 1
    facts, details = [], {}
    for guid, a in sorted(entries.items()):
        require(isinstance(a, dict), "supply a water closet geometry record")
        trace = details[guid] = {}
        # Lean decodes the record strictly, so mistyped context is withheld.
        record = {
            k: a.get(k) if isinstance(a.get(k), kind) else None
            for kind, keys in (
                (str, ("recordRef", "unitBasis")),
                (bool, REVIEWED),
            )
            for k in keys
        }
        try:
            require(
                surveyed is True,
                "verify the complete survey and every discipline in the model",
            )
            require(
                all(shared.get(a.get(role), 1) == 1 for role in ("seat", *BARS)),
                "assign each seat and grab bar to one fixture",
            )
            marker = (compartment_markers or {}).get(guid)
            readings = _survey(
                guid, a, products, boxes, trace, require, local_box, marker
            )
            if marker is not None:
                trace["compartmentMarker"] = marker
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
