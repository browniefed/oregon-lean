"""Measure one IFC4 duct segment that is verifiably a solid rectangular prism.

The result carries measurements only: no names, tags, GUIDs or other file text.
A dimension is called the length only when two ports sit on opposite face
centres. Neither the longest side nor the sweep direction is treated as the run.
"""

import json
import sys
from fractions import Fraction
from itertools import combinations
from math import ceil, isfinite, sqrt

if __package__:
    from .building_ifc import require
else:
    from building_ifc import require


# Micrometres per project length unit. Anything else is left unread.
UM = {None: 10**6, "DECI": 10**5, "CENTI": 10**4, "MILLI": 10**3, "MICRO": 1}
UNSUPPORTED = "supply one solid rectangular prism as the duct body"
AXES = ((1.0, 0.0, 0.0), (0.0, 1.0, 0.0), (0.0, 0.0, 1.0))


def _vec(values, size=3):
    out = tuple(float(v) for v in values)
    require(len(out) == size and all(isfinite(v) for v in out), UNSUPPORTED)
    return out


def _dot(a, b):
    return sum(x * y for x, y in zip(a, b))


def _sub(a, b):
    return tuple(x - y for x, y in zip(a, b))


def _mix(origin, *terms):
    """origin + sum(scale * vector)."""
    return tuple(o + sum(s * v[i] for s, v in terms) for i, o in enumerate(origin))


def _norm(a):
    return sqrt(_dot(a, a))


def _unit(a):
    n = _norm(a)
    require(isfinite(n) and n > 1e-9, UNSUPPORTED)
    return tuple(x / n for x in a)


def _cross(a, b):
    return (
        a[1] * b[2] - a[2] * b[1],
        a[2] * b[0] - a[0] * b[2],
        a[0] * b[1] - a[1] * b[0],
    )


def _length_scale(model):
    """Exact micrometres per unit, from the sole SI project length unit."""
    projects = model.by_type("IfcProject")
    require(model.schema == "IFC4" and len(projects) == 1, "supply one IFC4 project")
    assigned = projects[0].UnitsInContext
    units = [
        u
        for u in (assigned.Units if assigned else ())
        if getattr(u, "UnitType", None) == "LENGTHUNIT"
    ]
    require(
        len(units) == 1
        and units[0].is_a("IfcSIUnit")
        and units[0].Name == "METRE"
        and units[0].Prefix in UM,
        "declare one SI metre project length unit",
    )
    return projects[0], Fraction(UM[units[0].Prefix])


def _precision(shape, project):
    """The model tolerance below which the exporter treats points as one."""
    context = shape.ContextOfItems
    if context.is_a("IfcGeometricRepresentationSubContext"):
        context = context.ParentContext
    require(
        context.is_a("IfcGeometricRepresentationContext")
        and context in (project.RepresentationContexts or ())
        and context.CoordinateSpaceDimension == 3,
        "place the duct body in a 3D project context",
    )
    tol = context.Precision
    require(
        type(tol) is float and isfinite(tol) and tol > 0,
        "declare a positive geometric precision",
    )
    return tol


def _frame(placement):
    if placement is None:
        return (0.0, 0.0, 0.0), AXES
    require(
        placement.is_a("IfcAxis2Placement3D")
        and (placement.Axis is None) == (placement.RefDirection is None),
        UNSUPPORTED,
    )
    origin = _vec(placement.Location.Coordinates)
    if placement.Axis is None:
        return origin, AXES
    z = _unit(_vec(placement.Axis.DirectionRatios))
    ref = _unit(_vec(placement.RefDirection.DirectionRatios))
    x = _unit(_mix(ref, (-_dot(ref, z), z)))
    return origin, (x, _cross(z, x), z)


