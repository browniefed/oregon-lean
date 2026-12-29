"""Measure a reviewed inventory of rectangular IFC4 ParkPlayArea surveys."""

import re
from collections import Counter
from itertools import combinations

if __package__:
    from .building_ifc import require
    from .park_lot_ifc import _area, _frame, _project, _rectangle
else:
    from building_ifc import require
    from park_lot_ifc import _area, _frame, _project, _rectangle


def _inventory(site, entry):
    ids = entry.get("playAreas")
    require(
        entry.get("playAreasConfirmed") is True
        and isinstance(ids, list)
        and ids
        and not any(key.endswith("Mm2") and key != "areaErrorMm2" for key in entry),
        "confirm the complete play area inventory without area overrides",
    )
    counts = Counter(obj.GlobalId for obj in site.file.by_type("IfcRoot"))
    require(
        all(
            isinstance(key, str)
            and re.fullmatch(r"[0-3][0-9A-Za-z_$]{21}", key)
            and counts[key] == 1
            for key in (site.GlobalId, *ids)
        )
        and len(set(ids)) == len(ids),
        "identify distinct play areas by unique GlobalId",
    )
    remaining = set(ids)
    markers = []
    for link in site.ContainsElements:
        for obj in link.RelatedElements:
            if not obj.is_a("IfcAnnotation"):
                require(obj.ObjectType != "ParkPlayArea", "use play area annotations")
                continue
            require(
                obj.GlobalId in remaining
                and obj.ObjectType == "ParkPlayArea"
                and obj.ContainedInStructure == (link,)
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
                "resolve unlisted, misclassified or ambiguous play area annotations",
            )
            remaining.remove(obj.GlobalId)
            markers.append(obj)
    require(not remaining, "directly contain each reviewed play area in the site")
    return markers


def _separate(surveys):
    require(len({z for _, z, _ in surveys}) == 1, "use one play area survey plane")
    for first, second in combinations(surveys, 2):
        (x0, x1, y0, y1), _, d1 = first
        (u0, u1, v0, v1), _, d2 = second
        require(
            max(u0 - x1, x0 - u1, v0 - y1, y0 - v1) > d1 + d2,
            "resolve possible overlap between play areas",
        )


def _smallest(readings):
    # A different rectangle can be smallest at either uncertainty bound.
    value = min(r["value"] for r in readings)
    lower = min(r["value"] - r["error"] for r in readings)
    upper = min(r["value"] + r["error"] for r in readings)
    return {"value": value, "error": max(value - lower, upper - value)}


def play_areas(site, entry, trace):
    """Return smallest and total area intervals with areaErrorMm2 added per survey."""
    try:
        require(
            site.file.schema == "IFC4"
            and site.is_a("IfcSite")
            and site.CompositionType == "ELEMENT"
            and not site.IsTypedBy
            and not site.IsDecomposedBy
            and not site.IsNestedBy
            and not site.ReferencesElements
            and site.Representation is None,
            "identify a single untyped IFC4 site with direct play area surveys",
        )
        markers = _inventory(site, entry)
        context, scale, precision = _project(site.file)
        _frame(site.ObjectPlacement, scale)
        surveys = {
            obj.GlobalId: _rectangle(obj, context, scale, precision) for obj in markers
        }
        _separate(surveys.values())
        error = entry.get("areaErrorMm2")
        readings = [_area([survey], error) for survey in surveys.values()]
        result = {
            "smallestMm2": _smallest(readings),
            # Disjoint even at the outer bounds, so the union sums without
            # accumulating rounding error from individual area readings.
            "totalMm2": _area(surveys.values(), len(surveys) * error),
        }
        trace["rectanglesMm"] = {
            guid: list(map(str, rect)) for guid, (rect, _, _) in surveys.items()
        }
        return result
    except (AttributeError, IndexError, TypeError, RuntimeError, OverflowError) as exc:
        raise ValueError("invalid IFC play area survey") from exc
