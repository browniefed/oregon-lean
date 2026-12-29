"""Total the fuel oil actually stored in the indoor tanks of one IFC4 building.

The reviewer confirms the complete tank inventory. Each listed tank carries
its own OregonOilQuantity record of the oil actually stored, not the tank
capacity, in millilitres with an error bounding the distance to the truth.
The caller reads OregonOilStorage. Nothing here decides a legal question.
"""

import re

if __package__:
    from .building_ifc import (
        inspection_record,
        occurrence_definitions,
        require,
        review_context,
    )
    from .ductless_disconnect_ifc import _local
    from .exhaust_opening_ifc import _plain
    from .inspection_cycle_ifc import _identified
else:
    from building_ifc import (
        inspection_record,
        occurrence_definitions,
        require,
        review_context,
    )
    from ductless_disconnect_ifc import _local
    from exhaust_opening_ifc import _plain
    from inspection_cycle_ifc import _identified


SURVEY_SET = "OregonOilStorage"
QUANTITY_SET = "OregonOilQuantity"
SURVEY = {"tanks", "tanksConfirmed"}
KIND = "IndoorFuelOil"
FIELDS = {"StoredMl": "IfcInteger", "StoredMlError": "IfcInteger"}
INVALID = (
    AttributeError,
    IndexError,
    KeyError,
    TypeError,
    RuntimeError,
)


def _fuel_oil(label):
    """Whether a free text label could be read as the indoor fuel oil kind."""
    return (
        isinstance(label, str) and "fueloil" in re.sub(r"[\W_]", "", label).casefold()
    )


def _listed(tank):
    return (
        tank.is_a() == "IfcTank"
        and tank.PredefinedType == "STORAGE"
        and tank.ObjectType == KIND
    )


def _unrelated(tank):
    """Whether an unlisted tank plainly is not indoor fuel oil storage."""
    return (
        (
            tank.PredefinedType == "EXPANSION"
            or tank.ObjectType in ("Rainwater", "PotableWater", "Propane")
            or (tank.ObjectType is None and tank.Name in ("Rainwater", "PotableWater"))
        )
        and not _fuel_oil(tank.Name)
        and not _fuel_oil(tank.ObjectType)
        and not occurrence_definitions(tank, QUANTITY_SET)
        and not any(
            _fuel_oil(rel.RelatingType.ElementType) or _fuel_oil(rel.RelatingType.Name)
            for rel in tank.IsTypedBy
        )
    )


def _survey(product, entry, trace):
    model = product.file
    require(
        model.schema == "IFC4"
        and isinstance(entry, dict)
        and isinstance(trace, dict)
        and entry.keys() == review_context(entry).keys() | SURVEY
        and entry["tanksConfirmed"] is True,
        "confirm the building and its complete indoor fuel oil tank inventory",
    )
    ids = entry["tanks"]
    require(
        type(ids) is list
        and all(type(gid) is str for gid in ids)
        and len(set(ids)) == len(ids),
        "list the distinct indoor fuel oil tanks",
    )
    unique = _identified(model)
    require(
        unique(product)
        and product.is_a() == "IfcBuilding"
        and list(model.by_type("IfcBuilding")) == [product]
        and product.CompositionType in (None, "ELEMENT")
        and not product.IsTypedBy
        and not product.IsDeclaredBy
        and not product.Nests
        and not product.IsNestedBy,
        "identify the only building of a single building IFC4 model",
    )
    _local(product, SURVEY_SET, unique)
    found = {}
    for tank in model.by_type("IfcTank"):
        if _listed(tank):
            require(
                unique(tank) and tank.GlobalId not in found,
                "identify each indoor fuel oil tank",
            )
            found[tank.GlobalId] = tank
        else:
            require(_unrelated(tank), "resolve an ambiguous fuel oil tank")
    require(
        found.keys() == set(ids)
        and sum(
            definition.Name == QUANTITY_SET
            for definition in model.by_type("IfcPropertySetDefinition")
        )
        == len(ids),
        "match the listed tanks to every indoor fuel oil tank in the model",
    )
    details = {}
    value = error = 0
    for gid in ids:
        tank = found[gid]
        require(
            _plain(tank) and not tank.IsDeclaredBy and not tank.ReferencedInStructures,
            "supply each tank untyped and without extra spatial references",
        )
        (contained,) = tank.ContainedInStructure
        require(
            contained.is_a() == "IfcRelContainedInSpatialStructure"
            and contained.RelatingStructure == product
            and contained.RelatedElements.count(tank) == 1
            and unique(contained),
            "contain each tank directly in the building",
        )
        _local(tank, QUANTITY_SET, unique)
        detail = details[gid] = {"containment": contained.GlobalId}
        record, _ = inspection_record(
            tank, QUANTITY_SET, entry["recordRef"], FIELDS, detail
        )
        require(
            record.keys() == {"storedMl", "storedMlError"}
            and all(type(v) is int and v >= 0 for v in record.values()),
            "record the oil actually stored in each tank and its error",
        )
        value += record["storedMl"]
        error += record["storedMlError"]
    trace.update(building=product.GlobalId, tanks=details)
    return {"storedMl": {"value": value, "error": error}, "tankCount": len(ids)}


def oil_storage(product, entry, trace):
    """Total the reviewed indoor fuel oil stored in one building, with its error."""
    try:
        return _survey(product, entry, trace)
    except INVALID as exc:
        raise ValueError("invalid IFC oil storage survey") from exc
