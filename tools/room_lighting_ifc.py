"""A complete lighting control survey for one rectangular room or device zone."""

import re
from fractions import Fraction
from math import ulp

if __package__:
    from .building_ifc import require, review_context
    from .egress_volume_ifc import _distance, _survey
    from .park_lot_ifc import _area, _position, _project
    from .simple_lighting_ifc import _input_property, lighting_total
else:
    from building_ifc import require, review_context
    from egress_volume_ifc import _distance, _survey
    from park_lot_ifc import _area, _position, _project
    from simple_lighting_ifc import _input_property, lighting_total


def _parking_height(space, lights, scale, allowance):
    """Mount points directly relative to a survey datum at finished grade."""
    heights = []
    for light in lights:
        p = light.ObjectPlacement
        require(
            p.is_a("IfcLocalPlacement") and p.PlacementRelTo == space.ObjectPlacement,
            "place each parking fixture relative to the reviewed grade datum",
        )
        frame = p.RelativePlacement
        _, _, z, _ = _position(frame, scale)
        dz = 2 * allowance + 2 * scale * Fraction(ulp(frame.Location.Coordinates[2]))
        require(z > dz, "resolve fixture height above grade")
        heights.append(_distance(z, dz))
    lo = min(r["value"] - r["error"] for r in heights)
    hi = max(r["value"] + r["error"] for r in heights)
    mid = (lo + hi) // 2
    return {"value": mid, "error": hi - mid}


def room_lighting(space, entry, trace, *, exterior=None):
    """Return gross lighted area and connected load for a reviewed control zone."""
    outside = exterior is not None
    role = "ExteriorLightingArea" if outside else "LightingControlArea"
    parking = exterior in ("parkingLot", "drive", "uncoveredGarage")
    try:
        require(
            space.file.schema == "IFC4"
            and space.is_a("IfcSpace")
            and space.ObjectType == role
            and space.PredefinedType == "USERDEFINED"
            and space.CompositionType == "ELEMENT"
            and not space.Nests
            and len(space.Decomposes) <= 1
            and not space.ReferencesElements
            and not space.HasAssignments,
            "use the appropriate whole IFC4 lighting survey",
        )
        require(
            set(entry) - review_context(entry).keys()
            == {
                "fixtures",
                "fixturesConfirmed",
                "inputErrorMilliW",
                "errorUm",
                "areaConfirmed",
            }
            | ({"mountPointsConfirmed"} if parking else set())
            and (not parking or entry["mountPointsConfirmed"] is True)
            and entry["areaConfirmed"] is True
            and entry["fixturesConfirmed"] is True
            and all(
                type(entry[k]) is int and entry[k] >= 0
                for k in ("errorUm", "inputErrorMilliW")
            ),
            "review the room boundary, all fixtures and absolute measurement errors",
        )
        roots = [root.GlobalId for root in space.file.by_type("IfcRoot")]
        require(
            len(roots) == len(set(roots))
            and all(
                isinstance(k, str) and re.fullmatch(r"[0-3][0-9A-Za-z_$]{21}", k)
                for k in roots
            ),
            "identify room evidence by unique GlobalIds",
        )
        _input_property(space, outside)
        context, scale, precision = _project(space.file)
        region, top, dz = _survey(
            space, context, scale, precision + Fraction(entry["errorUm"], 1000)
        )
        lights = [
            item for link in space.ContainsElements for item in link.RelatedElements
        ]
        require(
            lights
            and all(light.is_a("IfcLightFixture") for light in lights)
            and len(set(lights)) == len(lights),
            "directly contain only the reviewed lighting fixtures in this survey",
        )
        result = lighting_total(
            space.file, lights, {space}, entry, trace, exterior=outside
        )
        if not outside:
            result["areaConfirmed"] = True
        if parking:
            result["mountingHeightUm"] = _parking_height(
                space, lights, scale, precision + Fraction(entry["errorUm"], 1000)
            )
        if exterior == "facade":
            # The surveyed vertical face spans the global X axis and the extrusion.
            (x0, x1, _, _), floor, planar = region
            region = ((x0, x1, floor, top), 0, max(planar, dz))
        result["areaMm2"] = _area([region], 0)
        return result
    except (AttributeError, IndexError, TypeError, RuntimeError, OverflowError) as exc:
        raise ValueError("invalid lighting control area") from exc
