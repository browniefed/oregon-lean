"""Count the appliances and building storeys served by one IFC4 common vent."""

if __package__:
    from .appliance_links_ifc import _isolated
    from .building_ifc import occurrence_definitions, require, review_context
    from .ductless_disconnect_ifc import _local
    from .exhaust_opening_ifc import _products
    from .inspection_cycle_ifc import _identified
else:
    from appliance_links_ifc import _isolated
    from building_ifc import occurrence_definitions, require, review_context
    from ductless_disconnect_ifc import _local
    from exhaust_opening_ifc import _products
    from inspection_cycle_ifc import _identified


SURVEY_SET = "OregonCommonVent"
SURVEY = {"appliances", "appliancesConfirmed"}
INVALID = (
    AttributeError,
    IndexError,
    KeyError,
    TypeError,
    RuntimeError,
)


def _appliance_storey(appliance, unique):
    """The one whole storey containing an appliance and its owning building."""
    require(
        not appliance.ReferencedInStructures,
        "contain each appliance in one storey without extra spatial references",
    )
    (contained,) = appliance.ContainedInStructure
    storey = contained.RelatingStructure
    require(
        contained.is_a() == "IfcRelContainedInSpatialStructure"
        and contained.RelatedElements.count(appliance) == 1
        and storey.is_a() == "IfcBuildingStorey"
        and storey.CompositionType == "ELEMENT"
        and not storey.IsTypedBy
        and not storey.IsDeclaredBy
        and not storey.Nests
        and not storey.IsNestedBy
        and not any(
            child.is_a("IfcBuildingStorey")
            for rel in storey.IsDecomposedBy
            for child in rel.RelatedObjects
        )
        and unique(contained, storey),
        "contain each appliance directly in one whole building storey",
    )
    (parent,) = storey.Decomposes
    building = parent.RelatingObject
    require(
        parent.is_a() == "IfcRelAggregates"
        and parent.RelatedObjects.count(storey) == 1
        and building.is_a() == "IfcBuilding"
        and building.CompositionType in (None, "ELEMENT")
        and not building.IsTypedBy
        and not building.IsDeclaredBy
        and not building.Nests
        and not building.IsNestedBy
        and not any(
            rel.RelatingObject.is_a("IfcBuilding") for rel in building.Decomposes
        )
        and not any(
            child.is_a("IfcBuilding")
            for rel in building.IsDecomposedBy
            for child in rel.RelatedObjects
        )
        and unique(parent, building),
        "aggregate each appliance storey directly into one building",
    )
    return storey, building


def _survey(product, entry, trace):
    model = product.file
    require(
        model.schema == "IFC4"
        and isinstance(entry, dict)
        and isinstance(trace, dict)
        and entry.keys() == review_context(entry).keys() | SURVEY
        and entry["appliancesConfirmed"] is True,
        "confirm the common vent and its complete appliance inventory",
    )
    appliances = entry["appliances"]
    require(
        isinstance(appliances, list)
        and len(appliances) >= 2
        and all(isinstance(gid, str) for gid in appliances)
        and len(set(appliances)) == len(appliances),
        "list two or more distinct served appliances",
    )
    unique = _identified(model)
    require(
        unique(product)
        and product.is_a() == "IfcDuctSegment"
        and product.PredefinedType == "RIGIDSEGMENT"
        and _isolated(product)
        and not product.IsDeclaredBy
        and not _products(product),
        "identify one untyped IFC4 rigid common vent duct",
    )
    _local(product, SURVEY_SET, unique)
    (link,) = product.ReferencedBy
    related = link.RelatedObjects
    objects = {obj.GlobalId: obj for obj in related}
    require(
        link.is_a() == "IfcRelAssignsToProduct"
        and link.RelatedObjectsType in (None, "PRODUCT")
        and link.RelatingProduct == product
        and unique(link, *related)
        and len(related) == len(objects) == len(appliances)
        and set(objects) == set(appliances),
        "match the listed appliances to one exclusive common vent assignment",
    )
    storeys = {}
    building = None
    for gid in appliances:
        appliance = objects[gid]
        require(
            appliance.is_a() == "IfcUnitaryEquipment"
            and _isolated(appliance)
            and not appliance.IsDeclaredBy
            and not appliance.ReferencedBy
            and _products(appliance) == [link]
            and not occurrence_definitions(appliance, SURVEY_SET),
            "assign each untyped unitary equipment exclusively to this vent",
        )
        storey, owner = _appliance_storey(appliance, unique)
        if building is None:
            building = owner
        require(
            owner == building,
            "aggregate all served appliance storeys into the same building",
        )
        storeys[gid] = storey.GlobalId
    trace.update(
        assignment=link.GlobalId,
        building=building.GlobalId,
        applianceStoreys=storeys,
    )
    return {
        "applianceCount": len(storeys),
        "storeyCount": len(set(storeys.values())),
    }


def common_vent(product, entry, trace):
    """Count the reviewed appliances and distinct storeys served by one vent."""
    try:
        return _survey(product, entry, trace)
    except INVALID as exc:
        raise ValueError("invalid IFC common vent survey") from exc
