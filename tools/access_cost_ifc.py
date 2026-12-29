"""Extract reviewed IFC4 lump sums for one building in whole USD cents."""

import re
from collections import Counter
from fractions import Fraction
from math import ulp

if __package__:
    from .building_ifc import require
else:
    from building_ifc import require


REQUIRED = {"currentCents", "pathCents", "claimedBasisCents"}
ROLES = REQUIRED | {"priorCents"}


def _inventory(building, entry):
    items = entry.get("costItems")
    require(
        entry.get("costScheduleConfirmed") is True
        and isinstance(items, dict)
        and REQUIRED <= items.keys() <= ROLES
        and not ROLES.intersection(entry),
        "confirm the complete cost schedule and identify each role by GlobalId",
    )
    ids = [building.GlobalId, *items.values()]
    counts = Counter(obj.GlobalId for obj in building.file.by_type("IfcRoot"))
    require(
        all(
            isinstance(key, str)
            and re.fullmatch(r"[0-3][0-9A-Za-z_$]{21}", key)
            and counts[key] == 1
            for key in ids
        )
        and len(set(ids)) == len(ids),
        "identify the building and distinct cost items by unique GlobalId",
    )
    reviewed = {}
    for link in building.HasAssignments:
        if not link.is_a("IfcRelAssignsToControl"):
            continue
        item = link.RelatingControl
        if not item.is_a("IfcCostItem"):
            continue
        require(
            link.RelatedObjects == (building,)
            and link.RelatedObjectsType in (None, "PRODUCT")
            and len(item.Controls) == 1
            and item.Name not in reviewed
            and items.get(item.Name) == item.GlobalId,
            "assign each reviewed cost role exactly once to this building alone",
        )
        reviewed[item.Name] = item
    require(reviewed.keys() == items.keys(), "missing assigned cost items")
    return reviewed


def _cents(item):
    require(
        item.CostQuantities is None
        and not item.IsTypedBy
        and not item.IsDeclaredBy
        and not item.Declares
        and not item.IsDefinedBy
        and not item.HasAssignments
        and not item.IsDecomposedBy
        and not item.Decomposes
        and not item.IsNestedBy
        and not item.Nests
        and item.PredefinedType in (None, "NOTDEFINED")
        and item.ObjectType is None
        and item.CostValues
        and len(item.CostValues) == 1,
        "use one occurrence lump sum without quantities, types or related costs",
    )
    value = item.CostValues[0]
    require(
        value.is_a("IfcCostValue")
        and value.AppliedValue is not None
        and value.AppliedValue.is_a("IfcMonetaryMeasure")
        and value.UnitBasis is None
        and value.ApplicableDate is None
        and value.FixedUntilDate is None
        and value.Category is None
        and value.Condition is None
        and value.ArithmeticOperator is None
        and value.Components is None,
        "use a single unconditional IfcMonetaryMeasure without rates or calculations",
    )
    dollars = value.AppliedValue.wrappedValue
    # Use the decoded decimal amount. Binary multiplication can turn $0.29
    # into 28.999... cents. Reject magnitudes where adjacent cents can alias.
    require(
        type(dollars) is float and dollars >= 0 and ulp(dollars) < 0.01,
        "verify nonnegative USD amounts with cent precision",
    )
    cents = Fraction(str(dollars)) * 100
    require(cents.denominator == 1, "use whole USD cents without rounding")
    return int(cents)


def travel_costs(building, entry, trace):
    """Return the reviewed roles in cents, omitting priorCents when absent."""
    try:
        require(
            building.is_a("IfcBuilding")
            and building.file.schema == "IFC4"
            and isinstance(entry, dict)
            and isinstance(trace, dict),
            "expected an IFC4 building, review entry and trace record",
        )
        projects = building.file.by_type("IfcProject")
        require(len(projects) == 1, "identify one IFC project")
        currencies = [
            unit.Currency
            for unit in projects[0].UnitsInContext.Units
            if unit.is_a("IfcMonetaryUnit")
        ]
        require(currencies == ["USD"], "declare one USD project currency")
        reviewed = _inventory(building, entry)
        costs = {role: _cents(item) for role, item in reviewed.items()}
        trace.update(costItems=dict(entry["costItems"]), costCurrency="USD")
        return costs
    except (AttributeError, IndexError, TypeError, RuntimeError, OverflowError) as exc:
        raise ValueError("invalid IFC cost evidence") from exc
