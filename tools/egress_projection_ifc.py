"""Measure a reviewer-delineated prism from finished floor to lowest edge.

The solid's local X is the reviewed overhang or clear distance between two
posts. Local Y only gives the survey prism thickness.
"""

import re
from fractions import Fraction

if __package__:
    from .building_ifc import require
    from .egress_volume_ifc import _distance, _survey
    from .park_lot_ifc import _project
else:
    from building_ifc import require
    from egress_volume_ifc import _distance, _survey
    from park_lot_ifc import _project


def egress_projection(space, entry, trace):
    """Return span and floor-relative edge height in µm with two-face errors."""
    try:
        require(
            space.file.schema == "IFC4"
            and space.is_a("IfcSpace")
            and space.ObjectType == "EgressProjection"
            and space.PredefinedType == "USERDEFINED"
            and space.CompositionType in (None, "ELEMENT")
            and not space.Nests
            and len(space.Decomposes) <= 1
            and not space.ContainsElements
            and not space.ReferencesElements,
            "identify a single IFC4 EgressProjection space without contained products",
        )
        guid = space.GlobalId
        require(
            re.fullmatch(r"[0-3][0-9A-Za-z_$]{21}", guid)
            and sum(obj.GlobalId == guid for obj in space.file.by_type("IfcRoot")) == 1,
            "identify the projection survey by a unique GlobalId",
        )
        error = entry.get("errorUm")
        require(
            entry.get("projectionConfirmed") is True
            and type(error) is int
            and error >= 0
            and not any(k.endswith("Um") and k != "errorUm" for k in entry),
            "confirm the projection and per-face error without supplied readings",
        )
        context, scale, precision = _project(space.file)
        allowance = precision + Fraction(error, 1000)
        (rect, floor, planar), edge, vertical = _survey(
            space, context, scale, allowance
        )
        # World bounds can swap X and Y under a quarter-turn.
        (rep,) = space.Representation.Representations
        (solid,) = rep.Items
        span = Fraction(str(solid.SweptArea.XDim)) * scale
        readings = {
            "spanUm": _distance(span, 2 * planar),
            "edgeUm": _distance(edge - floor, 2 * vertical),
        }
        trace.update(
            errorUm=error,
            spanAxis="localX",
            edgeAxis="localZ",
            boundsMm={guid: list(map(str, (*rect, floor, edge)))},
        )
        return readings
    except (AttributeError, IndexError, TypeError, RuntimeError, OverflowError) as exc:
        raise ValueError("invalid IFC egress projection survey") from exc
