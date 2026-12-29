"""Measure one IFC4 duct segment that is verifiably a straight faceted tube.

Some exporters draw a round duct as a hollow prism: two concentric regular
polygons swept straight along an axis. This reads that one shape from a
triangle mesh and nothing else. Every welded vertex and every triangle must
match the tube, so a bent, tapered, twisted, eccentric, open or merely similar
mesh is left unread with the reason.

The result carries measurements of the drawn facets only: no names, tags, GUIDs
or other file text. It gives no diameter. The mesh does not say whether the
exporter put its corners, its flats or neither on the intended circle, so the
distances across flats and across corners are reported separately and neither
is the duct size. The axial span is the extent of this one body, not a run
length. Nothing here asserts compliance with any requirement.
"""

import json
import sys
from fractions import Fraction
from math import atan2, ceil, cos, hypot, isfinite, pi, sin

if __package__:
    from .building_ifc import require
    from .duct_profile_ifc import (
        AXES,
        _cross,
        _dot,
        _length_scale,
        _mix,
        _norm,
        _precision,
        _sub,
    )
else:
    from building_ifc import require
    from duct_profile_ifc import (
        AXES,
        _cross,
        _dot,
        _length_scale,
        _mix,
        _norm,
        _precision,
        _sub,
    )


UNSUPPORTED = "supply one closed straight concentric regular faceted tube"
# Fewer than six facets is a square or triangular tube. An odd count has no
# opposite flats. More than this many is refused rather than searched.
MIN_FACETS, MAX_FACETS = 6, 128
# Unwelded exports repeat each vertex once per face that meets it.
MAX_COPIES = 12


def _refuse(test, why):
    require(test, f"{UNSUPPORTED}: {why}")


def _mean(vectors):
    return tuple(sum(v[i] for v in vectors) / len(vectors) for i in range(3))


def _weld(item, tol):
    """Merge coordinates closer than the model tolerance into single vertices."""
    rows = item.Coordinates.CoordList
    _refuse(
        4 * MIN_FACETS <= len(rows) <= 4 * MAX_FACETS * MAX_COPIES,
        "the vertex count fits no supported tube",
    )
    points, owner, spread = [], [], 0.0
    for row in rows:
        try:
            p = tuple(float(v) for v in row)
        except (TypeError, ValueError):
            p = ()
        _refuse(
            len(p) == 3 and all(isfinite(v) for v in p),
            "a vertex is not a finite 3D point",
        )
        near = [i for i, q in enumerate(points) if _norm(_sub(p, q)) <= tol]
        _refuse(len(near) < 2, "a vertex sits within tolerance of two others")
        if not near:
            _refuse(
                len(points) < 4 * MAX_FACETS, "the vertex count fits no supported tube"
            )
            points.append(p)
            near = [len(points) - 1]
        spread = max(spread, _norm(_sub(p, points[near[0]])))
        owner.append(near[0])
    return points, owner, spread


def _triangles(item, owner):
    """Triangles as welded vertex indices, with every vertex in use."""
    remap = getattr(item, "PnIndex", None)
    triangles, used = [], set()
    for triangle in item.CoordIndex:
        _refuse(len(triangle) == 3, "a face is not a triangle")
        corner = []
        for index in triangle:
            if remap:
                _refuse(1 <= index <= len(remap), "a face names a missing vertex")
                index = remap[index - 1]
            _refuse(1 <= index <= len(owner), "a face names a missing vertex")
            used.add(index)
            corner.append(owner[index - 1])
        _refuse(len(set(corner)) == 3, "a triangle has no area")
        triangles.append(tuple(corner))
    _refuse(len(used) == len(owner), "a vertex belongs to no triangle")
    return triangles


