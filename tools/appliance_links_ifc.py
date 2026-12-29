"""Reconcile one inspected appliance and one exclusive IFC4 assignment."""

if __package__:
    from .building_ifc import inspection_record, require, review_context
    from .ductless_disconnect_ifc import _local
    from .exhaust_opening_ifc import _plain, _products
    from .inspection_cycle_ifc import _identified
else:
    from building_ifc import inspection_record, require, review_context
    from ductless_disconnect_ifc import _local
    from exhaust_opening_ifc import _plain, _products
    from inspection_cycle_ifc import _identified


def _isolated(obj):
    # The assignment-only profile cannot reconcile a second path through
    # controls, ports or element connections, even for an absent switch.
    return _plain(obj) and not obj.IsNestedBy and not any(
        rel.is_a("IfcRelFlowControlElements")
        or rel.is_a("IfcRelConnectsElements")
        or rel.is_a("IfcRelConnectsPortToElement")
        for rel in obj.file.get_inverse(obj)
    )


def _assignment(product, entry, field, survey, unique):
    require(
        product.file.schema == "IFC4"
        and unique(product)
        and _isolated(product)
        and not _products(product)
        and entry.keys()
        == review_context(entry).keys() | {field, "assignmentConfirmed"}
        and entry["assignmentConfirmed"] is True,
        "confirm the appliance and its entire assignment inventory",
    )
    _local(product, survey, unique)
    if entry[field] is None:
        require(not product.ReferencedBy, "reconcile the unlisted appliance assignment")
        return None
    (link,) = product.ReferencedBy
    (part,) = link.RelatedObjects
    require(
        link.is_a() == "IfcRelAssignsToProduct"
        and link.RelatedObjectsType in (None, "PRODUCT")
        and link.RelatingProduct == product
        and unique(link, part)
        and part.GlobalId == entry[field]
        and _isolated(part)
        and not part.ReferencedBy
        and _products(part) == [link],
        "assign the named component directly to one appliance",
    )
    return part


def oil_vent(product, entry, trace):
    require(
        product.is_a() == "IfcUnitaryEquipment"
        and product.PredefinedType == "USERDEFINED"
        and product.ObjectType == "OilFurnace",
        "identify the oil furnace",
    )
    unique = _identified(product.file)
    device = _assignment(product, entry, "device", "OregonOilVent", unique)
    if device is None:
        return {"devicePresent": False}
    require(
        device.is_a() == "IfcSensor"
        and device.PredefinedType == "USERDEFINED"
        and device.ObjectType == "BlockedVentSwitch",
        "identify the blocked vent device",
    )
    name = "OregonBlockedVentSwitch"
    _local(device, name, unique)
    detail = {}
    record, _ = inspection_record(
        device,
        name,
        entry["recordRef"],
        dict.fromkeys(
            ("StopsBurner", "ManualReset", "InstalledPerInstructions"), "IfcBoolean"
        ),
        detail,
    )
    trace.update(device=device.GlobalId, deviceReview=detail)
    return {"devicePresent": True, **record}


def powered_equipment(product, entry, trace):
    require(
        product.is_a() == "IfcElectricGenerator"
        and product.PredefinedType in ("STANDALONE", "ENGINEGENERATOR"),
        "identify the surveyed generator",
    )
    drive = _assignment(
        product, entry, "engine", "OregonPoweredEquipment", _identified(product.file)
    )
    require(
        drive is not None and drive.is_a() == "IfcEngine",
        "assign a verified prime mover",
    )
    if drive.PredefinedType == "INTERNALCOMBUSTION":
        require(drive.ObjectType is None, "resolve conflicting engine labels")
        kind = "internalCombustion"
    else:
        require(
            drive.PredefinedType == "USERDEFINED"
            and drive.ObjectType == "GasTurbine"
            and product.PredefinedType == "STANDALONE",
            "verify the generator drive classification",
        )
        kind = "turbine"
    trace["engine"] = drive.GlobalId
    return {"drive": kind}
