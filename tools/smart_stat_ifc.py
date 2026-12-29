"""Read the rated heating and cooling capacity of one IFC4 unitary equipment.

The manifest entry carries the review context plus exactly ``ratingsConfirmed``,
``errorW`` and ``modesConfirmed``. ``modesConfirmed`` names the rated modes
(``heating``, ``cooling`` or ``both``) so that a rating dropped from the model
cannot silently narrow the review. ``errorW`` is the uncertainty of any one
rating. Nothing here applies a capacity threshold.
"""

import re
from collections import Counter
from fractions import Fraction
from math import ceil, isfinite, ulp

if __package__:
    from .building_ifc import require, review_context
    from .exhaust_fan_ifc import _properties
else:
    from building_ifc import require, review_context
    from exhaust_fan_ifc import _properties


PSET = "OregonRatedCapacity"
REVIEW_KEYS = {"ratingsConfirmed", "errorW", "modesConfirmed"}
MODES = {
    "heating": ("Heating",),
    "cooling": ("Cooling",),
    "both": ("Heating", "Cooling"),
}
# Competing capacity readings outside the rating set, compared case-insensitively.
OVERRIDES = ("capacity", "capacityw", "capacitykw", "heatingw", "coolingw")


def _rating_set(obj):
    """Reject competing readings even in grouped sets or nested properties."""
    sets = []
    for link in obj.IsDefinedBy:
        source = link.RelatingPropertyDefinition
        definitions = (
            source.wrappedValue
            if source.is_a("IfcPropertySetDefinitionSet")
            else (source,)
        )
        for definition in definitions:
            if (definition.Name or "").strip().casefold() == PSET.casefold():
                require(
                    link.is_a() == "IfcRelDefinesByProperties"
                    and link.RelatedObjects == (obj,),
                    "assign OregonRatedCapacity to this unit alone",
                )
                sets.append(definition)
                continue
            for prop in _properties(definition):
                require(
                    not prop.Name.strip().casefold().endswith(OVERRIDES),
                    "resolve capacity readings outside OregonRatedCapacity",
                )
    require(
        len(sets) == 1
        and sets[0].is_a() == "IfcPropertySet"
        and sets[0].Name == PSET
        and not sets[0].DefinesType
        and len(sets[0].DefinesOccurrence) == 1,
        "supply one occurrence OregonRatedCapacity property set",
    )
    return sets[0]


def _watts(prop, model):
    """Exact watts and a bound on STEP decimal parsing, both rational."""
    unit = prop.Unit
    require(
        prop.is_a() == "IfcPropertySingleValue"
        and model.get_total_inverses(prop) == 1
        and prop.NominalValue.is_a() == "IfcPowerMeasure"
        and unit is not None
        and unit.is_a() == "IfcSIUnit"
        and unit.UnitType == "POWERUNIT"
        and unit.Name == "WATT"
        and unit.Prefix in (None, "KILO"),
        "state each rated capacity as a power measure in explicit W or kW",
    )
    raw = prop.NominalValue.wrappedValue
    require(
        type(raw) is float and isfinite(raw) and raw > 0,
        "verify a finite positive rated capacity",
    )
    scale = 1000 if unit.Prefix else 1
    return Fraction(raw) * scale, Fraction(ulp(raw)) * scale


def smart_stat(obj, entry, trace):
    """Report which modes are rated and a whole-watt reading for each."""
    try:
        require(
            isinstance(entry, dict)
            and isinstance(trace, dict)
            and set(entry) - review_context(entry).keys() == REVIEW_KEYS
            and entry["ratingsConfirmed"] is True
            and type(entry["errorW"]) is int
            and entry["errorW"] >= 0
            and isinstance(entry["modesConfirmed"], str)
            and entry["modesConfirmed"] in MODES,
            "confirm the ratings, their uncertainty and rated modes without overrides",
        )
        model = obj.file
        require(
            model.schema == "IFC4"
            and obj.is_a() == "IfcUnitaryEquipment"
            and not obj.IsTypedBy
            and not obj.IsDeclaredBy,
            "identify one untyped IFC4 unitary equipment occurrence",
        )
        definition = _rating_set(obj)
        counts = Counter(root.GlobalId for root in model.by_type("IfcRoot"))
        require(
            all(
                isinstance(key, str)
                and re.fullmatch(r"[0-3][0-9A-Za-z_$]{21}", key)
                and counts[key] == 1
                for key in (obj.GlobalId, definition.GlobalId)
            ),
            "identify the unit and its rating set by unique GlobalIds",
        )
        props = definition.HasProperties
        names = [prop.Name for prop in props]
        mode = entry["modesConfirmed"]
        require(
            sorted(names) == sorted(MODES[mode]),
            "reconcile the rated modes with the confirmed inventory",
        )
        result, ratings = {"mode": mode}, {}
        for name in MODES[mode]:
            prop = props[names.index(name)]
            exact, slack = _watts(prop, model)
            value = round(exact)
            rounding = ceil(abs(exact - value) + slack)
            ratings[name] = {
                "stepId": prop.id(),
                "unitStepId": prop.Unit.id(),
                "watts": str(exact),
                "roundingW": rounding,
            }
            result[name.lower() + "W"] = {
                "value": value,
                "error": entry["errorW"] + rounding,
            }
        trace.update(
            ratingDefinition=definition.GlobalId,
            ratings=ratings,
            errorW=entry["errorW"],
        )
        return result
    except (
        AttributeError,
        IndexError,
        KeyError,
        TypeError,
        RuntimeError,
        OverflowError,
    ) as exc:
        raise ValueError("invalid IFC rated capacity evidence") from exc
