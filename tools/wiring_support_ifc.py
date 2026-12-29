"""Measure support spacing on a reviewed straight IFC4 cable or conduit axis.

Each WiringSupport marker is assigned directly to the run. Its placement origin
defines its station. The manifest confirms the complete list of support GlobalIds
and supplies an additional absolute error in micrometres per station.
"""

import re
from collections import Counter
from fractions import Fraction
from math import ceil, isqrt, ulp

if __package__:
    from .building_ifc import require, rotate
    from .park_lot_ifc import _coordinates, _position, _project
else:
    from building_ifc import require, rotate
    from park_lot_ifc import _coordinates, _position, _project


def _inventory(run, ids):
    require(isinstance(ids, list) and ids, "list every wiring support GlobalId")
    keys = [run.GlobalId, *ids]
    counts = Counter(obj.GlobalId for obj in run.file.by_type("IfcRoot"))
    links = run.ReferencedBy
    keys.extend(link.GlobalId for link in links)
    require(
        all(
            isinstance(key, str)
            and re.fullmatch(r"[0-3][0-9A-Za-z_$]{21}", key)
            and counts[key] == 1
            for key in keys
        )
        and len(set(keys)) == len(keys),
        "identify the run, supports and assignments by distinct unique GlobalIds",
    )
    markers = []
    for link in links:
        require(
            link.is_a() == "IfcRelAssignsToProduct"
            and link.RelatingProduct == run
            and link.RelatedObjects,
            "assign supports directly to the run",
        )
        for obj in link.RelatedObjects:
            require(
                obj.is_a("IfcDiscreteAccessory")
                and obj.PredefinedType == "USERDEFINED"
                and obj.ObjectType == "WiringSupport"
                and not obj.IsTypedBy
                and not obj.IsDecomposedBy
                and not obj.IsNestedBy
                and not obj.Decomposes
                and not obj.Nests
                and not obj.ReferencedBy
                and [r for r in obj.HasAssignments if r.is_a("IfcRelAssignsToProduct")]
                == [link],
                "use unambiguous WiringSupport markers assigned to one run",
            )
            markers.append(obj)
    require(
        len(markers) == len(ids) and {obj.GlobalId for obj in markers} == set(ids),
        "match every listed support to exactly one assignment",
    )
    return markers


def _world(placement, scale, point=None):
    """Transform an axis point or a marker origin, bounding 3D conversion error."""
    require(placement is not None, "place the run and each support")
    x = y = z = error = 0
    if point is not None:
        coords = _coordinates(point)
        x, y, z = (Fraction(str(n)) * scale for n in coords)
        error = Fraction(max(map(ulp, coords)))
    seen = set()
    while placement is not None:
        require(
            placement.is_a("IfcLocalPlacement") and placement.id() not in seen,
            "resolve unsupported or circular placement",
        )
        seen.add(placement.id())
        frame = placement.RelativePlacement
        dx, dy, dz, turns = _position(frame, scale)
        error += Fraction(max(map(ulp, frame.Location.Coordinates)))
        x, y = rotate(x, y, turns)
        x, y, z = x + dx, y + dy, z + dz
        placement = placement.PlacementRelTo
    # Two ulps for STEP parsing and decimal round trip, then sqrt(3) < 2
    # to bound Euclidean displacement from the largest component error.
    return (x, y, z), 4 * scale * error


def _axis(run, context, scale):
    shape = run.Representation
    (rep,) = shape.Representations
    (line,) = rep.Items
    require(
        shape.is_a("IfcProductDefinitionShape")
        and rep.is_a("IfcShapeRepresentation")
        and rep.ContextOfItems == context
        and rep.RepresentationIdentifier == "Axis"
        and rep.RepresentationType == "Curve3D"
        and line.is_a("IfcPolyline")
        and len(line.Points) == 2,
        "supply one two-point 3D Axis polyline in the project context",
    )
    return [_world(run.ObjectPlacement, scale, point) for point in line.Points]


def _interval(square, allowance):
    """Enclose sqrt(square) plus or minus allowance without floating point."""
    value = isqrt(int(square))
    error = ceil(allowance)
    if (value + error - allowance) ** 2 < square:
        error += 1
    return {"value": value, "error": error}


def supports(product, entry, trace):
    """Return the largest consecutive support gap and the larger end gap in µm."""
    try:
        require(
            product.file.schema == "IFC4"
            and (
                product.is_a("IfcCableSegment")
                or (
                    product.is_a("IfcCableCarrierSegment")
                    and product.PredefinedType == "CONDUITSEGMENT"
                )
            )
            and not product.IsTypedBy
            and not product.IsDecomposedBy
            and all(
                p.is_a("IfcDistributionPort")
                for rel in product.IsNestedBy
                for p in rel.RelatedObjects
            )
            and not any(
                r.is_a("IfcRelAssignsToProduct") for r in product.HasAssignments
            ),
            "identify a single IFC4 cable segment or conduit",
        )
        extra = entry.get("stationErrorUm")
        require(
            entry.get("supportsConfirmed") is True
            and type(extra) is int
            and extra >= 0
            and not {"longestGapUm", "furthestEndUm", "stationsUm"}.intersection(entry),
            "confirm the complete support inventory and station error without overrides",
        )
        markers = _inventory(product, entry.get("supports"))
        context, scale_mm, precision_mm = _project(product.file)
        scale = 1000 * scale_mm
        (start, e0), (end, e1) = _axis(product, context, scale)
        delta = tuple(b - a for a, b in zip(start, end))
        square = sum(d * d for d in delta)
        # As for conversion, bound the 3D norm of the context precision.
        precision = 2 * 1000 * precision_mm
        require(square > (2 * precision + e0 + e1) ** 2, "resolve distinct axis ends")
        axis = max(range(3), key=lambda i: abs(delta[i]))
        conversion = max(e0, e1)
        stations = {}
        for marker in markers:
            point, error = _world(marker.ObjectPlacement, scale)
            conversion = max(conversion, error)
            t = (point[axis] - start[axis]) / delta[axis]
            require(
                0 <= t <= 1
                and all(a + t * d == p for a, d, p in zip(start, delta, point))
                and t not in stations,
                "place distinct support origins on the finite run axis",
            )
            stations[t] = marker.GlobalId

        # Fractions of one straight axis preserve order and avoid rounding stations.
        # Every candidate distance uses two stations, so the same error bounds
        # the maximum even if a different gap becomes the longest.
        ordered = sorted(stations)
        allowance = 2 * (extra + precision + conversion)
        end_gap = max(ordered[0], 1 - ordered[-1])
        gaps = [ordered[i] - ordered[i - 1] for i in range(1, len(ordered))]
        result = {
            "longestGapUm": _interval(square * max(gaps) ** 2, allowance)
            if gaps
            else {"value": 0, "error": 0},
            "furthestEndUm": _interval(square * end_gap**2, allowance),
        }
        trace["supportFractions"] = {stations[t]: str(t) for t in ordered}
        return result
    except (AttributeError, IndexError, TypeError, RuntimeError, OverflowError) as exc:
        raise ValueError("invalid IFC wiring support survey") from exc
