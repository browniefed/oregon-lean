"""Measure a reviewed IFC4 subject against its assigned flood datum.

The reviewer confirms that the top face of the assigned FloodDatum proxy
represents the required flood elevation across the subject footprint. Both
elevations are signed world Z in µm.

``combustion_air`` measures a combustion air grille, whose caller reads
OregonCombustionAir. ``flood_service`` measures one furnace, boiler, distribution
board, rigid duct segment, wash hand basin or storage tank holding its own
OregonFloodService record, whose ``RecordRef`` is the manifest ``recordRef``.
"""

from math import ceil

if __package__:
    from .building_ifc import require, require_review_reference, review_context
    from .ductless_disconnect_ifc import _local
    from .exhaust_opening_ifc import _box, _plain, _products
    from .inspection_cycle_ifc import _identified
    from .park_lot_ifc import _project
    from .solar_loop_ifc import _named
else:
    from building_ifc import require, require_review_reference, review_context
    from ductless_disconnect_ifc import _local
    from exhaust_opening_ifc import _box, _plain, _products
    from inspection_cycle_ifc import _identified
    from park_lot_ifc import _project
    from solar_loop_ifc import _named


FLOOD_SET = "OregonFloodService"
FLOOD_ASSETS = {
    ("IfcBoiler", "WATER"): "boiler",
    ("IfcUnitaryEquipment", "USERDEFINED"): "furnace",
    ("IfcElectricDistributionBoard", "DISTRIBUTIONBOARD"): "electrical",
    ("IfcDuctSegment", "RIGIDSEGMENT"): "duct",
    ("IfcSanitaryTerminal", "WASHHANDBASIN"): "plumbing",
    ("IfcTank", "STORAGE"): "tank",
}


def _manifest(model, entry):
    require(
        model.schema == "IFC4"
        and entry.keys()
        == review_context(entry).keys() | {"datum", "datumConfirmed", "positionErrorUm"}
        and entry["datumConfirmed"] is True
        and type(entry["positionErrorUm"]) is int
        and entry["positionErrorUm"] >= 0,
        "confirm the flood datum and give a natural position error per box",
    )


def _subject(product, kinds, name, unique):
    """The kind of one untyped subject holding its own named occurrence set."""
    kind = kinds.get((product.is_a(), product.PredefinedType))
    require(
        kind is not None
        and unique(product)
        and _plain(product)
        and not _products(product),
        "identify one untyped IFC4 subject of a supported kind",
    )
    _local(product, name, unique)
    return kind


def _datum(product, entry, unique):
    """The flood datum proxy named by the review, with its sole assignment."""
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
        "assign the named flood datum directly and exclusively to the subject",
    )
    return link, datum


def _measure(product, datum, link, entry, trace):
    """Subject bottom and datum top in world µm, with a joint vertical bound."""
    context, scale_mm, precision_mm = _project(product.file)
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
        "cover the entire subject footprint with the flood datum",
    )
    bottom_z, datum_z = round(low[2]), round(far[2])
    error = own + other + abs(low[2] - bottom_z) + abs(far[2] - datum_z)
    trace.update(datum=datum.GlobalId, assignment=link.GlobalId, boxesUm=boxes)
    return bottom_z, datum_z, ceil(error)


def _survey(product, entry, trace):
    model = product.file
    _manifest(model, entry)
    unique = _identified(model)
    _subject(
        product, {("IfcAirTerminal", "GRILLE"): "grille"}, "OregonCombustionAir", unique
    )
    link, datum = _datum(product, entry, unique)
    opening_z, datum_z, error = _measure(product, datum, link, entry, trace)
    return {"openingZUm": opening_z, "datumZUm": datum_z, "verticalErrorUm": error}


def _flood(product, entry, trace):
    model = product.file
    _manifest(model, entry)
    unique = _identified(model)
    asset = _subject(product, FLOOD_ASSETS, FLOOD_SET, unique)
    if asset == "furnace":
        require(product.ObjectType == "GasFurnace", "identify a gas furnace")
    (pset,) = _named(product, FLOOD_SET)
    require_review_reference(pset, entry["recordRef"])
    link, datum = _datum(product, entry, unique)
    require(
        not product.IsDeclaredBy
        and not product.HasProjections
        and not datum.IsDeclaredBy
        and not datum.HasProjections
        and not _named(datum, FLOOD_SET),
        "use a subject and datum without projections, declarations or a second record",
    )
    bottom_z, datum_z, error = _measure(product, datum, link, entry, trace)
    return {
        "bottomZUm": bottom_z,
        "datumZUm": datum_z,
        "verticalErrorUm": error,
        "asset": asset,
    }


_INVALID = (
    AttributeError,
    IndexError,
    KeyError,
    TypeError,
    RuntimeError,
    ArithmeticError,
)


def combustion_air(product, entry, trace):
    """Return grille bottom, datum top and a joint bound on vertical error."""
    try:
        return _survey(product, entry, trace)
    except _INVALID as exc:
        raise ValueError("invalid IFC combustion air survey") from exc


def flood_service(product, entry, trace):
    """Return service bottom, datum top, a joint vertical bound and the asset kind."""
    try:
        return _flood(product, entry, trace)
    except _INVALID as exc:
        raise ValueError("invalid IFC flood service survey") from exc
