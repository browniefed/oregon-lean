"""Measure a reviewed IFC4 combustion air grille and its flood datum.

The reviewer confirms that the top face of the assigned FloodDatum proxy
represents the required flood elevation across the grille footprint. The
caller reads OregonCombustionAir. Both elevations are signed world Z in µm.
"""

from math import ceil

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


def _survey(product, entry, trace):
    model = product.file
    require(
        model.schema == "IFC4"
        and entry.keys()
        == review_context(entry).keys() | {"datum", "datumConfirmed", "positionErrorUm"}
        and entry["datumConfirmed"] is True
        and type(entry["positionErrorUm"]) is int
        and entry["positionErrorUm"] >= 0,
        "confirm the flood datum and give a natural position error per box",
    )
    unique = _identified(model)
    require(
        product.is_a() == "IfcAirTerminal"
        and product.PredefinedType == "GRILLE"
        and unique(product)
        and _plain(product)
        and not _products(product),
        "identify one untyped IFC4 combustion air grille",
    )
    _local(product, "OregonCombustionAir", unique)
    (link,) = product.ReferencedBy
    (datum,) = link.RelatedObjects
    require(
        link.is_a() == "IfcRelAssignsToProduct"
        and link.RelatingProduct == product
        and unique(link, datum)
        and datum.GlobalId == entry["datum"]
        and datum.is_a() == "IfcBuildingElementProxy"
        and datum.PredefinedType == "USERDEFINED"
        and datum.ObjectType == "FloodDatum"
        and _plain(datum)
        and _products(datum) == [link]
        and not datum.ReferencedBy,
        "assign the named flood datum directly and exclusively to the grille",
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
    near, far, other = box(datum)
    require(
        all(
            near[i] + other <= low[i] - own and high[i] + own <= far[i] - other
            for i in (0, 1)
        ),
        "cover the entire grille footprint with the flood datum",
    )
    opening_z, datum_z = round(low[2]), round(far[2])
    error = own + other + abs(low[2] - opening_z) + abs(far[2] - datum_z)
    trace.update(datum=datum.GlobalId, assignment=link.GlobalId, boxesUm=boxes)
    return {
        "openingZUm": opening_z,
        "datumZUm": datum_z,
        "verticalErrorUm": ceil(error),
    }


def combustion_air(product, entry, trace):
    """Return grille bottom, datum top and a joint bound on vertical error."""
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
        raise ValueError("invalid IFC combustion air survey") from exc
