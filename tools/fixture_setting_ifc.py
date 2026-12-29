"""Cardinal IFC4 clearance measurement for 2026 Oregon OPSC §402.5 fixture setting.

Source basis: 2026 OPSC Summary of Amendments and Significant Changes (Oregon BCD),
p. 25 of 95, §402.5 Setting and Exception (paper dispensers and accessibility grab
bars). Measures water closets in the same row using exact cardinal boxes from
tools/building_ifc.py without evaluating code thresholds.
"""

from fractions import Fraction
from math import isfinite

ROLES = frozenset(
    {
        "wall",
        "partition",
        "obstruction",
        "waterCloset",
        "grabBar",
        "paperDispenser",
    }
)
EXCLUDABLE_ROLES = frozenset({"grabBar", "paperDispenser"})
REAL_BOUNDARY_ROLES = frozenset({"wall", "partition", "obstruction", "waterCloset"})
WALL_CLASSES = ("IfcWall", "IfcCurtainWall")
PARTITION_CLASSES = (
    "IfcWall",
    "IfcPlate",
    "IfcMember",
    "IfcBuildingElementProxy",
    "IfcFurnishingElement",
)
GRAB_BAR_CLASSES = (
    "IfcRailing",
    "IfcBuildingElementProxy",
    "IfcDiscreteAccessory",
    "IfcFurnishingElement",
)
DISPENSER_CLASSES = (
    "IfcBuildingElementProxy",
    "IfcDiscreteAccessory",
    "IfcFurnishingElement",
)


def _exact(value, require):
    require(not isinstance(value, bool), "expected numeric coordinate")
    if isinstance(value, (int, Fraction)):
        return Fraction(value)
    if isinstance(value, float) and isfinite(value):
        return Fraction(str(value))
    require(False, "expected finite numeric coordinate")


def _exact_box(solid, require):
    require(
        isinstance(solid, (tuple, list)) and len(solid) == 7,
        "expected a 7-tuple box from building_ifc.box()",
    )
    x, y, z, turns, width, depth, height = solid
    require(type(turns) is int, "expected integer quarter-turns")
    x = _exact(x, require)
    y = _exact(y, require)
    z = _exact(z, require)
    width = _exact(width, require)
    depth = _exact(depth, require)
    height = _exact(height, require)
    require(min(width, depth, height) > 0, "nonpositive box dimension")
    return (x, y, z, turns, width, depth, height)


def _is_toilet_pan(obj):
    return obj.is_a("IfcSanitaryTerminal") and obj.PredefinedType == "TOILETPAN"


def _check_role_class(obj, role, require):
    if role == "waterCloset":
        require(
            _is_toilet_pan(obj),
            "waterCloset classification requires IfcSanitaryTerminal TOILETPAN",
        )
    elif role == "wall":
        require(
            any(obj.is_a(kind) for kind in WALL_CLASSES),
            "wall classification requires IfcWall or IfcCurtainWall",
        )
    elif role == "partition":
        require(
            any(obj.is_a(kind) for kind in PARTITION_CLASSES),
            "partition classification does not match IFC element class",
        )
    elif role == "grabBar":
        require(
            any(obj.is_a(kind) for kind in GRAB_BAR_CLASSES),
            "grabBar classification does not match IFC element class",
        )
    elif role == "paperDispenser":
        require(
            any(obj.is_a(kind) for kind in DISPENSER_CLASSES),
            "paperDispenser classification does not match IFC element class",
        )
    else:
        require(
            obj.is_a("IfcElement"),
            "obstruction classification requires an IfcElement",
        )


def _pick(current, candidate):
    if current is None or candidate < current:
        return candidate
    return current


