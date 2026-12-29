"""Read the restricted IFC4 profile in Oregon/Building/README.md, then invoke Lean once."""

import argparse
import hashlib
import json
from fractions import Fraction
from math import atan2, ceil, degrees, isqrt, ulp
from pathlib import Path

if __package__:
    from .law import query
else:
    from law import query

RULES = {
    "IfcElectricDistributionBoard": "panelDepth",
    "IfcUnitaryEquipment": "applianceDepth",
}
DISCIPLINES = {
    "architecture",
    "structure",
    "electrical",
    "mechanical",
    "plumbing",
    "fire",
}


def require(test, message):
    if not test:
        raise ValueError(message)


def rotate(x, y, turns):
    return ((x, y), (-y, x), (-x, -y), (y, -x))[turns % 4]


def position(p, scale):
    """Cardinal, upright placements only. Distances are rational micrometres."""
    if p is None:
        return 0, 0, 0, 0
    require(p.is_a("IfcAxis2Placement3D"), "unsupported placement")
    require(p.Axis is None or p.Axis.DirectionRatios == (0, 0, 1), "tilted placement")
    axes = [(1, 0, 0), (0, 1, 0), (-1, 0, 0), (0, -1, 0)]
    turns = axes.index(p.RefDirection.DirectionRatios) if p.RefDirection else 0
    x, y, z = (Fraction(str(n)) * scale for n in p.Location.Coordinates)
    return x, y, z, turns


def box(product, scale, context):
    """One upright rectangular extrusion, no mapped items, cuts or approximation."""
    placement = product.ObjectPlacement
    require(placement and product.Representation, "missing placement or geometry")
    (rep,) = product.Representation.Representations
    (solid,) = rep.Items
    require(
        rep.ContextOfItems == context
        and rep.RepresentationIdentifier == "Body"
        and rep.RepresentationType == "SweptSolid"
        and solid.is_a() == "IfcExtrudedAreaSolid"
        and solid.ExtrudedDirection.DirectionRatios == (0, 0, 1),
        "unsupported body or coordinate context",
    )
    profile = solid.SweptArea
    require(
        profile.is_a() == "IfcRectangleProfileDef" and profile.Position is None,
        "expected centered rectangle",
    )
    width, depth, height = (
        Fraction(str(n)) * scale for n in (profile.XDim, profile.YDim, solid.Depth)
    )
    require(min(width, depth, height) > 0, "nonpositive dimension")
    frame = placed_frame(placement, scale, *position(solid.Position, scale))
    return (*frame, width, depth, height)


def placed_frame(placement, scale, x, y, z, turns):
    seen = set()
    while placement is not None:
        require(
            placement.is_a("IfcLocalPlacement") and placement.id() not in seen,
            "unsupported or circular placement",
        )
        seen.add(placement.id())
        dx, dy, dz, angle = position(placement.RelativePlacement, scale)
        x, y = rotate(x, y, angle)
        x, y, z, turns = x + dx, y + dy, z + dz, (turns + angle) % 4
        placement = placement.PlacementRelTo
    return x, y, z, turns


def measure(boxes, guid, face, probe):
    """Minimum forward gap over the equipment face. Tangential contact has no overlap."""
    x, y, z, angle, width, depth, height = boxes[guid]
    require(face in ("+Y", "-Y"), "confirm the service face in the solid frame")
    require(type(probe) is int and probe > 0, "provide a positive probeUm")
    angle = (angle + (2 if face == "-Y" else 0)) % 4
    nearest, blocker = probe, None
    for other, (ox, oy, oz, turns, w, d, h) in boxes.items():
        if other == guid or oz >= z + height or oz + h <= z:
            continue
        lateral, forward = rotate(ox - x, oy - y, -angle)
        if (turns - angle) % 2:
            w, d = d, w
        if abs(lateral) * 2 >= width + w or forward * 2 + d <= depth:
            continue
        gap = max(0, forward - (depth + d) / 2)
        if gap < nearest:
            nearest, blocker = gap, other
    return int(nearest), int(nearest != int(nearest)), blocker


SPACE_RULES = {
    "parkingWidth": ("PARKING", None),
    "applianceWidth": ("USERDEFINED", "ApplianceWorkingSpace"),
    "cleanoutHeight": ("USERDEFINED", "CleanoutAccess"),
    "fireRoadHeight": ("USERDEFINED", "FireApparatusAccess"),
    "cleanoutWidth": ("USERDEFINED", "CleanoutAccess"),
    "fireRoadWidth": ("USERDEFINED", "FireApparatusAccess"),
}


def review_context(entry):
    """Keep a malformed survey field from breaking unrelated Lean decisions."""
    return {
        name: entry[name]
        for kind, fields in (
            (str, ("edition", "source", "recordRef")),
            (
                bool,
                (
                    "scopeConfirmed",
                    "exceptionsCleared",
                    "recordConfirmed",
                    "inventoryConfirmed",
                ),
            ),
        )
        for name in fields
        if isinstance(entry.get(name), kind)
    }


def base_fact(a, guid, rule, unit, covered):
    """Only assertions about context cross the manifest boundary. Measurements come from IFC."""
    return {
        "rule": rule,
        "subject": guid,
        "unit": unit,
        "evidenceRef": a.get("source"),
        "edition": a.get("edition"),
        "scopeConfirmed": a.get("scopeConfirmed"),
        "exceptionsCleared": a.get("exceptionsCleared"),
        "coverageConfirmed": covered,
        "uncertainty": a.get("uncertainty"),
    }


def record_value(fact, value):
    require(value >= 0, "negative measurement")
    fact["measured"] = int(value)
    rounding = int(value != int(value))
    if type(fact["uncertainty"]) is int and fact["uncertainty"] >= 0:
        fact["uncertainty"] += rounding
    return rounding


def intrusions(region, boxes):
    x, y, z, turns, w, d, h = region
    left, right = -w / 2, w / 2
    for guid, (ox, oy, oz, angle, ow, od, oh) in boxes.items():
        if oz >= z + h or oz + oh <= z:
            continue
        across, along = rotate(ox - x, oy - y, -turns)
        if (angle - turns) % 2:
            ow, od = od, ow
        if abs(along) * 2 >= d + od or abs(across) * 2 >= w + ow:
            continue
        yield max(left, across - ow / 2), min(right, across + ow / 2), guid, max(
            0, oz - z
        )


def lane_width(region, boxes):
    """Project all intrusions onto the transverse axis, then merge blocked intervals."""
    left, right = -region[4] / 2, region[4] / 2
    spans = [(lo, hi, guid) for lo, hi, guid, _ in intrusions(region, boxes)]
    best = 0
    for start, end, _ in sorted(spans):
        best = max(best, start - left)
        left = max(left, end)
    return max(best, right - left), sorted(guid for _, _, guid in spans)


def control_strip(region, boxes, appliance, face, detail):
    """Restrict the width measurement to a strip containing the control-face midpoint."""
    require(
        appliance in boxes and face in ("+Y", "-Y"), "missing control-face geometry"
    )
    x, y, z, t, w, d, h = region
    ax, ay, az, at, _, ad, ah = boxes[appliance]
    normal = (at + (2 if face == "-Y" else 0)) % 4
    lateral, forward = rotate(x - ax, y - ay, -normal)
    require(
        (t - normal) % 2 == 0
        and 2 * forward == d + ad
        and 2 * abs(lateral) < w
        and z <= az
        and z + h >= az + ah,
        "survey must span the appliance face midpoint at full height",
    )
    midpoint = -lateral if t == normal else lateral
    spans = list(intrusions(region, boxes))
    detail["obstructions"] = sorted(guid for _, _, guid, _ in spans)
    return strip_containing(w, spans, midpoint)


def strip_containing(w, spans, midpoint):
    """Contiguous strip at the service point, excluding disconnected side lanes."""
    left, right = -w / 2, w / 2
    for lo, hi, _, _ in spans:
        if lo <= midpoint <= hi:
            return 0
        if hi < midpoint:
            left = max(left, hi)
        else:
            right = min(right, lo)
    return right - left


def space_facts(spaces, products, boxes, scale, context, confirmed, surveyed, items):
    facts, details = [], {}
    for guid, a in sorted(spaces.items()):
        require(
            guid in products and products[guid].is_a("IfcSpace"), "unknown space ID"
        )
        obj = products[guid]
        rule = a.get("rule")
        require(rule in SPACE_RULES, "unsupported space check")
        parking = rule == "parkingWidth"
        fact = base_fact(
            a, guid, rule, "um", confirmed if parking else surveyed and bool(boxes)
        )
        detail = {}
        try:
            kind, label = SPACE_RULES[rule]
            require(
                obj.PredefinedType == kind and (not label or obj.ObjectType == label),
                "space role mismatch",
            )
            axis = a.get("widthAxis")
            region = transverse_box(obj, axis, scale, context)
            h = region[6]
            detail["widthAxis"] = axis
            if parking:
                fact["pdxLongTerm"] = a.get("pdxLongTerm")
                value = region[4]
            elif rule in ("cleanoutHeight", "fireRoadHeight"):
                require(
                    a.get("footprintConfirmed") is True,
                    "confirm the fixed footprint, elevation and entire required width",
                )
                fact["probeUm"] = int(h)
                value, blocker = min(
                    ((gap, other) for _, _, other, gap in intrusions(region, boxes)),
                    default=(h, None),
                )
                detail.update(obstruction=blocker, surveyHeightUm=str(h))
            else:
                require(
                    a.get("straightSurveyConfirmed") is True,
                    "confirm full straight path and surveyed vertical range",
                )
                if rule == "applianceWidth":
                    appliance = a.get("appliance")
                    require(
                        appliance in products
                        and products[appliance].is_a("IfcUnitaryEquipment")
                        and a.get("controlSideConfirmed") is True,
                        "identify the appliance and confirm the survey at its control side",
                    )
                    detail["appliance"] = appliance
                    value = control_strip(
                        region,
                        boxes,
                        appliance,
                        items.get(appliance, {}).get("face"),
                        detail,
                    )
                else:
                    value, blockers = lane_width(region, boxes)
                    detail["obstructions"] = blockers
                detail["surveyHeightUm"] = str(h)
            detail["roundingUm"] = record_value(fact, value)
        except (ValueError, TypeError, AttributeError, IndexError) as exc:
            detail["problem"] = str(exc)
        facts.append(fact)
        details[guid] = detail
    return facts, details


ROUTE_TYPES = {
    "room": "ApplianceRoomAccess",
    "attic": "ApplianceAtticAccess",
    "underfloor": "ApplianceUnderfloorAccess",
}


def passage_component(region, a, fact, boxes, products, scale, context, detail):
    """A continuous deck or both full-length lining walls, in the passage frame."""
    x, y, z, t, w, d, _ = region

    def component(guid, kind):
        require(guid in boxes and products[guid].is_a(kind), f"identify {kind}")
        ox, oy, oz, ot, ow, od, oh = boxes[guid]
        across, along = rotate(ox - x, oy - y, -t)
        if (ot - t) % 2:
            ow, od = od, ow
        require(2 * abs(along) + d <= od, "component does not span the entire passage")
        return across, oz, ow, oh

    if fact["rule"] == "atticFloorWidth":
        guid = a.get("floor")
        detail["floor"] = guid
        across, bottom, width, height = component(guid, "IfcSlab")
        require(
            bottom + height == z
            and 2 * abs(across) < width
            and a.get("solidFloorConfirmed") is True,
            "confirm continuous solid flooring along the centerline at the passage base",
        )
        detail["floorRoundingUm"] = record_value(fact, width)
        return
    grade = a.get("adjoiningGradeUm")
    error = a.get("gradeErrorUm")
    service = a.get("serviceSpace")
    require(
        type(grade) is int
        and type(error) is int
        and error >= 0
        and a.get("gradeConfirmed") is True
        and service in products
        and products[service].is_a("IfcSpace")
        and products[service].ObjectType == "ApplianceWorkingSpace",
        "confirm adjoining grade and the service area for this appliance",
    )
    service_z = box(products[service], scale, context)[2]
    depth = max(0, grade - min(z, service_z))
    fact.update(gradeDepthUm=int(depth), gradeErrorUm=error + int(depth != int(depth)))
    detail.update(
        serviceSpace=service, serviceFloorUm=str(service_z), adjoiningGradeUm=grade
    )
    walls = a.get("linings")
    require(
        isinstance(walls, list) and len(walls) == 2 and len(set(walls)) == 2,
        "identify both passage wall linings",
    )
    detail["linings"] = walls
    sides = set()
    tops = []
    for guid in walls:
        across, bottom, width, height = component(guid, "IfcWall")
        require(
            bottom <= z and 2 * abs(across) == w + width,
            "lining must abut the passage from its base",
        )
        sides.add(across > 0)
        tops.append(bottom + height)
    require(len(sides) == 2, "linings must be on opposite sides of the passage")
    detail["liningTopsUm"] = [str(v) for v in tops]
    require(
        min(tops) >= grade,
        "lining ends below grade, verify signed elevation difference",
    )
    detail["liningRoundingUm"] = record_value(fact, min(tops) - grade)
    if type(fact["uncertainty"]) is int and fact["uncertainty"] >= 0:
        fact["uncertainty"] += error


def clear_opening(obj, role, plane, scale, context, boxes, detail, pair):
    """Measure one unobstructed rectangle through the aperture thickness."""
    require(
        obj.PredefinedType == "USERDEFINED"
        and obj.ObjectType == role
        and plane in ("XY", "XZ", "YZ"),
        "confirm opening type and clear plane",
    )
    region = box(obj, scale, context)
    detail["frameUmAndQuarterTurns"] = [str(v) for v in region[:4]]
    detail["obstructions"] = sorted(g for _, _, g, _ in intrusions(region, boxes))
    require(
        not detail["obstructions"],
        "resurvey an unobstructed aperture through the full thickness",
    )
    dims = dict(zip("XYZ", region[4:]))
    short, long = sorted(dims[axis] for axis in plane)
    detail["shortRoundingUm"] = record_value(pair[0], short)
    detail["longRoundingUm"] = record_value(pair[1], long)


def special_spaces(entries, products, boxes, scale, context, surveyed, items):
    facts, details = [], {}
    for guid, a in sorted(entries.items()):
        require(guid in products, "unknown special survey subject")
        obj = products[guid]
        rear = obj.is_a("IfcElectricDistributionBoard")
        panel = guid if rear else a.get("panel")
        require(
            (rear or obj.is_a("IfcSpace"))
            and panel in items
            and products[panel].is_a("IfcElectricDistributionBoard"),
            "identify board and opening",
        )
        equipment = items[panel]
        rules = ("rearDepth",) if rear else ("limitedShort", "limitedLong")
        detail = {"panel": panel}
        covered = (
            surveyed
            and len(boxes) > 1
            and bool(str(equipment.get("source") or "").strip())
        )
        checks = [base_fact(a, guid, r, "um", covered) for r in rules]
        for check in checks:
            for key in (
                "edition",
                "currentKind",
                "systemVolts",
                "unitBasis",
                "energizedService",
            ):
                check[key] = equipment.get(key)
        try:
            if rear:
                fact = checks[0]
                for key in (
                    "rearWork",
                    "deadFront",
                    "otherAccess",
                    "footprintConfirmed",
                    "probeUm",
                ):
                    fact[key] = a.get(key)
                face = {"+Y": "-Y", "-Y": "+Y"}[equipment["face"]]
                value, rounding, blocker = measure(boxes, guid, face, fact["probeUm"])
                fact["measured"] = value
                if type(fact["uncertainty"]) is int and fact["uncertainty"] >= 0:
                    fact["uncertainty"] += rounding
                detail.update(face=face, obstruction=blocker, roundingUm=rounding)
            else:
                for check in checks:
                    for key in (
                        "limitedLocation",
                        "locationRequired",
                        "openingConfirmed",
                    ):
                        check[key] = a.get(key)
                plane = a.get("plane")
                detail["plane"] = plane
                require(
                    a.get("limitedLocation") != "ceiling" or plane == "XY",
                    "verify horizontal ceiling opening",
                )
                clear_opening(
                    obj,
                    "ElectricalAccessOpening",
                    plane,
                    scale,
                    context,
                    boxes,
                    detail,
                    checks,
                )
        except (KeyError, ValueError, TypeError, AttributeError, IndexError) as exc:
            detail["problem"] = str(exc)
            for check in checks:
                check["coverageConfirmed"] = False
        facts.extend(checks)
        details[guid] = detail
    return facts, details


HOME_DIMENSIONS = {
    "applianceOpeningShort": "homeOpeningShort",
    "applianceOpeningLong": "homeOpeningLong",
    "applianceRouteWidth": "homeRouteWidth",
    "applianceRouteHeight": "homeRouteHeight",
    "applianceRouteLength": "homeRouteLength",
    "atticFloorWidth": "homeAtticDeck",
    "underfloorLining": "homeLining",
    "applianceService": "homeService",
}


def access_branch(facts, entries, items):
    """Select ORSC for a nominated residential survey only after measuring its geometry."""
    for fact in facts:
        entry = entries[fact["subject"]]
        item = items[entry["appliance"]]
        if item.get("rule") == "homeAccess" or fact["edition"] == "2023 ORSC":
            fact["rule"] = HOME_DIMENSIONS[fact["rule"]]
            fact["coverageConfirmed"] &= item.get("rule") == "homeAccess" and bool(
                str(item.get("source") or "").strip()
            )
            for key in ("newStructure", "roughFrameConfirmed", "accessOpen"):
                fact[key] = entry.get(key)


def appliance_openings(entries, products, boxes, scale, context, surveyed, items):
    """Measure a nominated free rectangle through the whole aperture thickness."""
    facts, details = [], {}
    for guid, a in sorted(entries.items()):
        appliance = a.get("appliance")
        require(
            guid in products
            and products[guid].is_a("IfcSpace")
            and appliance in items
            and products[appliance].is_a("IfcUnitaryEquipment"),
            "identify a mechanical opening survey and appliance",
        )
        location = a.get("applianceLocation")
        plane = a.get("plane")
        detail = {"appliance": appliance, "plane": plane}
        obj = products[guid]
        confirmed = (
            surveyed
            and len(boxes) > 1
            and a.get("openingConfirmed") is True
            and items[appliance].get("edition") == a.get("edition")
            and items[appliance].get("scopeConfirmed") is True
        )
        pair = [
            base_fact(a, guid, rule, "um", confirmed)
            for rule in ("applianceOpeningShort", "applianceOpeningLong")
        ]
        for fact in pair:
            fact.update(applianceLocation=location, unitBasis=a.get("unitBasis"))
        try:
            clear_opening(
                obj,
                "ApplianceAccessOpening",
                plane,
                scale,
                context,
                boxes,
                detail,
                pair,
            )
        except (KeyError, ValueError, TypeError, AttributeError, IndexError) as exc:
            detail["problem"] = str(exc)
            for fact in pair:
                fact["coverageConfirmed"] = False
        facts.extend(pair)
        details[guid] = detail
    return facts, details


def service_profile(region, boxes, appliance, face, floor, detail):
    """Rotate the survey into the appliance frame, with +Y away from its face."""
    x, y, z, t, w, d, h = region
    ax, ay, az, at, _, ad, ah = boxes[appliance]
    require(face in ("+Y", "-Y"), "identify the service side")
    normal = (at + (2 if face == "-Y" else 0)) % 4
    if (t - normal) % 2:
        w, d = d, w
    lateral, forward = rotate(x - ax, y - ay, -normal)
    require(
        2 * forward == ad + d and 2 * abs(lateral) < w and z <= az and z + h >= az + ah,
        "survey must abut the service face at its midpoint and span the appliance height",
    )
    sx, sy, sz, st, sw, sd, sh = boxes[floor]
    across, along = rotate(sx - x, sy - y, -normal)
    if (st - normal) % 2:
        sw, sd = sd, sw
    require(
        sz + sh == z and 2 * abs(across) + w <= sw and 2 * abs(along) + d <= sd,
        "one slab must support the entire region at its base",
    )
    spans = []
    for lo, hi, guid, _ in intrusions((x, y, z, normal, w, d, h), boxes):
        ox, oy, _, ot, ow, od, _ = boxes[guid]
        _, offset = rotate(ox - x, oy - y, -normal)
        length = ow if (ot - normal) % 2 else od
        near = max(0, offset + (d - length) / 2)
        spans.append((lo, hi, guid, near))
    detail.update(
        obstructions=sorted(g for _, _, g, _ in spans),
        serviceFace=face,
        extentUm=[str(w), str(d), str(h)],
        floorTopUm=str(z),
    )
    # Width is piecewise constant between blocker fronts. At each front
    # use the strip just reaching it, including all earlier obstructions.
    pairs = []
    rounded = False
    for depth in sorted({d} | {gap for _, _, _, gap in spans if gap > 0}):
        width = strip_containing(w, (row for row in spans if row[3] < depth), -lateral)
        rounded |= width != int(width) or depth != int(depth)
        pairs.append({"widthUm": int(width), "depthUm": int(depth)})
    return pairs, int(rounded)


def appliance_service(entries, products, boxes, scale, context, surveyed, items):
    facts, details = [], {}
    for guid, a in sorted(entries.items()):
        appliance = a.get("appliance")
        floor = a.get("floor")
        require(
            guid in products
            and products[guid].is_a("IfcSpace")
            and appliance in items
            and products[appliance].is_a("IfcUnitaryEquipment"),
            "identify service space and appliance",
        )
        space, equipment = products[guid], items[appliance]
        covered = (
            surveyed
            and a.get("edition") == equipment.get("edition")
            and equipment.get("scopeConfirmed") is True
            and bool(str(equipment.get("source") or "").strip())
        )
        detail = {"appliance": appliance, "floor": floor}
        f = base_fact(a, guid, "applianceService", "um", covered)
        for field in (
            "applianceLocation",
            "directAccessException",
            "accessOpen",
            "serviceSideConfirmed",
            "levelConfirmed",
            "footprintConfirmed",
        ):
            f[field] = a.get(field)
        try:
            require(
                space.PredefinedType == "USERDEFINED"
                and space.ObjectType == "ApplianceWorkingSpace",
                "identify an ApplianceWorkingSpace",
            )
            require(
                floor in boxes and products[floor].is_a("IfcSlab"),
                "identify the supporting slab",
            )
            face = a.get("serviceFace")
            if f["applianceLocation"] == "control":
                require(
                    face == equipment.get("face"), "control and survey faces differ"
                )
            error = a.get("profileErrorUm")
            require(type(error) is int and error >= 0, "confirm footprint uncertainty")
            pairs, rounding = service_profile(
                box(space, scale, context), boxes, appliance, face, floor, detail
            )
            detail["roundingUm"] = rounding
            f.update(serviceRects=pairs, profileErrorUm=error + rounding)
        except (KeyError, ValueError, TypeError, AttributeError, IndexError) as exc:
            detail["problem"] = str(exc)
            f["coverageConfirmed"] = False
        facts.append(f)
        details[guid] = detail
    return facts, details


def appliance_routes(entries, products, boxes, scale, context, surveyed, items):
    """Complete straight survey ending at the appliance, measured along its local axis."""
    facts, details = [], {}
    for guid, a in sorted(entries.items()):
        appliance = a.get("appliance")
        location = a.get("applianceLocation")
        require(
            guid in products
            and products[guid].is_a("IfcSpace")
            and appliance in items
            and products[appliance].is_a("IfcUnitaryEquipment"),
            "identify route space and appliance",
        )
        obj, equipment = products[guid], items[appliance]
        confirmed = (
            surveyed
            and len(boxes) > 1
            and a.get("routeConfirmed") is True
            and equipment.get("edition") == a.get("edition")
            and equipment.get("scopeConfirmed") is True
            and bool(str(equipment.get("source") or "").strip())
        )
        detail = {"appliance": appliance, "widthAxis": a.get("widthAxis")}
        rules = ["applianceRouteWidth", "applianceRouteHeight"]
        if location != "room":
            rules.append("applianceRouteLength")
            rules.append(
                "atticFloorWidth" if location == "attic" else "underfloorLining"
            )
        checks = [base_fact(a, guid, r, "um", confirmed) for r in rules]
        for fact in checks:
            for key in ("unitBasis", "applianceLocation", "directAccessException"):
                fact[key] = a.get(key)
        try:
            require(
                location in ROUTE_TYPES
                and obj.PredefinedType == "USERDEFINED"
                and obj.ObjectType == ROUTE_TYPES[location],
                "confirm the route location and IFC space role",
            )
            region = transverse_box(obj, a.get("widthAxis"), scale, context)
            x, y, z, t, w, d, h = region
            ax, ay, az, at, aw, ad, ah = boxes[appliance]
            across, along = rotate(ax - x, ay - y, -t)
            if (at - t) % 2:
                aw, ad = ad, aw
            require(
                2 * abs(along) == d + ad
                and 2 * abs(across) < aw
                and az < z + h
                and az + ah > z,
                "the route centerline must end at the appliance",
            )
            spans = list(intrusions(region, boxes))
            clear, blockers = lane_width(region, boxes)
            ceiling, above = min(
                ((gap, other) for _, _, other, gap in spans), default=(h, None)
            )
            detail.update(
                frameUmAndQuarterTurns=[str(v) for v in region[:4]],
                obstructions=blockers,
                heightBlocker=above,
            )
            checks[0]["surveyHeightUm"] = int(h)
            checks[1]["surveyWidthUm"] = int(w)
            detail["widthRoundingUm"] = record_value(checks[0], clear)
            detail["heightRoundingUm"] = record_value(checks[1], ceiling)
            if len(checks) == 4:
                try:
                    passage_component(
                        region, a, checks[3], boxes, products, scale, context, detail
                    )
                except (
                    KeyError,
                    ValueError,
                    TypeError,
                    AttributeError,
                    IndexError,
                ) as exc:
                    detail["componentProblem"] = str(exc)
                length = checks[2]
                detail["lengthRoundingUm"] = record_value(length, d)
                # A separate width and headroom around a blocker need not coexist.
                # Only an unobstructed, confirmed full profile selects a length exception.
                if not spans and a.get("profileConfirmed") is True:
                    length.update(
                        clearWidthUm=int(w),
                        clearHeightUm=int(h),
                        profileErrorUm=checks[0]["uncertainty"],
                    )
                    if h != int(h) and w == int(w):
                        length["profileErrorUm"] = checks[1]["uncertainty"]
                else:
                    detail["lengthProblem"] = (
                        "Verify a single clear profile along the full centerline."
                    )
        except (KeyError, ValueError, TypeError, AttributeError, IndexError) as exc:
            detail["problem"] = str(exc)
            for fact in checks:
                fact["coverageConfirmed"] = False
        details[guid] = detail
        facts.extend(checks)
    return facts, details


def occurrence_definitions(product, name):
    """Find all matching occurrence definitions, including grouped sets."""
    matches = []
    for relation in product.IsDefinedBy:
        definition = relation.RelatingPropertyDefinition
        definitions = (
            definition.wrappedValue
            if definition.is_a("IfcPropertySetDefinitionSet")
            else (definition,)
        )
        matches.extend(d for d in definitions if d.Name == name)
    return matches


def occurrence_set(product, name, kind):
    """Require a single named occurrence definition. Never fall back to type defaults."""
    matches = occurrence_definitions(product, name)
    require(len(matches) == 1 and matches[0].is_a(kind), f"expected one {name} {kind}")
    return matches[0]


def named_values(items):
    result = {i.Name: i for i in items}
    require(
        len(items) == len(result) and all(result), "duplicate or missing entry name"
    )
    return result


def require_review_reference(pset, ref):
    """Bind one local observation to its manifest without ambiguous field names."""
    (definition,) = pset.file.get_inverse(pset)
    fields = named_values(pset.HasProperties)
    names = {name.strip().casefold() for name in fields}
    mark = fields["RecordRef"]
    require(
        len(names) == len(fields)
        and all(names)
        and definition.RelatingPropertyDefinition == pset
        and mark.is_a() == "IfcPropertySingleValue"
        and mark.Unit is None
        and mark.NominalValue is not None
        and mark.NominalValue.is_a() == "IfcIdentifier"
        and mark.NominalValue.wrappedValue == ref,
        "match a single unambiguous occurrence record to the reviewed reference",
    )


def si_quantity(q, project, kind, name, scales, *, allow_zero=False):
    unit = q.Unit
    if unit is None:
        (unit,) = [u for u in project.UnitsInContext.Units if getattr(u, "UnitType", None) == kind]
    require(
        unit.is_a("IfcSIUnit")
        and unit.UnitType == kind
        and unit.Name == name
        and unit.Prefix in scales,
        "unsupported quantity unit",
    )
    raw = Fraction(str(q[3]))
    require(raw > 0 or (allow_zero and raw == 0), "invalid quantity sign")
    return raw * scales[unit.Prefix]


def roof_weight(obj, project, a, detail):
    require(
        obj.is_a("IfcCovering") and obj.PredefinedType == "ROOFING",
        "expected a roofing covering",
    )
    require(
        a.get("layerBasisConfirmed") is True,
        "confirm the isolated layer, uniform loading and area basis",
    )
    definition = occurrence_set(obj, "OregonRoofLayer", "IfcElementQuantity")
    detail["definition"] = definition.GlobalId
    values = named_values(definition.Quantities)
    mass, area = values["NetWeight"], values["NetArea"]
    require(
        mass.is_a("IfcQuantityWeight") and area.is_a("IfcQuantityArea"),
        "expected NetWeight and NetArea quantities",
    )
    kg = si_quantity(
        mass, project, "MASSUNIT", "GRAM", {"KILO": 1, None: Fraction(1, 1000)}
    )
    m2 = si_quantity(
        area,
        project,
        "AREAUNIT",
        "SQUARE_METRE",
        {None: 1, "MILLI": Fraction(1, 1000000)},
    )
    detail.update(
        kilograms=str(kg),
        squareMetres=str(m2),
        weightStepId=mass.id(),
        areaStepId=area.id(),
    )
    return 1000 * kg * Fraction(3048, 10000) ** 2 / (m2 * Fraction(45359237, 100000000))


def credit_total(obj, a, fact, detail):
    require(obj.is_a("IfcBuilding"), "expected an IfcBuilding")
    definition = occurrence_set(obj, "OregonEnergyCredits", "IfcPropertySet")
    detail["definition"] = definition.GlobalId
    values = named_values(definition.HasProperties)
    require(
        all(
            p.is_a("IfcPropertySingleValue")
            and p.Unit is None
            and p.NominalValue is not None
            for p in values.values()
        ),
        "provide unitless single values",
    )
    for k, field in [("BuildingUse", "useType"), ("ClimateZone", "climateZone")]:
        value = values.pop(k).NominalValue
        require(
            value.is_a("IfcLabel") and value.wrappedValue.strip(),
            "expected classification label",
        )
        fact[field] = value.wrappedValue
    require(
        values
        and all(
            name.startswith("Credit.")
            and name[7:].strip()
            and name == name.strip()
            and prop.NominalValue.is_a("IfcInteger")
            and prop.NominalValue.wrappedValue >= 0
            for name, prop in values.items()
        ),
        "expected whole nonnegative Credit.<measure> entries",
    )
    require(
        len({k.casefold() for k in values}) == len(values), "ambiguous credit names"
    )
    detail["entries"] = {
        k: {"stepId": p.id(), "credits": p.NominalValue.wrappedValue}
        for k, p in values.items()
    }
    require(
        a.get("creditScheduleConfirmed") is True,
        "confirm credit eligibility, completeness, classification and table footnotes",
    )
    return sum(p.NominalValue.wrappedValue for p in values.values())


def illuminance(prop, project, detail):
    require(
        prop.is_a("IfcPropertySingleValue")
        and prop.NominalValue is not None
        and prop.NominalValue.is_a("IfcIlluminanceMeasure"),
        "expected a single illuminance measure",
    )
    unit = prop.Unit
    if unit is None:
        (unit,) = [
            u for u in project.UnitsInContext.Units if getattr(u, "UnitType", None) == "ILLUMINANCEUNIT"
        ]
    require(
        unit.is_a("IfcSIUnit")
        and unit.UnitType == "ILLUMINANCEUNIT"
        and unit.Name == "LUX"
        and unit.Prefix is None,
        "expected unprefixed lux",
    )
    lux = Fraction(str(prop.NominalValue.wrappedValue))
    require(lux >= 0, "negative illumination")
    detail.update(lux=str(lux), propertyStepId=prop.id(), unitStepId=unit.id())
    return lux


def park_illuminance(obj, entry, trace):
    """The reported minimum and average must describe the same surveyed surface."""
    (project,) = obj.file.by_type("IfcProject")
    data = occurrence_set(obj, "OregonParkIlluminance", "IfcPropertySet")
    readings = named_values(data.HasProperties)
    require(
        set(readings) == {"MaintainedAverage", "MaintainedMinimum"} and not obj.IsTypedBy,
        "identify the unique pair of surface illuminance readings",
    )
    error = entry.get("lightingErrorMlx")
    require(type(error) is int and error >= 0, "supply the absolute error per reading")
    result = {}
    for key, name in (("MaintainedAverage", "averageMlx"), ("MaintainedMinimum", "minimumMlx")):
        detail = trace[key] = {}
        lux = illuminance(readings[key], project, detail)
        raw = 1000 * lux
        value = round(raw)
        conversion = 2000 * Fraction(ulp(float(lux)))
        result[name] = {"value": value, "error": error + ceil(abs(raw - value) + conversion)}
    return result


def floor_light(obj, project, a, detail):
    """Read a documented floor average in lux, without estimating lighting from fixtures."""
    require(obj.is_a("IfcSpace"), "expected a working-space IfcSpace")
    definition = occurrence_set(obj, "OregonWorkingLight", "IfcPropertySet")
    detail["definition"] = definition.GlobalId
    prop = named_values(definition.HasProperties)["AverageFloorIlluminance"]
    lux = illuminance(prop, project, detail)
    require(
        a.get("floorAverageConfirmed") is True,
        "verify floor measurement basis, report and complete working area",
    )
    return 1000 * lux * Fraction(3048, 10000) ** 2


def force_newtons(prop, project, detail):
    require(
        prop.is_a("IfcPropertySingleValue")
        and prop.NominalValue is not None
        and prop.NominalValue.is_a("IfcForceMeasure"),
        "expected a single force measure",
    )
    unit = prop.Unit
    if unit is None:
        (unit,) = [u for u in project.UnitsInContext.Units if getattr(u, "UnitType", None) == "FORCEUNIT"]
    require(
        unit.is_a("IfcSIUnit")
        and unit.UnitType == "FORCEUNIT"
        and unit.Name == "NEWTON"
        and unit.Prefix in (None, "KILO"),
        "expected N or kN",
    )
    n = Fraction(str(prop.NominalValue.wrappedValue)) * (1000 if unit.Prefix else 1)
    require(n > 0, "positive design gravity load required")
    detail[prop.Name] = {
        "propertyStepId": prop.id(),
        "unitStepId": unit.id(),
        "newtons": str(n),
    }
    return n


def gravity_loads(obj, project, a, fact, detail):
    """Read comparable engineer-supplied forces from a single occurrence."""
    require(
        obj.is_a() in ("IfcBeam", "IfcColumn", "IfcMember", "IfcSlab", "IfcWall"),
        "unsupported existing structural element",
    )
    definition = occurrence_set(obj, "OregonDesignGravity", "IfcPropertySet")
    detail["definition"] = definition.GlobalId
    values = named_values(definition.HasProperties)

    before = force_newtons(values["ExistingLoad"], project, detail)
    after = force_newtons(values["ProposedLoad"], project, detail)
    existing_error = a.get("existingErrorN")
    require(
        type(existing_error) is int and existing_error >= 0,
        "supply existing load uncertainty",
    )
    detail["existingRoundingN"] = int(before != int(before))
    fact.update(
        existingLoadN=int(before),
        existingErrorN=existing_error + detail["existingRoundingN"],
        alterationSection=a.get("alterationSection"),
        loadBasisConfirmed=a.get("loadBasisConfirmed"),
    )
    return after


def quantity_facts(entries, products, project, confirmed):
    facts, details = [], {}
    for guid, a in sorted(entries.items()):
        require(guid in products, "unknown quantity subject ID")
        rule = a.get("rule")
        if rule in ("officeCredits", "energyCredits"):
            unit = "credits"
        elif rule in ("panelLighting", "highVoltageLighting"):
            unit = "milli-fc"
        elif rule == "gravityLoad":
            unit = "N"
        else:
            require(rule == "roofLayerWeight", "unsupported quantity check")
            unit = "milli-lb/ft2"
        fact = base_fact(a, guid, rule, unit, confirmed)
        detail = {}
        try:
            if unit == "credits":
                measurement = credit_total(products[guid], a, fact, detail)
            elif unit == "milli-fc":
                measurement = floor_light(products[guid], project, a, detail)
            elif unit == "N":
                measurement = gravity_loads(products[guid], project, a, fact, detail)
            else:
                measurement = roof_weight(products[guid], project, a, detail)
            detail["rounding"] = record_value(fact, measurement)
        except (KeyError, ValueError, TypeError, AttributeError, IndexError) as exc:
            detail["problem"] = str(exc)
        facts.append(fact)
        details[guid] = detail
    return facts, details


STALL_TYPES = {"Standard", "Accessible", "VanAccessible", "WheelchairUserOnly"}


def transverse_box(obj, axis, scale, context):
    """Orient local X across the marked width, preserving its positive direction."""
    require(axis in ("X", "Y"), "supply widthAxis in the extrusion frame")
    x, y, z, t, w, d, h = box(obj, scale, context)
    return (x, y, z, (t + 1) % 4, d, w, h) if axis == "Y" else (x, y, z, t, w, d, h)


def door_distance(door, area):
    """Shortest plan distance between two cardinal rectangles on a common floor."""
    x, y, z, t, w, d, _ = door
    ax, ay, az, at, aw, ad, _ = area
    require(z == az, "confirm a common floor datum")
    dx, dy = rotate(x - ax, y - ay, -at)
    if (t - at) % 2:
        w, d = d, w
    along = max(0, abs(dx) - (w + aw) / 2)
    across = max(0, abs(dy) - (d + ad) / 2)
    squared = along**2 + across**2
    gap = isqrt(int(squared))
    return gap, int(squared != gap * gap)


def inspection_record(obj, name, record_ref, types, detail, groups=False):
    """Only occurrence records with an exact private reference and explicit units."""
    definition = occurrence_set(obj, name, "IfcPropertySet")
    detail["definition"] = definition.GlobalId
    values = named_values(definition.HasProperties)
    require(
        len({k.casefold() for k in values}) == len(values),
        "ambiguous inspection record fields",
    )
    record = {}
    circuits = {}
    for key, prop in values.items():
        circuit = groups and key.startswith("Independent.")
        expected = (
            "IfcBoolean"
            if circuit
            else "IfcIdentifier" if key == "RecordRef" else types.get(key)
        )
        if name == "OregonEquipmentReview" and key.startswith("Component."):
            _, label, field = key.split(".")
            require(
                label
                and label == label.strip()
                and field in ("Volts", "Phase", "Amps", "Watts"),
                "verify component identifier and marked field",
            )
            expected = "IfcBoolean"
        require(
            expected
            and prop.is_a("IfcPropertySingleValue")
            and prop.Unit is None
            and prop.NominalValue is not None
            and prop.NominalValue.is_a(expected),
            "verify inspection record field, type and units",
        )
        value = prop.NominalValue.wrappedValue
        require(
            type(value) is not int
            or value >= 0
            or (name == "OregonInsulationRun" and key in ("LowMilli", "HighMilli")),
            "negative inspection record value",
        )
        if circuit:
            label = key.split(".", 1)[1]
            require(
                label.strip() and label == label.strip(),
                "identify each illumination group",
            )
            circuits[label] = value
        elif key == "RecordRef":
            require(
                value.strip() and value == record_ref,
                "verify the nominated inspection record",
            )
        else:
            record[key[0].lower() + key[1:]] = value
    require("RecordRef" in values, "identify the inspection record")
    detail["steps"] = {key: p.id() for key, p in values.items()}
    return record, circuits


EQUIPMENT_REVIEWS = (
    "applianceListing",
    "labelTesting",
    "labelInspection",
    "labelAgency",
    "labelLab",
    "labelStaff",
    "nameplateIdentity",
    "nameplateRatings",
    "componentMarks",
    "fuelSuitability",
    "fuelConversion",
    "fuelInput",
    "vibrationRestraint",
    "repairApproval",
    "windSupport",
    "floodProtection",
    "coastalWalls",
    "seismicSupport",
)

EQUIPMENT_FLAGS = {
    "Program": [
        "Refrigeration",
        "AlternateApproval",
        "ListedForUse",
        "LabeledForUse",
        "AgencyApproved",
        "SampleRepresentative",
        "StandardsCovered",
        "TestsArchived",
        "DetailAdequate",
        "PeriodicInspection",
        "ProductionMatches",
        "PlantRequired",
        "PlantInspected",
        "Objective",
        "Competent",
        "ConflictsDisclosed",
        "InstrumentsAdequate",
        "CalibrationCurrent",
        "Experienced",
        "TrainedTesting",
        "TrainedSupervision",
        "TrainedEvaluation",
    ],
    "Plate": [
        "Permanent",
        "FactoryApplied",
        "Attached",
        "Readable",
        "Maker",
        "Model",
        "Serial",
        "AgencyMark",
        "Electrical",
        "Absorption",
        "FuelBurning",
        "ElectricHeat",
        "Volts",
        "Amps",
        "Phase",
        "Output",
        "Clearances",
        "CombustibleClearances",
        "HourlyRating",
        "StagedOrModulating",
        "MinimumRating",
        "FuelType",
        "Refrigerant",
        "CoolingCapacity",
        "ApprovedFuel",
    ],
    "Fuel": [
        "FuelFired",
        "FuelSuitable",
        "AltitudeSuitable",
        "Converted",
        "ConversionApproved",
        "InstructionsFollowed",
    ],
    "Site": [
        "Isolation",
        "ApprovedRestraint",
        "Defective",
        "Corrected",
        "ApprovalPreserved",
        "WindExposed",
        "WindDesign",
        "WindInstalled",
        "SeismicRequired",
        "SeismicDesign",
        "SeismicInstalled",
        "FloodHazard",
        "ProtectionUsed",
        "Watertight",
        "NoAccumulation",
        "Hydrostatic",
        "Hydrodynamic",
        "Buoyancy",
        "CoastalWaveZone",
        "MountedOnBreakaway",
        "ThroughBreakaway",
    ],
}


GARAGE_RULES = (
    "garageSystems",
    "garageDetection",
    "garageLowFlow",
    "garageFanPower",
    "garageMechanical",
)
AIR_TYPES = {"VENTILATION", "EXHAUST"}
VENTILATION_ERRORS = (KeyError, ValueError, TypeError, AttributeError, IndexError)


def garage_measurements(obj, project, errors, trace, flow=False):
    """Read design and commissioning points in consistent SI units."""
    name = "OregonGarageFlow" if flow else "OregonFanPower"
    definition = occurrence_set(obj, name, "IfcPropertySet")
    values = named_values(definition.HasProperties)
    keys = (
        {"DesignFlow", "CapableFlow", "ConfiguredFlow"}
        if flow
        else {"Design", "HalfFlow"}
    )
    kind = "VOLUMETRICFLOWRATEUNIT" if flow else "POWERUNIT"
    measure = "IfcVolumetricFlowRateMeasure" if flow else "IfcPowerMeasure"
    require(
        isinstance(errors, dict) and set(errors) == set(values) == keys,
        "verify measurement and error inventory",
    )
    trace[name] = definition.GlobalId
    readings = {}
    for key, prop in values.items():
        error = errors[key]
        require(type(error) is int and error >= 0, "supply absolute measurement errors")
        require(
            prop.is_a("IfcPropertySingleValue") and prop.NominalValue.is_a(measure),
            "verify garage measurement type",
        )
        unit = prop.Unit
        if unit is None:
            (unit,) = [u for u in project.UnitsInContext.Units if getattr(u, "UnitType", None) == kind]
        require(unit.UnitType == kind, "verify the garage measurement unit")
        if flow:
            require(
                unit.is_a("IfcDerivedUnit")
                and len(unit.Elements) == 2
                and all(
                    e.Unit.is_a("IfcSIUnit") and e.Unit.Prefix is None
                    for e in unit.Elements
                )
                and {(e.Unit.UnitType, e.Unit.Name, e.Exponent) for e in unit.Elements}
                == {("LENGTHUNIT", "METRE", 3), ("TIMEUNIT", "SECOND", -1)},
                "expected cubic metres per second",
            )
            scale = 1000000
        else:
            require(
                unit.is_a("IfcSIUnit")
                and unit.Name == "WATT"
                and unit.Prefix in (None, "KILO"),
                "expected W or kW",
            )
            scale = 1000000 if unit.Prefix else 1000
        exact = Fraction(str(prop.NominalValue.wrappedValue)) * scale
        require(exact >= 0, "negative ventilation reading")
        rounding = int(exact != int(exact))
        trace[key] = {"step": prop.id(), "unit": unit.id(), "rounding": rounding}
        readings[key[0].lower() + key[1:]] = {
            "value": int(exact),
            "error": error + rounding,
        }
    return readings


def distribution_system(space, system_id, kinds, expected, trace):
    systems = [
        rel.RelatingSystem
        for rel in space.ServicedBySystems
        if rel.RelatingSystem.is_a("IfcDistributionSystem")
        and rel.RelatingSystem.PredefinedType in kinds
    ]
    require(
        len(systems) == 1 and systems[0].GlobalId == system_id == expected["system"],
        "verify the nominated distribution system",
    )
    system = systems[0]
    served = [s for rel in system.ServicesBuildings for s in rel.RelatedBuildings]
    members = [m for rel in system.IsGroupedBy for m in rel.RelatedObjects]
    for key, objects in [("sections", served), ("members", members)]:
        ids = [o.GlobalId for o in objects]
        trace[key] = ids
        require(
            ids
            and len(set(ids)) == len(ids)
            and isinstance(expected[key], list)
            and sorted(ids) == sorted(expected[key]),
            "reconcile all system members and served sections",
        )
    require(
        all(s.is_a("IfcSpace") for s in served),
        "use one space per reviewed section or unit",
    )
    for member in members:
        require(
            member.is_a("IfcDistributionElement"),
            "unsupported nested system membership",
        )
        memberships = [
            r.RelatingGroup
            for r in member.HasAssignments
            if r.is_a("IfcRelAssignsToGroup")
            and r.RelatingGroup.is_a("IfcDistributionSystem")
            and r.RelatingGroup.PredefinedType in kinds
        ]
        require(memberships == [system], "resolve overlapping equipment assignments")
    return system, members, len(served)


SHAFT_ROUTES = {
    "rated": "shaftRated",
    "water": "shaftWater",
    "charge": "shaftCharge",
    "exterior": "shaftExterior",
    "tested": "shaftTested",
}


def refrigerant_crossings(pipe, slabs, a, scale, context, trace):
    """One vertical run against gross assembly envelopes, including the void locations."""
    points, radius = pipe_axis(pipe, scale, context)
    x, y, z = points[0]
    require(points[1][:2] == (x, y), "verify vertical run")
    start, end = sorted((z, points[1][2]))
    tolerance = a["surveyErrorUm"]
    require(
        type(tolerance) is int and tolerance >= 0, "verify total relative survey error"
    )
    require(
        sorted(a["assemblies"]) == sorted(s.GlobalId for s in slabs),
        "reconcile all slabs",
    )
    definite, possible = [], []
    spans = []
    for slab in slabs:
        require(slab.PredefinedType == "FLOOR", "verify every floor assembly")
        cx, cy, base, angle, width, depth, height = box(slab, scale, context)
        u, v = rotate(x - cx, y - cy, -angle)
        # Ignore only wholly disjoint slabs. Partial contact can require review.
        side = min(width / 2 - abs(u), depth / 2 - abs(v))
        if (
            side + radius < -tolerance
            or end < base - tolerance
            or start > base + height + tolerance
        ):
            continue
        possible.append(slab.GlobalId)
        if min(side - radius, base - start, end - base - height) > tolerance:
            spans.append((base, base + height))
            definite.append(slab.GlobalId)
    spans.sort()
    require(
        all(spans[i - 1][1] + tolerance < spans[i][0] for i in range(1, len(spans))),
        "resolve overlapping floor assemblies",
    )
    trace.update(definite=definite, possible=possible)
    return {"definite": len(definite), "possible": len(possible)}


def refrigerant_spaces(pipe, a, products, scale, context, trace):
    """The reviewer identifies the complete occupied set and the room used for the lookup."""
    points, radius = pipe_axis(pipe, scale, context)
    x, y, z = points[0]
    start, end = sorted((z, points[1][2]))
    rooms = a["occupiedSpaceErrorsUm3"]
    require(
        isinstance(rooms, dict) and a["limitSpace"] in rooms,
        "identify the controlling room",
    )
    excluded = a.get("excludedSpaces", {})
    require(
        isinstance(excluded, dict)
        and not rooms.keys() & excluded.keys()
        and all(
            isinstance(reason, str) and reason.strip() for reason in excluded.values()
        )
        and rooms.keys() | excluded.keys()
        == {g for g, v in products.items() if v.is_a("IfcSpace")},
        "account for all occupied and excluded spaces",
    )
    trace["spaces"] = sorted(rooms)
    trace["excludedSpaces"] = sorted(excluded)
    result = []
    for guid, error in sorted(rooms.items()):
        room = products[guid]
        require(room.is_a("IfcSpace"), "verify occupied space")
        cx, cy, base, angle, width, depth, height = box(room, scale, context)
        u, v = rotate(x - cx, y - cy, -angle)
        require(
            min(
                width / 2 - abs(u) - radius,
                depth / 2 - abs(v) - radius,
                min(end, base + height) - max(start, base),
            )
            > a["surveyErrorUm"],
            "resolve pipe and room overlap",
        )
        result.append(
            {
                "volumeUm3": energy_point(width * depth * height, error),
                "selected": guid == a["limitSpace"],
            }
        )
    return result


def refrigerant_reviews(entries, model, products, scale, context, confirmed):
    facts, details = [], {}
    if not entries:
        return facts, details
    require(isinstance(entries, dict), "identify refrigerant systems")
    systems = {}
    for group in model.by_type("IfcGroup"):
        if group.GlobalId in entries:
            require(
                group.GlobalId not in systems and group.GlobalId not in products,
                "ambiguous system identifier",
            )
            systems[group.GlobalId] = group
    require(entries.keys() == systems.keys(), "identify each refrigeration system")
    types = dict.fromkeys(
        (
            "Enclosed",
            "RatingVerified",
            "WaterRefrigerant",
            "DirectSystem",
            "Exterior",
            "OutdoorVent",
            "Elected",
            "A2l",
            "StandardVerified",
            "PipeOnly",
            "Continuous",
            "AllJoints",
            "TestVerified",
        ),
        "IfcBoolean",
    )
    types.update(Route="IfcLabel", ChargeMg="IfcInteger", LimitMg="IfcInteger")
    slabs = model.by_type("IfcSlab")
    for guid, a in sorted(entries.items()):
        system = systems[guid]
        require(
            system.is_a("IfcDistributionSystem")
            and system.PredefinedType == "REFRIGERATION",
            "verify refrigeration system",
        )
        route = a["route"]
        require(route in SHAFT_ROUTES, "identify the selected shaft review")
        trace = details[guid] = {}
        r = {}
        try:
            members = [m for rel in system.IsGroupedBy for m in rel.RelatedObjects]
            (pipe,) = members
            require(
                pipe.is_a("IfcPipeSegment") and pipe.GlobalId == a["segment"],
                "identify a single surveyed pipe segment",
            )
            trace["segment"] = pipe.GlobalId
            fields, _ = inspection_record(
                system, "OregonRefrigerantReview", a["recordRef"], types, trace
            )
            require(fields.get("route") == route, "reconcile route and review record")
            for key in ("chargeMg", "limitMg"):
                if key in fields:
                    fields[key] = energy_point(fields[key], a["errors"][key])
            r = fields
            r.update(
                recordRef=a["recordRef"],
                recordConfirmed=a.get("recordConfirmed"),
                inventoryConfirmed=a.get("inventoryConfirmed"),
                assembliesConfirmed=a.get("assembliesConfirmed"),
                spaceInventoryConfirmed=a.get("spaceInventoryConfirmed"),
                limitConfirmed=a.get("limitConfirmed"),
                methodConfirmed=a.get("methodConfirmed"),
            )
            r["crossings"] = refrigerant_crossings(
                pipe, slabs, a, scale, context, trace
            )
            if route == "charge" and r.get("directSystem") is True:
                r["spaces"] = refrigerant_spaces(
                    pipe, a, products, scale, context, trace
                )
        except VENTILATION_ERRORS as exc:
            trace["problem"] = str(exc)
        for rule in (["a2lStandard"] if route == "tested" else []) + [
            SHAFT_ROUTES[route]
        ]:
            fact = base_fact(a, guid, rule, "determination", confirmed)
            fact["refrigerantReview"] = r
            facts.append(fact)
    return facts, details


DUCT_ROUTES = {
    "short": ("ductOutsideLength",),
    "attic": ("ductMeasures", "ductCover", "ductFill", "ductDepthMarkers"),
    "vented": ("ductMeasures", "ductCover", "ductFill", "ductCrawlFloor"),
    "unvented": ("ductMeasures", "ductCrawlFloor", "ductSeamOverlap", "ductSeamSeal"),
    "atticWrap": ("ductMeasures", "ductVapor"),
    "ventedWrap": ("ductMeasures", "ductVapor"),
}


def duct_stations(segment, flags, a, scale, context, trace):
    """Stations at both ends are required to establish complete marker coverage."""
    x, y, z, turn, length, _, height = box(segment, scale, context)
    stations = []
    for obj in flags:
        require(obj.ObjectPlacement, "locate each depth marker")
        fx, fy, fz = placed_frame(obj.ObjectPlacement, scale, 0, 0, 0, 0)[:3]
        offset, transverse = rotate(fx - x, fy - y, -turn)
        require(
            transverse == 0 and fz == z + height / 2 and abs(offset) <= length / 2,
            "marker reference must be on the duct axis",
        )
        stations.append(offset + length / 2)
    stations.sort()
    require(
        stations
        and stations[0] == 0
        and stations[-1] == length
        and len(set(stations)) == len(flags),
        "confirm both ends and resolve duplicate markers",
    )
    trace["stationsUm"] = [str(n) for n in stations]
    return energy_point(
        max(stations[i] - stations[i - 1] for i in range(1, len(stations))),
        a["errors"]["markerGapUm"],
    )


def residential_fan_reviews(entries, products, confirmed):
    """Use named, concurrent flow and input power from the same listed rating."""
    facts, details = [], {}
    for guid, a in sorted(entries.items()):
        obj = products.get(guid)
        require(
            obj is not None
            and obj.is_a()
            in ("IfcFan", "IfcAirToAirHeatRecovery", "IfcUnitaryEquipment"),
            "verify ventilation equipment",
        )
        trace = details[guid] = {}
        record = {}
        try:
            info, _ = inspection_record(
                obj,
                "OregonResidentialFan",
                a["recordRef"],
                {
                    "Service": "IfcLabel",
                    "Kind": "IfcLabel",
                    "CentralSupply": "IfcBoolean",
                },
                trace,
            )
            record = dict(
                info,
                recordRef=a["recordRef"],
                recordConfirmed=a.get("recordConfirmed"),
                inventoryConfirmed=a.get("inventoryConfirmed"),
                prescriptive=a.get("prescriptive"),
            )
            ratings = a["ratings"]
            names = []
            for rel in obj.IsDefinedBy:
                definition = rel.RelatingPropertyDefinition
                sets = (
                    definition.wrappedValue
                    if definition.is_a("IfcPropertySetDefinitionSet")
                    else (definition,)
                )
                names.extend(
                    d.Name for d in sets if (d.Name or "").startswith("OregonFanPoint.")
                )
            require(
                isinstance(ratings, dict)
                and all(ratings)
                and sorted(names) == sorted("OregonFanPoint." + k for k in ratings),
                "reconcile all listed operating points",
            )
            points = []
            trace["ratings"] = {}
            for key, errors in sorted(ratings.items()):
                detail = trace["ratings"][key] = {}
                data, _ = inspection_record(
                    obj,
                    "OregonFanPoint." + key,
                    a["recordRef"],
                    {
                        "FlowMilliCfm": "IfcInteger",
                        "PowerMilliW": "IfcInteger",
                        "Procedure": "IfcLabel",
                        "Listed": "IfcBoolean",
                        "OutdoorTotal": "IfcBoolean",
                    },
                    detail,
                )
                for field in ("flowMilliCfm", "powerMilliW"):
                    data[field] = energy_point(data[field], errors[field])
                points.append(data)
            record["points"] = points
        except VENTILATION_ERRORS as exc:
            trace["problem"] = str(exc)
        for rule in ("fanEfficacy26", "fanSupply26"):
            fact = base_fact(a, guid, rule, "determination", confirmed)
            fact["residentialFanReview"] = record
            facts.append(fact)
    return facts, details


CLIMATE_TYPES = {"HEATING", "AIRCONDITIONING", "VENTILATION"}
THERMOSTAT_RULES = (
    "temperatureLow26",
    "temperatureHigh26",
    "temperatureSequence26",
    "temperatureBand26",
    "temperatureSetback26",
    "temperatureReset26",
    "smartThermostat26",
)
CLIMATE_FIELDS = {
    "THERMOSTAT": {
        "Mode": "IfcLabel",
        "Scale": "IfcLabel",
        **dict.fromkeys(("MinMilli", "MaxMilli", "BandMilli"), "IfcInteger"),
        **dict.fromkeys(
            (
                "OutputVerified",
                "Sequential",
                "SetbackException",
                "Accessible",
                "Automatic",
                "PassiveReset",
                "SmartException",
                "EnergyStarCriteria",
                "Occupancy",
                "Geofence",
                "ApprovedEquivalent",
            ),
            "IfcBoolean",
        ),
    },
    "HUMIDISTAT": {
        "ControlsAddition": "IfcBoolean",
        "ControlsRemoval": "IfcBoolean",
        "AdditionCutoff": "IfcInteger",
        "RemovalCutoff": "IfcInteger",
    },
}


def climate_reviews(entries, model, products, confirmed):
    facts, details = [], {}
    if not entries:
        return facts, details
    systems = [
        s for s in model.by_type("IfcDistributionSystem") if s.GlobalId in entries
    ]
    require(
        len(systems) == len(entries)
        and {s.GlobalId for s in systems} == entries.keys()
        and not products.keys() & entries.keys(),
        "verify unique climate system identifiers",
    )
    for system in sorted(systems, key=lambda s: s.GlobalId):
        guid = system.GlobalId
        a = entries[guid]
        trace = details[guid] = {}
        common = {}
        readings = {}
        try:
            require(
                system.PredefinedType in CLIMATE_TYPES, "verify separate HVAC system"
            )
            members = [m for rel in system.IsGroupedBy for m in rel.RelatedObjects]
            ids = [m.GlobalId for m in members]
            require(
                ids
                and len(set(ids)) == len(ids)
                and sorted(ids) == sorted(a["members"])
                and all(
                    m.is_a("IfcDistributionFlowElement")
                    or m.is_a("IfcUnitaryControlElement")
                    for m in members
                ),
                "reconcile equipment and identify any unsupported control devices",
            )
            devices = {
                m.GlobalId: m for m in members if m.is_a("IfcUnitaryControlElement")
            }
            require(devices.keys() == a["controls"].keys(), "reconcile system controls")
            scope, _ = inspection_record(
                system,
                "OregonControlScope",
                a["recordRef"],
                {"AddsMoisture": "IfcBoolean", "NewConstruction": "IfcBoolean"},
                trace,
            )
            for key, obj in sorted(devices.items()):
                kind = obj.PredefinedType
                require(
                    kind in CLIMATE_FIELDS and a["controls"][key]["type"] == kind,
                    "verify controller type",
                )
                assignments = [
                    rel.RelatingGroup
                    for rel in obj.HasAssignments
                    if rel.is_a("IfcRelAssignsToGroup")
                    and rel.RelatingGroup.is_a("IfcDistributionSystem")
                    and rel.RelatingGroup.PredefinedType in CLIMATE_TYPES
                ]
                require(assignments == [system], "resolve shared control assignments")
            common = dict(
                scope,
                recordRef=a["recordRef"],
                recordConfirmed=a.get("recordConfirmed"),
                inventoryConfirmed=a.get("inventoryConfirmed"),
                prescriptive=a.get("prescriptive"),
                thermostatCount=sum(
                    m.PredefinedType == "THERMOSTAT" for m in devices.values()
                ),
                humidistatCount=sum(
                    m.PredefinedType == "HUMIDISTAT" for m in devices.values()
                ),
            )
            adding = []
            for key, obj in sorted(devices.items()):
                detail = trace[key] = {}
                try:
                    fields = CLIMATE_FIELDS[obj.PredefinedType]
                    item, _ = inspection_record(
                        obj, "OregonControlReview", a["recordRef"], fields, detail
                    )
                    for label, typ in fields.items():
                        field = label[0].lower() + label[1:]
                        if typ == "IfcInteger" and field in item:
                            item[field] = energy_point(
                                item[field], a["controls"][key]["errors"][field]
                            )
                    readings[key] = item
                except VENTILATION_ERRORS as exc:
                    detail["problem"] = str(exc)
                if obj.PredefinedType == "HUMIDISTAT":
                    adding.append(readings.get(key, {}).get("controlsAddition"))
            if None not in adding:
                common["additionCount"] = sum(adding)
        except VENTILATION_ERRORS as exc:
            trace["problem"] = str(exc)
            common = {}
        targets = [(guid, ("thermostat26", "humidistat26"))]
        for key, c in sorted(a["controls"].items()):
            require(c["type"] in CLIMATE_FIELDS, "identify control role")
            targets.append(
                (
                    key,
                    (
                        THERMOSTAT_RULES
                        if c["type"] == "THERMOSTAT"
                        else ("humidityUpper26", "humidityLower26")
                    ),
                )
            )
        for key, rules in targets:
            for rule in rules:
                fact = base_fact(a, key, rule, "determination", confirmed)
                fact["climateReview"] = {**common, **readings.get(key, {})}
                facts.append(fact)
    return facts, details


def split_reviews(entries, model, products, scale, context, confirmed):
    facts, details = [], {}
    if not entries:
        return facts, details
    systems = [
        s for s in model.by_type("IfcDistributionSystem") if s.GlobalId in entries
    ]
    require(
        len(systems) == len(entries)
        and {s.GlobalId for s in systems} == entries.keys()
        and not products.keys() & entries.keys(),
        "verify split system identities",
    )
    fields = dict.fromkeys(
        (
            "NewDwelling",
            "SplitCooling",
            "CoolingOptOut",
            "FirstStage",
            "DesignSource",
            "RespondsToShortfall",
            "EnvelopeVerified",
            "DuctsInside",
            "EquipmentInside",
            "ExteriorRoute",
        ),
        "IfcBoolean",
    )
    fields["Measures"] = "IfcInteger"
    for system in sorted(systems, key=lambda s: s.GlobalId):
        guid = system.GlobalId
        a = entries[guid]
        trace = details[guid] = {}
        r = {}
        try:
            members = [m for rel in system.IsGroupedBy for m in rel.RelatedObjects]
            outside = products[a["condenser"]]
            inside = products[a["coil"]]
            require(
                system.PredefinedType == "AIRCONDITIONING"
                and len(members) == 2
                and set(members) == {outside, inside}
                and outside.is_a("IfcCondenser")
                and inside.is_a("IfcCoil")
                and inside.PredefinedType == "DXCOOLINGCOIL",
                "verify a single condenser and indoor DX coil pair",
            )
            for m in members:
                linked = [
                    rel.RelatingGroup
                    for rel in m.HasAssignments
                    if rel.is_a("IfcRelAssignsToGroup")
                    and rel.RelatingGroup.is_a("IfcDistributionSystem")
                    and rel.RelatingGroup.PredefinedType == "AIRCONDITIONING"
                ]
                require(linked == [system], "resolve multiple split system assignments")
            info, _ = inspection_record(
                system, "OregonSplitReview", a["recordRef"], fields, trace
            )
            r = dict(
                info,
                recordRef=a["recordRef"],
                recordConfirmed=a.get("recordConfirmed"),
                inventoryConfirmed=a.get("inventoryConfirmed"),
                pairConfirmed=a.get("pairConfirmed"),
                prescriptive=a.get("prescriptive"),
                basis=a.get("basis"),
                dwellingConfirmed=a.get("dwellingConfirmed"),
                measuresVerified=a.get("measuresVerified"),
            )
            if r.get("coolingOptOut") is True:
                areas = duct_spaces(
                    a["dwellingSpaces"], products, scale, context, trace
                )
                r["dwellingMm2"] = energy_point(sum(areas.values()), a["areaErrorMm2"])
            elif r.get("coolingOptOut") is False:
                capabilities = []
                for m in members:
                    item, _ = inspection_record(
                        m,
                        "OregonSplitCapability",
                        a["recordRef"],
                        {"Heating": "IfcBoolean", "Cooling": "IfcBoolean"},
                        trace.setdefault(m.GlobalId, {}),
                    )
                    capabilities.append(item)
                for mode in ("heating", "cooling"):
                    if all(mode in item for item in capabilities):
                        r[mode] = all(item[mode] for item in capabilities)
        except VENTILATION_ERRORS as exc:
            trace["problem"] = str(exc)
        rules = (
            ("splitException26",)
            if r.get("coolingOptOut") is True
            else ("splitOperation26", "splitFirstStage26", "splitBackup26")
        )
        for rule in rules:
            fact = base_fact(a, guid, rule, "determination", confirmed)
            fact["splitReview"] = r
            facts.append(fact)
    return facts, details


def pipe_insulation_reviews(entries, model, products, scale, context, confirmed):
    facts, details = [], {}
    if not entries:
        return facts, details
    groups = [g for g in model.by_type("IfcGroup") if g.GlobalId in entries]
    require(
        len(groups) == len(entries)
        and {g.GlobalId for g in groups} == entries.keys()
        and not products.keys() & entries.keys(),
        "verify unique pipe insulation group IDs",
    )
    fields = {
        "Service": "IfcLabel",
        "Connection": "IfcLabel",
        "Recirculating": "IfcBoolean",
        "LowMilli": "IfcInteger",
        "HighMilli": "IfcInteger",
    }
    ratings = {
        "MilliR": "IfcInteger",
        **dict.fromkeys(
            (
                "OutsideConditioned",
                "WeatherExposed",
                "DamageProtected",
                "SolarShield",
                "AdhesiveTape",
            ),
            "IfcBoolean",
        ),
    }
    seen = set()
    for group in sorted(groups, key=lambda g: g.GlobalId):
        guid = group.GlobalId
        a = entries[guid]
        segments = a["segments"]
        require(
            isinstance(segments, dict) and segments and not seen.intersection(segments),
            "identify each reviewed pipe once",
        )
        seen.update(segments)
        trace = details[guid] = {}
        common = {}
        offsets = {}
        try:
            pipes = [m for rel in group.IsGroupedBy for m in rel.RelatedObjects]
            require(
                group.is_a() == "IfcGroup"
                and group.ObjectType == "InsulationRun"
                and len(pipes) == len(segments)
                and {m.GlobalId for m in pipes} == segments.keys()
                and all(
                    m.is_a("IfcPipeSegment") and m.PredefinedType == "RIGIDSEGMENT"
                    for m in pipes
                ),
                "reconcile insulated pipe run",
            )
            spans, _, _ = straight_pipe_spans(pipes, scale, context, trace)
            info, _ = inspection_record(
                group, "OregonInsulationRun", a["recordRef"], fields, trace
            )
            require(info["service"] == a["service"], "reconcile piping service")
            for key in ("lowMilli", "highMilli"):
                if key in info:
                    info[key] = energy_point(info[key], a["errors"][key])
            if info.get("connection") in ("inlet", "outlet"):
                end = a["heaterEnd"]
                require(
                    end in ("min", "max"), "verify the pipe end connected to the heater"
                )
                for low, high, key in spans:
                    offset = low - spans[0][0] if end == "min" else spans[-1][1] - high
                    offsets[key] = energy_point(offset, a["startErrorUm"])
            common = dict(
                info,
                recordRef=a["recordRef"],
                recordConfirmed=a.get("recordConfirmed"),
                inventoryConfirmed=a.get("inventoryConfirmed"),
                prescriptive=a.get("prescriptive"),
                basis=a.get("basis"),
                connectionVerified=a.get("connectionVerified"),
            )
        except VENTILATION_ERRORS as exc:
            trace["problem"] = str(exc)
        for key, item in sorted(segments.items()):
            r = {}
            if common:
                detail = trace[key] = {}
                try:
                    values, _ = inspection_record(
                        products[key],
                        "OregonPipeInsulation",
                        a["recordRef"],
                        ratings,
                        detail,
                    )
                    if "milliR" in values:
                        values["milliR"] = energy_point(
                            values["milliR"], item["errorMilliR"]
                        )
                    r = dict(
                        common,
                        **values,
                        uniformConfirmed=item.get("uniformConfirmed"),
                        startUm=offsets.get(key),
                    )
                except VENTILATION_ERRORS as exc:
                    detail["problem"] = str(exc)
            rules = (
                ["mechanicalPipeR26"]
                if a["service"] == "mechanical"
                else ["waterPipeR26", "heaterPipeR26"]
            )
            for rule in (*rules, "pipeShield26", "pipeTape26"):
                fact = base_fact(a, key, rule, "determination", confirmed)
                fact["pipeInsulationReview"] = r
                facts.append(fact)
    return facts, details


def home_light_reviews(entries, products, confirmed):
    facts, details = [], {}
    for guid, a in sorted(entries.items()):
        obj = products.get(guid)
        require(
            obj is not None and obj.is_a() in ("IfcBuilding", "IfcLightFixture"),
            "identify residential lighting subject",
        )
        notice = obj.is_a("IfcBuilding")
        trace = details[guid] = {}
        record = {}
        try:
            ref = a["recordRef"]
            fields = (
                {"FinalInspection": "IfcBoolean", "WrittenNotice": "IfcBoolean"}
                if notice
                else {
                    "Exterior": "IfcBoolean",
                    "Permanent": "IfcBoolean",
                    "Attached": "IfcBoolean",
                    "Integrated": "IfcBoolean",
                    "Room": "IfcLabel",
                }
            )
            info, _ = inspection_record(obj, "OregonHomeLighting", ref, fields, trace)
            record = dict(
                info,
                recordRef=ref,
                recordConfirmed=a.get("recordConfirmed"),
                inventoryConfirmed=a.get("inventoryConfirmed"),
                prescriptive=a.get("prescriptive"),
            )
        except VENTILATION_ERRORS as exc:
            trace["problem"] = str(exc)
        if notice:
            rules = ("homeNotice26",)
        else:
            rules = (
                ("homeExterior26",)
                if record.get("exterior") is True
                else ("homeInterior26", "homeVacancy26", "homeManual26")
            )
            try:
                lamps = [
                    m
                    for rel in (*obj.IsDecomposedBy, *obj.IsNestedBy)
                    for m in rel.RelatedObjects
                ]
                require(
                    len(lamps) == len(a["lamps"])
                    and {m.GlobalId for m in lamps} == a["lamps"].keys()
                    and all(
                        m.is_a("IfcLamp") and len(m.Decomposes) + len(m.Nests) == 1
                        for m in lamps
                    ),
                    "verify every installed lamp",
                )
                sources = []
                for lamp in sorted(lamps, key=lambda m: m.GlobalId):
                    part = a["lamps"][lamp.GlobalId]
                    detail = trace[lamp.GlobalId] = {}
                    kind = lamp.PredefinedType
                    if kind in (
                        "TUNGSTENFILAMENT",
                        "HALOGEN",
                        "HIGHPRESSUREMERCURY",
                        "HIGHPRESSURESODIUM",
                        "METALHALIDE",
                    ):
                        kind = "other"
                    data = {"kind": kind}
                    if kind == "FLUORESCENT":
                        extra, _ = inspection_record(
                            lamp,
                            "OregonLinearLamp",
                            ref,
                            {"LinearT8OrSmaller": "IfcBoolean"},
                            detail,
                        )
                        data.update(extra)
                    if "errors" in part:
                        data.update(
                            lighting_ratings(lamp, part, {"Input", "Flux"}, detail)
                        )
                    sources.append(data)
                if "errors" in a:
                    record.update(lighting_ratings(obj, a, {"Input", "Flux"}, trace))
                record["lamps"] = sources
            except VENTILATION_ERRORS as exc:
                trace["ratingProblem"] = str(exc)
                record.pop("integrated", None)
            if record.get("exterior") is False:
                try:
                    links = [
                        rel.RelatingElement
                        for rel in obj.ConnectedFrom
                        if rel.Name == "ControlsLuminaire"
                    ]
                    require(
                        not any(
                            rel.Name == "ControlsLuminaire" for rel in obj.ConnectedTo
                        )
                        and len(links) == len(a["controls"])
                        and {m.GlobalId for m in links} == a["controls"].keys(),
                        "verify all lighting control edges",
                    )
                    dimmers = []
                    switches = []
                    automatic = []
                    for device in links:
                        require(
                            device.is_a() in ("IfcSwitchingDevice", "IfcController"),
                            "unsupported lighting control",
                        )
                        data, _ = inspection_record(
                            device,
                            "OregonHomeControl",
                            ref,
                            {
                                "ManualSwitch": "IfcBoolean",
                                "Dimmer": "IfcBoolean",
                                "Automatic": "IfcBoolean",
                                "ElapsedSeconds": "IfcInteger",
                            },
                            trace.setdefault(device.GlobalId, {}),
                        )
                        if data["dimmer"]:
                            require(
                                device.is_a("IfcSwitchingDevice")
                                and device.PredefinedType == "DIMMERSWITCH",
                                "verify manual dimmer",
                            )
                        dimmers.append(data["dimmer"])
                        switches.append(data["manualSwitch"])
                        if data["automatic"]:
                            automatic.append(
                                energy_point(
                                    data["elapsedSeconds"],
                                    a["controls"][device.GlobalId]["errorSeconds"],
                                )
                            )
                    require(
                        len(automatic) <= 1,
                        "verify combined automatic control sequence",
                    )
                    record.update(
                        dimmer=any(dimmers),
                        manualSwitch=any(switches),
                        automatic=bool(automatic),
                        elapsedSeconds=automatic[0] if automatic else None,
                    )
                except VENTILATION_ERRORS as exc:
                    trace["controlProblem"] = str(exc)
        for rule in rules:
            fact = base_fact(a, guid, rule, "determination", confirmed)
            fact["homeLightReview"] = record
            facts.append(fact)
    return facts, details


def heat_measure_reviews(entries, products, confirmed):
    """Match a reviewed equipment option to a typed, occurrence-level rating record."""
    facts, details = [], {}
    systems = {
        "gasFurnace": ("gas", "IfcUnitaryEquipment"),
        "gasBoiler": ("gas", "IfcBoiler"),
        "airSource": ("air", "IfcUnitaryEquipment"),
        "groundSource": ("ground", "IfcUnitaryEquipment"),
        "naturalGasWater": ("gasWater", "IfcBoiler"),
        "propaneWater": ("gasWater", "IfcBoiler"),
        "electricPumpWater": ("pumpWater", "IfcUnitaryEquipment"),
    }
    ratings = ("Afue", "Hspf", "Seer", "Hspf2", "Seer2", "Cop", "Uef")
    fields = dict.fromkeys(
        (
            "Selected",
            "EnergyStar",
            "CombustionInside",
            "Sealed",
            "DirectOutdoor",
            "Instantaneous",
            "ShowerRecovery",
        ),
        "IfcBoolean",
    )
    fields.update(
        {"System": "IfcLabel", **{s + "Milli": "IfcInteger" for s in ratings}}
    )
    for guid, a in sorted(entries.items()):
        system = a["system"]
        require(system in systems, "identify a supported equipment alternative")
        kind, entity = systems[system]
        suffix = {"2023 ORSC": "23", "2026 ORSC": "26"}.get(a.get("edition"))
        require(suffix, "select the residential edition for equipment ratings")
        trace = details[guid] = {}
        record = {}
        try:
            obj = products[guid]
            require(
                obj.is_a(entity)
                and (kind != "gasWater" or obj.PredefinedType == "WATER"),
                "verify rated equipment class",
            )
            values, _ = inspection_record(
                obj, "OregonHeatMeasure", a["recordRef"], fields, trace
            )
            require(
                values.get("system") == system, "match the listed equipment and option"
            )
            for field in ratings:
                key = field.lower()
                if key + "Milli" in values:
                    values[key] = energy_point(
                        values.pop(key + "Milli"), a["errors"][key]
                    )
            record = dict(
                values,
                recordRef=a["recordRef"],
                recordConfirmed=a.get("recordConfirmed"),
                inventoryConfirmed=a.get("inventoryConfirmed"),
                prescriptive=a.get("prescriptive"),
            )
        except VENTILATION_ERRORS as exc:
            trace["problem"] = str(exc)
        keys = [kind] + (["combustion"] if kind in ("gas", "air", "ground") else [])
        for key in keys:
            fact = base_fact(
                a, guid, key + "Measure" + suffix, "determination", confirmed
            )
            fact["heatMeasureReview"] = record
            facts.append(fact)
    return facts, details


def duct_spaces(ids, products, scale, context, trace):
    require(
        isinstance(ids, list) and ids and len(ids) == len(set(ids)),
        "verify unique dwelling spaces",
    )
    boxes = []
    areas = {}
    for guid in ids:
        room = products[guid]
        require(room.is_a("IfcSpace"), "identify dwelling rooms")
        x, y, z, turn, w, d, h = box(room, scale, context)
        if turn % 2:
            w, d = d, w
        for px, py, pz, pw, pd, ph in boxes:
            require(
                z + h <= pz
                or pz + ph <= z
                or 2 * abs(x - px) >= w + pw
                or 2 * abs(y - py) >= d + pd,
                "resolve overlapping dwelling volumes",
            )
        boxes.append((x, y, z, w, d, h))
        areas[guid] = w * d / 1000000
    trace["spaceAreasMm2"] = {k: str(v) for k, v in areas.items()}
    return areas


def duct_survey(group, a, products, scale, context, trace):
    survey = {"dwellingConfirmed": a.get("dwellingConfirmed")}
    errors = a["errors"]
    try:
        areas = duct_spaces(a["dwellingSpaces"], products, scale, context, trace)
        survey["dwellingMm2"] = energy_point(sum(areas.values()), errors["dwellingMm2"])
        served = a["servedSpaces"]
        require(
            isinstance(served, list)
            and served
            and len(served) == len(set(served))
            and set(served) <= areas.keys(),
            "identify each conditioned space served once within this dwelling",
        )
        survey["servedMm2"] = energy_point(
            sum(areas[key] for key in served), errors["servedMm2"]
        )
        survey["servedConfirmed"] = a.get("servedConfirmed")
    except VENTILATION_ERRORS as exc:
        trace["areaProblem"] = str(exc)
    fields = {
        **dict.fromkeys(
            (
                "CoolingOptOut",
                "SupplyReturn",
                "EntireSystem",
                "TotalMeasured",
                "Signed",
                "Delivered",
                "OutsideConfirmed",
                "BlowerConfirmed",
            ),
            "IfcBoolean",
        ),
        **dict.fromkeys(("Protocol", "Stage"), "IfcLabel"),
        **dict.fromkeys(
            (
                "PressurePa",
                "PressureMilliIn",
                "OutsideMilliCfm",
                "OutsideMlMin",
                "MilliAch50",
            ),
            "IfcInteger",
        ),
    }
    try:
        detail = trace["test"] = {}
        test, _ = inspection_record(
            group, "OregonDuctTest", a["recordRef"], fields, detail
        )
        for key in ("outsideMilliCfm", "outsideMlMin", "milliAch50"):
            if key in test:
                test[key] = energy_point(test[key], errors[key])
        survey.update(test)
    except VENTILATION_ERRORS as exc:
        trace["testProblem"] = str(exc)
    return survey


LIFT_POWER_PROFILES = {
    "IfcOutlet": (
        "POWEROUTLET",
        "OregonLiftReceptacle",
        ("Gfci",),
        {
            "RatedVolts": "IfcInteger",
            "RatedAmps": "IfcInteger",
            "Location": "IfcLabel",
            **dict.fromkeys(
                (
                    "ReceptacleConfirmed",
                    "SinglePhase",
                    "LocationConfirmed",
                    "SumpPump",
                    "SingleReceptacle",
                    "AdditionalToRequired",
                    "GfciType",
                    "Listed",
                    "ClassA",
                ),
                "IfcBoolean",
            ),
        },
    ),
    "IfcSwitchingDevice": (
        "SWITCHDISCONNECTOR",
        "OregonLiftOperation",
        ("Remote", "Opening", "AutoClose", "Restore"),
        dict.fromkeys(
            (
                "DisconnectConfirmed",
                "RemoteProvision",
                "SprinklerOpening",
                "SprinklersInstalled",
                "ServesElevator",
                "OpensBeforeWater",
                "FireAlarmConfirmed",
                "AutoCloseProvision",
                "ManualRestoreOnly",
            ),
            "IfcBoolean",
        ),
    ),
}


# Each profile lists the supported IFC classes, occurrence set, fixed selectors
# and typed fields. Interval values need an explicit error in the same unit.
INSPECTION_PROFILES = {
    "legacyWiring": [
        (
            ("IfcSpace",),
            "OregonLegacyWiring",
            (
                "legacySurvey",
                "legacyRepairs",
                "legacyWork",
                "legacyInsulation",
                "legacyFlame",
                "legacySmoke",
                "legacyEnclosure",
                "legacySides",
                "legacyHeight",
                "legacyProtection",
            ),
            (
                "ExistingConcealed",
                "InsulationWork",
                "VisibleInspected",
                "ContractorEmployerLicensed",
                "DefectsFound",
                "RepairedBeforeInsulation",
                "ElectricalChanges",
                "CertifiedInspection",
                "AstmE84EditionConfirmed",
                "ExposedConnections",
                "ProtectiveEnclosures",
                "FlameResistant",
                "Nonconducting",
                "OpenTop",
                "AmpacityVerified",
                "AdaptersVerified",
            ),
            ("Inspector", "Form", "Devices"),
            (
                "FlameSpread",
                "SmokeDensity",
                "MinSideUm",
                "MaxSideUm",
                "MinAboveInsulationUm",
            ),
        ),
    ],
    "receptacle": [
        (
            ("IfcSpace", "IfcUnitaryEquipment", "IfcBoiler", "IfcFan"),
            "OregonReceptacle",
            (
                "receptacleAlcove",
                "receptacleHallway",
                "receptacleOutdoor",
                "receptacleHeight",
                "receptacleHvac",
            ),
            (
                "DwellingUnit",
                "ReturnsToCommonWall",
                "AlcoveReceptacle",
                "HallwayIndependent",
                "AccessibleReceptacle",
                "ReplacingExisting",
                "RelianceOnExisting",
                "ExistingReceptacle",
                "SameLevel",
            ),
            ("Subject", "Adjoins", "Space", "Grade"),
            (
                "AlcoveDepthUm",
                "AlcoveLengthUm",
                "GapUm",
                "AreaMm2",
                "ProjectionUm",
                "ReceptacleHeightUm",
                "DistanceUm",
            ),
        ),
    ],
    "plumbingSafety": [
        (
            ("IfcTank", "IfcBoiler", "IfcPipeSegment"),
            "OregonPlumbingSafety",
            (
                "tankRestraint",
                "tankUpperStrap",
                "tankLowerStrap",
                "tankStrapMaterial",
                "tankWashers",
                "tankWoodPenetration",
                "tankAnchorLength",
                "tankControlGap",
                "tankPan",
                "tankPanDepth",
                "tankPanSize",
                "tankPanDrain",
                "reliefSize",
                "reliefPath",
                "reliefMaterial",
                "reliefDestination",
                "reliefExterior",
                "reliefEnd",
                "reliefProtection",
                "standpipeHeight",
                "standpipeTrap",
                "standpipeAccess",
                "standpipeRoom",
            ),
            (
                "ResistanceVerified",
                "BcdStrapMethod",
                "MetalOrEquivalent",
                "WashersVerified",
                "LocationOrDamageTrigger",
                "Replacement",
                "ExistingPanOrDrain",
                "BothExisting",
                "TrapAboveFloor",
                "PanUnderHeater",
                "Watertight",
                "CorrosionResistant",
                "ApprovedLocation",
                "ReadilyVisible",
                "RatedForHeater",
                "ApprovedLiquid",
                "SizesComparable",
                "NoValves",
                "NoObstructions",
                "NoIsolation",
                "AsmeConforming",
                "TemperatureAdequate",
                "UseApproved",
                "IndependentGravity",
                "Down",
                "PlainEnd",
                "Observable",
                "InjuryAvoided",
                "DamageAvoided",
                "NoTraps",
                "FreezeProtected",
                "ReceptorApproved",
                "SplashFloodProtected",
                "InspectionAndCleaning",
                "WasherInRoom",
                "InCabinet",
                "CabinetOpening",
            ),
            (
                "Service",
                "UnitBasis",
                "Dwelling",
                "SeismicCategory",
                "Restraint",
                "Connector",
                "Destination",
                "Room",
            ),
            (
                "MinPenetrationUm",
                "MinAnchorLengthUm",
                "TankHeightUm",
                "UpperUm",
                "LowerUm",
                "ControlsGapUm",
                "PanDepthUm",
                "DrainDiameterUm",
                "OutletSizeUm",
                "MinimumSizeUm",
                "ExteriorHeightUm",
                "StandpipeHeightUm",
                "TrapHeightUm",
            ),
        ),
    ],
    "thermalProduct": [
        (
            ("IfcBuilding", "IfcWindow", "IfcDoor"),
            "OregonThermalProduct",
            (
                "thermalVolume26",
                "thermalSunroom26",
                "thermalFeature26",
                "thermalSkyShare26",
                "thermalTesting26",
                "thermalSkyBuild26",
                "thermalSkyDefault26",
                "thermalWindowLabel26",
                "thermalSkyLabel26",
                "thermalSunLabel26",
                "thermalSkyCalculated26",
                "thermalDistribution26",
            ),
            (
                "NewOrAddition",
                "SkylightExemptionConfirmed",
                "ProductionBasisConfirmed",
                "OneStory",
                "AttachedToDwelling",
                "DecorativeOrUnique",
                "OrdinaryManufactured",
                "Nfrc100",
                "NfrcLabel",
                "NfrcCertified",
                "TripleAcrylic",
                "LowEmissivity",
                "ComponentsShown",
                "RatingShownCorrectly",
                "CertificationPrinted",
                "Printed",
                "FacesRoom",
                "Retained",
                "SpecialNoticesConfirmed",
                "IssuedDateShown",
                "AllGlazedSurfaces",
                "SingleLabel",
                "DivisionDesign",
                "SellerAuthorized",
                "SalesBasisConfirmed",
            ),
            ("Product", "AreaBasis", "Frame", "LabelRoute", "UnitBasis"),
            (
                "InstalledCount",
                "GlazingMm2",
                "GrossWallsRoofMm2",
                "HeatedFloorMm2",
                "AllGlazingMm2",
                "GapUm",
                "AssignedMilliU",
                "ProductionNumber",
                "LegendHeightUm",
                "SoldCount",
            ),
        ),
    ],
    "rooftopReplacement": [
        (
            ("IfcUnitaryEquipment",),
            "OregonRooftopReplacement",
            (
                "rtuWeight",
                "rtuDimensions",
                "rtuSupport",
                "rtuPosition",
                "rtuCurb",
                "rtuDocuments",
            ),
            (
                "RooftopReplacement",
                "StructureUnmodified",
                "OpeningsUnchanged",
                "SameLocation",
                "CurbSizeChanged",
                "ExistingSpecsProvided",
                "ReplacementSpecsProvided",
                "AttachmentDetailsProvided",
                "ApplicationDocumented",
            ),
            ("CurbMount",),
            (
                "ExistingWeightDeciLb",
                "ReplacementWeightDeciLb",
                "ExistingLengthCentiIn",
                "ReplacementLengthCentiIn",
                "ExistingWidthCentiIn",
                "ReplacementWidthCentiIn",
                "ExistingHeightCentiIn",
                "ReplacementHeightCentiIn",
            ),
        ),
    ],
    "r3Expansion": [
        (
            (
                "IfcBuilding",
            ),
            "OregonR3Expansion",
            (
                "r3Stories",
                "r3Height",
                "r3Roof",
                "r3Dwellings",
                "r3Multifamily",
                "r3TotalArea",
                "r3Occupancy",
                "r3SharedArea",
                "r3Partitions",
                "r3Horizontal",
                "r3SameLot",
                "r3Residence",
                "r3Alarms",
                "r3Exterior",
                "r3Escape",
                "r3EnergyBasis",
                "r3EnergyMeasure",
                "r3Prescriptive",
                "r3FloorLoad",
                "r3SharedLoad",
                "r3Conversion",
            ),
            (
                "Elected",
                "OccupiedRoofAboveThird",
                "TypeBAddressed",
                "OtherOccupancy",
                "GarageOrCarport",
                "Partitions708",
                "Horizontal711",
                "OtherBuildingOnLot",
                "SameBuildingAnalysis",
                "LotSeparationAddressed",
                "ResidentialOnly",
                "PublicAccommodation",
                "AlarmsReviewed",
                "WallReliefClaimed",
                "EscapeReviewed",
                "DwellingBasis",
                "SplitSystemsHeatPumps",
                "ConditionedDuctsInside",
                "PrescriptiveLimits",
                "SharedLoadsApply",
                "Conversion",
                "LegallyExisting",
                "Chapter34Prescriptive",
            ),
            (
                "EnergyPath",
                "StructuralPath",
            ),
            (
                "HeightUm",
                "TotalAreaUm2",
                "SharedAreaUm2",
                "MinFireDistanceUm",
                "FloorMilliPsf",
                "SharedMilliPsf",
            ),
        ),
    ],
    "accessScope": [
        (
            (
                "IfcBuilding",
            ),
            "OregonAccessScope",
            (
                "accessAffected",
                "accessElevatorRequired",
                "accessElevatorProvided",
            ),
            (
                "AdaFacility",
                "TitleII",
                "TitleIII",
                "GroupA",
                "MultipleLevels",
                "HeightBasisConfirmed",
                "ElevatorException",
                "ElevatorProvided",
            ),
            (
                "UseClass",
            ),
            (
                "GroundAreaMm2",
                "InteriorHeightUm",
            ),
        ),
    ],
    "structuralErrata": [
        (
            (
                "IfcBuilding",
            ),
            "OregonStructuralErrata",
            (
                "osscAssemblyPrimary",
                "osscSfrmThickness",
                "osscErcesBackbone",
                "osscErcesConnection",
                "osscWeldInspection",
            ),
            (
                "AstmE605Confirmed",
                "SamplingConfirmed",
                "ErcesInstalled",
                "FourOrMoreStories",
                "AlternativeApproved",
                "ConnectionAlternative",
                "SpecialInspectionRequired",
                "PeriodicInspection",
            ),
            (
                "Edition",
                "UnitBasis",
                "BackboneMethod",
                "WeldType",
            ),
            (
                "AssemblyOccupantLoad",
                "BuildingOccupantLoad",
                "AssemblyFloorAreaMm2",
                "BuildingAreaMm2",
                "DesignThicknessUm",
                "IndividualThicknessUm",
                "BackboneRatingMinutes",
                "ConnectionRatingMinutes",
                "FilletSizeUm",
            ),
        ),
    ],
    "alternativeApproval": [
        (
            (
                "IfcBuilding",
            ),
            "OregonAlternativeApproval",
            (
                "altMechanical",
                "altStructural",
                "altResidential",
            ),
            (
                "Alternative",
                "RulingUnresolved",
                "Prohibited",
                "AuthorityConfirmed",
                "SameUse",
                "Satisfactory",
                "CodeIntent",
                "Quality",
                "Strength",
                "Effectiveness",
                "FireResistance",
                "Durability",
                "Safety",
            ),
            (
                "CodeEdition",
                "Decision",
            ),
            (),
        ),
    ],
    "tankless": [
        (
            (
                "IfcBoiler",
            ),
            "OregonTankless",
            (
                "tanklessDomestic",
                "tanklessCombustion",
                "tanklessPotableLoop",
                "tanklessIsolatedLoop",
                "tanklessBackflow",
            ),
            (
                "Instantaneous",
                "HeatedStorage",
                "DomesticPotable",
                "SpaceHeating",
                "PlumbingCoverage",
                "MechanicalCoverage",
                "LoopPlumbingCoverage",
                "LoopMechanicalCoverage",
                "IsolationApproved",
            ),
            (
                "Fuel",
                "Loop",
            ),
            (),
        ),
    ],
    "wetVent": [
        (
            (
                "IfcSanitaryTerminal",
            ),
            "OregonWetVent",
            (
                "wetVentLastConnection",
            ),
            (
                "HorizontalWetVent",
                "BoundaryConfirmed",
                "FixtureConnectionsConfirmed",
            ),
            (
                "Fitting",
                "Inlet",
            ),
            (),
        ),
    ],
    "vessel": [
        (
            (
                "IfcTank",
                "IfcBoiler",
            ),
            "OregonVessel",
            (
                "vesselStorage",
                "vesselInstantaneous",
                "vesselAssembly",
                "vesselSmall",
                "vesselFarmBoiler",
                "vesselFarmTank",
                "vesselLowPressure",
                "vesselBeverageSmall",
                "vesselBeverageLarge",
                "vesselBeveragePortable",
            ),
            (
                "ClaimConfirmed",
                "PotableDesign",
                "WaterOnly",
                "ReliefApproved",
                "OnDemand",
                "NoStorage",
                "ReliefDevice",
                "ReliefValve",
                "AsmeApproved",
                "PublicAssembly",
                "BoardAction",
                "SingleDevice",
                "Farm",
                "SolelyAgricultural",
                "Greenhouse",
                "BeverageServiceTank",
                "PortableBeverageTank",
            ),
            (
                "Equipment",
            ),
            (
                "CapacityMilliGal",
                "MaxTempMilliF",
                "MaxPressureMilliPsig",
                "InputBtuH",
                "VolumeMilliFt3",
                "ProductVolumeMilliFt3",
                "OperatingMilliPsig",
                "MaximumSettingMilliPsig",
                "WorkingLimitMilliPsig",
                "ReliefSetMilliPsig",
            ),
        ),
    ],
    "fireAlarm": [
        (
            (
                "IfcProtectiveDevice",
            ),
            "OregonFireAlarm",
            (
                "alarmCircuitDedicated",
                "alarmCircuitLocation",
                "alarmCircuitMarking",
                "alarmCircuitLegibility",
                "alarmCircuitProtection",
            ),
            (
                "Scope76041Confirmed",
                "ExceptionOrAlternate",
                "OcpdLocationAtControlUnit",
                "OcpdLocationPermanent",
                "DisconnectRed",
                "DisconnectWordingVerified",
                "DeviceUndamaged",
                "MarkingsUnobscured",
                "NoGfciSupply",
                "NoAfciSupply",
            ),
            (),
            (),
        ),
    ],
    "faultCurrent": [
        (
            (
                "IfcElectricDistributionBoard",
            ),
            "OregonFaultCurrent",
            (
                "serviceCurrentMarking",
                "serviceCurrentDocumentation",
                "serviceCurrentModification",
            ),
            (
                "Scope11024Confirmed",
                "TemporaryService",
                "UtilityValueUsed",
                "FaultCurrentMarked",
                "MarkingLegible",
                "CalculationDateMarked",
                "Marking11021BAttested",
                "CalculationDocumented",
                "CalculationAvailable",
                "ModificationAffectsFaultCurrent",
                "FaultCurrentReverified",
                "RatingsSufficientAttested",
                "MarkingReflectsCurrentValue",
                "Exception11024BClaimed",
            ),
            (),
            (),
        ),
    ],
    "measurePackage": [
        (
            (
                "IfcBuilding",
            ),
            "OregonMeasurePackage",
            (
                "dwellingMeasureCompatibility",
                "dwellingMeasureCount",
                "dwellingMeasureDuctless",
                "dwellingMeasureUa",
                "dwellingMeasureVentilation",
                "dwellingMeasureRenewable",
            ),
            (
                "NewDwelling",
                "Prescriptive",
                "ExteriorDuctException",
                "CoolingOptOut",
                "RouteVerified",
                "Claim1",
                "Claim2",
                "Claim3",
                "Claim4",
                "Claim5",
                "Claim6",
                "Claim7",
                "Claim8",
                "EarlierClaimsVerified",
                "AllElectric",
                "PrimaryZoneReplacement",
                "BedroomControls",
                "UaBasisConfirmed",
                "WholeHouseRecovery",
                "CombinedFansConfirmed",
                "ThirdParty",
                "InstalledOnSite",
            ),
            (
                "Basis",
            ),
            (
                "DwellingMm2",
                "MilliHspf2",
                "ReferenceMilliUa",
                "ProposedMilliUa",
                "MilliSre",
                "MilliCfmPerWatt",
                "MilliAch50",
                "ConditionedMm2",
                "RenewableMilliW",
            ),
        ),
    ],
    "zoneControl": [
        (
            (
                "IfcBuildingStorey",
                "IfcSpace",
            ),
            "OregonZoneControl",
            (
                "zoneControlInput",
            ),
            (
                "Prescriptive",
                "BoundaryConfirmed",
                "ExceptionOrAlternate",
                "Heated",
                "Cooled",
                "HeatAccessible",
                "CoolAccessible",
                "HeatRestricted",
                "CoolRestricted",
            ),
            (
                "Location",
                "HeatMode",
                "CoolMode",
            ),
            (),
        ),
    ],
    "energySummary": [
        (
            (
                "IfcBuilding",
            ),
            "OregonEnergySummary",
            (
                "summaryPosting",
                "summaryLocation",
                "summaryPermit",
                "summaryInsulation",
                "summaryGlazing",
                "summaryEquipment",
                "summaryLeakage",
                "summarySolar",
                "summaryReady",
                "summaryRating",
                "summarySimulated",
            ),
            (
                "NewDwelling",
                "Chapter11Selected",
                "ExceptionOrAlternate",
                "Posted",
                "BuilderPrepared",
                "PreparerApproved",
                "Durable",
                "Conspicuous",
                "NearFurnace",
                "NearPrimaryPanel",
                "ControlsClear",
                "DirectoryClear",
                "DisconnectsClear",
                "OtherElementsClear",
                "PermitEditionShown",
                "PathShown",
                "MeasuresApply",
                "TableReferenceResolved",
                "SelectionsShown",
                "EnvelopeRValues",
                "DuctsOutsideConditioned",
                "DuctRValues",
                "GlazingPresent",
                "GlazingU",
                "SolarGain",
                "MultipleValues",
                "LargestAreaShown",
                "WeightedAvailable",
                "WeightedShown",
                "TypesAndSizes",
                "OrdinaryEquipment",
                "EfficienciesShown",
                "SpecialHeaters",
                "HeaterCountsShown",
                "HeaterLocationsShown",
                "DuctTestRequired",
                "DuctFinalShown",
                "EnvelopeTestRequired",
                "EnvelopeFinalShown",
                "SolarInstalled",
                "SolarLocations",
                "ArrayCapacity",
                "InverterEfficiency",
                "TiltAndOrientation",
                "ReadyZoneProvided",
                "ReadyLocation",
                "ReadyDimensions",
                "EriDetermined",
                "EriWithGeneration",
                "EriWithoutGeneration",
                "SimulationPermitDetails",
                "SimulationOccupancyDetails",
            ),
            (
                "Path",
            ),
            (),
        ),
    ],
    "fireTurn": [
        (
            (
                "IfcAnnotation",
            ),
            "OregonFireTurn",
            (
                "pdxTurnInside",
                "pdxTurnOutside",
            ),
            (
                "AdoptionConfirmed",
                "MinimumInterpretationConfirmed",
                "RoadStandardsCleared",
                "ApparatusAccessRoad",
                "TurnPresent",
                "RulingOrException",
                "CenterConfirmed",
                "EdgesConfirmed",
            ),
            (
                "City",
                "Modification",
            ),
            (),
        ),
    ],
    "doorDefault": [
        (
            (
                "IfcDoor",
            ),
            "OregonDoorDefault",
            (
                "doorDefaultLite",
                "doorDefaultGap",
                "doorDefaultCoating",
                "doorDefaultBreakMaterial",
                "doorDefaultRating",
            ),
            (
                "DefaultSelected",
                "ProductionBasisConfirmed",
                "AlternateOrException",
                "FractionBasisConfirmed",
                "ThermalBreak",
                "NoBreakRouteConfirmed",
                "InsulatedSpacer",
                "RowVerified",
            ),
            (
                "SelectedLite",
                "Gas",
                "SelectedGas",
                "Coating",
                "Material",
                "Divider",
            ),
            (
                "InstalledCount",
                "GapUm",
                "SelectedGapUm",
                "EmissivityPpm",
                "ConductivityMilli",
                "ThicknessUm",
                "DividerClearanceUm",
                "BaseMilliU",
                "AssignedMilliU",
            ),
        ),
    ],
    "aerial": [
        (
            (
                "IfcBuilding",
            ),
            "OregonAerial",
            (
                "pdxAerialAccess",
                "pdxAerialSprinkler",
                "pdxAerialAttic",
                "pdxAerialStairs",
                "pdxAerialSlope",
                "pdxAerialRoofAccess",
                "pdxAerialHatch",
                "pdxAerialSignage",
                "pdxAerialStandpipe",
                "pdxAerialException",
            ),
            (
                "AdoptionConfirmed",
                "RulingOrException",
                "GradePlaneConfirmed",
                "RoofReferenceConfirmed",
                "AerialAccessApproved",
                "SprinklerApproved",
                "CombustibleConcealedAttic",
                "StairEnclosuresTwoHour",
                "SlopeBasisConfirmed",
                "RoofAccessFromAllStairs",
                "OccupiedRoof",
                "TopStoryDevice",
                "HatchMeasureConfirmed",
                "StairSignageConfirmed",
                "StandpipesRequired",
                "RoofStandpipe",
            ),
            (
                "City",
                "Modification",
                "Route",
            ),
            (
                "RoofSlopeBp",
                "HandrailClearUm",
                "HatchWidthUm",
                "HatchLengthUm",
            ),
        ),
    ],
    "parkService": [
        (
            (
                "IfcProtectiveDevice",
            ),
            "OregonParkService",
            (
                "parkServiceCapacity",
                "parkServiceAccessory",
                "parkServiceFlood",
                "parkServiceUpgrade",
            ),
            (
                "ParkScope",
                "AmendmentsConfirmed",
                "AlternateOrException",
                "AccessoryConnection",
                "FloodHazard",
                "DatumConfirmed",
                "NewerDwellingInOlderPark",
                "ExceedsOriginalService",
                "Energized",
                "UpgradedBeforeEnergizing",
            ),
            (
                "Work",
            ),
            (
                "MinimumRiseUm",
            ),
        ),
    ],
    "parkWalk": [
        (
            (
                "IfcSlab",
            ),
            "OregonParkWalk",
            (
                "parkWalkWidth",
                "parkWalkRunning",
                "parkWalkCross",
                "parkWalkSurface",
                "parkWalkObstruction",
                "parkWalkSeparation",
                "parkWalkRoad",
            ),
            (
                "ParkScope",
                "AmendmentsConfirmed",
                "NewWork",
                "AlternateOrException",
                "FullSegmentConfirmed",
                "AxesConfirmed",
                "SlipResistant",
                "WidthUndiminished",
                "PedestrianMarkings",
                "TrafficBarrier",
                "RequiredRoadWidthPreserved",
            ),
            (
                "Kind",
            ),
            (),
        ),
    ],
    "parkLighting": [
        (
            (
                "IfcSpace",
            ),
            "OregonParkLighting",
            (
                "parkLightAverage",
                "parkLightUniformity",
                "parkLightAutomatic",
                "parkLightResident",
                "parkLightMaintenance",
            ),
            (
                "ParkScope",
                "AmendmentsConfirmed",
                "AlternateOrException",
                "NewWork",
                "MaintainedSurvey",
                "Photocell",
                "DuskOn",
                "DawnOff",
                "ResidentControl",
                "ManualOverride",
                "MaintenanceOnly",
                "AuthorizedOperatorsOnly",
            ),
            (
                "Area",
            ),
            (),
        ),
    ],
    "parkLot": [
        (
            (
                "IfcSite",
            ),
            "OregonParkLot",
            (
                "parkLotCoverage",
            ),
            (
                "ParkScope",
                "AmendmentsConfirmed",
                "AlternateOrException",
                "NewWork",
                "AreaBasisConfirmed",
            ),
            (),
            (),
        ),
    ],
    "accessTravel": [
        (
            (
                "IfcBuilding",
            ),
            "OregonAccessTravel",
            (
                "travelBasis",
                "travelClaim",
                "travelPriority",
                "travelDocuments",
                "travelEquivalent",
                "travelReview",
            ),
            (
                "AffectedBuilding",
                "Alteration",
                "PrimaryFunctionAffected",
                "AlternateOrException",
                "PlanRoute",
                "CostBasisConfirmed",
                "HistoryConfirmed",
                "AggregationRequired",
                "DisproportionClaimed",
                "ChoicesRequired",
                "GreatestAccess",
                "OwnerLetter",
                "BarrierSurvey",
                "ImprovementSchedule",
                "ImplementationAgreement",
                "EquivalentRemoval",
                "AcceptanceConfirmed",
                "CompletionOrPeriodicReviewDue",
                "ReviewDocumented",
            ),
            (
                "FirstDue",
                "FirstChosen",
            ),
            (),
        ),
    ],
    "parkPlay": [
        (
            (
                "IfcSite",
            ),
            "OregonParkPlay",
            (
                "parkPlayDedicated",
                "parkPlaySmallest",
                "parkPlayAggregate",
            ),
            (
                "ParkScope",
                "HistoryConfirmed",
                "Exempt",
                "AlternateOrException",
                "AccommodatesUnder14",
                "SeparateArea",
                "ExclusiveUse",
                "CountConfirmed",
            ),
            (),
            (),
        ),
    ],
    "parkExtent": [
        (
            (
                "IfcSite",
            ),
            "OregonParkExtent",
            (
                "parkExtentStreetWidth",
                "parkExtentSurface",
                "parkExtentTraffic",
                "parkExtentSpaceWidth",
                "parkExtentSpaceLength",
            ),
            (
                "ParkScope",
                "AlternateOrException",
                "ConstructionCovered",
                "ParkingPermitted",
                "AdequateDrainage",
                "HardSurface",
                "Unobstructed",
                "OpenToTraffic",
            ),
            (
                "Kind",
            ),
            (),
        ),
    ],
    "accessAlternate": [
        (
            (
                "IfcBuilding",
            ),
            "OregonAccessAlternate",
            (
                "accessAltFloor",
                "accessAltEquivalent",
                "accessAltStatutes",
                "accessAltGrounds",
                "accessAltFeasible",
            ),
            (
                "ChapterEleven",
                "AlternateRequested",
                "TechnicalQuestion",
                "SpecialRuling",
                "FederalComparisonConfirmed",
                "AdaBaselineMet",
                "OfficialDecisionConfirmed",
                "EquivalentFacilitation",
                "StatutesReviewed",
                "StateDutiesPreserved",
                "FederalDutiesPreserved",
                "Alteration",
                "InfeasibilityClaimed",
                "LimitedProspect",
                "EssentialFrameChange",
                "ProhibitiveSiteConstraint",
                "InfeasibilityConfirmed",
                "MaximumAccess",
            ),
            (),
            (),
        ),
    ],
    "parkingSign": [
        (
            (
                "IfcSpace",
            ),
            "OregonParkingSign",
            (
                "stallSignMain",
                "stallSignVisible",
                "stallSignVan",
                "stallSignBelow",
                "stallSignChair",
                "stallSignReflective",
                "stallSignPost",
            ),
            (
                "AffectedBuilding",
                "PdxLongTerm",
                "NewOrRestriped",
                "AlternateOrException",
                "AccessSymbol",
                "PermitReservation",
                "VisibleToDriver",
                "VanLegend",
                "ChairLegend",
                "Retroreflective",
                "PostMounted",
                "CommonPost",
            ),
            (
                "Designation",
            ),
            (),
        ),
    ],
    "exhaustFan": [
        (
            (
                "IfcFan",
            ),
            "OregonExhaustFan",
            (
                "homeExhaustCapacity",
                "homeExhaustRating",
                "homeExhaustPressure",
                "homeExhaustSound",
                "homeExhaustAutomatic",
                "homeExhaustOutdoors",
                "homeExhaustCirculation",
            ),
            (
                "ResidentialScope",
                "NewConstruction",
                "AlternateOrException",
                "NaturalVentilation",
                "LocalFan",
                "RatingBasisConfirmed",
                "SourceSpecific",
                "HviOrAmca",
                "StaticPressureVerified",
                "Timer",
                "ApprovedAutomatic",
                "DirectOutdoors",
                "NoRecirculation",
                "NoTransfer",
            ),
            (
                "Service",
                "Mode",
            ),
            (
                "SoundMilliSone",
                "MaxMilliCfm",
            ),
        ),
    ],
    "houseAir": [
        (
            (
                "IfcBuilding",
            ),
            "OregonHouseAir",
            (
                "homeAirBalance",
                "homeAirControls",
                "homeAirDistribution",
                "homeAirRuntime",
                "homeAirRate",
            ),
            (
                "ResidentialScope",
                "NewConstruction",
                "AlternateOrException",
                "FlowBasisConfirmed",
                "Simultaneous",
                "AccessibleControls",
                "OccupantOverride",
                "FunctionMarked",
                "CreditClaimed",
                "DuctedToBedrooms",
                "DuctedToCommonRoom",
                "Intermittent",
                "ScheduleConfirmed",
                "FactorConfirmed",
                "TableConfirmed",
            ),
            (
                "Method",
            ),
            (
                "SupplyMilliCfm",
                "ExhaustMilliCfm",
                "LeastSeconds",
            ),
        ),
    ],
    "wiringSupport": [
        (
            (
                "IfcCableSegment",
                "IfcCableCarrierSegment",
            ),
            "OregonWiringSupport",
            (
                "wiringMvGap",
                "wiringMvEnd",
                "wiringMiGap",
                "wiringNmGap",
                "wiringNmEntry",
                "wiringNmLength",
                "wiringNmEdge",
                "wiringFmcGap",
                "wiringFmcEnd",
                "wiringLfmcGap",
                "wiringLfmcEnd",
                "wiringEntGap",
                "wiringEntEnd",
            ),
            (
                "StraightRunConfirmed",
                "EndpointsConfirmed",
                "AlternateOrException",
                "MvLocationConfirmed",
                "ProtectiveRaceway",
                "FlatCable",
                "EdgeStapled",
            ),
            (
                "Method",
                "Basis",
            ),
            (),
        ),
    ],
    "egressVolume": [
        (
            (
                "IfcSpace",
            ),
            "OregonEgressVolume",
            (
                "ofcPathCeiling",
                "ofcPathHeadroom",
                "ofcPathReduced",
                "ofcPathBarrier",
                "ofcPathBarrierEdge",
                "ofcPathAccessible",
                "ofcPathSurface",
                "ofcPathAttachment",
                "ofcPathUninterrupted",
                "ofcPathCapacity",
                "ofcPathConveyance",
            ),
            (
                "NewConstruction",
                "ResidentialException",
                "AuthorityConfirmed",
                "BasisConfirmed",
                "OrdinaryFlatPath",
                "AlternateOrException",
                "BarrierProvided",
                "AccessibleRoute",
                "AccessibleWidthPreserved",
                "SlipResistant",
                "SecurelyAttached",
                "Uninterrupted",
                "CapacityPreserved",
                "IndependentOfConveyance",
            ),
            (
                "Basis",
            ),
            (
                "BarrierEdgeUm",
            ),
        ),
    ],
    "egressWidth": [
        (
            (
                "IfcSpace",
            ),
            "OregonEgressWidth",
            (
                "ofcWidthComponent",
                "ofcWidthStair",
                "ofcWidthOther",
                "ofcWidthContinuity",
            ),
            (
                "NewConstruction",
                "ResidentialException",
                "AuthorityConfirmed",
                "BasisConfirmed",
                "AssemblyOrAlternate",
                "IsStair",
                "StoryBasisConfirmed",
                "AssignmentConfirmed",
                "GroupHOrI2",
                "SprinklerThroughout",
                "EmergencyVoice",
                "ComponentMinimumConfirmed",
                "MaintainedToPublicWay",
            ),
            (
                "ComponentSection",
                "Basis",
            ),
            (),
        ),
    ],
    "occupantLoad": [
        (
            (
                "IfcSpace",
            ),
            "OregonOccupantLoad",
            (
                "ofcLoadMinimum",
                "ofcLoadIncrease",
                "ofcLoadDiagram",
                "ofcLoadPosting",
                "ofcLoadSign",
            ),
            (
                "NewConstruction",
                "ResidentialException",
                "AuthorityConfirmed",
                "BasisConfirmed",
                "OrdinaryListedFunction",
                "FixedSeats",
                "ApprovedReduction",
                "FactorConfirmed",
                "AreaBasisConfirmed",
                "IncreaseRequested",
                "IncreaseApproved",
                "SubmissionRequired",
                "PostingRequired",
                "DiagramApproved",
                "DiagramSubmitted",
                "DiagramPosted",
                "Assembly",
                "LoadPosted",
                "Conspicuous",
                "NearExit",
                "ConfigurationsCovered",
                "SignApproved",
                "Legible",
                "Permanent",
                "Maintained",
            ),
            (
                "AreaBasis",
                "Basis",
            ),
            (),
        ),
    ],
    "occupancy": [
        (
            (
                "IfcSpace",
            ),
            "OregonOccupancy",
            (
                "osscClaimTenantLoad",
                "osscClaimRoomLoad",
                "osscClaimRoomArea",
                "osscClaimWorshipLoad",
                "osscClaimKitchenBusiness",
                "osscClaimLockupLoad",
                "osscClaimEducationCount",
                "osscClaimWorshipEducation",
                "osscClaimDayCareCount",
                "osscClaimDayCareSmall",
                "osscClaimKitchenFactory",
                "osscClaimBeverageModerate",
                "osscClaimBeverageLow",
            ),
            (
                "AuthorityConfirmed",
                "BasisConfirmed",
                "UseConfirmed",
                "AlternateOrException",
                "AlcoholBasisConfirmed",
            ),
            (
                "Claim",
                "Basis",
            ),
            (
                "OccupantLoad",
                "Headcount",
                "AlcoholBp",
            ),
        ),
    ],
    "egressProjection": [
        (
            (
                "IfcSpace",
            ),
            "OregonEgressProjection",
            (
                "ofcProjectionPost",
                "ofcProjectionBetween",
                "ofcProjectionHorizontal",
                "ofcProjectionRail",
            ),
            (
                "NewConstruction",
                "ResidentialException",
                "AuthorityConfirmed",
                "BasisConfirmed",
                "AlternateOrException",
            ),
            (
                "Configuration",
                "Basis",
            ),
            (),
        ),
    ],
    "simpleEnergy": [
        (
            (
                "IfcBuilding",
            ),
            "OregonSimpleEnergy",
            (
                "simpleEnvelopeStories",
                "simpleEnvelopeGross",
                "simpleEnvelopeCurb",
                "simpleEnvelopeWindow",
                "simpleEnvelopeSky",
                "simpleHvacStories",
                "simpleHvacGross",
                "simpleLightingGross",
                "simpleLightingUse",
            ),
            (
                "ChecklistConfirmed",
                "ProjectConfirmed",
                "AlternateOrException",
                "TradeOff",
                "AreaBasisConfirmed",
                "CurbsPresent",
            ),
            (
                "Method",
                "UseClass",
            ),
            (
                "FloorMilliFt2",
                "UseMilliFt2",
                "MinimumCurbMilliR",
                "VerticalMm2",
                "WallMm2",
                "SkylightMm2",
                "RoofMm2",
            ),
        ),
    ],
    "simpleHvac": [
        (
            (
                "IfcUnitaryEquipment",
            ),
            "OregonSimpleHvac",
            (
                "simpleSystemZone",
                "simpleSystemThermostat",
                "simpleSystemHumidity",
                "simpleSystemSetback",
                "simpleSystemOptimum",
                "simpleSystemBalance",
                "simpleSystemInterlock",
                "simpleSystemSupplemental",
                "simpleSystemOutdoor",
            ),
            (
                "MethodConfirmed",
                "AlternateOrException",
                "ManualChangeover",
                "DualSetpoint",
                "HumidityReheat",
                "HotGasOnly",
                "EntirelyRecoveredOnSite",
                "IntermittentNonresidential",
                "OffHoursVerified",
                "OptimumStart",
                "Ducted",
                "BalancingSpecified",
                "SeparateHeatCool",
                "ThermostatsInterlocked",
                "InternalResistancePump",
                "SupplementalLockout",
                "LastStageOnly",
                "ExclusiveCutoff",
            ),
            (
                "PumpControl",
            ),
            (
                "PeakCapacityBtuH",
                "OutdoorCutoffMilliF",
            ),
        ),
    ],
    "simpleLighting": [
        (
            (
                "IfcBuilding",
            ),
            "OregonSimpleLighting",
            (
                "worksheetLightInterior",
            ),
            (
                "NewBuilding",
                "MethodConfirmed",
                "AlternateOrException",
            ),
            (
                "UseClass",
            ),
            (),
        ),
    ],
    "roomLighting": [
        (
            (
                "IfcSpace",
            ),
            "OregonRoomLighting",
            (
                "roomLightOfficeShutoff",
                "roomLightOfficeManual",
                "roomLightOfficeSensor",
                "roomLightOfficeTravel",
                "roomLightOfficeGarage",
                "roomLightRetailShutoff",
                "roomLightRetailSales",
                "roomLightRetailSensor",
                "roomLightRetailDaylight",
                "roomLightRetailTravel",
                "roomLightRetailGarage",
                "roomLightSchoolShutoff",
                "roomLightSchoolSensor",
                "roomLightSchoolTravel",
                "roomLightSchoolGarage",
            ),
            (
                "NewBuilding",
                "MethodConfirmed",
                "AlternateOrException",
                "AutomaticSpaceOff",
                "ManualOff",
                "BuildingVacancyOff",
                "SingleDeviceConfirmed",
                "SalesAutomatic",
                "OtherLightingOff",
                "Toplighting",
                "ContinuousDimming",
            ),
            (
                "UseClass",
                "Room",
                "SensorMode",
            ),
            (
                "ReductionBps",
                "DelaySeconds",
            ),
        ),
    ],
    "exteriorLighting": [
        (
            (
                "IfcSpace",
            ),
            "OregonExteriorLighting",
            (
                "exteriorLightPower",
                "exteriorLightDaylight",
                "exteriorLightNonoperating",
                "exteriorLightParkingMotion",
            ),
            (
                "NewBuilding",
                "MethodConfirmed",
                "EntireZoneConfirmed",
                "SingleExteriorUseConfirmed",
                "SeparateFromInteriorConfirmed",
                "AreaBasisConfirmed",
                "AlternateOrException",
                "BaseAllowanceClaimed",
                "UniformControlsConfirmed",
                "DaylightShutoff",
                "NonoperatingShutoff",
                "NonoperatingReductionControl",
                "OccupancyControl",
            ),
            (
                "AreaType",
            ),
            (
                "NonoperatingInputMilliW",
                "InactiveInputMilliW",
                "TimeoutSeconds",
            ),
        ),
    ],
    "dryerLouver": [
        (
            (
                "IfcAirTerminal",
            ),
            "OregonDryerLouver",
            (
                "dryerLouverPlacement",
                "dryerLouverFins",
                "dryerLouverDamper",
                "dryerLouverSeparation",
                "dryerLouverCleaning",
                "dryerLouverScreening",
            ),
            (
                "PortlandConfirmed",
                "DeterminationConfirmed",
                "ClothesDryer",
                "LouverAlternative",
                "AppealOrAlternate",
                "ExteriorFaceAligned",
                "BackdraftDamper",
                "AdjacentVents",
                "SeparationContinuous",
                "SeparationMaterialMatches",
                "SeparationGaugeMatches",
                "CleaningAccessible",
                "CleanoutLocationShown",
                "CleanoutMethodShown",
                "OtherScreening",
            ),
            (),
            (
                "FinSpacingUm",
                "FinAngleMilliDeg",
            ),
        ),
    ],
    "stallHead": [
        (
            (
                "IfcSpace",
            ),
            "OregonStallHead",
            (
                "stallHeadProjection",
                "stallHeadClearance",
                "stallHeadMaterial",
                "stallHeadVan",
                "stallHeadCirculation",
                "stallHeadImpact",
            ),
            (
                "PortlandConfirmed",
                "DeterminationConfirmed",
                "GarageStall",
                "AtHead",
                "WallMounted",
                "AppealOrAlternate",
                "TypeOneOrTwo",
                "Noncombustible",
                "SprinklerProtectionConfirmed",
                "VanSpaceOrAisle",
                "PedestrianConflict",
                "DriveLaneConflict",
                "ManeuveringConflict",
                "ImpactProtectionApproved",
            ),
            (),
            (),
        ),
    ],
    "serviceBarrier": [
        (
            (
                "IfcWall",
            ),
            "OregonServiceBarrier",
            (
                "serviceBarrierRating",
                "serviceBarrierContinuity",
            ),
            (
                "PortlandConfirmed",
                "DeterminationConfirmed",
                "MultipleServices",
                "FireWallRequired",
                "OtherApproval",
                "OsscEditionConfirmed",
                "RatingConfirmed",
                "FireBarrierDetailsVerified",
                "InterfacesConfirmed",
                "Uninterrupted",
            ),
            (
                "Separation",
            ),
            (),
        ),
    ],
    "commercialAAV": [
        (
            (
                "IfcValve",
            ),
            "OregonCommercialAAV",
            (
                "commercialAAVJustification",
                "commercialAAVListing",
                "commercialAAVStandards",
                "commercialAAVInstallation",
            ),
            (
                "PortlandConfirmed",
                "DeterminationConfirmed",
                "ExistingBuilding",
                "NewFixtures",
                "AavAlternative",
                "AppealOrAlternate",
                "StructuralPreclusion",
                "IsolatedLocationPreclusion",
                "AavListed",
                "ListingAgencyApproved",
                "Nsf14Met",
                "Asse1050Met",
                "Asse1051Met",
                "StandardsEditionConfirmed",
                "EnduranceTested",
                "AirTightnessTested",
                "PressureContainmentTested",
                "FrostClosureTested",
                "ServesSump",
                "ServesChemicalWaste",
                "ServesInterceptor",
            ),
            (
                "BuildingClass",
                "WorkScope",
                "ListingAgency",
                "ValveApplication",
            ),
            (),
        ),
    ],
    "homeAAV": [
        (
            (
                "IfcValve",
            ),
            "OregonHomeAAV",
            (
                "homeAAVWorkmanship",
                "homeAAVGrouping",
                "homeAAVRating",
                "homeAAVElevation",
                "homeAAVConnection",
                "homeAAVAccess",
                "homeAAVStack",
                "homeAAVProhibited",
                "homeAAVStandards",
            ),
            (
                "SamChosen",
                "SamConfirmed",
                "AppealOrAlternate",
                "AtMostThreeStoriesAboveGrade",
                "SeparateEgress",
                "Workmanlike",
                "OtherOpscRequirementsMet",
                "ApplicableStandardsMet",
                "ManufacturerInstructionsFollowed",
                "FixtureGroupConfirmed",
                "RatedForVentSize",
                "DevelopedLengthWithinLimit",
                "InspectionAccess",
                "MaintenanceAccess",
                "RemovalAccess",
                "SpaceVentilated",
                "AirCanEnterValve",
                "OutdoorStackVent",
                "ServesSump",
                "ServesChemicalWaste",
                "ListedForApplication",
                "StandardsEditionConfirmed",
                "Nsf14Met",
                "Asse1050Met",
                "Asse1051Met",
            ),
            (
                "DwellingType",
                "WorkScope",
            ),
            (),
        ),
    ],
    "smartStat": [
        (
            (
                "IfcUnitaryEquipment",
            ),
            "OregonSmartStat",
            (
                "thermostat23Smart",
            ),
            (
                "NewConstruction",
                "ProvisionConfirmed",
                "AppealOrAlternate",
                "IndividualUnit",
                "SiBasisConfirmed",
                "EnergyStarCriteria",
                "IntegralOccupancy",
                "Geofence",
                "ApprovedEquivalent",
                "SamChosen",
                "SamConfirmed",
                "VariableSpeedCompressor",
                "InstructionsRequireProgrammable",
                "OfficialApproval",
                "ManufacturerProgrammableInstalled",
            ),
            (),
            (),
        ),
    ],
    "grayMark": [
        (
            (
                "IfcPipeSegment",
            ),
            "OregonGrayMark",
            (
                "grayMarkDurability",
                "grayMarkIdentification",
                "grayMarkInterval",
            ),
            (
                "SamChosen",
                "SamConfirmed",
                "AppealOrAlternate",
                "CommercialOrIndustrial",
                "Permanent",
                "Distinct",
                "Recognizable",
                "PurplePipe",
                "ContinuousPurpleTape",
                "PurplePaint",
                "NonpotableLegend",
                "EquivalentSymbol",
                "RepeatedMarks",
            ),
            (),
            (),
        ),
    ],
    "grayWater": [
        (
            (
                "IfcTank",
            ),
            "OregonGrayWater",
            (
                "grayWaterIsolation",
                "grayWaterListing",
                "grayWaterDischarge",
                "grayWaterInstallation",
                "grayWaterTesting",
                "grayWaterAnchoring",
                "grayWaterAccess",
                "grayWaterSignage",
                "grayWaterOverflow",
                "grayWaterSize",
                "grayWaterConnections",
                "grayWaterMaterial",
                "grayWaterValves",
            ),
            (
                "SamChosen",
                "SamConfirmed",
                "AppealOrAlternate",
                "ApartmentBuilding",
                "ChildcareOrSchool",
                "OtherCollectionOrDistribution",
                "ApprovedSourcesOnly",
                "IncludesToiletOrUrinalWaste",
                "IncludesKitchenOrDishwasherWaste",
                "IncludesOtherContaminatedWaste",
                "DirectPotableConnection",
                "OtherOpscRequirementsMet",
                "ListedNsf350",
                "ListedZ1324",
                "ListedCsaB128",
                "ListedAnsiProgram",
                "StandardsEditionConfirmed",
                "StandardSystemComponents",
                "ComponentsOpscOrAnsiListed",
                "DischargesOutsideStructure",
                "DeqApproved",
                "ComponentsManufacturerIdentified",
                "InstallationMatchesManufacturer",
                "InstallationMatchesListing",
                "FlowTestPerformed",
                "LinesAndComponentsWatertight",
                "TankInstalledPerInstructions",
                "TankInstalledPerListing",
                "TankAnchoredAgainstOverturning",
                "TankFilledToOverflowForInspection",
                "TankSeamsAndJointsExposed",
                "TankWatertightDuringInspection",
                "TankVentedPerChapter9",
                "LockingGasketedAccess",
                "ApprovedEquivalentAccess",
                "AccessAllowsInspectionAndCleaning",
                "RatedCapacityMarked",
                "NonpotableSignMarked",
                "HasOverflowDrain",
                "OverflowGravityDrain",
                "BackwaterValveProtected",
                "OverflowConnectedToBuildingDrainOrSewer",
                "HasSepticTank",
                "OverflowUpstreamOfSeptic",
                "OverflowHasShutoffValve",
                "VentSizedPerTable7032",
                "UnionsOrEquivalentOnTankPiping",
                "AlternateTankMaterial",
                "TankSolidDurableMaterial",
                "TankCorrosionDecayProtected",
                "TankConstructionWatertight",
                "TankMeetsRecognizedStandards",
                "TankAnsiListed",
                "AllValvesAccessible",
            ),
            (
                "Occupancy",
                "WaterUse",
            ),
            (),
        ),
    ],
    "liftRoof": [
        (
            (
                "IfcSlab",
            ),
            "OregonLiftRoof",
            (
                "liftRoofWidth",
                "liftRoofConstruction",
                "liftRoofRailings",
                "liftRoofIllumination",
            ),
            (
                "RoofPassage",
                "AppealOrAlternate",
                "PerimeterBarrier",
                "Permanent",
                "Unobstructed",
                "Substantial",
                "ConnectsExitToAccess",
                "LeftRailingConforms",
                "RightRailingConforms",
                "AdequatelyIlluminated",
            ),
            (
                "UnitBasis",
            ),
            (
                "PerimeterHeightUm",
            ),
        ),
    ],
    "boilerBank": [
        (
            (
                "IfcBoiler",
            ),
            "OregonBoilerBank",
            (
                "boilerBankPowerSide",
                "boilerBankPowerBank",
                "boilerBankHeatingBank",
                "boilerBankManhole",
            ),
            (
                "ObpvscApplies",
                "ApplicabilityConfirmed",
                "ExceptionsCleared",
                "ManufacturerInstructions",
                "AlternateClearance",
                "InBattery",
                "HasManhole",
            ),
            (
                "BoilerSection",
                "OperatingBtuClass",
                "UnitBasis",
            ),
            (),
        ),
    ],
    "liftRoom": [
        (
            (
                "IfcSpace",
            ),
            "OregonLiftRoom",
            (
                "liftRoomSign",
                "liftRoomMaterials",
                "liftRoomLighting",
                "liftRoomEquipment",
                "liftRoomSecurity",
            ),
            (
                "AppealOrAlternate",
                "WithinMachineRoom",
                "RequiredLegendVerified",
                "OutsideFaceVerified",
                "AssembliesDurable",
                "AssembliesBreakResistant",
                "AccessFloorLightingDistributed",
                "BcdApproval",
            ),
            (),
            (),
        ),
    ],
    "homeLift": [
        (
            (
                "IfcSpace",
            ),
            "OregonHomeLift",
            (
                "homeLiftClearance",
                "homeLiftLighting",
                "homeLiftLock",
                "homeLiftOutsideAccess",
                "homeLiftReach",
                "homeLiftCeiling",
                "homeLiftInterlock",
            ),
            (
                "AppealOrAlternate",
                "InclinedApplicationVerified",
                "ElectricalClearanceVerified",
                "WorkingSpaceVerified",
                "PermanentElectricLight",
                "AllEquipmentLit",
                "MachineOrControllerInstalled",
                "BcdApproval",
                "OutsideServiceAccess",
                "ServiceWithoutFullEntry",
                "ElectricalContact",
                "PreventsOperationIfOpen",
                "PreventsOperationIfUnlocked",
            ),
            (
                "LiftKind",
            ),
            (),
        ),
    ],
    "dumbwaiter": [
        (
            (
                "IfcDoor",
            ),
            "OregonDumbwaiter",
            (
                "dumbwaiterAccess",
                "dumbwaiterAscent",
                "dumbwaiterLadder",
                "dumbwaiterStairs",
            ),
            (
                "AppealOrAlternate",
                "DumbwaiterMachinery",
                "MachineRoomOrOverheadSpace",
                "ExternalPersonnelAccess",
                "MachineryInHoistway",
                "StairPermanent",
                "LadderPermanent",
                "LadderFixed",
                "OregonOshaDesignVerified",
                "OregonOshaInstallationVerified",
                "StairsConform",
            ),
            (
                "UnitBasis",
            ),
            (),
        ),
    ],
    "liftRecall": [
        (
            (
                "IfcSpace",
            ),
            "OregonLiftRecall",
            (
                "liftRecallLocation",
                "liftRecallDetector",
                "liftRecallInstallation",
                "liftRecallOutdoorOperation",
            ),
            (
                "AppealOrAlternate",
                "NonNbcc",
                "Associated",
                "DirectlyOutside",
                "DrivingMachineOrController",
                "SmokeUnsuitable",
                "Nfpa72Verified",
                "OutdoorOperationVerified",
            ),
            (),
            (),
        ),
    ],
    "recallControl": [
        (
            (
                "IfcTransportElement",
            ),
            "OregonRecallControl",
            (
                "recallControlOmission",
                "recallControlPlacement",
                "recallControlSeparate",
                "recallControlAnnunciator",
            ),
            (
                "AppealOrAlternate",
                "PhaseOneRecall",
                "OmissionClaimed",
                "BuildingAlarmPanel",
                "DefaultsOnDeviceFault",
                "DefaultsOnCircuitFault",
                "RestrictedSpacesSurveyed",
                "BcdApproval",
                "SeparateClaimed",
                "ExistingBuilding",
                "ExistingAlarmSystem",
                "SupervisionUnavailable",
                "RecallOnlyDevices",
                "ReadilyVisible",
                "ReadilyAudible",
            ),
            (),
            (),
        ),
    ],
    "vesselInstall": [
        (
            (
                "IfcTank",
            ),
            "OregonVesselInstall",
            (
                "vesselInstallClearance",
                "vesselInstallPlates",
                "vesselInstallWeights",
                "vesselInstallExpansion",
                "vesselInstallVibration",
                "vesselInstallInstallation",
            ),
            (
                "AppealOrAlternate",
                "PressureVessel",
                "InstallationWork",
                "InsulationAdded",
                "OperationClearance",
                "MaintenanceClearance",
                "InternalInspectionClearance",
                "ExternalInspectionClearance",
                "PipeWeightConsidered",
                "ContentsWeightConsidered",
                "TemperatureExpansionConsidered",
                "PressureExpansionConsidered",
                "WindConsidered",
                "SeismicConsidered",
                "VibrationConsidered",
                "ObpvscInstallationConforms",
            ),
            (),
            (),
        ),
    ],
    "pressureHistory": [
        (
            (
                "IfcTank",
                "IfcBoiler",
            ),
            "OregonPressureHistory",
            (
                "pressureHistoryScrap",
                "pressureHistoryCycles",
                "pressureHistoryRemote",
                "pressureHistoryAlteration",
                "pressureHistoryRerating",
            ),
            (
                "AppealOrAlternate",
                "Scrapped",
                "CodeMarkDefaced",
                "CodeMarkClearlyMarked",
                "CodeMarkRetained",
                "InspectionPressureBasisConfirmed",
                "FixedCycleDesign",
                "CycleRecordsKept",
                "InspectorVerifiedCycleRecords",
                "RemoteVisualUsed",
                "OwnerAgreed",
                "InspectorAcceptedProcess",
                "JurisdictionAcceptanceRequired",
                "JurisdictionAcceptedProcess",
                "InspectorAcceptedEquipmentResults",
                "TreatedAsAlteration",
                "NbicPart3Section34Verified",
            ),
            (),
            (),
        ),
    ],
    "inspectionCycle": [
        (
            (
                "IfcBoiler",
            ),
            "OregonInspectionCycle",
            (
                "inspectionCyclePowerInternal",
                "inspectionCyclePowerExternal",
                "inspectionCycleCastExternal",
                "inspectionCycleSteamInternal",
                "inspectionCycleSteamExternal",
                "inspectionCycleWaterInternal",
                "inspectionCycleWaterExternal",
            ),
            (
                "ClassificationConfirmed",
                "AnniversaryBasisConfirmed",
                "PeriodicRequired",
                "ServiceInterrupted",
                "InternalAnchorConfirmed",
                "ExternalAnchorConfirmed",
                "SpecialPermission",
                "AdditionalOrders",
                "InternalExtension",
                "InternalPairAccepted",
                "ExternalPairAccepted",
                "Power",
                "CastIron",
                "LowSteam",
                "HotWaterHeatingOrSupply",
                "InternalAccessible",
                "ExternalUnderPressure",
                "ExternalNormalOperation",
            ),
            (),
            (),
        ),
        (
            (
                "IfcTank",
            ),
            "OregonInspectionCycle",
            (
                "inspectionCycleAmmoniaExternal",
                "inspectionCycleAirInternal",
                "inspectionCycleAirExternal",
                "inspectionCycleBeverageInternal",
                "inspectionCycleBeverageExternal",
                "inspectionCycleExposedInternal",
                "inspectionCycleExposedExternal",
                "inspectionCycleResidualExternal",
                "inspectionCycleHazardInternal",
                "inspectionCycleHazardExternal",
                "inspectionCycleAssemblyInternal",
                "inspectionCycleAssemblyExternal",
            ),
            (
                "ClassificationConfirmed",
                "AnniversaryBasisConfirmed",
                "PeriodicRequired",
                "ServiceInterrupted",
                "InternalAnchorConfirmed",
                "ExternalAnchorConfirmed",
                "SpecialPermission",
                "AdditionalOrders",
                "InternalWaiver",
                "InternalPairAccepted",
                "ExternalPairAccepted",
                "FertilizerAmmonia",
                "FixedAirOnly",
                "BeverageCo2OrHydropneumatic",
                "BeverageServiceTank",
                "PortableBeverageTank",
                "Unfired",
                "PublicAssembly",
                "InternalCorrosion",
                "Erosion",
                "SeriousShortExposureRisk",
            ),
            (),
            (
                "VolumeMilliFt3",
                "OperatingMilliPsig",
            ),
        ),
    ],
    "pipeWork": [
        (
            (
                "IfcPipeSegment",
            ),
            "OregonPipeWork",
            (
                "pipeWorkTiming",
                "pipeWorkMaterial",
                "pipeWorkWelding",
                "pipeWorkBrazing",
                "pipeWorkSupport",
                "pipeWorkTests",
                "pipeWorkProgram",
                "pipeWorkProgramReview",
                "pipeWorkRepairMaterials",
                "pipeWorkNotice",
                "pipeWorkProposedReview",
                "pipeWorkCompletedInspection",
            ),
            (
                "PressurePiping",
                "NonboilerExternal",
                "SpecialPermission",
                "ScopeResolutionConfirmed",
                "OneOrTwoFamily",
                "ComfortOnly",
                "RefrigerantOtherThanA1B1",
                "MechanicalJoint",
                "CategoryMConfirmed",
                "ProcessBoundaryConfirmed",
                "ProcessInspectionScopeConfirmed",
                "SupportScopeConfirmed",
                "Welded",
                "Brazed",
                "OwnerEmployees",
                "OwnerRepairException",
                "QualifiedInspector",
                "MaterialVerified",
                "WeldingVerified",
                "BrazingVerified",
                "SupportVerified",
                "WeldTestsOrdered",
                "WeldTestsVerified",
            ),
            (
                "PipingCode",
            ),
            (
                "NominalMilliInch",
            ),
        ),
    ],
    "ductlessDisconnect": [
        (
            (
                "IfcUnitaryEquipment",
            ),
            "OregonDuctlessDisconnect",
            (
                "ductlessDisconnectPower",
                "ductlessDisconnectControl",
                "ductlessDisconnectLocation",
                "ductlessDisconnectLocking",
                "ductlessDisconnectEligibility",
            ),
            (
                "ZonalDuctless",
                "ExceptionClaimed",
                "DesignConfirmed",
            ),
            (),
            (),
        ),
    ],
    "panelProtection": [
        (
            (
                "IfcElectricDistributionBoard",
            ),
            "OregonPanelProtection",
            (
                "panelProtectionIndividualLocation",
                "panelProtectionIndividualRating",
                "panelProtectionServiceEligibility",
                "panelProtectionSecondBus",
                "panelProtectionDualSupply",
                "panelProtectionDualRating",
                "panelProtectionDeviceCount",
                "panelProtectionExistingResidential",
            ),
            (
                "ApplicableDateConfirmed",
                "Panelboard",
                "IndividualProtection",
                "ServiceEquipment",
                "MultipleDisconnects",
                "Complies23071",
                "SuppliesSecondBus",
                "SupplySideProtection",
                "ExistingPanelboard",
                "IndividualResidentialOccupancy",
            ),
            (
                "ApplicableDate",
                "Route",
                "IndividualLocation",
                "MainLocation",
            ),
            (
                "PanelRatingMilliA",
            ),
        ),
    ],
    "outletProduct": [
        (
            (
                "IfcOutlet",
            ),
            "OregonOutletProduct",
            (
                "outletProductDamp",
                "outletProductWet",
                "outletProductIdentification",
                "outletProductTamper",
            ),
            (
                "ApplicableDateConfirmed",
                "Nonlocking",
                "TamperExceptionsCleared",
                "CertifiedTamperResistant",
                "CertifiedWeatherResistant",
                "IdentifiedWeatherResistant",
            ),
            (
                "ApplicableDate",
            ),
            (
                "RatedVolts",
                "RatedAmps",
            ),
        ),
    ],
    "pumpProtection": [
        (
            (
                "IfcPump",
            ),
            "OregonPumpProtection",
            (
                "pumpProtectionAppliance",
                "pumpProtectionReceptacle",
            ),
            (
                "ExceptionClaimed",
                "ClassAProtected",
            ),
            (
                "Phase",
            ),
            (
                "MilliVoltsToGround",
                "MilliAmps",
            ),
        ),
    ],
    "solarShutdown": [
        (
            (
                "IfcSolarDevice",
            ),
            "OregonSolarShutdown",
            (
                "solarShutdownFunction",
                "solarShutdownExisting",
                "solarShutdownPresence",
                "solarShutdownKind",
                "solarShutdownInstructions",
                "solarShutdownAccess",
                "solarShutdownOutdoor",
            ),
            (
                "BuildingCircuits",
                "AdditionConfirmed",
                "FunctionProvided",
                "InitiationRequired",
                "ExistingScopeConfirmed",
                "Dwelling",
            ),
            (
                "Work",
            ),
            (),
        ),
    ],
    "motorProtection": [
        (
            (
                "IfcElectricMotor",
            ),
            "OregonMotorProtection",
            (
                "motorProtectionConverter",
                "motorProtectionPoolDrive",
                "motorProtectionPoolOutlet",
                "motorProtectionLowVoltage",
            ),
            (
                "PoolMotor",
                "VariableSpeed",
                "AdjustableSpeedDrive",
                "DriveRoleConfirmed",
                "OutletConfirmed",
                "OutletProtected",
                "ExceptionClaimed",
                "LowVoltageMotor",
                "MotorListed",
                "GroundingRequired",
                "WithinContactLimit",
                "SupplyListed",
                "SupplyCompliant",
            ),
            (),
            (),
        ),
    ],
    "hazardBond": [
        (
            (
                "IfcCableCarrierSegment",
            ),
            "OregonHazardBond",
            (
                "hazardBondProvided",
                "hazardBondMethod",
            ),
            (
                "ZoneScope",
                "MetalRaceway",
                "ExceptionClaimed",
            ),
            (),
            (),
        ),
    ],
    "conduitSeal": [
        (
            (
                "IfcCableCarrierSegment",
            ),
            "OregonConduitSeal",
            (
                "conduitSealPresence",
                "conduitSealDistance",
                "conduitSealAccess",
                "conduitSealIdentification",
                "conduitSealMigration",
                "conduitSealContinuity",
                "conduitSealThread",
                "conduitSealFittings",
            ),
            (
                "DivisionTwoExit",
                "ExceptionClaimed",
                "MethodPermitted",
                "Continuous",
                "ProhibitedFitting",
                "ReducerClaimed",
            ),
            (
                "Basis",
                "Method",
            ),
            (),
        ),
    ],
    "dryerExhaust": [
        (
            (
                "IfcElectricAppliance",
            ),
            "OregonDryerExhaust",
            (
                "dryerExhaustOutdoors",
                "dryerExhaustOutlet",
                "dryerExhaustDamper",
                "dryerExhaustScreen",
                "dryerExhaustSpacing",
                "dryerExhaustSecured",
                "dryerExhaustDirection",
                "dryerExhaustTape",
                "dryerExhaustProtrusion",
                "dryerExhaustCavity",
                "dryerExhaustSingle",
                "dryerExhaustLength",
                "dryerExhaustConcealment",
                "dryerExhaustBlocking",
                "dryerExhaustMakeup",
                "dryerExhaustCloset",
            ),
            (
                "ConventionalDryer",
                "ExceptionClaimed",
                "TerminatesOutdoors",
                "FullOpeningOutlet",
                "FollowsInstructions",
                "BackdraftDamper",
                "ScreenPresent",
                "Secured",
                "InsertsWithAirflow",
                "SealedWithListedTape",
                "FastenerProtrudes",
                "InCavity",
                "CavityAllowsFit",
                "SingleLength",
                "Concealed",
                "BlockingDevice",
                "MakeupAirProvided",
                "DryerCloset",
            ),
            (
                "Basis",
            ),
            (
                "SupportSpacingUm",
                "ExhaustCfm",
                "ClosetOpeningSqIn",
            ),
        ),
    ],
    "exhaustOpening": [
        (
            (
                "IfcAirTerminal",
            ),
            "OregonExhaustOpening",
            (
                "exhaustOpeningGravity",
                "exhaustOpeningDoor",
                "exhaustOpeningWindow",
                "exhaustOpeningMechanical",
            ),
            (
                "ApplicableOutlet",
                "ExceptionClaimed",
            ),
            (
                "Basis",
            ),
            (),
        ),
    ],
    "cookingExhaust": [
        (
            (
                "IfcElectricAppliance",
            ),
            "OregonCookingExhaust",
            (
                "cookingExhaustProvided",
                "cookingExhaustBroilerHood",
                "cookingExhaustMetal",
                "cookingExhaustThickness",
                "cookingExhaustWidth",
                "cookingExhaustCoverage",
                "cookingExhaustClearance",
                "cookingExhaustDischarge",
                "cookingExhaustSmooth",
                "cookingExhaustAirtight",
                "cookingExhaustBackdraft",
                "cookingExhaustIndependent",
                "cookingExhaustDuctless",
                "cookingExhaustMakeup",
                "cookingExhaustBalance",
                "cookingExhaustMakeupDamper",
            ),
            (
                "DomesticCooking",
                "OtherException",
                "OpenTopBroiler",
                "IntegralListed",
                "IntegralLabeled",
                "MetalHood",
                "DuctedOutdoors",
                "SmoothInterior",
                "AirtightDuct",
                "BackdraftDamper",
                "SeparateDuct",
                "HoodListed",
                "HoodLabeled",
                "InstalledPerInstructions",
                "NaturalWithoutException",
                "ContinuousMechanical",
                "MakeupProvided",
                "ApproximateBalance",
                "QualifyingDamper",
            ),
            (
                "Basis",
            ),
            (
                "ThicknessNm",
                "ContinuousFlow",
                "ExhaustCapacity",
            ),
        ),
    ],
    "ductInstallation": [
        (
            (
                "IfcDuctSegment",
            ),
            "OregonDuctInstallation",
            (
                "ductInstallationFastening",
                "ductInstallationSealing",
                "ductInstallationTape",
                "ductInstallationSpacing",
                "ductInstallationStrap",
                "ductInstallationGauge",
                "ductInstallationWire",
                "ductInstallationFactory",
                "ductInstallationFibrous",
                "ductInstallationWeather",
                "ductInstallationFireblock",
                "ductInstallationEarth",
                "ductInstallationFlood",
                "ductInstallationEnvelope",
                "ductInstallationProtection",
            ),
            (
                "AboveGround",
                "OtherException",
                "Metal",
                "JointsFastened",
                "JointsSealed",
                "MetalTapeUsed",
                "OnlyReplacementConnections",
                "TapeOnlyTransition",
                "SpecialSupportRule",
                "AlternateSupports",
                "StrapGaugeConfirmed",
                "GalvanizedTwelveGauge",
                "ListedFactoryDuct",
                "SupportedPerInstructions",
                "FabricatedGlassDuct",
                "FibrousStandardVerified",
                "Outdoors",
                "WeatherProtected",
                "CoveringThroughFireblock",
                "ApprovedCoverBetween",
                "FloodHazard",
                "FloodCompliance",
                "SupplyOrReturn",
                "LocationVerified",
                "BeyondResidentialScope",
                "MechanicalProtectionVerified",
            ),
            ("Basis",),
            (),
        ),
    ],
    "buriedDuct": [
        (
            (
                "IfcDuctSegment",
            ),
            "OregonBuriedDuct",
            (
                "buriedDuctMaterial",
                "buriedDuctPlasticHeat",
                "buriedDuctCorrosion",
                "buriedDuctInstructions",
                "buriedDuctPlasticClass",
                "buriedDuctPlasticLoading",
                "buriedDuctDrainSlope",
                "buriedDuctDrainAccess",
                "buriedDuctSealed",
                "buriedDuctSecured",
                "buriedDuctTested",
            ),
            (
                "Underground",
                "OtherException",
                "MaterialApproved",
                "PlasticFittings",
                "CorrosionProtectionApproved",
                "FullyEncased",
                "ApprovedProtectiveCoating",
                "InstalledPerInstructions",
                "CellClassVerified",
                "ExternalLoadingVerified",
                "SlopesToDrain",
                "DrainAccessible",
                "SealedBeforeCover",
                "SecuredBeforeCover",
                "TestedBeforeCover",
            ),
            (
                "Material",
                "Basis",
            ),
            (
                "DesignTemperature",
                "ConcreteThicknessUm",
            ),
        ),
    ],
    "cavityAir": [
        (
            (
                "IfcSpace",
            ),
            "OregonCavityAir",
            (
                "cavityAirNewUse",
                "cavityAirGypsumHeat",
                "cavityAirCondensation",
                "cavityAirSupply",
                "cavityAirRated",
                "cavityAirLevels",
                "cavityAirPenetrations",
                "cavityAirBlocking",
                "cavityAirLeakage",
                "cavityAirCrawl",
            ),
            (
                "OtherException",
                "Gypsum",
                "CondensationExposure",
                "RatedAssembly",
                "PenetrationsProtected",
                "FireblockingVerified",
                "SealedFromOtherSpaces",
            ),
            (
                "Service",
                "Work",
                "Basis",
            ),
            (
                "AirTemperature",
            ),
        ),
    ],
    "returnAir": [
        (
            (
                "IfcAirTerminal",
            ),
            "OregonReturnAir",
            (
                "returnAirSizing",
                "returnAirDwelling",
            ),
            (
                "ApplicableOpening",
                "OtherException",
                "ManufacturerSizing",
                "ManualD",
                "ApprovedDesign",
                "ReturnPath",
            ),
            (),
            (),
        ),
    ],
    "combustionAir": [
        (
            (
                "IfcAirTerminal",
            ),
            "OregonCombustionAir",
            (
                "combustionAirElevation",
            ),
            (
                "CombustionOpening",
                "OtherException",
                "FloodHazard",
                "RequiredElevationVerified",
            ),
            (
                "ElevationSource",
            ),
            (),
        ),
    ],
    "ventEnclosure": [
        (
            (
                "IfcDuctSegment",
            ),
            "OregonVentEnclosure",
            (
                "ventEnclosureEnclosed",
                "ventEnclosureContact",
                "ventEnclosureDamage",
            ),
            (
                "VentSystem",
                "OtherException",
                "EnclosedThroughout",
                "ContactPrevented",
                "DamagePrevented",
            ),
            (),
            (),
        ),
    ],
    "oilVent": [
        (
            (
                "IfcUnitaryEquipment",
            ),
            "OregonOilVent",
            (
                "oilVentDevice",
                "oilVentCutoff",
                "oilVentReset",
                "oilVentInstallation",
            ),
            (
                "OilFired",
                "ResidentialFurnace",
                "OtherException",
            ),
            (),
            (),
        ),
    ],
    "poweredEquipment": [
        (
            (
                "IfcElectricGenerator",
            ),
            "OregonPoweredEquipment",
            (
                "poweredEquipmentListed",
                "poweredEquipmentLabeled",
                "poweredEquipmentInstallation",
            ),
            (
                "Permanent",
                "OtherException",
                "EquipmentListed",
                "EquipmentLabeled",
                "InstalledPerInstructions",
            ),
            (),
            (),
        ),
    ],
    "stationaryGenerator": [
        (
            (
                "IfcElectricGenerator",
            ),
            "OregonStationaryGenerator",
            (
                "stationaryGeneratorLocation",
                "stationaryGeneratorListing",
                "stationaryGeneratorInstructions",
                "stationaryGeneratorElectrical",
            ),
            (
                "OtherException",
                "StationaryEngineGenerator",
                "LocationApproved",
                "InstalledPerListing",
                "InstalledPerInstructions",
                "ElectricalVerified",
            ),
            (),
            (),
        ),
    ],
    "kiln": [
        (
            (
                "IfcBuildingElementProxy",
            ),
            "OregonKiln",
            (
                "kilnCanopy",
                "kilnSupports",
                "kilnHeight",
                "kilnArea",
                "kilnDuctArea",
                "kilnVertical",
                "kilnConstruction",
                "kilnShield",
                "kilnDuctSupports",
                "kilnMakeup",
                "kilnMaterial",
                "kilnOutlet",
                "kilnRise",
                "kilnSeparation",
            ),
            (
                "OtherException",
                "Ceramic",
                "Listed",
                "Indoor",
                "BlowerExceptionClaimed",
                "CanopyDirectlyAbove",
                "NoncombustibleSupports",
                "GalvanizedSteel",
                "NearbyBuildingPart",
                "FuelBurning",
                "VerticalToOutside",
                "MatchingConstruction",
                "RainShieldUnrestricted",
                "EachSectionSupported",
            ),
            (
                "Basis",
            ),
            (
                "InteriorVolumeCm3",
                "DuctAreaMm2",
                "MakeupFlowMlS",
                "ExhaustFlowMlS",
                "SheetThicknessNm",
                "OutletSeparationUm",
                "OutletRiseUm",
                "CombustibleGapUm",
            ),
        ),
    ],
    "commonVent": [
        (
            (
                "IfcDuctSegment",
            ),
            "OregonCommonVent",
            (
                "commonVentFloor",
                "commonVentOffset",
                "commonVentPressure",
                "commonVentMixed",
                "commonVentSmaller",
                "commonVentPilot",
                "commonVentEntry",
            ),
            (
                "OtherException",
                "CommonNaturalDraft",
                "AllListedLabeled",
                "Engineered",
                "OpposedInlets",
                "NaturalToPositive",
                "SolidWithOtherFuel",
                "ListedForMix",
                "LabeledForMix",
                "SmallerHighestFeasible",
                "GasLiquidChimney",
                "AutomaticGas",
                "AutomaticPilots",
                "FittingSuitable",
                "FittingAtChimney",
            ),
            (
                "ConnectorOrder",
                "Openings",
            ),
            (
                "GasMinUm",
                "LiquidMaxUm",
            ),
        ),
    ],
    "chimney": [
        (
            (
                "IfcChimney",
            ),
            "OregonChimney",
            (
                "chimneySafety",
                "chimneyExposure",
                "chimneyCondensate",
                "chimneyUpper",
                "chimneyLower",
                "chimneyPassage",
                "chimneyCleanout",
            ),
            (
                "OtherException",
                "ExistingMasonry",
                "CommonOilGas",
                "DraftHoods",
                "SafeForUse",
                "InitiallyUnlined",
                "MultipleExposedSides",
                "AlternateLiningApproved",
                "LinerRequiredByOfficial",
                "ApprovedLinerInstalled",
                "PassageReviewedConforming",
                "NormalHeightAvailable",
                "ChimneyCleanout",
                "CappedTeeAdjacent",
            ),
            (
                "Basis",
            ),
            (
                "EntryHeightUm",
            ),
        ),
    ],
    "hydronic": [
        (
            (
                "IfcPipeSegment",
            ),
            "OregonHydronic",
            (
                "hydronicStaticLoad",
                "hydronicDynamicLoad",
                "hydronicBuoyancy",
                "hydronicLoopStatic",
                "hydronicLoopDynamic",
                "hydronicLoopBuoyancy",
                "hydronicPriorTest",
                "hydronicPour",
            ),
            (
                "OtherException",
                "AdministratorHazard",
                "FloodElevationVerified",
                "StaticResistance",
                "DynamicResistance",
                "BuoyancyResistance",
                "EmbeddedInConcrete",
                "TestBeforePour",
                "TestConforming",
                "FullPourLog",
            ),
            (),
            (
                "OperatingPa",
                "MinimumPa",
                "MaximumPa",
            ),
        ),
    ],
    "oilStorage": [
        (
            (
                "IfcBuilding",
            ),
            "OregonOilStorage",
            (
                "oilStorageQuantity",
            ),
            (
                "OtherException",
                "SpaceOrWaterHeatingOnly",
                "Nfpa31Conforming",
            ),
            (
                "Basis",
            ),
            (),
        ),
    ],
    "oilTank": [
        (
            (
                "IfcTank",
            ),
            "OregonOilTank",
            (
                "oilTankListing",
                "oilTankLabel",
                "oilTankIndoor",
                "oilTankSupports",
                "oilTankStability",
                "oilTankFoundation",
            ),
            (
                "RegulatedTank",
                "OtherException",
                "Listed",
                "Labeled",
                "Ul80Conforming",
                "Rigid",
                "Noncombustible",
                "SettlementPrevented",
                "ShiftingPrevented",
                "FoundationsProtected",
            ),
            (),
            (),
        ),
    ],
    "residentialHeater": [
        (
            (
                "IfcUnitaryEquipment",
            ),
            "OregonResidentialHeater",
            (
                "residentialHeaterFlood",
                "residentialHeaterInstructions",
                "residentialHeaterPlumbing",
                "residentialHeaterAttic",
                "residentialHeaterGas",
                "residentialHeaterElectric",
                "residentialHeaterOil",
                "residentialHeaterSolar",
                "residentialHeaterSolid",
                "residentialHeaterPoolInstructions",
                "residentialHeaterPoolOil",
                "residentialHeaterPoolElectric",
                "residentialHeaterHeatPump",
            ),
            (
                "OtherException",
                "StateBoilerJurisdiction",
                "PortableResidentialSpa",
                "FloodHazard",
                "HeaterFloodCompliant",
                "ControlsFloodCompliant",
                "InstructionsFollowed",
                "PlumbingCompliant",
                "OtherOrscCompliant",
                "AtticCompliant",
                "Chapter24Compliant",
                "Domestic",
                "Ul174",
                "Ul732",
                "Chapter23Compliant",
                "Srcc300",
                "Ul2523",
                "Ul726",
                "Ul1261",
                "Ul1995",
                "Csa236",
            ),
            (
                "Fuel",
            ),
            (),
        ),
    ],
    "solarLoop": [
        (
            (
                "IfcSolarDevice",
            ),
            "OregonSolarLoop",
            (
                "solarLoopRelief",
                "solarLoopIsolation",
                "solarLoopIndirectValve",
                "solarLoopPressure",
                "solarLoopWinter",
                "solarLoopFreezeStandard",
                "solarLoopDrainBack",
                "solarLoopFreezeValve",
            ),
            (
                "OtherException",
                "NonpotableThermal",
                "FluidBearing",
                "ReliefProtected",
                "NoIsolation",
                "ValveStandard",
                "WinterDesignVerified",
                "FreezeProtected",
                "FreezeStandard",
                "DrainBack",
                "DrainBackConforming",
                "FreezeValve",
                "FreezeValveConforming",
            ),
            (),
            (
                "RatingPa",
            ),
        ),
    ],
    "solarReady": [
        (
            (
                "IfcElectricDistributionBoard",
            ),
            "OregonSolarReady",
            (
                "solarReadyPanelSize",
                "solarReadyPanelMetal",
                "solarReadyDistance",
                "solarReadyRaceway",
                "solarReadySize",
                "solarReadyAtticAccess",
                "solarReadyClearance",
                "solarReadyAtticSize",
                "solarReadyAtticMetal",
                "solarReadyInsulation",
                "solarReadyMarking",
                "solarReadyReservation",
                "solarReadyLabel",
            ),
            (
                "QualifyingNewDwelling",
                "RenewableException",
                "LowResourceApproved",
                "InfeasibilityApproved",
                "OtherException",
                "MainService",
                "DualPoleReserved",
                "ReservationLabel",
                "AtticRaceway",
                "BoxMeasurementVerified",
                "PanelMetalBox",
                "PanelMetalCover",
                "AxisVerified",
                "NonflexibleMetal",
                "PullString",
                "ContinuousRun",
                "Accessible",
                "AtticMetalBox",
                "AtticCovered",
                "AtticMarked",
            ),
            (
                "Basis",
            ),
            (
                "OrientedRoofMm2",
                "SeparationUm",
                "TradeSizeUm",
                "VerticalUm",
                "AboveInsulationUm",
            ),
        ),
    ],
    "pvLocation": [
        (
            (
                "IfcSolarDevice",
            ),
            "OregonPvLocation",
            (
                "pvLocationZoning",
                "pvLocationFlood",
                "pvLocationEgress",
                "pvLocationEscape",
                "pvLocationLight",
                "pvLocationVentilation",
                "pvLocationFeatures",
                "pvLocationEquipment",
                "pvLocationMechanical",
                "pvLocationDrainage",
                "pvLocationValleySupports",
                "pvLocationValleyHeight",
            ),
            (
                "RooftopPv",
                "OtherException",
                "ZoningVerified",
                "FloodHazard",
                "FloodCompliant",
                "EgressClear",
                "EscapeClear",
                "LightPreserved",
                "VentilationPreserved",
                "FeaturesFunctional",
                "PlanDistanceVerified",
                "MechanicalVerified",
                "DrainageClear",
                "ValleyPresent",
                "SupportsOrPenetrations",
                "ValleyExtension",
                "ExtensionLimitVerified",
            ),
            (
                "Basis",
            ),
            (
                "NearestSupportUm",
                "VerticalGapUm",
            ),
        ),
    ],
    "pvPath": [
        (
            (
                "IfcSolarDevice",
            ),
            "OregonPvPath",
            (
                "pvPathSides",
                "pvPathSupport",
                "pvPathBottom",
                "pvPathRidge",
                "pvPathTraverse",
                "pvPathIntermediate",
                "pvPathSpacing",
                "pvPathBlocks",
                "pvPathCutouts",
                "pvPathReach",
                "pvPathValley",
                "pvPathDisconnect",
                "pvPathJunction",
                "pvPathCombiner",
                "pvPathGutters",
                "pvPathRaceways",
            ),
            (
                "SolarRoofPlane",
                "OtherException",
                "TownhouseGrouping",
                "NonhabitableAccessory",
                "TwoHourSeparation",
                "DimensionsVerified",
                "CommonAtticVerified",
                "Steep",
                "IntersectingClearPlane",
                "ReducedClaimed",
                "Supported",
                "BottomUsed",
                "HorizontalRidge",
                "CutoutsAdjacent",
                "ValleyPresent",
                "DisconnectClear",
                "JunctionClear",
                "CombinerClear",
                "GuttersClear",
                "RacewayCrossing",
                "FlatRoof",
                "Bridged",
            ),
            (
                "Basis",
            ),
            (
                "SeparationUm",
                "ArrayAreaMm2",
                "LongestUm",
                "ThirdSideUm",
                "RidgeMinimumUm",
                "TraverseUm",
                "IntermediateWidthUm",
                "LongestBlockUm",
                "LargestBlockMm2",
                "FarthestCutoutUm",
                "ValleyDistanceUm",
            ),
        ),
    ],
    "pvRoof": [
        (
            (
                "IfcSolarDevice",
            ),
            "OregonPvRoof",
            (
                "pvRoofModuleListing",
                "pvRoofInverter",
                "pvRoofRack",
                "pvRoofCorrosion",
                "pvRoofSnow",
                "pvRoofExposure",
                "pvRoofFraming",
                "pvRoofStructure",
                "pvRoofCovering",
                "pvRoofLoad",
                "pvRoofHeight",
                "pvRoofInstallation",
                "pvRoofDirect",
                "pvRoofSpacing",
                "pvRoofSeam",
                "pvRoofClampRange",
                "pvRoofClampArea",
                "pvRoofUplift",
                "pvRoofSteel",
                "pvRoofPanelWidth",
                "pvRoofFasteners",
                "pvRoofSheathing",
                "pvRoofLoadCases",
                "pvRoofWind",
                "pvRoofFire",
                "pvRoofPenetrations",
            ),
            (
                "RooftopPv",
                "OtherException",
                "Module1703",
                "Module61730Part1",
                "Module61730Part2",
                "Inverter1741",
                "RackCertified",
                "InstructionsFollowed",
                "ProfessionalDesign",
                "ApprovedFieldEvaluation",
                "OfficialApproval",
                "Exposed",
                "CorrosionApproved",
                "CoveredLoadsVerified",
                "UncoveredLoadsVerified",
                "WindDesignVerified",
                "FireClassVerified",
                "RoofPenetrations",
                "Flashed",
                "Sealed",
                "PrescriptiveExisting",
                "ManufacturedDwelling",
                "LightFrame",
                "FramingReview",
                "CoveringReview",
                "DetailVerified",
                "FramingOrBlocking",
                "StandingSeam",
                "UniformBay",
                "SteelVerified",
                "ScrewsVerified",
                "SheathingVerified",
                "NailingVerified",
            ),
            (
                "Basis",
                "ExposureCategory",
                "Method",
            ),
            (
                "GroundSnowMilliPsf",
                "WeightMilliPsf",
                "HeightUm",
                "AttachmentUm",
                "WindMilliMph",
                "EdgeDistanceUm",
                "AlongUm",
                "AcrossUm",
                "UpliftMilliLb",
                "PanelWidthUm",
            ),
        ),
    ],
    "gasRegulator": [
        (
            ("IfcValve",),
            "OregonGasRegulator",
            (
                "gasRegulatorImpact",
                "gasRegulatorOpening",
                "gasRegulatorHazard",
                "gasRegulatorVentReview",
                "gasRegulatorMaterial",
                "gasRegulatorSize",
                "gasRegulatorOutlet",
                "gasRegulatorIndependent",
                "gasRegulatorLength",
            ),
            (
                "ChapterApplies",
                "FirstStageConfirmed",
                "OtherException",
                "Outdoors",
                "ImpactProtected",
                "VentVerified",
                "MaterialVerified",
                "SizeBasisConfirmed",
                "TerminatesOutside",
                "IndependentRoute",
                "SingleDevice",
                "InstructionsConfirmed",
            ),
            (
                "LpSegment",
                "LpClass",
                "Basis",
                "VentKind",
            ),
            (
                "ConnectionSizeUm",
                "VentSizeUm",
                "RunUm",
                "ListedMaximumUm",
            ),
        ),
    ],
    "gasHold": [
        (
            ("IfcPipeSegment",),
            "OregonGasHold",
            (
                "gasHoldActivation",
                "gasHoldVisual",
                "gasHoldRough",
                "gasHoldFinalStage",
                "gasHoldInstrument",
                "gasHoldIsolation",
                "gasHoldGauge",
                "gasHoldListing",
                "gasHoldPressure",
                "gasHoldDuration",
                "gasHoldDrop",
            ),
            (
                "ChapterApplies",
                "Permanent",
                "LpGas",
                "FirstStageConfirmed",
                "Nfpa58",
                "OtherException",
                "MeterActivated",
                "ApprovalBeforeActivation",
                "VisualVerified",
                "RoughSequence",
                "SizeVerified",
                "MaterialVerified",
                "InstallationVerified",
                "FinalSequence",
                "DeviceVerified",
                "CalibrationVerified",
                "SourceIsolated",
                "MechanicalGauge",
                "ListingVerified",
                "Homogeneous",
                "Welded",
                "PerceptibleDrop",
            ),
            (
                "LpSegment",
                "ScalePsi",
                "Basis",
            ),
            (
                "ServiceMilliInWC",
                "MinimumMilliPsi",
            ),
        ),
    ],
    "gasPipe": [
        (
            ("IfcPipeSegment",),
            "OregonGasPipe",
            (
                "gasPipeBonding",
                "gasPipeMarking",
                "gasPipeStandards",
                "gasPipeSizing",
                "gasPipeSealant",
                "gasPipeSealProperties",
                "gasPipeConcealed",
                "gasPipeZinc",
                "gasPipeCorrosion",
                "gasPipePlasticLocation",
                "gasPipeFootprint",
                "gasPipePressure",
                "gasPipeSupports",
                "gasPipeVibration",
            ),
            (
                "ChapterApplies",
                "FirstStageConfirmed",
                "OtherException",
                "BondingVerified",
                "MarkingException",
                "ManufacturerMarked",
                "StandardsVerified",
                "CodeSizing",
                "ListedSystem",
                "SizingInstructions",
                "ApprovedSizing",
                "Threaded",
                "SealantUsed",
                "Nonhardening",
                "ChemicalResistance",
                "Compatible",
                "ConcealedFitting",
                "ListedLC1",
                "ListedLC4",
                "Underground",
                "Corrosive",
                "ZincOnly",
                "ResistantMaterial",
                "FactoryInsulation",
                "JointCoating",
                "Cathodic",
                "ApprovedProgram",
                "Monitored",
                "Maintained",
                "PlasticException",
                "Outdoors",
                "SupportsSuitable",
                "SupportStrength",
                "SupportQuality",
                "VibrationControlled",
            ),
            (
                "Fuel",
                "LpSegment",
                "FittingKind",
                "JointMethod",
                "Basis",
            ),
            (
                "OperatingMilliPsi",
                "OperatingPa",
            ),
        ),
    ],
    "garageAppliance": [
        (
            (
                "IfcUnitaryEquipment",
                "IfcBoiler",
            ),
            "OregonGarageAppliance",
            (
                "garageApplianceAnchorage",
                "garageApplianceMechanicalIgnition",
                "garageApplianceBarrier",
                "garageApplianceDesignedVentilation",
                "garageApplianceListing",
                "garageApplianceTrussDesign",
                "garageApplianceTrussCapacity",
                "garageApplianceWood",
                "garageApplianceDesignedAir",
                "garageApplianceGasIgnition",
                "garageApplianceClearance",
            ),
            (
                "MechanicalApplies",
                "GasApplies",
                "StateBoilerJurisdiction",
                "HeatingAppliance",
                "OtherException",
                "InsideOrMounted",
                "FixedDesign",
                "AnchorageApproved",
                "HasIgnition",
                "VaporCapable",
                "MechanicalException",
                "GasException",
                "SubjectToDamage",
                "ApprovedBarrier",
                "ImpactProtected",
                "VentilationAlternative",
                "VentilationApproved",
                "VentilationAdequate",
                "ListedForUse",
                "LabeledForUse",
                "AlternativeApproved",
                "EvaluationApproved",
                "TrussAltered",
                "DesignApproved",
                "AddedLoad",
                "CapacityVerified",
                "WoodCut",
                "ManufacturerAllows",
                "AlterationDesigned",
                "DesignedAirSystem",
                "MethodApproved",
                "CombustionAdequate",
                "VentilationAdequateGas",
                "DilutionAdequate",
            ),
            (
                "Location",
                "Basis",
            ),
            (
            ),
        ),
    ],
    "gasMakeup": [
        (
            (
                "IfcFan",
            ),
            "OregonGasMakeup",
            (
                "gasMakeupInterference",
                "gasMakeupDestination",
                "gasMakeupQuantity",
                "gasMakeupDuct",
            ),
            (
                "GasApplies",
                "OtherException",
                "Interferes",
                "MakeupProvided",
                "ServesArea",
                "QualifyingCombustion",
                "IndividualVerified",
                "RoundDuct",
            ),
            (
                "Basis",
            ),
            (
                "ExhaustFlow",
                "SupplyFlow",
            ),
        ),
    ],
    "floodService": [
        (
            (
                "IfcBoiler",
                "IfcUnitaryEquipment",
                "IfcElectricDistributionBoard",
                "IfcDuctSegment",
                "IfcSanitaryTerminal",
                "IfcTank",
            ),
            "OregonFloodService",
            (
                "floodServiceElevation",
                "floodServiceMount",
                "floodServicePenetration",
                "floodServiceWater",
                "floodServiceLoads",
                "floodServiceGasElevation",
                "floodServiceTank",
                "floodServiceCoastalTank",
                "floodServicePlatform",
            ),
            (
                "WorkCovered",
                "OtherException",
                "FloodHazard",
                "RequiredElevationVerified",
                "MountedOnBreakaway",
                "PenetratesBreakaway",
                "ProtectedAlternative",
                "WaterEntryPrevented",
                "WaterAccumulationPrevented",
                "HydrostaticResistance",
                "HydrodynamicResistance",
                "BuoyancyResistance",
                "GasApplies",
                "GasException",
                "RegulatedTank",
                "AboveGround",
                "OnPlatform",
                "Cantilevered",
                "KneeBraced",
                "CompliantFoundation",
                "FloatAnchorage",
                "CollapseAnchorage",
                "LateralAnchorage",
            ),
            (
                "ElevationSource",
            ),
            (),
        ),
    ],
    "outdoorSupport": [
        (
            ("IfcCondenser", "IfcUnitaryEquipment", "IfcChiller"),
            "OregonOutdoorSupport",
            ("homeOutdoorSupport", "homeOutdoorAttachment"),
            (
                "Outdoors",
                "GroundSupported",
                "IndependentOfStructure",
                "SupportProvided",
                "InstructionsConfirmed",
                "AttachmentRequired",
                "AttachmentMatches",
            ),
            (),
            (),
        ),
    ],
    "heatPumpDrain": [
        (
            ("IfcUnitaryEquipment",),
            "OregonHeatPumpDrain",
            (
                "hpwhInstructions",
                "hpwhDisposal",
                "hpwhFreeze",
                "hpwhOutlet",
                "hpwhCold",
            ),
            (
                "HeatPumpWaterHeater",
                "InstructionsFollowed",
                "DestinationApproved",
                "ExposedRunTraced",
                "TerminatesOutdoors",
                "OutletTraced",
                "TracedFromInteriorFace",
                "ColdClause",
                "ColdClauseMet",
            ),
            ("Destination", "Route"),
            ("Design99MilliK",),
        ),
    ],
    "accessibleShower": [
        (
            ("IfcSanitaryTerminal",),
            "OregonAccessibleShower",
            (
                "adaTransferSize",
                "adaTransferEntry",
                "adaTransferClearance",
                "adaRollInSize",
                "adaRollInEntry",
                "adaRollInClearance",
                "adaAlternateSize",
                "adaAlternateEntry",
                "adaShowerBars",
                "adaSeatHeight",
                "adaSeatPosition",
                "adaSeatRectangle",
                "adaSeatLShape",
                "adaSeatStrength",
                "adaShowerSeat",
                "adaShowerOperation",
                "adaTransferControls",
                "adaRollInControls",
                "adaAlternateControls",
                "adaShowerSpray",
                "adaShowerWater",
                "adaShowerThreshold",
                "adaShowerEnclosure",
            ),
            (
                "AccessibleRequired",
                "ExceptionOrAlternate",
                "CenterpointsConfirmed",
                "EntryOnFace",
                "EntryAtEnd",
                "ClearanceAdjacent",
                "FromControlWall",
                "LavatoryOverlap",
                "Bars609",
                "BarLayoutVerified",
                "MobilityGuestRoom",
                "SeatWallCorrect",
                "SeatOriginCorrect",
                "SeatLoadBasisConfirmed",
                "SeatVerticalStressWithinLimit",
                "SeatHorizontalStressWithinLimit",
                "Seat610",
                "Controls3094",
                "ControlsSurveyed",
                "ControlsTowardEntry",
                "ControlsAboveBar",
                "FixedHeadException",
                "MedicalCare",
                "LongTermCare",
                "TransientGuestRoom",
                "ResidentialDwelling",
                "SlabException",
                "ExistingFacility",
                "ReinforcementDisturbed",
                "EnclosurePresent",
                "AsBuilt",
                "FixedAndHandheld",
                "NonPositiveShutoff",
                "AdjustableVerticalBar",
                "BarUseClear",
                "RollIn303",
                "ControlsUnobstructed",
                "TransferUnobstructed",
            ),
            (
                "UnitBasis",
                "ShowerType",
                "SeatShape",
                "SeatType",
                "ThresholdProfile",
                "ControlWall",
            ),
            (
                "AcrossUm",
                "InwardUm",
                "EntryUm",
                "ClearanceAcrossUm",
                "ClearanceInwardUm",
                "FixedHeadHeightUm",
                "SeatHeightUm",
                "SeatEntryGapUm",
                "SeatRearUm",
                "SeatFrontUm",
                "SeatSideUm",
                "ReturnRearUm",
                "ReturnFrontUm",
                "ReturnEndUm",
                "HoseUm",
                "WaterMilliDegrees",
                "ThresholdUm",
                "ControlLowestUm",
                "ControlHighestUm",
                "ControlOffsetUm",
            ),
        ),
    ],
    "accessibleUrinal": [
        (
            ("IfcSanitaryTerminal",),
            "OregonAccessibleUrinal",
            (
                "adaUrinalHeight",
                "adaUrinalDepth",
                "adaUrinalFloor",
                "adaUrinalControls",
            ),
            (
                "AccessibleUrinal",
                "ExceptionOrAlternate",
                "RimToBackConfirmed",
                "ForwardApproach",
                "AdjoinsRouteOrSpace",
                "SurfaceComplies302",
                "NoLevelChanges",
                "SlopeWithin1To48",
                "UsesKneeToeClearance",
                "InAlcove",
                "FlushClearFloorProvided",
                "FlushReachObstructed",
                "OneHandOperable",
                "NoTightGrasping",
            ),
            ("UnitBasis", "UrinalType", "FlushControlType", "ForceUnit"),
            (
                "RimHeightUm",
                "FixtureDepthUm",
                "AlcoveDepthUm",
                "ClearFloorWidthUm",
                "ClearFloorLengthUm",
                "FlushControlHeightUm",
                "FlushForce",
            ),
        ),
    ],
    "accessibleBasin": [
        (
            ("IfcSanitaryTerminal",),
            "OregonAccessibleBasin",
            (
                "adaBasinFloor",
                "adaBasinAlcove",
                "adaBasinKnee",
                "adaBasinToe",
                "adaBasinCabinet",
                "adaBasinHeight",
                "adaBasinFaucet",
                "adaBasinMetering",
                "adaBasinPipes",
            ),
            (
                "AccessibleRequired",
                "NewConstruction",
                "PrivateOfficeOnly",
                "DwellingUnit",
                "CooktopInSpace",
                "SurfaceConfirmed",
                "LevelConfirmed",
                "RouteAdjoins",
                "ConfinedThreeSides",
                "MultiBowl",
                "DesignatedBowl",
                "CabinetryBelow",
                "CabinetryCleared",
                "TaperConfirmed",
                "RemovableWithoutFixture",
                "FloorExtends",
                "WallsFinished",
                "Adjustable",
                "RoughInAtLimit",
                "OneHandOperable",
                "GraspFree",
                "TouchFreeConfirmed",
                "Metering",
                "SurfacesSmooth",
            ),
            (
                "UserGroup",
                "FixtureKind",
                "UnitBasis",
                "Approach",
                "FaucetOperation",
                "ForceUnit",
                "SupplyProtection",
                "DrainProtection",
            ),
            (
                "FloorWidthUm",
                "FloorLengthUm",
                "AlcoveDepthUm",
                "AlcoveWidthUm",
                "KneeDepthAtNineUm",
                "KneeDepthAtTwentySevenUm",
                "KneeWidthUm",
                "ToeDepthUm",
                "ToeHeightUm",
                "ToeWidthUm",
                "RimHeightUm",
                "AdjustableLowUm",
                "AdjustableHighUm",
                "ActivationForce",
                "OpenMs",
            ),
        ),
    ],
    "accessibleToilet": [
        (
            ("IfcSanitaryTerminal",),
            "OregonAccessibleToilet",
            (
                "adaToiletLocation",
                "adaToiletClearance",
                "adaToiletOverlap",
                "adaToiletSeat",
                "adaToiletSideBar",
                "adaToiletRearBar",
                "adaToiletFlush",
                "adaToiletDispenser",
            ),
            (
                "AdultWheelchair",
                "ExceptionOrAlternate",
                "RearAndSideWalls",
                "SideApproach",
                "OverlapAllowed",
                "SprungSeat",
                "SideBarProvided",
                "SideBar609",
                "RearBarProvided",
                "RearBar609",
                "FlushOpenSide",
                "Flush309",
                "DispenserProvided",
                "Dispenser3094",
                "OutletClearOfBars",
                "ContinuousUncontrolledFlow",
            ),
            ("UnitBasis", "FlushMode"),
            (
                "CenterlineUm",
                "ClearanceWidthUm",
                "ClearanceDepthUm",
                "SeatTopUm",
                "SideBarStartUm",
                "SideBarLengthUm",
                "RearWallSideUm",
                "RearOpenSideUm",
                "DispenserOffsetUm",
                "OutletHeightUm",
            ),
        ),
    ],
    "fixtureEfficiency": [
        (
            ("IfcSanitaryTerminal",),
            "OregonFixtureEfficiency",
            ("lavatoryRate26", "urinalVolume26", "kitchenRate26"),
            (
                "NewBuilding",
                "Ors447145Exception",
                "OtherException",
                "Metering",
                "TemporaryBoost",
                "NonwaterUrinal",
                "WatersenseUrinal",
            ),
            (
                "Fixture",
                "UseClass",
                "OccupancyClass",
                "UnitBasis",
                "FlowUnit",
                "PressureUnit",
                "FlushUnit",
            ),
            ("FlowRate", "RatedPressure", "FlushVolume"),
        ),
    ],
    "insulation": [
        (
            ("IfcBuilding",),
            "OregonInsulation",
            (
                "insulationAttic26",
                "insulationDepth26",
                "insulationVent26",
                "insulationRecess26",
                "insulationBaffle26",
                "insulationBuried26",
                "insulationHatch26",
                "insulationDam26",
                "insulationDoor26",
                "insulationProduct26",
                "insulationBatt26",
                "insulationExposure26",
                "insulationAccess26",
                "insulationVapor26",
                "insulationCover26",
                "insulationStair26",
            ),
            (
                "Prescriptive",
                "ListingMatched",
                "InstructionsFollowed",
                "BattsInstalled",
                "WarmContactPracticable",
                "WarmFaceFlush",
                "ExteriorExposed",
                "PhysicalProtection",
                "SolarProtection",
                "EquipmentAccessRequired",
                "DamageAvoided",
                "CompressionAvoided",
                "VaporReviewApplies",
                "VaporInstallationVerified",
                "CrawlSpace",
                "InsulationInstalled",
                "GroundCoverPresent",
                "CoverInstallationVerified",
                "AppliedFromAbove",
                "VentedAttic",
                "VerifiableApplication",
                "FiberCeiling",
                "MarkersAffixed",
                "MarkersFaceAccess",
                "ThicknessMarked",
                "SprayFoam",
                "FoamThicknessCertified",
                "FoamRCertified",
                "UnlistedVent",
                "SleevePermanent",
                "SleeveNoncombustible",
                "RecessedInEnvelope",
                "IcLabeled",
                "HousingUnpenetrated",
                "AnnularSealed",
                "LeakageLabeled",
                "TestVerified",
                "BoxSealed",
                "AtticVents",
                "BafflesRigid",
                "BafflesDeflect",
                "VentsClear",
                "BelowGradeExterior",
                "WetRated",
                "FullHeight",
                "ElementProtected",
                "TopDrains",
                "AccessHatch",
                "CeilingVerified",
                "HatchHorizontal",
                "HatchWeatherStripped",
                "LooseFill",
                "DamInstalled",
                "DamPermanent",
                "VerticalDoor",
                "DoorVerified",
                "PullDownStair",
                "StairWeatherStripped",
            ),
            (
                "LengthUnit",
                "AreaUnit",
                "FlowUnit",
                "ThermalUnit",
                "FixtureRoute",
                "BoxMaterial",
            ),
            (
                "SlopeMilli",
                "HeadroomMilli",
                "AtticAreaMilli",
                "MarkerCount",
                "NumeralMilli",
                "VentGapMilli",
                "LeakageMilli",
                "BoxMilli",
                "HatchMilliR",
                "CeilingMilliR",
                "DoorMilliU",
                "RequiredDoorMilliU",
                "StairMilliU",
                "StairMilliR",
                "StairAreaMilli",
            ),
        ),
    ],
    "envelopeOpenings": [
        (
            ("IfcBuilding",),
            "OregonEnvelopeOpenings",
            (
                "envelopeLabel26",
                "envelopeSolarium26",
                "envelopeAlteration26",
                "envelopeHeaders26",
                "envelopeBelowGrade26",
                "envelopeCeiling26",
                "envelopePerimeter26",
                "envelopeHydronic26",
            ),
            (
                "Prescriptive",
                "LabelsRequired",
                "LabelsPresent",
                "NfrcOrApprovedLowVolume",
                "LabelsImprinted",
                "PartialLowVolumeWriting",
                "LabelsFaceInside",
                "LabelsShowU",
                "RetainedThroughVerification",
                "SolariumsPresent",
                "SingleLabelPerSolarium",
                "AllSurfacesDescribed",
                "AlterationWindows",
                "ShallowHeaders",
                "DeepHeaders",
                "HeatedBelowGradeWalls",
                "StartsAtSubfloorBottom",
                "ContinuousToFinishedFloor",
                "AdvancedCeilingClaimed",
                "EdgeMethodAccepted",
                "FullValueAtOuterEdge",
                "FullValueAcrossCeiling",
                "SlabOnGrade",
                "PerimeterContinuous",
                "StartsAtSlabTop",
                "Monolithic",
                "ReachesThickenedEdgeBottom",
                "PathGeometryValid",
                "ExteriorHorizontal",
                "HydronicHeat",
                "EntireUndersideCovered",
            ),
            ("AlterationBasis",),
            (
                "MaxWindowMilliU",
                "MinHeaderMilliRPerInch",
                "MinDeepHeaderMilliR",
                "MinRunMilliInch",
                "MinDepthBelowGradeMilliInch",
                "MinUndersideMilliR",
            ),
        ),
    ],
    "simulation": [
        (
            ("IfcBuilding",),
            "OregonSimulation",
            (
                "simAnnual26",
                "simEnvelope26",
                "simTool26",
                "simInputs26",
                "simVendor26",
                "simPermit26",
                "simOccupancy26",
            ),
            (
                "SimulationPath",
                "NewDwelling",
                "AnnualPairVerified",
                "TimeOfUseRequired",
                "TimeOfUseApplied",
                "SourceFactorsVerified",
                "UaPairVerified",
                "SoftwareApproved",
                "AnnualDifferencesCovered",
                "GeneratesBothDesigns",
                "ReferenceSizing",
                "HourlyYear",
                "HourlyHvac",
                "SupplementalInputs",
                "InputSourcesApproved",
                "VendorTested",
                "ResultsPublished",
                "FilesPublished",
                "ModelerReportsPublished",
                "SiteIdentified",
                "AnalystNamed",
                "ToolVersioned",
                "SiteSpecific",
                "WorstCase",
                "InputsDocumented",
                "FeaturesCertified",
                "Renewable",
                "RenewableReported",
                "AnalystStatement",
                "AsBuiltInputs",
                "InspectionConfirmed",
            ),
            ("AnnualBasis", "AnnualUnit", "PriceSource", "UaUnit", "ReportStage"),
            (
                "ProposedAnnual",
                "ReferenceAnnual",
                "ProposedMilliUa",
                "ReferenceMilliUa",
            ),
        ),
    ],
    "airBarrier": [
        (
            ("IfcBuilding",),
            "OregonAirBarrier",
            (
                "airContinuity26",
                "airSealant26",
                "airJoints26",
                "airBlower26",
                "airDuctTest26",
                "airPlate26",
                "airGeneral26",
                "airCeiling26",
                "airAttic26",
                "airWalls26",
                "airKnee26",
                "airRim26",
                "airFloor26",
                "airShaft26",
                "airGarage26",
                "airLights26",
                "airBath26",
                "airBoxes26",
                "airBoots26",
            ),
            (
                "Prescriptive",
                "ApplicabilityVerified",
                "AirPermeableInsulation",
                "VerticalCovered",
                "HorizontalWarmSide",
                "BarrierAligned",
                "PermeableAsSealant",
                "WallFoundationSealed",
                "WallRoofSealed",
                "WallPanels",
                "PanelJointsSealed",
                "ServicePenetrationsSealed",
                "OtherOpeningsSealed",
                "SealingApproved",
                "NewBuilding",
                "DuctException",
                "DuctProtocolFollowed",
                "BlowerConfirmed",
                "VentedAtticWalls",
                "CoveringSealedToPlate",
                "PlateSealantApproved",
                "BarrierContinuous",
                "BreaksSealed",
                "DroppedCeiling",
                "SoffitAligned",
                "SoffitGapsSealed",
                "AtticAccess",
                "AccessGasketed",
                "AccessSealed",
                "SillSealed",
                "InteriorPlateSealed",
                "PlatePenetrationsSealed",
                "KneeWalls",
                "KneeWallsSealed",
                "RimJoists",
                "RimInEnvelope",
                "RimBarrier",
                "InsulatedFloorEdges",
                "FloorEdgeBarrier",
                "ShaftsToOutside",
                "ShaftsSealed",
                "GarageAdjoins",
                "GarageSealed",
                "RecessedLights",
                "LightsSealed",
                "TubOnExteriorWall",
                "TubBarrier",
                "ExteriorWallBoxes",
                "BarrierBehindBoxes",
                "AirSealedBoxes",
                "RegisterBoots",
                "BootsSealed",
            ),
            ("AirBarrierPath", "ImpermeableLayer"),
            ("BlowerMilliAch50",),
        ),
    ],
    "supplementalHeat": [
        (
            ("IfcCompressor",),
            "OregonSupplementalHeat",
            ("backupLockout26", "backupEvent26"),
            (
                "Prescriptive",
                "HeatPump",
                "InhibitsWhenAdequate",
                "Operating",
                "Shortfall",
                "Defrost",
                "CycleFault",
                "ThermostatFault",
                "UtilityResponse",
            ),
            ("Backup",),
            (),
        ),
    ],
    "fenestration": [
        (
            ("IfcWindow", "IfcDoor"),
            "OregonFenestration",
            (
                "openingRate26",
                "openingTest26",
                "openingListing26",
                "openingSeal26",
                "openingGlass26",
            ),
            (
                "Prescriptive",
                "UntestedDoorDefault",
                "ThermalEnvelope",
                "GlassDoor",
                "SiteBuilt",
                "RateFromTest",
                "TestCoversProduct",
                "LaboratoryAccredited",
                "LaboratoryIndependent",
                "Listed",
                "Labeled",
                "JointsSealed",
                "SealingApproved",
                "JambsSealed",
                "CavityInsulated",
                "ManufacturerInstalled",
                "BlowerConfirmed",
                "SealedInsulatingGlass",
                "GlassConforms",
                "GlassCertified",
                "ProgramAccredited",
            ),
            ("Product", "UnitBasis", "RateUnit", "Standard", "AirBarrierPath"),
            ("Rate", "BlowerMilliAch50"),
        ),
    ],
    "energyRating": [
        (
            ("IfcBuilding",),
            "OregonEnergyRating",
            (
                "eriScore26",
                "eriEnvelope26",
                "eriVerification26",
                "eriSoftware26",
                "eriPermit26",
                "eriOccupancy26",
            ),
            (
                "RatingPath",
                "PowerExcluded",
                "ReferenceVerified",
                "PrescriptiveVerified",
                "AgencyApproved",
                "VerificationComplete",
                "SoftwareApproved",
                "SiteIdentified",
                "IndexDeclared",
                "AnalystNamed",
                "ToolVersioned",
                "InputsDocumented",
                "FeaturesCertified",
                "SiteSpecific",
                "WorstCase",
                "Renewable",
                "RenewableReported",
            ),
            ("ClimateZone", "UaUnit", "VerifiedBy", "ReportStage"),
            ("IndexMilli", "ProposedMilliUa", "PrescriptiveMilliUa"),
        ),
    ],
}


def r3_measures(spaces, entry, trace):
    """Bind each elected measure to its reviewed dwelling, without using plan labels."""
    flags = (
        "Prescriptive", "Selected", "CombustionInside", "Sealed", "DirectOutdoor",
        "EnergyStar", "ShowerRecovery", "AllElectric", "PrimaryZoneReplacement",
        "BedroomControls",
    )
    ratings = ("Afue", "Hspf2", "Seer2", "Cop", "Uef")
    fields = dict.fromkeys(flags, "IfcBoolean")
    fields.update(dict.fromkeys(("Selection", "System"), "IfcLabel"))
    for key in ratings:
        fields[key] = fields[key + "Error"] = "IfcInteger"
    for space in spaces:
        guid = space.GlobalId
        ref = entry["units"][guid]
        data, _ = inspection_record(
            space, "OregonR3Measure", ref, fields, trace["units"][guid]
        )
        pack_readings(data, ratings)
        dwelling = {
            key: data.pop(key)
            for key in ("selection", "allElectric", "primaryZoneReplacement", "bedroomControls")
            if key in data
        }
        data.update(
            recordRef=ref,
            recordConfirmed=entry.get("recordConfirmed") is True,
            inventoryConfirmed=entry.get("inventoryConfirmed") is True,
        )
        yield dict(dwelling, equipment=data)


def pack_readings(record, quantities):
    for name in quantities:
        field = name[0].lower() + name[1:]
        value = record.pop(field, None)
        error = record.pop(field + "Error", None)
        if value is not None and error is not None:
            record[field] = {"value": value, "error": error}


def alarm_circuit(device, entry, trace):
    """Match a reviewed load schedule to one directly assigned electrical branch."""
    def assigned(obj):
        return [
            rel.RelatingGroup for rel in obj.HasAssignments
            if rel.is_a("IfcRelAssignsToGroup")
            and rel.RelatingGroup.is_a("IfcDistributionCircuit")
        ]

    def matches(obj, allowed):
        return obj.PredefinedType in allowed and all(
            rel.RelatingType.is_a(obj.is_a() + "Type")
            and rel.RelatingType.PredefinedType in (obj.PredefinedType, "NOTDEFINED")
            for rel in obj.IsTypedBy
        )

    require(matches(device, ("CIRCUITBREAKER", "FUSEDISCONNECTOR")), "verify branch device type")
    groups = assigned(device)
    require(len(groups) == 1, "identify one branch circuit")
    circuit = groups[0]
    require(
        not circuit.IsDecomposedBy and not circuit.IsNestedBy
        and not any(
            rel.RelatingObject.is_a("IfcDistributionCircuit")
            for rel in (*circuit.Decomposes, *circuit.Nests)
        ),
        "review nested or aggregated circuits separately",
    )
    require(
        circuit.PredefinedType == "ELECTRICAL" and circuit.GlobalId == entry["circuit"],
        "reconcile the electrical circuit identifier",
    )
    members = [m for rel in circuit.IsGroupedBy for m in rel.RelatedObjects]
    ids = [m.GlobalId for m in members]
    trace.update(circuit=circuit.GlobalId, members=ids)
    others = entry["otherLoads"]
    require(
        isinstance(others, list) and all(isinstance(x, str) and x for x in others),
        "list the surveyed unrelated loads",
    )
    expected = [device.GlobalId, entry["alarmPanel"], *others]
    require(
        len(set(expected)) == len(expected) == len(ids) and set(expected) == set(ids),
        "reconcile every circuit member with the load schedule",
    )
    for obj in members:
        if obj == device:
            continue
        require(assigned(obj) == groups, "verify a unique supply for every circuit load")
        if obj.GlobalId == entry["alarmPanel"]:
            require(
                obj.is_a("IfcUnitaryControlElement") and matches(obj, ("ALARMPANEL",)),
                "identify the surveyed alarm panel",
            )
        else:
            require(
                obj.is_a("IfcFlowTerminal") or obj.is_a("IfcEnergyConversionDevice"),
                "verify each separately classified non-alarm load",
            )
    return not others


def building_documents(products, name):
    """Index named references across all buildings, including unselected ones."""
    by_subject, by_ref = {}, {}
    for product in products.values():
        if not product.is_a("IfcBuilding"):
            continue
        for rel in product.HasAssociations:
            if not rel.is_a("IfcRelAssociatesDocument"):
                continue
            doc = rel.RelatingDocument
            if doc and doc.is_a("IfcDocumentReference") and doc.Name == name:
                by_subject.setdefault(product.GlobalId, []).append(doc)
                by_ref.setdefault(doc.Identification, []).append(product.GlobalId)
    return by_subject, by_ref


def profile_records(entries, products, confirmed, key, surveyed_boxes=None):
    require(
        isinstance(entries, dict) and set(entries) <= products.keys(),
        "unknown inspection record object",
    )
    if key == "energySummary" and entries:
        summaries, dwellings = building_documents(products, "OregonEnergySummary")
    if key == "accessAlternate" and entries:
        decisions, subjects = building_documents(products, "OregonAccessReview")
    facts, details = [], {}
    for guid, a in sorted(entries.items()):
        product = products[guid]
        profile = next(
            (row for row in INSPECTION_PROFILES[key] if product.is_a() in row[0]), None
        )
        require(isinstance(a, dict) and profile, "unsupported inspection record object")
        _, pset, rules, flags, labels, quantities = profile
        if key in ("thermalProduct", "plumbingSafety", "receptacle", "vessel"):
            checks = a.get("checks")
            message = {
                "vessel": "vessel claim",
                "thermalProduct": "thermal product",
                "plumbingSafety": "plumbing installation",
                "receptacle": "receptacle",
            }[key]
            require(
                isinstance(checks, list)
                and checks
                and all(name in rules for name in checks)
                and len(set(checks)) == len(checks),
                f"select distinct {message} checks",
            )
            rules = checks
        if key == "alternativeApproval":
            proposal = {
                "2025 OMSC": "altMechanical",
                "2025 OSSC": "altStructural",
                "2023 ORSC": "altResidential",
            }.get(a.get("edition"))
            require(proposal in rules, "select the discipline and edition of the alternative")
            rules = (proposal,)
        if key == "fixtureEfficiency":
            targets = {
                "WASHHANDBASIN": ("lavatory", "lavatoryRate26"),
                "SINK": ("kitchenSink", "kitchenRate26"),
                "URINAL": ("urinal", "urinalVolume26"),
            }
            require(
                product.PredefinedType in targets,
                "identify the supported sanitary terminal",
            )
            fixture, rule = targets[product.PredefinedType]
            rules = (rule,)
        types = dict.fromkeys(flags, "IfcBoolean")
        types.update(dict.fromkeys(labels, "IfcLabel"))
        for name in quantities:
            types[name] = types[name + "Error"] = "IfcInteger"
        if key == "houseAir":
            types.update(FactorMilli="IfcInteger", TableMilliCfm="IfcInteger")
        if key == "egressWidth":
            types.update(ServedLoad="IfcInteger", ComponentMinimumUm="IfcInteger")
        if key == "occupantLoad":
            types.update(FactorFt2="IfcInteger", DesignLoad="IfcInteger")
        if key == "parkPlay":
            types["OccupiedDwellings"] = "IfcInteger"
        trace = details[guid] = {}
        try:
            record, _ = inspection_record(product, pset, a["recordRef"], types, trace)
            if key == "accessibleBasin":
                basin_kinds = {
                    "WASHHANDBASIN": ("lavatory",),
                    "SINK": ("sink", "wetBar", "kitchenSink"),
                }
                require(
                    record.get("fixtureKind")
                    in basin_kinds.get(product.PredefinedType, ()),
                    "match the inspection to the basin type",
                )
            if key == "rooftopReplacement":
                require(
                    product.PredefinedType == "ROOFTOPUNIT", "identify the rooftop unit"
                )
            if key == "thermalProduct":
                kind = record.get("product")
                require(
                    (product.is_a("IfcBuilding") and kind == "sunroom")
                    or (
                        product.is_a("IfcWindow")
                        and (product.PredefinedType, kind)
                        in (("WINDOW", "window"), ("SKYLIGHT", "skylight"))
                    )
                    or (product.is_a("IfcDoor") and kind == "glazedDoor"),
                    "verify the surveyed fenestration product type",
                )
            if key == "accessAlternate":
                docs = decisions.get(guid, [])
                ref = a["recordRef"]
                require(
                    len(docs) == 1
                    and docs[0].Identification == ref
                    and subjects.get(ref) == [guid]
                    and len(docs[0].DocumentRefForObjects) == 1
                    and docs[0].DocumentRefForObjects[0].RelatedObjects == (product,),
                    "bind one accessibility review to this building alone",
                )
                trace["accessReviewDocument"] = docs[0].id()
            if key == "energySummary" and record.get("posted") is True:
                docs = summaries.get(guid, [])
                ref = a.get("summaryRef")
                require(
                    isinstance(ref, str) and ref.strip() and len(docs) == 1
                    and dwellings.get(ref) == [guid],
                    "match a unique dwelling summary document reference",
                )
                trace["summaryDocument"] = docs[0].id()
            if key == "zoneControl":
                require(product.CompositionType == "ELEMENT", "confirm the whole zone or floor boundary")
                systems = [
                    rel.RelatingSystem for rel in product.ServicedBySystems
                    if rel.RelatingSystem.is_a("IfcDistributionSystem")
                    and rel.RelatingSystem.PredefinedType in CLIMATE_TYPES
                ]
                ids = [system.GlobalId for system in systems]
                trace["systems"] = ids
                require(
                    isinstance(a.get("systems"), list)
                    and len(set(ids)) == len(ids)
                    and sorted(ids) == sorted(a["systems"]),
                    "reconcile directly assigned HVAC systems with the complete inventory",
                )
                if record.get("heated") or record.get("cooled"):
                    require(
                        any(system.PredefinedType in ("HEATING", "AIRCONDITIONING") for system in systems),
                        "identify a serving conditioning system",
                    )
                if record.get("cooled"):
                    require(
                        any(system.PredefinedType == "AIRCONDITIONING" for system in systems),
                        "verify the cooling system assignment",
                    )
            if key == "fireAlarm":
                record["noOtherLoads"] = alarm_circuit(product, a, trace)
            if key == "vessel":
                equipment = record.get("equipment")
                classifications = {product.PredefinedType}
                classifications.update(
                    rel.RelatingType.PredefinedType for rel in product.IsTypedBy
                    if rel.RelatingType.is_a(product.is_a() + "Type")
                )
                # A concrete classification at either level constrains the reviewed claim.
                if product.is_a("IfcTank"):
                    allowed = {None, "NOTDEFINED", "USERDEFINED"}
                    if equipment == "domesticHeater" and rules == ["vesselStorage"]:
                        allowed.add("STORAGE")
                    if equipment in ("pressureVessel", "airTank"):
                        allowed.add("PRESSUREVESSEL")
                    require(
                        "vesselInstantaneous" not in rules and classifications <= allowed,
                        "reconcile the tank type and selected vessel claims",
                    )
                elif equipment == "domesticHeater":
                    require(
                        classifications <= {None, "NOTDEFINED", "WATER"},
                        "verify a domestic water heater",
                    )
                require(
                    (product.is_a("IfcBoiler") and equipment == "boiler")
                    or (product.is_a("IfcTank") and equipment in ("airTank", "pressureVessel"))
                    or (equipment == "domesticHeater" and (
                        product.is_a("IfcTank") or product.PredefinedType == "WATER"
                    )),
                    "reconcile vessel classification and IFC class",
                )
            if key == "wetVent":
                from wet_vent_ifc import trace_path

                require(product.PredefinedType == "TOILETPAN", "verify the water closet")
                if record.get("horizontalWetVent") is True:
                    route = trace["drainage"] = {}
                    record["downstreamConnections"] = trace_path(product, a, route)
            if key == "tankless":
                require(product.PredefinedType == "WATER", "verify a water heating unit")
            if key == "plumbingSafety":
                service = record.get("service")
                require(
                    (
                        product.is_a() in ("IfcTank", "IfcBoiler")
                        and service in ("storageHeater", "instantaneous")
                    )
                    or (
                        product.is_a("IfcPipeSegment")
                        and service in ("washerStandpipe", "reliefDischarge")
                    ),
                    "verify the plumbing service and IFC class",
                )
            if key == "receptacle":
                subject = record.get("subject")
                require(
                    (product.is_a("IfcSpace") and subject in ("alcove", "outdoorSpace"))
                    or (
                        product.is_a() in ("IfcUnitaryEquipment", "IfcFan", "IfcBoiler")
                        and subject == "hvacReplacement"
                    ),
                    "verify the receptacle survey and IFC subject",
                )
            if key == "heatPumpDrain":
                require(
                    product.PredefinedType == "USERDEFINED"
                    and (product.ObjectType or "").strip().casefold()
                    == "heat pump water heater",
                    "identify a heat pump water heater",
                )
            if key == "accessibleShower":
                require(product.PredefinedType == "SHOWER", "identify a shower receptor")
            if key == "accessibleUrinal":
                require(product.PredefinedType == "URINAL", "identify a urinal")
            if key == "accessibleToilet":
                require(product.PredefinedType == "TOILETPAN", "identify a toilet pan")
            if key == "fixtureEfficiency":
                require(
                    record.get("fixture") == fixture,
                    "match terminal type to fixture records",
                )
            if key == "fenestration" and "product" in record:
                products_by_class = {
                    "IfcWindow": ("window", "skylight"),
                    "IfcDoor": ("slidingGlassDoor", "swingingDoor"),
                }
                require(
                    record["product"] in products_by_class[product.is_a()],
                    "reconcile IFC class and reviewed opening type",
                )
            pack_readings(record, quantities)
            if key == "accessTravel" and record.get("planRoute") is False:
                if __package__:
                    from .access_cost_ifc import travel_costs
                else:
                    from access_cost_ifc import travel_costs

                try:
                    record.update(travel_costs(product, a, trace))
                except ValueError as exc:
                    trace["costProblem"] = str(exc)
            if key == "egressVolume":
                if __package__:
                    from .egress_volume_ifc import egress_volume
                else:
                    from egress_volume_ifc import egress_volume

                record.update(egress_volume(product, a, trace))
                if record.get("barrierProvided") is True:
                    reviewed = a.get("barrierReviews")
                    record["barriersConfirmed"] = (
                        isinstance(reviewed, dict)
                        and set(reviewed) == set(a["projections"])
                        and all(value is True for value in reviewed.values())
                    )
            if key == "egressWidth":
                if __package__:
                    from .egress_width_ifc import egress_width
                else:
                    from egress_width_ifc import egress_width

                record.update(egress_width(product, a, trace))
            if key == "occupantLoad":
                if __package__:
                    from .occupancy_area_ifc import occupancy_area
                else:
                    from occupancy_area_ifc import occupancy_area

                record.update(occupancy_area(product, a, trace))
            if key == "occupancy":
                if __package__:
                    from .occupancy_area_ifc import occupancy_area
                else:
                    from occupancy_area_ifc import occupancy_area

                claim = record.get("claim")
                require(isinstance(claim, str) and claim, "identify the occupancy claim")
                rule = "osscClaim" + claim[0].upper() + claim[1:]
                require(rule in rules and claim[0].islower(), "verify the occupancy claim")
                rules = (rule,)
                record.update(occupancy_area(product, a, trace))
            if key == "egressProjection":
                if __package__:
                    from .egress_projection_ifc import egress_projection
                else:
                    from egress_projection_ifc import egress_projection

                record.update(egress_projection(product, a, trace))
            if key == "simpleEnergy":
                if __package__:
                    from .simple_energy_ifc import simple_energy
                else:
                    from simple_energy_ifc import simple_energy

                method = record.get("method")
                require(method in ("envelope", "lighting", "hvac"), "select the BCD checklist")
                rules = tuple(rule for rule in rules if rule.startswith("simple" + method.title()))
                record.update(simple_energy(product, a, trace))
            if key == "simpleHvac":
                if __package__:
                    from .simple_hvac_ifc import simple_hvac
                else:
                    from simple_hvac_ifc import simple_hvac

                record.update(simple_hvac(product, a, trace))
            if key == "simpleLighting":
                if __package__:
                    from .simple_lighting_ifc import simple_lighting
                else:
                    from simple_lighting_ifc import simple_lighting

                record.update(simple_lighting(product, a, trace))
                for flag in (
                    "singleInteriorUseConfirmed", "noGarageOrExteriorConfirmed", "areaBasisConfirmed"
                ):
                    record[flag] = a[flag]
            if key == "roomLighting":
                if __package__:
                    from .room_lighting_ifc import room_lighting
                else:
                    from room_lighting_ifc import room_lighting

                use = record.get("useClass")
                require(use in ("office", "retail", "school"), "verify the building use")
                rules = tuple(x for x in rules if x.startswith("roomLight" + use.title()))
                record.update(room_lighting(product, a, trace))
            if key == "exteriorLighting":
                if __package__:
                    from .room_lighting_ifc import room_lighting
                else:
                    from room_lighting_ifc import room_lighting

                record.update(room_lighting(product, a, trace, exterior=record.get("areaType", "")))
            if key == "dryerLouver":
                if __package__:
                    from .dryer_louver_ifc import dryer_louver
                else:
                    from dryer_louver_ifc import dryer_louver

                record.update(dryer_louver(product, a, trace))
            if key == "stallHead":
                if __package__:
                    from .stall_head_ifc import stall_head
                else:
                    from stall_head_ifc import stall_head

                record.update(stall_head(product, a, trace))
            if key == "serviceBarrier":
                if __package__:
                    from .service_barrier_ifc import service_barrier
                else:
                    from service_barrier_ifc import service_barrier

                record.update(service_barrier(product, a, trace))
            if key == "commercialAAV":
                if __package__:
                    from .commercial_aav_ifc import commercial_aav
                else:
                    from commercial_aav_ifc import commercial_aav

                record.update(commercial_aav(product, a, trace))
            if key == "homeAAV":
                if __package__:
                    from .home_aav_ifc import home_aav
                else:
                    from home_aav_ifc import home_aav

                record.update(home_aav(product, a, trace))
            if key == "smartStat":
                if __package__:
                    from .smart_stat_ifc import smart_stat
                else:
                    from smart_stat_ifc import smart_stat

                record.update(smart_stat(product, a, trace))
            if key == "grayMark":
                if __package__:
                    from .gray_mark_ifc import gray_mark
                else:
                    from gray_mark_ifc import gray_mark

                record.update(gray_mark(product, a, trace))
            if key == "grayWater":
                if __package__:
                    from .gray_water_ifc import gray_water
                else:
                    from gray_water_ifc import gray_water

                record.update(gray_water(product, a, trace))
            if key == "liftRoof":
                if __package__:
                    from .lift_roof_ifc import lift_roof
                else:
                    from lift_roof_ifc import lift_roof

                record.update(lift_roof(product, a, trace))
            if key == "boilerBank":
                if __package__:
                    from .boiler_bank_ifc import boiler_bank
                else:
                    from boiler_bank_ifc import boiler_bank

                record.update(boiler_bank(product, a, trace, surveyed_boxes, record))
            if key == "liftRoom":
                if __package__:
                    from .lift_room_ifc import lift_room
                else:
                    from lift_room_ifc import lift_room

                record.update(lift_room(product, a, trace))
            if key == "homeLift":
                if __package__:
                    from .home_lift_ifc import home_lift
                else:
                    from home_lift_ifc import home_lift

                record.update(home_lift(product, a, trace))
            if key == "dumbwaiter":
                if __package__:
                    from .dumbwaiter_ifc import dumbwaiter
                else:
                    from dumbwaiter_ifc import dumbwaiter

                record.update(dumbwaiter(product, a, trace))
                require(
                    (record["stairPresent"] or not record.get("stairPermanent"))
                    and (record["ladderPresent"] or not (
                        record.get("ladderPermanent") or record.get("ladderFixed")
                    )),
                    "reconcile the permanent or fixed equipment with the route",
                )
            if key == "liftRecall":
                if __package__:
                    from .lift_recall_ifc import lift_recall
                else:
                    from lift_recall_ifc import lift_recall

                record.update(lift_recall(product, a, trace))
            if key == "recallControl":
                if __package__:
                    from .recall_control_ifc import recall_control
                else:
                    from recall_control_ifc import recall_control

                record.update(recall_control(product, a, trace))
                require(
                    record.get("buildingAlarmPanel") is not False
                    or all(item["role"] != "panel" for item in trace["components"]),
                    "reconcile the building alarm panel review with the circuit inventory",
                )
            if key == "vesselInstall":
                if __package__:
                    from .vessel_install_ifc import vessel_install
                else:
                    from vessel_install_ifc import vessel_install

                record.update(vessel_install(product, a, trace))
            if key == "pressureHistory":
                if __package__:
                    from .pressure_history_ifc import pressure_history
                else:
                    from pressure_history_ifc import pressure_history

                record.update(pressure_history(product, a, trace))
            if key == "inspectionCycle":
                if __package__:
                    from .inspection_cycle_ifc import (
                        beverage_determination,
                        inspection_cycle,
                    )
                else:
                    from inspection_cycle_ifc import (
                        beverage_determination,
                        inspection_cycle,
                    )

                record.update(inspection_cycle(product, a, trace))
                if product.is_a("IfcTank"):
                    if beverage_determination(product, a, trace):
                        require(
                            record.get("beverageCo2OrHydropneumatic") is True,
                            "verify the beverage vessel jurisdiction determination",
                        )
                        record["determinationRef"] = a["determinationRef"]
                else:
                    require(
                        "determinationRef" not in a,
                        "verify the beverage vessel jurisdiction determination",
                    )
            if key in ("inspectionCycle", "vessel") and product.is_a("IfcTank"):
                other = "OregonVessel" if key == "inspectionCycle" else "OregonInspectionCycle"
                if occurrence_definitions(product, other):
                    pset_other = occurrence_set(product, other, "IfcPropertySet")
                    for prop in pset_other.HasProperties:
                        if prop.Name in ("BeverageServiceTank", "PortableBeverageTank"):
                            field = prop.Name[0].lower() + prop.Name[1:]
                            require(
                                prop.is_a("IfcPropertySingleValue")
                                and prop.NominalValue is not None
                                and prop.NominalValue.is_a("IfcBoolean")
                                and (field not in record or record[field] is prop.NominalValue.wrappedValue),
                                "reconcile beverage classifications across the two records",
                            )
            if key == "pipeWork":
                if __package__:
                    from .pipe_work_ifc import owner_record, pipe_work
                else:
                    from pipe_work_ifc import owner_record, pipe_work

                record.update(pipe_work(product, a, trace))
                if occurrence_definitions(product, "OregonOwnerWelding"):
                    record["ownerWelding"] = owner_record(product, a["recordRef"], trace)
            if key == "ductlessDisconnect":
                if __package__:
                    from .ductless_disconnect_ifc import ductless_disconnect
                else:
                    from ductless_disconnect_ifc import ductless_disconnect

                record.update(ductless_disconnect(product, a, trace))
            if key == "panelProtection":
                if __package__:
                    from .panel_protection_ifc import panel_protection
                else:
                    from panel_protection_ifc import panel_protection

                record.update(panel_protection(product, a, trace))
                if record.get("route") == "individual":
                    mains = record["mains"]
                    require(
                        record.get("individualProtection") is (len(mains) == 1)
                        and len(mains) <= 1,
                        "reconcile the individual protective device with the inventory",
                    )
                    if mains:
                        record["individualRatingMilliA"] = mains[0]["ratingMilliA"]
            if key == "outletProduct":
                if __package__:
                    from .outlet_product_ifc import outlet_product
                else:
                    from outlet_product_ifc import outlet_product

                record.update(outlet_product(product, a, trace))
            if key == "pumpProtection":
                if __package__:
                    from .pump_protection_ifc import pump_protection
                else:
                    from pump_protection_ifc import pump_protection

                record.update(pump_protection(product, a, trace))
            if key == "solarShutdown":
                if __package__:
                    from .solar_shutdown_ifc import solar_shutdown
                else:
                    from solar_shutdown_ifc import solar_shutdown

                record.update(solar_shutdown(product, a, trace))
            if key == "motorProtection":
                if __package__:
                    from .motor_protection_ifc import motor_protection
                else:
                    from motor_protection_ifc import motor_protection

                record.update(motor_protection(product, a, trace))
            if key == "cavityAir":
                if __package__:
                    from .cavity_air_ifc import cavity_air
                else:
                    from cavity_air_ifc import cavity_air

                record.update(cavity_air(product, a, record.get("service"), trace))
            if key == "returnAir":
                if __package__:
                    from .return_air_ifc import return_air
                else:
                    from return_air_ifc import return_air

                record.update(return_air(product, a, trace))
            if key == "pvLocation":
                if __package__:
                    from .pv_location_ifc import pv_location
                else:
                    from pv_location_ifc import pv_location

                record.update(pv_location(product, a, trace))
            if key == "pvPath":
                if __package__:
                    from .pv_path_ifc import pv_path
                else:
                    from pv_path_ifc import pv_path

                record.update(pv_path(product, a, trace))
            if key == "pvRoof":
                if __package__:
                    from .pv_roof_ifc import pv_roof
                else:
                    from pv_roof_ifc import pv_roof

                record.update(pv_roof(product, a, trace))
            if key == "gasRegulator":
                if __package__:
                    from .gas_regulator_ifc import gas_regulator
                else:
                    from gas_regulator_ifc import gas_regulator

                survey = gas_regulator(product, a, trace)
                require(bool(survey), "verify the discharge and complete LP receptor inventory")
                record.update(survey)
            if key == "gasHold":
                if __package__:
                    from .gas_hold_ifc import gas_hold
                else:
                    from gas_hold_ifc import gas_hold

                hold = gas_hold(product, a, trace)
                require(bool(hold), "verify the completed pressure hold task and actual times")
                record.update(hold)
            if key == "gasPipe":
                if __package__:
                    from .gas_pipe_ifc import gas_pipe
                else:
                    from gas_pipe_ifc import gas_pipe

                survey = gas_pipe(product, a, trace)
                require(bool(survey), "verify the pipe material and complete building and slab survey")
                record.update(survey)
            if key == "garageAppliance":
                if __package__:
                    from .garage_appliance_ifc import garage_appliance
                else:
                    from garage_appliance_ifc import garage_appliance

                heights = garage_appliance(product, a, trace)
                require(bool(heights), "resolve the garage floor, appliance and ignition source survey")
                record.update(heights)
            if key == "gasMakeup":
                if __package__:
                    from .gas_makeup_ifc import gas_makeup
                else:
                    from gas_makeup_ifc import gas_makeup

                survey = gas_makeup(product, a, trace)
                require(bool(survey), "verify the individual fan and its round makeup air passage")
                record.update(survey)
            if key == "floodService":
                if __package__:
                    from .combustion_air_ifc import flood_service
                else:
                    from combustion_air_ifc import flood_service

                record.update(flood_service(product, a, trace))
            if key == "solarReady":
                if __package__:
                    from .solar_ready_ifc import solar_ready
                else:
                    from solar_ready_ifc import solar_ready

                record.update(solar_ready(product, a, trace))
            if key == "solarLoop":
                if __package__:
                    from .solar_loop_ifc import solar_loop
                else:
                    from solar_loop_ifc import solar_loop

                record.update(solar_loop(product, a, trace))
            if key == "hydronic":
                if __package__:
                    from .hydronic_ifc import hydronic
                else:
                    from hydronic_ifc import hydronic

                record.update(hydronic(product, a, trace))
            if key == "oilStorage":
                if __package__:
                    from .oil_storage_ifc import oil_storage
                else:
                    from oil_storage_ifc import oil_storage

                record.update(oil_storage(product, a, trace))
            if key in ("oilTank", "residentialHeater"):
                if __package__:
                    from .residential_plant_ifc import heater, oil_tank
                else:
                    from residential_plant_ifc import heater, oil_tank

                if key == "oilTank":
                    record.update(oil_tank(product, a))
                else:
                    record.update(heater(product, a, trace))
            if key == "commonVent":
                if __package__:
                    from .common_vent_ifc import common_vent
                else:
                    from common_vent_ifc import common_vent

                record.update(common_vent(product, a, trace))
            if key == "chimney":
                if __package__:
                    from .chimney_ifc import chimney
                else:
                    from chimney_ifc import chimney

                record.update(chimney(product, a, trace))
            if key == "kiln":
                if __package__:
                    from .kiln_ifc import kiln
                else:
                    from kiln_ifc import kiln

                record.update(kiln(product, a, trace))
            if key == "combustionAir":
                if __package__:
                    from .combustion_air_ifc import combustion_air
                else:
                    from combustion_air_ifc import combustion_air

                record.update(combustion_air(product, a, trace))
            if key == "ventEnclosure":
                if __package__:
                    from .vent_enclosure_ifc import vent_enclosure
                else:
                    from vent_enclosure_ifc import vent_enclosure

                record.update(vent_enclosure(product, a, trace))
            if key in ("oilVent", "poweredEquipment", "stationaryGenerator"):
                if __package__:
                    from .appliance_links_ifc import generator_drive, oil_vent
                else:
                    from appliance_links_ifc import generator_drive, oil_vent

                if key == "oilVent":
                    record.update(oil_vent(product, a, trace))
                else:
                    record.update(generator_drive(product, a, trace, pset))
            if key == "ductInstallation":
                if __package__:
                    from .duct_installation_ifc import duct_installation
                else:
                    from duct_installation_ifc import duct_installation

                require(
                    not occurrence_definitions(product, "OregonBuriedDuct"),
                    "separate above-ground and buried survey segments",
                )
                record.update(duct_installation(product, a, trace))
            if key == "buriedDuct":
                if __package__:
                    from .ductless_disconnect_ifc import _local
                    from .inspection_cycle_ifc import _identified
                else:
                    from ductless_disconnect_ifc import _local
                    from inspection_cycle_ifc import _identified

                unique = _identified(product.file)
                require(
                    product.file.schema == "IFC4"
                    and product.PredefinedType == "RIGIDSEGMENT"
                    and unique(product)
                    and not product.IsTypedBy
                    and a == review_context(a)
                    and not occurrence_definitions(product, "OregonDuctInstallation"),
                    "use a separate rigid underground duct and a confirmed occurrence record",
                )
                _local(product, pset, unique)
            if key == "cookingExhaust":
                if __package__:
                    from .cooking_exhaust_ifc import cooking_exhaust
                else:
                    from cooking_exhaust_ifc import cooking_exhaust

                record.update(cooking_exhaust(product, a, trace))
            if key == "dryerExhaust":
                if __package__:
                    from .dryer_exhaust_ifc import dryer_exhaust
                else:
                    from dryer_exhaust_ifc import dryer_exhaust

                record.update(dryer_exhaust(product, a, trace))
            if key == "exhaustOpening":
                if __package__:
                    from .exhaust_opening_ifc import exhaust_opening
                else:
                    from exhaust_opening_ifc import exhaust_opening

                record.update(exhaust_opening(product, a, trace))
            if key == "conduitSeal":
                if __package__:
                    from .conduit_seal_ifc import conduit_seal
                else:
                    from conduit_seal_ifc import conduit_seal

                record.update(conduit_seal(product, a, trace))
            if key == "hazardBond":
                if __package__:
                    from .hazard_bond_ifc import hazard_bond
                else:
                    from hazard_bond_ifc import hazard_bond

                record.update(hazard_bond(product, a, trace))
            if key == "wiringSupport":
                if __package__:
                    from .wiring_support_ifc import supports
                else:
                    from wiring_support_ifc import supports

                method = record.get("method")
                require(
                    (product.is_a("IfcCableSegment")
                     and product.PredefinedType == "CABLESEGMENT"
                     and method in ("MV", "MI", "NM"))
                    or (product.is_a("IfcCableCarrierSegment")
                        and product.PredefinedType == "CONDUITSEGMENT"
                        and method in ("FMC", "LFMC", "ENT")),
                    "verify wiring type against the cable or conduit occurrence",
                )
                rules = tuple(x for x in rules if x.startswith("wiring" + method.title()))
                record.update(supports(product, a, trace))
            if key == "houseAir":
                if __package__:
                    from .house_air_ifc import house_inputs
                else:
                    from house_air_ifc import house_inputs

                record.update(house_inputs(product, a, trace))
            if key == "exhaustFan":
                if __package__:
                    from .exhaust_fan_ifc import fan_ratings
                else:
                    from exhaust_fan_ifc import fan_ratings

                record.update(fan_ratings(product, a, trace))
            if key == "parkingSign":
                if __package__:
                    from .parking_sign_ifc import sign_panels
                else:
                    from parking_sign_ifc import sign_panels

                if product.ObjectType is not None:
                    roles = {
                        "Accessible": "accessible",
                        "VanAccessible": "van",
                        "WheelchairUserOnly": "wheelchair",
                    }
                    require(
                        product.ObjectType in roles
                        and roles[product.ObjectType] == record.get("designation"),
                        "reconcile stall classification and sign review",
                    )
                record.update(sign_panels(product, a, trace))
            if key == "parkExtent":
                if __package__:
                    from .park_extent_ifc import dimensions
                else:
                    from park_extent_ifc import dimensions

                record.update(dimensions(product, a, trace, record.get("kind")))
            if key == "parkPlay":
                if __package__:
                    from .park_play_ifc import play_areas
                else:
                    from park_play_ifc import play_areas

                if record.get("separateArea") is False:
                    require(
                        a.get("playAreasConfirmed") is True and a.get("playAreas") == []
                        and not any(
                            obj.ObjectType == "ParkPlayArea"
                            for rel in product.ContainsElements for obj in rel.RelatedElements
                        ),
                        "reconcile the empty play area survey",
                    )
                elif record.get("separateArea") is True:
                    record.update(play_areas(product, a, trace))
            if key == "parkLot":
                if __package__:
                    from .park_lot_ifc import lot_areas
                else:
                    from park_lot_ifc import lot_areas

                record.update(lot_areas(product, a, trace))
            if key == "parkLighting":
                require(
                    product.PredefinedType == "USERDEFINED"
                    and product.ObjectType == "ParkLightingZone",
                    "identify the complete park lighting zone",
                )
                try:
                    record.update(park_illuminance(product, a, trace))
                except (TypeError, ValueError, KeyError, AttributeError, IndexError) as exc:
                    trace["photometryProblem"] = str(exc)
            if key == "parkWalk":
                require(
                    product.PredefinedType == "USERDEFINED"
                    and product.ObjectType == "ParkWalkSurface"
                    and not product.IsTypedBy
                    and not product.HasOpenings
                    and not product.IsDecomposedBy
                    and not product.IsNestedBy,
                    "verify a single park pedestrian surface",
                )
                try:
                    record.update(park_walk_dimensions(product, a))
                except (TypeError, ValueError, KeyError, AttributeError, IndexError) as exc:
                    trace["surfaceProblem"] = str(exc)
            if key == "parkService":
                if __package__:
                    from .park_service_ifc import service_current
                else:
                    from park_service_ifc import service_current

                (contained,) = product.ContainedInStructure
                lot = contained.RelatingStructure
                require(
                    product.PredefinedType == "CIRCUITBREAKER"
                    and lot.is_a("IfcSite") and lot.GlobalId == a.get("lot"),
                    "identify the surveyed lot and its service device",
                )
                try:
                    record["serviceAmps"] = service_current(product, a, trace)
                except (TypeError, ValueError, KeyError, AttributeError, IndexError) as exc:
                    trace["ratingProblem"] = str(exc)
            if key == "aerial":
                if __package__:
                    from .aerial_height_ifc import roof_height
                else:
                    from aerial_height_ifc import roof_height

                record["heightUm"] = roof_height(product, a, trace)
            if key == "doorDefault":
                if __package__:
                    from .door_glazing_ifc import glazing_share
                else:
                    from door_glazing_ifc import glazing_share

                require(product.PredefinedType == "DOOR", "identify a glazed door")
                try:
                    record["glazingPpm"] = glazing_share(product, a, trace)
                except (TypeError, ValueError, KeyError, AttributeError, IndexError) as exc:
                    # Spacing, coating and break checks do not depend on glazing area.
                    trace["glazingProblem"] = str(exc)
            if key == "fireTurn":
                if __package__:
                    from .fire_turn_ifc import measure
                else:
                    from fire_turn_ifc import measure

                (containment,) = product.ContainedInStructure
                site = containment.RelatingStructure
                error = a.get("surveyErrorUm")
                require(
                    site.is_a("IfcSite") and site.GlobalId == a.get("site")
                    and type(error) is int and error >= 0,
                    "match the reviewed site and supply survey uncertainty",
                )
                observed = measure(product, trace)
                if not observed["commonCenter"]:
                    record["centerConfirmed"] = False
                for edge in ("inside", "outside"):
                    reading = observed[edge + "Um"]
                    record[edge + "RadiusUm"] = {
                        "value": reading["value"], "error": reading["error"] + error,
                    }
            if key == "accessScope" and ("elevators" in a or "elevatorsConfirmed" in a):
                from access_elevators import evidence

                # Conflicting model evidence must not erase independent scope facts.
                observed = record.pop("elevatorProvided", None)
                try:
                    present = evidence(product, a, trace)
                    require(observed is None or observed == present, "resolve elevator inventory conflict")
                    record["elevatorProvided"] = present
                except (TypeError, ValueError, KeyError, AttributeError, IndexError) as exc:
                    trace["elevatorProblem"] = str(exc)
            if key == "r3Expansion":
                from r3_spatial import inventory

                stories, units = inventory(product, a, trace)
                record.update(storiesAboveGrade=stories, unitCount=len(units))
                if record.get("energyPath") == "ORSC11" and record.get("elected"):
                    try:
                        record["units"] = list(r3_measures(units, a, trace))
                    except (TypeError, ValueError, KeyError, AttributeError, IndexError) as exc:
                        trace["energyProblem"] = str(exc)
        except (TypeError, ValueError, KeyError, AttributeError, IndexError) as exc:
            trace["problem"] = str(exc)
            record = {}
        context = review_context(a)
        record.update(
            recordRef=context.get("recordRef"),
            recordConfirmed=context.get("recordConfirmed"),
            inventoryConfirmed=context.get("inventoryConfirmed"),
        )
        for rule in rules:
            fact = base_fact(
                context,
                guid,
                rule,
                "determination",
                confirmed and "problem" not in trace,
            )
            fact[key + "Review"] = record
            facts.append(fact)
    return facts, details


def window_transmittance(window, project, error, trace):
    """Bound a whole-window SI rating in thousandths of Btu_IT/(h ft² °F)."""
    require(
        type(error) is int and error >= 0,
        "supply an absolute error in milliwatts per square metre kelvin",
    )
    pset = occurrence_set(window, "Pset_WindowCommon", "IfcPropertySet")
    values = named_values(pset.HasProperties)
    require(
        sum(k.casefold() == "thermaltransmittance" for k in values) == 1,
        "verify unique window rating",
    )
    prop = values["ThermalTransmittance"]
    require(
        prop.is_a("IfcPropertySingleValue")
        and prop.NominalValue.is_a("IfcThermalTransmittanceMeasure"),
        "verify window transmittance measure",
    )
    kind = "THERMALTRANSMITTANCEUNIT"
    unit = prop.Unit
    if unit is None:
        (unit,) = [u for u in project.UnitsInContext.Units if getattr(u, "UnitType", None) == kind]
    require(
        unit.is_a("IfcDerivedUnit")
        and unit.UnitType == kind
        and len(unit.Elements) == 3
        and all(
            e.Unit.is_a("IfcSIUnit") and e.Unit.Prefix is None for e in unit.Elements
        )
        and {(e.Unit.UnitType, e.Unit.Name, e.Exponent) for e in unit.Elements}
        == {
            ("POWERUNIT", "WATT", 1),
            ("LENGTHUNIT", "METRE", -2),
            ("THERMODYNAMICTEMPERATUREUNIT", "KELVIN", -1),
        },
        "expected watts per square metre kelvin",
    )
    raw = Fraction(str(prop.NominalValue.wrappedValue)) * 1000
    require(raw > error, "verify positive whole-window U-factor")
    # NIST SP 811 B.9 prints 5.678263. Bound rounding in that conversion
    # and round the resulting interval outward before taking a symmetric hull.
    low = int((raw - error) / Fraction("5.678264"))
    high = ceil((raw + error) / Fraction("5.678262"))
    center = (low + high) // 2
    trace.update(
        definition=pset.GlobalId, step=prop.id(), unit=unit.id(), errorMilliSI=error
    )
    return {"value": center, "error": high - center}


def alteration_windows(entries, products, project, confirmed):
    require(
        isinstance(entries, dict) and set(entries) <= products.keys(),
        "unknown alteration window",
    )
    facts, details = [], {}
    for guid, a in sorted(entries.items()):
        window = products[guid]
        require(
            isinstance(a, dict) and window.is_a("IfcWindow"),
            "identify the altered window",
        )
        trace = details[guid] = {}
        try:
            require(
                window.PredefinedType == "WINDOW"
                and a.get("wholeWindowConfirmed") is True,
                "verify an ordinary window and whole-product rating",
            )
            reading = window_transmittance(
                window, project, a.get("errorMilliSI"), trace
            )
        except (KeyError, ValueError, TypeError, AttributeError, IndexError) as exc:
            trace["problem"] = str(exc)
            reading = None
        fact = base_fact(
            a,
            guid,
            "envelopeAlteration26",
            "determination",
            confirmed and "problem" not in trace,
        )
        fact["envelopeOpeningsReview"] = {
            "recordRef": a.get("source"),
            "recordConfirmed": a.get("wholeWindowConfirmed"),
            "inventoryConfirmed": a.get("inventoryConfirmed"),
            "prescriptive": a.get("prescriptive"),
            "alterationWindows": a.get("alterationWindows"),
            "alterationBasis": a.get("alterationBasis"),
            "maxWindowMilliU": reading,
        }
        facts.append(fact)
    return facts, details


def room_accessories(entries, products, boxes, confirmed):
    """Read only a confirmed reflecting panel or shelf board over a finished floor."""
    require(
        isinstance(entries, dict) and set(entries) <= products.keys(),
        "unknown room accessory",
    )
    facts, details = [], {}
    roles = {
        "mirror": ("MirrorReflector", "adaMirrorHeight"),
        "shelf": ("ShelfBoard", "adaShelfHeight"),
    }
    for guid, a in sorted(entries.items()):
        require(
            isinstance(a, dict) and a.get("role") in roles,
            "identify the room accessory role",
        )
        role = a["role"]
        expected, rule = roles[role]
        trace = details[guid] = {}
        record = {
            k: a.get(k)
            for k in (
                "roomConfirmed",
                "datumConfirmed",
                "surfaceConfirmed",
                "unitBasis",
                "overLavatoryOrCounter",
            )
        }
        try:
            obj = products[guid]
            floor = a["finishedFloor"]
            slab = products[floor]
            require(
                obj.is_a("IfcBuildingElementProxy") and obj.ObjectType == expected,
                "identify the reflecting panel or shelf board without trim",
            )
            require(
                (slab.is_a("IfcSlab") and slab.PredefinedType == "FLOOR")
                or (slab.is_a("IfcCovering") and slab.PredefinedType == "FLOORING"),
                "identify a finished floor",
            )
            require(
                not slab.HasOpenings and not obj.HasOpenings,
                "check openings separately",
            )
            x, y, z, w, d, h = local_box(boxes[floor], boxes[guid])
            width, depth, rise = boxes[floor][4:]
            require(
                2 * abs(x) + w <= width and 2 * abs(y) + d <= depth and z >= rise,
                "confirm the floor below the entire accessory",
            )
            height = z - rise + (h if role == "shelf" else 0)
            error = a.get("errorUm")
            require(
                type(error) is int and error >= 0,
                "verify the combined absolute height error",
            )
            record["heightUm"] = {
                "value": int(height),
                "error": error + int(height != int(height)),
            }
            trace.update(finishedFloor=floor, heightUm=str(height), surface=expected)
        except (KeyError, ValueError, TypeError, AttributeError) as exc:
            trace["problem"] = str(exc)
        f = base_fact(
            a, guid, rule, "determination", confirmed and "problem" not in trace
        )
        f["roomAccessoryReview"] = record
        facts.append(f)
    return facts, details


def reconcile_surveys(profile, products, records, readings, details, trace):
    """A complementary record may select other rules but cannot change shared facts."""
    review = profile + "Review"
    pset = INSPECTION_PROFILES[profile][0][1]
    by_id = {}
    for fact in records:
        if review in fact:
            by_id.setdefault(fact["subject"], []).append(fact)
    measured = {}
    for fact in readings:
        measured.setdefault(fact["subject"], []).append(fact)
    for guid, group in measured.items():
        other = by_id.get(guid, [])
        if not other and not occurrence_definitions(products[guid], pset):
            continue
        reason = None
        if not other:
            reason = f"Review the {pset} record with this survey."
        else:
            # Each adapter shares one record among the checks on a subject.
            a, b = group[0], other[0]
            if not (a["coverageConfirmed"] and b["coverageConfirmed"]):
                reason = "Complete both surveys before combining their evidence."
            elif any(
                a[key] != b[key]
                for key in ("edition", "scopeConfirmed", "exceptionsCleared")
            ):
                reason = "Reconcile the survey editions, scope and exceptions."
            else:
                left, right = a[review], b[review]
                # Separate source references are expected. Every shared reading
                # and classification must agree, including its uncertainty.
                conflicts = sorted(
                    k
                    for k in left.keys() & right.keys()
                    if k != "recordRef" and left[k] != right[k]
                )
                if conflicts:
                    reason = "Reconcile shared survey fields: " + ", ".join(conflicts)
        if reason:
            trace[guid].setdefault("problem", reason)
            if other:
                details[profile + "Reviews"][guid].setdefault("problem", reason)
            for fact in group + other:
                # Invalidate scope as well, so contradictory evidence cannot
                # produce an exemption before Lean checks coverage.
                fact.update(coverageConfirmed=False, scopeConfirmed=None)
                fact[review] = {}


def inspection_profiles(assertions, products, confirmed, surveyed_boxes=None):
    """Keep reviews on different buildings independent, including their elected paths."""
    facts, details, elections = [], {}, {}
    for key in INSPECTION_PROFILES:
        name = key + "Reviews"
        extra, details[name] = profile_records(
            assertions.get(name, {}), products, confirmed, key, surveyed_boxes
        )
        facts.extend(extra)
        for f in extra:
            subject = f["subject"]
            if not products[subject].is_a("IfcBuilding"):
                continue
            record = f[key + "Review"]
            for path in ("ratingPath", "simulationPath", "prescriptive"):
                if record.get(path) is True:
                    previous = elections.setdefault(subject, path)
                    require(
                        previous == path, "reconcile conflicting dwelling energy paths"
                    )
    return facts, details


def lift_power_reviews(entries, products, confirmed):
    require(
        isinstance(entries, dict) and set(entries) <= products.keys(),
        "unknown lift power product",
    )
    facts, details = [], {}
    for guid, a in sorted(entries.items()):
        product = products[guid]
        require(
            isinstance(a, dict) and product.is_a() in LIFT_POWER_PROFILES,
            "identify an outlet or disconnect",
        )
        predefined, pset, kinds, types = LIFT_POWER_PROFILES[product.is_a()]
        trace = details[guid] = {}
        try:
            require(
                product.PredefinedType == predefined, "verify the power device type"
            )
            record, _ = inspection_record(product, pset, a["recordRef"], types, trace)
        except (TypeError, ValueError, KeyError, AttributeError, IndexError) as exc:
            trace["problem"] = str(exc)
            record = {}
        record.update(
            recordRef=a.get("recordRef"), recordConfirmed=a.get("recordConfirmed")
        )
        for kind in kinds:
            fact = base_fact(
                a,
                guid,
                "liftPower" + kind,
                "determination",
                confirmed and "problem" not in trace,
            )
            fact["liftPowerReview"] = record
            facts.append(fact)
    return facts, details


def fixture_settings(entries, products, boxes, surveyed):
    if __package__:
        from .fixture_setting_ifc import measure as measure_setting
    else:
        from fixture_setting_ifc import measure as measure_setting

    require(
        isinstance(entries, dict) and set(entries) <= products.keys(),
        "unknown plumbing fixture",
    )
    facts, details = [], {}
    for guid, a in sorted(entries.items()):
        trace = details[guid] = {}
        record = {
            k: a.get(k)
            for k in (
                "recordRef",
                "recordConfirmed",
                "inventoryConfirmed",
                "basis",
                "dwelling",
                "occupancyConfirmed",
                "centerConfirmed",
                "nearestConfirmed",
                "frontEdgeConfirmed",
            )
        }
        try:
            require(surveyed, "verify fixture survey and obstruction inventory")
            record.update(measure_setting(guid, a, products, boxes, trace))
        except (TypeError, ValueError, KeyError, IndexError, AttributeError) as exc:
            trace["problem"] = str(exc)
        for rule in (
            "fixtureSettingSide",
            "fixtureSettingFront",
            "fixtureSettingSpacing",
        ):
            fact = base_fact(a, guid, rule, "determination", "problem" not in trace)
            fact["fixtureSettingReview"] = record
            facts.append(fact)
    return facts, details


def accessible_door_measurements(guid, a, products, boxes, trace):
    """One rectangular threshold between parallel jambs, an open leaf and its opposite stop."""
    stop, threshold, floor = a["stop"], a["threshold"], a["floor"]
    jambs = a["jambs"]
    require(isinstance(jambs, list) and len(jambs) == 2, "identify both jambs")
    ids = {guid, stop, threshold, floor, *jambs}
    require(
        len(ids) == 6 and ids <= boxes.keys(), "identify six distinct survey solids"
    )
    require(
        products[guid].is_a("IfcDoor")
        and products[guid].OperationType in ("SINGLE_SWING_LEFT", "SINGLE_SWING_RIGHT")
        and products[floor].is_a("IfcSlab")
        and all(products[g].is_a("IfcWall") for g in jambs)
        and products[stop].ObjectType == "DoorStop"
        and products[threshold].ObjectType == "DoorThreshold",
        "verify the door, jambs, floor, stop and threshold",
    )
    sill = boxes[threshold]
    width, depth, rise = sill[4:]
    x, y, z, w, d, h = local_box(sill, boxes[floor])
    require(
        z + h == 0 and 2 * abs(x) + width <= w and 2 * abs(y) + depth <= d,
        "verify a continuous level floor below the threshold",
    )
    for side, (x, y, z, w, d, h) in zip(
        (-1, 1), sorted(local_box(sill, boxes[j]) for j in jambs)
    ):
        require(
            2 * x == side * (width + w)
            and y == 0
            and d == depth
            and z == 0
            and h > rise,
            "check the full opening depth at both jambs",
        )
    x, y, z, w, d, h = local_box(sill, boxes[guid])
    sx, sy, sz, sw, sd, sh = local_box(sill, boxes[stop])
    require(
        (boxes[guid][3] - sill[3]) % 2 == 1
        and d > w
        and 2 * abs(x) + w == width
        and x * sx < 0
        and 2 * abs(sx) + sw == width
        and 2 * abs(sy) + sd <= depth
        and 2 * abs(y - sy) < d + sd
        and z >= rise
        and sz >= rise
        and min(z + h, sz + sh) > max(z, sz),
        "verify the open leaf and opposite stop at the opening",
    )
    gap = width - w - sw
    require(gap > 0, "resolve intersecting leaf and stop")
    passage = (*sill[:3], sill[3], width, depth, max(z + h, sz + sh))
    trace["intrusions"] = [
        key
        for _, _, key, _ in intrusions(
            passage, {key: b for key, b in boxes.items() if key not in ids}
        )
    ]
    require(not trace["intrusions"], "resolve additional projections at the doorway")
    e = a["uncertainty"]
    require(type(e) is int and e >= 0, "verify the door measurement uncertainty")

    def read(value):
        return {"value": int(value), "error": e + int(value != int(value))}

    return {
        "clearWidthUm": read(gap),
        "openingDepthUm": read(depth),
        "thresholdHeightUm": read(rise),
        "thresholdProvided": True,
    }


def accessible_door_tests(entries, products, confirmed):
    """Occurrence-level commissioning evidence, independent of the open-leaf survey."""
    require(
        isinstance(entries, dict) and set(entries) <= products.keys(),
        "unknown door test subject",
    )
    pairs = (
        ("hardwareHeightUm", "hardwareHeightErrorUm"),
        ("closingMs", "closingErrorMs"),
        ("openingForce", "forceError"),
    )
    types = {
        "OperatingPointConfirmed": "IfcBoolean",
        "CloserType": "IfcLabel",
        "TestStartDegrees": "IfcInteger",
        "TestEndDegrees": "IfcInteger",
        "Interior": "IfcBoolean",
        "FireDoor": "IfcBoolean",
        "SustainedOnly": "IfcBoolean",
        "ForceUnit": "IfcLabel",
        **{key[0].upper() + key[1:]: "IfcInteger" for pair in pairs for key in pair},
    }
    facts, details = [], {}
    for guid, a in sorted(entries.items()):
        door = products[guid]
        require(isinstance(a, dict) and door.is_a("IfcDoor"), "identify a tested door")
        trace = details[guid] = {}
        record = {
            k: a.get(k)
            for k in (
                "recordRef",
                "recordConfirmed",
                "unitBasis",
                "newConstruction",
                "accessibleRoute",
                "userPassage",
                "manualSwinging",
                "singleLeaf",
            )
        }
        try:
            require(
                door.PredefinedType == "DOOR"
                and door.OperationType in ("SINGLE_SWING_LEFT", "SINGLE_SWING_RIGHT"),
                "verify single swinging door type",
            )
            fields, _ = inspection_record(
                door, "ADA2010DoorTest", a["recordRef"], types, trace
            )
            for key, error_key in pairs:
                value = fields.pop(key, None)
                error = fields.pop(error_key, None)
                if value is not None and error is not None:
                    record[key] = {"value": value, "error": error}
            record.update(fields)
        except (ValueError, AttributeError, TypeError, KeyError, IndexError) as exc:
            trace["problem"] = str(exc)
        for kind in ("Hardware", "Closer", "Spring", "Force"):
            f = base_fact(
                a,
                guid,
                "adaDoor" + kind,
                "determination",
                confirmed and "problem" not in trace,
            )
            f["adaDoorReview"] = record
            facts.append(f)
    return facts, details


def accessible_doors(entries, products, boxes, surveyed):
    facts, details = [], {}
    require(set(entries) <= products.keys(), "unknown accessible door")
    for guid, a in sorted(entries.items()):
        trace = details[guid] = {}
        record = {
            k: a.get(k)
            for k in (
                "unitBasis",
                "newConstruction",
                "accessibleRoute",
                "manualSwinging",
                "singleLeaf",
                "openNinetyConfirmed",
                "projectionsAccounted",
                "bevelConfirmed",
                "userPassage",
            )
        }
        try:
            require(surveyed, "verify all disciplines and geometry")
            record.update(accessible_door_measurements(guid, a, products, boxes, trace))
        except (TypeError, ValueError, KeyError, IndexError, AttributeError) as exc:
            trace["problem"] = str(exc)
        for rule in ("adaDoorWidth", "adaDoorThreshold"):
            fact = base_fact(a, guid, rule, "determination", "problem" not in trace)
            fact["adaDoorReview"] = record
            facts.append(fact)
    return facts, details


def elevator_spaces(entries, products, boxes, surveyed, scale, context):
    """Reviewed rectangular service volumes and complete inventories of drain inlets."""
    facts, details = [], {}
    require(set(entries) <= products.keys(), "unknown elevator space")
    for guid, a in sorted(entries.items()):
        trace = details[guid] = {}
        rule = a["rule"]
        require(
            rule in ("elevatorDrains", "elevatorPath", "elevatorAccess"),
            "unknown elevator check",
        )
        drains = rule == "elevatorDrains"
        fact = base_fact(a, guid, rule, "drains" if drains else "um", False)
        facts.append(fact)
        fact["footprintConfirmed"] = a.get("footprintConfirmed")
        try:
            space = products[guid]
            require(
                surveyed
                and space.is_a("IfcSpace")
                and space.PredefinedType == "USERDEFINED",
                "verify all disciplines, solids and elevator space",
            )
            region = box(space, scale, context)
            if drains:
                require(
                    space.ObjectType == "ElevatorEquipmentSpace",
                    "confirm elevator equipment space",
                )
                fact.update(
                    elevatorSpace=a.get("elevatorSpace"),
                    drainInventoryConfirmed=a.get("drainInventoryConfirmed"),
                )
                roles = a["objects"]
                require(
                    bool(roles)
                    and isinstance(roles, dict)
                    and set(roles) == boxes.keys()
                    and all(v in ("drain", "other") for v in roles.values()),
                    "classify every solid for drainage",
                )
                require(
                    a.get("uncertainty", 0) == 0, "resolve drain inventory uncertainty"
                )
                inside = trace["drains"] = []
                for key, role in sorted(roles.items()):
                    obj = products[key]
                    # Top face is the reviewed inlet, including a flush floor installation.
                    x, y, z, w, d, h = local_box(region, boxes[key])
                    if (
                        z + h < 0
                        or z >= region[6]
                        or 2 * abs(x) > region[4] + w
                        or 2 * abs(y) > region[5] + d
                    ):
                        continue
                    if obj.is_a("IfcWasteTerminal"):
                        require(
                            role == "drain",
                            "reconcile waste terminals with the drain inventory",
                        )
                    if role == "other":
                        continue
                    require(
                        z + h < region[6]
                        and 2 * abs(x) + w <= region[4]
                        and 2 * abs(y) + d <= region[5],
                        "resolve inlet on room boundary",
                    )
                    inside.append(key)
                fact.update(measured=len(inside), uncertainty=0)
            else:
                path = rule == "elevatorPath"
                require(
                    space.ObjectType == ("ElevatorPath" if path else "ElevatorAccess"),
                    "confirm maintenance space type",
                )
                component = a["componentRef"]
                require(
                    component in boxes
                    and products[component].is_a("IfcElement")
                    and len(boxes) > 1,
                    "identify the maintained component",
                )
                # Each volume must terminate at the nominated component on its local +Y face.
                x, y, z, w, d, h = local_box(region, boxes[component])
                require(
                    2 * y == d + region[5]
                    and z >= 0
                    and z + h <= region[6]
                    and (2 * abs(x) <= w if path else 2 * abs(x) + w <= region[4]),
                    "link the end of the survey to the component face",
                )
                floor = a["floor"]
                require(
                    products[floor].is_a("IfcSlab") and floor != component,
                    "verify approach floor",
                )
                fx, fy, fz, fw, fd, fh = local_box(region, boxes[floor])
                require(
                    fz + fh == 0
                    and 2 * abs(fx) + region[4] <= fw
                    and 2 * abs(fy) + region[5] <= fd,
                    "verify the approach lies on the surveyed floor",
                )
                if path:
                    require(
                        2 * fy - fd == -region[5],
                        "start the straight path at the nominated floor edge",
                    )
                trace["intrusions"] = [
                    key for _, _, key, _ in intrusions(region, boxes)
                ]
                require(
                    not trace["intrusions"],
                    "resurvey the clear prism around obstructions",
                )
                length = region[4 if path else 5]
                error = a.get("uncertainty")
                require(
                    type(error) is int and error >= 0, "verify clearance uncertainty"
                )
                fact.update(
                    unitBasis=a.get("unitBasis"),
                    maintenanceConfirmed=a.get("maintenanceConfirmed"),
                    componentRef=component,
                    measured=int(length),
                    uncertainty=error + int(length != int(length)),
                )
            fact["coverageConfirmed"] = True
        except (ValueError, KeyError, TypeError, AttributeError, IndexError) as exc:
            trace["problem"] = str(exc)
    return facts, details


def heating_boilers(entries, products, boxes, surveyed):
    """One standard heating boiler, fixed cardinal boxes and a complete obstruction inventory."""
    facts, details = [], {}
    require(set(entries) <= products.keys(), "unknown boiler")
    for guid, a in sorted(entries.items()):
        trace = details[guid] = {}
        values = {}
        try:
            require(
                surveyed and products[guid].is_a("IfcBoiler") and guid in boxes,
                "verify the boiler and all coordinated solids",
            )
            probe = a["probeUm"]
            roles = a["objects"]
            require(
                type(probe) is int
                and probe > 0
                and isinstance(roles, dict)
                and set(roles) == boxes.keys() - {guid}
                and all(v in ("structure", "equipment") for v in roles.values()),
                "bound the survey and classify all other solids",
            )
            require("structure" in roles.values(), "identify the surrounding structure")
            body = boxes[guid]
            width, depth, height = body[4:]
            top, top_id = probe, None
            squared, side_id = probe**2, None
            for key, role in sorted(roles.items()):
                if role == "equipment":
                    require(
                        not any(
                            products[key].is_a(t)
                            for t in (
                                "IfcBeam",
                                "IfcColumn",
                                "IfcMember",
                                "IfcPlate",
                                "IfcRoof",
                                "IfcSlab",
                                "IfcWall",
                                "IfcFooting",
                                "IfcPile",
                            )
                        ),
                        "reconcile structural elements with the survey classification",
                    )
                x, y, z, w, d, h = local_box(body, boxes[key])
                dx, dy = abs(x) - (width + w) / 2, abs(y) - (depth + d) / 2
                if z < height and z + h > 0:
                    separation = max(dx, 0) ** 2 + max(dy, 0) ** 2
                    if separation < squared:
                        squared, side_id = separation, key
                if role == "structure" and dx < 0 and dy < 0 and z + h > height:
                    gap = max(0, z - height)
                    if gap < top:
                        top, top_id = gap, key
            side = isqrt(int(squared))
            trace.update(
                sideObject=side_id, overheadObject=top_id, sideSquaredUm=str(squared)
            )
            values = {
                "boilerSides": (side, int(side**2 != squared)),
                "boilerTop": (int(top), int(top != int(top))),
            }
        except (ValueError, TypeError, AttributeError, IndexError, KeyError) as exc:
            trace["problem"] = str(exc)
        for rule in ("boilerSides", "boilerTop"):
            fact = base_fact(a, guid, rule, "um", bool(values))
            for field in (
                "unitBasis",
                "boilerClearanceBasis",
                "boilerAboveThreshold",
                "boilerBattery",
                "boilerManhole",
                "heatingBoiler",
                "systemsClassified",
                "footprintConfirmed",
            ):
                fact[field] = a.get(field)
            if values:
                fact["probeUm"] = probe
                fact["measured"], rounding = values[rule]
                error = a.get("uncertainty")
                fact["uncertainty"] = (
                    error + rounding if type(error) is int and error >= 0 else None
                )
            facts.append(fact)
    return facts, details


def md_duct_geometry(duct, entry, products, boxes, scale, context, record, trace):
    require(
        not duct.HasOpenings and not duct.IsDecomposedBy and not duct.IsNestedBy,
        "verify an intact single duct segment",
    )
    ends, radius, inner = circular_axis(duct, scale, context)
    require(
        inner is not None and ends[0][2] == ends[1][2],
        "verify horizontal duct with bore and jacket",
    )
    error = entry.get("geometryErrorUm")
    require(type(error) is int and error >= 0, "supply the dimensional uncertainty")
    record["boreUm"] = {"value": integral_um(2 * inner), "error": error}
    guid = entry["slab"]
    floor = products[guid]
    require(
        floor.is_a("IfcSlab")
        and not floor.HasOpenings
        and not floor.IsDecomposedBy
        and not floor.IsNestedBy
        and guid in boxes,
        "verify a flat, continuous supporting slab",
    )
    require(
        all(
            p.GlobalId == guid or not (p.is_a("IfcSlab") or p.is_a("IfcFooting"))
            for p in products.values()
        ),
        "review multiple potential bearing surfaces",
    )
    x, y, z, t, w, d, h = boxes[guid]
    for px, py, _ in ends:
        u, v = rotate(px - x, py - y, -t)
        require(
            abs(u) + radius <= w / 2 and abs(v) + radius <= d / 2,
            "confirm slab coverage of the whole run",
        )
    gap = integral_um(ends[0][2] - radius - z - h)
    require(gap >= 0, "resolve the duct intersecting or below the slab")
    trace["slab"] = guid
    trace["outerDiameterUm"] = integral_um(2 * radius)
    record["clearanceUm"] = {"value": gap, "error": error}


def md_duct_reviews(entries, products, boxes, scale, context, confirmed):
    facts, details = [], {}
    require(set(entries) <= products.keys(), "unknown manufactured dwelling duct")
    types = {
        "ListedUL181": "IfcBoolean",
        "MilliR": "IfcInteger",
        "MilliPerm": "IfcInteger",
        "LargestCollarUm": "IfcInteger",
        "SupportMethod": "IfcLabel",
        "Undamaged": "IfcBoolean",
        "PenetrationsSealed": "IfcBoolean",
        "InstructionsFollowed": "IfcBoolean",
        "RouteUnrestricted": "IfcBoolean",
    }
    for guid, a in sorted(entries.items()):
        obj = products[guid]
        trace = details[guid] = {"entity": obj.is_a()}
        record = {}
        if obj.is_a("IfcDuctSegment"):
            for key in (
                "installationConfirmed",
                "underfloorHVAC",
                "recordConfirmed",
                "collarsConfirmed",
                "bearingSurfaceConfirmed",
                "outerEnvelopeConfirmed",
            ):
                if type(a.get(key)) is bool:
                    record[key] = a[key]
            try:
                source, _ = inspection_record(
                    obj, "OregonManufacturedDuct", a["recordRef"], types, trace
                )
                for key in ("milliR", "milliPerm", "largestCollarUm"):
                    if key in source:
                        error = a.get("errors", {}).get(key)
                        value = source.pop(key)
                        if type(error) is int and error >= 0:
                            source[key] = {"value": value, "error": error}
                record.update(source, recordRef=a["recordRef"])
            except (ValueError, TypeError, AttributeError, IndexError, KeyError) as exc:
                trace["recordProblem"] = str(exc)
            try:
                md_duct_geometry(obj, a, products, boxes, scale, context, record, trace)
            except (ValueError, TypeError, AttributeError, IndexError, KeyError) as exc:
                trace["geometryProblem"] = str(exc)
        else:
            trace["problem"] = "identify a duct segment"
        for rule in (
            "mdDuctListing",
            "mdDuctInsulation",
            "mdDuctVapor",
            "mdDuctBore",
            "mdDuctGap",
            "mdDuctSupport",
            "mdDuctCondition",
        ):
            fact = base_fact(a, guid, rule, "determination", confirmed)
            fact["manufacturedDuctReview"] = record
            facts.append(fact)
    return facts, details


def duct_reviews(entries, model, products, scale, context, confirmed):
    """Extract straight rectangular segments and reviewed records for a single exterior route."""
    facts, details = [], {}
    if not entries:
        return facts, details
    require(isinstance(entries, dict), "identify exterior duct groups")
    groups = [g for g in model.by_type("IfcGroup") if g.GlobalId in entries]
    require(
        len(groups) == len(entries)
        and {g.GlobalId for g in groups} == entries.keys()
        and not products.keys() & entries.keys(),
        "resolve missing or ambiguous duct group identifiers",
    )
    fields = dict.fromkeys(
        (
            "NewWork",
            "OutsideEnvelope",
            "GapsFilled",
            "MarkersApproved",
            "AllSealed",
            "CrawlVerified",
        ),
        "IfcBoolean",
    )
    fields.update(dict.fromkeys(("Service", "Route", "VaporClass"), "IfcLabel"))
    fields.update(
        dict.fromkeys(
            ("CoverMilliR", "FloorMilliR", "SeamUm", "Measures"), "IfcInteger"
        )
    )
    for group in sorted(groups, key=lambda g: g.GlobalId):
        guid = group.GlobalId
        a = entries[guid]
        route = a["route"]
        require(
            group.is_a() == "IfcGroup"
            and group.ObjectType == "ExteriorDuctReview"
            and route in DUCT_ROUTES,
            "verify the exterior duct review profile",
        )
        trace = details[guid] = {}
        r = {}
        try:
            members = [m for rel in group.IsGroupedBy for m in rel.RelatedObjects]
            ducts = [
                m
                for m in members
                if m.is_a("IfcDuctSegment") and m.PredefinedType == "RIGIDSEGMENT"
            ]
            flags = [
                m
                for m in members
                if m.is_a("IfcDiscreteAccessory") and m.ObjectType == "DuctDepthMarker"
            ]
            require(
                ducts
                and len(ducts) + len(flags)
                == len(members)
                == len({m.GlobalId for m in members})
                and sorted(a["segments"]) == sorted(m.GlobalId for m in ducts)
                and sorted(a.get("markers", [])) == sorted(m.GlobalId for m in flags),
                "reconcile duct and depth marker membership",
            )
            record, _ = inspection_record(
                group, "OregonDuctReview", a["recordRef"], fields, trace
            )
            require(record.pop("route") == route, "reconcile duct route")
            errors = a.get("errors", {})
            for key in ("coverMilliR", "floorMilliR", "seamUm"):
                if key in record:
                    record[key] = energy_point(record[key], errors[key])
            lengths = []
            ratings = []
            trace["segments"] = {}
            for obj in ducts:
                step = trace["segments"][obj.GlobalId] = {}
                length = box(obj, scale, context)[4]
                lengths.append(length)
                step["lengthUm"] = str(length)
                data, _ = inspection_record(
                    obj,
                    "OregonDuctInsulation",
                    a["recordRef"],
                    {"DuctMilliR": "IfcInteger"},
                    step,
                )
                ratings.append(data["ductMilliR"])
            record["ductMilliR"] = energy_point(min(ratings), errors["ductMilliR"])
            if route == "short":
                record["lengthUm"] = energy_point(sum(lengths), errors["lengthUm"])
            r = record
            r.update(
                route=route,
                recordRef=a["recordRef"],
                recordConfirmed=a.get("recordConfirmed"),
                inventoryConfirmed=a.get("inventoryConfirmed"),
                basis=a.get("basis"),
                prescriptive=a.get("prescriptive"),
                singleRoute=a.get("singleRoute"),
                newBuilding=a.get("newBuilding"),
                measuresVerified=a.get("measuresVerified"),
            )
            if route == "attic" and r.get("markersApproved") is False:
                (segment,) = ducts
                r["markerGapUm"] = duct_stations(
                    segment, flags, a, scale, context, trace
                )
        except VENTILATION_ERRORS as exc:
            trace["problem"] = str(exc)
        rules = ["ductWrap", *DUCT_ROUTES[route]]
        if a.get("edition") == "2026 ORSC":
            if route != "short":
                rules.extend(
                    (
                        "ductTest",
                        "ductReport",
                        "ductLeakage",
                        "ductBlower",
                        "ductCooling",
                    )
                )
                if r:
                    r["survey"] = duct_survey(group, a, products, scale, context, trace)
            rules = [name + "26" for name in rules]
        for rule in rules:
            fact = base_fact(a, guid, rule, "determination", confirmed)
            fact["ductReview"] = r
            facts.append(fact)
    return facts, details


SHOWER_RECORD = {
    "outlet": (
        ("showerFlow",),
        {
            "Fitting": "IfcLabel",
            "PressurePsi": "IfcInteger",
            "PressureKpa": "IfcInteger",
            "FlowMilliGpm": "IfcInteger",
            "FlowMlMin": "IfcInteger",
        },
    ),
    "receptor": (
        (
            "showerReduction",
            "showerValve",
            "showerCurb",
            "showerOpening",
            "showerFloodDepth",
            "showerFloodTime",
            "showerFloodBarrier",
            "showerFloodPlug",
            "showerWatertight",
        ),
        {
            **dict.fromkeys(
                (
                    "ReductionInstalled",
                    "Asse1062",
                    "SeparateValve",
                    "HasCurb",
                    "HasDoor",
                    "HighPointConfirmed",
                    "TemporaryBarrierVerified",
                    "BothFaces",
                    "Watertight",
                ),
                "IfcBoolean",
            ),
            "DurationSeconds": "IfcInteger",
        },
    ),
}


def shower_lengths(obj, project, errors, trace):
    definition = occurrence_set(obj, "OregonShowerLengths", "IfcElementQuantity")
    trace["lengthDefinition"] = definition.GlobalId
    values = named_values(definition.Quantities)
    require(
        set(values) <= {"CurbDepth", "Opening", "WaterDepth"},
        "verify receptor quantity names",
    )
    result = {}
    for name, q in values.items():
        require(q.is_a("IfcQuantityLength"), "verify shower length quantity")
        value = si_quantity(
            q,
            project,
            "LENGTHUNIT",
            "METRE",
            {None: 10**6, "MILLI": 1000},
            allow_zero=True,
        )
        field = name[0].lower() + name[1:] + "Um"
        if name + "Um" not in errors:
            trace.setdefault("missingErrors", []).append(name + "Um")
            continue
        result[field] = energy_point(value, errors[name + "Um"])
        trace[name] = q.id()
    return result


def shower_reviews(entries, project, products, confirmed):
    """Read reviewed fitting ratings, measured quantities and witnessed test records."""
    require(isinstance(entries, dict), "identify shower review subjects")
    facts, details = [], {}
    for guid, a in sorted(entries.items()):
        require(
            isinstance(a, dict)
            and isinstance(a.get("profile"), str)
            and a["profile"] in SHOWER_RECORD,
            "identify shower profile",
        )
        obj = products.get(guid)
        profile = a["profile"]
        require(
            obj is not None and obj.is_a("IfcSanitaryTerminal"),
            "verify shower terminal",
        )
        if profile == "outlet":
            require(
                obj.PredefinedType == "USERDEFINED"
                and obj.ObjectType == "ShowerOutlet",
                "identify one rated shower fitting",
            )
        else:
            require(obj.PredefinedType == "SHOWER", "identify the shower receptor")
        rules, types = SHOWER_RECORD[profile]
        trace = details[guid] = {}
        r = {}
        try:
            fields, _ = inspection_record(
                obj, "OregonShowerReview", a["recordRef"], types, trace
            )
            errors = a.get("errors", {})
            require(isinstance(errors, dict), "verify the shower measurement errors")
            if "durationSeconds" in fields and "DurationSeconds" not in errors:
                trace["missingErrors"] = ["DurationSeconds"]
                fields.pop("durationSeconds")
            for key in ("flowMilliGpm", "flowMlMin", "durationSeconds"):
                if key in fields:
                    fields[key] = energy_point(
                        fields[key], errors[key[0].upper() + key[1:]]
                    )
            r = fields
            if profile == "receptor":
                r.update(shower_lengths(obj, project, errors, trace))
        except VENTILATION_ERRORS as exc:
            trace["problem"] = str(exc)
        r.update(
            recordRef=a.get("recordRef"),
            recordConfirmed=a.get("recordConfirmed"),
            inventoryConfirmed=a.get("inventoryConfirmed"),
            basis=a.get("basis"),
        )
        for rule in rules:
            fact = base_fact(a, guid, rule, "determination", confirmed)
            fact["showerReview"] = r
            facts.append(fact)
    return facts, details


ENERGY_FORMS = {
    "air": (
        "OregonAirForm",
        (
            "blowerPath",
            "blowerProvider",
            "blowerRate",
            "blowerRepairs",
            "barrierReview",
            "blowerRecords",
        ),
        {
            "Path": "IfcLabel",
            "Mode": "IfcLabel",
            **dict.fromkeys(
                (
                    "NewBuilding",
                    "Independent",
                    "ApprovedProcedure",
                    "Tracer",
                    "Infrared",
                    "Pressurized",
                    "Visual",
                    "Sealed",
                    "Nondestructive",
                    "SubmittedOfficial",
                    "SubmittedOwner",
                    "Design",
                    "PlanLocation",
                    "Inspections",
                    "Accessible",
                    "SignedDated",
                    "Documented",
                    "Delivered",
                    "Retained",
                    "DeferredTest",
                    "CompletionPlan",
                ),
                "IfcBoolean",
            ),
        },
    ),
    "credits": (
        "OregonCreditForm",
        (
            "creditBase",
            "creditAdditions",
            "creditTotal",
            "creditAchievement",
            "creditLocations",
            "deferredCredits",
            "creditSoftware",
        ),
        {
            "ClimateZone": "IfcLabel",
            "ExceptionSetting": "IfcLabel",
            **dict.fromkeys(
                (
                    "Outlet",
                    "Electrical",
                    "Whole",
                    "Deferred",
                    "OnPlans",
                    "ApprovedAttachment",
                    "Comcheck",
                    "OnSite",
                    "R01Selected",
                ),
                "IfcBoolean",
            ),
            **dict.fromkeys(
                ("BaseMilliCredits", "ExtraMilliCredits", "TotalMilliCredits"),
                "IfcInteger",
            ),
        },
    ),
}


def air_samples(building, project, mode, a, trace):
    groups = {
        "conditioned": ["Exterior"],
        "semiheated": ["Semi"],
        "separate": ["Exterior", "Semi"],
        "combined": ["Exterior", "Semi", "Separating"],
    }[mode]
    definition = occurrence_set(building, "OregonLeakageAreas", "IfcElementQuantity")
    detail = trace["areas"] = {"definition": definition.GlobalId}
    values = named_values(definition.Quantities)
    errors = a["areaErrorsUm2"]
    require(
        isinstance(errors, dict) and set(errors) == set(values) == set(groups),
        "verify envelope area schedule",
    )
    data = {}
    for name, q in values.items():
        require(q.is_a("IfcQuantityArea"), "verify the envelope area quantity")
        value = si_quantity(
            q,
            project,
            "AREAUNIT",
            "SQUARE_METRE",
            {None: 10**12, "MILLI": 10**6},
            allow_zero=name == "Separating",
        )
        data[name.lower() + "Um2"] = energy_point(value, errors[name])
        detail[name] = q.id()
    names = groups if mode == "separate" else ["Test"]
    types = {
        n + "." + k: "IfcInteger"
        for n in names
        for k in ("PressurePa", "FlowMilliCfm", "RateMicroCfmFt2")
    }
    fields, _ = inspection_record(
        building,
        "OregonBlowerDoor",
        a["recordRef"],
        types,
        trace.setdefault("test", {}),
    )
    require(
        len(fields) == len(types)
        and isinstance(a["testErrors"], dict)
        and set(a["testErrors"]) == set(names),
        "reconcile all readings and test errors",
    )
    samples = []
    for name in names:
        stem = name.lower() + "."
        point = a["testErrors"][name]
        samples.append(
            {
                "pressurePa": fields[stem + "PressurePa"],
                "flowMilliCfm": energy_point(
                    fields[stem + "FlowMilliCfm"], point["FlowMilliCfm"]
                ),
                "reportedMicroCfmFt2": energy_point(
                    fields[stem + "RateMicroCfmFt2"], point["RateMicroCfmFt2"]
                ),
            }
        )
    data.update(samples=samples, areaBasisConfirmed=a.get("areaBasisConfirmed"))
    return data


def credit_portion(space, project, ref, entry, trace):
    require(
        space.is_a("IfcSpace")
        and len(space.Decomposes) == 1
        and not space.IsDecomposedBy
        and not space.IsNestedBy
        and not space.Nests,
        "verify one leaf space per credit portion",
    )
    definition = occurrence_set(space, "OregonCreditArea", "IfcElementQuantity")
    (q,) = definition.Quantities
    require(
        q.is_a("IfcQuantityArea") and q.Name == "GrossFloorArea",
        "verify gross area quantity",
    )
    area = si_quantity(
        q, project, "AREAUNIT", "SQUARE_METRE", {None: 10**12, "MILLI": 10**6}
    )
    require(area == int(area), "verify exact area used in the credit schedule")
    trace.update(areaDefinition=definition.GlobalId, areaStep=q.id())
    types = {
        "UseType": "IfcLabel",
        "Stage": "IfcLabel",
        "LocationsVerified": "IfcBoolean",
        "PermanentOnly": "IfcBoolean",
    }
    require(
        isinstance(entry, dict)
        and "current" in entry
        and set(entry) <= {"current", "prior"},
        "identify the permit schedules",
    )
    for key, measures in entry.items():
        require(
            isinstance(measures, list)
            and all(isinstance(m, str) and len(m) == 3 for m in measures)
            and len(set(measures)) == len(measures),
            "verify unique measure identifiers",
        )
        for code in measures:
            types[key.capitalize() + "." + code] = "IfcInteger"
    r, _ = inspection_record(space, "OregonCreditPortion", ref, types, trace)
    require("useType" in r and "stage" in r, "identify portion use and permit basis")
    for key, measures in entry.items():
        r[key] = [
            {"code": code, "milliCredits": r.pop(key + "." + code)} for code in measures
        ]
    r["areaUm2"] = int(area)
    return r


def credit_portions(building, project, products, a, trace):
    floors = project_floors(building, project, products, a, trace)
    entries = a["portions"]
    require(
        isinstance(entries, dict) and entries, "identify the complete credit schedule"
    )
    seen = set()
    portions = []
    for guid, floor in zip(sorted(a["stories"]), floors):
        spaces = [
            s for rel in products[guid].IsDecomposedBy for s in rel.RelatedObjects
        ]
        subtotal = 0
        for space in spaces:
            key = space.GlobalId
            require(
                key in entries and key not in seen, "reconcile each space exactly once"
            )
            seen.add(key)
            detail = trace.setdefault("portions", {}).setdefault(key, {"storey": guid})
            portion = credit_portion(
                space, project, a["recordRef"], entries[key], detail
            )
            portions.append(portion)
            subtotal += portion["areaUm2"]
        require(
            floor["gross"] == {"value": subtotal, "error": 0},
            "reconcile exact portion and storey gross areas",
        )
    require(seen == set(entries), "reconcile all project credit portions")
    return portions


def energy_form_reviews(entries, project, products, confirmed):
    require(
        isinstance(entries, dict) and set(entries) <= ENERGY_FORMS.keys(),
        "unknown energy form profile",
    )
    facts, details = [], {}
    for profile, (pset, rules, types) in ENERGY_FORMS.items():
        if profile not in entries:
            continue
        group = entries[profile]
        require(isinstance(group, dict) and group, "identify the building on the form")
        details[profile] = {}
        for guid, a in sorted(group.items()):
            building = products.get(guid)
            require(
                building is not None
                and building.is_a("IfcBuilding")
                and isinstance(a, dict),
                "verify the building identity",
            )
            trace = details[profile][guid] = {}
            r = {}
            try:
                r, _ = inspection_record(building, pset, a["recordRef"], types, trace)
                if profile == "credits":
                    r["portions"] = credit_portions(
                        building, project, products, a, trace
                    )
                    r["scheduleConfirmed"] = a.get("scheduleConfirmed")
                elif r.get("path") == "barrier":
                    r["floors"] = project_floors(building, project, products, a, trace)
                elif r.get("path") == "measured":
                    r.update(air_samples(building, project, r["mode"], a, trace))
            except VENTILATION_ERRORS as exc:
                trace["problem"] = str(exc)
            r.update(
                recordRef=a.get("recordRef"),
                recordConfirmed=a.get("recordConfirmed"),
                inventoryConfirmed=a.get("inventoryConfirmed"),
            )
            for rule in rules:
                fact = base_fact(a, guid, rule, "determination", confirmed)
                fact["energyFormReview"] = r
                facts.append(fact)
    return facts, details


PROJECT_ENERGY_PROFILES = {
    "references": (
        "OregonEnergyReferences",
        (
            "energyVentilationBasis",
            "energyElectricalBasis",
            "compressedAirBasis",
            "renewableBasis",
            "onSiteBasis",
            "creditAdjustmentBasis",
        ),
        {
            "VentilationBasis": "IfcLabel",
            "AlternateApproved": "IfcBoolean",
            "ElectricalBasis": "IfcLabel",
            "ReliesCompressed": "IfcBoolean",
            "ReliesRenewables": "IfcBoolean",
            "ReliesOnSite": "IfcBoolean",
            "UsesAdjustmentE": "IfcBoolean",
        },
    ),
    "classification": (
        "OregonEnvelopeSpace",
        ("spaceApproval", "radiantClassification"),
        {
            "Classification": "IfcLabel",
            "OfficialApproved": "IfcBoolean",
            "LimitedRadiant": "IfcBoolean",
        },
    ),
    "leakage": (
        "OregonEnvelopeTest",
        ("leakageException", "leakageSubmission"),
        {
            "LeakageMicroCfmFt2": "IfcInteger",
            "TestVerified": "IfcBoolean",
            "ReportRequired": "IfcBoolean",
            "ReportSubmitted": "IfcBoolean",
        },
    ),
    "renewable": (
        "OregonRenewableClaim",
        ("renewableMinimum", "renewableCredit", "renewableAllocation"),
        {
            "CreditSelected": "IfcBoolean",
            "BaseMilliCredits": "IfcInteger",
            "ClaimedMilliCredits": "IfcInteger",
            "RequiredMilliCredits": "IfcInteger",
        },
    ),
}


def project_floors(building, project, products, a, trace):
    """One quantity pair per complete storey, including unconditioned floors."""
    energy_stories(building, a, trace)
    errors = a["floorErrorsUm2"]
    require(
        isinstance(errors, dict) and sorted(errors) == sorted(a["stories"]),
        "verify area errors for each storey",
    )
    floors = []
    for guid in sorted(errors):
        storey = products[guid]
        require(
            len(storey.Decomposes) == 1 and not storey.Nests and not storey.IsNestedBy,
            "reconcile the storey decomposition",
        )
        definition = occurrence_set(storey, "OregonEnergyAreas", "IfcElementQuantity")
        values = named_values(definition.Quantities)
        require(
            isinstance(errors[guid], dict)
            and set(values)
            == {"GrossFloorArea", "ConditionedFloorArea"}
            == set(errors[guid]),
            "verify both floor quantities",
        )
        detail = trace.setdefault("floors", {}).setdefault(
            guid, {"definition": definition.GlobalId}
        )
        floor = {}
        for key, q in values.items():
            require(q.is_a("IfcQuantityArea"), "expected storey area")
            area = si_quantity(
                q,
                project,
                "AREAUNIT",
                "SQUARE_METRE",
                {None: 10**12, "MILLI": 10**6},
                allow_zero=key == "ConditionedFloorArea",
            )
            detail[key] = q.id()
            floor["gross" if key == "GrossFloorArea" else "conditioned"] = energy_point(
                area, errors[guid][key]
            )
        require(
            floor["conditioned"]["value"] <= floor["gross"]["value"],
            "reconcile conditioned and gross areas",
        )
        floors.append(floor)
    return floors


def project_ratings(model, building, a, trace):
    """Single-building, on-site photovoltaic inventory, without thermal conversion."""
    devices = model.by_type("IfcSolarDevice")
    entries = a["panels"]
    require(
        list(model.by_type("IfcBuilding")) == [building]
        and not model.by_type("IfcElectricGenerator")
        and isinstance(entries, dict)
        and sorted(entries) == sorted(d.GlobalId for d in devices),
        "reconcile all generating equipment on this project",
    )
    ratings = []
    for device in sorted(devices, key=lambda d: d.GlobalId):
        guid = device.GlobalId
        detail = trace.setdefault("panels", {}).setdefault(guid, {})
        require(
            device.PredefinedType == "SOLARPANEL"
            and not device.IsDecomposedBy
            and not device.IsNestedBy,
            "verify photovoltaic panel without nested generation",
        )
        (rel,) = device.ContainedInStructure
        require(rel.RelatingStructure.GlobalId in a["stories"], "verify panel storey")
        detail["storey"] = rel.RelatingStructure.GlobalId
        pset = occurrence_set(device, "OregonSolarRating", "IfcPropertySet")
        props = named_values(pset.HasProperties)
        require(set(props) == {"MinimumPower"}, "verify the minimum electric rating")
        prop = props["MinimumPower"]
        require(
            prop.is_a("IfcPropertySingleValue")
            and prop.NominalValue.is_a("IfcPowerMeasure")
            and prop.Unit.is_a("IfcSIUnit")
            and prop.Unit.UnitType == "POWERUNIT"
            and prop.Unit.Name == "WATT"
            and prop.Unit.Prefix in (None, "KILO"),
            "use an explicit minimum rating in W or kW",
        )
        value = Fraction(str(prop.NominalValue.wrappedValue)) * (
            1000000 if prop.Unit.Prefix else 1000
        )
        require(value > 0, "verify positive panel rating")
        ratings.append(energy_point(value, entries[guid]["errorMilliW"]))
        detail.update(definition=pset.GlobalId, step=prop.id(), unit=prop.Unit.id())
    return ratings


def project_energy_reviews(
    entries, model, project, products, scale, context, confirmed
):
    require(
        isinstance(entries, dict) and set(entries) <= PROJECT_ENERGY_PROFILES.keys(),
        "unknown energy project profile",
    )
    facts, details = [], {}
    for profile, (pset, rules, fields) in PROJECT_ENERGY_PROFILES.items():
        if profile not in entries:
            continue
        group = entries[profile]
        require(
            isinstance(group, dict) and group,
            "identify reviewed energy project objects",
        )
        details[profile] = {}
        for guid, a in sorted(group.items()):
            obj = products.get(guid)
            kind = "IfcSpace" if profile == "classification" else "IfcBuilding"
            require(
                obj is not None and obj.is_a(kind) and isinstance(a, dict),
                "verify energy project subject",
            )
            trace = details[profile][guid] = {}
            common = {
                k: a.get(k)
                for k in ("recordRef", "recordConfirmed", "inventoryConfirmed")
            }
            r = {}
            try:
                r, _ = inspection_record(obj, pset, a["recordRef"], fields, trace)
                if profile == "classification" and r.get("limitedRadiant") is True:
                    _, name, _, types, _ = ENERGY_PROFILES["radiant"]
                    detail = trace.setdefault("spot", {})
                    spot, _ = inspection_record(
                        obj, name, a["recordRef"], types, detail
                    )
                    spot.update(radiant_survey(obj, a, scale, context, detail))
                    r["spot"] = {**spot, **common}
                elif profile == "leakage":
                    value = r.pop("leakageMicroCfmFt2", None)
                    r["floors"] = project_floors(obj, project, products, a, trace)
                    if value is not None:
                        r["leakageMicroCfmFt2"] = energy_point(
                            value, a["errorMicroCfmFt2"]
                        )
                        r["testBasisConfirmed"] = a.get("testBasisConfirmed")
                elif profile == "renewable" and r.get("creditSelected") is True:
                    r["capConfirmed"] = a.get("capConfirmed")
                    r["creditBasisConfirmed"] = a.get("creditBasisConfirmed")
                    r["floors"] = project_floors(obj, project, products, a, trace)
                    r["ratingsMilliW"] = project_ratings(model, obj, a, trace)
                    r["electricBasisConfirmed"] = a.get("electricBasisConfirmed")
            except VENTILATION_ERRORS as exc:
                # Independent report, designation and allocation decisions
                # survive a missing geometry, floor or nameplate measurement.
                trace["problem"] = str(exc)
            for rule in rules:
                fact = base_fact(a, guid, rule, "determination", confirmed)
                fact["energyProjectReview"] = {**r, **common}
                facts.append(fact)
    return facts, details


LIGHTING_PROFILES = {
    "interior": (
        "interiorLightingPower",
        "newSpaceLighting",
        "interiorLightingControls",
    ),
    "exterior": (
        "exteriorLightingPower",
        "exteriorSiteAllowance",
        "exteriorLightingControls",
    ),
    "efficacy": ("dwellingEfficacy",),
    "area": ("lightingArea",),
}


def lighting_ratings(obj, a, fields, trace):
    """Explicit SI ratings, with absolute error in mW or millilumens."""
    definition = occurrence_set(obj, "OregonLightingRatings", "IfcPropertySet")
    values = named_values(definition.HasProperties)
    errors = a["errors"]
    require(
        isinstance(errors, dict) and set(errors) == set(values) <= fields,
        "reconcile lighting ratings",
    )
    readings = {}
    for key, prop in values.items():
        measure, kind, name = (
            ("IfcLuminousFluxMeasure", "LUMINOUSFLUXUNIT", "LUMEN")
            if key == "Flux"
            else ("IfcPowerMeasure", "POWERUNIT", "WATT")
        )
        require(
            prop.is_a("IfcPropertySingleValue")
            and prop.NominalValue.is_a(measure)
            and prop.Unit.is_a("IfcSIUnit")
            and prop.Unit.UnitType == kind
            and prop.Unit.Name == name
            and prop.Unit.Prefix in (None, "KILO"),
            "verify explicit lighting rating units",
        )
        value = Fraction(str(prop.NominalValue.wrappedValue)) * (
            1000000 if prop.Unit.Prefix else 1000
        )
        require(value >= 0, "negative lighting rating")
        readings[key[0].lower() + key[1:]] = energy_point(value, errors[key])
        trace[key] = {"step": prop.id(), "unit": prop.Unit.id()}
    return readings


def lighting_functions(names):
    # An explicit empty list denotes a verified absence of functions.
    if names == "":
        return []
    fields = names.split(",")
    require(
        all(s.strip() and s.strip() == s for s in fields)
        and len(set(fields)) == len(fields),
        "verify distinct control function keys",
    )
    return fields


def lighting_fixture(obj, a, ref, profile, trace):
    fixture, _ = inspection_record(
        obj,
        "OregonLightingFixture",
        ref,
        {
            "Permanent": "IfcBoolean",
            "NewOrReplacement": "IfcBoolean",
            "Functions": "IfcLabel",
            "LampCount": "IfcInteger",
        },
        trace,
    )
    if profile == "exterior" and fixture.get("newOrReplacement") is True:
        linked = outlet_link(obj, a, trace)
        if "functions" in fixture:
            fixture["functions"] = lighting_functions(fixture["functions"])
            require(not fixture["functions"] or linked, "verify fixture controls")
    else:
        fixture.pop("functions", None)
    if profile == "efficacy" and fixture.get("permanent") is False:
        return fixture
    if "errors" in a:
        fixture.update(lighting_ratings(obj, a, {"Input", "Flux"}, trace))
    if profile == "efficacy":
        lamps = [
            l
            for rel in (*obj.IsDecomposedBy, *obj.IsNestedBy)
            for l in rel.RelatedObjects
        ]
        expected = a["lamps"]
        require(
            fixture.get("lampCount") == len(lamps)
            and isinstance(expected, dict)
            and sorted(l.GlobalId for l in lamps) == sorted(expected)
            and all(
                l.is_a("IfcLamp") and len(l.Decomposes) + len(l.Nests) == 1
                for l in lamps
            ),
            "verify the full fixture lamp inventory",
        )
        fixture["lamps"] = []
        for lamp in sorted(lamps, key=lambda l: l.GlobalId):
            detail = trace.setdefault("lamps", {}).setdefault(lamp.GlobalId, {})
            rating = lighting_ratings(
                lamp, expected[lamp.GlobalId], {"Input", "Flux"}, detail
            )
            require(set(rating) == {"input", "flux"}, "verify lamp power and flux")
            fixture["lamps"].append(rating)
    return fixture


def lighting_survey(space, a, profile, scale, context, trace):
    ref = a["recordRef"]
    if profile == "area":
        r, _ = inspection_record(
            space,
            "OregonLightingArea",
            ref,
            {
                "Dwelling": "IfcBoolean",
                "BuildingAreaMethod": "IfcBoolean",
                "Included": "IfcBoolean",
            },
            trace,
        )
        _, _, _, _, w, d, _ = box(space, scale, context)
        require(
            not space.IsDecomposedBy and not space.IsNestedBy,
            "check net lighting area and subdivisions",
        )
        r["floorUm2"] = energy_point(w * d, a["areaErrorUm2"])
        return r
    system, members, count = distribution_system(
        space, a["system"], {"LIGHTING"}, a, trace
    )
    require(
        count == 1
        and a["sections"] == [space.GlobalId]
        and isinstance(a["fixtures"], dict)
        and sorted(a["fixtures"]) == sorted(a["members"])
        and all(m.is_a("IfcLightFixture") for m in members),
        "verify a single area with direct fixture membership",
    )
    # The served space and system are coextensive in this profile.
    # A contained but unassigned light invalidates inventory confirmation.
    contained = [
        obj.GlobalId
        for rel in space.ContainsElements
        for obj in rel.RelatedElements
        if obj.is_a("IfcLightFixture")
    ]
    require(
        sorted(contained) == sorted(a["members"])
        and all(len(obj.ContainedInStructure) == 1 for obj in members),
        "reconcile space containment and lighting system membership",
    )
    fields = {
        k: "IfcBoolean"
        for k in (
            "Exterior",
            "Dwelling",
            "AllowanceClaim",
            "UsesBaseSite",
            "CreatesSpace",
            "SpaceVerified",
            "ChangesControls",
            "ControlsVerified",
        )
    }
    fields.update(Work="IfcLabel", ExistingFunctions="IfcLabel")
    r, _ = inspection_record(system, "OregonLightingSystem", ref, fields, trace)
    if "existingFunctions" in r:
        r["existingFunctions"] = lighting_functions(r["existingFunctions"])
    if profile != "efficacy":
        require(
            r.get("exterior") is (profile == "exterior"),
            "confirm interior or exterior scope",
        )
        r["allowanceVerified"] = a.get("allowanceVerified")
        if "errors" in a:
            r.update(lighting_ratings(system, a, {"PreviousInput", "Allowance"}, trace))
    else:
        require(r.get("exterior") is False, "verify dwelling interior")
    r["fixtures"] = []
    for member in sorted(members, key=lambda m: m.GlobalId):
        guid = member.GlobalId
        detail = trace.setdefault("fixtures", {}).setdefault(guid, {})
        r["fixtures"].append(
            lighting_fixture(member, a["fixtures"][guid], ref, profile, detail)
        )
    return r


def lighting_reviews(entries, model, products, scale, context, confirmed):
    facts, details = [], {}
    require(
        isinstance(entries, dict) and set(entries) <= LIGHTING_PROFILES.keys(),
        "unknown lighting profile",
    )
    if entries:
        ids = [s.GlobalId for s in model.by_type("IfcDistributionSystem")]
        require(
            all(ids)
            and len(set(ids)) == len(ids)
            and not set(ids).intersection(products),
            "verify unique lighting system identifiers",
        )
    for profile, rules in LIGHTING_PROFILES.items():
        if profile not in entries:
            continue
        group = entries[profile]
        require(isinstance(group, dict) and group, "identify reviewed lighting spaces")
        details[profile] = {}
        for guid, a in sorted(group.items()):
            space = products.get(guid)
            require(
                space is not None and space.is_a("IfcSpace") and isinstance(a, dict),
                "verify lighting space",
            )
            trace = details[profile][guid] = {}
            try:
                r = lighting_survey(space, a, profile, scale, context, trace)
            except VENTILATION_ERRORS as exc:
                trace["problem"] = str(exc)
                r = {}
            r.update(
                recordRef=a.get("recordRef"),
                recordConfirmed=a.get("recordConfirmed"),
                inventoryConfirmed=a.get("inventoryConfirmed"),
            )
            for rule in rules:
                fact = base_fact(a, guid, rule, "determination", confirmed)
                fact["lightingReview"] = r
                facts.append(fact)
    return facts, details


SYSTEM_PROFILES = {
    "door": (
        "IfcDoor",
        "OregonDoorEnergy",
        ("energyDoorException",),
        dict.fromkeys(
            ("Dwelling", "NormallyLocked", "BuildingEntry", "Approved"), "IfcBoolean"
        ),
    ),
    "basis": (
        "IfcBuilding",
        "OregonEnergyBasis",
        ("computerPath", "voltageDropBasis", "powerAlternative"),
        dict.fromkeys(
            ("UsesComputerPath", "UsesVoltageDrop", "UsesPowerAlternative"),
            "IfcBoolean",
        ),
    ),
    "outlet": (
        "IfcOutlet",
        "OregonOutletReview",
        ("outletException", "outletControl"),
        dict.fromkeys(
            ("DesignatedContinuous", "ControlHazard", "Automatic", "CreditClaim"),
            "IfcBoolean",
        ),
    ),
    "monitoring": (
        "IfcBuilding",
        "OregonMonitoring",
        ("electricMonitoring", "buildingMonitoring"),
        {"AllocationConfirmed": "IfcBoolean"},
    ),
}
DATA_KINDS = {
    "hvac": {"AIRCONDITIONING", "CHILLEDWATER", "HEATING", "VENTILATION"},
    "power": {"ELECTRICAL"},
}


def energy_building(element, a, trace):
    """Restrict story and credit lookups to the actual containing building."""
    (link,) = element.ContainedInStructure
    storey = link.RelatingStructure
    require(storey.is_a("IfcBuildingStorey"), "verify direct storey containment")
    (parent,) = storey.Decomposes
    building = parent.RelatingObject
    require(
        building.is_a("IfcBuilding") and building.GlobalId == a["building"],
        "verify the associated building",
    )
    trace["building"] = building.GlobalId
    trace["storey"] = storey.GlobalId
    return building


def energy_stories(building, a, trace):
    levels = [s for link in building.IsDecomposedBy for s in link.RelatedObjects]
    ids = [s.GlobalId for s in levels]
    require(
        ids
        and len(set(ids)) == len(ids)
        and isinstance(a["stories"], list)
        and sorted(a["stories"]) == sorted(ids)
        and a.get("storiesConfirmed") is True,
        "verify the legal story inventory",
    )
    require(
        all(
            s.is_a("IfcBuildingStorey")
            and s.CompositionType == "ELEMENT"
            and not any(
                z.is_a("IfcBuildingStorey")
                for link in s.IsDecomposedBy
                for z in link.RelatedObjects
            )
            for s in levels
        ),
        "verify one complete storey per legal story",
    )
    trace["stories"] = ids
    return len(ids)


def energy_schedule(building, a, trace):
    classification = {}
    value = credit_total(building, a, classification, trace.setdefault("schedule", {}))
    return dict(classification, earnedCredits=value, scheduleConfirmed=True)


def outlet_link(outlet, a, trace):
    controls = [
        c for rel in outlet.HasControlElements for c in rel.RelatedControlElements
    ]
    ids = [c.GlobalId for c in controls]
    trace["devices"] = ids
    require(
        isinstance(a["devices"], list)
        and sorted(ids) == sorted(a["devices"])
        and len(ids) == len(set(ids))
        and all(c.is_a("IfcController") or c.is_a("IfcActuator") for c in controls),
        "reconcile all devices for the reviewed outlet",
    )
    return bool(ids)


def computer_rooms(system, profile, a, products, scale, context, trace):
    kinds = DATA_KINDS[profile]
    require(system.PredefinedType in kinds, "check distribution system type")
    anchor = products[a["anchor"]]
    require(
        anchor.is_a("IfcSpace") and a["anchor"] in a["rooms"],
        "verify a served computer room",
    )
    selected, _, _ = distribution_system(anchor, system.GlobalId, kinds, a, trace)
    require(selected == system, "reconcile service assignments")
    entries = a["rooms"]
    require(
        isinstance(entries, dict)
        and entries
        and set(entries) <= set(a["sections"])
        and a.get("groupConfirmed") is True,
        "verify the complete shared computer room group",
    )
    fields = {
        "ReviewedPath": "IfcLabel",
        "Verified": "IfcBoolean",
        "ComputerElection": "IfcBoolean",
        "DensityBasis": "IfcLabel",
    }
    r, _ = inspection_record(
        system,
        "OregonDataSystem",
        a["recordRef"],
        fields,
        trace.setdefault("review", {}),
    )
    require(r["densityBasis"] == a["densityBasis"], "verify the density units")
    rooms = []
    solids = []
    for guid, entry in sorted(entries.items()):
        obj = products[guid]
        detail = trace.setdefault("rooms", {}).setdefault(guid, {})
        record, _ = inspection_record(
            obj,
            "OregonComputerRoom",
            entry["recordRef"],
            {
                "PrimaryIT": "IfcBoolean",
                "Conditioned": "IfcBoolean",
                "LoadW": "IfcInteger",
            },
            detail,
        )
        require(
            record.get("primaryIT") is True and record.get("conditioned") is True,
            "confirm computer room classification and conditioned area",
        )
        x, y, z, t, w, d, h = box(obj, scale, context)
        if t % 2:
            w, d = d, w
        require(
            all(
                2 * abs(x - ox) >= w + ow
                or 2 * abs(y - oy) >= d + od
                or z >= oz + oh
                or oz >= z + h
                for ox, oy, oz, ow, od, oh in solids
            ),
            "reconcile overlapping conditioned spaces",
        )
        solids.append((x, y, z, w, d, h))
        detail["areaUm2"] = str(w * d)
        rooms.append(
            {
                "areaUm2": energy_point(w * d, entry["areaErrorUm2"]),
                "loadW": energy_point(record["loadW"], entry["loadErrorW"]),
            }
        )
    r.update(
        rooms=rooms,
        otherLoads=set(entries) != set(a["sections"]),
        basisConfirmed=a.get("basisConfirmed"),
    )
    return r


def energy_system_reviews(entries, model, products, scale, context, confirmed):
    facts, details = [], {}
    if not entries:
        return facts, details
    require(
        isinstance(entries, dict)
        and set(entries) <= SYSTEM_PROFILES.keys() | DATA_KINDS.keys(),
        "unknown energy system profile",
    )
    systems = model.by_type("IfcDistributionSystem")
    identified = {s.GlobalId: s for s in systems}
    require(
        all(identified)
        and len(identified) == len(systems)
        and not identified.keys() & products.keys(),
        "verify unique system identifiers",
    )
    for profile in (*SYSTEM_PROFILES, *DATA_KINDS):
        if profile not in entries:
            continue
        details[profile] = {}
        group = entries[profile]
        require(
            isinstance(group, dict) and group, "identify the energy review subjects"
        )
        for guid, a in sorted(group.items()):
            trace = details[profile][guid] = {}
            if profile in DATA_KINDS:
                rules = (
                    ("dataHVAC",)
                    if profile == "hvac"
                    else ("dedicatedPower", "dataPower")
                )
                require(guid in identified, "verify the reviewed system")
                try:
                    r = computer_rooms(
                        identified[guid], profile, a, products, scale, context, trace
                    )
                except VENTILATION_ERRORS as exc:
                    trace["problem"] = str(exc)
                    r = {}
            else:
                kind, pset, rules, fields = SYSTEM_PROFILES[profile]
                obj = products.get(guid)
                require(
                    obj is not None and obj.is_a(kind),
                    "verify the energy review subject",
                )
                try:
                    r, _ = inspection_record(obj, pset, a["recordRef"], fields, trace)
                    if profile == "door":
                        building = energy_building(obj, a, trace)
                        if r.get("dwelling") is not False:
                            try:
                                r["stories"] = energy_stories(building, a, trace)
                            except VENTILATION_ERRORS as exc:
                                trace["storyProblem"] = str(exc)
                    elif profile == "monitoring":
                        r.update(energy_schedule(obj, a, trace))
                    elif profile == "outlet":
                        require(
                            obj.PredefinedType == "POWEROUTLET",
                            "expected a power outlet",
                        )
                        building = energy_building(obj, a, trace)
                        if r.get("creditClaim") is True:
                            try:
                                r.update(energy_schedule(building, a, trace))
                                r["allocationConfirmed"] = a.get("allocationConfirmed")
                            except VENTILATION_ERRORS as exc:
                                trace["scheduleProblem"] = str(exc)
                        r["linked"] = outlet_link(obj, a, trace)
                except VENTILATION_ERRORS as exc:
                    trace["problem"] = str(exc)
                    r = {}
            r.update(
                recordRef=a.get("recordRef"),
                recordConfirmed=a.get("recordConfirmed"),
                inventoryConfirmed=a.get("inventoryConfirmed"),
            )
            for rule in rules:
                fact = base_fact(a, guid, rule, "determination", confirmed)
                fact["energySystemReview"] = r
                facts.append(fact)
    return facts, details


ENERGY_PROFILES = {
    "packaged": (
        "IfcUnitaryEquipment",
        "OregonPackagedHeat",
        ("packagedSupplemental", "packagedFirstStage", "packagedSelection"),
        {
            "NewBuilding": "IfcBoolean",
            "HeatBasis": "IfcLabel",
            "SelectionTable": "IfcLabel",
            "PumpFirst": "IfcBoolean",
        },
        (
            "CoolingBtuH",
            "SupplementalBtuH",
            "ResistanceBtuH",
            "SupplementalW",
            "ResistanceW",
        ),
    ),
    "zone": (
        "IfcSpace",
        "OregonZoneTest",
        ("zoneShutoff",),
        {"Uses621": "IfcBoolean", "SystemId": "IfcIdentifier"},
        ("HeatingMK", "CoolingMK", "SpaceMK"),
    ),
    "dwelling": (
        "IfcSpace",
        "OregonDwellingVentilation",
        ("dwellingRecovery", "sharedRecovery"),
        {
            "Nontransient": "IfcBoolean",
            "SystemId": "IfcIdentifier",
            "OutdoorRecovery": "IfcBoolean",
            "SharedVerified": "IfcBoolean",
        },
        ("RequiredMilliCfm",),
    ),
    "radiant": (
        "IfcSpace",
        "OregonRadiantReview",
        ("radiantFootprint", "radiantControls"),
        {
            "OccupiedSpot": "IfcBoolean",
            "Automatic": "IfcBoolean",
            "ControlPath": "IfcLabel",
            "ControlVerified": "IfcBoolean",
        },
        (),
    ),
}


def energy_point(value, error):
    require(
        type(error) is int and error >= 0,
        "confirm absolute error for each rating or measurement",
    )
    return {"value": int(value), "error": error + int(value != int(value))}


def rectangle_union(rects):
    """Exact area of a union of axis-aligned rectangles in the space frame."""
    xs = sorted({edge for x0, x1, _, _ in rects for edge in (x0, x1)})
    area = 0
    for index, left in enumerate(xs[:-1]):
        right = xs[index + 1]
        intervals = sorted(
            (a, b) for x0, x1, a, b in rects if x0 <= left and x1 >= right
        )
        top = None
        for a, b in intervals:
            start = a if top is None else max(a, top)
            if b > start:
                area += (right - left) * (b - start)
                top = b
    return area


def radiant_survey(space, a, scale, context, trace):
    floor = box(space, scale, context)
    w, d = floor[4:6]
    zones = [z for rel in space.IsDecomposedBy for z in rel.RelatedObjects]
    ids = [z.GlobalId for z in zones]
    require(
        ids
        and len(set(ids)) == len(ids)
        and isinstance(a["spots"], list)
        and sorted(ids) == sorted(a["spots"]),
        "confirm all occupied spot footprints",
    )
    rects = []
    for z in zones:
        require(
            z.is_a("IfcSpace")
            and z.PredefinedType == "USERDEFINED"
            and z.ObjectType == "RadiantSpot"
            and not z.IsDecomposedBy,
            "expected leaf radiant spot spaces",
        )
        x, y, dz, width, depth, height = local_box(floor, box(z, scale, context))
        require(
            dz == 0
            and height <= floor[6]
            and 2 * abs(x) + width <= w
            and 2 * abs(y) + depth <= d,
            "verify heating footprint within the common floor",
        )
        rects.append((x - width / 2, x + width / 2, y - depth / 2, y + depth / 2))
    trace["rectanglesUm"] = {
        guid: list(map(str, rect)) for guid, rect in zip(ids, rects)
    }
    return {
        "floorUm2": energy_point(w * d, a["errors"]["FloorUm2"]),
        "heatedUm2": energy_point(rectangle_union(rects), a["errors"]["HeatedUm2"]),
    }


def ventilation_sample(parts, count, a, trace):
    require(count == 1, "use a dedicated zone supply system for the sample")
    terminals = {q.GlobalId: q for q in parts if q.is_a("IfcAirTerminal")}
    errors = a["outletErrorsMlps"]
    require(
        terminals and isinstance(errors, dict) and set(terminals) == set(errors),
        "confirm every supply outlet",
    )
    flows = []
    for guid, outlet in sorted(terminals.items()):
        reading, _ = inspection_record(
            outlet,
            "OregonSupplySample",
            a["recordRef"],
            {"FlowMlps": "IfcInteger"},
            trace.setdefault(guid, {}),
        )
        flows.append(energy_point(reading["flowMlps"], errors[guid]))
    return flows


def energy_hvac_reviews(entries, model, products, scale, context, confirmed):
    facts, details = [], {}
    if not entries:
        return facts, details
    require(
        isinstance(entries, dict) and set(entries) <= ENERGY_PROFILES.keys(),
        "unknown energy review",
    )
    systems = model.by_type("IfcDistributionSystem")
    ids = {s.GlobalId for s in systems}
    require(
        all(ids) and len(ids) == len(systems) and not ids.intersection(products),
        "verify unique distribution system identifiers",
    )
    for profile, (kind, pset, rules, fields, points) in ENERGY_PROFILES.items():
        if profile not in entries:
            continue
        group = entries[profile]
        require(
            isinstance(group, dict) and group,
            "identify the subjects of the energy review",
        )
        details[profile] = {}
        for guid, a in sorted(group.items()):
            obj = products.get(guid)
            require(
                obj is not None and obj.is_a(kind), "verify energy subject and IFC type"
            )
            trace = details[profile][guid] = {}
            try:
                r, _ = inspection_record(
                    obj,
                    pset,
                    a["recordRef"],
                    dict(fields, **dict.fromkeys(points, "IfcInteger")),
                    trace,
                )
                for name in points:
                    key = name[0].lower() + name[1:]
                    if key not in r:
                        continue
                    v = r.pop(key)
                    if name.startswith(("Supplemental", "Resistance")):
                        suffix = {"Btu/h": "BtuH", "W": "W"}[r["heatBasis"]]
                        require(
                            name.endswith(suffix), "inconsistent heating rating units"
                        )
                        key = key[: -len(suffix)]
                    r[key] = energy_point(v, a["errors"][name])
                if profile == "packaged":
                    require(
                        a["heatBasis"] == r["heatBasis"],
                        "reconcile the heating rating basis",
                    )
                    r["basisConfirmed"] = a.get("basisConfirmed")
                elif profile == "radiant":
                    try:
                        r.update(radiant_survey(obj, a, scale, context, trace))
                    except VENTILATION_ERRORS as exc:
                        trace["surveyProblem"] = str(exc)
                else:
                    _, parts, count = distribution_system(
                        obj,
                        r.pop("systemId"),
                        {"VENTILATION"},
                        a["air"],
                        trace.setdefault("air", {}),
                    )
                    require(
                        all(
                            m.is_a()
                            in {
                                "IfcFan",
                                "IfcDuctSegment",
                                "IfcDuctFitting",
                                "IfcDamper",
                                "IfcAirTerminal",
                                "IfcAirToAirHeatRecovery",
                            }
                            for m in parts
                        ),
                        "resolve unsupported ventilation equipment",
                    )
                    if profile == "zone":
                        r["supplyMlps"] = ventilation_sample(
                            parts, count, a, trace.setdefault("outlets", {})
                        )
                    else:
                        # Reviewer confirms one complete space per dwelling and all
                        # recovery devices are individually represented.
                        r["dwellings"] = count
                        r["recoveryUnits"] = sum(
                            1 for m in parts if m.is_a("IfcAirToAirHeatRecovery")
                        )
            except VENTILATION_ERRORS as exc:
                trace["problem"] = str(exc)
                r = {}
            r.update(
                recordConfirmed=a.get("recordConfirmed"),
                inventoryConfirmed=a.get("inventoryConfirmed"),
                recordRef=a.get("recordRef"),
            )
            for rule in rules:
                fact = base_fact(a, guid, rule, "determination", confirmed)
                fact["energyHVACReview"] = r
                facts.append(fact)
    return facts, details


def garage_fans(members, refs, project, trace):
    fans = {m.GlobalId: m for m in members if m.is_a("IfcFan")}
    require(
        all(
            m.is_a("IfcFan")
            or m.is_a("IfcDuctSegment")
            or m.is_a("IfcDuctFitting")
            or m.is_a("IfcAirTerminal")
            or m.is_a("IfcDamper")
            for m in members
        ),
        "verify all fan motors and passive air components",
    )
    require(
        fans and isinstance(refs, dict) and set(fans) == set(refs),
        "match every fan to its motor record",
    )
    ratings = []
    for guid, fan in sorted(fans.items()):
        detail = trace[guid] = {}
        a = refs[guid]
        item, _ = inspection_record(
            fan, "OregonFanRating", a["recordRef"], {"MilliHp": "IfcInteger"}, detail
        )
        try:
            item.update(garage_measurements(fan, project, a["errorsMilliW"], detail))
        except VENTILATION_ERRORS as exc:
            detail["powerProblem"] = str(exc)
        ratings.append(item)
    return fans, ratings


def garage_links(fans, devices, trace):
    controllers = {m for m in devices if m.is_a("IfcController")}
    sensors = {
        m
        for m in devices
        if m.is_a("IfcSensor") and m.PredefinedType in ("COSENSOR", "GASSENSOR")
    }
    require(
        controllers and controllers | sensors == set(devices),
        "resolve the garage controls and contaminant sensors",
    )
    linked = set()
    for guid, fan in fans.items():
        links = [
            c for rel in fan.HasControlElements for c in rel.RelatedControlElements
        ]
        require(
            len(links) == len(set(links))
            and set(links) <= set(devices)
            and set(links) & controllers,
            "verify every fan controller assignment",
        )
        trace[guid] = sorted(c.GlobalId for c in links)
        linked.update(links)
    require(linked == set(devices), "verify controls and sensors against the fan links")
    require(
        all(
            rel.RelatingFlowElement.GlobalId in fans
            for c in linked
            for rel in c.AssignedToFlowElement
        ),
        "resolve devices assigned outside this ventilation system",
    )
    return bool(sensors)


def garage_reviews(entries, model, products, project, confirmed):
    if not entries:
        return [], {}
    systems = model.by_type("IfcDistributionSystem")
    ids = {s.GlobalId for s in systems}
    require(
        all(ids) and len(ids) == len(systems) and not ids.intersection(products),
        "verify unique system identifiers",
    )
    fields = {
        "AirSystemId": "IfcIdentifier",
        "ControlSystemId": "IfcIdentifier",
        "AutomaticDetection": "IfcBoolean",
        "AutomaticControl": "IfcBoolean",
        "MechanicalEdition": "IfcLabel",
        "MechanicalVerified": "IfcBoolean",
        "FlowBasisConfirmed": "IfcBoolean",
        "HalfFlowConfirmed": "IfcBoolean",
    }
    facts, details = [], {}
    for guid, a in sorted(entries.items()):
        space = products.get(guid)
        require(
            space is not None and space.is_a("IfcSpace"),
            "identify a parking garage section",
        )
        trace = details[guid] = {}
        record = {}
        try:
            record, _ = inspection_record(
                space, "OregonGarageReview", a.get("recordRef"), fields, trace
            )
            air, parts, record["airSections"] = distribution_system(
                space,
                record.pop("airSystemId"),
                AIR_TYPES,
                a["air"],
                trace.setdefault("air", {}),
            )
            fans, record["fans"] = garage_fans(
                parts, a["fanRefs"], project, trace.setdefault("fans", {})
            )
            try:
                record.update(
                    garage_measurements(
                        air, project, a["errorsMlps"], trace["air"], flow=True
                    )
                )
            except VENTILATION_ERRORS as exc:
                trace["flowProblem"] = str(exc)
            try:
                _, devices, record["controlSections"] = distribution_system(
                    space,
                    record.pop("controlSystemId"),
                    {"CONTROL"},
                    a["controls"],
                    trace.setdefault("controls", {}),
                )
                record["sensorsLinked"] = garage_links(
                    fans, devices, trace.setdefault("links", {})
                )
                record["controlsLinked"] = True
            except VENTILATION_ERRORS as exc:
                trace["controlProblem"] = str(exc)
        except VENTILATION_ERRORS as exc:
            trace["problem"] = str(exc)
            record = {}
        record.update(
            recordRef=a.get("recordRef"),
            recordConfirmed=a.get("recordConfirmed"),
            inventoryConfirmed=a.get("inventoryConfirmed"),
        )
        for rule in GARAGE_RULES:
            fact = base_fact(a, guid, rule, "determination", confirmed)
            fact["garageReview"] = record
            facts.append(fact)
    return facts, details


REPAIR_RULES = {"criticalRepair", "snowRepair", "gravityRetrofit", "alteredCapacity"}
GRAVITY_ELEMENTS = {
    "IfcBeam",
    "IfcColumn",
    "IfcMember",
    "IfcSlab",
    "IfcWall",
    "IfcFooting",
    "IfcPile",
}


def repair_forces(obj, project, errors, trace):
    """Bind every force to an explicit absolute error, including unit conversion."""
    definition = occurrence_set(obj, "OregonGravityForces", "IfcPropertySet")
    trace["forces"] = definition.GlobalId
    values = named_values(definition.HasProperties)
    require(
        isinstance(errors, dict)
        and set(values) == set(errors)
        and set(values) <= {"Existing", "PriorDemand", "Demand", "Proposed"},
        "verify forces and error inventory",
    )
    forces = {}
    for key, prop in values.items():
        error = errors[key]
        require(
            type(error) is int and error >= 0,
            "supply a nonnegative force error in newtons",
        )
        value = force_newtons(prop, project, trace)
        rounding = int(value != int(value))
        trace[key]["roundingN"] = rounding
        forces[key[0].lower() + key[1:]] = {"n": int(value), "errorN": error + rounding}
    return forces


def gravity_receivers(obj, project, refs, trace):
    # Relationship order does not establish load direction. Check every
    # adjacent element against the engineer's signed classification.
    neighbors = {}
    for edge in (*obj.ConnectedTo, *obj.ConnectedFrom):
        member = (
            edge.RelatedElement if edge.RelatingElement == obj else edge.RelatingElement
        )
        require(
            edge.is_a() == "IfcRelConnectsElements"
            and member != obj
            and member.GlobalId not in neighbors,
            "resolve ambiguous structural connections",
        )
        neighbors[member.GlobalId] = (member, edge)
    require(
        isinstance(refs, dict) and set(neighbors) == set(refs),
        "verify all gravity connections",
    )
    receivers = []
    for guid, (member, edge) in sorted(neighbors.items()):
        detail = trace[guid] = {"edge": edge.GlobalId}
        a = refs[guid]
        review, _ = inspection_record(
            member,
            "OregonGravityReceiver",
            a["recordRef"],
            {
                "SourceId": "IfcIdentifier",
                "Receives": "IfcBoolean",
                "Undamaged": "IfcBoolean",
                "Retrofit": "IfcBoolean",
            },
            detail,
        )
        require(review.pop("sourceId") == obj.GlobalId, "verify transfer source")
        if review.get("receives") is True:
            require(member.is_a() in GRAVITY_ELEMENTS, "unsupported gravity receiver")
            if review.get("undamaged") is True:
                review.update(repair_forces(member, project, a["errorsN"], detail))
        receivers.append(review)
    return receivers


def repair_reviews(entries, products, project, confirmed):
    facts, details = [], {}
    fields = dict.fromkeys(
        (
            "Substantial",
            "Dangerous",
            "SnowRelated",
            "SnowVerified",
            "CertificateValid",
            "CertificateBasisVerified",
            "NewConstructionVerified",
            "GravityMember",
            "Retrofit",
        ),
        "IfcBoolean",
    )
    fields.update(
        SnowBasis="IfcLabel", CertificateRef="IfcIdentifier", Method="IfcLabel"
    )
    for guid, a in sorted(entries.items()):
        obj = products.get(guid)
        require(
            obj is not None and obj.is_a() in GRAVITY_ELEMENTS,
            "identify the structural element",
        )
        checks = a.get("checks")
        require(
            isinstance(checks, list)
            and checks
            and len(checks) == len(set(checks))
            and set(checks) <= REPAIR_RULES,
            "select unique repair or alteration checks",
        )
        trace = details[guid] = {}
        try:
            record, _ = inspection_record(
                obj, "OregonRepairReview", a.get("recordRef"), fields, trace
            )
        except (KeyError, ValueError, TypeError, AttributeError, IndexError) as exc:
            trace["problem"] = str(exc)
            record = {}
        record.update(
            recordRef=a.get("recordRef"),
            recordConfirmed=a.get("recordConfirmed"),
            basisConfirmed=a.get("basisConfirmed"),
            inventoryConfirmed=a.get("inventoryConfirmed"),
        )
        if set(checks) - {"snowRepair"} and "errorsN" in a:
            try:
                record.update(repair_forces(obj, project, a["errorsN"], trace))
            except (KeyError, ValueError, TypeError, AttributeError, IndexError) as exc:
                trace["forceProblem"] = str(exc)
        if "gravityRetrofit" in checks and record.get("substantial") is True:
            try:
                record["receivers"] = gravity_receivers(
                    obj, project, a["receiverRefs"], trace.setdefault("receivers", {})
                )
            except (KeyError, ValueError, TypeError, AttributeError, IndexError) as exc:
                trace["receiverProblem"] = str(exc)
        for rule in checks:
            fact = base_fact(a, guid, rule, "determination", confirmed)
            fact.update(
                repairReview=record, alterationSection=a.get("alterationSection")
            )
            facts.append(fact)
    return facts, details


INTERFACE_GROUPS = {
    "hvacEnergy": "Energy",
    "gasInterface": "Gas",
    "electricalInterface": "Electrical",
    "plumbingInterface": "Plumbing",
    "rodentEntry": "Enclosure",
}


def port_owner(port):
    owners = [r.RelatingObject for r in port.Nests] + [
        r.RelatedElement for r in port.ContainedIn
    ]
    require(
        len(owners) == 1 and owners[0].is_a("IfcDistributionElement"),
        "identify a unique port owner",
    )
    for rel in port.HasAssignments:
        if rel.is_a("IfcRelAssignsToGroup") and rel.RelatingGroup.is_a(
            "IfcDistributionSystem"
        ):
            require(
                rel.RelatingGroup.PredefinedType == port.SystemType,
                "reconcile port and assigned distribution system",
            )
    return owners[0]


def port_pairing(obj, refs, trace):
    """Keep graph identity and STEP references in the private extraction only."""
    ports = [
        p for rel in obj.IsNestedBy for p in rel.RelatedObjects if p.is_a("IfcPort")
    ]
    ports.extend(rel.RelatingPort for rel in obj.HasPorts)
    require(
        isinstance(refs, dict)
        and len(ports) == len(refs)
        and {p.GlobalId for p in ports} == set(refs),
        "reconcile the entire port inventory",
    )
    links = []
    for port in sorted(ports, key=lambda p: p.GlobalId):
        detail = trace[port.GlobalId] = {}
        require(
            port.is_a("IfcDistributionPort") and port_owner(port) == obj,
            "resolve distribution port ownership",
        )
        edges = list(port.ConnectedTo) + list(port.ConnectedFrom)
        require(len(edges) == 1, "identify one connected peer")
        edge = edges[0]
        peer = edge.RelatedPort if edge.RelatingPort == port else edge.RelatingPort
        require(
            peer.is_a("IfcDistributionPort")
            and len(peer.ConnectedFrom) + len(peer.ConnectedTo) == 1,
            "resolve the peer connection",
        )
        owner = port_owner(peer)
        review, _ = inspection_record(
            port,
            "OregonPortReview",
            refs[port.GlobalId],
            {
                "PeerId": "IfcIdentifier",
                "PeerElementId": "IfcIdentifier",
                "Service": "IfcLabel",
                "Accepted": "IfcBoolean",
            },
            detail,
        )
        require(
            owner != obj
            and review["peerId"] == peer.GlobalId
            and review["peerElementId"] == owner.GlobalId,
            "verify the reviewed peer and equipment",
        )
        detail.update(peer=peer.GlobalId, element=owner.GlobalId, edge=edge.GlobalId)
        require(
            all(
                (
                    port.PredefinedType,
                    port.SystemType,
                    port.FlowDirection,
                    peer.PredefinedType,
                    peer.SystemType,
                    peer.FlowDirection,
                    review["service"].strip(),
                )
            ),
            "identify both port types, systems, directions and service",
        )
        links.append(
            {
                "medium": port.PredefinedType,
                "system": port.SystemType,
                "flow": port.FlowDirection,
                "peerMedium": peer.PredefinedType,
                "peerSystem": peer.SystemType,
                "peerFlow": peer.FlowDirection,
                "service": review["service"],
                "accepted": review.get("accepted"),
            }
        )
    return links


def enclosing_walls(space, refs, trace):
    walls = {}
    for boundary in space.BoundedBy:
        obj = boundary.RelatedBuildingElement
        require(
            boundary.PhysicalOrVirtualBoundary == "PHYSICAL" and obj is not None,
            "resolve every space boundary",
        )
        if obj.is_a("IfcWall"):
            walls[obj.GlobalId] = obj
        else:
            require(
                any(
                    obj.is_a(t) for t in ("IfcSlab", "IfcDoor", "IfcWindow", "IfcRoof")
                ),
                "review unclassified enclosing elements",
            )
    require(
        isinstance(refs, dict) and set(refs) == set(walls), "verify all enclosing walls"
    )
    values = []
    for guid, wall in sorted(walls.items()):
        detail = trace[guid] = {}
        review, _ = inspection_record(
            wall, "OregonWallReview", refs[guid], {"Protected": "IfcBoolean"}, detail
        )
        values.append(review["protected"])
    return values


def interface_reviews(entries, products, confirmed):
    facts, details = [], {}
    fields = dict.fromkeys(
        (
            "Regulated",
            "Hvac",
            "EnergyDesign",
            "EnergyInstallation",
            "HasWiring",
            "HasControls",
            "WiringAccepted",
            "ControlsAccepted",
            "GasEquipment",
            "GasVenting",
            "GasPiping",
            "GasApproval",
            "GasInstallation",
            "OccupiedUse",
            "FoodOrFeedUse",
            "BuildingProtected",
        ),
        "IfcBoolean",
    )
    for group in INTERFACE_GROUPS.values():
        fields[group + "ReviewRef"] = "IfcIdentifier"
        fields[group + "ReviewEdition"] = "IfcLabel"
    for guid, a in sorted(entries.items()):
        obj = products.get(guid)
        checks = a.get("checks")
        require(
            obj is not None
            and isinstance(checks, dict)
            and checks
            and set(checks) <= INTERFACE_GROUPS.keys(),
            "identify the subject and specialty checks",
        )
        space = obj.is_a("IfcSpace")
        require(
            (space and set(checks) == {"rodentEntry"})
            or (obj.is_a("IfcDistributionElement") and "rodentEntry" not in checks),
            "identify the space or mechanical equipment under review",
        )
        trace = details[guid] = {}
        try:
            record, _ = inspection_record(
                obj, "OregonInterfaceReview", a.get("recordRef"), fields, trace
            )
        except (KeyError, ValueError, TypeError, AttributeError, IndexError) as exc:
            record = {}
            trace["problem"] = str(exc)
        common = {
            key: value
            for key, value in record.items()
            if not key.endswith(("ReviewRef", "ReviewEdition"))
        }
        common.update(
            recordRef=a.get("recordRef"),
            recordConfirmed=a.get("recordConfirmed"),
            inventoryConfirmed=a.get("inventoryConfirmed"),
        )
        if common.get("regulated") is True:
            try:
                if space:
                    common["walls"] = enclosing_walls(
                        obj, a["wallRefs"], trace.setdefault("walls", {})
                    )
                elif set(checks) - {"hvacEnergy"}:
                    common["ports"] = port_pairing(
                        obj, a["portRefs"], trace.setdefault("ports", {})
                    )
            except (KeyError, ValueError, TypeError, AttributeError, IndexError) as exc:
                trace["problem"] = str(exc)
        for rule, governing in checks.items():
            prefix = INTERFACE_GROUPS[rule].lower()
            fact = base_fact(a, guid, rule, "determination", confirmed)
            fact["interfaceReview"] = dict(
                common,
                governingEdition=governing,
                reviewRef=record.get(prefix + "ReviewRef"),
                reviewEdition=record.get(prefix + "ReviewEdition"),
            )
            facts.append(fact)
    return facts, details


ACCESS_RULES = (
    "serviceDisruption",
    "removalFit",
    "dwellingAccess",
    "atticElectrical",
    "homeRemoval",
    "homeAtticPower",
    "homeUnderfloorPower",
)


def access_plans(obj, refs, detail):
    """Reconcile nominated plans with tasks actually assigned to this appliance."""
    tasks = [
        link.RelatingProcess
        for link in obj.HasAssignments
        if link.is_a("IfcRelAssignsToProcess")
        and link.RelatingProcess.is_a("IfcTask")
        and link.RelatingProcess.ObjectType == "ApplianceAccessPlan"
    ]
    require(
        isinstance(refs, dict)
        and tasks
        and sorted(refs) == sorted(t.GlobalId for t in tasks),
        "reconcile the assigned access tasks",
    )
    fields = dict.fromkeys(
        (
            "Feasible",
            "DisablesRating",
            "RemovesConstruction",
            "RemovesAppliance",
            "RemovesVenting",
            "RemovesUnrelatedPipe",
            "RemovesUnrelatedDuct",
        ),
        "IfcBoolean",
    )
    fields["Operation"] = "IfcLabel"
    trace = detail["tasks"] = {}
    plans = []
    for task in sorted(tasks, key=lambda t: t.GlobalId):
        step = trace[task.GlobalId] = {}
        plan, _ = inspection_record(
            task, "OregonAccessPlan", refs[task.GlobalId], fields, step
        )
        require(len(plan) == len(fields), "complete each work method assessment")
        plans.append(plan)
    return plans


def access_space(products, key, role):
    obj = products[key]
    require(
        obj.is_a("IfcSpace")
        and obj.PredefinedType == "USERDEFINED"
        and obj.ObjectType == role,
        "verify the role of the nominated survey volume",
    )
    return obj


def access_devices(obj, a, products, detail):
    """Only reviewed control edges qualify. Proximity is a field determination."""
    opening = access_space(products, a["opening"], "ApplianceAccessOpening")
    devices = {
        key: d
        for key, d in products.items()
        if d.is_a("IfcSwitchingDevice")
        or d.is_a("IfcLightFixture")
        or d.is_a("IfcOutlet")
    }
    refs = a["deviceRefs"]
    require(
        isinstance(refs, dict) and devices.keys() == refs.keys(),
        "reconcile the electrical inventory",
    )
    trace = detail["devices"] = {}
    lights, switches, outlets = {}, {}, []
    for key, d in sorted(devices.items()):
        step = trace[key] = {}
        switch = d.is_a("IfcSwitchingDevice")
        field = "AtOpening" if switch else "NearAppliance"
        record, _ = inspection_record(
            d,
            (
                "OregonUnderfloorDevice"
                if a["applianceLocation"] == "underfloor"
                else "OregonAtticDevice"
            ),
            refs[key],
            {
                field: "IfcBoolean",
                "ApplianceId": "IfcIdentifier",
                "OpeningId": "IfcIdentifier",
            },
            step,
        )
        require(
            record["applianceId"] == obj.GlobalId
            and record["openingId"] == opening.GlobalId,
            "device location review names another appliance or opening",
        )
        if switch:
            if record["atOpening"]:
                require(
                    d.PredefinedType
                    in (
                        "TOGGLESWITCH",
                        "DIMMERSWITCH",
                        "MOMENTARYSWITCH",
                        "SELECTORSWITCH",
                    ),
                    "verify the opening switch type",
                )
            switches[key] = record["atOpening"]
        elif d.is_a("IfcLightFixture"):
            lights[key] = record["nearAppliance"]
        else:
            require(
                d.PredefinedType not in (None, "USERDEFINED", "NOTDEFINED"),
                "classify the outlet",
            )
            if d.PredefinedType == "POWEROUTLET":
                outlets.append(record["nearAppliance"])
    indices = {key: i for i, key in enumerate(lights)}
    links = []
    for key in switches:
        switch = devices[key]
        require(
            not any(r.Name == "ControlsLuminaire" for r in switch.ConnectedFrom),
            "verify the control edge direction",
        )
        controls = [r for r in switch.ConnectedTo if r.Name == "ControlsLuminaire"]
        links.append([indices[r.RelatedElement.GlobalId] for r in controls])
        trace[key]["controls"] = [r.GlobalId for r in controls]
    return {
        "nearbyOutlets": outlets,
        "nearbyLights": list(lights.values()),
        "switchesAtOpening": list(switches.values()),
        "controls": links,
    }


def removal_path(guid, a, products, boxes, scale, context, detail, dwelling):
    """One straight, centered, fixed-orientation route to a clear door or hatch."""
    location = a["applianceLocation"]
    passage = access_space(products, a["route"], ROUTE_TYPES[location])
    aperture = access_space(products, a["opening"], "ApplianceAccessOpening")
    route = transverse_box(passage, a["widthAxis"], scale, context)
    opening = box(aperture, scale, context)
    require(
        not list(intrusions(route, boxes)) and not list(intrusions(opening, boxes)),
        "resurvey an unobstructed route and opening",
    )
    _, _, _, t, w, d, h = route
    x, y, z, bw, bd, bh = local_box(route, boxes[guid])
    require(
        x == 0 and 2 * abs(y) == d + bd and z < h and z + bh > 0,
        "center the route at the appliance and verify its endpoint",
    )
    ox, oy, oz, ow, od, oh = local_box(route, opening)
    require(
        ox == 0 and y * oy < 0 and 2 * abs(oy) == d + od,
        "align the opening with the far end of the passage",
    )
    horizontal = a["plane"] == "XY"
    if horizontal:
        require(
            not dwelling and (oz + oh == 0 or oz == h),
            "confirm a horizontal hatch at the route datum",
        )
        # Survey the space directly above a floor hatch or below a ceiling
        # hatch as well as the aperture through the slab itself.
        transfer = (opening[0], opening[1], route[2], t, ow, od, h)
        require(
            not list(intrusions(transfer, boxes)), "verify transfer space at the hatch"
        )
    else:
        plane = "YZ" if (opening[3] - t) % 2 else "XZ"
        require(
            a["plane"] == plane and oz == 0,
            "verify the vertical clear plane and common sill",
        )
    dims = {
        "bodyWidthUm": bw,
        "bodyDepthUm": bd,
        "bodyHeightUm": bh,
        "routeWidthUm": w,
        "routeHeightUm": h,
        "openingWidthUm": ow,
        "openingOtherUm": od if horizontal else oh,
    }
    if dwelling:
        floor = a["floor"]
        require(
            products[floor].is_a("IfcSlab") and z == 0,
            "confirm a floor-mounted unit and supporting slab",
        )
        service_profile(route, boxes, guid, a["serviceFace"], floor, detail)
        dims.update(serviceDepthUm=d, serviceHeightUm=h)
    error = a["errorUm"]
    require(type(error) is int and error >= 0, "supply the combined comparison error")
    # All lengths are rounded down. The difference of two discarded
    # fractional parts is strictly less than one micrometre in magnitude.
    rounding = int(any(n != int(n) for n in dims.values()))
    detail.update(
        route=passage.GlobalId,
        opening=aperture.GlobalId,
        roundingUm=rounding,
        dimensionsUm={k: str(v) for k, v in dims.items()},
    )
    result = {k: int(v) for k, v in dims.items()}
    result.update(openingHorizontal=horizontal, errorUm=error + rounding)
    return result


def access_reviews(entries, products, boxes, scale, context, confirmed, surveyed):
    facts, details = [], {}
    fields = dict.fromkeys(
        (
            "AlternativesComplete",
            "LocationsConfirmed",
            "ConnectionsConfirmed",
            "ElectricalReview",
            "LargestConfirmed",
            "OrientationConfirmed",
            "TransferConfirmed",
            "DwellingEligible",
            "AccessOpen",
            "Level",
            "ServiceSideConfirmed",
        ),
        "IfcBoolean",
    )
    fields.update(OpeningId="IfcIdentifier", RouteId="IfcIdentifier")
    for guid, a in sorted(entries.items()):
        require(
            guid in products and products[guid].is_a("IfcDistributionElement"),
            "identify the mechanical component under review",
        )
        obj = products[guid]
        rules = a.get("checks")
        require(
            isinstance(rules, list)
            and rules
            and len(set(rules)) == len(rules)
            and set(rules) <= set(ACCESS_RULES),
            "select each applicable service access check once",
        )
        trace = details[guid] = {}
        fields_ok = confirmed and a.get("inventoryConfirmed") is True
        try:
            review, _ = inspection_record(
                obj, "OregonAccessReview", a.get("recordRef"), fields, trace
            )
        except (KeyError, ValueError, TypeError, AttributeError, IndexError) as exc:
            fields_ok = False
            trace["problem"] = str(exc)
            review = {}
        for rule in rules:
            detail = trace[rule] = {}
            covered = fields_ok
            record = {
                "recordRef": a.get("recordRef"),
                "recordConfirmed": a.get("recordConfirmed"),
            }
            try:
                if rule == "serviceDisruption":
                    record["plans"] = access_plans(obj, a["taskRefs"], detail)
                    record["alternativesComplete"] = review.get("alternativesComplete")
                elif rule in (
                    "atticElectrical",
                    "homeAtticPower",
                    "homeUnderfloorPower",
                ):
                    location = (
                        "underfloor" if rule == "homeUnderfloorPower" else "attic"
                    )
                    if a.get("applianceLocation") == location:
                        require(
                            review["openingId"] == a["opening"],
                            "verify the reviewed passage opening",
                        )
                        e = access_devices(obj, a, products, detail)
                        for key in (
                            "locationsConfirmed",
                            "connectionsConfirmed",
                            "electricalReview",
                        ):
                            e[key] = review.get(key)
                        record["electrical"] = e
                else:
                    dwelling = rule == "dwellingAccess"
                    if dwelling:
                        record["dwellingEligible"] = review.get("dwellingEligible")
                    if not dwelling or record["dwellingEligible"] is True:
                        require(surveyed, "complete the coordinated obstruction survey")
                        require(
                            review["openingId"] == a["opening"]
                            and review["routeId"] == a["route"],
                            "verify the reviewed opening and passage",
                        )
                        path = removal_path(
                            guid, a, products, boxes, scale, context, detail, dwelling
                        )
                        for key in (
                            "largestConfirmed",
                            "orientationConfirmed",
                            "transferConfirmed",
                            "accessOpen",
                            "level",
                            "serviceSideConfirmed",
                        ):
                            path[key] = review.get(key)
                        record["path"] = path
            except (KeyError, ValueError, TypeError, AttributeError, IndexError) as exc:
                detail["problem"] = str(exc)
                covered = False
            fact = base_fact(a, guid, rule, "determination", covered)
            fact.update(
                newStructure=a.get("newStructure"),
                directAccessException=a.get("directAccessException"),
                accessReview=record,
                applianceLocation=a.get("applianceLocation"),
                unitBasis=a.get("unitBasis"),
            )
            facts.append(fact)
    return facts, details


INSTALLATION_RULES = (
    "installationTerms",
    "garageSeparation",
    "ignitionZone",
    "hydrogenInstallation",
    "plantProtection",
    "combustibleGap",
    "areaMarking",
)


def served_elsewhere(obj, detail):
    """Only direct system memberships with explicit space-level service areas."""
    (container,) = obj.ContainedInStructure
    host = container.RelatingStructure
    require(host.is_a("IfcSpace"), "identify the installation space")
    systems = [
        link.RelatingGroup
        for link in obj.HasAssignments
        if link.is_a("IfcRelAssignsToGroup") and link.RelatingGroup.is_a("IfcSystem")
    ]
    require(systems, "identify the serving systems")
    served = set()
    for system in systems:
        links = system.ServicesBuildings
        require(links, "missing system service relationships")
        for link in links:
            require(link.RelatedBuildings, "identify each served space")
            for area in link.RelatedBuildings:
                require(
                    area.is_a("IfcSpace"), "resolve service areas to individual spaces"
                )
                served.add(area.GlobalId)
    detail.update(
        host=host.GlobalId, systems=[s.GlobalId for s in systems], served=sorted(served)
    )
    return bool(served - {host.GlobalId})


def combustible_gaps(guid, boxes, a, detail):
    """Exact squared Euclidean distance between cardinal rectangular solids.
    A linear translation fills its swept prism. A swing enclosure need not."""
    inventory = a["objects"]
    require(
        isinstance(inventory, dict) and set(inventory) == boxes.keys() - {guid},
        "classify every other solid in the coordinated export",
    )
    error = a["errorUm"]
    require(type(error) is int and error >= 0, "verify relative measurement error")
    equipment = boxes[guid]
    width, depth, height = equipment[4:]
    gaps = []
    rounding = 0
    trace = detail["objects"] = {}
    for key, item in sorted(inventory.items()):
        if item == "noncombustible":
            continue
        solid = boxes[key]
        x, y, z, w, d, h = local_box(equipment, solid)
        if isinstance(item, dict):
            axis = item["slide"]
            travel = item["travelUm"]
            require(
                axis in ("+X", "-X", "+Y", "-Y", "+Z", "-Z")
                and type(travel) is int
                and travel > 0,
                "verify the full translation in the moving object's frame",
            )
            signed = travel if axis[0] == "+" else -travel
            dx, dy = rotate(
                signed if axis[1] == "X" else 0,
                signed if axis[1] == "Y" else 0,
                solid[3] - equipment[3],
            )
            dz = signed if axis[1] == "Z" else 0
            x, y, z = x + Fraction(dx, 2), y + Fraction(dy, 2), z + min(0, dz)
            w, d, h = w + abs(dx), d + abs(dy), h + abs(dz)
        else:
            require(item in ("fixed", "envelope"), "identify fixed or swept geometry")
        separation = (
            max(0, abs(x) - (width + w) / 2),
            max(0, abs(y) - (depth + d) / 2),
            max(0, z - height, -z - h),
        )
        squared = sum(n * n for n in separation)
        distance = isqrt(int(squared))
        rounding = max(rounding, int(distance * distance != squared))
        gaps.append({"distanceUm": distance, "exactSweep": item != "envelope"})
        trace[key] = {"index": len(gaps), "squaredUm": str(squared), "motion": item}
    detail["roundingUm"] = rounding
    return {
        "gaps": gaps,
        "errorUm": error + rounding,
        "inventoryConfirmed": a.get("inventoryConfirmed"),
    }


def installation_reviews(entries, products, boxes, confirmed, surveyed):
    fields = dict.fromkeys(
        (
            "ApprovalTerms",
            "ListingTerms",
            "ManualTerms",
            "OtherCodeTerms",
            "ManualOnSite",
            "FuelFired",
            "ParkingConnection",
            "GarageException",
            "Vestibule",
            "ElevatedSources",
            "IgnitionSource",
            "RestrictedArea",
            "OpenHazard",
            "Hydrogen",
            "GarageScope",
            "PlantRoom",
            "BuildingProtection",
            "HeatProducing",
            "PermanentMark",
            "MarkingApproved",
            "UniqueAsset",
            "IdentifiesAreas",
            "SameBasis",
            "Reduction",
            "UnrestrictedMotion",
        ),
        "IfcBoolean",
    )
    fields.update(
        Doorways="IfcInteger",
        VentilationPath="IfcLabel",
        CodeUm="IfcInteger",
        ListingUm="IfcInteger",
        ManualUm="IfcInteger",
    )
    facts, details = [], {}
    for guid, a in sorted(entries.items()):
        require(
            guid in products and products[guid].is_a("IfcDistributionElement"),
            "identify the installed distribution element",
        )
        obj = products[guid]
        detail = details[guid] = {}
        complete = confirmed and a.get("inventoryConfirmed") is True
        try:
            record, _ = inspection_record(
                obj, "OregonInstallationReview", a.get("recordRef"), fields, detail
            )
            record.update(
                recordRef=a["recordRef"], recordConfirmed=a.get("recordConfirmed")
            )
        except (KeyError, ValueError, TypeError, AttributeError, IndexError) as exc:
            detail["problem"] = str(exc)
            complete = False
            record = {}
        basis = {
            k: record.pop(k)
            for k in (
                "codeUm",
                "listingUm",
                "manualUm",
                "sameBasis",
                "reduction",
                "unrestrictedMotion",
            )
            if k in record
        }
        if complete and a.get("systemsConfirmed") is True:
            try:
                record["remoteService"] = served_elsewhere(obj, detail)
            except (ValueError, TypeError, AttributeError) as exc:
                detail["serviceProblem"] = str(exc)
        if complete and surveyed and record.get("heatProducing") is True:
            try:
                basis.update(combustible_gaps(guid, boxes, a, detail))
                record["clearance"] = basis
            except (KeyError, ValueError, TypeError, AttributeError, IndexError) as exc:
                detail["clearanceProblem"] = str(exc)
        for rule in INSTALLATION_RULES:
            fact = base_fact(
                a,
                guid,
                rule,
                "um" if rule == "combustibleGap" else "determination",
                complete,
            )
            fact["installationReview"] = record
            facts.append(fact)
    return facts, details


LOCATION_RULES = (
    "locationConditions",
    "hazardLocation",
    "fuelRoom",
    "combustionSource",
    "damageBarrier",
    "enclosureListing",
    "outdoorLocation",
    "shaftIntrusion",
    "careAppliance",
)


def location_probe(space, region, obj, boxes):
    """Signed distances to the six room planes. Lean checks the error band."""
    x, y, z, w, d, h = local_box(region, boxes[obj.GlobalId])
    width, depth, height = region[4:]
    margin = min((width - w) / 2 - abs(x), (depth - d) / 2 - abs(y), z, height - z - h)
    overlap = min((width + w) / 2 - abs(x), (depth + d) / 2 - abs(y), z + h, height - z)
    links = obj.ContainedInStructure
    require(len(links) <= 1, "ambiguous spatial containment")
    return {
        "marginUm": int(margin),
        "overlapUm": int(overlap),
        "assigned": any(link.RelatingStructure == space for link in links),
    }, int(margin != int(margin) or overlap != int(overlap))


def enclosure_doors(space, region, boxes, refs, trace, error):
    doors = [
        r
        for r in space.BoundedBy
        if r.RelatedBuildingElement and r.RelatedBuildingElement.is_a("IfcDoor")
    ]
    require(
        isinstance(refs, dict)
        and sorted(refs) == sorted(r.RelatedBuildingElement.GlobalId for r in doors),
        "reconcile enclosure door inventory",
    )
    records = []
    for rel in sorted(doors, key=lambda r: r.RelatedBuildingElement.GlobalId):
        door = rel.RelatedBuildingElement
        key = door.GlobalId
        info = trace[key] = {"relationship": rel.GlobalId}
        x, y, z, w, d, h = local_box(region, boxes[key])
        width, depth, height = region[4:]
        # A door must cross a vertical room face, not just share a boundary label.
        across = (
            abs(2 * abs(x) - width) + 2 * error <= w
            and 2 * abs(y) + 2 * error < depth + d
        )
        along = (
            abs(2 * abs(y) - depth) + 2 * error <= d
            and 2 * abs(x) + 2 * error < width + w
        )
        require(
            rel.PhysicalOrVirtualBoundary == "PHYSICAL"
            and (across or along)
            and z + h > error
            and height - z > error,
            "verify physical enclosure access",
        )
        record, _ = inspection_record(
            door,
            "OregonEnclosureDoor",
            refs[key],
            dict.fromkeys(("Solid", "WeatherStripped", "ApprovedCloser"), "IfcBoolean"),
            info,
        )
        records.append(record)
    return records


def combustion_intakes(obj, a, detail):
    """A reviewed upstream link identifies an intake, not the nearest grille."""
    connections = [
        rel
        for rel in (*obj.ConnectedFrom, *obj.ConnectedTo)
        if rel.Name == "CombustionAirSource"
    ]
    ids = a.get("intakes")
    require(
        isinstance(ids, list)
        and len(ids) == len(set(ids))
        and sorted(ids) == sorted(rel.RelatingElement.GlobalId for rel in connections)
        and all(
            rel.RelatedElement == obj and rel.RelatingElement.is_a("IfcAirTerminal")
            for rel in connections
        ),
        "reconcile combustion-air sources",
    )
    ordered = sorted(connections, key=lambda rel: rel.RelatingElement.GlobalId)
    detail["intakes"] = [
        {"id": rel.RelatingElement.GlobalId, "relationship": rel.GlobalId}
        for rel in ordered
    ]
    return [rel.RelatingElement for rel in ordered]


def location_reviews(entries, products, boxes, scale, context, confirmed):
    facts, details = [], {}
    if not entries:
        return facts, details
    spaces = {k: o for k, o in products.items() if o.is_a("IfcSpace")}
    fields = dict.fromkeys(
        (
            "LocationConditions",
            "OtherLocationRules",
            "HazardListed",
            "HazardApproved",
            "DirectVent",
            "DirectAirPath",
            "ManufacturerAir",
            "Chapter7Air",
            "DamageExposure",
            "ApprovedBarrier",
            "EnclosureListed",
            "OutdoorListed",
            "OutdoorLabeled",
            "CareVerified",
        ),
        "IfcBoolean",
    )
    fields.update(Kind="IfcLabel", Fuel="IfcLabel")
    room_fields = dict.fromkeys(
        ("Hazardous", "CareCondition", "Dedicated"), "IfcBoolean"
    )
    room_fields["RoomUse"] = "IfcLabel"
    for guid, a in sorted(entries.items()):
        require(
            guid in products and products[guid].is_a("IfcDistributionElement"),
            "identify a mechanical distribution element",
        )
        obj = products[guid]
        detail = details[guid] = {"rooms": {}}
        complete = False
        try:
            record, _ = inspection_record(
                obj, "OregonLocationReview", a.get("recordRef"), fields, detail
            )
            require(
                not obj.is_a("IfcBoiler") or record.get("kind") == "boiler",
                "verify boiler classification",
            )
            refs = a["spaceRefs"]
            error = a["boundaryErrorUm"]
            require(
                type(error) is int
                and error >= 0
                and spaces
                and isinstance(refs, dict)
                and spaces.keys() == refs.keys(),
                "verify room inventory and relative error",
            )
            record.update(
                recordRef=a["recordRef"],
                recordConfirmed=a.get("recordConfirmed"),
                rooms=[],
            )
            rounding = 0
            regions = {}
            for key, space in sorted(spaces.items()):
                info = detail["rooms"][key] = {}
                room, _ = inspection_record(
                    space, "OregonLocationSpace", refs[key], room_fields, info
                )
                outdoor = room.get("roomUse") == "outdoor"
                require(
                    space.PredefinedType != "GFA"
                    and not (space.PredefinedType == "INTERNAL" and outdoor)
                    and not (space.PredefinedType == "EXTERNAL" and not outdoor),
                    "resolve contradictory or aggregate room classification",
                )
                region = regions[key] = box(space, scale, context)
                room["body"], extra = location_probe(space, region, obj, boxes)
                rounding = max(rounding, extra)
                if room.get("dedicated") is True:
                    info["doors"] = {}
                    try:
                        room["doors"] = enclosure_doors(
                            space,
                            region,
                            boxes,
                            a["doorRefs"][key],
                            info["doors"],
                            error,
                        )
                    except (
                        KeyError,
                        ValueError,
                        TypeError,
                        AttributeError,
                        IndexError,
                    ) as exc:
                        info["doorProblem"] = str(exc)
                record["rooms"].append(room)
            if a.get("airInventoryConfirmed") is True:
                try:
                    sources = combustion_intakes(obj, a, detail)
                    for key, room in zip(sorted(spaces), record["rooms"]):
                        room["intakes"] = []
                        for source in sources:
                            pair, extra = location_probe(
                                spaces[key], regions[key], source, boxes
                            )
                            room["intakes"].append(pair)
                            rounding = max(rounding, extra)
                    record["intakeCount"] = len(sources)
                except (
                    KeyError,
                    ValueError,
                    TypeError,
                    AttributeError,
                    IndexError,
                ) as exc:
                    detail["airProblem"] = str(exc)
            detail["roundingUm"] = rounding
            record["errorUm"] = error + rounding
            complete = confirmed and a.get("inventoryConfirmed") is True
        except (KeyError, ValueError, TypeError, AttributeError, IndexError) as exc:
            detail["problem"] = str(exc)
            record = {}
        for rule in LOCATION_RULES:
            fact = base_fact(a, guid, rule, "determination", complete)
            fact["locationReview"] = record
            facts.append(fact)
    return facts, details


STRUCTURE_RULES = (
    "structureSafety",
    "assemblyProtection",
    "woodAlteration",
    "engineeredWood",
    "trussApproval",
    "trussLoad",
    "coldFormedCut",
    "steelAlteration",
)


def structure_openings(host, refs, region, scale, context, trace):
    """Reconcile each host void and check positive overlap with its gross body."""
    voids = [rel.RelatedOpeningElement for rel in host.HasOpenings]
    require(
        isinstance(refs, dict) and sorted(refs) == sorted(o.GlobalId for o in voids),
        "verify the host opening inventory",
    )
    records = []
    for opening in sorted(voids, key=lambda o: o.GlobalId):
        key = opening.GlobalId
        detail = trace[key] = {}
        require(
            opening.is_a("IfcOpeningElement") and len(opening.VoidsElements) == 1,
            "verify a unique host for each opening",
        )
        shape = box(opening, scale, context)
        require(
            any(intrusions(region, {key: shape})), "opening does not intersect host"
        )
        detail["grossOpeningFrameUmAndQuarterTurns"] = list(map(str, shape))
        record, _ = inspection_record(
            opening,
            "OregonOpeningReview",
            refs[key],
            {"Penetration": "IfcBoolean", "Chapter7Protected": "IfcBoolean"},
            detail,
        )
        records.append(record)
    return records


def structure_loads(host, refs, trace):
    """One reviewed design contribution per connected equipment occurrence."""
    relations = [
        rel
        for rel in (*host.ConnectedTo, *host.ConnectedFrom)
        if rel.Name == "MechanicalLoad"
    ]
    require(
        isinstance(refs, dict)
        and sorted(refs) == sorted(rel.RelatedElement.GlobalId for rel in relations),
        "verify the complete mechanical load inventory",
    )
    loads = []
    for rel in sorted(relations, key=lambda r: r.RelatedElement.GlobalId):
        item = rel.RelatedElement
        require(
            rel.RelatingElement == host
            and item.is_a("IfcDistributionElement")
            and sum(r.Name == "MechanicalLoad" for r in item.ConnectedFrom) == 1,
            "verify one load path from each equipment item to the host",
        )
        key = item.GlobalId
        detail = trace[key] = {"relationship": rel.GlobalId}
        record, _ = inspection_record(
            item, "OregonTrussLoad", refs[key], {"DemandN": "IfcInteger"}, detail
        )
        loads.append(record["demandN"])
    return loads


def structure_reviews(entries, products, boxes, scale, context, confirmed):
    fields = dict.fromkeys(
        (
            "Truss",
            "NoWeakening",
            "FinalConditionSafe",
            "FloorCeiling",
            "RatingRequired",
            "WoodFramingVerified",
            "ManufacturerPermits",
            "DesignerConsidered",
            "WrittenConcurrence",
            "DesignerApproval",
            "LoadAdded",
            "BasisConfirmed",
            "CapacityVerified",
            "S240Verified",
            "S220Verified",
            "DesignerPrescribed",
        ),
        "IfcBoolean",
    )
    fields.update(Operation="IfcLabel", Framing="IfcLabel", AvailableN="IfcInteger")
    facts, details = [], {}
    for guid, a in sorted(entries.items()):
        require(
            guid in products
            and any(
                products[guid].is_a(cls)
                for cls in (
                    "IfcMember",
                    "IfcBeam",
                    "IfcColumn",
                    "IfcWall",
                    "IfcSlab",
                    "IfcPlate",
                    "IfcElementAssembly",
                )
            ),
            "identify the host for the mechanical alteration",
        )
        host = products[guid]
        detail = details[guid] = {"openings": {}, "loads": {}}
        complete = False
        try:
            record, _ = inspection_record(
                host, "OregonStructureReview", a.get("recordRef"), fields, detail
            )
            record.update(
                recordRef=a.get("recordRef"), recordConfirmed=a.get("recordConfirmed")
            )
            require(guid in boxes, "verify the gross host body")
            record["openings"] = structure_openings(
                host, a["openingRefs"], boxes[guid], scale, context, detail["openings"]
            )
            record["addedLoadsN"] = structure_loads(
                host, a["loadRefs"], detail["loads"]
            )
            complete = confirmed and a.get("inventoryConfirmed") is True
        except (KeyError, ValueError, TypeError, AttributeError, IndexError) as exc:
            detail["problem"] = str(exc)
            record = {}
        for rule in STRUCTURE_RULES:
            fact = base_fact(a, guid, rule, "determination", complete)
            fact["structureReview"] = record
            facts.append(fact)
    return facts, details


def equipment_reviews(entries, products, boxes, confirmed):
    """Read reviewed observations and bind a surveyed bottom to a signed datum."""
    fields = {
        group + "." + field: "IfcBoolean"
        for group, keys in EQUIPMENT_FLAGS.items()
        for field in keys
    }
    fields.update(
        dict.fromkeys(
            ("Fuel.MinimumW", "Fuel.MaximumW", "Fuel.InputW", "Fuel.ErrorW"),
            "IfcInteger",
        )
    )
    facts, details = [], {}
    for guid, a in sorted(entries.items()):
        require(guid in products, "unknown equipment review ID")
        obj = products[guid]
        require(
            obj.is_a("IfcEnergyConversionDevice")
            or obj.is_a()
            in (
                "IfcFan",
                "IfcPump",
                "IfcCompressor",
                "IfcSpaceHeater",
                "IfcUnitaryEquipment",
                "IfcEvaporativeCooler",
            ),
            "verify mechanical equipment class",
        )
        rules = a.get("checks", EQUIPMENT_REVIEWS)
        require(
            isinstance(rules, (tuple, list))
            and rules
            and len(set(rules)) == len(rules)
            and set(rules) <= set(EQUIPMENT_REVIEWS),
            "select distinct mechanical equipment checks",
        )
        detail = details[guid] = {}
        review = {}
        try:
            raw, _ = inspection_record(
                obj, "OregonEquipmentReview", a.get("recordRef"), fields, detail
            )
            review = {
                "recordRef": a["recordRef"],
                "recordConfirmed": a.get("recordConfirmed"),
            }
            parts = {}
            for key, value in raw.items():
                group, field = key.split(".", 1)
                if group == "component":
                    label, field = field.split(".")
                    parent = parts.setdefault(label, {})
                else:
                    parent = review.setdefault(group, {})
                parent[field[0].lower() + field[1:]] = value
            if "fuel" in review:
                review["fuel"]["altitudeLimitsVerified"] = a.get(
                    "altitudeLimitsVerified"
                )
            if "componentMarks" in rules:
                inventory = a.get("components")
                if (
                    isinstance(inventory, list)
                    and parts
                    and sorted(inventory) == sorted(parts)
                    and len({k.casefold() for k in parts}) == len(parts)
                ):
                    review.setdefault("plate", {}).update(
                        inventoryConfirmed=True,
                        components=[parts[k] for k in inventory],
                    )
                else:
                    detail["componentProblem"] = (
                        "reconcile all inspected electrical components"
                    )
            if "floodProtection" in rules:
                site = review.setdefault("site", {})
                offset = a.get("datumOffsetUm")
                error = a.get("bottomErrorUm")
                level = a.get("utilityLevelUm")
                if (
                    guid in boxes
                    and a.get("datumConfirmed") is True
                    and type(offset) is int
                    and type(level) is int
                    and type(error) is int
                    and error >= 0
                ):
                    raw_bottom = boxes[guid][2] + offset
                    rounded = int(raw_bottom)
                    extra = int(rounded != raw_bottom)
                    site.update(
                        bottomUm=rounded,
                        bottomErrorUm=error + extra,
                        datumConfirmed=True,
                        utilityLevelUm=level,
                    )
                    detail.update(modelBottomUm=str(boxes[guid][2]), roundingUm=extra)
                else:
                    detail["datumProblem"] = (
                        "verify lowest point, utility elevation, datum and error bound"
                    )
        except (KeyError, ValueError, IndexError, TypeError, AttributeError) as exc:
            detail["problem"] = str(exc)
            review = {}
        for rule in rules:
            fact = base_fact(a, guid, rule, "determination", confirmed)
            fact["equipmentReview"] = review
            facts.append(fact)
    return facts, details


def door_leaf_count(door):
    """Reconcile the opening with its type before accepting a leaf schedule."""
    if len(door.IsTypedBy) > 1:
        return 0
    operations = {door.OperationType}
    for rel in door.IsTypedBy:
        kind = rel.RelatingType
        if not (kind.is_a("IfcDoorType") or kind.is_a("IfcDoorStyle")):
            return 0
        operations.add(kind.OperationType)
    operations -= {None, "NOTDEFINED"}
    if len(operations) != 1:
        return 0
    operation = operations.pop()
    if operation.startswith("DOUBLE_DOOR_"):
        return 2
    if operation in ("SINGLE_SWING_LEFT", "SINGLE_SWING_RIGHT", "DOUBLE_SWING_LEFT", "DOUBLE_SWING_RIGHT"):
        return 1
    return 0


def exit_records(angles, entries, products, details, confirmed):
    facts = []
    for angle in angles:
        if angle["rule"] != "personnelOpening":
            continue
        key = angle["subject"]
        a = entries[key]
        if "doorSection" not in a:
            continue
        door = products[key]
        device = {}
        detail = details[key]["device"] = {}
        try:
            fields = {"Kind": "IfcLabel", "ForceBasis": "IfcLabel"}
            fields.update(
                dict.fromkeys(
                    (
                        "LeafUm",
                        "LeafErrorUm",
                        "ActuatorUm",
                        "ActuatorErrorUm",
                        "PeakMilli",
                        "ForceErrorMilli",
                        "ReachUm",
                        "ReachErrorUm",
                    ),
                    "IfcInteger",
                )
            )
            fields.update(
                dict.fromkeys(
                    (
                        "Ul305",
                        "Ul10c",
                        "Balanced",
                        "PushPad",
                        "LockInstalled",
                        "KeptLocked",
                        "QualifiedOnly",
                    ),
                    "IfcBoolean",
                )
            )
            device, _ = inspection_record(
                door, "OregonExitDevice", a.get("recordRef"), fields, detail
            )
            device.update(
                {
                    k: a.get(k)
                    for k in (
                        "recordConfirmed",
                        "singleLeaf",
                        "osscVerified",
                        "panicRequired",
                    )
                }
            )
            if (
                door_leaf_count(door) != 1
                or len(details[key].get("leaves", {})) > 1
            ):
                device["singleLeaf"] = False
        except (KeyError, ValueError, TypeError, AttributeError, IndexError) as exc:
            detail["problem"] = str(exc)
        rules = [
            "personnelHardware",
            "exitListing",
            "exitActuator",
            "exitForce",
            "balancedPad",
        ]
        if angle["doorSection"] in ("110.31(A)(4)", "450.43(C)"):
            rules.append("electricalLocks")
        for rule in rules:
            unit = "determination"
            if rule == "exitForce":
                unit = "milli-lbf" if device.get("forceBasis") == "US" else "mN"
            f = base_fact(a, key, rule, unit, confirmed)
            for field in (
                "doorSection",
                "designatedBatteryRoom",
                "transformerVault",
                "personnelDoor",
                "ratedAmps",
                "qualifyingDevices",
                "entranceAndEgress",
                "excludedDwelling",
                "unitBasis",
                "distanceUm",
                "distanceErrorUm",
            ):
                f[field] = angle.get(field)
            f["exitDevice"] = device
            facts.append(f)
    return facts


def lighting_records(entries, products, details, confirmed):
    facts = []
    for guid, a in sorted(entries.items()):
        if a["rule"] not in ("panelLighting", "highVoltageLighting"):
            continue
        if "reviewConfirmed" not in a:
            continue
        high = a["rule"] == "highVoltageLighting"
        detail = details[guid]["controls"] = {}
        record = {}
        try:
            obj = products[guid]
            require(obj.is_a("IfcSpace"), "identify working-space survey")
            record, groups = inspection_record(
                obj,
                "OregonWorkingControls",
                a.get("recordRef"),
                {"MaintenanceSafe": "IfcBoolean"},
                detail,
                groups=True,
            )
            record["reviewConfirmed"] = a.get("reviewConfirmed")
            inventory = a.get("groups")
            if (
                isinstance(inventory, list)
                and groups
                and sorted(inventory) == sorted(groups)
            ):
                record["independent"] = [groups[k] for k in sorted(groups)]
            else:
                detail["groupProblem"] = (
                    "reconcile the complete lighting group inventory"
                )
        except (KeyError, ValueError, TypeError, AttributeError, IndexError) as exc:
            detail["problem"] = str(exc)
            record = {}
        for rule in (
            ("highVoltageControls", "lightingService") if high else ("panelControls",)
        ):
            f = base_fact(a, guid, rule, "determination", confirmed)
            f["lightReview"] = record
            facts.append(f)
    return facts


def opening_facts(entries, products, boxes, scale, context, confirmed, items):
    """Read a complete schedule of verified angular travel, in millidegrees."""
    facts, details = [], {}
    for guid, a in sorted(entries.items()):
        require(guid in products, "unknown opening ID")
        obj = products[guid]
        panel = obj.is_a("IfcElectricDistributionBoard")
        require(panel or obj.is_a("IfcDoor"), "expected a panel or personnel door")
        rule = "panelOpening" if panel else "personnelOpening"
        f = base_fact(a, guid, rule, "millidegrees", confirmed)
        detail = {}
        try:
            if panel:
                equipment = items[guid]
                require(
                    equipment.get("rule", "panelDepth") == "panelDepth"
                    and equipment.get("scopeConfirmed") is True
                    and equipment.get("exceptionsCleared") is True
                    and bool(str(equipment.get("source") or "").strip()),
                    "confirm the ordinary panel scope and supporting evidence",
                )
                for key in (
                    "systemVolts",
                    "currentKind",
                    "unitBasis",
                    "energizedService",
                    "edition",
                ):
                    f[key] = equipment.get(key)
                prefix = "OpeningMilliDegrees."
            else:
                for key in (
                    "ratedAmps",
                    "qualifyingDevices",
                    "entranceAndEgress",
                    "excludedDwelling",
                    "unitBasis",
                ):
                    f[key] = a.get(key)
                f["doorSection"] = a.get("doorSection", "110.26(C)(3)")
                f["personnelDoor"] = a.get("personnelDoor")
                if f["doorSection"] in ("480.10(E)", "450.43(C)"):
                    f["designatedBatteryRoom"] = a.get("designatedBatteryRoom")
                    f["transformerVault"] = a.get("transformerVault")
                elif f["doorSection"] != "110.31(A)(4)":
                    space = a.get("workspace")
                    detail["workspace"] = space
                    area = products[space]
                    require(
                        area.is_a("IfcSpace")
                        and area.PredefinedType == "USERDEFINED"
                        and area.ObjectType == "PanelWorkingSpace"
                        and a.get("workspaceConfirmed") is True,
                        "identify and confirm the complete working-space footprint",
                    )
                    err = a.get("distanceErrorUm")
                    require(
                        type(err) is int and err >= 0,
                        "supply horizontal distance uncertainty",
                    )
                    gap, rounding = door_distance(
                        boxes[guid], box(area, scale, context)
                    )
                    f.update(distanceUm=gap, distanceErrorUm=err + rounding)
                    detail["distanceRoundingUm"] = rounding
                prefix = "EgressMilliDegrees."
            definition = occurrence_set(obj, "OregonOpeningTravel", "IfcPropertySet")
            detail["definition"] = definition.GlobalId
            props = named_values(definition.HasProperties)
            require(
                props and len({k.casefold() for k in props}) == len(props),
                "expected unique leaf identifiers",
            )
            angles = {}
            for name, prop in props.items():
                require(
                    name.startswith(prefix)
                    and name[len(prefix) :].strip()
                    and name == name.strip()
                    and prop.is_a("IfcPropertySingleValue")
                    and prop.Unit is None
                    and prop.NominalValue is not None
                    and prop.NominalValue.is_a("IfcInteger")
                    and 0 <= prop.NominalValue.wrappedValue <= 360000,
                    "invalid opening travel or direction",
                )
                angles[name] = {
                    "stepId": prop.id(),
                    "millidegrees": prop.NominalValue.wrappedValue,
                }
            detail["leaves"] = angles
            if not panel:
                require(
                    door_leaf_count(obj) == len(angles),
                    "reconcile all leaf measurements with the door and its operation type",
                )
            require(
                a.get("travelConfirmed") is True,
                "verify all leaves, installed stops, direction and swing clearance",
            )
            f["measured"] = min(v["millidegrees"] for v in angles.values())
        except (KeyError, ValueError, TypeError, AttributeError, IndexError) as exc:
            detail["problem"] = str(exc)
            f["coverageConfirmed"] = False
        details[guid] = detail
        facts.append(f)
    return facts, details


def passage_profile(region, boxes, centered_access=False):
    """At each obstruction underside, find the widest strip along the full route."""
    spans = list(intrusions(region, boxes))
    heights = {region[-1]} | {gap for _, _, _, gap in spans if gap > 0}
    candidates = []
    rounded = False
    for height in sorted(heights):
        if centered_access:
            width = strip_containing(
                region[4], (span for span in spans if span[3] < height), 0
            )
        else:
            width, _ = lane_width((*region[:-1], height), boxes)
        rounded |= height != int(height) or width != int(width)
        candidates.append({"widthUm": int(width), "heightUm": int(height)})
    return candidates, int(rounded), sorted(g for _, _, g, _ in spans)


def pipe_axis(product, scale, context):
    """A cardinal, untrimmed sweep. Keep the round profile out of box-only obstruction tests."""
    require(
        product.is_a("IfcPipeSegment") and product.ObjectPlacement,
        "expected a located pipe segment",
    )
    points, radius, _ = circular_axis(product, scale, context)
    return points, radius


def circular_axis(product, scale, context):
    (rep,) = product.Representation.Representations
    (solid,) = rep.Items
    require(
        product.ObjectPlacement
        and rep.ContextOfItems == context
        and rep.RepresentationIdentifier == "Body"
        and rep.RepresentationType == "AdvancedSweptSolid"
        and solid.is_a() == "IfcSweptDiskSolid"
        and solid.Directrix.is_a("IfcPolyline")
        and solid.StartParam is None
        and solid.EndParam is None
        and solid.Radius > 0
        and (solid.InnerRadius is None or 0 < solid.InnerRadius < solid.Radius),
        "expected one untrimmed circular polyline sweep",
    )
    first, last = solid.Directrix.Points
    points = []
    for point in (first, last):
        x, y, z = (Fraction(str(n)) * scale for n in point.Coordinates)
        points.append(placed_frame(product.ObjectPlacement, scale, x, y, z, 0)[:3])
    delta = [abs(b - a) for a, b in zip(*points)]
    require(
        sum(n > 0 for n in delta) == 1, "verify a single nonzero cardinal pipe axis"
    )
    inner = (
        Fraction(str(solid.InnerRadius)) * scale
        if solid.InnerRadius is not None
        else None
    )
    return points, Fraction(str(solid.Radius)) * scale, inner


def straight_pipe_spans(pipes, scale, context, detail):
    spans = []
    line = None
    for pipe in pipes:
        points, radius = pipe_axis(pipe, scale, context)
        first, last = points
        axis = next(i for i in range(3) if first[i] != last[i])
        cross = tuple(first[i] for i in range(3) if i != axis)
        current = (axis, cross, radius)
        require(
            line is None or line == current, "verify a collinear constant-radius run"
        )
        line = current
        lo, hi = sorted((first[axis], last[axis]))
        spans.append((lo, hi, pipe.GlobalId))
    require(spans, "missing pipe geometry")
    spans.sort()
    require(
        all(spans[i - 1][1] == spans[i][0] for i in range(1, len(spans))),
        "resolve disconnected or overlapping segments",
    )
    detail.update(
        axis="XYZ"[axis], radiusUm=str(radius), segments=[guid for _, _, guid in spans]
    )
    return spans, axis, cross


def pipe_run_geometry(pipes, supports, scale, context, detail):
    """Project actual hanger reference points onto one connected, straight pipe run."""
    spans, axis, cross = straight_pipe_spans(pipes, scale, context, detail)
    start, end = spans[0][0], spans[-1][1]
    run = {"vertical": axis == 2, "lengthUm": int(end - start)}
    stations = []
    for item in supports:
        require(item.ObjectPlacement, "locate every support reference point")
        pt = placed_frame(item.ObjectPlacement, scale, 0, 0, 0, 0)[:3]
        require(
            tuple(pt[i] for i in range(3) if i != axis) == cross
            and start <= pt[axis] <= end,
            "support reference must lie on the surveyed pipe axis",
        )
        stations.append((pt[axis] - start, item.GlobalId))
    stations.sort()
    detail["stations"] = [{"id": guid, "um": str(z)} for z, guid in stations]
    if stations and stations[0][0] == 0 and stations[-1][0] == end - start:
        run["stationsUm"] = [int(z) for z, _ in stations]
        detail["stationRoundingUm"] = int(any(int(z) != z for z, _ in stations))
    else:
        detail["stationProblem"] = (
            "verify actual end supports before measuring intervals"
        )
    return run


def pipe_run_facts(entries, model, products, scale, context, confirmed):
    """Group membership links segments to inspected supports, never to inferred joints."""
    facts, details = [], {}
    groups = {}
    for group in model.by_type("IfcGroup"):
        if group.GlobalId in entries:
            require(
                group.GlobalId not in groups and group.GlobalId not in products,
                "ambiguous pipe run identifier",
            )
            groups[group.GlobalId] = group
    require(entries.keys() == groups.keys(), "identify each pipe run group")
    fields = dict.fromkeys(
        ("StaticDemandN", "StaticCapacityN", "DynamicDemandN", "DynamicCapacityN"),
        "IfcInteger",
    )
    fields.update(
        dict.fromkeys(
            (
                "DynamicRequired",
                "CombinationsOK",
                "DirectContact",
                "MaterialApproved",
                "Compatible",
                "GalvanicSafe",
                "HangerOrAnchor",
                "AttachmentApproved",
                "SeismicRequired",
                "SeismicDesign",
                "SeismicInstalled",
            ),
            "IfcBoolean",
        )
    )
    for guid, a in sorted(entries.items()):
        group = groups[guid]
        detail = details[guid] = {}
        supports = []
        run = {}
        complete = False
        try:
            require(
                group.is_a() == "IfcGroup" and group.ObjectType == "MechanicalPipeRun",
                "verify mechanical run group",
            )
            members = [m for rel in group.IsGroupedBy for m in rel.RelatedObjects]
            actual = [m.GlobalId for m in members]
            pipes = [p for p in members if p.is_a("IfcPipeSegment")]
            hardware = [
                p
                for p in members
                if p.is_a("IfcDiscreteAccessory") and p.ObjectType == "PipeSupport"
            ]
            refs = a["supportRefs"]
            require(
                pipes
                and len(pipes) + len(hardware) == len(members)
                and len(set(actual)) == len(actual)
                and isinstance(refs, dict)
                and sorted(a["segments"]) == sorted(p.GlobalId for p in pipes)
                and sorted(refs) == sorted(p.GlobalId for p in hardware),
                "reconcile the complete pipe and support inventory",
            )
            supports = sorted(hardware, key=lambda p: p.GlobalId)
            complete = confirmed and a.get("inventoryConfirmed") is True
            types = {
                "Method": "IfcLabel",
                "Material": "IfcLabel",
                "NominalMilliInch": "IfcInteger",
                "TenFootLengths": "IfcBoolean",
                "Continuous": "IfcBoolean",
            }
            stories = a.get("stories", [])
            require(
                isinstance(stories, list)
                and all(
                    isinstance(k, str) and k.strip() and k == k.strip() for k in stories
                )
                and len(stories) == len({k.casefold() for k in stories}),
                "verify unique story identifiers",
            )
            types.update({"MidStory." + k: "IfcBoolean" for k in stories})
            run, _ = inspection_record(
                group, "OregonPipeRun", a.get("recordRef"), types, detail
            )
            run["recordConfirmed"] = a.get("recordConfirmed")
            if stories and all("midStory." + k in run for k in stories):
                run["guides"] = [run.pop("midStory." + k) for k in stories]
                run["storyInventoryConfirmed"] = a.get("storyInventoryConfirmed")
            run.update(pipe_run_geometry(pipes, supports, scale, context, detail))
            error = a.get("stationErrorUm")
            if type(error) is int and error >= 0 and a.get("stationsConfirmed") is True:
                run["stationErrorUm"] = error + detail.get("stationRoundingUm", 0)
        except (KeyError, ValueError, TypeError, AttributeError, IndexError) as exc:
            detail["problem"] = str(exc)
            run = {}
        for rule in ("pipeSpacing", "pipeContinuous", "pipeGuides"):
            f = base_fact(
                a,
                guid,
                rule,
                "um" if rule == "pipeSpacing" else "determination",
                complete,
            )
            f["pipeRun"] = run
            facts.append(f)
        detail["supports"] = {}
        for support in supports:
            key = support.GlobalId
            trace = detail["supports"][key] = {}
            try:
                record, _ = inspection_record(
                    support, "OregonSupportReview", refs[key], fields, trace
                )
                record["recordConfirmed"] = a.get("recordConfirmed")
            except (KeyError, ValueError, TypeError, AttributeError, IndexError) as exc:
                trace["problem"] = str(exc)
                record = {}
            for rule in ("pipeLoads", "pipeContact", "pipeAttachment", "pipeSeismic"):
                f = base_fact(a, key, rule, "determination", complete)
                f["pipeSupport"] = record
                facts.append(f)
    return facts, details


def protection_facts(entries, products, boxes, scale, context, confirmed):
    """Measure one asserted vertical bore through a gross rectangular member."""
    facts, details = [], {}
    for guid, a in sorted(entries.items()):
        require(
            guid in products and products[guid].is_a("IfcPipeSegment"),
            "identify the protected pipe",
        )
        detail = {}
        details[guid] = detail
        require(
            a.get("discipline") in ("plumbing", "mechanical"),
            "specify protection discipline",
        )
        plumbing = a["discipline"] == "plumbing"
        prefix = "nail" if plumbing else "shield"
        common = {
            k: a.get(k)
            for k in (
                "pipeMaterial",
                "unitBasis",
                "penetrationConfirmed",
                "steelConfirmed",
                "exposedFace",
                "concealed",
                "memberKind",
            )
        }
        thickness = base_fact(a, guid, prefix + "Thickness", "nm", confirmed)
        extension = base_fact(a, guid, prefix + "Extension", "um", confirmed)
        thickness["uncertainty"] = a.get("thicknessErrorNm")
        extension["uncertainty"] = a.get("extensionErrorUm")
        try:
            points, r = pipe_axis(products[guid], scale, context)
            (px, py, za), (qx, qy, zb) = points
            member = a["member"]
            require(
                products[member].is_a("IfcMember")
                and a.get("memberKind") in ("sole", "top"),
                "identify a horizontal sole or top member",
            )
            x, y, z, t, w, d, h = boxes[member]
            require(
                (px, py) == (qx, qy)
                and min(za, zb) < z
                and max(za, zb) > z + h
                and w > d,
                "verify a vertical bore through the full depth, with member length along local X",
            )
            u, v = rotate(px - x, py - y, -t)
            side = {"+Y": 1, "-Y": -1}[a["face"]]
            gap = d / 2 - side * v - r
            opposite = d / 2 + side * v - r
            end = w / 2 - abs(u) - r
            require(min(gap, opposite, end) >= 0, "hole crosses a member edge")
            error = a["edgeErrorUm"]
            require(type(error) is int and error >= 0, "supply bounded distance error")
            err = error + int(gap != int(gap))
            common.update(
                edgeDistanceUm=int(gap),
                edgeErrorUm=err,
                nearestEdgeConfirmed=gap + 2 * err <= min(opposite, end),
            )
            detail.update(
                outerRadiusUm=str(r),
                faceGapUm=str(gap),
                oppositeGapUm=str(opposite),
                endGapUm=str(end),
            )
            plate = a["plate"]
            require(products[plate].is_a("IfcPlate"), "identify the steel plate")
            ax, ay, az, angle, aw, ad, ah = boxes[plate]
            if (angle - t) % 2:
                aw, ad = ad, aw
            lateral, offset = rotate(ax - x, ay - y, -t)
            margin = aw / 2 - abs(lateral - u) - r
            above = az + ah - (z + h)
            below = z - az
            require(
                2 * side * offset == d + ad
                and min(above, below, margin) >= 0
                and ad < min(aw, ah),
                "confirm flush mounting over the full bore projection",
            )
            common["projectionConfirmed"] = a.get("projectionConfirmed")
            projection = (
                margin if plumbing else (above if a["memberKind"] == "sole" else below)
            )
            detail.update(
                alongMemberUm=str(margin),
                aboveUm=str(above),
                belowUm=str(below),
                thicknessRoundingNm=record_value(thickness, ad * 1000),
                extensionRoundingUm=record_value(extension, projection),
            )
        except (KeyError, ValueError, TypeError, AttributeError, IndexError) as exc:
            detail["problem"] = str(exc)
            thickness["coverageConfirmed"] = extension["coverageConfirmed"] = False
        for fact in (thickness, extension):
            fact.update(common)
            facts.append(fact)
    return facts, details


def cleanout_facts(entries, products, boxes, scale, context, confirmed, surveyed):
    facts, details = [], {}
    for guid, a in sorted(entries.items()):
        require(guid in products, "unknown cleanout or extension")
        item = products[guid]
        detail = {}
        details[guid] = detail
        if item.is_a("IfcPipeSegment"):
            fact = base_fact(
                a,
                guid,
                "cleanoutExtension",
                "um",
                confirmed and a.get("fullLengthConfirmed") is True,
            )
            fact.update(
                unitBasis=a.get("unitBasis"), twoWayConfirmed=a.get("twoWayConfirmed")
            )
            try:
                points, radius = pipe_axis(item, scale, context)
                detail.update(
                    axisUm=[[str(n) for n in pt] for pt in points], radiusUm=str(radius)
                )
                length = sum(abs(b - a) for a, b in zip(*points))
                detail["roundingUm"] = record_value(fact, length)
                fact["straightConfirmed"] = a.get("alignmentConfirmed")
            except (KeyError, ValueError, TypeError, AttributeError, IndexError) as exc:
                detail["problem"] = str(exc)
                fact["coverageConfirmed"] = False
            facts.append(fact)
            continue
        require(
            item.is_a("IfcPipeFitting")
            and item.ObjectType == "Cleanout"
            and item.PredefinedType == "USERDEFINED",
            "identify a cleanout fitting",
        )
        require("front" in a or "path" in a, "provide a cleanout survey")
        for key, role, rule in [
            ("front", "CleanoutFront", "cleanoutFront"),
            ("path", "CleanoutAccess", "cleanoutPath"),
        ]:
            if key not in a:
                continue
            survey = a[key]
            fact = base_fact(
                a,
                guid,
                rule,
                "um" if key == "front" else "routes",
                surveyed and len(boxes) > 1,
            )
            fact.update(
                unitBasis=a.get("unitBasis"),
                footprintConfirmed=survey.get("footprintConfirmed"),
            )
            facts.append(fact)
            info = {"space": survey.get("space")}
            detail[key] = info
            try:
                space = products[survey["space"]]
                require(
                    space.is_a("IfcSpace")
                    and space.ObjectType == role
                    and space.PredefinedType == "USERDEFINED",
                    "confirm the cleanout survey role",
                )
                region = transverse_box(space, survey.get("widthAxis"), scale, context)
                x, y, z, t, w, d, h = region
                cx, cy, cz, ct, _, cd, ch = boxes[guid]
                normal = (ct + {"+Y": 0, "-Y": 2}[a["face"]]) % 4
                across, forward = rotate(x - cx, y - cy, -normal)
                require(
                    (t - normal) % 2 == 0
                    and across == 0
                    and 2 * forward == cd + d
                    and z <= cz + ch / 2 <= z + h,
                    "survey must start at the cleanout, with the opening centered across it",
                )
                if key == "front":
                    definition = occurrence_set(
                        item, "OregonCleanout", "IfcPropertySet"
                    )
                    name = (
                        "NominalMillimetres"
                        if a.get("unitBasis") == "SI"
                        else "NominalInchThousandths"
                    )
                    prop = named_values(definition.HasProperties)[name]
                    require(
                        prop.is_a("IfcPropertySingleValue")
                        and prop.Unit is None
                        and prop.NominalValue.is_a("IfcInteger")
                        and prop.NominalValue.wrappedValue > 0,
                        "verify nominal designation on the selected basis",
                    )
                    size = prop.NominalValue.wrappedValue * (
                        1000 if name == "NominalMillimetres" else Fraction(127, 5)
                    )
                    require(
                        size == int(size), "nominal size requires whole micrometres"
                    )
                    fact["nominalSizeUm"] = int(size)
                    info.update(
                        propertyStepId=prop.id(), definition=definition.GlobalId
                    )
                    info["obstructions"] = sorted(
                        g for _, _, g, _ in intrusions(region, boxes)
                    )
                    require(not info["obstructions"], "verify a clear front rectangle")
                    other = {"plan": d, "vertical": h}[survey["plane"]]
                    info["sidesUm"] = [str(w), str(other)]
                    info["roundingUm"] = record_value(fact, min(w, other))
                else:
                    error = a.get("uncertainty")
                    require(
                        type(error) is int and error >= 0,
                        "supply bounded profile error",
                    )
                    profile, rounding, blockers = passage_profile(
                        region, boxes, centered_access=True
                    )
                    info.update(
                        lengthUm=str(d), obstructions=blockers, roundingUm=rounding
                    )
                    fact.update(routes=[profile], profileErrorUm=error + rounding)
            except (KeyError, ValueError, TypeError, AttributeError, IndexError) as exc:
                info["problem"] = str(exc)
                fact["coverageConfirmed"] = False
    return facts, details


def passage_facts(
    entries, products, boxes, scale, context, surveyed, items, opening_details, openings
):
    facts, details = [], {}
    for guid, surveys in sorted(entries.items()):
        require(
            guid in items
            and products[guid].is_a("IfcElectricDistributionBoard")
            and surveys
            and set(surveys) <= {"openPassage", "largeAccess"},
            "identify panel and passage checks",
        )
        equipment = items[guid]
        details[guid] = {}
        for rule, a in sorted(surveys.items()):
            fact = base_fact(a, guid, rule, "routes", surveyed and len(boxes) > 1)
            for key in ("edition", "currentKind", "systemVolts", "unitBasis"):
                fact[key] = equipment.get(key)
            fact["footprintConfirmed"] = a.get("footprintConfirmed")
            detail = {}
            details[guid][rule] = detail
            facts.append(fact)
            try:
                face = equipment.get("face")
                require(
                    face in ("+Y", "-Y")
                    and bool(str(equipment.get("source") or "").strip()),
                    "confirm panel front and supply evidence",
                )
                px, py, pz, pt, pw, pd, ph = boxes[guid]
                normal = (pt + (2 if face == "-Y" else 0)) % 4
                sides = ("front",) if rule == "openPassage" else ("left", "right")
                profiles = []
                rounding = 0
                floor = None
                for side in sides:
                    space = products[a[side]]
                    require(
                        space.is_a("IfcSpace")
                        and space.ObjectType == "ElectricalPassage"
                        and space.PredefinedType == "USERDEFINED",
                        "identify an ElectricalPassage space",
                    )
                    x, y, z, t, w, d, h = box(space, scale, context)
                    lateral, forward = rotate(x - px, y - py, -normal)
                    if (t - normal) % 2:
                        w, d = d, w
                    require(
                        z <= pz
                        and (floor is None or floor == z)
                        and 2 * forward == pd + d,
                        "confirm common standing datum and alignment with panel front",
                    )
                    floor = z
                    if side == "front":
                        require(
                            lateral == 0 and w == pw, "cover the entire panel frontage"
                        )
                    else:
                        sign = 1 if side == "right" else -1
                        require(
                            2 * lateral == sign * (pw + w),
                            "survey must abut the nominated panel end",
                        )
                    # Longitudinal travel follows panel X. Transverse width follows panel Y.
                    profile, err, blockers = passage_profile(
                        (x, y, z, (normal + 1) % 4, d, w, h), boxes
                    )
                    detail[side] = {
                        "space": space.GlobalId,
                        "obstructions": blockers,
                        "roundingUm": err,
                    }
                    profiles.append(profile)
                    rounding = max(rounding, err)
                error = a.get("profileErrorUm")
                require(
                    type(error) is int and error >= 0,
                    "supply the route dimension error",
                )
                fact.update(routes=profiles, profileErrorUm=error + rounding)
                if rule == "largeAccess":
                    err = a.get("equipmentWidthErrorUm")
                    require(type(err) is int and err >= 0, "supply panel width error")
                    fact.update(
                        equipmentWidthUm=int(pw),
                        equipmentWidthErrorUm=err + int(pw != int(pw)),
                    )
                    for key in (
                        "qualifyingDevices",
                        "ratedAmps",
                        "singleEquipment",
                        "twoEndsConfirmed",
                    ):
                        fact[key] = a.get(key)
                else:
                    schedule = opening_details[guid]
                    leaves = a["leaves"]
                    require(
                        "problem" not in schedule
                        and openings[guid].get("scopeConfirmed") is True
                        and openings[guid].get("exceptionsCleared") is True
                        and bool(str(openings[guid].get("source") or "").strip())
                        and set(leaves) == set(schedule["leaves"])
                        and len(set(leaves.values())) == len(leaves),
                        "match every verified opening schedule leaf exactly once",
                    )
                    for leaf in leaves.values():
                        lx, ly, lz, lt, lw, ld, lh = boxes[leaf]
                        lateral, forward = rotate(lx - px, ly - py, -normal)
                        if (lt - normal) % 2:
                            lw, ld = ld, lw
                        require(
                            products[leaf].is_a("IfcPlate")
                            and ld > lw
                            and 2 * abs(lateral) + lw <= pw
                            and 2 * forward == pd + ld
                            and pz <= lz
                            and lz + lh <= pz + ph,
                            "verify open leaf geometry at panel face",
                        )
                    fact.update(
                        leavesOpenConfirmed=a.get("leavesOpenConfirmed"),
                        travelMilliDegrees=min(
                            v["millidegrees"] for v in schedule["leaves"].values()
                        ),
                        travelErrorMilliDegrees=openings[guid].get("uncertainty"),
                    )
            except (KeyError, ValueError, TypeError, AttributeError, IndexError) as exc:
                fact["coverageConfirmed"] = False
                detail["problem"] = str(exc)
    return facts, details


def spans_panel(plane, board):
    x, y, _, t, w, d, _ = board
    ox, oy, _, angle, width, depth, _ = plane
    dx, dy = rotate(ox - x, oy - y, -t)
    if (angle - t) % 2:
        width, depth = depth, width
    return 2 * abs(dx) + w <= width and 2 * abs(dy) + d <= depth


def mechanical_records(entries, model, products, surveyed):
    """Bind a reviewed record to one complete IFC system and its exact members."""
    if not entries:
        return [], {}
    groups = model.by_type("IfcDistributionSystem")
    systems = {s.GlobalId: s for s in groups}
    require(
        len(groups) == len(systems)
        and all(systems)
        and not products.keys() & systems.keys()
        and entries.keys() <= systems.keys(),
        "identify unique mechanical systems",
    )
    facts, details = [], {}
    for guid, a in sorted(entries.items()):
        system = systems[guid]
        hood = system.PredefinedType == "FIREPROTECTION"
        require(hood or system.PredefinedType == "GAS", "unsupported record system")
        detail = details[guid] = {}
        r = {"correctionConfirmed": a.get("correctionConfirmed")}
        covered = surveyed and a.get("recordVerified") is True
        try:
            members = [
                member for rel in system.IsGroupedBy for member in rel.RelatedObjects
            ]
            ids = [m.GlobalId for m in members]
            detail["members"] = ids
            require(
                members
                and len(set(ids)) == len(ids)
                and sorted(ids) == sorted(a["members"]),
                "reconcile all system members with the record",
            )
            if hood:
                hoods = [
                    m
                    for m in members
                    if m.is_a("IfcAirTerminal")
                    and m.PredefinedType == "USERDEFINED"
                    and m.ObjectType == "TypeIHood"
                ]
                terminals = [m for m in members if m.is_a("IfcFireSuppressionTerminal")]
                require(
                    len(hoods) == 1 and len(terminals) + 1 == len(members),
                    "verify one Type I hood and all linked terminals",
                )
                r["typeI"] = True
                fields = {
                    "Installed": "IfcBoolean",
                    "Automatic": "IfcBoolean",
                    "Approved": "IfcBoolean",
                    "BuildingCodeVerified": "IfcBoolean",
                }
            else:
                require(
                    any(m.is_a("IfcPipeSegment") for m in members)
                    and all(
                        m.is_a("IfcPipeSegment")
                        or m.is_a("IfcPipeFitting")
                        or m.is_a("IfcValve")
                        for m in members
                    ),
                    "verify tested gas piping components",
                )
                fields = {
                    name: "IfcInteger"
                    for name in (
                        "ServiceMilliInWC",
                        "ServiceErrorMilliInWC",
                        "MinimumMilliPsig",
                        "PressureErrorMilliPsi",
                        "HeldSeconds",
                        "TimeErrorSeconds",
                    )
                }
                fields.update(
                    Welded="IfcBoolean",
                    LpGas="IfcBoolean",
                    FirstStageConfirmed="IfcBoolean",
                    LpSegment="IfcLabel",
                    Nfpa54="IfcBoolean",
                    PerceptibleDrop="IfcBoolean",
                )
            fields["RecordRef"] = "IfcIdentifier"
            definition = occurrence_set(
                system,
                "OregonHoodReview" if hood else "OregonGasTest",
                "IfcPropertySet",
            )
            detail["definition"] = definition.GlobalId
            values = named_values(definition.HasProperties)
            require(values.keys() <= fields.keys(), "unexpected record field")
            for key, p in values.items():
                require(
                    p.is_a("IfcPropertySingleValue")
                    and p.Unit is None
                    and p.NominalValue is not None
                    and p.NominalValue.is_a(fields[key]),
                    "verify field type and named record units",
                )
                value = p.NominalValue.wrappedValue
                require(type(value) is not int or value >= 0, "negative record value")
                r[key[0].lower() + key[1:]] = value
            require(
                r["recordRef"] == a["recordRef"] and r["recordRef"].strip(),
                "confirm report identifier",
            )
            if hood:
                require(
                    r["installed"] is bool(terminals),
                    "resolve conflict between installation record and linked terminals",
                )
        except (ValueError, TypeError, AttributeError, KeyError, IndexError) as exc:
            detail["problem"] = str(exc)
            covered = False
        checks = (
            {"hoodSuppression": "determination"}
            if hood
            else {
                "gasTestPressure": "milli-psig",
                "gasTestDuration": "seconds",
                "gasTestDrop": "drop",
            }
        )
        for rule, unit in checks.items():
            f = base_fact(a, guid, rule, unit, covered)
            f.update(unitBasis=a.get("unitBasis"), mechanicalRecord=r)
            facts.append(f)
    return facts, details


def local_box(region, solid):
    x, y, z, t, _, _, _ = region
    ox, oy, oz, ot, w, d, h = solid
    cx, cy = rotate(ox - x, oy - y, -t)
    if (ot - t) % 2:
        w, d = d, w
    return cx, cy, oz - z, w, d, h


def hydrogen_markers(region, products, boxes, ids, role):
    """All named markers must be wholly inside the measured room."""
    require(
        isinstance(ids, list) and ids and len(set(ids)) == len(ids),
        "identify each relevant marker once",
    )
    label = "Exhaust" if role == "exhaust" else role
    for key, solid in boxes.items():
        if key not in ids and products[key].ObjectType == label:
            x, y, z, w, d, h = local_box(region, solid)
            require(
                2 * abs(x) >= region[4] + w
                or 2 * abs(y) >= region[5] + d
                or z + h <= 0
                or z >= region[6],
                "unlisted marker in room",
            )
    levels = []
    for guid in ids:
        obj = products[guid]
        if role == "exhaust":
            require(
                obj.is_a("IfcAirTerminal")
                and obj.PredefinedType in ("GRILLE", "LOUVRE", "REGISTER")
                and obj.ObjectType == "Exhaust",
                "verify the exhaust terminal",
            )
        else:
            require(
                obj.is_a("IfcBuildingElementProxy")
                and obj.PredefinedType == "USERDEFINED"
                and obj.ObjectType == role,
                "verify the surveyed role",
            )
        solid = boxes[guid]
        z = solid[2] - region[2]
        require(
            spans_panel(region, solid) and z >= 0 and z + solid[6] <= region[6],
            "marker outside garage",
        )
        levels.append(z if role == "exhaust" else z + solid[6])
    return levels


def hydrogen_aperture(region, entry, products, boxes, scale, context, upper):
    guid = entry["opening"]
    obj = products[guid]
    require(
        obj.is_a("IfcSpace")
        and obj.PredefinedType == "USERDEFINED"
        and obj.ObjectType == "HydrogenAirOpening",
        "identify a surveyed opening",
    )
    wall = entry["wall"]
    require(
        products[wall].is_a("IfcWall") and entry.get("exteriorConfirmed") is True,
        "verify exterior wall",
    )
    x, y, z, w, d, h = local_box(region, box(obj, scale, context))
    wx, wy, wz, ww, wd, wh = local_box(region, boxes[wall])
    rw, rd, rh = region[4:]
    if wd > ww:
        x, y, w, d, wx, wy, ww, wd, rw, rd = y, x, d, w, wy, wx, wd, ww, rd, rw
    require(
        ww > wd
        and 2 * abs(wy) == rd + wd
        and y == wy
        and d == wd
        and 2 * abs(x - wx) + w <= ww
        and 2 * abs(x) + w <= rw
        and max(wz, 0) <= z
        and z + h <= min(wz + wh, rh),
        "opening must cross the full adjoining wall inside the room limits",
    )
    o = {
        k: entry.get(k)
        for k in (
            "screen",
            "fixedOpen",
            "permanent",
            "outdoors",
            "designAndAreaUnknown",
            "netUm2",
            "ratingRef",
        )
    }
    extent = rh - z if upper else z + h
    o.update(shortUm=int(min(w, h)), extentUm=int(extent), grossUm2=int(w * h))
    return o, z, z + h, [min(w, h), extent], w * h


def hydrogen_facts(entries, products, boxes, scale, context, surveyed):
    facts, details = [], {}
    for guid, a in sorted(entries.items()):
        require(
            guid in products and products[guid].is_a("IfcSpace"),
            "identify the hydrogen room",
        )
        detail = details[guid] = {}
        h = {
            k: a.get(k)
            for k in ("facility", "operation", "method", "approved", "approvalRef")
        }
        method = h["method"]
        covered = surveyed and a.get("roomConfirmed") is True
        rules = (
            {"h2Engineered": "approval"}
            if method == "engineered"
            else {"h2Ignition": "um"}
        )
        if method == "natural":
            rules.update(
                h2Floor="um2",
                h2Output="uL/s" if a.get("unitBasis") == "SI" else "micro-scfm",
                h2Short="um",
                h2Band="um",
                h2FreeArea="um2",
                h2Pair="pair",
            )

        def bound(name, values, a=a, h=h):
            error = a.get(name)
            if type(error) is int and error >= 0:
                h[name] = error + int(any(v != int(v) for v in values))

        try:
            obj = products[guid]
            require(
                obj.PredefinedType == "USERDEFINED"
                and obj.ObjectType == "HydrogenRoom",
                "confirm the surveyed room",
            )
            region = box(obj, scale, context)
            w, d, rh = region[4:]
            area = w * d
            volume = area * rh
            h.update(floorUm2=int(area), volumeUm3=int(volume), ceilingUm=int(rh))
            bound("floorErrorUm2", [area])
            bound("volumeErrorUm3", [volume])
            detail.update(floorUm2=str(area), volumeUm3=str(volume))
        except (KeyError, ValueError, TypeError, AttributeError, IndexError) as exc:
            detail["problem"] = str(exc)
            covered = False
        if covered and method == "natural":
            try:
                require(
                    a.get("unducted") is True and a.get("pairConfirmed") is True,
                    "verify one unducted pair",
                )
                upper, lower = a["high"], a["low"]
                high, bottom, _, ds, ga = hydrogen_aperture(
                    region, upper, products, boxes, scale, context, True
                )
                low, _, top, es, gb = hydrogen_aperture(
                    region, lower, products, boxes, scale, context, False
                )
                require(
                    upper["opening"] != lower["opening"] and bottom >= top,
                    "verify distinct high and low openings",
                )
                h.update(
                    high=high, low=low, sameExteriorWall=upper["wall"] == lower["wall"]
                )
                bound("dimensionErrorUm", ds + es)
                bound("areaErrorUm2", [ga, gb])
            except (KeyError, ValueError, TypeError, AttributeError, IndexError) as exc:
                detail["pairProblem"] = str(exc)
            if h["operation"] in ("generation", "both"):
                try:
                    ratings = a["generatorRatings"]
                    require(
                        isinstance(ratings, dict)
                        and a.get("generatorsConfirmed") is True,
                        "verify full generator schedule",
                    )
                    hydrogen_markers(
                        region, products, boxes, list(ratings), "HydrogenGenerator"
                    )
                    h.update(
                        ratings=list(ratings.values()), ratingsRef=a.get("ratingsRef")
                    )
                    bound("outputError", [])
                except (
                    KeyError,
                    ValueError,
                    TypeError,
                    AttributeError,
                    IndexError,
                ) as exc:
                    detail["ratingProblem"] = str(exc)
        if covered and method in ("mechanical", "natural"):
            try:
                require(
                    a.get("ignitionConfirmed") is True, "verify all ignition sources"
                )
                tops = hydrogen_markers(
                    region, products, boxes, a["ignitionSources"], "IgnitionSource"
                )
                levels = [rh]
                if method == "mechanical":
                    require(
                        a.get("outletsConfirmed") is True,
                        "verify all ventilation outlets",
                    )
                    levels = hydrogen_markers(
                        region, products, boxes, a["outlets"], "exhaust"
                    )
                    h["outletBottomsUm"] = list(map(int, levels))
                h["ignitionTopsUm"] = list(map(int, tops))
                bound("ignitionErrorUm", tops + levels)
            except (KeyError, ValueError, TypeError, AttributeError, IndexError) as exc:
                detail["ignitionProblem"] = str(exc)
        for rule, unit in rules.items():
            f = base_fact(a, guid, rule, unit, covered)
            f.update(unitBasis=a.get("unitBasis"), hydrogen=h)
            facts.append(f)
    return facts, details


def guard_run(a, g, local, products, boxes, floor, width, depth, center, span):
    """One flush, uniform run of horizontal strips with no intervening posts."""
    ids = a.get("rails")
    require(isinstance(ids, list) and len(ids) == len(set(ids)), "list each rail once")
    require(
        set(ids) == {k for k, p in products.items() if p.is_a("IfcRailing")},
        "isolate one complete guard run and reconcile all railings",
    )
    intervals = []
    profile = None
    for key in ids:
        require(
            products[key].PredefinedType == "GUARDRAIL", "verify guard classification"
        )
        rx, ry, rz, rw, rd, rh = local(boxes[key])
        require(
            2 * ry + rd == depth
            and rd <= depth
            and 2 * abs(rx) + rw <= width
            and rz >= floor
            and rw >= rd,
            "verify flush horizontal rail geometry",
        )
        require(
            profile is None or profile == (rx, rw, rd), "split or unequal guard runs"
        )
        profile = rx, rw, rd
        intervals.append((rz, rz + rh))
    if profile is not None:
        rx, rw, _ = profile
        ends = [(rw - span) / 2 + offset for offset in (center - rx, rx - center)]
        require(
            min(ends) >= 0, "guard does not span the subject, review signed end offsets"
        )
        top = floor
        gaps = []
        for bottom, high in sorted(intervals):
            gaps.append(min(rw, max(0, bottom - top)))
            top = max(top, high)
        height = top - floor
        g.update(
            heightUm=int(height),
            endsUm=list(map(int, ends)),
            openingsUm=list(map(int, gaps)),
        )
        e = a.get("errorUm")
        if type(e) is int and e >= 0:
            g["errorUm"] = e + int(any(x != int(x) for x in [height, *ends, *gaps]))
    g.update(present=bool(ids), guardConfirmed=a.get("guardConfirmed"))


def guard_surveys(entries, products, boxes, scale, context, surveyed):
    facts, details = [], []
    for a in entries:
        guid = a["subject"]
        require(guid in products, "unknown guard subject")
        detail = {
            "subject": guid,
            "edge": a.get("edge"),
            "surface": a.get("surface"),
            "below": a.get("below"),
            "rails": a.get("rails"),
        }
        details.append(detail)
        g = {k: a.get(k) for k in ("work", "anchorage", "exceptionRef")}
        covered = surveyed
        try:
            obj = products[guid]
            if obj.is_a("IfcSpace"):
                require(
                    obj.PredefinedType == "USERDEFINED"
                    and obj.ObjectType == "RoofHatchOpening",
                    "verify hatch footprint",
                )
                subject = box(obj, scale, context)
                g["kind"] = "hatch"
            else:
                require(
                    obj.is_a("IfcUnitaryEquipment")
                    and a.get("serviceRequired") is True,
                    "confirm component service requirement",
                )
                subject = boxes[guid]
                g["kind"] = "service"
            require(
                all(products[a[k]].is_a("IfcSlab") for k in ("surface", "below")),
                "identify upper and lower slabs",
            )
            slab = boxes[a["surface"]]
            x, y, z, t, w, d, h = slab
            turn = {"+Y": 0, "-Y": 2, "+X": 3, "-X": 1}[a["edge"]]
            t += turn
            if turn % 2:
                w, d = d, w
            floor = z + h

            def local(b, x=x, y=y, t=t):
                ox, oy, oz, ot, ow, od, oh = b
                across, out = rotate(ox - x, oy - y, -t)
                if (ot - t) % 2:
                    ow, od = od, ow
                return across, out, oz, ow, od, oh

            cx, cy, cz, cw, cd, _ = local(subject)
            require(
                spans_panel(slab, subject)
                and cz >= floor
                and (g["kind"] != "hatch" or cz == floor),
                "verify subject placement on slab",
            )
            bx, by, bz, bw, bd, bh = local(boxes[a["below"]])
            drop = floor - (bz + bh)
            require(
                drop > 0 and 2 * abs(bx) + w <= bw and 2 * by - bd <= d < 2 * by + bd,
                "verify lower slab across exposed edge",
            )
            distance = (d - cd) / 2 - cy
            g.update(
                distanceUm=int(distance),
                dropUm=int(drop),
                edgeConfirmed=a.get("edgeConfirmed"),
            )
            detail.update(distanceUm=str(distance), dropUm=str(drop))
            for key, value in (("distanceErrorUm", distance), ("dropErrorUm", drop)):
                e = a.get(key)
                if type(e) is int and e >= 0:
                    g[key] = e + int(value != int(value))
            try:
                guard_run(a, g, local, products, boxes, floor, w, d, cx, cw)
            except (KeyError, ValueError, TypeError, AttributeError, IndexError) as exc:
                detail["guardProblem"] = str(exc)
        except (KeyError, ValueError, TypeError, AttributeError, IndexError) as exc:
            detail["problem"] = str(exc)
            covered = False
        for rule in ("guardPresent", "guardHeight", "guardEnds", "guardGap"):
            f = base_fact(
                a, guid, rule, "guard" if rule == "guardPresent" else "um", covered
            )
            f.update(unitBasis=a.get("unitBasis"), edgeGuard=g)
            facts.append(f)
    return facts, details


def pit_rims(region, ids, products, boxes, detail):
    x, y, z, t, w, d, h = region
    require(
        isinstance(ids, list) and len(ids) == len(set(ids)) == 4,
        "identify the four lining walls",
    )
    rims = {}
    for key in ids:
        require(products[key].is_a("IfcWall"), "expected a pit lining wall")
        ox, oy, oz, ot, ow, od, oh = boxes[key]
        dx, dy = rotate(ox - x, oy - y, -t)
        if (ot - t) % 2:
            ow, od = od, ow
        if 2 * abs(dx) == w + ow and 2 * abs(dy) + d <= od:
            side = "east" if dx > 0 else "west"
        elif 2 * abs(dy) == d + od and 2 * abs(dx) + w <= ow:
            side = "north" if dy > 0 else "south"
        else:
            raise ValueError("lining must abut and span one entire pit side")
        require(
            oz <= z and side not in rims, "duplicate side or lining start above floor"
        )
        projection = oz + oh - (z + h)
        require(projection >= 0, "lining ends below grade, verify signed projection")
        rims[side] = projection
    detail["liningWalls"] = ids
    return list(rims.values())


def appliance_pits(entries, products, boxes, scale, context, confirmed, items):
    facts, details = [], {}
    for guid, a in sorted(entries.items()):
        appliance = a.get("appliance")
        require(
            guid in products
            and products[guid].is_a("IfcSpace")
            and appliance in items
            and products[appliance].is_a("IfcUnitaryEquipment"),
            "identify the appliance and pit",
        )
        obj, equipment = products[guid], items[appliance]
        covered = (
            confirmed
            and equipment.get("edition") == a.get("edition")
            and equipment.get("scopeConfirmed") is True
            and bool(str(equipment.get("source") or "").strip())
            and a.get("pitConfirmed") is True
        )
        p = {
            k: a.get(k)
            for k in ("liningVerified", "soilSeparated", "floodApproved", "approvalRef")
        }
        if a.get("controlSideConfirmed") is True:
            p["controlFace"] = equipment.get("face")
        detail = details[guid] = {"appliance": appliance}
        try:
            require(
                obj.PredefinedType == "USERDEFINED"
                and obj.ObjectType == "AppliancePit",
                "identify the excavated interior",
            )
            region = box(obj, scale, context)
            x, y, z, t, w, d, h = region
            slab = boxes[a["floor"]]
            require(
                products[a["floor"]].is_a("IfcSlab")
                and spans_panel(slab, region)
                and slab[2] + slab[6] == z,
                "verify the complete pit floor at the surveyed base",
            )
            ax, ay, az, at, aw, ad, _ = boxes[appliance]
            require(
                az >= z and spans_panel(region, boxes[appliance]),
                "appliance outside surveyed pit",
            )
            dx, dy = rotate(x - ax, y - ay, -at)
            if (t - at) % 2:
                w, d = d, w
            gaps = [
                (d - ad) / 2 + dy,
                (d - ad) / 2 - dy,
                (w - aw) / 2 + dx,
                (w - aw) / 2 - dx,
            ]
            p.update(floorGapUm=int(az - z), perimeterUm=list(map(int, gaps)))
            detail.update(
                floor=a["floor"], gradeUm=str(z + h), perimeterUm=list(map(str, gaps))
            )
            error = a.get("errorUm")
            rounded = any(n != int(n) for n in [az - z, *gaps])
            grade_error = a.get("gradeErrorUm")
            if (
                a.get("gradeConfirmed") is True
                and type(grade_error) is int
                and grade_error >= 0
            ):
                p.update(depthUm=int(h), gradeErrorUm=grade_error + int(h != int(h)))
                if a.get("linings") is not None:
                    try:
                        rims = pit_rims(region, a["linings"], products, boxes, detail)
                        p["rimUm"] = list(map(int, rims))
                        rounded |= any(n != int(n) for n in rims)
                    except (
                        KeyError,
                        ValueError,
                        TypeError,
                        AttributeError,
                        IndexError,
                    ) as exc:
                        detail["liningProblem"] = str(exc)
            if type(error) is int and error >= 0:
                p["errorUm"] = error + int(rounded)
        except (KeyError, ValueError, TypeError, AttributeError, IndexError) as exc:
            detail["problem"] = str(exc)
            covered = False
        for rule in (
            "pitFloor",
            "pitSides",
            "pitControl",
            "pitLining",
            "pitSafeguards",
        ):
            f = base_fact(
                a,
                guid,
                rule,
                "safeguards" if rule == "pitSafeguards" else "um",
                covered,
            )
            f.update(unitBasis=a.get("unitBasis"), pit=p)
            facts.append(f)
    return facts, details


def appliance_elevations(entries, products, boxes, scale, context, confirmed, items):
    """Survey named installation datums. No thresholds enter IFC extraction."""
    facts, details = [], {}
    if not entries:
        return facts, details
    # This profile covers a single surveyed garage and any number of appliances.
    door_ids = {
        g
        for g, obj in products.items()
        if obj.is_a("IfcSpace") and obj.ObjectType == "GarageVehicleOpening"
    }
    source_ids = {
        g
        for g, obj in products.items()
        if obj.is_a("IfcBuildingElementProxy")
        and obj.ObjectType == "ApplianceIgnitionSource"
    }
    for guid, checks in sorted(entries.items()):
        require(
            guid in items and products[guid].is_a("IfcUnitaryEquipment") and checks,
            "identify appliance and installation checks",
        )
        equipment = items[guid]
        details[guid] = {}
        for rule, a in sorted(checks.items()):
            require(
                rule in ("garageHeight", "ignitionHeight", "applianceGrade"),
                "unsupported installation rule",
            )
            detail = details[guid][rule] = {}
            covered = (
                confirmed
                and a.get("edition") == equipment.get("edition")
                and equipment.get("scopeConfirmed") is True
                and bool(str(equipment.get("source") or "").strip())
            )
            f = base_fact(a, guid, rule, "um", covered)
            m = {
                k: a.get(k)
                for k in (
                    "kind",
                    "datumConfirmed",
                    "vaporResistantListing",
                    "sourcesConfirmed",
                    "impactException",
                    "vehicleBelow",
                    "doorsConfirmed",
                    "manufacturerMinimumUm",
                    "instructionsConfirmed",
                    "supportConfirmed",
                    "materialConfirmed",
                )
            }
            f.update(
                mounting=m,
                unitBasis=a.get("unitBasis"),
                levelConfirmed=a.get("levelConfirmed"),
            )
            try:
                unit = boxes[guid]
                low = unit[2]
                ref = a["datum"]
                detail["datum"] = ref
                if rule == "applianceGrade":
                    obj = products[ref]
                    require(
                        obj.is_a("IfcSpace")
                        and obj.ObjectType == "AdjoiningGrade"
                        and obj.PredefinedType == "USERDEFINED",
                        "identify the adjoining grade survey",
                    )
                    survey = box(obj, scale, context)
                    require(
                        spans_panel(survey, unit),
                        "grade survey must span appliance footprint",
                    )
                    base = survey[2]
                    if m["kind"] == "pad":
                        pad = boxes[a["pad"]]
                        detail["pad"] = a["pad"]
                        require(
                            products[a["pad"]].is_a("IfcSlab")
                            and spans_panel(pad, unit)
                            and spans_panel(survey, pad)
                            and pad[2] + pad[6] == low,
                            "identify the surveyed pad bearing directly under the appliance",
                        )
                else:
                    floor = boxes[ref]
                    require(
                        products[ref].is_a("IfcSlab") and spans_panel(floor, unit),
                        "floor must span appliance footprint",
                    )
                    base = floor[2] + floor[6]
                    require(unit[2] >= base, "appliance extends below its floor")
                    if (
                        rule == "ignitionHeight"
                        and m["vaporResistantListing"] is not True
                    ):
                        ids = a["sources"]
                        require(
                            isinstance(ids, list) and ids and len(set(ids)) == len(ids),
                            "identify ignition sources",
                        )
                        require(
                            source_ids <= boxes.keys(),
                            "unresolved ignition source geometry",
                        )
                        linked = {
                            g
                            for _, _, g, _ in intrusions(
                                unit, {k: boxes[k] for k in source_ids}
                            )
                        }
                        require(
                            set(ids) == linked,
                            "reconcile all ignition markers in the appliance",
                        )
                        elevations = {}
                        for key in ids:
                            obj = products[key]
                            point = boxes[key]
                            require(
                                obj.is_a("IfcBuildingElementProxy")
                                and obj.ObjectType == "ApplianceIgnitionSource"
                                and spans_panel(unit, point)
                                and unit[2] <= point[2]
                                and point[2] + point[6] <= unit[2] + unit[6],
                                "source must lie inside the assigned appliance",
                            )
                            elevations[key] = point[2]
                        low = min(elevations.values())
                        detail["sourceBasesUm"] = {
                            k: str(v) for k, v in elevations.items()
                        }
                    if (
                        rule == "garageHeight"
                        and m["kind"] == "public"
                        and m["vehicleBelow"] is True
                    ):
                        ids = a["doors"]
                        require(
                            isinstance(ids, list) and ids and len(set(ids)) == len(ids),
                            "identify all vehicle openings",
                        )
                        require(
                            set(ids) == door_ids, "reconcile all tagged garage openings"
                        )
                        heights = {}
                        for key in ids:
                            obj = products[key]
                            require(
                                obj.is_a("IfcSpace")
                                and obj.PredefinedType == "USERDEFINED"
                                and obj.ObjectType == "GarageVehicleOpening",
                                "identify a clear vehicle opening survey",
                            )
                            opening = box(obj, scale, context)
                            require(
                                opening[2] == base, "opening must share the floor datum"
                            )
                            heights[key] = opening[6]
                        error = a["doorErrorUm"]
                        require(
                            type(error) is int and error >= 0,
                            "supply door height uncertainty",
                        )
                        m["doorHeightsUm"] = [int(h) for h in heights.values()]
                        m["doorErrorUm"] = error + int(
                            any(int(h) != h for h in heights.values())
                        )
                        detail["doorsUm"] = {k: str(v) for k, v in heights.items()}
                gap = low - base
                error = a["gapErrorUm"]
                require(
                    gap >= 0 and type(error) is int and error >= 0,
                    "verify elevation order and clearance error",
                )
                detail.update(baseUm=str(base), lowUm=str(low))
                m.update(gapUm=int(gap), gapErrorUm=error + int(int(gap) != gap))
            except (KeyError, ValueError, TypeError, AttributeError, IndexError) as exc:
                detail["problem"] = str(exc)
                f["coverageConfirmed"] = False
            facts.append(f)
    return facts, details


def ceiling_zones(deck, ids, products, boxes):
    """Clip horizontal ceiling rectangles to the deck. Require an exact partition."""
    x, y, z, t, w, d, h = deck
    regions = []
    zones = []
    require(
        isinstance(ids, list) and ids and len(ids) == len(set(ids)),
        "identify distinct ceiling finishes",
    )
    for guid in ids:
        obj = products[guid]
        require(
            obj.is_a("IfcCovering") and obj.PredefinedType == "CEILING",
            "identify a ceiling finish",
        )
        cx, cy, cz, ct, cw, cd, _ = boxes[guid]
        dx, dy = rotate(cx - x, cy - y, -t)
        if (ct - t) % 2:
            cw, cd = cd, cw
        left, right = max(-w / 2, dx - cw / 2), min(w / 2, dx + cw / 2)
        start, end = max(-d / 2, dy - cd / 2), min(d / 2, dy + cd / 2)
        gap = cz - z - h
        require(
            right > left and end > start and gap > 0,
            "ceiling outside loft footprint or below floor finish",
        )
        for a, b, c, e in regions:
            require(
                right <= a or b <= left or end <= c or e <= start,
                "overlapping ceiling zones",
            )
        regions.append((left, right, start, end))
        area = (right - left) * (end - start)
        require(
            area == int(area) and gap == int(gap), "use integer ceiling area and height"
        )
        ox, oy = rotate((right + left) / 2, (end + start) / 2, t)
        region = (x + ox, y + oy, z + h, t, right - left, end - start, gap)
        require(
            not any(intrusions(region, boxes)),
            "review obstructions within the surveyed loft volume",
        )
        zones.append({"areaUm2": int(area), "heightUm": int(gap)})
    require(sum(r["areaUm2"] for r in zones) == w * d, "ceiling survey has gaps")
    return zones


def ladder_survey(a, products, boxes, info):
    """Straight rail line through horizontal rung centers. No inferred structural capacity."""
    ids = a["rungs"]
    require(
        isinstance(ids, list) and len(ids) >= 2 and len(set(ids)) == len(ids),
        "list every distinct rung in ascending order",
    )
    require(
        a.get("complete") is True and a.get("pitchBasis") in ("rail", "vertical"),
        "verify installed clear widths, ladder alignment, endpoints and spacing basis",
    )
    for key in ("widthErrorUm", "pitchErrorUm", "angleErrorMilliDegrees"):
        require(
            type(a.get(key)) is int and a[key] >= 0,
            "provide bounded ladder uncertainties",
        )
    widths, pitches = [], []
    centers = []
    x, y, _, t, _, _, _ = boxes[ids[0]]
    rounded = False
    for guid in ids:
        obj = products[guid]
        require(
            obj.is_a("IfcMember")
            and obj.PredefinedType == "USERDEFINED"
            and obj.ObjectType == "LadderRung",
            "identify the usable part of each rung",
        )
        rx, ry, z, turn, w, d, h = boxes[guid]
        cross, run = rotate(rx - x, ry - y, -t)
        require(
            (turn - t) % 2 == 0 and cross == 0 and w > d and w == int(w),
            "check rung widths and alignment",
        )
        widths.append(int(w))
        center = z + h / 2
        if centers:
            prev, level, top = centers[-1]
            dr, dz = run - prev, center - level
            require(z >= top and dz > 0, "rungs overlap or are out of order")
            initial = centers[0][1]
            require(
                dr * (center - initial) == run * dz, "ladder slope changes along run"
            )
            squared = dz**2 + (dr**2 if a["pitchBasis"] == "rail" else 0)
            pitch = isqrt(int(squared))
            rounded |= pitch**2 != squared
            pitches.append(pitch)
        centers.append((run, center, z + h))
    incline = round(
        degrees(
            atan2(float(centers[-1][1] - centers[0][1]), float(abs(centers[-1][0])))
        )
        * 1000
    )
    info["roundingUm"] = int(rounded)
    info["angleAllowanceMilliDegrees"] = 1
    return {
        "complete": True,
        "widthsUm": widths,
        "pitchesUm": pitches,
        "pitchBasis": a["pitchBasis"],
        "widthErrorUm": a["widthErrorUm"],
        "pitchErrorUm": a["pitchErrorUm"] + int(rounded),
        "angleMilliDegrees": incline,
        "angleErrorMilliDegrees": a["angleErrorMilliDegrees"] + 1,
    }


def loft_ladder_facts(entries, loft_checks, products, boxes, details):
    facts = []
    floors = {f["subject"]: f for f in loft_checks if f["rule"] == "loftFloorArea"}
    owners = {}
    for guid, entry in entries.items():
        a = entry.get("ladder")
        if isinstance(a, dict) and isinstance(a.get("rungs"), list):
            for rung in a["rungs"]:
                require(isinstance(rung, str), "invalid rung ID")
                require(
                    owners.setdefault(rung, guid) == guid,
                    "rungs assigned to multiple lofts",
                )
    for guid, entry in sorted(entries.items()):
        if "ladder" not in entry:
            continue
        a = entry["ladder"]
        info = {}
        details[guid]["ladder"] = info
        base = floors[guid]
        si = base.get("unitBasis") == "SI"
        unit = "g" if si else "milli-lb"
        ladder = None
        try:
            ladder = ladder_survey(a, products, boxes, info)
        except (ValueError, TypeError, KeyError, AttributeError, IndexError) as exc:
            info["problem"] = str(exc)
        if ladder is not None:
            try:
                require(
                    a.get("ratingsConfirmed") is True, "verify installed load ratings"
                )
                ratings = []
                field = "RatedLoadGrams" if si else "RatedLoadMilliLb"
                for key in a["rungs"]:
                    definition = occurrence_set(
                        products[key], "OregonRungRating", "IfcPropertySet"
                    )
                    prop = named_values(definition.HasProperties)[field]
                    require(
                        prop.is_a("IfcPropertySingleValue")
                        and prop.Unit is None
                        and prop.NominalValue.is_a("IfcInteger")
                        and prop.NominalValue.wrappedValue > 0,
                        "supply a positive documented rung rating",
                    )
                    ratings.append(prop.NominalValue.wrappedValue)
                    info.setdefault("ratingDefinitions", {})[key] = definition.GlobalId
                ladder.update(ratings=ratings, ratingsConfirmed=True, ratingUnit=unit)
            except (ValueError, TypeError, KeyError, AttributeError, IndexError) as exc:
                info["ratingProblem"] = str(exc)
        for rule in (
            "loftRungWidth",
            "loftPitchMin",
            "loftPitchMax",
            "loftPitchSpread",
            "loftIncline",
            "loftRungRating",
        ):
            measure = (
                "millidegrees"
                if rule == "loftIncline"
                else unit if rule == "loftRungRating" else "um"
            )
            facts.append(dict(base, rule=rule, unit=measure, ladder=ladder))
    return facts


def loft_facts(entries, products, boxes, surveyed, scale, context):
    facts, details = [], {}
    for guid, a in sorted(entries.items()):
        require(
            guid in products and products[guid].is_a("IfcSlab"),
            "identify a sleeping loft slab",
        )
        info = {}
        details[guid] = info
        checks = {}
        for rule in (
            "loftFloorArea",
            "loftHighArea",
            "loftHeadroom",
            "loftBelow",
            "loftRoomShare",
        ):
            unit = "um" if rule in ("loftBelow", "loftHeadroom") else "um2"
            f = base_fact(
                a, guid, rule, unit, surveyed and a.get("footprintConfirmed") is True
            )
            f.update(
                unitBasis=a.get("unitBasis"),
                amendmentConfirmed=a.get("amendmentConfirmed"),
            )
            f.pop("uncertainty")
            facts.append(f)
            checks[rule] = f
        try:
            deck = boxes[guid]
            x, y, z, t, w, d, _ = deck
            require(
                products[guid].PredefinedType == "FLOOR"
                and a.get("depthAxis") in ("X", "Y"),
                "confirm floor role and depth axis",
            )
            depth = w if a["depthAxis"] == "X" else d
            require(
                depth == int(depth) and w * d == int(w * d),
                "use whole micrometres and square micrometres",
            )
            loft = {"areaUm2": int(w * d), "depthUm": int(depth)}
            for key in ("depthErrorUm", "areaErrorUm2"):
                require(
                    type(a.get(key)) is int and a[key] >= 0,
                    "bound floor area and depth errors",
                )
                loft[key] = a[key]
            require(type(a.get("permanentEgress")) is bool, "confirm egress type")
            loft.update(
                permanentEgress=a["permanentEgress"],
                singleLoft=a.get("singleLoft"),
                dwelling13D=a.get("dwelling13D"),
            )
            for f in checks.values():
                f["loft"] = loft
        except (ValueError, TypeError, KeyError, AttributeError, IndexError) as exc:
            info["floorProblem"] = str(exc)
            continue
        try:
            require(
                a.get("ceilingConfirmed") is True,
                "confirm full horizontal ceiling survey",
            )
            loft["zones"] = ceiling_zones(deck, a["ceilings"], products, boxes)
            loft["heightErrorUm"] = a.get("heightErrorUm")
        except (ValueError, TypeError, KeyError, AttributeError, IndexError) as exc:
            info["ceilingProblem"] = str(exc)
        try:
            base = a["floorBelow"]
            floor = boxes[base]
            bottom = floor[2] + floor[6]
            require(
                products[base].is_a("IfcSlab")
                and products[base].PredefinedType == "FLOOR"
                and spans_panel(floor, deck)
                and bottom < z
                and a.get("belowConfirmed") is True,
                "verify lower finished floor and objects affecting clear height",
            )
            extent = z - bottom
            clear, obstruction = min(
                (
                    (gap, obj)
                    for _, _, obj, gap in intrusions(
                        (x, y, bottom, t, w, d, extent), boxes
                    )
                ),
                default=(extent, None),
            )
            below = checks["loftBelow"]
            below["uncertainty"] = a.get("belowErrorUm")
            info.update(obstruction=obstruction, roundingUm=record_value(below, clear))
        except (ValueError, TypeError, KeyError, AttributeError, IndexError) as exc:
            info["belowProblem"] = str(exc)
        try:
            obj = products[a["room"]]
            room = box(obj, scale, context)
            area = room[4] * room[5]
            require(
                obj.is_a("IfcSpace")
                and spans_panel(room, deck)
                and room[2] < z
                and room[2] + room[6] >= z + deck[6]
                and area == int(area)
                and a.get("roomConfirmed") is True,
                "verify complete enclosing room footprint",
            )
            loft.update(roomAreaUm2=int(area), roomErrorUm2=a.get("roomErrorUm2"))
        except (ValueError, TypeError, KeyError, AttributeError, IndexError) as exc:
            info["roomProblem"] = str(exc)
    return facts, details


def dedicated_facts(entries, products, boxes, surveyed, items):
    """Classify the full vertical survey. Lean chooses the required extent."""
    facts, details = [], {}
    for guid, a in sorted(entries.items()):
        require(
            guid in products and products[guid].is_a("IfcElectricDistributionBoard"),
            "identify the distribution board for dedicated space",
        )
        panel = items.get(guid, {})
        fact = base_fact(a, guid, "dedicatedHeight", "um", surveyed)
        for key in ("unitBasis", "systemVolts", "currentKind"):
            fact[key] = panel.get(key)
        fact.update(
            installation=a.get("installation"),
            footprintConfirmed=a.get("footprintConfirmed"),
        )
        detail = {"datum": a.get("datum"), "ceiling": a.get("ceiling")}
        try:
            require(
                panel.get("edition") == fact["edition"]
                and bool(str(panel.get("source") or "").strip()),
                "confirm panel identity, supply and edition",
            )
            board = boxes[guid]
            x, y, z, t, w, d, h = board
            datum = a["datum"]
            base = boxes[datum]
            require(
                products[datum].is_a("IfcSlab") and spans_panel(base, board),
                "provide a floor or grade slab spanning the footprint",
            )
            bottom = base[2] + base[6]
            top = z + h - bottom
            require(
                bottom <= z and top == int(top),
                "verify datum and panel top in whole micrometres",
            )
            fact["equipmentTopUm"] = int(top)
            if fact["installation"] == "indoor":
                ceiling = a["ceiling"]
                surface = boxes[ceiling]
                require(
                    (
                        products[ceiling].is_a("IfcSlab")
                        or products[ceiling].is_a("IfcRoof")
                    )
                    and spans_panel(surface, board)
                    and ceiling != datum,
                    "provide a structural ceiling spanning the footprint",
                )
                probe = surface[2] - bottom
                require(
                    probe == int(probe) and probe > 0,
                    "verify structural ceiling elevation",
                )
                fact["structuralCeilingUm"] = int(probe)
            else:
                require(
                    fact["installation"] == "outdoor" and a.get("ceiling") is None,
                    "outdoor surveys cannot use a ceiling",
                )
                probe = a["probeUm"]
                require(
                    type(probe) is int and probe > 0,
                    "confirm positive outdoor survey height",
                )
            fact["probeUm"] = int(probe)
            region = (x, y, bottom, t, w, d, probe)
            hits = {
                other: gap
                for _, _, other, gap in intrusions(region, boxes)
                if other != guid
            }
            detail.update(
                datumElevationUm=str(bottom),
                candidatesUm={g: str(v) for g, v in hits.items()},
            )
            roles = a.get("systems", {})
            require(
                isinstance(roles, dict)
                and set(roles) == set(hits)
                and all(r in ("foreign", "electrical") for r in roles.values()),
                "classify every intersecting system and remove stale assignments",
            )
            fact["systemsClassified"] = a.get("systemsClassified")
            extent, blocker = min(
                ((hits[g], g) for g in hits if roles[g] == "foreign"),
                default=(probe, None),
            )
            detail.update(obstruction=blocker, roundingUm=record_value(fact, extent))
        except (KeyError, ValueError, TypeError, AttributeError, IndexError) as exc:
            detail["problem"] = str(exc)
            fact["coverageConfirmed"] = False
        facts.append(fact)
        details[guid] = detail
    return facts, details


def panel_space_facts(entries, products, boxes, scale, context, surveyed, items):
    """Measure a nominated rectangular workspace, allowing lateral offsets."""
    facts, details = [], {}
    for guid, a in sorted(entries.items()):
        panel = a.get("panel")
        require(
            guid in products
            and products[guid].is_a("IfcSpace")
            and panel in items
            and products[panel].is_a("IfcElectricDistributionBoard"),
            "identify the working space and panel",
        )
        obj, equipment = products[guid], items[panel]
        covered = (
            surveyed
            and len(boxes) > 1
            and a.get("standingSurfaceConfirmed") is True
            and a.get("footprintConfirmed") is True
            and equipment.get("scopeConfirmed") is True
            and equipment.get("exceptionsCleared") is True
            and bool(str(equipment.get("source") or "").strip())
        )
        detail = {"panel": panel, "widthAxis": a.get("widthAxis")}
        pair = []
        for rule in ("panelWidth", "panelHeight"):
            f = base_fact(a, guid, rule, "um", covered)
            for key in (
                "edition",
                "currentKind",
                "systemVolts",
                "unitBasis",
                "energizedService",
                "voltsToGround",
                "facingCondition",
            ):
                f[key] = equipment.get(key)
            pair.append(f)
        try:
            require(
                equipment.get("rule", "panelDepth") == "panelDepth",
                "replacement surveys need separate review",
            )
            require(
                obj.PredefinedType == "USERDEFINED"
                and obj.ObjectType == "PanelWorkingSpace",
                "expected PanelWorkingSpace",
            )
            region = transverse_box(obj, a.get("widthAxis"), scale, context)
            x, y, z, t, w, d, h = region
            px, py, pz, pt, pw, pd, ph = boxes[panel]
            face = equipment.get("face")
            require(face in ("+Y", "-Y"), "identify the panel front")
            normal = (pt + (2 if face == "-Y" else 0)) % 4
            lateral, forward = rotate(x - px, y - py, -normal)
            require(
                (t - normal) % 2 == 0
                and 2 * forward == pd + d
                and 2 * abs(lateral) + pw <= w
                and z <= pz
                and z + h >= pz + ph,
                "survey must abut and include the entire panel front",
            )
            dimensions = {
                "equipmentWidthUm": pw,
                "equipmentHeightUm": ph,
                "surveyWidthUm": w,
                "surveyHeightUm": h,
                "surveyDepthUm": d,
            }
            require(
                all(n.denominator == 1 for n in dimensions.values()),
                "supply integral micrometre panel and survey dimensions",
            )
            for fact in pair:
                fact.update({key: int(value) for key, value in dimensions.items()})
            center = -lateral if t == normal else lateral
            left, right = -w / 2, w / 2
            obstacles = list(intrusions(region, boxes))
            detail["obstructions"] = sorted(other for _, _, other, _ in obstacles)
            detail["frameUmAndQuarterTurns"] = [str(v) for v in region[:4]]
            for lo, hi, _, _ in obstacles:
                if hi <= center - pw / 2:
                    left = max(left, hi)
                elif lo >= center + pw / 2:
                    right = min(right, lo)
                else:
                    left = right = 0
                    break
            height, blocker = min(
                ((gap, other) for _, _, other, gap in obstacles), default=(h, None)
            )
            detail.update(
                heightBlocker=blocker,
                widthRoundingUm=record_value(pair[0], right - left),
                heightRoundingUm=record_value(pair[1], height),
            )
        except (KeyError, ValueError, TypeError, AttributeError, IndexError) as exc:
            detail["problem"] = str(exc)
            for fact in pair:
                fact["coverageConfirmed"] = False
        details[guid] = detail
        facts.extend(pair)
    return facts, details


def aisle_layout(
    guid, entry, products, scale, context, detail, *, measure_length=False
):
    aisle = products[guid]
    require(
        aisle.is_a("IfcSpace")
        and aisle.PredefinedType == "USERDEFINED"
        and aisle.ObjectType == "ParkingAccessAisle",
        "expected ParkingAccessAisle volume",
    )
    axis = entry.get("widthAxis")
    region = transverse_box(aisle, axis, scale, context)
    x, y, z, t, w, d, _ = region
    volumes = {guid: region}
    stalls = entry.get("stalls", {})
    require(
        isinstance(stalls, dict) and len(stalls) in (1, 2),
        "identify one or two served stalls",
    )
    sides = set()
    wide = False
    passenger_match = None
    detail["stalls"] = {}
    for stall_id, evidence in sorted(stalls.items()):
        stall = products[stall_id]
        require(
            stall.is_a("IfcSpace")
            and stall.PredefinedType == "PARKING"
            and stall.ObjectType in STALL_TYPES - {"Standard"},
            "expected an accessible stall designation",
        )
        wide |= stall.ObjectType in ("VanAccessible", "WheelchairUserOnly")
        stall_axis = evidence.get("widthAxis")
        volume = transverse_box(stall, stall_axis, scale, context)
        sx, sy, sz, st, sw, sd, _ = volume
        across, along = rotate(sx - x, sy - y, -t)
        require(
            (st - t) % 2 == 0
            and sz == z
            and 2 * abs(across) == w + sw
            and (
                2 * abs(along) < sd + d if measure_length else 2 * abs(along) + sd <= d
            ),
            "verify same-level adjacency and shared length",
        )
        side = 1 if across > 0 else -1
        require(side not in sides, "shared stalls must flank the aisle")
        sides.add(side)
        relative = ("-" if side == (1 if st == t else -1) else "+") + stall_axis
        if len(stalls) == 1 and evidence.get("passengerSide") in (
            "+" + stall_axis,
            "-" + stall_axis,
        ):
            passenger_match = int(relative == evidence["passengerSide"])
        detail["stalls"][stall_id] = {"role": stall.ObjectType, "aisleSide": relative}
        volumes[stall_id] = volume
    return volumes, wide, passenger_match


def aisle_facts(entries, products, boxes, scale, context, confirmed, surveyed):
    facts, details = [], {}
    assigned = set()
    for guid, a in sorted(entries.items()):
        require(guid in products, "unknown access aisle ID")
        covered = confirmed and a.get("layoutConfirmed") is True
        width = base_fact(a, guid, "parkingAisleWidth", "um", covered)
        side = base_fact(a, guid, "parkingAisleSide", "match", covered)
        side["uncertainty"] = a.get("classificationUncertainty")
        detail = {}
        volumes = {guid: None}
        try:
            volumes, wide, match = aisle_layout(
                guid, a, products, scale, context, detail
            )
            width["vanAisle"] = wide
            detail["roundingUm"] = record_value(width, volumes[guid][4])
            side.update(sharedAisle=len(volumes) == 3, measured=match)
        except (ValueError, TypeError, KeyError, AttributeError, IndexError) as exc:
            detail["problem"] = str(exc)
        require(not assigned.intersection(volumes), "reused parking survey subject")
        assigned.update(volumes)
        results = [width, side]
        detail["obstructions"] = {}
        for subject, volume in volumes.items():
            complete = (
                covered
                and surveyed
                and bool(boxes)
                and a.get("obstacleSurveyConfirmed") is True
            )
            obstacles = base_fact(a, subject, "parkingIntrusions", "objects", complete)
            obstacles["uncertainty"] = a.get("classificationUncertainty")
            if volume is not None and complete:
                blockers = sorted(other for _, _, other, _ in intrusions(volume, boxes))
                detail["obstructions"][subject] = blockers
                obstacles["measured"] = len(blockers)
            results.append(obstacles)
        for fact in results:
            fact["pdxLongTerm"] = a.get("pdxLongTerm")
        facts.extend(results)
        details[guid] = detail
    return facts, details


def parking_partition(entries, model, products):
    """Resolve parking facilities without assuming federal or state eligibility."""
    groups = [g for g in model.by_type("IfcGroup") if g.ObjectType == "ParkingLot"]
    by_id = {g.GlobalId: g for g in groups}
    require(
        len(groups) == len(by_id) and all(by_id) and not by_id.keys() & products.keys(),
        "missing or duplicate lot GlobalId",
    )
    require(entries.keys() <= by_id.keys(), "unknown parking lot ID")
    lots, assigned = {}, []
    for guid, group in by_id.items():
        members = [s for rel in group.IsGroupedBy for s in rel.RelatedObjects]
        require(
            all(s.is_a("IfcSpace") and s.PredefinedType == "PARKING" for s in members),
            "lot membership must contain only PARKING spaces",
        )
        assigned.extend(s.GlobalId for s in members)
        lots[guid] = {s.GlobalId: s.ObjectType for s in members}
    require(len(set(assigned)) == len(assigned), "stall assigned more than once")
    stalls = {
        k
        for k, v in products.items()
        if v.is_a("IfcSpace") and v.PredefinedType == "PARKING"
    }
    return lots, stalls - set(assigned)


def ada_facilities(entries, model, products, confirmed):
    if not entries:
        return [], {}
    lots, unassigned = parking_partition(entries, model, products)
    facts, details = [], {}
    for guid, a in sorted(entries.items()):
        members = lots[guid]
        detail = details[guid] = {"members": members, "unassigned": sorted(unassigned)}
        allocation = None
        try:
            uses = a["uses"]
            require(
                set(uses) == set(members)
                and members
                and set(members.values()) <= STALL_TYPES,
                "verify parking designations and complete use allocation",
            )
            groups = {
                k: {"total": 0, "eligible": 0}
                for k in ("general", "hospital", "therapy", "resident", "extra")
            }
            vans = 0
            for key, role in members.items():
                pool = groups[uses[key]]
                pool["total"] += 1
                pool["eligible"] += int(role != "Standard")
                vans += int(role in ("VanAccessible", "WheelchairUserOnly"))
            allocation = dict(
                groups,
                vans=vans,
                dwellingUnits=a["dwellingUnits"],
                mobilityUnits=a["mobilityUnits"],
                inventoryConfirmed=a.get("inventoryConfirmed"),
                distributionConfirmed=a.get("distributionConfirmed"),
            )
        except (KeyError, TypeError, ValueError) as exc:
            detail["problem"] = str(exc)
        for rule, unit in (("adaCount", "shortfall"), ("adaVanCount", "stalls")):
            f = base_fact(
                a,
                guid,
                rule,
                unit,
                confirmed and not unassigned and allocation is not None,
            )
            f["adaFacility"] = allocation
            facts.append(f)
    return facts, details


def ada_overhead(b, entry, pair, products, boxes, scale, context, detail):
    routes = entry["routes"]
    require(
        isinstance(routes, list) and routes and len(set(routes)) == len(routes),
        "identify all route volumes",
    )
    regions = dict(pair)
    for key in routes:
        obj = products[key]
        require(
            obj.is_a("IfcSpace")
            and obj.PredefinedType == "USERDEFINED"
            and obj.ObjectType == "VanVehicleRoute",
            "verify vehicle route volume",
        )
        regions[key] = box(obj, scale, context)
    limits = []
    detail["overhead"] = {}
    for key, region in regions.items():
        hits = [(gap, other) for _, _, other, gap in intrusions(region, boxes)]
        height, blocker = min(hits, default=(region[6], None))
        detail["overhead"][key] = {"obstacle": blocker, "heightUm": str(height)}
        limits.append(height)
    b.update(
        clearancesUm=list(map(int, limits)),
        probeUm=int(min(box[6] for box in regions.values())),
        routesConfirmed=entry.get("routesConfirmed"),
    )
    e = entry.get("clearanceErrorUm")
    if type(e) is int and e >= 0:
        b["clearanceErrorUm"] = e + int(any(h != int(h) for h in limits))


def ada_sign(b, entry, products, boxes, detail):
    if entry.get("signPresent") is False:
        require(entry.get("sign") is None, "resolve contradictory sign record")
        b["signPresent"] = False
        return
    key = entry["sign"]
    obj = products[key]
    require(
        entry.get("signPresent") is True
        and obj.is_a("IfcBuildingElementProxy")
        and obj.ObjectType == "ParkingSign"
        and obj.PredefinedType == "USERDEFINED",
        "identify the assigned sign panel",
    )
    sign = boxes[key]
    b.update(
        signPresent=True, symbol=entry.get("symbol"), vanLegend=entry.get("vanLegend")
    )
    floor = entry["finish"]
    plane = boxes[floor]
    require(
        products[floor].is_a("IfcSlab") and spans_panel(plane, sign),
        "identify adjacent finish under sign",
    )
    gap = sign[2] - plane[2] - plane[6]
    require(gap >= 0, "sign starts below finished surface")
    detail.update(sign=key, finish=floor)
    b["signHeightUm"] = int(gap)
    e = entry.get("signErrorUm")
    if type(e) is int and e >= 0:
        b["signErrorUm"] = e + int(gap != int(gap))


def integral_um(n):
    require(n == int(n), "survey requires integral micrometres")
    return int(n)


def parking_grid(obj, region, axis, scale, context):
    """Rectilinear survey in common aisle axes, with world elevations."""
    require(
        obj.is_a("IfcAnnotation")
        and obj.ObjectType == "ParkingFinishGrid"
        and obj.ObjectPlacement
        and obj.Representation,
        "identify a placed parking finish grid",
    )
    (rep,) = obj.Representation.Representations
    require(
        rep.ContextOfItems == context
        and rep.RepresentationIdentifier == "Axis"
        and rep.RepresentationType == "Curve3D"
        and len(rep.Items) >= 2,
        "expected a grid of surveyed rows",
    )
    x, y, z, t = placed_frame(obj.ObjectPlacement, scale, 0, 0, 0, 0)
    cx, cy = rotate(region[0], region[1], -axis)
    rows = {}
    for line in rep.Items:
        require(
            line.is_a("IfcPolyline") and len(line.Points) >= 2,
            "expected 3D polyline rows",
        )
        row = []
        station = None
        for point in line.Points:
            dx, dy, dz = (Fraction(str(n)) * scale for n in point.Coordinates)
            dx, dy = rotate(dx, dy, t)
            u, v = rotate(x + dx, y + dy, -axis)
            require(station is None or v == station, "row must follow stall width")
            station = v
            row.append((u, integral_um(z + dz)))
        if row[0][0] > row[-1][0]:
            row.reverse()
        require(
            station not in rows
            and all(row[j - 1][0] < row[j][0] for j in range(1, len(row))),
            "repeated or reversed grid stations",
        )
        rows[station] = row
    ys = sorted(rows)
    xs = [u for u, _ in rows[ys[0]]]
    require(
        xs[0] == cx - region[4] / 2
        and xs[-1] == cx + region[4] / 2
        and ys[0] == cy - region[5] / 2
        and ys[-1] == cy + region[5] / 2
        and all([u for u, _ in row] == xs for row in rows.values()),
        "grid must span the complete rectangle with matching columns",
    )
    facets = []
    for j in range(1, len(ys)):
        lo, hi = ys[j - 1], ys[j]
        for i in range(len(xs) - 1):
            left, right = xs[i], xs[i + 1]
            sw, se = rows[lo][i][1], rows[lo][i + 1][1]
            nw, ne = rows[hi][i][1], rows[hi][i + 1][1]
            for rx, ry in ((se - sw, ne - se), (ne - nw, nw - sw)):
                facets.append(
                    {
                        "runXUm": integral_um(right - left),
                        "runYUm": integral_um(hi - lo),
                        "riseXUm": abs(rx),
                        "riseYUm": abs(ry),
                    }
                )
    return facets, {
        xx: {yy: rows[yy][i][1] for yy in ys} for i, xx in [(0, xs[0]), (-1, xs[-1])]
    }


def survey_volumes(ids, role, products, scale, context, relevant):
    require(
        isinstance(ids, list) and len(ids) == len(set(ids)),
        "supply a unique list of survey volumes",
    )
    # An explicitly nominated subset must never hide another tagged opening,
    # approach or parked position in the same survey.
    result = {}
    for key, obj in products.items():
        if obj.is_a("IfcSpace") and obj.ObjectType == role:
            require(obj.PredefinedType == "USERDEFINED", "verify survey volume type")
            volume = box(obj, scale, context)
            if relevant(volume):
                result[key] = volume
    require(
        set(ids) == result.keys(),
        "reconcile survey list with all relevant tagged volumes",
    )
    return result


def projected_axes(a, b):
    dx, dy = rotate(b[0] - a[0], b[1] - a[1], -a[3])
    w, d = b[4:6]
    if (a[3] - b[3]) % 2:
        w, d = d, w
    return 2 * abs(dx), 2 * abs(dy), w, d


def separation(a, b):
    x, y, w, d = projected_axes(a, b)
    return x - a[4] - w, y - a[5] - d


def parking_slots(source, region, products, scale, context):
    slots = survey_volumes(
        source["openings"],
        "ParkingSurfaceOpening",
        products,
        scale,
        context,
        lambda slot: region[2] == slot[2] and max(separation(region, slot)) < 0,
    )
    result = []
    seen = []
    for slot in slots.values():
        x, y, w, d = projected_axes(region, slot)
        require(
            x + w < region[4]
            and y + d < region[5]
            and all(max(separation(slot, other)) > 0 for other in seen),
            "verify isolated interior slot projections in the parking survey",
        )
        seen.append(slot)
        travel = source.get("travelAxis")
        require(travel in ("width", "length"), "verify dominant travel axis")
        along, across = (w, d) if travel == "width" else (d, w)
        result.append({"alongUm": integral_um(along), "acrossUm": integral_um(across)})
    return result


def parking_surfaces(b, a, entry, stall, aisle, products, scale, context, trace):
    edges = []
    for tag, survey, region in (
        ("stallSurface", entry, stall),
        ("aisleSurface", a, aisle),
    ):
        source = survey.get("surface")
        if not isinstance(source, dict):
            continue
        data = b[tag] = {}
        log = trace[tag] = {}
        ref = source.get("finishRef")
        if isinstance(ref, str) and ref.strip():
            data.update(
                {
                    k: source.get(k)
                    for k in ("nonCarpet", "stable", "firm", "slipResistant")
                }
            )
        try:
            slots = parking_slots(source, region, products, scale, context)
            data.update(
                slots=slots,
                slotErrorUm=source.get("slotErrorUm"),
                openingsConfirmed=source.get("openingsConfirmed"),
            )
        except (KeyError, ValueError, TypeError, IndexError, AttributeError) as exc:
            log["slotProblem"] = str(exc)
        try:
            facets, sides = parking_grid(
                products[source["grid"]], region, aisle[3], scale, context
            )
            edges.append(sides)
            data.update(
                facets=facets,
                gridConfirmed=source.get("gridConfirmed"),
                riseErrorUm=source.get("riseErrorUm"),
            )
            log.update(grid=source["grid"], facetCount=len(facets))
        except (KeyError, ValueError, TypeError, IndexError, AttributeError) as exc:
            log["gridProblem"] = str(exc)
    if len(edges) == 2:
        left, right = edges
        (line,) = left.keys() & right.keys()
        first, second = left[line], right[line]
        if first.keys() == second.keys():
            b.update(
                seamOffsetsUm=[abs(first[y] - second[y]) for y in sorted(first)],
                seamErrorUm=entry.get("seamErrorUm"),
                noOtherSteps=entry.get("noOtherSteps"),
            )
        else:
            trace["seamProblem"] = "verify matching longitudinal seam stations"


def parking_overhang(b, entry, stall, aisle, products, scale, context, trace):
    try:

        def parked(volume):
            x, y, _, _ = projected_axes(stall, volume)
            return volume[2] == stall[2] and x <= stall[4] and y <= stall[5]

        vehicles = survey_volumes(
            entry["parkedEnvelopes"],
            "ParkedVehicleEnvelope",
            products,
            scale,
            context,
            parked,
        )

        def adjacent(route):
            return route[2] == stall[2] and any(
                max(separation(region, route)) <= 0
                for region in (stall, aisle, *vehicles.values())
            )

        routes = survey_volumes(
            entry["protectedRoutes"],
            "RequiredRouteStrip",
            products,
            scale,
            context,
            adjacent,
        )
        require(routes and vehicles, "identify route strips and parked envelopes")
        gaps = []
        for key, route in routes.items():
            contacts = [separation(region, route) for region in (stall, aisle)]
            require(
                route[2] == stall[2]
                and any(max(c) == 0 and min(c) < 0 for c in contacts)
                and all(max(c) >= 0 for c in contacts),
                "verify adjacent required route strips",
            )
            for vehicle, volume in vehicles.items():
                x, y, _, _ = projected_axes(stall, volume)
                require(
                    x < stall[4] and y < stall[5] and volume[2] == stall[2],
                    "verify parked footprint and datum",
                )
                gap = integral_um(max(separation(route, volume)))
                gaps.append({"route": key, "vehicle": vehicle, "twiceGapUm": gap})
        trace["parkedGaps"] = gaps
        b.update(
            twiceGapsUm=[p["twiceGapUm"] for p in gaps],
            gapErrorUm=entry.get("gapErrorUm"),
            parkingConfirmed=entry.get("parkingConfirmed"),
        )
    except (KeyError, ValueError, TypeError, IndexError, AttributeError) as exc:
        trace["parkingProblem"] = str(exc)


def ramp_surface(obj, scale, context, entry):
    """Complete rectangular walking surface, along the flight's confirmed local X axis."""
    require(
        obj.is_a("IfcRampFlight")
        and obj.PredefinedType == "STRAIGHT"
        and obj.ObjectPlacement
        and obj.Representation
        and not obj.HasOpenings
        and not obj.IsDecomposedBy
        and not obj.IsNestedBy,
        "expected one straight flight without openings or parts",
    )
    return walking_surface(obj, scale, context, entry, allow_level=False)


def park_walk_dimensions(obj, entry):
    """One reviewed walking plane in the project's validated SI length unit."""
    (project,) = obj.file.by_type("IfcProject")
    (context,) = project.RepresentationContexts
    (unit,) = [u for u in project.UnitsInContext.Units if getattr(u, "UnitType", None) == "LENGTHUNIT"]
    scale = 1000 if unit.Prefix else 1000000
    require(
        obj.ObjectPlacement and obj.Representation
        and entry.get("travelAxis") == "localX"
        and context.CoordinateSpaceDimension == 3
        and context.Precision is not None and context.Precision > 0,
        "supply a placed surface and explicit 3D model precision",
    )
    dims = walking_surface(obj, scale, context, entry, allow_level=True)
    dims.pop("straightPlanarRun")
    # Bound the conversion of each endpoint through binary64 and decimal.
    mesh = obj.Representation.Representations[0].Items[0]
    require(mesh.Closed is False, "confirm a surveyed surface without a solid body")
    conversion = max(
        Fraction(ulp(n)) for point in mesh.Coordinates.CoordList for n in point
    )
    allowance = ceil((4 * conversion + 2 * Fraction(str(context.Precision))) * scale)
    for reading in dims.values():
        reading["error"] += allowance
    return dims


def walking_surface(obj, scale, context, entry, *, allow_level):
    """Read two triangles spanning one rectangular walking plane."""
    placed_frame(obj.ObjectPlacement, scale, 0, 0, 0, 0)
    (rep,) = obj.Representation.Representations
    (mesh,) = rep.Items
    require(
        rep.ContextOfItems == context
        and rep.RepresentationIdentifier == "Body"
        and rep.RepresentationType == "Tessellation"
        and mesh.is_a("IfcTriangulatedFaceSet")
        and not mesh.Closed
        and mesh.PnIndex is None
        and len(mesh.CoordIndex) == 2,
        "expected one open, directly indexed ramp surface",
    )
    points = [
        tuple(integral_um(Fraction(str(n)) * scale) for n in point)
        for point in mesh.Coordinates.CoordList
    ]
    heights = {(x, y): z for x, y, z in points}
    require(len(heights) == len(points) == 4, "expected four distinct plan corners")
    x0, x1 = sorted({x for x, y in heights})
    y0, y1 = sorted({y for x, y in heights})
    a, b, c, d = (heights[xy] for xy in ((x0, y0), (x1, y0), (x1, y1), (x0, y1)))
    require(a + c == b + d and (allow_level or a != b), "expected a single walking plane")
    first, second = (set(f) for f in mesh.CoordIndex)
    require(
        len(first) == len(second) == 3 and first | second == {1, 2, 3, 4},
        "invalid ramp triangles",
    )
    i, j = first & second
    require(
        points[i - 1][0] != points[j - 1][0] and points[i - 1][1] != points[j - 1][1],
        "triangles must share a diagonal",
    )

    def reading(n):
        error = entry.get("dimensionErrorUm")
        require(
            type(error) is int and error >= 0,
            "confirm the error bound for each dimension",
        )
        return {"value": abs(n), "error": error}

    return {
        "runUm": reading(x1 - x0),
        "spanUm": reading(y1 - y0),
        "riseUm": reading(b - a),
        "crossRiseUm": reading(d - a),
        "straightPlanarRun": True,
    }


def ramp_facts(entries, products, scale, context, confirmed):
    facts, details = [], {}
    require(set(entries) <= products.keys(), "unknown ramp flight")
    for guid, entry in sorted(entries.items()):
        obj = products[guid]
        trace = details[guid] = {"entity": obj.is_a()}
        record = {}
        try:
            require(entry.get("travelAxis") == "localX", "confirm the travel axis")
            record = ramp_surface(obj, scale, context, entry)
            trace["dimensions"] = record.copy()
            for key in ("newConstruction", "accessibleRoute", "fullRunConfirmed"):
                if type(entry.get(key)) is bool:
                    record[key] = entry[key]
        except (ValueError, TypeError, AttributeError, IndexError, KeyError) as exc:
            trace["problem"] = str(exc)
        for rule in ("adaRampSlope", "adaRampCross", "adaRampRise"):
            fact = base_fact(entry, guid, rule, "determination", confirmed)
            fact.update(rampReview=record, unitBasis=entry.get("unitBasis"))
            facts.append(fact)
    return facts, details


def ada_aisles(entries, products, boxes, scale, context, confirmed, surveyed):
    facts, details, assigned = [], {}, set()
    site = sum(
        1
        for obj in products.values()
        if obj.is_a("IfcSpace") and obj.PredefinedType == "PARKING"
    )
    for guid, a in sorted(entries.items()):
        detail = details[guid] = {}
        stalls = a.get("stalls", {})
        require(
            guid in products
            and isinstance(stalls, dict)
            and len(stalls) in (1, 2)
            and not assigned.intersection(stalls),
            "identify one or two distinct federal parking spaces",
        )
        assigned.update(stalls)
        covered = confirmed and a.get("layoutConfirmed") is True
        try:
            volumes, _, _ = aisle_layout(
                guid, a, products, scale, context, detail, measure_length=True
            )
        except (ValueError, TypeError, AttributeError, KeyError, IndexError) as exc:
            detail["problem"] = str(exc)
            covered = False
        for key, entry in sorted(stalls.items()):
            b = {
                k: entry.get(k)
                for k in ("angled", "stallMarked", "assignedResidential")
            }
            b.update(
                {k: a.get(k) for k in ("aisleMarked", "routeAdjoins", "roadwayOverlap")}
            )
            if a.get("wholeSiteConfirmed") is True:
                b["siteTotal"] = site
            if covered:
                trace = detail["stalls"][key]
                stall, aisle = volumes[key], volumes[guid]
                b["van"] = trace["role"] in ("VanAccessible", "WheelchairUserOnly")
                parking_surfaces(
                    b, a, entry, stall, aisle, products, scale, context, trace
                )
                parking_overhang(
                    b, entry, stall, aisle, products, scale, context, trace
                )
                passenger = entry.get("passengerSide")
                if passenger in ("+" + entry["widthAxis"], "-" + entry["widthAxis"]):
                    b["passengerSide"] = passenger == trace["aisleSide"]
                _, offset = rotate(stall[0] - aisle[0], stall[1] - aisle[1], -aisle[3])
                twice = 2 * abs(offset)
                b.update(
                    stallLengthUm=int(stall[5]),
                    aisleLengthUm=int(aisle[5]),
                    twiceOffsetUm=int(twice),
                )
                if a.get("markingDatumConfirmed") is True:
                    b.update(stallWidthUm=int(stall[4]), aisleWidthUm=int(aisle[4]))
                for name, values in (
                    ("stallErrorUm", [stall[4]]),
                    ("aisleErrorUm", [aisle[4]]),
                    ("lengthErrorUm", [stall[5], aisle[5], twice]),
                ):
                    e = a.get(name)
                    if type(e) is int and e >= 0:
                        b[name] = e + sum(n != int(n) for n in values)
                if b["van"] and surveyed and boxes:
                    try:
                        ada_overhead(
                            b,
                            entry,
                            {guid: aisle, key: stall},
                            products,
                            boxes,
                            scale,
                            context,
                            trace,
                        )
                    except (
                        ValueError,
                        TypeError,
                        AttributeError,
                        KeyError,
                        IndexError,
                    ) as exc:
                        trace["routeProblem"] = str(exc)
                if "signPresent" in entry:
                    try:
                        ada_sign(b, entry, products, boxes, trace)
                    except (
                        ValueError,
                        TypeError,
                        AttributeError,
                        KeyError,
                        IndexError,
                    ) as exc:
                        trace["signProblem"] = str(exc)
            for rule, unit in (
                ("adaWidths", "pair"),
                ("adaLength", "um"),
                ("adaAisleSide", "match"),
                ("adaLayout", "layout"),
                ("adaHeadroom", "um"),
                ("adaSignContent", "sign"),
                ("adaSignHeight", "um"),
                ("adaSlope", "survey"),
                ("adaLevel", "survey"),
                ("adaFinish", "survey"),
                ("adaOpenings", "survey"),
                ("adaOverhang", "survey"),
            ):
                f = base_fact(a, key, rule, unit, covered)
                f.update(unitBasis=a.get("unitBasis"), adaBay=b)
                facts.append(f)
    return facts, details


def parking_facts(entries, model, products, confirmed):
    if not entries:
        return [], {}
    lots, unassigned = parking_partition(entries, model, products)
    complete = not unassigned
    facts, details = [], {}
    for guid, a in sorted(entries.items()):
        members = lots[guid]
        known = bool(members) and set(members.values()) <= STALL_TYPES
        covered = (
            confirmed and complete and known and a.get("inventoryConfirmed") is True
        )
        detail = {
            "members": members,
            "unassigned": sorted(unassigned),
            "unknownTypes": sorted(
                k for k, v in members.items() if v not in STALL_TYPES
            ),
        }
        details[guid] = detail
        if known:
            types = list(members.values())
            reserved = types.count("WheelchairUserOnly")
            van = reserved + types.count("VanAccessible")
            counts = {
                "total": len(types),
                "accessible": van + types.count("Accessible"),
                "van": van,
                "reserved": reserved,
            }
            detail["counts"] = counts
        for rule, key in [
            ("parkingCount", "accessible"),
            ("parkingVanCount", "van"),
            ("parkingReservedCount", "reserved"),
        ]:
            fact = base_fact(a, guid, rule, "stalls", covered)
            fact.update(
                pdxLongTerm=a.get("pdxLongTerm"),
                partialHundredConfirmed=a.get("partialHundredConfirmed"),
            )
            if known:
                fact.update(lot=counts, measured=counts[key])
            facts.append(fact)
    return facts, details


FIRE_UNITS = {
    "pdxHydrantWidth": "um",
    "pdxDeadEndWidth": "um",
    "pdxGateWidth": "um",
    "pdxGateMotion": "motion",
    "pdxLaneSigns": "sides",
}


def fire_position(region, obj):
    """Box center and plan extents relative to a straight survey strip."""
    x, y, _, angle, _, length, _ = region
    ox, oy, _, turns, w, d, _ = obj
    across, along = rotate(ox - x, oy - y, -angle)
    if (turns - angle) % 2:
        w, d = d, w
    require(abs(along) * 2 < length + d, "object beyond surveyed run")
    return across, w


def gate_motion(operation):
    if operation in {
        "SINGLE_SWING_LEFT",
        "SINGLE_SWING_RIGHT",
        "DOUBLE_DOOR_SINGLE_SWING",
        "DOUBLE_SWING_LEFT",
        "DOUBLE_SWING_RIGHT",
        "DOUBLE_DOOR_DOUBLE_SWING",
    }:
        return "swing"
    if operation in {"SLIDING_TO_LEFT", "SLIDING_TO_RIGHT", "DOUBLE_DOOR_SLIDING"}:
        return "slide"
    return {
        "ROLLINGUP": "rolling",
        "REVOLVING": "revolving",
        "FOLDING_TO_LEFT": "folding",
        "FOLDING_TO_RIGHT": "folding",
        "DOUBLE_DOOR_FOLDING": "folding",
    }.get(operation, "unknown")


def fire_access_facts(entries, products, boxes, scale, context, surveyed):
    """Require an explicit, fully surveyed straight road or open-gate envelope."""
    facts, details = [], {}
    for guid, a in sorted(entries.items()):
        checks = a.get("checks")
        require(
            isinstance(checks, list)
            and checks
            and len(checks) == len(set(checks))
            and set(checks) <= FIRE_UNITS.keys(),
            "supply distinct Portland access checks",
        )
        for rule in checks:
            access = {
                k: a.get(k)
                for k in (
                    "city",
                    "adoptionConfirmed",
                    "modification",
                    "hydrantConfirmed",
                    "deadEndConfirmed",
                    "gateKind",
                    "straightApproaches",
                    "reductionConfirmed",
                    "signsConfirmed",
                )
            }
            f = base_fact(a, guid, rule, FIRE_UNITS[rule], surveyed)
            f.update(
                fireAccess=access,
                unitBasis=a.get("unitBasis"),
                footprintConfirmed=a.get("footprintConfirmed"),
            )
            detail = {}
            details.setdefault(guid, {})[rule] = detail
            facts.append(f)
            try:
                space = products[guid]
                gate_check = rule in ("pdxGateMotion", "pdxGateWidth")
                role = "FireGateClearance" if gate_check else "FireApparatusAccess"
                require(
                    space.is_a("IfcSpace")
                    and space.PredefinedType == "USERDEFINED"
                    and space.ObjectType == role
                    and a.get("footprintConfirmed") is True,
                    "verify the full survey and its role",
                )
                region = transverse_box(space, a.get("widthAxis"), scale, context)
                width, length = region[4:6]
                if gate_check:
                    gate = products[a["gate"]]
                    require(
                        gate.is_a("IfcDoor")
                        and gate.PredefinedType == "GATE"
                        and a.get("fullyOpenConfirmed") is True,
                        "identify the fully open gate",
                    )
                    fire_position(region, boxes[gate.GlobalId])
                    detail["gate"] = gate.GlobalId
                    if rule == "pdxGateMotion":
                        access["motion"] = gate_motion(gate.OperationType)
                        detail["operation"] = gate.OperationType
                        continue
                elif rule == "pdxHydrantWidth":
                    hydrant = products[a["hydrant"]]
                    require(
                        hydrant.is_a("IfcFireSuppressionTerminal")
                        and hydrant.PredefinedType == "FIREHYDRANT",
                        "identify a hydrant on this road",
                    )
                    fire_position(region, boxes[hydrant.GlobalId])
                    detail["hydrant"] = hydrant.GlobalId
                elif rule == "pdxDeadEndWidth":
                    error = a.get("lengthErrorUm")
                    require(
                        type(error) is int and error >= 0, "supply length uncertainty"
                    )
                    access.update(
                        lengthUm=int(length),
                        lengthErrorUm=error + int(length != int(length)),
                    )
                elif rule == "pdxLaneSigns":
                    error, signs = a.get("widthErrorUm"), a.get("signs")
                    require(
                        type(error) is int
                        and error >= 0
                        and isinstance(signs, list)
                        and len(set(signs)) == len(signs),
                        "survey signage and road width uncertainty",
                    )
                    sides = {}
                    for sign in signs:
                        obj = products[sign]
                        require(
                            obj.is_a("IfcBuildingElementProxy")
                            and obj.ObjectType == "FireLaneSign",
                            "expected a fire lane sign",
                        )
                        across, w = fire_position(region, boxes[sign])
                        require(2 * abs(across) >= width + w, "unclear sign side")
                        sides[sign] = "left" if across < 0 else "right"
                    detail["sides"] = sides
                    access.update(
                        roadWidthUm=int(width),
                        widthErrorUm=error + int(width != int(width)),
                        signedSides=len(set(sides.values())),
                    )
                    continue
                clear, blockers = lane_width(region, boxes)
                detail["blockers"] = blockers
                require(
                    all(
                        lo == -width / 2 or hi == width / 2
                        for lo, hi, _, _ in intrusions(region, boxes)
                    ),
                    "resolve interior obstructions or a divided route",
                )
                record_value(f, clear)
            except (KeyError, ValueError, TypeError, AttributeError, IndexError) as exc:
                f["coverageConfirmed"] = False
                detail["problem"] = str(exc)
    return facts, details


def fire_stations(obj, scale, context):
    """Ordered world XYZ in µm. Only the nominated survey curve is nonphysical."""
    require(
        obj.is_a("IfcAnnotation")
        and obj.ObjectType == "FireAccessProfile"
        and obj.ObjectPlacement
        and obj.Representation,
        "identify a placed grade profile",
    )
    (rep,) = obj.Representation.Representations
    (curve,) = rep.Items
    require(
        rep.ContextOfItems == context
        and rep.RepresentationIdentifier == "Axis"
        and rep.RepresentationType == "Curve3D"
        and curve.is_a("IfcPolyline"),
        "supply one 3D axis polyline",
    )
    x, y, z, turns = placed_frame(obj.ObjectPlacement, scale, 0, 0, 0, 0)
    stations = []
    for point in curve.Points:
        dx, dy, dz = (Fraction(str(n)) * scale for n in point.Coordinates)
        dx, dy = rotate(dx, dy, turns)
        stations.append((x + dx, y + dy, z + dz))
    require(len(stations) >= 2, "profile requires at least two 3D stations")
    return stations


def fire_grade_facts(entries, profiles, confirmed):
    facts = []
    for guid, a in sorted(entries.items()):
        rule = a.get("rule")
        require(
            rule in ("pdxFireGrade", "yamhillFireGrade"),
            "select the fire grade jurisdiction",
        )
        profile = {
            k: a.get(k)
            for k in (
                "jurisdiction",
                "adoptionConfirmed",
                "modification",
                "kind",
                "gradeApproval",
                "roadStandardsCleared",
                "approvedBasis",
                "approvalRef",
                "authorityConfirmed",
                "pavedConfirmed",
                "sprinklerApproved",
                "profileConfirmed",
            )
        }
        fact = base_fact(a, guid, rule, "steepSegments", confirmed)
        fact["fireProfile"] = profile
        facts.append(fact)
        if guid not in profiles:
            fact["coverageConfirmed"] = False
            continue
        rise_error, run_error = a.get("riseErrorUm"), a.get("runErrorUm")
        if not all(type(n) is int and n >= 0 for n in (rise_error, run_error)):
            continue
        segments = []
        stations = profiles[guid]
        for i in range(1, len(stations)):
            x, y, z = stations[i - 1]
            xx, yy, zz = stations[i]
            rise = abs(zz - z)
            squared = (xx - x) ** 2 + (yy - y) ** 2
            run = isqrt(int(squared))
            segments.append(
                {
                    "riseUm": int(rise),
                    "runUm": run,
                    "riseErrorUm": rise_error + int(rise != int(rise)),
                    "runErrorUm": run_error + int(squared != run * run),
                }
            )
        profile["segments"] = segments
    return facts


def escape_facts(entries, products, confirmed):
    """Match a complete reviewer schedule to direct physical room boundaries."""
    facts, trace = [], {}
    for guid, a in sorted(entries.items()):
        space = products.get(guid)
        require(
            space is not None and space.is_a("IfcSpace"),
            "expected an escape room IfcSpace",
        )
        schedule = a.get("schedule")
        links = {}
        valid = bool(space.BoundedBy)
        for boundary in space.BoundedBy:
            element = boundary.RelatedBuildingElement
            if element is None:
                valid = False
                continue
            if element.is_a("IfcOpeningElement"):
                valid = False
                continue
            if not (element.is_a("IfcWindow") or element.is_a("IfcDoor")):
                continue
            key = element.GlobalId
            if key in links or boundary.PhysicalOrVirtualBoundary != "PHYSICAL":
                valid = False
            links[key] = boundary.InternalOrExternalBoundary
        matched = valid and isinstance(schedule, dict) and set(links) == set(schedule)
        escape = {
            k: a.get(k)
            for k in (
                "kind",
                "scheduleConfirmed",
                "dwelling13D",
                "r311Routes",
                "basementOpening",
            )
        }
        if matched:
            candidates = []
            for key, side in sorted(links.items()):
                entry = schedule[key]
                if not isinstance(entry, dict) or (
                    side != "EXTERNAL" and entry.get("destination") != "other"
                ):
                    matched = False
                    break
                candidates.append(
                    {
                        k: entry.get(k)
                        for k in ("operable", "destination", "otherCriteriaMet")
                    }
                )
            if matched:
                escape["candidates"] = candidates
        trace[guid] = {"boundaries": links, "matched": matched}
        fact = base_fact(a, guid, "escapeOpenings", "openings", confirmed and matched)
        fact.update(escape=escape, amendmentConfirmed=a.get("amendmentConfirmed"))
        facts.append(fact)
    return facts, trace


def extract(path, assertions):
    import ifcopenshell

    raw = Path(path).read_bytes()
    digest = hashlib.sha256(raw).hexdigest()
    require(
        assertions["schema"] == 1 and assertions["sha256"] == digest,
        "wrong manifest or IFC hash",
    )
    ifcopenshell.get_log()  # discard messages from previous files in this process
    model = ifcopenshell.file.from_string(raw.decode("utf-8-sig"))
    require(not ifcopenshell.get_log(), "IFC parsing reported errors")
    require(model.schema == "IFC4", "expected IFC4")
    (project,) = model.by_type("IfcProject")
    (unit,) = [u for u in project.UnitsInContext.Units if getattr(u, "UnitType", None) == "LENGTHUNIT"]
    require(
        unit.is_a("IfcSIUnit")
        and unit.Name == "METRE"
        and unit.Prefix in (None, "MILLI"),
        "expected metres or millimetres",
    )
    scale = 1000 if unit.Prefix else 1000000
    if "exportedSpaceLoads" in assertions:
        # Local profile area is invariant under rotations about the vertical.
        # Only this isolated mode verifies its own Body context and placement chain.
        if __package__:
            from .space_profile_ifc import exported_space_loads
        else:
            from space_profile_ifc import exported_space_loads

        facts, evidence = exported_space_loads(model, assertions)
        require(not ifcopenshell.get_log(), "IFC space extraction reported errors")
        return facts, evidence
    (context,) = project.RepresentationContexts
    require(
        position(context.WorldCoordinateSystem, scale) == (0, 0, 0, 0),
        "nonidentity context",
    )
    products = model.by_type("IfcProduct")
    ids = [p.GlobalId for p in products]
    require(
        all(ids) and len(set(ids)) == len(ids), "missing or duplicate product GlobalId"
    )
    subjects = {p.GlobalId: RULES[p.is_a()] for p in products if p.is_a() in RULES}
    spaces = assertions.get("spaces", {})
    by_id = {p.GlobalId: p for p in products}
    quantities = assertions.get("quantities", {})
    lots = assertions.get("parkingLots", {})
    aisles = assertions.get("parkingAisles", {})
    fire = assertions.get("fireAccess", {})
    grades = assertions.get("fireProfiles", {})
    require(set(grades) <= by_id.keys(), "unknown fire profile ID")
    rooms = assertions.get("escapeRooms", {})
    lofts = assertions.get("sleepingLofts", {})
    protections = assertions.get("pipeProtection", {})
    cleanouts = assertions.get("cleanouts", {})
    openings = assertions.get("openings", {})
    require(
        subjects
        or spaces
        or quantities
        or lots
        or aisles
        or openings
        or cleanouts
        or protections
        or assertions.get("pipeRuns")
        or fire
        or assertions.get("fireSeparation")
        or grades
        or rooms
        or assertions.get("tankGeometry")
        or assertions.get("receptacleGeometry")
        or assertions.get("standpipeGeometry")
        or assertions.get("skylightGeometry")
        or assertions.get("toiletGeometry")
        or assertions.get("compartmentGeometry")
        or assertions.get("rollinGeometry")
        or assertions.get("basinGeometry")
        or assertions.get("urinalGeometry")
        or assertions.get("rooftopGeometry")
        or assertions.get("roomAccessories")
        or assertions.get("adaFacilities")
        or assertions.get("adaRamps")
        or assertions.get("adaAisles")
        or assertions.get("refrigerantReviews")
        or assertions.get("residentialFanReviews")
        or assertions.get("climateReviews")
        or assertions.get("splitReviews")
        or assertions.get("pipeInsulationReviews")
        or assertions.get("homeLightReviews")
        or assertions.get("heatMeasureReviews")
        or assertions.get("elevatorPits")
        or assertions.get("alterationWindowReviews")
        or any(assertions.get(k + "Reviews") for k in INSPECTION_PROFILES)
        or assertions.get("liftPowerReviews")
        or assertions.get("liftDisconnects")
        or assertions.get("fixtureSettings")
        or assertions.get("adaDoorTests")
        or assertions.get("adaDoors")
        or assertions.get("elevatorSpaces")
        or assertions.get("heatingBoilers")
        or assertions.get("manufacturedDuctReviews")
        or assertions.get("ductReviews")
        or assertions.get("showerReviews")
        or assertions.get("energyFormReviews")
        or assertions.get("energyProjectReviews")
        or assertions.get("lightingReviews")
        or assertions.get("energySystemReviews")
        or assertions.get("energyHVACReviews")
        or assertions.get("garageReviews")
        or assertions.get("repairReviews")
        or assertions.get("interfaceReviews")
        or assertions.get("accessReviews")
        or assertions.get("installationReviews")
        or assertions.get("locationReviews")
        or assertions.get("structureReviews")
        or assertions.get("equipmentReviews")
        or assertions.get("mechanicalRecords")
        or assertions.get("hydrogenRooms")
        or assertions.get("guardSurveys")
        or lofts,
        "no supported subjects",
    )
    items = assertions.get("equipment", {})
    require(set(items) <= subjects.keys(), "unknown equipment ID")
    boxes, problems, profiles = {}, {}, {}
    for product in products:
        if product.is_a("IfcSpace") or (
            (
                product.is_a("IfcSpatialStructureElement")
                or product.is_a("IfcDistributionPort")
            )
            and not product.Representation
        ):
            continue
        try:
            if (
                product.is_a("IfcAnnotation")
                and product.ObjectType in (
                    "ParkingFinishGrid", "FireAccessTurn", "AerialAccessHeight",
                    "ParkLotBoundary", "ParkDwellingFootprint", "ParkAccessoryFootprint",
                    "ParkPlayArea", "ParkStreetBoundary", "ParkSpaceBoundary",
                    "BoilerTopManhole",
                )
            ):
                continue  # Nonphysical survey annotations are measured separately.
            if product.GlobalId in grades and product.is_a("IfcAnnotation"):
                profiles[product.GlobalId] = fire_stations(product, scale, context)
                continue
            require(
                product.is_a("IfcElement")
                and not product.is_a("IfcFeatureElement")
                and not product.is_a("IfcVirtualElement"),
                "unsupported product or opening",
            )
            boxes[product.GlobalId] = box(product, scale, context)
        except (ValueError, TypeError, AttributeError, IndexError) as exc:
            problems[product.GlobalId] = str(exc)
    confirmed = assertions.get("coverageConfirmed") is True
    surveyed = (
        confirmed
        and DISCIPLINES <= set(assertions.get("disciplines", []))
        and not problems
    )
    # An open-leaf snapshot cannot establish ordinary closed-panel clearances.
    open_panels = {
        g
        for g, v in assertions.get("electricalPassages", {}).items()
        if "openPassage" in v
    }
    facts, evidence = [], {}
    for guid, rule in sorted(subjects.items()):
        a = items.get(guid, {})
        requested = a.get("rule", rule)
        if requested == "homeAccess":
            require(
                rule == "applianceDepth"
                and a.get("edition") == "2023 ORSC"
                and any(
                    survey.get("appliance") == guid
                    and survey.get("edition") == a["edition"]
                    for group in (
                        "applianceRoutes",
                        "applianceOpenings",
                        "applianceService",
                    )
                    for survey in assertions.get(group, {}).values()
                ),
                "link residential equipment to an explicit access survey in its edition",
            )
            evidence[guid] = {"rule": requested}
            continue
        require(
            requested == rule
            or (rule == "panelDepth" and requested == "replacementDepth"),
            "equipment rule and class mismatch",
        )
        rule = requested
        fact = base_fact(
            a,
            guid,
            rule,
            "um",
            surveyed
            and guid not in open_panels
            and len(boxes) > 1
            and a.get("stripConfirmed") is True,
        )
        fact.update(voltsToGround=a.get("voltsToGround"), probeUm=a.get("probeUm"))
        if rule in ("panelDepth", "replacementDepth"):
            for field in (
                "systemVolts",
                "unitBasis",
                "energizedService",
                "facingCondition",
                "currentKind",
                "installedYear",
                "installedMonth",
                "conductorsAdequate",
                "conduitAdequate",
                "existingLocation",
                "otherRequirementsMet",
            ):
                if field in a:
                    fact[field] = a[field]
        detail = {}
        if guid in boxes and not problems:
            try:
                value, rounding, blocker = measure(
                    boxes, guid, a.get("face"), fact["probeUm"]
                )
                fact["measured"] = value
                if type(fact["uncertainty"]) is int and fact["uncertainty"] >= 0:
                    fact["uncertainty"] += rounding
                detail.update(
                    obstruction=blocker,
                    roundingUm=rounding,
                    solidFrameUmAndQuarterTurns=[str(v) for v in boxes[guid][:4]],
                )
            except ValueError as exc:
                detail["problem"] = str(exc)
        evidence[guid] = detail
        facts.append(fact)
    widths, space_details = space_facts(
        spaces, by_id, boxes, scale, context, confirmed, surveyed, items
    )
    facts.extend(widths)
    drains, drain_details = cleanout_facts(
        cleanouts, by_id, boxes, scale, context, confirmed, surveyed
    )
    facts.extend(drains)
    plates, plate_details = protection_facts(
        protections, by_id, boxes, scale, context, confirmed
    )
    facts.extend(plates)
    runs, run_details = pipe_run_facts(
        assertions.get("pipeRuns", {}), model, by_id, scale, context, confirmed
    )
    facts.extend(runs)
    access, fire_details = fire_access_facts(
        fire, by_id, boxes, scale, context, surveyed
    )
    facts.extend(access)
    separation_details = {}
    if "fireSeparation" in assertions:
        if __package__:
            from .fire_separation_ifc import measure as separation_facts
        else:
            from fire_separation_ifc import measure as separation_facts
        separations, separation_details = separation_facts(
            assertions["fireSeparation"], by_id, boxes, scale, context, surveyed
        )
        facts.extend(separations)
    facts.extend(fire_grade_facts(grades, profiles, confirmed))
    escape_checks, escape_details = escape_facts(rooms, by_id, confirmed)
    facts.extend(escape_checks)
    residential, loft_details = loft_facts(
        lofts, by_id, boxes, surveyed, scale, context
    )
    facts.extend(residential)
    facts.extend(loft_ladder_facts(lofts, residential, by_id, boxes, loft_details))
    records, record_details = mechanical_records(
        assertions.get("mechanicalRecords", {}), model, by_id, surveyed
    )
    facts.extend(records)
    garage, garage_details = garage_reviews(
        assertions.get("garageReviews", {}), model, by_id, project, confirmed
    )
    facts.extend(garage)
    energy, energy_details = energy_hvac_reviews(
        assertions.get("energyHVACReviews", {}), model, by_id, scale, context, confirmed
    )
    facts.extend(energy)
    refrigerants, refrigerant_details = refrigerant_reviews(
        assertions.get("refrigerantReviews", {}),
        model,
        by_id,
        scale,
        context,
        confirmed,
    )
    facts.extend(refrigerants)
    fans, fan_details = residential_fan_reviews(
        assertions.get("residentialFanReviews", {}), by_id, confirmed
    )
    facts.extend(fans)
    controls, climate_details = climate_reviews(
        assertions.get("climateReviews", {}), model, by_id, confirmed
    )
    facts.extend(controls)
    pairs, split_details = split_reviews(
        assertions.get("splitReviews", {}), model, by_id, scale, context, confirmed
    )
    facts.extend(pairs)
    insulation, insulation_details = pipe_insulation_reviews(
        assertions.get("pipeInsulationReviews", {}),
        model,
        by_id,
        scale,
        context,
        confirmed,
    )
    facts.extend(insulation)
    home_lights, home_light_details = home_light_reviews(
        assertions.get("homeLightReviews", {}), by_id, confirmed
    )
    facts.extend(home_lights)
    heat_measures, heat_measure_details = heat_measure_reviews(
        assertions.get("heatMeasureReviews", {}), by_id, confirmed
    )
    facts.extend(heat_measures)
    pit_guard_details = {}
    if assertions.get("elevatorPits"):
        if __package__:
            from .elevator_pit_ifc import elevator_pits
        else:
            from elevator_pit_ifc import elevator_pits
        pit_guard_facts, pit_guard_details = elevator_pits(
            assertions["elevatorPits"], by_id, boxes, scale, context, surveyed
        )
        facts.extend(pit_guard_facts)
    window_facts, window_details = alteration_windows(
        assertions.get("alterationWindowReviews", {}), by_id, project, confirmed
    )
    facts.extend(window_facts)
    accessories, accessory_details = room_accessories(
        assertions.get("roomAccessories", {}), by_id, boxes, confirmed
    )
    facts.extend(accessories)

    def accessible_fixture(kind, **options):
        key = kind + "Geometry"
        profile = {
            "compartment": "accessibleToilet",
            "rollin": "accessibleShower",
        }.get(kind, "accessible" + kind.capitalize())
        review_key = profile + "Reviews"
        entries = assertions.get(key, {})
        reviews = assertions.get(review_key, {})
        require(
            isinstance(entries, dict) and isinstance(reviews, dict),
            f"key {key} and {review_key} by GlobalId",
        )
        if not entries:
            return {}
        require(
            not entries.keys() & reviews.keys(),
            f"choose one source of {kind} measurements per fixture",
        )
        if kind == "toilet":
            if __package__:
                from .toilet_geometry_ifc import measure
            else:
                from toilet_geometry_ifc import measure
        elif kind == "compartment":
            if __package__:
                from .compartment_geometry_ifc import measure
            else:
                from compartment_geometry_ifc import measure
        elif kind == "rollin":
            if __package__:
                from .rollin_geometry_ifc import measure
            else:
                from rollin_geometry_ifc import measure
        elif kind == "basin":
            if __package__:
                from .basin_geometry_ifc import measure
            else:
                from basin_geometry_ifc import measure
        elif kind == "urinal":
            if __package__:
                from .urinal_geometry_ifc import measure
            else:
                from urinal_geometry_ifc import measure
        else:
            raise ValueError("unknown fixture survey")
        readings, trace = measure(entries, by_id, boxes, surveyed, **options)
        # An occurrence set omitted from the manifest can still contradict
        # the nominated geometry. Keep the affected fixture out of the batch
        # of decisive results until the reviewer selects one source.
        reconcile_surveys(profile, by_id, [], readings, {}, trace)
        facts.extend(readings)
        return trace

    compartment_details = accessible_fixture("compartment")
    # A clear-space marker may be ignored only by its own fixture, after
    # reconciling the measurement frames and the shared review context.
    markers = {}
    shared = (
        "rearWall",
        "sideWall",
        "finishedFloor",
        "face",
        "wallSide",
        "unitBasis",
        "adultWheelchair",
        "exceptionOrAlternate",
        "scopeConfirmed",
        "exceptionsCleared",
        "edition",
    )
    toilets = assertions.get("toiletGeometry", {})
    require(isinstance(toilets, dict), "key toiletGeometry by GlobalId")
    conflicts = set()
    for guid in compartment_details.keys() & toilets.keys():
        detail = compartment_details[guid]
        if "problem" in detail:
            continue
        room = assertions["compartmentGeometry"][guid]
        pan = toilets[guid]
        if isinstance(pan, dict) and all(
            type(room.get(k)) is type(pan.get(k)) and room.get(k) == pan.get(k)
            for k in shared
        ):
            markers[guid] = detail["references"]["clearSpace"]
        else:
            conflicts.add(guid)
    toilet_details = accessible_fixture("toilet", compartment_markers=markers)
    if conflicts:
        for guid in conflicts:
            for survey in (compartment_details, toilet_details):
                survey[guid][
                    "problem"
                ] = "Reconcile the toilet and compartment survey references and context."
        for fact in facts:
            if fact["subject"] in conflicts and "accessibleToiletReview" in fact:
                fact.update(
                    coverageConfirmed=False,
                    scopeConfirmed=None,
                    accessibleToiletReview={},
                )
    rollin_details = accessible_fixture("rollin")
    basin_details = accessible_fixture("basin")
    urinal_details = accessible_fixture("urinal")
    rooftop_details = {}
    if "rooftopGeometry" in assertions:
        require(
            isinstance(assertions["rooftopGeometry"], dict)
            and isinstance(assertions.get("rooftopReplacementReviews", {}), dict),
            "key rooftopGeometry and rooftopReplacementReviews by GlobalId",
        )
    if assertions.get("rooftopGeometry"):
        if __package__:
            from .rooftop_geometry_ifc import measure as measure_rooftop
        else:
            from rooftop_geometry_ifc import measure as measure_rooftop
        require(
            not set(assertions["rooftopGeometry"]).intersection(
                assertions.get("rooftopReplacementReviews", {})
            ),
            "choose one source of rooftop replacement measurements per unit",
        )
        rooftop_facts, rooftop_details = measure_rooftop(
            assertions["rooftopGeometry"], by_id, boxes, project, confirmed
        )
        facts.extend(rooftop_facts)
    record_facts, profile_details = inspection_profiles(
        assertions, by_id, confirmed, boxes if surveyed else None
    )
    facts.extend(record_facts)

    def survey_geometry(key, measure, *args):
        readings, trace = measure(assertions[key], by_id, boxes, surveyed, *args)
        measured = {(f["subject"], f["rule"]) for f in readings}
        require(
            not any((f["subject"], f["rule"]) in measured for f in record_facts),
            "choose one source for each measured condition",
        )
        profile = "receptacle" if key == "receptacleGeometry" else "plumbingSafety"
        reconcile_surveys(
            profile, by_id, record_facts, readings, profile_details, trace
        )
        facts.extend(readings)
        return trace

    standpipe_details, tank_details = {}, {}
    if "standpipeGeometry" in assertions:
        if __package__:
            from .standpipe_geometry_ifc import measure as measure_standpipes
        else:
            from standpipe_geometry_ifc import measure as measure_standpipes
        standpipe_details = survey_geometry("standpipeGeometry", measure_standpipes)
    if "tankGeometry" in assertions:
        if __package__:
            from .tank_geometry_ifc import measure as measure_tanks
        else:
            from tank_geometry_ifc import measure as measure_tanks
        tank_details = survey_geometry("tankGeometry", measure_tanks)
    receptacle_details = {}
    if "receptacleGeometry" in assertions:
        if __package__:
            from .receptacle_geometry_ifc import measure as measure_receptacles
        else:
            from receptacle_geometry_ifc import measure as measure_receptacles
        receptacle_details = survey_geometry(
            "receptacleGeometry", measure_receptacles, scale, context
        )
    skylight_details = {}
    if "skylightGeometry" in assertions:
        if __package__:
            from .skylight_geometry_ifc import measure as measure_skylights
        else:
            from skylight_geometry_ifc import measure as measure_skylights
        sky_facts, skylight_details = measure_skylights(
            assertions["skylightGeometry"], by_id, boxes, surveyed
        )
        require(
            not sky_facts
            or not any(f["rule"] == "thermalSkyShare26" for f in record_facts),
            "choose one source for the whole-building skylight share",
        )
        facts.extend(sky_facts)
    power_facts, power_details = lift_power_reviews(
        assertions.get("liftPowerReviews", {}), by_id, confirmed
    )
    facts.extend(power_facts)
    lift_details = {}
    if assertions.get("liftDisconnects"):
        if __package__:
            from .lift_disconnect_ifc import lift_disconnects
        else:
            from lift_disconnect_ifc import lift_disconnects

        lift_facts, lift_details = lift_disconnects(
            assertions["liftDisconnects"], by_id, boxes, surveyed
        )
        facts.extend(lift_facts)
    setting_details = {}
    if assertions.get("fixtureSettings"):
        setting_facts, setting_details = fixture_settings(
            assertions["fixtureSettings"], by_id, boxes, surveyed
        )
        facts.extend(setting_facts)
    door_tests, test_details = accessible_door_tests(
        assertions.get("adaDoorTests", {}), by_id, confirmed
    )
    facts.extend(door_tests)
    door_facts, door_details = accessible_doors(
        assertions.get("adaDoors", {}), by_id, boxes, surveyed
    )
    facts.extend(door_facts)
    elevator_facts, elevator_details = elevator_spaces(
        assertions.get("elevatorSpaces", {}), by_id, boxes, surveyed, scale, context
    )
    facts.extend(elevator_facts)
    boiler_facts, boiler_details = heating_boilers(
        assertions.get("heatingBoilers", {}), by_id, boxes, surveyed
    )
    facts.extend(boiler_facts)
    md_ducts, md_details = md_duct_reviews(
        assertions.get("manufacturedDuctReviews", {}),
        by_id,
        boxes,
        scale,
        context,
        confirmed,
    )
    facts.extend(md_ducts)
    ducts, duct_details = duct_reviews(
        assertions.get("ductReviews", {}), model, by_id, scale, context, confirmed
    )
    facts.extend(ducts)
    showers, shower_details = shower_reviews(
        assertions.get("showerReviews", {}), project, by_id, confirmed
    )
    facts.extend(showers)
    forms, form_details = energy_form_reviews(
        assertions.get("energyFormReviews", {}), project, by_id, confirmed
    )
    facts.extend(forms)
    project_energy, project_details = project_energy_reviews(
        assertions.get("energyProjectReviews", {}),
        model,
        project,
        by_id,
        scale,
        context,
        confirmed,
    )
    facts.extend(project_energy)
    lighting, lighting_details = lighting_reviews(
        assertions.get("lightingReviews", {}), model, by_id, scale, context, confirmed
    )
    facts.extend(lighting)
    energy_systems, energy_system_details = energy_system_reviews(
        assertions.get("energySystemReviews", {}),
        model,
        by_id,
        scale,
        context,
        confirmed,
    )
    facts.extend(energy_systems)
    repairs, repair_details = repair_reviews(
        assertions.get("repairReviews", {}), by_id, project, confirmed
    )
    facts.extend(repairs)
    interfaces, interface_details = interface_reviews(
        assertions.get("interfaceReviews", {}), by_id, confirmed
    )
    facts.extend(interfaces)
    maintenance, access_details = access_reviews(
        assertions.get("accessReviews", {}),
        by_id,
        boxes,
        scale,
        context,
        confirmed,
        surveyed,
    )
    facts.extend(maintenance)
    installations, installation_details = installation_reviews(
        assertions.get("installationReviews", {}), by_id, boxes, confirmed, surveyed
    )
    locations, location_details = location_reviews(
        assertions.get("locationReviews", {}), by_id, boxes, scale, context, confirmed
    )
    facts.extend(installations)
    facts.extend(locations)
    structures, structure_details = structure_reviews(
        assertions.get("structureReviews", {}), by_id, boxes, scale, context, confirmed
    )
    facts.extend(structures)
    inspections, inspection_details = equipment_reviews(
        assertions.get("equipmentReviews", {}), by_id, boxes, confirmed
    )
    facts.extend(inspections)
    hydrogen, hydrogen_details = hydrogen_facts(
        assertions.get("hydrogenRooms", {}), by_id, boxes, scale, context, surveyed
    )
    facts.extend(hydrogen)
    guards, guard_details = guard_surveys(
        assertions.get("guardSurveys", []), by_id, boxes, scale, context, surveyed
    )
    facts.extend(guards)
    pits, pit_details = appliance_pits(
        assertions.get("appliancePits", {}),
        by_id,
        boxes,
        scale,
        context,
        confirmed,
        items,
    )
    facts.extend(pits)
    elevations, elevation_details = appliance_elevations(
        assertions.get("applianceElevations", {}),
        by_id,
        boxes,
        scale,
        context,
        confirmed,
        items,
    )
    facts.extend(elevations)
    service, service_details = appliance_service(
        assertions.get("applianceService", {}),
        by_id,
        boxes,
        scale,
        context,
        surveyed,
        items,
    )
    access_branch(service, assertions.get("applianceService", {}), items)
    facts.extend(service)
    routes, route_details = appliance_routes(
        assertions.get("applianceRoutes", {}),
        by_id,
        boxes,
        scale,
        context,
        surveyed,
        items,
    )
    access_branch(routes, assertions.get("applianceRoutes", {}), items)
    facts.extend(routes)
    apertures, aperture_details = appliance_openings(
        assertions.get("applianceOpenings", {}),
        by_id,
        boxes,
        scale,
        context,
        surveyed,
        items,
    )
    access_branch(apertures, assertions.get("applianceOpenings", {}), items)
    facts.extend(apertures)
    working, working_details = panel_space_facts(
        assertions.get("workingSpaces", {}),
        by_id,
        boxes,
        scale,
        context,
        surveyed,
        items,
    )
    for check in working:
        if working_details[check["subject"]]["panel"] in open_panels:
            check["coverageConfirmed"] = False
    facts.extend(working)
    zones, zone_details = dedicated_facts(
        assertions.get("dedicatedSpaces", {}), by_id, boxes, surveyed, items
    )
    facts.extend(zones)
    special, special_details = special_spaces(
        assertions.get("specialSpaces", {}),
        by_id,
        boxes,
        scale,
        context,
        surveyed,
        items,
    )
    facts.extend(special)
    angles, opening_details = opening_facts(
        openings, by_id, boxes, scale, context, confirmed, items
    )
    facts.extend(exit_records(angles, openings, by_id, opening_details, confirmed))
    facts.extend(angles)
    passages, passage_details = passage_facts(
        assertions.get("electricalPassages", {}),
        by_id,
        boxes,
        scale,
        context,
        surveyed,
        items,
        opening_details,
        openings,
    )
    facts.extend(passages)
    amounts, quantity_details = quantity_facts(quantities, by_id, project, confirmed)
    facts.extend(amounts)
    facts.extend(lighting_records(quantities, by_id, quantity_details, confirmed))
    ada_counts, ada_lots = ada_facilities(
        assertions.get("adaFacilities", {}), model, by_id, confirmed
    )
    facts.extend(ada_counts)
    ramps, ramp_details = ramp_facts(
        assertions.get("adaRamps", {}), by_id, scale, context, confirmed
    )
    facts.extend(ramps)
    ada_checks, ada_details = ada_aisles(
        assertions.get("adaAisles", {}),
        by_id,
        boxes,
        scale,
        context,
        confirmed,
        surveyed,
    )
    facts.extend(ada_checks)
    parking, lot_details = parking_facts(lots, model, by_id, confirmed)
    facts.extend(parking)
    aisle_checks, aisle_details = aisle_facts(
        aisles, by_id, boxes, scale, context, confirmed, surveyed
    )
    facts.extend(aisle_checks)
    require(not ifcopenshell.get_log(), "IFC entity decoding reported errors")
    return facts, {
        "sha256": digest,
        "micrometresPerUnit": scale,
        "assertions": assertions,
        "products": {p.GlobalId: p.is_a() for p in products},
        "problems": problems,
        "equipment": evidence,
        "spaces": space_details,
        "cleanouts": drain_details,
        "pipeProtection": plate_details,
        "pipeRuns": run_details,
        "fireAccess": fire_details,
        "fireSeparation": separation_details,
        "fireProfiles": {
            guid: [[str(n) for n in station] for station in stations]
            for guid, stations in profiles.items()
        },
        "escapeRooms": escape_details,
        "sleepingLofts": loft_details,
        "mechanicalRecords": record_details,
        "equipmentReviews": inspection_details,
        "refrigerantReviews": refrigerant_details,
        "residentialFanReviews": fan_details,
        "climateReviews": climate_details,
        "splitReviews": split_details,
        "pipeInsulationReviews": insulation_details,
        "homeLightReviews": home_light_details,
        "heatMeasureReviews": heat_measure_details,
        "elevatorPits": pit_guard_details,
        "alterationWindowReviews": window_details,
        "roomAccessories": accessory_details,
        "toiletGeometry": toilet_details,
        "compartmentGeometry": compartment_details,
        "rollinGeometry": rollin_details,
        "basinGeometry": basin_details,
        "urinalGeometry": urinal_details,
        "tankGeometry": tank_details,
        "receptacleGeometry": receptacle_details,
        "standpipeGeometry": standpipe_details,
        "skylightGeometry": skylight_details,
        "rooftopGeometry": rooftop_details,
        **profile_details,
        "liftPowerReviews": power_details,
        "liftDisconnects": lift_details,
        "fixtureSettings": setting_details,
        "adaDoorTests": test_details,
        "adaDoors": door_details,
        "elevatorSpaces": elevator_details,
        "heatingBoilers": boiler_details,
        "manufacturedDuctReviews": md_details,
        "ductReviews": duct_details,
        "showerReviews": shower_details,
        "energyFormReviews": form_details,
        "energyProjectReviews": project_details,
        "lightingReviews": lighting_details,
        "energySystemReviews": energy_system_details,
        "energyHVACReviews": energy_details,
        "garageReviews": garage_details,
        "repairReviews": repair_details,
        "interfaceReviews": interface_details,
        "accessReviews": access_details,
        "installationReviews": installation_details,
        "locationReviews": location_details,
        "structureReviews": structure_details,
        "hydrogenRooms": hydrogen_details,
        "guardSurveys": guard_details,
        "appliancePits": pit_details,
        "applianceElevations": elevation_details,
        "applianceService": service_details,
        "applianceRoutes": route_details,
        "applianceOpenings": aperture_details,
        "workingSpaces": working_details,
        "dedicatedSpaces": zone_details,
        "specialSpaces": special_details,
        "openings": opening_details,
        "electricalPassages": passage_details,
        "quantities": quantity_details,
        "adaFacilities": ada_lots,
        "adaRamps": ramp_details,
        "adaAisles": ada_details,
        "parkingLots": lot_details,
        "parkingAisles": aisle_details,
    }


def review(path, assertions, *, findings_only=False, qualitative=False):
    facts, evidence = extract(path, assertions)
    if qualitative:
        return query({"action": "buildingNotice", "facts": facts})
    if findings_only:
        return query({"action": "buildingReport", "facts": facts})
    return dict(query({"action": "building", "facts": facts}), ifc=evidence)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("model", type=Path)
    parser.add_argument("manifest", type=Path)
    exports = parser.add_mutually_exclusive_group()
    exports.add_argument(
        "--qualitative",
        action="store_true",
        help="Export cited findings and next steps without measurements or numerical limits",
    )
    exports.add_argument(
        "--findings-only",
        action="store_true",
        help="Export findings without the manifest, private references or model identifiers",
    )
    args = parser.parse_args()
    try:
        print(
            json.dumps(
                review(
                    args.model,
                    json.loads(args.manifest.read_text()),
                    findings_only=args.findings_only,
                    qualitative=args.qualitative,
                ),
                indent=2,
            )
        )
    except ImportError:
        parser.error("Install tools/requirements-ifc.txt in a separate environment")
    except (
        ValueError,
        RuntimeError,
        KeyError,
        TypeError,
        AttributeError,
        OSError,
    ) as error:
        parser.error(
            "Check the private model and manifest."
            if args.findings_only or args.qualitative
            else str(error)
        )
