"""Measure a reviewer-delineated narrowest clear prism for OFC 1005.3.

The reviewer confirms the location and the solid's local X as the clear span.
The survey supplies geometry and uncertainty only.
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


def egress_width(space, entry, trace):
    """Return the local X width in µm, with absolute error for both faces."""
    try:
        require(
            space.file.schema == "IFC4"
            and space.is_a("IfcSpace")
            and space.ObjectType == "EgressWidth"
            and space.PredefinedType == "USERDEFINED"
            and space.CompositionType in (None, "ELEMENT")
            and not space.Nests
            and len(space.Decomposes) <= 1
            and not space.ContainsElements
            and not space.ReferencesElements,
            "identify a single IFC4 EgressWidth space without contained products",
        )
        guid = space.GlobalId
        require(
            re.fullmatch(r"[0-3][0-9A-Za-z_$]{21}", guid)
            and sum(obj.GlobalId == guid for obj in space.file.by_type("IfcRoot")) == 1,
            "identify the width survey by a unique GlobalId",
        )
        error = entry.get("errorUm")
        require(
            entry.get("widthConfirmed") is True
            and type(error) is int
            and error >= 0
            and not any(k.endswith("Um") and k != "errorUm" for k in entry),
            "confirm the narrowest clear width and per-face error without readings",
        )
        context, scale, precision = _project(space.file)
        allowance = precision + Fraction(error, 1000)
        (rect, floor, face_error), top, _ = _survey(space, context, scale, allowance)
        # The validated box's world bounds swap axes on odd quarter-turns.
        (rep,) = space.Representation.Representations
        (solid,) = rep.Items
        width = Fraction(str(solid.SweptArea.XDim)) * scale
        reading = _distance(width, 2 * face_error)
        trace.update(
            errorUm=error,
            widthAxis="localX",
            boundsMm={guid: list(map(str, (*rect, floor, top)))},
        )
        return {"clearWidthUm": reading}
    except (AttributeError, IndexError, TypeError, RuntimeError, OverflowError) as exc:
        raise ValueError("invalid IFC egress width survey") from exc