def measure(guid, a, products, boxes, trace=None):
    """Measure side, front, and same-row center-to-center spacing for one WC.

    Returns a dict containing ``sideUm``, ``frontUm``, and ``spacingUm`` as
    ``{"value": int, "error": int}`` micrometre intervals, along with the
    governing ``sideTarget`` and fixture/neighbor identifications. Raises
    ``ValueError`` on missing review confirmations, unclassified solids,
    overlapping geometry, missing real side/front boundaries, or missing
    positively identified same-row neighboring water closet(s).
    """
    if __package__:
        from .building_ifc import local_box, require
    else:
        from building_ifc import local_box, require

    require(isinstance(a, dict), "expected a manifest entry dict")
    require(
        isinstance(products, dict) and isinstance(boxes, dict),
        "expected products and boxes dicts",
    )
    require(
        isinstance(guid, str) and guid in products and guid in boxes,
        "unknown subject fixture",
    )
    subject = products[guid]
    require(
        _is_toilet_pan(subject),
        "expected an IfcSanitaryTerminal with PredefinedType TOILETPAN",
    )
    if a.get("fixture") is not None:
        require(
            a["fixture"] == "waterCloset",
            "only waterCloset fixtures are supported",
        )

    face = a.get("face")
    require(face in ("+Y", "-Y"), "confirm the service face in the solid frame")
    require(
        a.get("inventoryConfirmed") is True,
        "confirm complete classification of surrounding solids",
    )
    error = a.get("uncertainty")
    require(
        type(error) is int and error >= 0,
        "provide a nonnegative integer uncertainty in micrometres",
    )

    roles = a.get("objects")
    other_ids = set(boxes) - {guid}
    require(
        isinstance(roles, dict)
        and set(roles) == other_ids
        and other_ids <= set(products)
        and all(role in ROLES for role in roles.values()),
        "classify every other solid in objects with a supported role",
    )

    has_excludable = any(role in EXCLUDABLE_ROLES for role in roles.values())
    exclusions = a.get("exclusionsConfirmed")
    if has_excludable:
        require(
            isinstance(exclusions, bool),
            "confirm review of grab bar and paper dispenser exclusions",
        )
        exclude_accessories = exclusions
    else:
        require(
            exclusions is None or isinstance(exclusions, bool),
            "exclusionsConfirmed must be boolean",
        )
        exclude_accessories = bool(exclusions)

    similar_ids = {key for key, role in roles.items() if role == "waterCloset"}
    require(
        bool(similar_ids),
        "positively identify at least one similar neighboring water closet",
    )
    neighbor_faces = a.get("neighborFaces")
    require(
        isinstance(neighbor_faces, dict) and set(neighbor_faces) == similar_ids,
        "confirm the service face for each similar neighboring water closet",
    )

    sx, sy, sz, sturns, width, depth, height = _exact_box(boxes[guid], require)
    angle = (sturns + (2 if face == "-Y" else 0)) % 4
    frame = (sx, sy, sz, angle, width, depth, height)
    half_w = width / 2
    half_d = depth / 2

    projected = {}
    for key in sorted(other_ids):
        role = roles[key]
        obj = products[key]
        _check_role_class(obj, role, require)
        solid = _exact_box(boxes[key], require)
        cx, cy, cz, ow, od, oh = local_box(frame, solid)
        x0, x1 = cx - ow / 2, cx + ow / 2
        y0, y1 = cy - od / 2, cy + od / 2
        z0, z1 = cz, cz + oh
        require(
            not (
                x0 < half_w
                and x1 > -half_w
                and y0 < half_d
                and y1 > -half_d
                and z0 < height
                and z1 > 0
            ),
            "solid overlaps subject fixture",
        )
        projected[key] = (solid, cx, cy, x0, x1, y0, y1, z0, z1)

    for key, (_, _, _, x0, x1, y0, y1, z0, z1) in projected.items():
        if roles[key] != "obstruction" or not _is_toilet_pan(products[key]):
            continue
        if not (z0 < height and z1 > 0 and y0 < half_d and y1 > -half_d):
            continue
        separated = False
        for barrier_id, (_, _, _, bx0, bx1, by0, by1, bz0, bz1) in projected.items():
            if barrier_id == key or roles[barrier_id] not in (
                "wall",
                "partition",
                "obstruction",
            ):
                continue
            if not (bz0 < height and bz1 > 0 and by0 < half_d and by1 > -half_d):
                continue
            if (x0 >= half_w and bx1 > half_w and bx0 < x0) or (
                x1 <= -half_w and bx0 < -half_w and bx1 > x1
            ):
                separated = True
                break
        require(
            separated,
            "reconcile adjacent toilet pan with waterCloset classification",
        )

    left_real = right_real = front_real = None
    left_eff = right_eff = front_eff = None
    spacing = None
    excluded = []

    for key in sorted(other_ids):
        role = roles[key]
        solid, cx, cy, x0, x1, y0, y1, z0, z1 = projected[key]

        if role == "waterCloset":
            nface = neighbor_faces[key]
            require(
                nface in ("+Y", "-Y"),
                "confirm neighbor service face in the solid frame",
            )
            nangle = (solid[3] + (2 if nface == "-Y" else 0)) % 4
            require(
                nangle == angle,
                "similar neighboring water closet must face the same direction",
            )
            require(
                z0 < height
                and z1 > 0
                and y0 < half_d
                and y1 > -half_d
                and (y0 == -half_d or cy == 0),
                "similar neighboring water closet must be aligned in the same row",
            )
            spacing = _pick(spacing, (abs(cx), key))

        if z0 >= height or z1 <= 0:
            continue

        is_accessory = role in EXCLUDABLE_ROLES
        if is_accessory and exclude_accessories:
            excluded.append(key)
            continue

        target_label = "obstruction" if role == "waterCloset" else role
        priority = 0 if role in REAL_BOUNDARY_ROLES else 1

        if y0 < half_d and y1 > -half_d:
            if x1 <= -half_w:
                cand = (-x1, priority, target_label, key)
                left_eff = _pick(left_eff, cand)
                if not is_accessory:
                    left_real = _pick(left_real, cand)
            elif x0 >= half_w:
                cand = (x0, priority, target_label, key)
                right_eff = _pick(right_eff, cand)
                if not is_accessory:
                    right_real = _pick(right_real, cand)

        if x0 < half_w and x1 > -half_w and y0 >= half_d:
            cand = (y0 - half_d, priority, key)
            front_eff = _pick(front_eff, cand)
            if not is_accessory:
                front_real = _pick(front_real, cand)

    require(left_real is not None, "missing real side boundary on left side")
    require(right_real is not None, "missing real side boundary on right side")
    require(front_real is not None, "missing real front boundary")
    require(spacing is not None, "missing similar neighboring water closet")

    side_best = _pick(left_eff, right_eff)

    def reading(value):
        require(value >= 0, "negative measurement")
        whole = int(value)
        return {"value": whole, "error": error + int(value != whole)}

    if isinstance(trace, dict):
        trace.update(
            serviceFace=face,
            serviceAngleQuarterTurns=angle,
            leftBoundary=left_eff[3],
            leftDistanceUm=str(left_eff[0]),
            rightBoundary=right_eff[3],
            rightDistanceUm=str(right_eff[0]),
            sideBoundary=side_best[3],
            sideTarget=side_best[2],
            frontBoundary=front_eff[2],
            neighborFixture=spacing[1],
            excludedObjects=excluded,
        )

    return {
        "fixture": "waterCloset",
        "sideTarget": side_best[2],
        "sideUm": reading(side_best[0]),
        "frontUm": reading(front_eff[0]),
        "hasNeighbor": True,
        "neighbor": "waterCloset",
        "spacingUm": reading(spacing[0]),
    }