def _extrusion(item, tol):
    """A right extrusion of a plain rectangle. Subtypes add fillets or voids."""
    profile = item.SweptArea
    require(
        profile.is_a() == "IfcRectangleProfileDef" and profile.ProfileType == "AREA",
        UNSUPPORTED,
    )
    sides = _vec((profile.XDim, profile.YDim, item.Depth))
    origin, (x, y, z) = _frame(item.Position)
    shift, turn = (0.0, 0.0), (1.0, 0.0)
    if profile.Position is not None:
        shift = _vec(profile.Position.Location.Coordinates, 2)
        if profile.Position.RefDirection is not None:
            turn = _unit(_vec(profile.Position.RefDirection.DirectionRatios, 2))
    sweep = _unit(_vec(item.ExtrudedDirection.DirectionRatios))
    # A slanted sweep makes a parallelepiped unless its drift is below tolerance.
    require(
        sweep[2] != 0 and sides[2] * _norm(sweep[:2]) <= tol * abs(sweep[2]),
        UNSUPPORTED,
    )
    up = sides[2] / 2 if sweep[2] > 0 else -sides[2] / 2
    centre = _mix(origin, (shift[0], x), (shift[1], y), (up, z))
    axes = (
        _mix((0.0,) * 3, (turn[0], x), (turn[1], y)),
        _mix((0.0,) * 3, (-turn[1], x), (turn[0], y)),
        z,
    )
    return centre, axes, [(s, s) for s in sides]


def _corners(points, tol):
    """Find eight corners spanned by three perpendicular edges."""
    first = points[0]
    for trio in combinations(points[1:], 3):
        edges = [_sub(p, first) for p in trio]
        if any(
            abs(_dot(a, b)) > 4 * tol * min(_norm(a), _norm(b))
            for a, b in combinations(edges, 2)
        ):
            continue
        bits = {}
        for code in range(8):
            want = _mix(first, *((code >> k & 1, edges[k]) for k in range(3)))
            near = [i for i, p in enumerate(points) if _norm(_sub(p, want)) <= 4 * tol]
            if len(near) != 1:
                break
            bits[near[0]] = code
        if len(bits) == 8:
            return bits
    raise ValueError(UNSUPPORTED)


def _tessellation(item, tol):
    """A closed, consistently wound triangle mesh that is exactly a box surface."""
    coords = [_vec(p) for p in item.Coordinates.CoordList]
    remap = getattr(item, "PnIndex", None)
    points, welded, triangles = [], {}, []
    for triangle in item.CoordIndex:
        require(len(triangle) == 3, UNSUPPORTED)
        corner = []
        for index in triangle:
            index = remap[index - 1] if remap else index
            require(1 <= index <= len(coords), UNSUPPORTED)
            if index not in welded:
                p = coords[index - 1]
                near = [i for i, q in enumerate(points) if _norm(_sub(p, q)) <= tol]
                if not near:
                    points.append(p)
                    near = [len(points) - 1]
                    require(len(points) <= 8, UNSUPPORTED)
                welded[index] = near[0]
            corner.append(welded[index])
        triangles.append(corner)
    require(len(points) == 8, UNSUPPORTED)
    bits = _corners(points, tol)
    at = {code: points[i] for i, code in bits.items()}
    spans = []
    for k in range(3):
        runs = [_norm(_sub(at[c | 1 << k], at[c])) for c in range(8) if not c >> k & 1]
        spans.append((min(runs), max(runs)))
    require(min(low for low, _ in spans) > 8 * tol, UNSUPPORTED)
    # Every triangle is half of one face, and every edge is shared once each way.
    edges, volume = set(), 0.0
    for triangle in triangles:
        codes = [bits[i] for i in triangle]
        require(
            len(set(codes)) == 3
            and any(len({c >> k & 1 for c in codes}) == 1 for k in range(3)),
            UNSUPPORTED,
        )
        for a, b in zip(codes, codes[1:] + codes[:1]):
            require((a, b) not in edges, UNSUPPORTED)
            edges.add((a, b))
        a, b, c = (_sub(at[code], at[0]) for code in codes)
        volume += _dot(a, _cross(b, c)) / 6
    solid = spans[0][0] * spans[1][0] * spans[2][0]
    # Such a surface encloses a whole multiple of the box. Only one is a prism.
    require(
        all((b, a) in edges for a, b in edges) and abs(abs(volume) - solid) < solid / 8,
        UNSUPPORTED,
    )
    centre = tuple(sum(p[i] for p in points) / 8 for i in range(3))
    axes = tuple(_unit(_sub(at[1 << k], at[0])) for k in range(3))
    return centre, axes, spans


