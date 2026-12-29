"""Read a reviewed fixed service breaker rating from an IFC4 occurrence."""

if __package__:
    from .building_ifc import named_values, occurrence_set, require
else:
    from building_ifc import named_values, occurrence_set, require


COMMON = "Pset_ElectricalDeviceCommon"
RATING_TERMS = (
    "current",
    "ampere",
    "amps",
    "ampacity",
    "trip",
    "setting",
    "adjustable",
    "breakerrating",
    "servicerating",
    "servicecapacity",
)


def _key(name):
    return "".join(c for c in (name or "").casefold() if c.isalnum())


def _definitions(product):
    for relation in product.IsDefinedBy:
        definition = relation.RelatingPropertyDefinition
        if definition.is_a("IfcPropertySetDefinitionSet"):
            yield from definition.wrappedValue
        else:
            yield definition


def _has_current(item):
    # Include bounded, list and table values under vendor-specific names.
    for attribute in item:
        values = attribute if isinstance(attribute, tuple) else (attribute,)
        for value in values:
            if hasattr(value, "is_a") and value.is_a("IfcElectricCurrentMeasure"):
                return True
    return False


def _check_sources(product, common, rating):
    for definition in _definitions(product):
        name = _key(definition.Name)
        require(
            (name != _key(COMMON) or definition == common)
            and name != "psetprotectivedeviceoccurrence"
            and not any(term in name for term in RATING_TERMS),
            "resolve duplicate electrical properties or breaker settings",
        )
        if definition.is_a("IfcPropertySet"):
            items = list(definition.HasProperties)
        elif definition.is_a("IfcElementQuantity"):
            items = list(definition.Quantities)
        else:
            continue
        seen = set()
        while items:
            item = items.pop()
            require(item.id() not in seen, "resolve repeated or circular properties")
            seen.add(item.id())
            if definition == common and item == rating:
                continue
            key = _key(item.Name)
            require(
                not any(term in key for term in RATING_TERMS)
                and not _has_current(item),
                "resolve competing current or trip evidence",
            )
            if item.is_a("IfcComplexProperty"):
                items.extend(item.HasProperties)
            elif item.is_a("IfcPhysicalComplexQuantity"):
                items.extend(item.HasQuantities)


def _check_lot(product, lot):
    links = product.ContainedInStructure
    require(len(links) == 1, "verify one direct lot containment")
    site = links[0].RelatingStructure
    require(
        isinstance(lot, str)
        and lot.strip()
        and site.is_a("IfcSite")
        and site.GlobalId == lot
        and sum(s.GlobalId == lot for s in product.file.by_type("IfcSite")) == 1,
        "identify the directly containing IfcSite by unique lot GlobalId",
    )


def _check_units(model):
    projects = model.by_type("IfcProject")
    require(len(projects) == 1, "identify one IFC project")
    units = [
        u
        for u in projects[0].UnitsInContext.Units
        if getattr(u, "UnitType", None) == "ELECTRICCURRENTUNIT"
    ]
    require(
        len(units) == 1
        and units[0].is_a("IfcSIUnit")
        and units[0].Name == "AMPERE"
        and units[0].Prefix is None,
        "declare one unprefixed project ampere unit",
    )


def service_current(product, entry, trace):
    """Return positive whole amperes only for a confirmed fixed service rating."""
    try:
        require(
            entry.get("fixedServiceRatingConfirmed") is True,
            "verify that the fixed breaker rating is the service capacity",
        )
        require(
            product.file.schema == "IFC4"
            and product.is_a("IfcProtectiveDevice")
            and product.PredefinedType == "CIRCUITBREAKER",
            "identify an IFC4 IfcProtectiveDevice.CIRCUITBREAKER",
        )
        require(
            not product.IsTypedBy
            and not product.HasControlElements
            and not product.IsDecomposedBy
            and all(
                part.is_a("IfcDistributionPort")
                for link in product.IsNestedBy
                for part in link.RelatedObjects
            ),
            "resolve breaker type, controls or separate trip units",
        )
        _check_lot(product, entry.get("lot"))
        _check_units(product.file)
        common = occurrence_set(product, COMMON, "IfcPropertySet")
        rating = named_values(common.HasProperties).get("RatedCurrent")
        require(
            rating is not None
            and rating.is_a("IfcPropertySingleValue")
            and rating.Unit is None
            and rating.NominalValue is not None
            and rating.NominalValue.is_a("IfcElectricCurrentMeasure"),
            "supply a single RatedCurrent as IfcElectricCurrentMeasure in project units",
        )
        _check_sources(product, common, rating)
        value = rating.NominalValue.wrappedValue
        require(
            type(value) is float and value.is_integer() and 0 < value < 2**53,
            "verify positive, exactly representable whole amperes",
        )
        amps = int(value)
        trace.update(
            ratingSource=COMMON + ".RatedCurrent", ratingUnit="AMPERE", ratedAmps=amps
        )
        return amps
    except (AttributeError, IndexError, TypeError, RuntimeError, OverflowError) as exc:
        raise ValueError("invalid IFC service rating evidence") from exc
