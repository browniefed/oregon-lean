"""Measure one reviewed obstruction at the head of an IFC4 StallHeadSurvey space.

The space is an upright box whose solid has width along local X and depth along
local Y. Its negative Y edge is the parking head and its bottom is the floor.
It directly contains exactly one upright box: a duct segment, a pipe segment or
a proxy whose ObjectType is shelf, storage or cabinet. The manifest names that
GlobalId, confirms the head edge and gives an absolute error per face in µm.
"""

import re
from collections import Counter
from fractions import Fraction

if __package__:
    from .building_ifc import box, require, review_context, rotate
    from .egress_volume_ifc import _distance, _survey
    from .park_lot_ifc import _project
else:
    from building_ifc import box, require, review_context, rotate
    from egress_volume_ifc import _distance, _survey
    from park_lot_ifc import _project


SEGMENTS = {"IfcDuctSegment": "duct", "IfcPipeSegment": "pipe"}
PROXIES = {"shelf", "storage", "cabinet"}
FACES = {(0, 1): "minY", (-1, 0): "maxX", (0, -1): "maxY", (1, 0): "minX"}


def _obstruction(space, guid):
    """Return the only contained product and its kind."""
    counts = Counter(obj.GlobalId for obj in space.file.by_type("IfcRoot"))
    keys = (space.GlobalId, guid)
    require(
        all(
            isinstance(key, str)
            and re.fullmatch(r"[0-3][0-9A-Za-z_$]{21}", key)
            and counts[key] == 1
            for key in keys
        )
        and keys[0] != keys[1],
        "identify the space and obstruction by distinct unique GlobalIds",
    )
    (link,) = space.ContainsElements
    (obj,) = link.RelatedElements
    kind = SEGMENTS.get(obj.is_a())
    if kind is None:
        require(
            obj.is_a() == "IfcBuildingElementProxy"
            and obj.PredefinedType == "USERDEFINED"
            and obj.ObjectType in PROXIES,
            "use a duct or pipe segment or a shelf, storage or cabinet proxy",
        )
        kind = obj.ObjectType
    require(
        obj.GlobalId == guid
        and obj.ContainedInStructure == (link,)
        and not obj.ReferencedInStructures
        and not obj.HasOpenings
        and not obj.HasProjections
        and not obj.Decomposes
        and not obj.Nests,
        "match one unmodified, directly contained obstruction",
    )
    return obj, kind


def _local(rect, inward):
    """Return the width span and the depth span ordered from the head inward."""
    x0, x1, y0, y1 = rect
    ux, uy = inward
    if ux:
        return (y0, y1), tuple(sorted((ux * x0, ux * x1)))
    return (x0, x1), tuple(sorted((uy * y0, uy * y1)))


def stall_head(space, entry, trace):
    """Return projection from the head edge and clearance above the floor in µm."""
    try:
        require(
            space.file.schema == "IFC4"
            and space.is_a("IfcSpace")
            and space.ObjectType == "StallHeadSurvey"
            and space.PredefinedType == "USERDEFINED"
            and space.CompositionType in (None, "ELEMENT")
            and not space.Nests
            and len(space.Decomposes) <= 1
            and not space.ReferencesElements,
            "identify a single IFC4 StallHeadSurvey space with direct containment",
        )
        error = entry.get("errorUm")
        require(
            set(entry)
            == set(review_context(entry)) | {"obstruction", "headConfirmed", "errorUm"}
            and entry["headConfirmed"] is True
            and type(error) is int
            and error >= 0,
            "confirm the head edge, obstruction and face error without readings",
        )
        obj, kind = _obstruction(space, entry["obstruction"])
        context, scale, precision = _project(space.file)
        allowance = precision + Fraction(error, 1000)
        (stall, floor, stall_error), ceiling, floor_error = _survey(
            space, context, scale, allowance
        )
        (solid, lower, solid_error), upper, face_error = _survey(
            obj, context, scale, allowance
        )
        # World bounds swap under a quarter-turn, so recover the solid's own Y.
        inward = rotate(0, 1, box(space, scale, context)[3])
        (left, right), (head, rear) = _local(stall, inward)
        (a, b), (_, far) = _local(solid, inward)
        planar = stall_error + solid_error
        vertical = floor_error + face_error
        require(
            max(left, a) + planar < min(right, b)
            and head + planar < far < rear - planar,
            "resolve an obstruction that ends inside the stall beyond its head",
        )
        require(
            floor <= lower and lower + vertical < ceiling,
            "locate the obstruction underside between the floor and the stall top",
        )
        readings = {
            "projectionUm": _distance(far - head, planar),
            "clearanceUm": _distance(lower - floor, vertical),
            "obstructionKind": kind,
        }
        trace.update(
            errorUm=error,
            obstruction=obj.GlobalId,
            headFace=FACES[inward],
            boundsMm={
                space.GlobalId: list(map(str, (*stall, floor, ceiling))),
                obj.GlobalId: list(map(str, (*solid, lower, upper))),
            },
        )
        return readings
    except (AttributeError, IndexError, TypeError, RuntimeError, OverflowError) as exc:
        raise ValueError("invalid IFC stall head survey") from exc
