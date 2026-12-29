"""Measure reviewed IFC4 openings near one exhaust termination grille.

The exhaust and every nearby opening carry one exact rectangular extrusion.
All placements are signed permutations of the axes, so each body stays an
axis-aligned box in world coordinates. The manifest lists the GlobalIds of all
nearby openings (an explicit list even when empty), confirms that inventory
with openingsConfirmed and adds positionErrorUm, an absolute error in
micrometres for the position of each box. Only measurements are returned.
"""

from fractions import Fraction
from math import ceil, isfinite, ulp

if __package__:
    from .building_ifc import (
        inspection_record,
        occurrence_definitions,
        require,
        review_context,
    )
    from .ductless_disconnect_ifc import _local
    from .inspection_cycle_ifc import _identified
    from .park_lot_ifc import _coordinates, _project
    from .wiring_support_ifc import _interval
else:
    from building_ifc import (
        inspection_record,
        occurrence_definitions,
        require,
        review_context,
    )
    from ductless_disconnect_ifc import _local
    from inspection_cycle_ifc import _identified
    from park_lot_ifc import _coordinates, _project
    from wiring_support_ifc import _interval


EXHAUST = "OregonExhaustOpening"
NEARBY = "OregonNearbyOpening"
KINDS = {
    "gravity": "IfcAirTerminal",
    "mechanical": "IfcAirTerminal",
    "door": "IfcDoor",
    "window": "IfcWindow",
}
FLAGS = ("Combination", "Instructions", "LivingSpace")
SURVEY = {"openings", "openingsConfirmed", "positionErrorUm"}
UNSUPPORTED = "supply one exact rectangular Body extrusion in the project context"


def _axis(direction, size=3):
    """One signed coordinate axis, exactly."""
    ratios = direction.DirectionRatios
    require(
        direction.is_a("IfcDirection")
        and len(ratios) == size
        and all(type(n) is float for n in ratios)
        and sorted(map(abs, ratios)) == [0.0] * (size - 1) + [1.0],
        "use exact signed coordinate axes for every direction",
    )
    return tuple(int(n) for n in ratios)


def _frame(frame, scale):
    """Origin, column axes and float spacing of one orthogonal 3D placement."""
    require(
        frame.is_a("IfcAxis2Placement3D")
        and (frame.Axis is None) == (frame.RefDirection is None),
        "use 3D placements with both directions or neither",
    )
    coords = _coordinates(frame.Location)
    x, z = (1, 0, 0), (0, 0, 1)
    if frame.Axis is not None:
        z, x = _axis(frame.Axis), _axis(frame.RefDirection)
        require(not any(a and b for a, b in zip(x, z)), "use perpendicular axes")
    y = (
        z[1] * x[2] - z[2] * x[1],
        z[2] * x[0] - z[0] * x[2],
        z[0] * x[1] - z[1] * x[0],
    )
    origin = tuple(Fraction(str(n)) * scale for n in coords)
    return origin, (x, y, z), Fraction(max(map(ulp, coords)))