def _fit(points, low, facets, tol):
    """Place every vertex on one ideal tube whose first end holds `low`.

    Returns each vertex's slot (end, ring, facet corner) and the ideal across-
    corner radii, apothem factor and length. Rings are 0 inside and 1 outside.
    """
    high = [i for i in range(len(points)) if i not in low]
    centre = _mean(points)
    run = _sub(_mean([points[i] for i in high]), _mean([points[i] for i in low]))
    length = _norm(run)
    _refuse(length > 16 * tol, "the two ends are closer than the precision resolves")
    axis = tuple(v / length for v in run)
    side = _cross(axis, AXES[min(range(3), key=lambda i: abs(axis[i]))])
    x = tuple(v / _norm(side) for v in side)
    y = _cross(axis, x)

    polar = []
    for i, p in enumerate(points):
        offset = _sub(p, centre)
        along, u, v = _dot(offset, axis), _dot(offset, x), _dot(offset, y)
        _refuse((along < 0) == (i in low), "the ends are not two flat rings")
        polar.append((along > 0, hypot(u, v), atan2(v, u)))
    half = sum(abs(_dot(_sub(p, centre), axis)) for p in points) / len(points)

    order = sorted(range(len(points)), key=lambda i: polar[i][1])
    inner, outer = order[: 2 * facets], order[2 * facets :]
    radii = [sum(polar[i][1] for i in ring) / len(ring) for ring in (inner, outer)]
    flat = cos(pi / facets)
    _refuse(
        (polar[outer[0]][1] - polar[inner[-1]][1]) * flat > 16 * tol,
        "there is no wall between a distinct bore and outside",
    )
    _refuse(
        2 * radii[0] * sin(pi / facets) > 16 * tol,
        "the bore facets are smaller than the precision resolves",
    )
    ring_of = {i: 0 for i in inner} | {i: 1 for i in outer}

    # One shared turn for all four rings: a twisted or offset ring cannot follow.
    turn = (
        atan2(
            sum(sin(facets * angle) for _, _, angle in polar),
            sum(cos(facets * angle) for _, _, angle in polar),
        )
        / facets
    )
    slots = []
    for i, (top, _, angle) in enumerate(polar):
        corner = round((angle - turn) * facets / (2 * pi)) % facets
        at = turn + 2 * pi * corner / facets
        radius = radii[ring_of[i]]
        ideal = _mix(
            centre,
            (half if top else -half, axis),
            (radius * cos(at), x),
            (radius * sin(at), y),
        )
        _refuse(
            _norm(_sub(points[i], ideal)) <= 4 * tol,
            "a vertex is off the straight concentric regular tube",
        )
        slots.append((int(top), ring_of[i], corner))
    _refuse(len(set(slots)) == len(slots), "two vertices claim one tube corner")
    return slots, radii, flat, 2 * half


def _locate(points, triangles, facets, tol):
    """Find the single end-to-end split of the vertices that fits a tube."""
    first = triangles[0][0]
    splits = set()
    # A tube wall always has an edge running straight from end to end.
    for other in {i for triangle in triangles if first in triangle for i in triangle}:
        rail = _sub(points[other], points[first])
        reach = _dot(rail, rail)
        if other == first or reach <= 0:
            continue
        low = set()
        for i, p in enumerate(points):
            part = _dot(_sub(p, points[first]), rail) / reach
            if abs(part) <= 0.25:
                low.add(i)
            elif abs(part - 1) > 0.25:
                break
        else:
            if len(low) == 2 * facets:
                splits.add(frozenset(low))
    _refuse(splits, "no edge runs between two flat ends")
    fits, reasons = [], []
    for low in sorted(splits, key=sorted):
        try:
            fits.append(_fit(points, low, facets, tol))
        except ValueError as failure:
            reasons.append(str(failure))
    if not fits:
        raise ValueError(reasons[0])
    _refuse(len(fits) == 1, "more than one axis explains the mesh")
    return fits[0]


def _surface(points, triangles, slots, facets):
    """Every wall and end panel is two triangles, and the whole is watertight."""
    panels, edges, volume = {}, set(), 0.0
    origin = points[0]
    for triangle in triangles:
        at = [slots[i] for i in triangle]
        corners = sorted({corner for _, _, corner in at})
        _refuse(
            len(corners) == 2
            and (corners[1] - corners[0] == 1 or corners == [0, facets - 1]),
            "a triangle does not lie on one facet",
        )
        start = corners[0] if corners[1] - corners[0] == 1 else corners[1]
        ends, rings = {end for end, _, _ in at}, {ring for _, ring, _ in at}
        # An end panel joins both rings at one end. A wall panel joins both
        # ends on one ring. Anything else cuts through the wall or the bore.
        _refuse(len(ends) + len(rings) == 3, "a triangle cuts through the tube")
        if len(ends) == 1:
            panel = ("end", at[0][0], start)
            seen = {(ring, corner != start) for _, ring, corner in at}
        else:
            panel = ("wall", at[0][1], start)
            seen = {(end, corner != start) for end, _, corner in at}
        (missing,) = {(i, j) for i in (0, 1) for j in (False, True)} - seen
        panels.setdefault(panel, []).append(missing)
        for a, b in zip(triangle, triangle[1:] + triangle[:1]):
            _refuse((a, b) not in edges, "the surface is not consistently wound")
            edges.add((a, b))
        a, b, c = (_sub(points[i], origin) for i in triangle)
        volume += _dot(a, _cross(b, c)) / 6
    _refuse(
        len(panels) == 4 * facets
        # The two halves of a panel leave out opposite corners of it.
        and all(
            len(halves) == 2
            and halves[0][0] != halves[1][0]
            and halves[0][1] != halves[1][1]
            for halves in panels.values()
        ),
        "a wall or end panel is missing, doubled or overlapped",
    )
    _refuse(
        all((b, a) in edges for a, b in edges),
        "the surface is not closed and manifold",
    )
    return abs(volume)


