"""Measure a reviewed IFC4 EgressVolume from finished floor to flat ceiling.

The space and directly contained OverheadProjection proxies are upright boxes.
The manifest confirms every proxy GlobalId and an absolute error per face in µm.
Areas are in mm². All geometry stays rational until the final readings.
"""

import re
from collections import Counter
from fractions import Fraction
from math import ceil, isfinite, ulp

if __package__:
    from .building_ifc import box, require
    from .park_lot_ifc import _area, _conversion, _position, _project
else:
    from building_ifc import box, require
    from park_lot_ifc import _area, _conversion, _position, _project


READINGS = {"ceilingUm", "ceilingMm2", "reducedMm2", "headroomUm", "hasProjections"}


def _inventory(space, ids):
    require(isinstance(ids, list), "list every overhead projection GlobalId")
    keys = [space.GlobalId, *ids]
    counts = Counter(obj.GlobalId for obj in space.file.by_type("IfcRoot"))
    require(
        all(
            isinstance(key, str)
            and re.fullmatch(r"[0-3][0-9A-Za-z_$]{21}", key)
            and counts[key] == 1
            for key in keys
        )
        and len(set(keys)) == len(keys),
        "identify the space and projections by distinct unique GlobalIds",
    )
    proxies = []
    for link in space.ContainsElements:
        require(link.RelatedElements, "resolve empty containment")
        for obj in link.RelatedElements:
            require(
                obj.is_a("IfcBuildingElementProxy")
                and obj.PredefinedType == "USERDEFINED"
                and obj.ObjectType == "OverheadProjection"
                and obj.ContainedInStructure == (link,)
                and not obj.ReferencedInStructures
                and not obj.HasOpenings
                and not obj.HasProjections
                and not obj.Decomposes
                and not obj.Nests,
                "resolve misclassified, modified or indirectly contained projections",
            )
            proxies.append(obj)
    require(
        len(proxies) == len(ids) and {p.GlobalId for p in proxies} == set(ids),
        "match the complete list of directly contained projections",
    )
    return proxies


def _survey(obj, context, scale, allowance):
    """Return a rectangle for _area, top elevation and per-face vertical error."""
    require(
        not obj.IsTypedBy
        and not obj.IsDecomposedBy
        and not obj.IsNestedBy
        and not obj.HasCoverings
        and not obj.ReferencedBy
        and not any(r.is_a("IfcRelAssignsToProduct") for r in obj.HasAssignments),
        "use a single untyped occurrence without parts or product assignments",
    )
    x, y, z, turns, width, depth, height = box(obj, scale, context)
    (rep,) = obj.Representation.Representations
    (solid,) = rep.Items
    profile = solid.SweptArea
    require(
        obj.Representation.is_a("IfcProductDefinitionShape")
        and rep.is_a("IfcShapeRepresentation")
        and profile.ProfileType == "AREA"
        and solid.ExtrudedDirection.is_a("IfcDirection")
        and all(
            type(n) is float and isfinite(n)
            for n in (profile.XDim, profile.YDim, solid.Depth)
        ),
        "use one rectangular area extrusion in the project context",
    )
    # box verified an acyclic placement chain. Include parsing and decimal
    # conversion for each translation, half-span and extrusion depth.
    frames = []
    placement = obj.ObjectPlacement
    while placement is not None:
        frames.append(placement.RelativePlacement)
        placement = placement.PlacementRelTo
    if solid.Position is not None:
        frames.append(solid.Position)
    planar = allowance + _conversion((profile.XDim, profile.YDim), scale) / 2
    vertical = allowance + 2 * scale * Fraction(ulp(solid.Depth))
    for frame in frames:
        _position(frame, scale)
        coords = frame.Location.Coordinates
        planar += _conversion(coords, scale)
        vertical += 2 * scale * Fraction(ulp(coords[2]))
    require(
        min(width, depth) > 2 * planar and height > 2 * vertical,
        "resolve distinct faces of each survey box",
    )
    if turns % 2:
        width, depth = depth, width
    rect = (x - width / 2, x + width / 2, y - depth / 2, y + depth / 2)
    return (rect, z, planar), z + height, vertical


def _distance(mm, error_mm):
    um = mm * 1000
    value = round(um)
    return {"value": value, "error": ceil(abs(um - value) + 1000 * error_mm)}


def egress_volume(space, entry, trace):
    """Measure ceiling height and area, projected union and minimum headroom."""
    try:
        require(
            space.file.schema == "IFC4"
            and space.is_a("IfcSpace")
            and space.ObjectType == "EgressVolume"
            and space.PredefinedType == "USERDEFINED"
            and space.CompositionType in (None, "ELEMENT")
            and not space.Nests
            and len(space.Decomposes) <= 1
            and not space.ReferencesElements,
            "identify a single IFC4 EgressVolume space with direct containment",
        )
        error = entry.get("errorUm")
        require(
            entry.get("projectionsConfirmed") is True
            and type(error) is int
            and error >= 0
            and not READINGS.intersection(entry),
            "confirm the projection inventory and face error without supplied readings",
        )
        proxies = _inventory(space, entry.get("projections"))
        context, scale, precision = _project(space.file)
        allowance = precision + Fraction(error, 1000)
        region, ceiling, floor_error = _survey(space, context, scale, allowance)
        (left, right, bottom, top), floor, _ = region
        footprints = []
        undersides = []
        bounds = {space.GlobalId: (*region[0], floor, ceiling)}
        seen = set()
        for proxy in proxies:
            survey, upper, face_error = _survey(proxy, context, scale, allowance)
            (a, b, c, d), lower, _ = survey
            require(
                left <= a < b <= right
                and bottom <= c < d <= top
                and floor < lower < upper <= ceiling,
                "locate each overhead projection wholly inside the egress volume",
            )
            extent = (a, b, c, d, lower, upper)
            require(extent not in seen, "resolve duplicate overhead projection solids")
            seen.add(extent)
            bounds[proxy.GlobalId] = extent
            footprints.append(survey)
            undersides.append((lower, face_error))

        result = {
            "ceilingUm": _distance(ceiling - floor, 2 * floor_error),
            "ceilingMm2": _area([region], 0),
            "reducedMm2": _area(footprints, 0),
            "hasProjections": bool(proxies),
        }
        if undersides:
            # Uncertainty can change which underside is lowest.
            lowest = min(z for z, _ in undersides)
            result["headroomUm"] = _distance(
                lowest - floor, floor_error + max(e for _, e in undersides)
            )
        trace.update(
            errorUm=error,
            boundsMm={key: list(map(str, faces)) for key, faces in bounds.items()},
        )
        return result
    except (AttributeError, IndexError, TypeError, RuntimeError, OverflowError) as exc:
        raise ValueError("invalid IFC egress volume survey") from exc
