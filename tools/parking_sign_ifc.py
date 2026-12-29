"""Read a confirmed inventory of directly contained IFC4 parking sign panels.

signPanels maps each observed panel name to its GlobalId. An empty mapping
with signPanelsConfirmed records absence. The survey error applies separately
to each world elevation and is increased by model and conversion uncertainty.
"""

import re
from collections import Counter
from fractions import Fraction
from math import ceil, ulp

if __package__:
    from .building_ifc import box, integral_um, require
    from .park_lot_ifc import _position, _project
else:
    from building_ifc import box, integral_um, require
    from park_lot_ifc import _position, _project


PANELS = {"R7-8": "basePanel", "R7-8P": "vanPanel", "OR7-8c": "chairPanel"}


def _sign(obj):
    return obj.ObjectType == "ParkingSign" or obj.Name in PANELS


def _inventory(space, ids):
    require(
        isinstance(ids, dict) and ids.keys() <= PANELS.keys(),
        "list the complete parking sign inventory by panel name",
    )
    keys = [space.GlobalId, *ids.values()]
    counts = Counter(obj.GlobalId for obj in space.file.by_type("IfcRoot"))
    require(
        all(
            isinstance(key, str)
            and re.fullmatch(r"[0-3][0-9A-Za-z_$]{21}", key)
            and counts[key] == 1
            for key in keys
        )
        and len(set(keys)) == len(keys),
        "identify the space and panels by distinct unique GlobalIds",
    )
    require(
        not any(
            _sign(obj)
            for link in space.ReferencesElements
            for obj in link.RelatedElements
        ),
        "resolve indirectly referenced signs",
    )
    panels = {}
    for link in space.ContainsElements:
        for obj in link.RelatedElements:
            if not _sign(obj):
                continue
            require(
                obj.is_a("IfcBuildingElementProxy")
                and obj.PredefinedType == "USERDEFINED"
                and obj.ObjectType == "ParkingSign"
                and obj.Name in ids
                and obj.Name not in panels
                and ids[obj.Name] == obj.GlobalId
                and obj.ContainedInStructure == (link,)
                and not obj.ReferencedInStructures
                and not obj.IsTypedBy
                and not obj.HasOpenings
                and not obj.HasProjections
                and not obj.Decomposes
                and not obj.Nests
                and not obj.IsDecomposedBy
                and not obj.IsNestedBy,
                "resolve unlisted, duplicate, misclassified or ambiguous sign panels",
            )
            panels[obj.Name] = obj
    require(panels.keys() == ids.keys(), "directly contain every listed sign panel")
    return panels


def _bounds(obj, scale, context):
    _, _, bottom, _, _, _, height = box(obj, scale, context)
    (rep,) = obj.Representation.Representations
    (solid,) = rep.Items
    require(
        obj.Representation.is_a("IfcProductDefinitionShape")
        and rep.is_a("IfcShapeRepresentation")
        and solid.SweptArea.ProfileType == "AREA"
        and solid.ExtrudedDirection.is_a("IfcDirection"),
        "use a rectangular area extrusion for each sign panel",
    )
    # box has already verified that the placement chain is acyclic. Bound
    # parsing and decimal conversion for every term in the world Z sum.
    frames = []
    placement = obj.ObjectPlacement
    while placement is not None:
        frames.append(placement.RelativePlacement)
        placement = placement.PlacementRelTo
    if solid.Position is not None:
        frames.append(solid.Position)
    conversion = 0
    for frame in frames:
        _position(frame, scale)
        conversion += 2 * scale * Fraction(ulp(frame.Location.Coordinates[2]))
    top_conversion = conversion + 2 * scale * Fraction(ulp(solid.Depth))
    return (bottom, conversion), (bottom + height, top_conversion)


def sign_panels(space, entry, trace):
    """Report panel presence and, for a pair, two world elevations in whole µm."""
    try:
        require(
            space.file.schema == "IFC4"
            and space.is_a("IfcSpace")
            and space.PredefinedType == "PARKING",
            "identify an IFC4 parking space",
        )
        error = entry.get("signErrorUm")
        require(
            entry.get("signPanelsConfirmed") is True
            and type(error) is int
            and error >= 0
            and not set(PANELS.values()).intersection(entry)
            and not {"baseBottomUm", "vanTopUm"}.intersection(entry),
            "confirm the sign inventory and survey error without supplied readings",
        )
        panels = _inventory(space, entry.get("signPanels"))
        context, scale_mm, precision_mm = _project(space.file)
        bounds = {
            name: _bounds(obj, scale_mm * 1000, context)
            for name, obj in panels.items()
        }
        result = {field: name in panels for name, field in PANELS.items()}
        if result["basePanel"] and result["vanPanel"]:
            bottom, base_error = bounds["R7-8"][0]
            top, van_error = bounds["R7-8P"][1]
            require(min(bottom, top) >= 0, "verify nonnegative sign elevations")
            # A single per-elevation bound must cover either reading.
            allowance = ceil(precision_mm * 1000 + max(base_error, van_error))
            result.update(
                baseBottomUm=integral_um(bottom),
                vanTopUm=integral_um(top),
                signErrorUm=error + allowance,
            )
        trace["signPanels"] = {name: obj.GlobalId for name, obj in panels.items()}
        return result
    except (AttributeError, IndexError, TypeError, RuntimeError, OverflowError) as exc:
        raise ValueError("invalid IFC parking sign survey") from exc
