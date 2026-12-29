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
WALL_CLASSES = ("IfcWall", "IfcCurtainWall")
PARTITION_CLASSES = (
    "IfcWall",
    "IfcPlate",
    "IfcMember",
    "IfcBuildingElementProxy",
    "IfcFurnishingElement",
)
GRAB_BAR_CLASSES = ("IfcRailing", "IfcDiscreteAccessory")
DISPENSER_CLASSES = ("IfcBuildingElementProxy", "IfcDiscreteAccessory")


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
    require(
        not obj.is_a("IfcSanitaryTerminal") or role == "waterCloset",
        "separate mixed or unclassified fixtures for review",
    )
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
            any(obj.is_a(kind) for kind in DISPENSER_CLASSES)
            and obj.ObjectType == "PaperDispenser",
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

    if any(role in EXCLUDABLE_ROLES for role in roles.values()):
        require(a.get("exclusionsConfirmed") is True, "verify all excluded accessories")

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

    floor = a.get("floorOffsetUm")
    top = a.get("surveyTopUm")
    require(
        a.get("verticalLimitsConfirmed") is True
        and type(floor) is int
        and type(top) is int
        and floor <= 0
        and top > height,
        "confirm floor and full vertical survey limits relative to the pan base",
    )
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
                and z0 < top
                and z1 > floor
            ),
            "review the obstruction above, below or inside the fixture footprint",
        )
        projected[key] = (solid, cx, cy, x0, x1, y0, y1, z0, z1)

    left = right = front = spacing = None
    excluded = []
    corners = []
    walls = []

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

        if z0 >= top or z1 <= floor:
            continue
        across_pan = x0 < half_w and x1 > -half_w
        beside_pan = y0 < half_d and y1 > -half_d
        if role in EXCLUDABLE_ROLES:
            require(
                beside_pan and not across_pan,
                "verify accessories outside the side exclusion profile",
            )
            excluded.append(key)
            continue
        if beside_pan:
            if role == "wall":
                walls.append((x0, x1))
            target = "obstruction" if role == "waterCloset" else role
            if x1 <= -half_w:
                left = _pick(left, (-x1, target, key))
            elif x0 >= half_w:
                right = _pick(right, (x0, target, key))
        if y0 >= half_d:
            if across_pan:
                front = _pick(front, (y0 - half_d, key))
            else:
                corners.append((x0, x1, y0 - half_d))

    require(left is not None and right is not None, "verify both side boundaries")
    require(front is not None, "missing front boundary")
    require(spacing is not None, "missing similar neighboring water closet")
    for key in similar_ids:
        center = projected[key][1]
        require(
            not any(x0 < max(0, center) and x1 > min(0, center) for x0, x1 in walls),
            "do not pair fixtures across a room wall",
        )
    # A front corner outside the pan width can narrow the approach. There
    # is no assumed statutory corridor width in this measurement profile.
    require(
        not any(
            x0 < right[0] and x1 > -left[0] and gap < front[0]
            for x0, x1, gap in corners
        ),
        "review the front corner obstruction within the side boundaries",
    )
    side_best = min(left, right)

    def reading(value):
        require(value >= 0, "negative measurement")
        whole = int(value)
        return {"value": whole, "error": error + int(value != whole)}

    if isinstance(trace, dict):
        trace.update(
            serviceFace=face,
            serviceAngleQuarterTurns=angle,
            leftBoundary=left[2],
            leftDistanceUm=str(left[0]),
            rightBoundary=right[2],
            rightDistanceUm=str(right[0]),
            sideBoundary=side_best[2],
            sideTarget=side_best[1],
            frontBoundary=front[1],
            neighborFixture=spacing[1],
            frontDistanceUm=str(front[0]),
            spacingUm=str(spacing[0]),
            neighborFaces=neighbor_faces,
            floorOffsetUm=floor,
            surveyTopUm=top,
            frameUm=[str(x) for x in frame],
            excludedObjects=excluded,
        )

    return {
        "fixture": "waterCloset",
        "sideTarget": side_best[1],
        "sideUm": reading(side_best[0]),
        "frontUm": reading(front[0]),
        "hasNeighbor": True,
        "neighbor": "waterCloset",
        "spacingUm": reading(spacing[0]),
    }
