"""Measure the reviewed plan areas of an IFC4 masonry chimney passage.

The reviewer confirms that the assigned ChimneyPassage proxy and each assigned
ConnectorOpening proxy is a plan cross-section of the actual effective area.
The boxes are measurement proxies: nothing is inferred from where they sit.
The caller reads OregonChimney. Areas are world plan areas in mm²; each error
bounds the distance from the reported value to the truth.
"""

if __package__:
    from .building_ifc import require, review_context
    from .ductless_disconnect_ifc import _local
    from .exhaust_opening_ifc import _box, _plain, _products
    from .inspection_cycle_ifc import _identified
    from .kiln_ifc import _area, _proxy
    from .park_lot_ifc import _project
else:
    from building_ifc import require, review_context
    from ductless_disconnect_ifc import _local
    from exhaust_opening_ifc import _box, _plain, _products
    from inspection_cycle_ifc import _identified
    from kiln_ifc import _area, _proxy
    from park_lot_ifc import _project


def _survey(product, entry, trace):
    model = product.file
    require(
        model.schema == "IFC4"
        and entry.keys()
        == review_context(entry).keys()
        | {"passage", "connectors", "areasConfirmed", "positionErrorUm"}
        and entry["areasConfirmed"] is True
        and type(entry["positionErrorUm"]) is int
        and entry["positionErrorUm"] >= 0,
        "confirm the plan areas and give a natural position error per box",
    )
    ids = entry["connectors"]
    require(
        type(ids) is list
        and ids
        and all(type(i) is str for i in [entry["passage"], *ids])
        and len({entry["passage"], *ids}) == len(ids) + 1,
        "name one passage and one or more distinct connector openings",
    )
    unique = _identified(model)
    require(
        product.is_a() == "IfcChimney"
        and product.PredefinedType == "USERDEFINED"
        and product.ObjectType == "ExistingMasonry"
        and _plain(product)
        and unique(product)
        and not _products(product),
        "identify one untyped IFC4 existing masonry chimney",
    )
    _local(product, "OregonChimney", unique)
    (link,) = product.ReferencedBy
    members = {obj.GlobalId: obj for obj in link.RelatedObjects}
    require(
        link.is_a() == "IfcRelAssignsToProduct"
        and link.RelatedObjectsType in (None, "PRODUCT")
        and link.RelatingProduct == product
        and unique(link, *link.RelatedObjects)
        and len(link.RelatedObjects) == len(ids) + 1
        and members.keys() == {entry["passage"], *ids}
        and all(
            _proxy(obj, "ConnectorOpening" if key in ids else "ChimneyPassage")
            and _products(obj) == [link]
            and not obj.ReferencedBy
            for key, obj in members.items()
        ),
        "assign the named passage and connectors directly and exclusively",
    )
    context, scale_mm, precision_mm = _project(model)
    boxes = {}

    def area(key):
        low, high, conversion = _box(members[key], context, 1000 * scale_mm)
        # Bound the 3D norm of the context precision as for conversion.
        slack = 2000 * precision_mm + conversion
        require(
            min(b - a for a, b in zip(low, high)) > 2 * slack,
            "resolve indistinguishable box faces",
        )
        boxes[key] = [list(map(str, corner)) for corner in (low, high)]
        return _area(low, high, slack + entry["positionErrorUm"])

    survey = {
        "passageMm2": area(entry["passage"]),
        "connectorsMm2": [area(key) for key in ids],
    }
    trace.update(
        passage=entry["passage"],
        connectors=list(ids),
        assignment=link.GlobalId,
        boxesUm=boxes,
    )
    return survey


def chimney(product, entry, trace):
    """Return the passage and connector plan areas, each with an error bound."""
    try:
        return _survey(product, entry, trace)
    except (
        AttributeError,
        IndexError,
        KeyError,
        TypeError,
        RuntimeError,
        ArithmeticError,
    ) as exc:
        raise ValueError("invalid IFC chimney survey") from exc
