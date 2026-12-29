"""Read the recorded pressure ratings of one IFC4 pressure vessel or boiler.

Evidence only. No rule is applied and no verdict is drawn here.

The equipment is one IfcTank PRESSUREVESSEL or one IfcBoiler WATER or STEAM. It
carries one occurrence IfcPropertySet ``OregonPressureRatings`` of its own, with
``RecordRef`` matching the manifest and any of three optional pairs:
``PreviousMawp``/``PreviousMawpError``, ``RevisedMawp``/``RevisedMawpError`` and
``InspectionPressure``/``InspectionPressureError``. Each is an
IfcPressureMeasure with its own explicit unit. Nothing is taken from the project
unit assignment, and a missing pair is left out rather than derived from another
one. A maximum allowable working pressure is never read as the inspection basis
or the reverse.

Gauge and absolute pressure cannot be told apart from an IFC unit. Which basis
each recorded pressure uses is part of what ``ratingsConfirmed`` asserts.

The manifest entry carries the review context plus exactly ``ratingsConfirmed``.
"""

import re
from collections import Counter
from fractions import Fraction
from math import ceil, isfinite, ulp

if __package__:
    from .building_ifc import occurrence_definitions, require, review_context
else:
    from building_ifc import occurrence_definitions, require, review_context


RATINGS = "OregonPressureRatings"
RECORD = "RecordRef"
EQUIPMENT_KINDS = {
    ("IfcTank", "PRESSUREVESSEL"): "vessel",
    ("IfcBoiler", "WATER"): "boiler",
    ("IfcBoiler", "STEAM"): "boiler",
}
READINGS = {
    "PreviousMawp": "previousMawpMilliPsi",
    "RevisedMawp": "revisedMawpMilliPsi",
    "InspectionPressure": "inspectionPressureMilliPsi",
}
ERROR = "Error"
NAMES = {RECORD, *READINGS, *(name + ERROR for name in READINGS)}
PASCALS = {None: 1, "KILO": 1000, "MEGA": 1000000}
SYMBOLS = {None: "Pa", "KILO": "kPa", "MEGA": "MPa"}
# One pound-force per square inch from the exact pound, standard gravity and inch.
PSI_PASCALS = Fraction("0.45359237") * Fraction("9.80665") / Fraction("0.0254") ** 2
PSI_NAMES = {"psi", "pound-force per square inch"}
# A declared psi factor has to agree with the real one to three decimals of a pascal.
PSI_TOLERANCE = Fraction(1, 2000)
FACTOR_KINDS = {"IfcPressureMeasure", "IfcReal", "IfcRatioMeasure"}
PRESSURE_EXPONENTS = (-1, 1, -2, 0, 0, 0, 0)


def _pascal(unit):
    return (
        unit.is_a() == "IfcSIUnit"
        and unit.UnitType == "PRESSUREUNIT"
        and unit.Name == "PASCAL"
        and unit.Prefix in PASCALS
    )


def _unit(unit):
    """Thousandths of psi per unit, and the unit symbol. Nothing is defaulted."""
    require(unit is not None, "state the unit of each recorded pressure")
    if unit.is_a() == "IfcConversionBasedUnit":
        factor = unit.ConversionFactor
        size, base = factor.ValueComponent, factor.UnitComponent
        exponents = unit.Dimensions
        require(
            unit.UnitType == "PRESSUREUNIT"
            and unit.Name in PSI_NAMES
            and tuple(exponents) == PRESSURE_EXPONENTS
            and size.is_a() in FACTOR_KINDS
            and type(size.wrappedValue) is float
            and isfinite(size.wrappedValue)
            and _pascal(base)
            and abs(Fraction(size.wrappedValue) * PASCALS[base.Prefix] - PSI_PASCALS)
            <= PSI_TOLERANCE,
            "verify the declared psi conversion against the pascal",
        )
        # The factor identifies the unit. The recorded number is already in psi.
        return Fraction(1000), "psi"
    require(_pascal(unit), "resolve an unsupported pressure unit")
    return PASCALS[unit.Prefix] * 1000 / PSI_PASCALS, SYMBOLS[unit.Prefix]


def _measure(prop):
    require(
        prop.NominalValue.is_a() == "IfcPressureMeasure"
        and type(prop.NominalValue.wrappedValue) is float
        and isfinite(prop.NominalValue.wrappedValue),
        "record each pressure as a finite pressure measure",
    )
    return prop.NominalValue.wrappedValue


def _bounded(number, scale):
    """Exact thousandths of psi and the slack left by the stored binary number."""
    exact = Fraction(number) * scale
    return exact, 0 if exact.denominator == 1 else Fraction(ulp(number)) * scale


