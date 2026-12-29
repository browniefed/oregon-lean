"""Survey one dumbwaiter access panel relative to its finished landing.

The access group establishes the association. No storey or nearest slab
heuristic is used. Permanence and functional suitability require review.
"""

import re
from collections import Counter
from fractions import Fraction
from math import ceil, ulp

if __package__:
    from .building_ifc import box, require, review_context
    from .park_lot_ifc import _frame, _position, _project
else:
    from building_ifc import box, require, review_context
    from park_lot_ifc import _frame, _position, _project

FIELDS = {"group", "landing", "stairs", "ladders", "surveyConfirmed", "errorUm"}


def _top(obj, context, scale):
    require(
        not obj.IsTypedBy
        and not obj.HasOpenings
        and not obj.HasProjections
        and not obj.IsDecomposedBy
        and not obj.IsNestedBy
        and obj.Representation.is_a("IfcProductDefinitionShape"),
        "use intact untyped panel and landing solids",
    )
    # Validate the chain (including cycle detection) before walking it.
    placement = obj.ObjectPlacement
    _frame(placement, scale)
    _, _, z, _, _, _, height = box(obj, scale, context)
    (representation,) = obj.Representation.Representations
    (solid,) = representation.Items
    require(representation.is_a("IfcShapeRepresentation"), "use a shape representation")
    elevations = [solid.Depth]
    if solid.Position is not None:
        _position(solid.Position, scale)
        elevations.append(solid.Position.Location.Coordinates[2])
    while placement is not None:
        elevations.append(placement.RelativePlacement.Location.Coordinates[2])
        placement = placement.PlacementRelTo
    # Account for the decimal round trip at every vertical translation.
    allowance = 2 * scale * sum(Fraction(ulp(v)) for v in elevations)
    return z + height, allowance


def _route(panel, entry):
    model = panel.file
    require(
        model.schema == "IFC4"
        and panel.is_a() == "IfcDoor"
        and panel.PredefinedType == "USERDEFINED"
        and panel.ObjectType == "DumbwaiterAccessPanel",
        "identify an IFC4 dumbwaiter access panel",
    )
    stairs, ladders = entry["stairs"], entry["ladders"]
    require(
        isinstance(stairs, list) and isinstance(ladders, list),
        "supply both route inventories",
    )
    keys = [panel.GlobalId, entry["landing"], *stairs, *ladders]
    ids = Counter(item.GlobalId for item in model.by_type("IfcRoot"))
    (link,) = [
        rel
        for rel in panel.HasAssignments
        if rel.is_a("IfcRelAssignsToGroup")
        and rel.RelatingGroup.ObjectType == "DumbwaiterRoute"
    ]
    group = link.RelatingGroup
    all_ids = [*keys, entry["group"], link.GlobalId]
    require(
        all(
            isinstance(key, str)
            and re.fullmatch(r"[0-3][0-9A-Za-z_$]{21}", key)
            and ids[key] == 1
            for key in all_ids
        )
        and len(set(all_ids)) == len(all_ids)
        and group.is_a() == "IfcGroup"
        and group.GlobalId == entry["group"]
        and group.IsGroupedBy == (link,)
        and len(link.RelatedObjects) == len(keys)
        and {member.GlobalId for member in link.RelatedObjects} == set(keys),
        "reconcile the complete route with one unique group",
    )
    landing = model.by_guid(entry["landing"])
    require(
        landing.is_a() == "IfcSlab" and landing.PredefinedType == "LANDING",
        "identify the finished serving landing",
    )
    for key in stairs:
        require(model.by_guid(key).is_a() == "IfcStair", "classify every serving stair")
    for key in ladders:
        item = model.by_guid(key)
        require(
            item.is_a() == "IfcBuildingElementProxy"
            and item.PredefinedType == "USERDEFINED"
            and item.ObjectType == "DumbwaiterLadder"
            and not item.IsTypedBy,
            "classify every serving ladder",
        )
    return landing


def dumbwaiter(panel, entry, trace):
    """Measure the difference in top elevations in integer micrometres."""
    try:
        require(
            isinstance(entry, dict)
            and set(entry) - review_context(entry).keys() == FIELDS
            and entry["surveyConfirmed"] is True
            and type(entry["errorUm"]) is int
            and entry["errorUm"] >= 0,
            "confirm the finished landing, route and absolute survey error",
        )
        landing = _route(panel, entry)
        context, mm, precision = _project(panel.file)
        high, high_error = _top(panel, context, 1000 * mm)
        low, low_error = _top(landing, context, 1000 * mm)
        gap = high - low
        require(gap > 0, "resolve a panel above its serving landing")
        value = round(gap)
        error = entry["errorUm"] + ceil(
            2000 * precision + high_error + low_error + abs(gap - value)
        )
        trace.update(
            group=entry["group"],
            landing=entry["landing"],
            panelTopAbsoluteUm=str(high),
            landingTopAbsoluteUm=str(low),
            stairs=entry["stairs"],
            ladders=entry["ladders"],
            surveyErrorUm=entry["errorUm"],
        )
        return {
            "stairPresent": bool(entry["stairs"]),
            "ladderPresent": bool(entry["ladders"]),
            "panelTopUm": {"value": value, "error": error},
        }
    except (
        AttributeError,
        IndexError,
        KeyError,
        TypeError,
        RuntimeError,
        OverflowError,
    ) as exc:
        raise ValueError("invalid dumbwaiter survey") from exc
