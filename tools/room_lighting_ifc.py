"""A complete lighting control survey for one rectangular room or device zone."""

import re
from fractions import Fraction

if __package__:
    from .building_ifc import require, review_context
    from .egress_volume_ifc import _survey
    from .park_lot_ifc import _area, _project
    from .simple_lighting_ifc import _input_property, lighting_total
else:
    from building_ifc import require, review_context
    from egress_volume_ifc import _survey
    from park_lot_ifc import _area, _project
    from simple_lighting_ifc import _input_property, lighting_total


def room_lighting(space, entry, trace):
    """Return gross lighted area and connected load for a reviewed control zone."""
    try:
        require(
            space.file.schema == "IFC4"
            and space.is_a("IfcSpace")
            and space.ObjectType == "LightingControlArea"
            and space.PredefinedType == "USERDEFINED"
            and space.CompositionType == "ELEMENT"
            and not space.Nests
            and len(space.Decomposes) <= 1
            and not space.ReferencesElements
            and not space.HasAssignments,
            "use one whole IFC4 LightingControlArea survey",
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
        _input_property(space)
        context, scale, precision = _project(space.file)
        region, _, _ = _survey(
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
        result = lighting_total(space.file, lights, {space}, entry, trace)
        result["areaConfirmed"] = True
        result["areaMm2"] = _area([region], 0)
        return result
    except (AttributeError, IndexError, TypeError, RuntimeError, OverflowError) as exc:
        raise ValueError("invalid lighting control area") from exc