def _box(obj, context, scale):
    """World corners in µm, with a Euclidean bound on float conversion error."""
    shape = obj.Representation
    (rep,) = shape.Representations
    (solid,) = rep.Items
    profile = solid.SweptArea
    require(
        shape.is_a("IfcProductDefinitionShape")
        and rep.is_a() == "IfcShapeRepresentation"
        and rep.ContextOfItems == context
        and rep.RepresentationIdentifier == "Body"
        and rep.RepresentationType == "SweptSolid"
        and solid.is_a() == "IfcExtrudedAreaSolid"
        and profile.is_a() == "IfcRectangleProfileDef"
        and profile.ProfileType == "AREA",
        UNSUPPORTED,
    )
    sizes = (profile.XDim, profile.YDim, solid.Depth)
    require(all(type(n) is float and isfinite(n) and n > 0 for n in sizes), UNSUPPORTED)
    sweep = _axis(solid.ExtrudedDirection)
    require(sweep[:2] == (0, 0), "extrude along the solid axis")
    width, depth, height = (Fraction(str(n)) * scale for n in sizes)
    cx = cy = 0
    spacing = Fraction(max(map(ulp, sizes)))
    if profile.Position is not None:
        centre = profile.Position.Location
        require(
            profile.Position.is_a("IfcAxis2Placement2D")
            and centre.is_a("IfcCartesianPoint")
            and len(centre.Coordinates) == 2
            and all(type(n) is float and isfinite(n) for n in centre.Coordinates),
            UNSUPPORTED,
        )
        cx, cy = (Fraction(str(n)) * scale for n in centre.Coordinates)
        spacing += Fraction(max(map(ulp, centre.Coordinates)))
        turn = profile.Position.RefDirection
        if turn is not None and _axis(turn, 2)[1]:
            width, depth = depth, width
    low = (cx - width / 2, cy - depth / 2, min(0, sweep[2] * height))
    high = (cx + width / 2, cy + depth / 2, max(0, sweep[2] * height))
    frames = [] if solid.Position is None else [solid.Position]
    placement = obj.ObjectPlacement
    require(placement is not None, "place the exhaust and each nearby opening")
    seen = set()
    while placement is not None:
        require(
            placement.is_a("IfcLocalPlacement") and placement.id() not in seen,
            "resolve unsupported or circular placement",
        )
        seen.add(placement.id())
        frames.append(placement.RelativePlacement)
        placement = placement.PlacementRelTo
    # Overall dimensions refer to the element's local X and Z axes,
    # before its occurrence placement but after any solid placement.
    for index, frame in enumerate(frames):
        if index == int(solid.Position is not None) and obj.is_a() in (
            "IfcWindow",
            "IfcDoor",
        ):
            for dimension, axis in ((obj.OverallWidth, 0), (obj.OverallHeight, 2)):
                require(
                    dimension is None
                    or (
                        isfinite(dimension)
                        and dimension > 0
                        and Fraction(str(dimension)) * scale == high[axis] - low[axis]
                    ),
                    "reconcile the declared opening dimensions with its local body",
                )
        origin, axes, step = _frame(frame, scale)
        spacing += step
        ends = [
            tuple(
                o + sum(axis[i] * n for axis, n in zip(axes, point))
                for i, o in enumerate(origin)
            )
            for point in (low, high)
        ]
        low, high = tuple(map(min, *ends)), tuple(map(max, *ends))
    # Two ulps for STEP parsing and decimal round trip, then sqrt(3) < 2
    # to bound Euclidean displacement from the largest component error.
    return low, high, 4 * scale * spacing


def _plain(obj):
    return (
        not obj.IsTypedBy
        and not obj.IsDecomposedBy
        and not obj.Decomposes
        and not obj.Nests
        and not obj.HasOpenings
        and all(
            child.is_a("IfcDistributionPort")
            for rel in obj.IsNestedBy
            for child in rel.RelatedObjects
        )
    )


def _products(obj):
    return [r for r in obj.HasAssignments if r.is_a("IfcRelAssignsToProduct")]


def _inventory(exhaust, ids, ref, unique):
    """Match the listed openings to the single direct assignment, if any."""
    model = exhaust.file
    require(
        unique(exhaust)
        and exhaust.is_a() == "IfcAirTerminal"
        and exhaust.PredefinedType == "GRILLE"
        and _plain(exhaust)
        and not _products(exhaust)
        and not occurrence_definitions(exhaust, NEARBY),
        "identify a single untyped IFC4 exhaust grille",
    )
    _local(exhaust, EXHAUST, unique)
    objects = {}
    link = None
    if ids:
        (link,) = exhaust.ReferencedBy
        objects = {obj.GlobalId: obj for obj in link.RelatedObjects}
        require(
            unique(link, *objects.values())
            and link.is_a() == "IfcRelAssignsToProduct"
            and link.RelatingProduct == exhaust
            and len(objects) == len(link.RelatedObjects) == len(ids)
            and set(objects) == set(ids),
            "match every listed opening to one direct assignment on the exhaust",
        )
    else:
        require(not exhaust.ReferencedBy, "list every assigned nearby opening")
    surveys = set()
    for obj in objects.values():
        require(
            _plain(obj)
            and _products(obj) == [link]
            and not obj.ReferencedBy
            and not occurrence_definitions(obj, EXHAUST),
            "use unambiguous nearby openings assigned to one exhaust",
        )
        _local(obj, NEARBY, unique)
        (pset,) = occurrence_definitions(obj, NEARBY)
        surveys.add(pset.id())
    # A record for this survey on anything unlisted means an incomplete inventory.
    others = []
    for pset in model.by_type("IfcPropertySet"):
        if pset.Name == NEARBY and pset.id() not in surveys:
            require(
                not any(
                    prop.Name == "RecordRef"
                    and getattr(
                        getattr(prop, "NominalValue", None), "wrappedValue", None
                    )
                    == ref
                    for prop in pset.HasProperties or ()
                ),
                "list and assign every opening recorded for this survey",
            )
            (assignment,) = model.get_inverse(pset)
            (obj,) = assignment.RelatedObjects
            require(
                assignment.is_a("IfcRelDefinesByProperties")
                and unique(assignment, pset, obj)
                and _plain(obj)
                and obj.is_a() in KINDS.values(),
                "resolve the other opening survey",
            )
            others.append(obj)
    return objects, link, others


