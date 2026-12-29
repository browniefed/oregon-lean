"""Measure a reviewed IFC4 lot boundary and the union of its occupied rectangles.

The nominated IfcSite directly contains one ParkLotBoundary and one or more
ParkDwellingFootprint annotations, plus any ParkAccessoryFootprint annotations.
The manifest names their GlobalIds in lotBoundary, dwellingFootprints and
accessoryFootprints (an explicit list even when empty). lotAndFootprintsConfirmed
attests to the entire inventory. Both area errors are absolute integer mm².
"""

import re
from collections import Counter
from fractions import Fraction
from math import ceil, isfinite, ulp

if __package__:
    from .building_ifc import position, rectangle_union, require, rotate
else:
    from building_ifc import position, rectangle_union, require, rotate


BOUNDARY = "ParkLotBoundary"
DWELLING = "ParkDwellingFootprint"
ACCESSORY = "ParkAccessoryFootprint"


def _inventory(site, entry):
    boundary = entry.get("lotBoundary")
    dwellings = entry.get("dwellingFootprints")
    accessories = entry.get("accessoryFootprints")
    require(
        entry.get("lotAndFootprintsConfirmed") is True
        and isinstance(dwellings, list)
        and dwellings
        and isinstance(accessories, list)
        and not {"lotMm2", "occupiedMm2"}.intersection(entry),
        "confirm the lot boundary and complete dwelling and accessory inventories",
    )
    ids = [site.GlobalId, boundary, *dwellings, *accessories]
    counts = Counter(obj.GlobalId for obj in site.file.by_type("IfcRoot"))
    require(
        all(
            isinstance(key, str)
            and re.fullmatch(r"[0-3][0-9A-Za-z_$]{21}", key)
            and counts[key] == 1
            for key in ids
        )
        and len(set(ids)) == len(ids),
        "identify distinct survey occurrences by unique GlobalId",
    )
    expected = {boundary: BOUNDARY}
    expected.update(dict.fromkeys(dwellings, DWELLING))
    expected.update(dict.fromkeys(accessories, ACCESSORY))
    markers = []
    for link in site.ContainsElements:
        for obj in link.RelatedElements:
            if not obj.is_a("IfcAnnotation"):
                require(
                    obj.ObjectType not in (BOUNDARY, DWELLING, ACCESSORY),
                    "use annotations for all lot surveys",
                )
                continue
            require(
                obj.GlobalId in expected
                and obj.ObjectType == expected[obj.GlobalId]
                and len(obj.ContainedInStructure) == 1
                and not obj.IsTypedBy
                and not obj.ReferencedBy
                and not any(
                    rel.is_a("IfcRelReferencedInSpatialStructure")
                    for rel in site.file.get_inverse(obj)
                )
                and not obj.Decomposes
                and not obj.Nests
                and not obj.IsDecomposedBy
                and not obj.IsNestedBy,
                "resolve unlisted, misclassified or ambiguous lot annotations",
            )
            markers.append(obj)
    require(
        len(markers) == len(expected)
        and {obj.GlobalId for obj in markers} == expected.keys(),
        "match every reviewed annotation to the directly containing lot",
    )
    return markers


def _coordinates(point):
    coords = point.Coordinates
    require(
        point.is_a("IfcCartesianPoint")
        and len(coords) == 3
        and all(type(n) is float and isfinite(n) for n in coords),
        "use finite 3D Cartesian survey coordinates",
    )
    return coords


def _position(frame, scale):
    require(
        frame.is_a("IfcAxis2Placement3D")
        and (frame.Axis is None) == (frame.RefDirection is None)
        and all(
            axis.is_a("IfcDirection")
            and all(type(n) is float for n in axis.DirectionRatios)
            for axis in (frame.Axis, frame.RefDirection)
            if axis is not None
        ),
        "use upright cardinal placements with both directions or neither",
    )
    _coordinates(frame.Location)
    return position(frame, scale)


def _project(model):
    (project,) = model.by_type("IfcProject")
    (unit,) = [u for u in project.UnitsInContext.Units if getattr(u, "UnitType", None) == "LENGTHUNIT"]
    require(
        unit.is_a("IfcSIUnit")
        and unit.Name == "METRE"
        and unit.Prefix in (None, "MILLI"),
        "declare one project length unit in metres or millimetres",
    )
    scale = 1000 if unit.Prefix is None else 1
    (context,) = project.RepresentationContexts
    precision = context.Precision
    require(
        context.is_a() == "IfcGeometricRepresentationContext"
        and context.CoordinateSpaceDimension == 3
        and _position(context.WorldCoordinateSystem, scale) == (0, 0, 0, 0)
        and type(precision) is float
        and isfinite(precision)
        and precision > 0,
        "use an identity 3D project context with explicit positive precision",
    )
    return context, scale, Fraction(str(precision)) * scale


