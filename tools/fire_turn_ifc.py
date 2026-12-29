"""Measure a nominated IFC4 FireAccessTurn annotation in its local XY plane.

The caller binds the annotation to a reviewed road and supplies survey errors.
The reading includes conversion, rounding and the declared context precision.
"""

from fractions import Fraction
from math import ceil, isfinite, sin, tau, ulp

if __package__:
    from .building_ifc import position, require, rotate
else:
    from building_ifc import position, require, rotate


def _coordinates(point, dimension):
    coords = point.Coordinates
    require(
        point.is_a("IfcCartesianPoint")
        and len(coords) == dimension
        and all(type(n) is float for n in coords),
        "supply numeric Cartesian coordinates of the correct dimension",
    )
    return coords


def _direction(ref):
    ratios = ref.DirectionRatios
    require(
        ref.is_a("IfcDirection") and all(type(n) is float for n in ratios),
        "supply numeric direction ratios",
    )
    return ratios


def _position(frame, scale):
    require(
        frame is not None
        and frame.is_a("IfcAxis2Placement3D")
        and (frame.Axis is None) == (frame.RefDirection is None),
        "supply an upright 3D placement with both axes or neither",
    )
    _coordinates(frame.Location, 3)
    if frame.Axis is not None:
        _direction(frame.Axis)
        _direction(frame.RefDirection)
    return position(frame, scale)


def _scale(model, context):
    (project,) = model.by_type("IfcProject")
    units = project.UnitsInContext.Units
    (length,) = [u for u in units if getattr(u, "UnitType", None) == "LENGTHUNIT"]
    (angle,) = [u for u in units if getattr(u, "UnitType", None) == "PLANEANGLEUNIT"]
    require(
        length.is_a("IfcSIUnit")
        and length.Name == "METRE"
        and length.Prefix in (None, "MILLI")
        and angle.is_a("IfcSIUnit")
        and angle.Name == "RADIAN"
        and angle.Prefix is None,
        "use metres or millimetres and radians",
    )
    scale = 1000 if length.Prefix else 1000000
    require(
        project.RepresentationContexts == (context,)
        and context.is_a() == "IfcGeometricRepresentationContext"
        and context.CoordinateSpaceDimension == 3
        and _position(context.WorldCoordinateSystem, scale) == (0, 0, 0, 0),
        "use the project's identity model context",
    )
    return scale


def _frame(placement, scale):
    x = y = z = turns = 0
    seen = set()
    while placement is not None:
        require(
            placement.is_a("IfcLocalPlacement") and placement.id() not in seen,
            "unsupported or circular placement",
        )
        seen.add(placement.id())
        dx, dy, dz, angle = _position(placement.RelativePlacement, scale)
        x, y = rotate(x, y, angle)
        x, y, z, turns = x + dx, y + dy, z + dz, (turns + angle) % 4
        placement = placement.PlacementRelTo
    return x, y, z, turns


def _parameter(trim):
    require(
        len(trim) == 1 and trim[0].is_a("IfcParameterValue"),
        "use one angular parameter per trim",
    )
    value = trim[0].wrappedValue
    require(
        type(value) is float and 0 <= value < tau, "use angles in a single revolution"
    )
    return value


def _arc(curve, scale, frame):
    require(
        curve.is_a("IfcTrimmedCurve")
        and curve.BasisCurve.is_a("IfcCircle")
        and curve.MasterRepresentation == "PARAMETER"
        and type(curve.SenseAgreement) is bool,
        "use parameter-trimmed circular arcs with explicit sense",
    )
    start, end = _parameter(curve.Trim1), _parameter(curve.Trim2)
    require(start != end, "resolve zero or full-circle sweep")
    circle = curve.BasisCurve
    require(type(circle.Radius) is float and circle.Radius > 0, "use positive radii")
    radius = Fraction(str(circle.Radius)) * scale
    plane = circle.Position
    require(plane.is_a("IfcAxis2Placement2D"), "use circles in local XY")
    ref = plane.RefDirection
    direction = _direction(ref) if ref is not None else (1, 0)
    require(
        direction in ((1, 0), (0, 1), (-1, 0), (0, -1)),
        "use cardinal circle axes",
    )
    x, y, z, turns = frame
    u, v = (Fraction(str(n)) * scale for n in _coordinates(plane.Location, 2))
    u, v = rotate(u, v, turns)
    extent = (rotate(*direction, turns), start, end, curve.SenseAgreement)
    return radius, (x + u, y + v, z), extent


def _reading(radius, scale, precision):
    # STEP decimals can round to an exact integer when parsed as binary64.
    # Allow for both parsing and the shortest decimal round trip.
    conversion = 2 * Fraction(ulp(float(radius / scale))) * scale
    value = int(radius)
    return {"value": value, "error": ceil(radius - value + conversion + precision)}


def measure(product, trace):
    """Return ordered radius intervals in µm and exact centre agreement."""
    try:
        require(
            product.is_a("IfcAnnotation")
            and product.file.schema == "IFC4"
            and product.ObjectType == "FireAccessTurn"
            and product.ObjectPlacement
            and product.Representation.is_a("IfcProductDefinitionShape")
            and not product.IsDecomposedBy
            and not product.IsNestedBy
            and not product.IsTypedBy,
            "identify a placed IFC4 FireAccessTurn annotation",
        )
        (rep,) = product.Representation.Representations
        require(
            rep.is_a("IfcShapeRepresentation")
            and rep.RepresentationIdentifier == "Axis"
            and rep.RepresentationType == "Curve2D"
            and len(rep.Items) == 2,
            "supply exactly two 2D axis curves",
        )
        scale = _scale(product.file, rep.ContextOfItems)
        tolerance = rep.ContextOfItems.Precision
        require(
            type(tolerance) is float and isfinite(tolerance) and tolerance > 0,
            "declare positive model precision",
        )
        precision = Fraction(str(tolerance)) * scale
        frame = _frame(product.ObjectPlacement, scale)
        (inside, a, extent), (outside, b, other) = sorted(
            _arc(item, scale, frame) for item in rep.Items
        )
        require(extent == other, "match the angular extents and traversal sense")
        chord = 2 * float(inside) * sin(abs(extent[2] - extent[1]) / 2)
        require(chord > precision, "resolve indistinguishable arc endpoints")
        # Even if the centres differ, inside and outside have a unique order
        # when one supporting circle lies strictly inside the other.
        require(
            (a[0] - b[0]) ** 2 + (a[1] - b[1]) ** 2 < (outside - inside) ** 2,
            "resolve coincident, touching or non-nested circles",
        )
        trace.update(
            insideCenterUm=list(map(str, a)),
            outsideCenterUm=list(map(str, b)),
            insideRadiusUm=str(inside),
            outsideRadiusUm=str(outside),
            referenceDirection=list(extent[0]),
            trimRadians=list(extent[1:3]),
            senseAgreement=extent[3],
        )
        return {
            "insideUm": _reading(inside, scale, precision),
            "outsideUm": _reading(outside, scale, precision),
            "commonCenter": a == b,
        }
    except (AttributeError, IndexError, TypeError, RuntimeError, OverflowError) as exc:
        raise ValueError("invalid turn survey geometry") from exc