def _record(obj, ref, detail):
    record, _ = inspection_record(
        obj,
        NEARBY,
        ref,
        dict({"Kind": "IfcLabel"}, **dict.fromkeys(FLAGS, "IfcBoolean")),
        detail,
    )
    kind = record.get("kind")
    require(
        kind in KINDS
        and obj.is_a() == KINDS[kind]
        and (not obj.is_a("IfcAirTerminal") or obj.PredefinedType == "GRILLE")
        and (kind == "mechanical" or record.keys() == {"kind"}),
        "reconcile the opening kind with its IFC class and recorded fields",
    )
    return record


def _survey(product, entry, trace):
    model = product.file
    unique = _identified(model)
    require(
        model.schema == "IFC4"
        and entry.keys() == review_context(entry).keys() | SURVEY
        and entry["openingsConfirmed"] is True,
        "confirm the complete nearby opening inventory without overrides",
    )
    ids, extra, ref = entry["openings"], entry["positionErrorUm"], entry["recordRef"]
    require(
        isinstance(ids, list)
        and all(isinstance(key, str) for key in ids)
        and len({product.GlobalId, *ids}) == len(ids) + 1
        and type(extra) is int
        and extra >= 0
        and ref.strip(),
        "list each opening once and give a natural position error",
    )
    objects, link, others = _inventory(product, ids, ref, unique)
    context, scale_mm, precision_mm = _project(model)
    scale = 1000 * scale_mm
    # As for conversion, bound the 3D norm of the context precision.
    precision = 2 * 1000 * precision_mm

    def box(obj):
        low, high, conversion = _box(obj, context, scale)
        slack = precision + conversion
        require(
            min(b - a for a, b in zip(low, high)) > 2 * slack,
            "resolve indistinguishable box faces",
        )
        return low, high, extra + slack

    low, high, own = box(product)
    boxes = {product.GlobalId: (low, high)}
    details = {}
    openings = []
    for key in ids:
        obj = objects[key]
        details[key] = {}
        record = _record(obj, ref, details[key])
        near, far, other = box(obj)
        boxes[key] = (near, far)
        allowance = own + other
        # Every point of either box moves by at most its own bound, so the
        # closest distance and the vertical gap each move by at most the sum.
        square = sum(
            max(0, c - b, a - d) ** 2 for a, b, c, d in zip(low, high, near, far)
        )
        above = max(0, low[2] - far[2])
        value = round(above)
        reading = {
            "kind": record.pop("kind"),
            "distanceUm": _interval(square, allowance),
            "aboveUm": {
                "value": value,
                "error": ceil(allowance + abs(above - value)),
            },
        }
        reading.update(record)
        openings.append(reading)
    result = {"openings": openings}
    # Even a different private reference can describe an opening near this
    # outlet. Forward the closest conservative distance to Lean for review.
    if others:
        bounds = {}
        for obj in others:
            near, far, other = box(obj)
            square = sum(
                max(0, c - b, a - d) ** 2 for a, b, c, d in zip(low, high, near, far)
            )
            length = _interval(square, own + other)
            bounds[obj.GlobalId] = max(0, length["value"] - length["error"])
        trace["otherOpeningBoundsUm"] = bounds
        result["nearestOtherUm"] = min(bounds.values())
    trace["assignment"] = link.GlobalId if link else None
    trace["openings"] = details
    trace["boxesUm"] = {
        key: [list(map(str, corner)) for corner in corners]
        for key, corners in boxes.items()
    }
    return result


def exhaust_opening(product, entry, trace):
    """Return each listed opening's 3D distance and height below the exhaust."""
    try:
        return _survey(product, entry, trace)
    except (
        AttributeError,
        IndexError,
        KeyError,
        TypeError,
        RuntimeError,
        ArithmeticError,
    ) as exc:
        raise ValueError("invalid IFC exhaust opening survey") from exc
