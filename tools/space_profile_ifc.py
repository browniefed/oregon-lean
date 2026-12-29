"""Measure a single IFC4 space from its upright polygonal Body extrusion.

The error allowance applies independently to each local vertex coordinate and
to each of the two horizontal faces. Quantities only check the model itself.
"""

import re
from fractions import Fraction
from math import ceil, isfinite, ulp

if __package__:
    from .building_ifc import named_values, occurrence_definitions, require, si_quantity
else:
    from building_ifc import named_values, occurrence_definitions, require, si_quantity


def _number(n):
    require(type(n) is float and isfinite(n), "expected a finite IFC real")
    return Fraction(str(n))


def _conversion(n):
    # Cover STEP decoding and shortest-decimal reconstruction.
    return 2 * Fraction(ulp(n))


def _direction(axis):
    require(axis.is_a("IfcDirection"), "expected a 3D direction")
    x, y, z = map(_number, axis.DirectionRatios)
    return x, y, z


def _upright(axis):
    x, y, z = _direction(axis)
    require(
        z > 0 and (abs(x) + abs(y)) * 10**12 <= z,
        "resolve tilted extrusion or placement",
    )
    return (abs(x) + abs(y)) / z


def _frame(frame):
    require(
        frame.is_a("IfcAxis2Placement3D")
        and frame.Location.is_a("IfcCartesianPoint")
        and len(frame.Location.Coordinates) == 3
        and all(type(n) is float and isfinite(n) for n in frame.Location.Coordinates)
        and (frame.Axis is None) == (frame.RefDirection is None),
        "use finite 3D placements with both directions or neither",
    )
    if frame.Axis is None:
        return 0
    x, y, z = _direction(frame.RefDirection)
    horizontal = max(abs(x), abs(y))
    require(
        horizontal > 0 and abs(z) * 10**12 <= horizontal,
        "expected a horizontal reference",
    )
    return _upright(frame.Axis)


def _body(space):
    require(
        space.file.schema == "IFC4"
        and space.is_a("IfcSpace")
        and space.CompositionType in (None, "ELEMENT")
        and len(space.Decomposes) <= 1
        and not space.IsDecomposedBy
        and not space.Nests
        and not space.IsNestedBy
        and not space.IsDeclaredBy
        and not space.HasCoverings
        and len(space.IsTypedBy) <= 1
        and space.Representation.is_a("IfcProductDefinitionShape"),
        "identify one whole IFC4 space with its own shape",
    )
    guid = space.GlobalId
    require(
        re.fullmatch(r"[0-3][0-9A-Za-z_$]{21}", guid)
        and sum(r.GlobalId == guid for r in space.file.by_type("IfcRoot")) == 1,
        "identify the space by a unique GlobalId",
    )
    if space.IsTypedBy:
        kind = space.IsTypedBy[0].RelatingType
        require(
            kind.is_a("IfcSpaceType") and not kind.RepresentationMaps,
            "resolve competing space type geometry",
        )
    require(
        not any(
            r.is_a("IfcRelVoidsElement") or r.is_a("IfcRelProjectsElement")
            for r in space.file.get_inverse(space)
        )
        and not any(
            obj.is_a("IfcFeatureElementSubtraction") or obj.is_a("IfcSpace")
            for rel in space.ContainsElements
            for obj in rel.RelatedElements
        )
        and not any(
            b.RelatedBuildingElement
            and b.RelatedBuildingElement.is_a("IfcFeatureElementSubtraction")
            for b in space.BoundedBy
        ),
        "resolve openings or contained spaces",
    )
    (rep,) = space.Representation.Representations
    (solid,) = rep.Items
    require(
        rep.is_a("IfcShapeRepresentation")
        and rep.RepresentationIdentifier == "Body"
        and rep.RepresentationType == "SweptSolid"
        and solid.is_a() == "IfcExtrudedAreaSolid"
        and solid.SweptArea.is_a() == "IfcArbitraryClosedProfileDef"
        and solid.SweptArea.ProfileType == "AREA",
        "use a single polygonal Body extrusion without holes",
    )
    return rep.ContextOfItems, solid


