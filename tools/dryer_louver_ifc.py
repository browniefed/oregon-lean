"""Portland louver survey. The inward axis is explicitly reviewed per terminal."""

import re
from fractions import Fraction
from math import ulp

if __package__:
    from .building_ifc import require, review_context
    from .egress_volume_ifc import _distance
    from .park_lot_ifc import _position, _project
else:
    from building_ifc import require, review_context
    from egress_volume_ifc import _distance
    from park_lot_ifc import _position, _project


def dryer_louver(terminal, entry, trace):
    """Measure normal recess between two reviewed IFC placement origins."""
    require(
        set(entry) - review_context(entry).keys()
        == {"ductEnd", "datumsConfirmed", "errorUm"}
        and entry["datumsConfirmed"] is True
        and type(entry["errorUm"]) is int
        and entry["errorUm"] >= 0,
        "review the louver plane, inward axis, vent end and per-datum uncertainty",
    )
    require(
        terminal.is_a("IfcAirTerminal")
        and terminal.PredefinedType == "LOUVRE"
        and not terminal.IsTypedBy
        and not terminal.ConnectedFrom
        and len(terminal.ConnectedTo) == 1,
        "identify one louver directly linked to the end of one vent",
    )
    (link,) = terminal.ConnectedTo
    duct = link.RelatedElement
    require(
        link.is_a() == "IfcRelConnectsElements"
        and link.Name == "DryerVentEnd"
        and link.ConnectionGeometry is None
        and duct.is_a("IfcDuctSegment")
        and not duct.IsTypedBy
        and duct.GlobalId == entry["ductEnd"]
        and duct.ConnectedFrom == (link,),
        "match the single vent end to the surveyed louver",
    )
    ids = [root.GlobalId for root in terminal.file.by_type("IfcRoot")]
    for obj in (terminal, link, duct):
        require(
            isinstance(obj.GlobalId, str)
            and re.fullmatch(r"[0-3][0-9A-Za-z_$]{21}", obj.GlobalId)
            and ids.count(obj.GlobalId) == 1,
            "verify unique survey identifiers",
        )
    _, scale, precision = _project(terminal.file)
    frame = terminal.ObjectPlacement
    seen = set()
    while frame is not None:
        require(
            frame.is_a("IfcLocalPlacement") and frame.id() not in seen,
            "use an upright acyclic local frame",
        )
        seen.add(frame.id())
        _position(frame.RelativePlacement, scale)
        frame = frame.PlacementRelTo
    p = duct.ObjectPlacement
    require(
        seen
        and p
        and p.is_a("IfcLocalPlacement")
        and p.PlacementRelTo == terminal.ObjectPlacement,
        "locate the duct end relative to the louver plane",
    )
    _, y, _, _ = _position(p.RelativePlacement, scale)
    require(y >= 0, "the inward axis must point toward the vent")
    # Absolute placement and rotations cancel in the terminal's own frame.
    dy = 2 * scale * Fraction(ulp(p.RelativePlacement.Location.Coordinates[1]))
    bound = 2 * (precision + Fraction(entry["errorUm"], 1000)) + dy
    trace.update(ductEnd=duct.GlobalId, relationship=link.GlobalId)
    return {"recessUm": _distance(y, bound)}
