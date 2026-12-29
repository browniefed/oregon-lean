"""Read a whole-door glazing fraction from IFC4 occurrence evidence."""

from fractions import Fraction
from math import ceil, ulp


def _definitions(door):
    for relation in door.IsDefinedBy:
        definition = relation.RelatingPropertyDefinition
        if definition.is_a("IfcPropertySetDefinitionSet"):
            yield from definition.wrappedValue
        else:
            yield definition


def _check_sources(door, common, fraction):
    """Reject panel schedules and competing readings, including grouped sets."""
    for definition in _definitions(door):
        name = (definition.Name or "").strip().casefold()
        if definition.is_a("IfcDoorPanelProperties") or name.startswith(
            "pset_doorpanel"
        ):
            raise ValueError("resolve separate door panel properties")
        if name == "pset_doorcommon" and definition != common:
            raise ValueError("resolve duplicate Pset_DoorCommon")
        if definition.is_a("IfcPropertySet"):
            items = list(definition.HasProperties)
        elif definition.is_a("IfcElementQuantity"):
            items = list(definition.Quantities)
        else:
            continue
        # A complex property or quantity can contain a separate panel schedule.
        seen = set()
        while items:
            item = items.pop()
            if item.id() in seen:
                raise ValueError("resolve repeated or circular door properties")
            seen.add(item.id())
            key = item.Name.strip().casefold()
            if key == "glazingareafraction" and (
                definition != common or item != fraction
            ):
                raise ValueError("resolve duplicate GlazingAreaFraction")
            if key in ("glazingarea", "panelglazingarea", "panelglazingareafraction"):
                raise ValueError("resolve separate glazing areas")
            if item.is_a("IfcComplexProperty"):
                items.extend(item.HasProperties)
            elif item.is_a("IfcPhysicalComplexQuantity"):
                items.extend(item.HasQuantities)


def glazing_share(product, entry, trace):
    """Return the glazing fraction and absolute uncertainty in integer ppm."""
    if __package__:
        from .building_ifc import door_leaf_count, named_values, occurrence_set, require
    else:
        from building_ifc import door_leaf_count, named_values, occurrence_set, require

    try:
        error = entry.get("glazingErrorPpm")
        require(
            type(error) is int and error >= 0,
            "supply a nonnegative integer glazingErrorPpm",
        )
        require(
            product.file.schema == "IFC4"
            and product.is_a("IfcDoor")
            and product.PredefinedType == "DOOR",
            "identify an IFC4 IfcDoor.DOOR occurrence",
        )
        require(not product.IsTypedBy, "resolve door type overrides")
        # The whole-door property does not require an operation schedule.
        require(
            not product.IsDecomposedBy
            and not product.IsNestedBy
            and not product.Decomposes
            and not product.Nests
            and not product.HasOpenings
            and (
                product.OperationType
                in (None, "NOTDEFINED", "SLIDING_TO_LEFT", "SLIDING_TO_RIGHT")
                or door_leaf_count(product) == 1
            ),
            "resolve door panel or assembly ambiguity",
        )
        common = occurrence_set(product, "Pset_DoorCommon", "IfcPropertySet")
        prop = named_values(common.HasProperties).get("GlazingAreaFraction")
        require(
            prop is not None
            and prop.is_a("IfcPropertySingleValue")
            and prop.Unit is None
            and prop.NominalValue is not None
            and prop.NominalValue.is_a("IfcPositiveRatioMeasure"),
            "supply a unitless GlazingAreaFraction as IfcPositiveRatioMeasure",
        )
        _check_sources(product, common, prop)
        ratio = prop.NominalValue.wrappedValue
        require(
            type(ratio) is float and 0 < ratio <= 1,
            "verify 0 < GlazingAreaFraction <= 1",
        )

        # A STEP decimal may parse to an exact ppm boundary. Enclose the
        # binary64 conversion even when rounding the parsed value costs zero.
        ppm = Fraction(ratio) * 1_000_000
        value = round(ppm)
        rounding = ceil(abs(ppm - value) + Fraction(ulp(ratio)) * 1_000_000)
        trace.update(
            glazingDefinition=common.GlobalId,
            glazingPropertyStepId=prop.id(),
            glazingAreaFraction=ratio,
            glazingErrorPpm=error,
            glazingRoundingPpm=rounding,
        )
        return {"value": value, "error": error + rounding}
    except (AttributeError, IndexError, TypeError, RuntimeError, OverflowError) as exc:
        raise ValueError("invalid door glazing evidence") from exc