def _reading(pressure, tolerance):
    """One pressure and its recorded uncertainty, widened by every rounding."""
    require(
        pressure.Unit == tolerance.Unit,
        "record each pressure and its error in the same unit",
    )
    scale, symbol = _unit(pressure.Unit)
    amount, margin = _measure(pressure), _measure(tolerance)
    require(amount > 0 and margin >= 0, "resolve a pressure or error out of range")
    exact, slack = _bounded(amount, scale)
    spread, spare = _bounded(margin, scale)
    value = round(exact)
    error = ceil(abs(exact - value) + slack + spread + spare)
    require(value > error, "resolve an error as large as the recorded pressure")
    return (
        {"value": value, "error": error},
        {"value": amount, "error": margin, "unit": symbol},
    )


def _property_names(definition):
    if not definition.is_a("IfcPropertySet"):
        return set()
    return {prop.Name for prop in definition.HasProperties}


def _competing(obj, kind, link):
    """Whether any other definition on the occurrence or its type names a rating."""
    others = []
    for relation in obj.IsDefinedBy:
        if relation == link:
            continue
        definition = relation.RelatingPropertyDefinition
        others.extend(
            definition.wrappedValue
            if definition.is_a("IfcPropertySetDefinitionSet")
            else (definition,)
        )
    for relation in obj.IsTypedBy:
        declared = relation.RelatingType
        require(
            len(obj.IsTypedBy) == 1
            and relation.is_a() == "IfcRelDefinesByType"
            and declared.is_a() == kind[0] + "Type"
            and declared.PredefinedType == kind[1],
            "resolve an equipment type that conflicts with the classification",
        )
        others.extend(declared.HasPropertySets or ())
    return any(
        item.Name == RATINGS or _property_names(item) & (NAMES - {RECORD})
        for item in others
    )


def pressure_history(obj, entry, trace):
    """Classify the equipment and convert each recorded pressure pair to milli-psi."""
    try:
        require(
            isinstance(entry, dict)
            and set(entry) - review_context(entry).keys() == {"ratingsConfirmed"}
            and entry["ratingsConfirmed"] is True
            and isinstance(entry.get("recordRef"), str)
            and bool(entry["recordRef"]),
            "confirm the independently reviewed pressure bases and their record",
        )
        model = obj.file
        require(model.schema == "IFC4", "supply an IFC4 model")
        counts = Counter(root.GlobalId for root in model.by_type("IfcRoot"))

        def unique(*objects):
            return all(
                isinstance(item.GlobalId, str)
                and re.fullmatch(r"[0-3][0-9A-Za-z_$]{21}", item.GlobalId)
                and counts[item.GlobalId] == 1
                for item in objects
            )

        kind = (obj.is_a(), obj.PredefinedType)
        require(
            unique(obj) and kind in EQUIPMENT_KINDS,
            "resolve one pressure vessel or one water or steam boiler",
        )
        definitions = occurrence_definitions(obj, RATINGS)
        require(len(definitions) == 1, "record one set of pressure ratings")
        (pset,) = definitions
        (link,) = model.get_inverse(pset)
        require(
            pset.is_a() == "IfcPropertySet"
            and unique(pset, link)
            and link.is_a() == "IfcRelDefinesByProperties"
            and link.RelatingPropertyDefinition == pset
            and link.RelatedObjects == (obj,)
            and not _competing(obj, kind, link),
            "record the ratings once, on this occurrence alone",
        )
        props = {prop.Name: prop for prop in pset.HasProperties}
        require(
            len(props) == len(pset.HasProperties)
            and RECORD in props
            and set(props) <= NAMES
            and all(
                prop.is_a() == "IfcPropertySingleValue"
                and model.get_total_inverses(prop) == 1
                for prop in props.values()
            ),
            "resolve repeated, shared or unsupported rating properties",
        )
        record = props[RECORD]
        require(
            record.Unit is None
            and record.NominalValue.is_a() == "IfcIdentifier"
            and record.NominalValue.wrappedValue == entry["recordRef"],
            "match the rating record to the reviewed record",
        )
        result = {"equipmentKind": EQUIPMENT_KINDS[kind]}
        readings = {}
        for name, field in READINGS.items():
            require(
                (name in props) == (name + ERROR in props),
                "pair each recorded pressure with its error",
            )
            if name in props:
                result[field], readings[name] = _reading(
                    props[name], props[name + ERROR]
                )
        trace.update(
            equipment=obj.GlobalId,
            equipmentKind=result["equipmentKind"],
            definition=pset.GlobalId,
            readings=readings,
        )
        return result
    except (
        AttributeError,
        TypeError,
        IndexError,
        KeyError,
        RuntimeError,
        OverflowError,
    ) as exc:
        raise ValueError("invalid IFC pressure rating record") from exc
