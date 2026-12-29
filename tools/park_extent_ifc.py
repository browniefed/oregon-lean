"""Measure one reviewed rectangular IFC4 park street segment or dwelling space."""

import re
from collections import Counter
from math import ceil

if __package__:
    from .building_ifc import require
    from .park_lot_ifc import _frame, _project, _rectangle
else:
    from building_ifc import require
    from park_lot_ifc import _frame, _project, _rectangle


ROLES = {"street": "ParkStreetBoundary", "space": "ParkSpaceBoundary"}


def _boundary(site, guid, role):
    counts = Counter(obj.GlobalId for obj in site.file.by_type("IfcRoot"))
    require(
        all(
            isinstance(key, str)
            and re.fullmatch(r"[0-3][0-9A-Za-z_$]{21}", key)
            and counts[key] == 1
            for key in (site.GlobalId, guid)
        )
        and guid != site.GlobalId,
        "identify the site and boundary by distinct unique GlobalIds",
    )
    marker = None
    for link in site.ContainsElements:
        for obj in link.RelatedElements:
            if not obj.is_a("IfcAnnotation"):
                require(
                    obj.ObjectType not in ROLES.values(), "use boundary annotations"
                )
                continue
            require(
                marker is None
                and obj.GlobalId == guid
                and obj.ObjectType == role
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
                "resolve extra, misclassified or ambiguous boundary annotations",
            )
            marker = obj
    require(marker is not None, "directly contain the reviewed boundary in the site")
    return marker


def _reading(span_mm, edge_error_mm, survey_error_um):
    # Each endpoint can move independently. Round outward about the reported value.
    span = span_mm * 1000
    value = round(span)
    error = ceil(2 * edge_error_mm * 1000 + abs(span - value))
    return {"value": value, "error": error + survey_error_um}


def dimensions(site, entry, trace, kind):
    """Return width along the reviewed world axis and perpendicular length in µm."""
    try:
        require(kind in ROLES, "select a street or space boundary")
        require(
            site.file.schema == "IFC4"
            and site.is_a("IfcSite")
            and site.CompositionType == "ELEMENT"
            and not site.IsTypedBy
            and not site.IsDecomposedBy
            and not site.IsNestedBy
            and not site.ReferencesElements
            and site.Representation is None,
            "identify a single untyped IFC4 site with a direct boundary survey",
        )
        axis = entry.get("widthAxis")
        error = entry.get("distanceErrorUm")
        require(
            entry.get("boundaryConfirmed") is True
            and axis in ("X", "Y")
            and type(error) is int
            and error >= 0
            and not any(
                key.endswith("Um") and key != "distanceErrorUm" for key in entry
            ),
            "confirm the boundary, world axis and distance error without overrides",
        )
        marker = _boundary(site, entry.get("boundary"), ROLES[kind])
        context, scale, precision = _project(site.file)
        _frame(site.ObjectPlacement, scale)
        rect, _, edge_error = _rectangle(marker, context, scale, precision)
        left, right, bottom, top = rect
        width, length = right - left, top - bottom
        if axis == "Y":
            width, length = length, width
        result = {
            "widthUm": _reading(width, edge_error, error),
            "lengthUm": _reading(length, edge_error, error),
        }
        trace.update(
            widthAxis=axis, rectanglesMm={marker.GlobalId: list(map(str, rect))}
        )
        return result
    except (AttributeError, IndexError, TypeError, RuntimeError, OverflowError) as exc:
        raise ValueError("invalid IFC park boundary survey") from exc
