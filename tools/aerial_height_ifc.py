"""Read reviewed vertical dimensions from a building's IFC4 roof survey."""

from fractions import Fraction
from math import ceil, isfinite, ulp

if __package__:
    from .building_ifc import position, require
else:
    from building_ifc import position, require


def _dimension(obj, context, scale):
    require(
        not obj.IsDecomposedBy
        and not obj.IsNestedBy
        and not obj.IsTypedBy
        and obj.Name in ("Eave", "WallIntersection", "Parapet")
        and obj.Representation.is_a("IfcProductDefinitionShape"),
        "identify a single eligible roof feature",
    )
    (rep,) = obj.Representation.Representations
    (line,) = rep.Items
    require(
        rep.is_a("IfcShapeRepresentation")
        and rep.ContextOfItems == context
        and rep.RepresentationIdentifier == "Axis"
        and rep.RepresentationType == "Curve3D"
        and line.is_a("IfcPolyline"),
        "use a reviewed 3D survey line in the project context",
    )
    a, b = line.Points
    start, end = a.Coordinates, b.Coordinates
    require(
        len(start) == len(end) == 3
        and start[:2] == end[:2]
        and all(type(n) is float and isfinite(n) for n in (*start, *end))
        and end[2] > start[2],
        "supply an upward vertical dimension from the grade plane",
    )
    # Each survey is in the building frame. An upright transform preserves
    # both the vertical difference and the common grade datum.
    lower = Fraction(str(start[2])) * scale
    upper = Fraction(str(end[2])) * scale
    conversion = 2 * scale * sum(Fraction(ulp(z)) for z in (start[2], end[2]))
    return lower, upper - lower, conversion


def roof_height(building, entry, trace):
    """Reconcile every measured feature, then bound the greatest vertical span."""
    try:
        ids = entry.get("heightSurveys")
        error = entry.get("heightErrorUm")
        require(
            isinstance(ids, list)
            and ids
            and all(isinstance(i, str) and i for i in ids)
            and len(set(ids)) == len(ids)
            and type(error) is int
            and error >= 0
            and entry.get("gradeAndFeaturesConfirmed") is True,
            "verify the grade plane, complete roof inventory and survey error",
        )
        (project,) = building.file.by_type("IfcProject")
        (unit,) = [
            u for u in project.UnitsInContext.Units if getattr(u, "UnitType", None) == "LENGTHUNIT"
        ]
        (context,) = project.RepresentationContexts
        require(
            unit.is_a("IfcSIUnit")
            and unit.Name == "METRE"
            and unit.Prefix in (None, "MILLI"),
            "use metres or millimetres",
        )
        scale = 1000 if unit.Prefix else 1000000
        precision = context.Precision
        require(
            context.CoordinateSpaceDimension == 3
            and type(precision) is float
            and isfinite(precision)
            and precision > 0,
            "supply a 3D context with explicit precision",
        )
        placement = building.ObjectPlacement
        seen = set()
        require(placement is not None, "place the reviewed building")
        while placement is not None:
            require(
                placement.is_a("IfcLocalPlacement")
                and placement.id() not in seen
                and placement.RelativePlacement is not None,
                "identify an upright building frame",
            )
            seen.add(placement.id())
            position(placement.RelativePlacement, scale)
            placement = placement.PlacementRelTo
        markers = [
            obj
            for rel in building.ContainsElements
            for obj in rel.RelatedElements
            if obj.is_a("IfcAnnotation") and obj.ObjectType == "AerialAccessHeight"
        ]
        require(
            len(markers) == len(ids)
            and {o.GlobalId for o in markers} == set(ids)
            and all(
                len(o.ContainedInStructure) == 1
                and o.ObjectPlacement == building.ObjectPlacement
                for o in markers
            ),
            "reconcile every direct height survey with the building frame",
        )
        dimensions = [_dimension(o, context, scale) for o in markers]
        require(
            len({d[0] for d in dimensions}) == 1, "resolve conflicting grade planes"
        )
        height = max(d[1] for d in dimensions)
        value = round(height)
        allowance = max(d[2] for d in dimensions) + 2 * Fraction(str(precision)) * scale
        trace["heightSurveys"] = [
            {"feature": obj.Name, "id": obj.GlobalId, "spanUm": str(d[1])}
            for obj, d in zip(markers, dimensions)
        ]
        return {"value": value, "error": error + ceil(abs(height - value) + allowance)}
    except (AttributeError, TypeError, IndexError, RuntimeError, OverflowError) as exc:
        raise ValueError("invalid IFC height survey") from exc
