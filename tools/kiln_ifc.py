"""Measure a reviewed IFC4 ceramic kiln and its assigned hood opening.

The reviewer confirms that the lower horizontal face of the assigned
KilnHoodOpening proxy is the actual hood opening and that the top face of the
kiln box is the actual kiln top. The caller reads OregonKiln. The gap is the
world Z distance from kiln top to opening bottom in µm; areas are plan areas
in mm². Each error bounds the distance from the reported value to the truth.
"""

from math import ceil, floor

if __package__:
    from .building_ifc import require, review_context
    from .ductless_disconnect_ifc import _local
    from .exhaust_opening_ifc import _box, _plain, _products
    from .inspection_cycle_ifc import _identified
    from .park_lot_ifc import _project
else:
    from building_ifc import require, review_context
    from ductless_disconnect_ifc import _local
    from exhaust_opening_ifc import _box, _plain, _products
    from inspection_cycle_ifc import _identified
    from park_lot_ifc import _project


def _proxy(obj, kind):
    return (
        obj.is_a() == "IfcBuildingElementProxy"
        and obj.PredefinedType == "USERDEFINED"
        and obj.ObjectType == kind
        and _plain(obj)
    )


def _point(low, nominal, high):
    """Round to the nearest natural and cover the whole interval."""
    value = round(nominal)
    return {"value": value, "error": max(ceil(high) - value, value - floor(low), 0)}


def _area(low, high, error):
    """Plan area in mm² when every face may move by the error in µm."""
    width, depth = high[0] - low[0], high[1] - low[1]
    least = max(width - 2 * error, 0) * max(depth - 2 * error, 0)
    most = (width + 2 * error) * (depth + 2 * error)
    return _point(least / 10**6, width * depth / 10**6, most / 10**6)


def _survey(product, entry, trace):
    model = product.file
    require(
        model.schema == "IFC4"
        and entry.keys()
        == review_context(entry).keys() | {"hood", "hoodConfirmed", "positionErrorUm"}
        and entry["hoodConfirmed"] is True
        and type(entry["positionErrorUm"]) is int
        and entry["positionErrorUm"] >= 0,
        "confirm the hood opening and give a natural position error per box",
    )
    unique = _identified(model)
    require(
        _proxy(product, "CeramicKiln") and unique(product) and not _products(product),
        "identify one untyped IFC4 ceramic kiln",
    )
    _local(product, "OregonKiln", unique)
    (link,) = product.ReferencedBy
    (hood,) = link.RelatedObjects
    require(
        link.is_a() == "IfcRelAssignsToProduct"
        and link.RelatedObjectsType in (None, "PRODUCT")
        and link.RelatingProduct == product
        and unique(link, hood)
        and hood.GlobalId == entry["hood"]
        and _proxy(hood, "KilnHoodOpening")
        and _products(hood) == [link]
        and not hood.ReferencedBy,
        "assign the named hood opening directly and exclusively to the kiln",
    )
    context, scale_mm, precision_mm = _project(model)
    boxes = {}

    def box(obj):
        low, high, conversion = _box(obj, context, 1000 * scale_mm)
        # Bound the 3D norm of the context precision as for conversion.
        slack = 2000 * precision_mm + conversion
        require(
            min(b - a for a, b in zip(low, high)) > 2 * slack,
            "resolve indistinguishable box faces",
        )
        boxes[obj.GlobalId] = [list(map(str, corner)) for corner in (low, high)]
        return low, high, slack + entry["positionErrorUm"]

    low, high, own = box(product)
    near, far, other = box(hood)
    # A positive height alone also describes a hood in a different room.
    # Require a shared footprint before using the reviewed overhead survey.
    require(
        all(min(high[i] - near[i], far[i] - low[i]) > own + other for i in (0, 1)),
        "resolve the horizontal overlap of the kiln and opening",
    )
    gap = near[2] - high[2]
    require(gap > 0, "place the hood opening above the kiln top")
    survey = {
        "hoodGapUm": _point(max(gap - own - other, 0), gap, gap + own + other),
        "kilnAreaMm2": _area(low, high, own),
        "hoodAreaMm2": _area(near, far, other),
    }
    trace.update(hood=hood.GlobalId, assignment=link.GlobalId, boxesUm=boxes)
    return survey


def kiln(product, entry, trace):
    """Return hood clearance and both plan areas, each with an error bound."""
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
        raise ValueError("invalid IFC kiln survey") from exc
