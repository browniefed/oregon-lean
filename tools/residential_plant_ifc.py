"""Reviewed IFC4 service categories and direct room containment."""

if __package__:
    from .building_ifc import require, review_context
    from .ductless_disconnect_ifc import _local
    from .exhaust_opening_ifc import _plain
    from .inspection_cycle_ifc import _identified
else:
    from building_ifc import require, review_context
    from ductless_disconnect_ifc import _local
    from exhaust_opening_ifc import _plain
    from inspection_cycle_ifc import _identified


def _verified(product, entry, name, extra):
    unique = _identified(product.file)
    require(
        product.file.schema == "IFC4"
        and entry.keys() == review_context(entry).keys() | extra
        and entry["classificationConfirmed"] is True
        and unique(product)
        and _plain(product)
        and not product.IsDeclaredBy
        and not product.ReferencedInStructures,
        "confirm one untyped occurrence and its reviewed classification",
    )
    _local(product, name, unique)
    return unique


def oil_tank(product, entry):
    _verified(product, entry, "OregonOilTank", {"classificationConfirmed"})
    roles = {"IndoorFuelOil": "indoor", "UndergroundFuelOil": "underground"}
    require(
        product.is_a() == "IfcTank"
        and product.PredefinedType == "STORAGE"
        and product.ObjectType in roles,
        "verify the fuel oil supply tank class and location",
    )
    return {"location": roles[product.ObjectType]}


def heater(product, entry, trace):
    unique = _verified(
        product, entry, "OregonResidentialHeater", {"classificationConfirmed", "room"}
    )
    kinds = {"WaterHeater": "water", "PoolHeater": "pool", "SpaHeater": "spa"}
    require(
        product.is_a() == "IfcUnitaryEquipment"
        and product.PredefinedType == "USERDEFINED"
        and product.ObjectType in kinds,
        "identify the heater service",
    )
    (link,) = product.ContainedInStructure
    room = link.RelatingStructure
    require(
        link.is_a() == "IfcRelContainedInSpatialStructure"
        and link.RelatedElements.count(product) == 1
        and unique(link, room)
        and room.is_a() == "IfcSpace"
        and room.GlobalId == entry["room"]
        and room.CompositionType == "ELEMENT"
        and room.PredefinedType == "USERDEFINED"
        and room.ObjectType in ("Attic", "NonAtticRoom")
        and not room.IsTypedBy
        and not room.IsDecomposedBy
        and not room.IsDeclaredBy
        and not room.IsNestedBy
        and not room.Nests,
        "verify direct containment in one reviewed room",
    )
    trace.update(room=room.GlobalId, containment=link.GlobalId)
    return {"kind": kinds[product.ObjectType], "inAttic": room.ObjectType == "Attic"}
