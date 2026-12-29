"""Reconcile a reviewed electric dryer and measure its optional transition path."""

if __package__:
    from .building_ifc import require, review_context
    from .ductless_disconnect_ifc import _local
    from .inspection_cycle_ifc import _identified
    from .park_lot_ifc import _project
    from .wiring_support_ifc import _interval, _world
else:
    from building_ifc import require, review_context
    from ductless_disconnect_ifc import _local
    from inspection_cycle_ifc import _identified
    from park_lot_ifc import _project
    from wiring_support_ifc import _interval, _world


def _length(duct, extra):
    context, scale_mm, precision_mm = _project(duct.file)
    shape = duct.Representation
    (rep,) = shape.Representations
    (line,) = rep.Items
    require(
        shape.is_a("IfcProductDefinitionShape")
        and rep.is_a() == "IfcShapeRepresentation"
        and rep.ContextOfItems == context
        and rep.RepresentationIdentifier == "Axis"
        and rep.RepresentationType == "Curve3D"
        and line.is_a() == "IfcPolyline"
        and len(line.Points) >= 2,
        "verify one 3D transition axis polyline",
    )
    points = [_world(duct.ObjectPlacement, 1000 * scale_mm, p) for p in line.Points]
    require(
        len({p for p, _ in points}) == len(points),
        "resolve repeated transition vertices",
    )
    value = error = 0
    for index, (b, e1) in enumerate(points[1:]):
        a, e0 = points[index]
        square = sum((y - x) ** 2 for x, y in zip(a, b))
        length = _interval(square, 2 * (extra + 2000 * precision_mm) + e0 + e1)
        require(
            length["value"] > length["error"], "resolve transition segment uncertainty"
        )
        value += length["value"]
        error += length["error"]
    return {"value": value, "error": error}


def dryer_exhaust(product, entry, trace):
    unique = _identified(product.file)
    require(
        product.file.schema == "IFC4"
        and product.is_a() == "IfcElectricAppliance"
        and product.PredefinedType == "TUMBLEDRYER"
        and unique(product)
        and entry.keys()
        == review_context(entry).keys()
        | {"transition", "pathConfirmed", "positionErrorUm"}
        and entry["pathConfirmed"] is True
        and type(entry["positionErrorUm"]) is int
        and entry["positionErrorUm"] >= 0,
        "identify the dryer and confirm the complete transition path and vertex error",
    )
    _local(product, "OregonDryerExhaust", unique)
    require(_plain(product), "resolve dryer type or assembly conflicts")
    target = entry["transition"]
    trace["transition"] = target
    if target is None:
        require(
            not product.ReferencedBy, "reconcile the reported absence of a transition"
        )
        return {"transitionPresent": False}
    (link,) = product.ReferencedBy
    (duct,) = link.RelatedObjects
    require(
        link.is_a() == "IfcRelAssignsToProduct"
        and link.RelatingProduct == product
        and duct.is_a() == "IfcDuctSegment"
        and duct.PredefinedType == "FLEXIBLESEGMENT"
        and duct.GlobalId == target
        and unique(link, duct)
        and _plain(duct)
        and [rel for rel in duct.HasAssignments if rel.is_a("IfcRelAssignsToProduct")]
        == [link],
        "resolve the directly assigned transition duct",
    )
    record = {"transitionPresent": True}
    try:
        record["transitionLengthUm"] = _length(duct, entry["positionErrorUm"])
    except (
        TypeError,
        ValueError,
        IndexError,
        AttributeError,
        RuntimeError,
        ArithmeticError,
    ):
        trace["geometryProblem"] = "Review the transition path and measurement bounds."
    return record


def _plain(obj):
    return not (
        obj.IsTypedBy or obj.IsDecomposedBy or obj.Decomposes or obj.Nests
    ) and all(
        child.is_a("IfcDistributionPort")
        for rel in obj.IsNestedBy
        for child in rel.RelatedObjects
    )