def _model(space, context, solid):
    (project,) = space.file.by_type("IfcProject")
    (unit,) = [
        u
        for u in project.UnitsInContext.Units
        if getattr(u, "UnitType", None) == "LENGTHUNIT"
    ]
    require(
        unit.is_a("IfcSIUnit")
        and unit.Name == "METRE"
        and unit.Prefix in (None, "MILLI"),
        "declare one project length unit in metres or millimetres",
    )
    scale = 1 if unit.Prefix else 1000
    if context.is_a("IfcGeometricRepresentationSubContext"):
        require(
            context.ContextIdentifier == "Body"
            and context.ContextType == "Model"
            and context.TargetView == "MODEL_VIEW",
            "expected a Body model subcontext",
        )
        context = context.ParentContext
    require(
        context.is_a() == "IfcGeometricRepresentationContext"
        and context in project.RepresentationContexts
        and context.ContextType == "Model"
        and context.CoordinateSpaceDimension == 3
        and _number(context.Precision) > 0,
        "use a 3D project model context with explicit positive precision",
    )
    precision = scale * (_number(context.Precision) + _conversion(context.Precision))
    # Translations and azimuths cancel in local dimensions. Bound any residual
    # angular noise by summing upper bounds on the individual tilt angles.
    tilt = _frame(context.WorldCoordinateSystem)
    placement = space.ObjectPlacement
    require(placement is not None, "place the space")
    seen = set()
    while placement is not None:
        require(
            placement.is_a("IfcLocalPlacement") and placement.id() not in seen,
            "resolve unsupported or circular space placement",
        )
        seen.add(placement.id())
        tilt += _frame(placement.RelativePlacement)
        placement = placement.PlacementRelTo
    if solid.Position is not None:
        tilt += _frame(solid.Position)
    return project, scale, precision, tilt + _upright(solid.ExtrudedDirection)


def _points(curve, scale):
    if curve.is_a("IfcPolyline"):
        # Some exporters (including buildingSMART Simple-Scene) rely on the
        # closed profile to supply the last straight edge of a polyline.
        require(
            all(p.is_a("IfcCartesianPoint") for p in curve.Points),
            "expected Cartesian vertices",
        )
        coords = [p.Coordinates for p in curve.Points]
    else:
        require(
            curve.is_a("IfcIndexedPolyCurve")
            and curve.Points.is_a("IfcCartesianPointList2D")
            and curve.Segments is None
            and curve.SelfIntersect is not True,
            "use a simple sequential indexed polygon without arcs",
        )
        coords = curve.Points.CoordList
        require(coords[0] == coords[-1], "close the indexed polygon")
    if coords[0] == coords[-1]:
        coords = coords[:-1]
    require(len(coords) >= 3, "expected at least three polygon vertices")
    points = [(_number(x) * scale, _number(y) * scale) for x, y in coords]
    conversion = max(_conversion(n) for p in coords for n in p) * scale
    return points, conversion


def _separate(a, b, c, d, error):
    # A separating axis must still separate the two segments after expanding
    # each endpoint by the full coordinate error in both axes.
    for x, y in (
        (1, 0),
        (0, 1),
        (a[1] - b[1], b[0] - a[0]),
        (c[1] - d[1], d[0] - c[0]),
    ):
        p, q, r, s = (x * u + y * v for u, v in (a, b, c, d))
        gap = max(min(p, q) - max(r, s), min(r, s) - max(p, q))
        if gap > 2 * error * (abs(x) + abs(y)):
            return True
    return False


def _polygon(points, error):
    edges = list(zip(points, points[1:] + points[:1]))
    for i, (a, b) in enumerate(edges):
        require(
            max(abs(a[0] - b[0]), abs(a[1] - b[1])) > 2 * error,
            "indistinguishable vertices",
        )
        for j in range(i + 2, len(edges)):
            if i == 0 and j == len(edges) - 1:
                continue
            require(
                _separate(a, b, *edges[j], error),
                "crossing, touching or unresolved polygon edges",
            )
    area = abs(sum(x * v - y * u for (x, y), (u, v) in edges)) / 2
    # Expand the shoelace formula. The coefficients of the two perturbations
    # at vertex i are half the opposite-coordinate differences of its neighbors.
    # Each edge also contributes at most error² from the two quadratic terms.
    neighbors = zip(points, points[2:] + points[:2])
    linear = sum(abs(x - u) + abs(y - v) for (x, y), (u, v) in neighbors) / 2
    return area, linear


def _quantities(space, project, area, da, height, dh):
    name = "Qto_SpaceBaseQuantities"
    sets = occurrence_definitions(space, name)
    if space.IsTypedBy:
        sets.extend(
            s
            for s in space.IsTypedBy[0].RelatingType.HasPropertySets or ()
            if s.Name == name
        )
    if not sets:
        return False
    (base,) = sets
    require(
        base.is_a("IfcElementQuantity")
        and base.Quantities
        and all(q.is_a("IfcPhysicalSimpleQuantity") for q in base.Quantities),
        "resolve space base quantities",
    )
    quantities = named_values(base.Quantities)
    compared = False
    for key, kind, unit, power, expected, bound in (
        ("GrossFloorArea", "Area", "SQUARE_METRE", 2, area, da),
        ("Height", "Length", "METRE", 1, height, dh),
        (
            "GrossVolume",
            "Volume",
            "CUBIC_METRE",
            3,
            area * height,
            da * height + dh * area + da * dh,
        ),
    ):
        if key not in quantities:
            continue
        q = quantities[key]
        require(q.is_a("IfcQuantity" + kind) and _number(q[3]) > 0, f"invalid {key}")
        actual = si_quantity(
            q, project, kind.upper() + "UNIT", unit, {None: 1000**power, "MILLI": 1}
        )
        conversion = _conversion(q[3]) * actual / _number(q[3])
        require(
            abs(actual - expected) <= bound + conversion,
            f"{key} contradicts space geometry",
        )
        compared = True
    return compared


