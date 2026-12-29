"""Measure one reviewed LiftRoofWalkway and the slope of its linked IFC4 roof.

The manifest adds roof (the IfcRoof GlobalId), surveyConfirmed, widthErrorUm
and slopeErrorMilliDegrees (absolute survey errors) to review_context.
The walkway is an IfcSlab, USERDEFINED, ObjectType LiftRoofWalkway, whose Body
is the clear envelope: one upright centered rectangular extrusion. By the
reviewed convention its local Y dimension is the clear width. The roof carries
one Axis Curve3D polyline of two points along the fall line. Both placements
are upright and cardinal, so neither the width nor the slope depends on them.
No threshold is applied here.
"""

import re
from collections import Counter
from fractions import Fraction
from math import atan2, ceil, degrees, isqrt, sqrt, ulp

if __package__:
    from .building_ifc import box, require, review_context
    from .park_lot_ifc import _coordinates, _frame, _project
else:
    from building_ifc import box, require, review_context
    from park_lot_ifc import _coordinates, _frame, _project

FIELDS = {"roof", "surveyConfirmed", "widthErrorUm", "slopeErrorMilliDegrees"}


def _width(obj, context, scale, precision):
    require(
        not obj.HasOpenings
        and not obj.HasProjections
        and not obj.IsDecomposedBy
        and not obj.IsNestedBy
        and not obj.IsTypedBy,
        "model the clear envelope as one intact untyped solid",
    )
    _frame(obj.ObjectPlacement, scale)
    depth = box(obj, scale, context)[5]
    (rep,) = obj.Representation.Representations
    (solid,) = rep.Items
    y = solid.SweptArea.YDim
    require(type(y) is float, "use a real clear width")
    # Two faces at the model precision, plus two ulps for STEP parsing and
    # the decimal conversion of the one dimension read.
    return depth, 2 * precision + 2 * scale * Fraction(ulp(y))


def _fall(roof, context, scale, precision):
    _frame(roof.ObjectPlacement, scale)
    shape = roof.Representation
    require(shape.is_a("IfcProductDefinitionShape"), "give the roof its own fall line")
    (rep,) = [r for r in shape.Representations if r.RepresentationIdentifier == "Axis"]
    (line,) = rep.Items
    require(
        rep.is_a("IfcShapeRepresentation")
        and rep.ContextOfItems == context
        and rep.RepresentationType == "Curve3D"
        and line.is_a("IfcPolyline")
        and len(line.Points) == 2,
        "supply one two-point 3D Axis polyline in the project context",
    )
    ends = [_coordinates(point) for point in line.Points]
    (ax, ay, az), (bx, by, bz) = (
        tuple(Fraction(str(n)) * scale for n in end) for end in ends
    )
    rise = abs(bz - az)
    run = (bx - ax) ** 2 + (by - ay) ** 2
    require(run > 0, "resolve a fall line with horizontal run")
    # Each end may move by the model precision plus two ulps per coordinate,
    # and sqrt(3) < 2 bounds the 3D displacement by the largest component.
    moved = precision + 4 * scale * Fraction(max(ulp(n) for end in ends for n in end))
    length = isqrt(int(run + rise * rise))
    require(
        length > 2 * moved, "resolve distinct fall line ends at the model precision"
    )
    # The ends' relative displacement is at most 2 * moved, so the direction
    # turns by at most asin(2 * moved / length) <= (pi / 2)(2 * moved / length)
    # radians. The slope is the complement of the angle to vertical, so it
    # changes by no more. In millidegrees that is 180000 * moved / length.
    return rise, run, length, 180000 * moved / length


def lift_roof(obj, entry, trace):
    """Return the walkway clear width in µm and the roof slope in millidegrees."""
    try:
        require(
            isinstance(entry, dict)
            and isinstance(trace, dict)
            and set(entry) - review_context(entry).keys() == FIELDS
            and entry["surveyConfirmed"] is True
            and all(
                type(entry[key]) is int and entry[key] >= 0
                for key in ("widthErrorUm", "slopeErrorMilliDegrees")
            ),
            "confirm the walkway and roof survey with both errors and no overrides",
        )
        require(
            obj.file.schema == "IFC4"
            and obj.is_a() == "IfcSlab"
            and obj.PredefinedType == "USERDEFINED"
            and obj.ObjectType == "LiftRoofWalkway",
            "select one IFC4 LiftRoofWalkway slab",
        )
        keys = [obj.GlobalId, entry["roof"]]
        counts = Counter(o.GlobalId for o in obj.file.by_type("IfcRoot"))
        require(
            all(
                isinstance(key, str)
                and re.fullmatch(r"[0-3][0-9A-Za-z_$]{21}", key)
                and counts[key] == 1
                for key in keys
            )
            and keys[0] != keys[1],
            "identify the walkway and roof by distinct unique GlobalIds",
        )
        roof = obj.file.by_guid(entry["roof"])
        require(roof.is_a() == "IfcRoof", "link the walkway to one IfcRoof")
        context, scale_mm, precision_mm = _project(obj.file)
        scale, precision = 1000 * scale_mm, 1000 * precision_mm
        width, allowance = _width(obj, context, scale, precision)
        rise, run, length, turn = _fall(roof, context, scale, precision)
        clear = round(width)
        slope = round(1000 * degrees(atan2(float(rise), sqrt(float(run)))))
        require(0 <= slope <= 90000, "resolve the roof slope")
        readings = {
            "clearWidthUm": {
                "value": clear,
                "error": entry["widthErrorUm"] + ceil(abs(width - clear) + allowance),
            },
            # One millidegree covers rounding and the floating point evaluation.
            "slopeMilliDegrees": {
                "value": slope,
                "error": entry["slopeErrorMilliDegrees"] + ceil(turn) + 1,
            },
        }
        trace.update(
            roof=roof.GlobalId,
            fallRiseUm=str(rise),
            fallLengthUm=length,
            widthErrorUm=entry["widthErrorUm"],
            slopeErrorMilliDegrees=entry["slopeErrorMilliDegrees"],
        )
        return readings
    except (
        AttributeError,
        IndexError,
        KeyError,
        TypeError,
        RuntimeError,
        OverflowError,
    ) as exc:
        raise ValueError("invalid IFC lift roof walkway survey") from exc
