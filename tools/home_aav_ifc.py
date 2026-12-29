"""Read one IFC4 air admittance valve, the fixtures it serves and their datums.

The manifest entry carries the review context plus exactly ``host``,
``hostConfirmed``, ``errorUm``, ``fixtures`` and ``datumsConfirmed``. ``fixtures``
lists ``{"id": GlobalId, "type": PredefinedType}`` for every served
IfcSanitaryTerminal. ``datumsConfirmed`` attests that each ObjectPlacement origin
is the surveyed valve or fixture drain elevation, and ``errorUm`` is the survey
error of any one of those datums. Nothing here infers grouping, plumbing topology
or a compliance limit.
"""

import re
from collections import Counter
from fractions import Fraction
from math import ceil, isfinite, ulp

if __package__:
    from .building_ifc import require, review_context
    from .commercial_aav_ifc import commercial_aav
    from .park_lot_ifc import _position, _project
else:
    from building_ifc import require, review_context
    from commercial_aav_ifc import commercial_aav
    from park_lot_ifc import _position, _project


SURVEY = {"errorUm", "fixtures", "datumsConfirmed"}
UNCLASSIFIED = {"USERDEFINED", "NOTDEFINED"}


def _elevation(obj, scale):
    """Origin height in millimetres. Upright frames keep Z independent of X and Y."""
    placement = obj.ObjectPlacement
    require(placement is not None, "place the valve and every served fixture")
    z = error = 0
    seen = set()
    while placement is not None:
        require(
            placement.is_a("IfcLocalPlacement")
            and placement.id() not in seen
            and placement.RelativePlacement is not None,
            "resolve unsupported or circular placement",
        )
        seen.add(placement.id())
        frame = placement.RelativePlacement
        z += _position(frame, scale)[2]
        height = frame.Location.Coordinates[2]
        require(type(height) is float and isfinite(height), "supply finite elevations")
        # Allow for STEP parsing and the shortest decimal round trip at each level.
        error += 2 * scale * Fraction(ulp(height))
        placement = placement.PlacementRelTo
    return z, error


def _level(space, unique):
    (link,) = space.Decomposes
    storey = link.RelatingObject
    (parent,) = storey.Decomposes
    building = parent.RelatingObject
    require(
        unique(space, link, storey, parent, building)
        and space.is_a("IfcSpace")
        and space.CompositionType == "ELEMENT"
        and not space.Nests
        and link.is_a() == "IfcRelAggregates"
        and link.RelatedObjects.count(space) == 1
        and storey.is_a("IfcBuildingStorey")
        and storey.CompositionType == "ELEMENT"
        and not storey.Nests
        and parent.is_a() == "IfcRelAggregates"
        and parent.RelatedObjects.count(storey) == 1
        and building.is_a("IfcBuilding"),
        "aggregate each space into one whole storey of one building",
    )
    return storey, building


def _served(link, valve, kinds, unique):
    obj = link.RelatedElement
    (containment,) = obj.ContainedInStructure
    require(
        unique(link, obj, containment)
        and link.is_a() == "IfcRelConnectsElements"
        and link.Name == "AAVServes"
        and link.RelatingElement == valve
        and obj.is_a("IfcSanitaryTerminal")
        and obj.PredefinedType == kinds.get(obj.GlobalId)
        and len(obj.ConnectedFrom) == 1
        and obj.ConnectedFrom[0] == link
        and not obj.IsTypedBy
        and not obj.ReferencedInStructures
        and not obj.Decomposes
        and not obj.Nests
        and not obj.IsDecomposedBy
        and not obj.IsNestedBy
        and containment.is_a() == "IfcRelContainedInSpatialStructure"
        and containment.RelatedElements.count(obj) == 1,
        "reconcile each served fixture, its type and its single AAVServes link",
    )
    return obj, containment.RelatingStructure


def home_aav(valve, entry, trace):
    """Count the served fixtures and bound the least valve rise above a drain datum."""
    try:
        require(
            isinstance(entry, dict)
            and set(entry) - review_context(entry).keys()
            == {"host", "hostConfirmed"} | SURVEY
            and type(entry["errorUm"]) is int
            and entry["errorUm"] >= 0
            and entry["datumsConfirmed"] is True,
            "confirm the surveyed datums and their uncertainty without overrides",
        )
        manifest = entry["fixtures"]
        require(
            isinstance(manifest, list)
            and manifest
            and all(
                isinstance(item, dict)
                and set(item) == {"id", "type"}
                and isinstance(item["id"], str)
                and isinstance(item["type"], str)
                and item["type"] not in UNCLASSIFIED
                for item in manifest
            ),
            "list the id and classified type of every served fixture",
        )
        kinds = {item["id"]: item["type"] for item in manifest}
        require(
            len(kinds) == len(manifest) and valve.GlobalId not in kinds,
            "list each served fixture once",
        )
        model = valve.file
        require(model.schema == "IFC4", "supply an IFC4 model")
        result = commercial_aav(
            valve, {k: v for k, v in entry.items() if k not in SURVEY}, trace
        )
        counts = Counter(root.GlobalId for root in model.by_type("IfcRoot"))

        def unique(*objects):
            return all(
                isinstance(obj.GlobalId, str)
                and re.fullmatch(r"[0-3][0-9A-Za-z_$]{21}", obj.GlobalId)
                and counts[obj.GlobalId] == 1
                for obj in objects
            )

        links = valve.ConnectedTo
        require(
            not valve.ConnectedFrom and len(links) == len(manifest),
            "reconcile every valve connection with the manifest fixtures",
        )
        served = [_served(link, valve, kinds, unique) for link in links]
        require(
            {obj.GlobalId for obj, _ in served} == set(kinds),
            "reconcile every valve connection with the manifest fixtures",
        )
        storey, building = _level(
            valve.ContainedInStructure[0].RelatingStructure, unique
        )
        levels = [_level(space, unique) for _, space in served]
        require(
            all(other == building for _, other in levels),
            "place the valve and every served fixture in one building",
        )
        _, scale, precision = _project(model)
        top, slack = _elevation(valve, scale)
        rises = []
        for obj, _ in served:
            drain, error = _elevation(obj, scale)
            rises.append((top - drain, error, obj.GlobalId))
        rise, _, lowest = min(rises)
        require(rise >= 0, "review a valve datum below a served fixture drain datum")
        # Both datums carry the survey error and the model tolerance.
        allowance = slack + max(error for _, error, _ in rises) + 2 * precision
        um = rise * 1000
        value = round(um)
        trace.update(
            building=building.GlobalId,
            storey=storey.GlobalId,
            governingFixture=lowest,
            fixtures=[
                {
                    "id": obj.GlobalId,
                    "space": space.GlobalId,
                    "storey": level.GlobalId,
                    "riseMm": str(height),
                }
                for (obj, space), (level, _), (height, _, _) in zip(
                    served, levels, rises
                )
            ],
        )
        return {
            "fixtureCount": len(served),
            # Item 3 compares the fixtures with one another, independent of the valve.
            "sameLevel": len({level.id() for level, _ in levels}) == 1,
            "inAirPlenum": result["inAirPlenum"],
            "minimumRiseUm": {
                "value": value,
                "error": 2 * entry["errorUm"]
                + ceil(abs(um - value) + 1000 * allowance),
            },
        }
    except (
        AttributeError,
        TypeError,
        IndexError,
        KeyError,
        RuntimeError,
        OverflowError,
    ) as exc:
        raise ValueError("invalid IFC air admittance valve survey") from exc