def _conversion(coords, scale):
    # Allow for STEP parsing and the shortest decimal round trip in either axis.
    return 2 * scale * Fraction(max(ulp(coords[0]), ulp(coords[1])))


def _frame(placement, scale):
    require(placement is not None, "place the site and each survey annotation")
    x = y = z = turns = error = 0
    seen = set()
    while placement is not None:
        require(
            placement.is_a("IfcLocalPlacement") and placement.id() not in seen,
            "resolve unsupported or circular placement",
        )
        seen.add(placement.id())
        frame = placement.RelativePlacement
        dx, dy, dz, angle = _position(frame, scale)
        error += _conversion(frame.Location.Coordinates, scale)
        x, y = rotate(x, y, angle)
        x, y, z, turns = x + dx, y + dy, z + dz, (turns + angle) % 4
        placement = placement.PlacementRelTo
    return x, y, z, turns, error


def _rectangle(obj, context, scale, precision):
    shape = obj.Representation
    (rep,) = shape.Representations
    (line,) = rep.Items
    require(
        shape.is_a("IfcProductDefinitionShape")
        and rep.is_a("IfcShapeRepresentation")
        and rep.ContextOfItems == context
        and rep.RepresentationIdentifier == "Axis"
        and rep.RepresentationType == "Curve3D"
        and line.is_a("IfcPolyline")
        and len(line.Points) == 5,
        "supply one closed rectangular 3D Axis polyline in the project context",
    )
    x, y, z, turns, error = _frame(obj.ObjectPlacement, scale)
    coords = [_coordinates(point) for point in line.Points]
    error += precision + max(_conversion(p, scale) for p in coords)
    points = []
    for point in coords:
        u, v, w = (Fraction(str(n)) * scale for n in point)
        u, v = rotate(u, v, turns)
        points.append((x + u, y + v, z + w))
    xs, ys, zs = (set(axis) for axis in zip(*points))
    require(
        points[0] == points[-1]
        and len(set(points)) == 4
        and len(xs) == len(ys) == 2
        and len(zs) == 1
        and all(
            points[i][0] == points[i + 1][0] or points[i][1] == points[i + 1][1]
            for i in range(4)
        ),
        "verify four distinct cardinal corners in perimeter order on one plane",
    )
    left, right = sorted(xs)
    bottom, top = sorted(ys)
    require(
        min(right - left, top - bottom) > 2 * error,
        "resolve indistinguishable rectangle edges",
    )
    return (left, right, bottom, top), points[0][2], error


def _area(rectangles, error):
    require(type(error) is int and error >= 0, "verify absolute area error in mm²")

    # Bound the union itself so uncertainty at shared edges and overlaps is covered.
    def area(sign):
        return rectangle_union(
            [
                (x0 - sign * d, x1 + sign * d, y0 - sign * d, y1 + sign * d)
                for (x0, x1, y0, y1), _, d in rectangles
            ]
        )

    value = round(area(0))
    return {
        "value": value,
        "error": error + ceil(max(value - area(-1), area(1) - value)),
    }


def lot_areas(product, entry, trace):
    """Return integer mm² intervals for the site and its occupied footprint."""
    try:
        require(
            product.file.schema == "IFC4"
            and product.is_a("IfcSite")
            and product.CompositionType == "ELEMENT"
            and not product.IsTypedBy
            and not product.IsDecomposedBy
            and not product.IsNestedBy
            and not product.ReferencesElements
            and product.Representation is None,
            "identify a single untyped IFC4 lot site with direct survey coverage",
        )
        markers = _inventory(product, entry)
        context, scale, precision = _project(product.file)
        _frame(product.ObjectPlacement, scale)
        surveys = {
            obj.GlobalId: _rectangle(obj, context, scale, precision) for obj in markers
        }
        boundary = surveys[entry["lotBoundary"]]
        (left, right, bottom, top), plane, _ = boundary
        occupied = [
            surveys[obj.GlobalId] for obj in markers if obj.ObjectType != BOUNDARY
        ]
        require(
            all(
                z == plane and left <= a < b <= right and bottom <= c < d <= top
                for (a, b, c, d), z, _ in occupied
            ),
            "locate every footprint inside the lot in the common survey plane",
        )
        result = {
            "lotMm2": _area([boundary], entry.get("lotErrorMm2")),
            "occupiedMm2": _area(occupied, entry.get("occupiedErrorMm2")),
        }
        trace["rectanglesMm"] = {
            guid: list(map(str, rect)) for guid, (rect, _, _) in surveys.items()
        }
        return result
    except (AttributeError, IndexError, TypeError, RuntimeError, OverflowError) as exc:
        raise ValueError("invalid IFC lot survey") from exc