def _run_axis(duct, centre, axes, spans, tol):
    """The one box axis with a port on both end-face centres, if any."""
    ports = [
        port
        for link in duct.IsNestedBy
        for port in link.RelatedObjects
        if port.is_a("IfcDistributionPort")
    ] + [link.RelatingPort for link in getattr(duct, "HasPorts", ())]
    # Branch taps are allowed if exactly one axis has both end ports.
    if len(set(ports)) != len(ports):
        return None
    ends = [set(), set(), set()]
    for port in ports:
        place = port.ObjectPlacement
        if not (
            duct.ObjectPlacement is not None
            and place is not None
            and place.is_a("IfcLocalPlacement")
            and place.PlacementRelTo == duct.ObjectPlacement
            and place.RelativePlacement.is_a("IfcAxis2Placement3D")
        ):
            return None
        try:
            offset = _sub(_vec(place.RelativePlacement.Location.Coordinates), centre)
        except ValueError:
            return None
        along = [_dot(offset, axis) for axis in axes]
        for k, (low, high) in enumerate(spans):
            if all(abs(along[j]) <= 4 * tol for j in range(3) if j != k):
                for side in (-1, 1):
                    reach = side * along[k]
                    if low / 2 - 4 * tol <= reach <= high / 2 + 4 * tol:
                        ends[k].add(side)
    found = [k for k in range(3) if len(ends[k]) == 2]
    return found[0] if len(found) == 1 else None


def duct_profile(duct, error_um):
    """Return system membership and prism dimensions for one IfcDuctSegment."""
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
    require(
        duct.Representation is not None
        and duct.Representation.is_a("IfcProductDefinitionShape")
        and len(shapes) == 1
        and len(shapes[0].Items) == 1
        and not duct.HasOpenings,
        UNSUPPORTED,
    )
    tol = _precision(shapes[0], project)
    (item,) = shapes[0].Items
    if item.is_a() == "IfcExtrudedAreaSolid":
        kind, (centre, axes, spans) = "extrusion", _extrusion(item, tol)
    elif item.is_a() == "IfcTriangulatedFaceSet":
        kind, (centre, axes, spans) = "tessellation", _tessellation(item, tol)
    else:
        raise ValueError(UNSUPPORTED)
    require(min(low for low, _ in spans) > 8 * tol, UNSUPPORTED)

    # Each face may sit one tolerance away. The tolerance is a declared decimal.
    slack = 2 * Fraction(repr(tol)) * scale

    def reading(span):
        low, high = (Fraction(v) * scale for v in span)
        value = round((low + high) / 2)
        return {
            "value": value,
            "error": error_um + ceil(max(high - value, value - low) + slack),
        }

    readings = [reading(span) for span in spans]
    result = {
        "systemIds": sorted(
            {
                link.RelatingGroup.id()
                for link in duct.HasAssignments
                if link.is_a("IfcRelAssignsToGroup")
                and link.RelatingGroup.is_a("IfcSystem")
            }
        ),
        "representation": kind,
        "dimensionsUm": sorted(readings, key=lambda r: (r["value"], r["error"])),
    }
    run = _run_axis(duct, centre, axes, spans, tol)
    if run is not None:
        result["lengthUm"] = dict(readings[run])
    return result


if __name__ == "__main__":
    import ifcopenshell

    if len(sys.argv) != 4:
        sys.exit("usage: duct_profile_ifc.py MODEL.ifc DUCT_GLOBAL_ID ERROR_UM")
    opened = ifcopenshell.open(sys.argv[1])  # entities do not keep it alive
    try:
        found = duct_profile(opened.by_guid(sys.argv[2]), int(sys.argv[3]))
    except (ValueError, RuntimeError) as failure:
        sys.exit(str(failure))
    print(json.dumps(found, sort_keys=True))