def _reading(raw, bound):
    value = round(raw)
    error = ceil(abs(raw - value) + bound)
    require(value > error, "resolve space dimensions within uncertainty")
    return {"value": value, "error": error}


def space_profile(space, error_um):
    """Return areaMm2 and heightUm readings and a qtoCompared diagnostic."""
    try:
        require(
            type(error_um) is int and error_um >= 0,
            "supply a nonnegative integer error in µm",
        )
        context, solid = _body(space)
        project, scale, precision, tilt = _model(space, context, solid)
        points, conversion = _points(solid.SweptArea.OuterCurve, scale)
        height = _number(solid.Depth) * scale
        require(height > 0, "expected a positive extrusion depth")
        span = sum(max(axis) - min(axis) for axis in zip(*points))
        drift = tilt * (span + height)
        require(drift <= precision, "angular deviation exceeds model precision")
        planar = precision + conversion + drift
        vertical = 2 * precision + _conversion(solid.Depth) * scale + drift
        survey = Fraction(error_um, 1000)
        area, linear = _polygon(points, planar + survey)

        def area_bound(e):
            return e * (linear + len(points) * e)

        return {
            "areaMm2": _reading(area, area_bound(planar + survey)),
            "heightUm": _reading(1000 * height, 1000 * (vertical + 2 * survey)),
            "qtoCompared": _quantities(
                space, project, area, area_bound(planar), height, vertical
            ),
        }
    except (AttributeError, IndexError, TypeError, RuntimeError, OverflowError) as exc:
        raise ValueError("invalid IFC space profile") from exc


def exported_space_loads(model, manifest):
    """Evaluate selected, independently classified rooms without modifying the export."""
    if __package__:
        from .building_ifc import base_fact, review_context
    else:
        from building_ifc import base_fact, review_context

    entries = manifest["exportedSpaceLoads"]
    require(
        set(manifest) == {"schema", "sha256", "coverageConfirmed", "exportedSpaceLoads"}
        and type(manifest["coverageConfirmed"]) is bool
        and isinstance(entries, dict)
        and entries,
        "use a separate manifest for the selected exported spaces",
    )
    rooms = {s.GlobalId: s for s in model.by_type("IfcSpace")}
    require(set(entries) <= rooms.keys(), "unknown space identifier")
    flags = {
        "authorityConfirmed",
        "newConstruction",
        "residentialException",
        "ordinaryListedFunction",
        "fixedSeats",
        "approvedReduction",
        "factorConfirmed",
        "areaBasisConfirmed",
    }
    facts, details = [], {}
    for guid, entry in sorted(entries.items()):
        require(isinstance(entry, dict), "expected a room review")
        context = review_context(entry)
        fact = base_fact(context, guid, "ofcLoadMinimum", "determination", False)
        facts.append(fact)
        try:
            require(
                set(entry)
                <= context.keys()
                | flags
                | {
                    "areaBasis",
                    "factorFt2",
                    "designLoad",
                    "errorUm",
                    "boundaryConfirmed",
                }
                and entry.get("boundaryConfirmed") is True
                and all(type(entry[k]) is bool for k in flags)
                and all(
                    type(entry[k]) is int and entry[k] > 0
                    for k in ("factorFt2", "designLoad")
                )
                and entry["areaBasis"] in ("gross", "net"),
                "verify room scope, boundary, basis, factor and load without measurement overrides",
            )
            result = space_profile(rooms[guid], entry["errorUm"])
            fields = flags | {
                "areaBasis",
                "factorFt2",
                "designLoad",
                "recordRef",
                "recordConfirmed",
                "inventoryConfirmed",
            }
            record = {key: entry[key] for key in fields}
        except (ValueError, KeyError, TypeError, AttributeError, IndexError) as exc:
            details[guid] = {"problem": str(exc)}
            continue
        details[guid] = result
        fact["occupantLoadReview"] = {**record, "areaMm2": result["areaMm2"]}
        fact["coverageConfirmed"] = manifest["coverageConfirmed"]
    return facts, {
        "sha256": manifest["sha256"],
        "assertions": manifest,
        "spaceProfiles": details,
    }
