"""Review one rectangular IFC barrier, its base and a level roof interface."""

import re
from fractions import Fraction

if __package__:
    from .building_ifc import occurrence_set, require, review_context
    from .egress_volume_ifc import _distance, _survey
    from .exhaust_fan_ifc import _properties
    from .park_lot_ifc import _project
else:
    from building_ifc import occurrence_set, require, review_context
    from egress_volume_ifc import _distance, _survey
    from exhaust_fan_ifc import _properties
    from park_lot_ifc import _project


def _rating(wall, trace):
    definition = occurrence_set(wall, "Pset_WallCommon", "IfcPropertySet")
    matches = []
    for link in wall.IsDefinedBy:
        source = link.RelatingPropertyDefinition
        sets = (
            source.wrappedValue
            if source.is_a("IfcPropertySetDefinitionSet")
            else (source,)
        )
        for item in sets:
            for prop in _properties(item):
                if prop.Name.strip().casefold() in ("firerating", "ratingminutes"):
                    matches.append((item, prop))
    ((owner, prop),) = matches
    require(
        owner == definition
        and prop in definition.HasProperties
        and prop.Name == "FireRating"
        and prop.is_a("IfcPropertySingleValue")
        and prop.NominalValue.is_a("IfcLabel")
        and prop.Unit is None,
        "verify one occurrence fire rating",
    )
    match = re.fullmatch(r"([0-9]{1,4}) (min|h)", prop.NominalValue.wrappedValue)
    require(match, "supply an explicit whole-number minutes or hours rating")
    trace["ratingProperty"] = prop.id()
    return int(match[1]) * (60 if match[2] == "h" else 1)


def service_barrier(wall, entry, trace):
    """Report the joint elevations on a common local datum, without resolving contact."""
    require(
        set(entry) - review_context(entry).keys() == {"base", "sheathing", "errorUm"}
        and type(entry["errorUm"]) is int
        and entry["errorUm"] >= 0,
        "identify both interfaces and uncertainty without overrides",
    )
    model = wall.file
    ids = [root.GlobalId for root in model.by_type("IfcRoot")]
    keys = [wall.GlobalId, entry["base"], entry["sheathing"]]
    require(
        all(
            isinstance(k, str)
            and re.fullmatch(r"[0-3][0-9A-Za-z_$]{21}", k)
            and ids.count(k) == 1
            for k in keys
        )
        and len(set(keys)) == 3,
        "identify a unique wall, base and sheathing",
    )
    base, roof = (model.by_guid(k) for k in keys[1:])
    require(
        (
            base.is_a("IfcFooting")
            or (base.is_a("IfcSlab") and base.PredefinedType == "BASESLAB")
        )
        and roof.is_a("IfcSlab")
        and roof.PredefinedType == "ROOF",
        "identify footing or base slab and roof sheathing",
    )
    context, scale, precision = _project(model)
    allowance = precision + Fraction(entry["errorUm"], 1000)

    def survey(obj):
        require(
            not obj.HasOpenings
            and not obj.HasProjections
            and not obj.Nests
            and not obj.Decomposes,
            "review modified or compound elements separately",
        )
        return _survey(obj, context, scale, allowance)

    (rect, bottom, err), top, dz = survey(wall)
    (floor, _, fe), low, dl = survey(base)
    (deck, high, de), _, dh = survey(roof)
    for other, e in ((floor, fe), (deck, de)):
        require(
            all(
                other[i] + e <= rect[i] - err and rect[i + 1] + err <= other[i + 1] - e
                for i in (0, 2)
            ),
            "confirm the full wall footprint is over the base and under the sheathing",
        )
    origin = min(bottom - dz, low - dl, high - dh) - 1
    trace.update(base=base.GlobalId, sheathing=roof.GlobalId, datumMm=str(origin))
    return {
        "baseKind": "foundation" if base.is_a("IfcFooting") else "onGradeSlab",
        "ratingMinutes": _rating(wall, trace),
        "wallBottomUm": _distance(bottom - origin, dz),
        "wallTopUm": _distance(top - origin, dz),
        "baseTopUm": _distance(low - origin, dl),
        "sheathingBottomUm": _distance(high - origin, dh),
    }
