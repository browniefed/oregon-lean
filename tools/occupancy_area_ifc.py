"""Measure one reviewer-delineated gross or net floor boundary in IFC4."""

import re
from fractions import Fraction

if __package__:
    from .building_ifc import require
    from .egress_volume_ifc import _survey
    from .park_lot_ifc import _area, _project
else:
    from building_ifc import require
    from egress_volume_ifc import _survey
    from park_lot_ifc import _area, _project


def occupancy_area(space, entry, trace):
    """Return the complete rectangular footprint and its absolute error in mm²."""
    try:
        require(
            space.file.schema == "IFC4"
            and space.is_a("IfcSpace")
            and space.ObjectType == "OccupancyArea"
            and space.PredefinedType == "USERDEFINED"
            and space.CompositionType in (None, "ELEMENT")
            and not space.Nests
            and len(space.Decomposes) <= 1
            and not space.ContainsElements
            and not space.ReferencesElements
            and not space.HasAssignments,
            "identify a single IFC4 OccupancyArea space without contents or assignments",
        )
        guid = space.GlobalId
        require(
            re.fullmatch(r"[0-3][0-9A-Za-z_$]{21}", guid)
            and sum(obj.GlobalId == guid for obj in space.file.by_type("IfcRoot")) == 1,
            "identify the area survey by a unique GlobalId",
        )
        error = entry.get("errorUm")
        require(
            entry.get("areaConfirmed") is True
            and type(error) is int
            and error >= 0
            and not {"value", "error", "readings"}.intersection(entry)
            and not any(
                key != "errorUm" and key.endswith(("Mm2", "Mm2Error", "Um"))
                for key in entry
            ),
            "confirm the complete boundary and per-face error without readings",
        )
        context, scale, precision = _project(space.file)
        allowance = precision + Fraction(error, 1000)
        region, top, _ = _survey(space, context, scale, allowance)
        reading = _area([region], 0)
        rect, floor, _ = region
        trace.update(
            errorUm=error,
            boundsMm={guid: list(map(str, (*rect, floor, top)))},
        )
        return {"areaMm2": reading}
    except (AttributeError, IndexError, TypeError, RuntimeError, OverflowError) as exc:
        raise ValueError("invalid IFC occupancy area survey") from exc