def _tube(item, tol):
    """Ranges of each drawn distance over every place the mesh repeats it."""
    _refuse(item.Closed is not False, "the face set declares itself open")
    points, owner, spread = _weld(item, tol)
    facets, rest = divmod(len(points), 4)
    _refuse(
        rest == 0 and MIN_FACETS <= facets <= MAX_FACETS and facets % 2 == 0,
        "the vertices are not four rings of an even count of six or more",
    )
    triangles = _triangles(item, owner)
    _refuse(len(triangles) == 8 * facets, "the triangle count fits no such tube")
    slots, radii, flat, length = _locate(points, triangles, facets, tol)
    volume = _surface(points, triangles, slots, facets)
    solid = facets / 2 * sin(2 * pi / facets) * (radii[1] ** 2 - radii[0] ** 2) * length
    _refuse(abs(volume - solid) < solid / 8, "the surface does not enclose the wall")

    at = {slot: points[i] for i, slot in enumerate(slots)}

    def gap(a, b):
        return _norm(_sub(a, b))

    def mid(end, ring, corner):
        return _mean([at[end, ring, corner], at[end, ring, (corner + 1) % facets]])

    def span(values, ideal):
        values = list(values) + [ideal]
        return min(values), max(values)

    opposite = [
        (end, corner, corner + facets // 2)
        for end in (0, 1)
        for corner in range(facets // 2)
    ]
    rings = [
        {
            "acrossFlats": span(
                (gap(mid(e, ring, a), mid(e, ring, b)) for e, a, b in opposite),
                2 * radii[ring] * flat,
            ),
            "acrossCorners": span(
                (gap(at[e, ring, a], at[e, ring, b]) for e, a, b in opposite),
                2 * radii[ring],
            ),
        }
        for ring in (0, 1)
    ]
    axial = span(
        (
            gap(at[0, ring, corner], at[1, ring, corner])
            for ring in (0, 1)
            for corner in range(facets)
        ),
        length,
    )
    return facets, rings, axial, spread


def faceted_duct_profile(duct, error_um):
    """Return system membership and facet distances for one IfcDuctSegment.

    Raises ValueError, with the reason, unless the body is provably the tube.
    """
    require(
        type(error_um) is int and error_um >= 0,
        "supply a non-negative integer survey error in micrometres",
    )
    require(
        hasattr(duct, "is_a") and duct.is_a("IfcDuctSegment"),
        "select one duct segment",
    )
    project, scale = _length_scale(duct.file)
    shapes = [
        shape
        for shape in (
            duct.Representation.Representations if duct.Representation else ()
        )
        if shape.RepresentationIdentifier == "Body"
    ]
    _refuse(
        duct.Representation is not None
        and duct.Representation.is_a("IfcProductDefinitionShape")
        and len(shapes) == 1
        and len(shapes[0].Items) == 1
        and not duct.HasOpenings,
        "the duct needs exactly one unvoided body item",
    )
    tol = _precision(shapes[0], project)
    (item,) = shapes[0].Items
    _refuse(item.is_a() == "IfcTriangulatedFaceSet", "the body is not a triangle mesh")
    facets, rings, axial, spread = _tube(item, tol)

    # Each end of a distance may sit one tolerance away, plus any weld offset.
    slack = 2 * (Fraction(repr(tol)) + Fraction(spread)) * scale

    def reading(span):
        low, high = (Fraction(v) * scale for v in span)
        value = round((low + high) / 2)
        return {
            "value": value,
            "error": error_um + ceil(max(high - value, value - low) + slack),
        }

    inside, outside = (
        {name: reading(span) for name, span in ring.items()} for ring in rings
    )
    return {
        "systemIds": sorted(
            {
                link.RelatingGroup.id()
                for link in duct.HasAssignments
                if link.is_a("IfcRelAssignsToGroup")
                and link.RelatingGroup.is_a("IfcSystem")
            }
        ),
        "representation": "tessellation",
        "facets": facets,
        "outsideUm": outside,
        "insideUm": inside,
        "axialSpanUm": reading(axial),
    }


if __name__ == "__main__":
    import ifcopenshell

    if len(sys.argv) != 4:
        sys.exit("usage: round_duct_ifc.py MODEL.ifc DUCT_GLOBAL_ID ERROR_UM")
    opened = ifcopenshell.open(sys.argv[1])  # entities do not keep it alive
    try:
        found = faceted_duct_profile(opened.by_guid(sys.argv[2]), int(sys.argv[3]))
    except (ValueError, RuntimeError) as failure:
        sys.exit(str(failure))
    print(json.dumps(found, sort_keys=True))
