"""Measure adjacent GrayWaterMark stations on one straight IFC4 pipe.

The manifest adds marks (all annotation GlobalIds, including both ends),
marksConfirmed and errorUm (absolute survey error per station) to review_context.
Each annotation's own local placement origin is the mark, directly relative to
the pipe. The single Curve3D Axis must run straight without backtracking.
Distances are measured in the pipe frame, so common rigid transforms cancel.
"""

import re
from collections import Counter
from fractions import Fraction
from math import ulp

if __package__:
    from .building_ifc import require, review_context
    from .park_lot_ifc import _coordinates, _frame, _position, _project
    from .wiring_support_ifc import _interval
else:
    from building_ifc import require, review_context
    from park_lot_ifc import _coordinates, _frame, _position, _project
    from wiring_support_ifc import _interval


def _marks(pipe, ids):
    require(
        isinstance(ids, list) and len(ids) >= 2, "list all marks including both ends"
    )
    keys = [pipe.GlobalId, *ids]
    counts = Counter(obj.GlobalId for obj in pipe.file.by_type("IfcRoot"))
    require(
        all(
            isinstance(key, str)
            and re.fullmatch(r"[0-3][0-9A-Za-z_$]{21}", key)
            and counts[key] == 1
            for key in keys
        )
        and len(set(keys)) == len(keys),
        "identify the pipe and marks by distinct unique GlobalIds",
    )
    base = pipe.ObjectPlacement
    require(base.PlacesObject == (pipe,), "give the pipe its own placement")
    # Inspect descendants as well, so an intermediate frame cannot hide a mark.
    pending = list(base.ReferencedByPlacements)
    marks = []
    while pending:
        place = pending.pop()
        pending.extend(place.ReferencedByPlacements)
        for obj in place.PlacesObject:
            if not obj.is_a("IfcAnnotation"):
                require(obj.ObjectType != "GrayWaterMark", "use annotation marks")
                continue
            require(
                place.PlacementRelTo == base
                and place.PlacesObject == (obj,)
                and obj.ObjectType == "GrayWaterMark"
                and not obj.IsTypedBy
                and not obj.IsDeclaredBy
                and not obj.Decomposes
                and not obj.IsDecomposedBy
                and not obj.Nests
                and not obj.IsNestedBy
                and not obj.ReferencedBy
                and all(
                    link.RelatingProduct == pipe
                    for link in obj.HasAssignments
                    if link.is_a("IfcRelAssignsToProduct")
                ),
                "place each GrayWaterMark directly and exclusively on this pipe",
            )
            marks.append(obj)
    require(
        len(marks) == len(ids)
        and {mark.GlobalId for mark in marks} == set(ids)
        and all(
            obj in marks
            for link in pipe.ReferencedBy
            for obj in link.RelatedObjects
            if obj.is_a("IfcAnnotation")
        ),
        "reconcile every pipe annotation with the confirmed marks",
    )
    return marks


def _axis(pipe, context, scale):
    shape = pipe.Representation
    (rep,) = shape.Representations
    (line,) = rep.Items
    require(
        shape.is_a("IfcProductDefinitionShape")
        and rep.is_a("IfcShapeRepresentation")
        and rep.ContextOfItems == context
        and rep.RepresentationIdentifier == "Axis"
        and rep.RepresentationType == "Curve3D"
        and line.is_a("IfcPolyline")
        and len(line.Points) >= 2,
        "supply one 3D Axis polyline in the project context",
    )
    points = [
        tuple(Fraction(str(n)) * scale for n in _coordinates(point))
        for point in line.Points
    ]
    start = points[0]
    delta = tuple(b - a for a, b in zip(start, points[-1]))
    square = sum(d * d for d in delta)
    require(square > 0, "resolve distinct axis ends")
    axis = max(range(3), key=lambda i: abs(delta[i]))

    def station(point):
        t = (point[axis] - start[axis]) / delta[axis]
        require(
            0 <= t <= 1 and all(a + t * d == p for a, d, p in zip(start, delta, point)),
            "locate each vertex and mark on the finite straight pipe axis",
        )
        return t

    positions = list(map(station, points))
    require(
        positions == sorted(set(positions)),
        "resolve repeated or backtracking pipe vertices",
    )
    return square, station


def gray_mark(obj, entry, trace):
    """Return the longest adjacent mark gap and its absolute error in µm."""
    try:
        require(
            isinstance(entry, dict)
            and isinstance(trace, dict)
            and set(entry) - review_context(entry).keys()
            == {"marks", "marksConfirmed", "errorUm"}
            and entry["marksConfirmed"] is True
            and type(entry["errorUm"]) is int
            and entry["errorUm"] >= 0,
            "confirm the complete mark inventory and per-station error without overrides",
        )
        require(
            obj.file.schema == "IFC4" and obj.is_a() == "IfcPipeSegment",
            "select one IFC4 pipe segment",
        )
        context, scale_mm, precision_mm = _project(obj.file)
        scale = 1000 * scale_mm
        _frame(obj.ObjectPlacement, scale)
        marks = _marks(obj, entry["marks"])
        square, station = _axis(obj, context, scale)
        stations = {}
        conversion = 0
        for mark in marks:
            frame = mark.ObjectPlacement.RelativePlacement
            x, y, z, _ = _position(frame, scale)
            t = station((x, y, z))
            require(t not in stations, "resolve duplicate mark stations")
            stations[t] = mark.GlobalId
            # Two ulps for STEP parsing and decimal conversion, then sqrt(3) < 2
            # to bound 3D displacement by the largest component uncertainty.
            conversion = max(
                conversion,
                4 * scale * Fraction(max(map(ulp, frame.Location.Coordinates))),
            )
        require(0 in stations and 1 in stations, "mark both ends of the pipe")
        ordered = sorted(stations)
        gaps = [ordered[i] - ordered[i - 1] for i in range(1, len(ordered))]
        geometry = 2 * 1000 * precision_mm + conversion
        require(
            square * min(gaps) ** 2 > (2 * geometry) ** 2,
            "resolve distinct stations at the model precision",
        )
        # The same two-station allowance bounds every gap, including the maximum
        # if another pair becomes longest. Round only the final distance.
        allowance = 2 * (geometry + entry["errorUm"])
        reading = _interval(square * max(gaps) ** 2, allowance)
        trace.update(
            markFractions={stations[t]: str(t) for t in ordered},
            errorUm=entry["errorUm"],
        )
        return {"maxGapUm": reading}
    except (
        AttributeError,
        IndexError,
        KeyError,
        TypeError,
        RuntimeError,
        OverflowError,
    ) as exc:
        raise ValueError("invalid IFC gray water mark survey") from exc
