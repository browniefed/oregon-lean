"""Restricted IFC4 geometry checks for Oregon 2026 OESC Table 1-E 620.51(C) lift disconnects."""

from fractions import Fraction
from math import isfinite, isqrt

if __package__:
    from .building_ifc import local_box, require
else:
    from building_ifc import local_box, require

DISCONNECT_TYPES = (None, "SWITCHDISCONNECTOR", "USERDEFINED", "NOTDEFINED")
DOOR_TYPES = (None, "DOOR", "USERDEFINED", "NOTDEFINED")
DOOR_OPERATIONS = ("SINGLE_SWING_LEFT", "SINGLE_SWING_RIGHT")
CONTROLLER_CLASSES = (
    "IfcController",
    "IfcElectricDistributionBoard",
    "IfcBuildingElementProxy",
)
BASES = ("plan", "3d")
LATCH_SIDES = {"+X": 1, "-X": -1}


def _exact(value):
    if isinstance(value, bool):
        raise TypeError("expected numeric coordinate")
    if isinstance(value, (int, Fraction)):
        return Fraction(value)
    if isinstance(value, float) and isfinite(value):
        return Fraction(str(value))
    raise ValueError("expected finite numeric coordinate")


def _box(solid):
    require(
        isinstance(solid, (tuple, list)) and len(solid) == 7,
        "expected a 7-tuple box from building_ifc.py",
    )
    x, y, z, turns, width, depth, height = solid
    require(type(turns) is int, "expected integer quarter-turns")
    x, y, z = _exact(x), _exact(y), _exact(z)
    width, depth, height = _exact(width), _exact(depth), _exact(height)
    require(min(width, depth, height) > 0, "nonpositive box dimension")
    return (x, y, z, turns % 4, width, depth, height)


def _intact(obj):
    require(
        not getattr(obj, "HasOpenings", ())
        and not getattr(obj, "IsDecomposedBy", ())
        and not getattr(obj, "IsNestedBy", ()),
        "verify an intact single rectangular solid",
    )


def _distance(squared, error):
    value = isqrt(int(squared))
    rounding = int(value * value != squared)
    return {"value": value, "error": error + rounding}


def measure(guid, a, products, boxes):
    """Measure OESC 620.51(C) door-jamb or platform-lift controller gap in micrometres."""
    require(isinstance(a, dict), "expected manifest object")
    require(
        isinstance(products, dict) and isinstance(boxes, dict),
        "expected products and boxes maps",
    )
    require(guid in products and guid in boxes, "unknown disconnect GlobalId")
    disconnect = products[guid]
    require(
        disconnect.is_a("IfcSwitchingDevice")
        and getattr(disconnect, "PredefinedType", None) in DISCONNECT_TYPES,
        "disconnect must be an IfcSwitchingDevice",
    )
    _intact(disconnect)
    disc_box = _box(boxes[guid])

    error = a.get("uncertainty")
    require(type(error) is int and error >= 0, "verify measurement uncertainty")

    kind = a.get("kind")
    basis = a.get("measurementBasis")
    require(basis in BASES, "specify explicit measurementBasis (plan or 3d)")

    if kind == "door":
        require(a.get("controller") is None, "unexpected controller on door check")
        door_id = a.get("door")
        require(
            isinstance(door_id, str)
            and door_id != guid
            and door_id in products
            and door_id in boxes,
            "identify a distinct IfcDoor",
        )
        door = products[door_id]
        require(
            door.is_a("IfcDoor")
            and getattr(door, "PredefinedType", None) in DOOR_TYPES
            and getattr(door, "OperationType", None) in DOOR_OPERATIONS,
            "verify a single-swing IfcDoor",
        )
        _intact(door)
        latch = a.get("latchSide")
        require(latch in LATCH_SIDES, "specify explicit door latchSide (+X or -X)")
        door_box = _box(boxes[door_id])
        dw, dd, dh = door_box[4:]
        require(dw > dd, "door width must exceed thickness to identify jamb faces")
        cx, cy, dz, sw, sd, sh = local_box(door_box, disc_box)
        dx = LATCH_SIDES[latch] * cx - (dw + sw) / 2
        require(
            dx >= 0,
            "disconnect must lie on the explicit open (latch) side of the door jamb",
        )
        dy = max(Fraction(0), abs(cy) - (dd + sd) / 2)
        dz_gap = max(Fraction(0), dz - dh, -dz - sh)
        if basis == "plan":
            require(
                dz < dh and dz + sh > 0,
                "disconnect must overlap door height for plan measurement",
            )
            squared = dx * dx + dy * dy
        else:
            squared = dx * dx + dy * dy + dz_gap * dz_gap
        return {"doorGapUm": _distance(squared, error)}

    if kind == "platformLift":
        require(
            a.get("door") is None and a.get("latchSide") is None,
            "unexpected door fields on platformLift check",
        )
        ctrl_id = a.get("controller")
        require(
            isinstance(ctrl_id, str)
            and ctrl_id != guid
            and ctrl_id in products
            and ctrl_id in boxes,
            "identify a distinct motor controller product",
        )
        ctrl = products[ctrl_id]
        require(
            any(ctrl.is_a(cls) for cls in CONTROLLER_CLASSES),
            "identify a distinct controller product",
        )
        _intact(ctrl)
        ctrl_box = _box(boxes[ctrl_id])
        dw, dd, dh = disc_box[4:]
        cx, cy, dz, cw, cd, ch = local_box(disc_box, ctrl_box)
        overlaps_xy = 2 * abs(cx) < dw + cw and 2 * abs(cy) < dd + cd
        overlaps_z = dz < dh and dz + ch > 0
        require(
            not (overlaps_xy and overlaps_z),
            "disconnect and controller overlap in 3D",
        )
        span = a.get("controllerSpan")
        require(
            span in ("nearest", "farthest"), "select controller measurement endpoints"
        )
        if span == "farthest":
            require(basis == "3d", "a bounding distance needs all three dimensions")
            dx = abs(cx) + (dw + cw) / 2
            dy = abs(cy) + (dd + cd) / 2
            dz_far = max(abs(dz - dh), abs(dz + ch))
            return {
                "controllerGapUm": _distance(dx * dx + dy * dy + dz_far * dz_far, error)
            }
        dx = max(Fraction(0), abs(cx) - (dw + cw) / 2)
        dy = max(Fraction(0), abs(cy) - (dd + cd) / 2)
        dz_gap = max(Fraction(0), dz - dh, -dz - ch)
        if basis == "plan":
            require(
                overlaps_z,
                "disconnect and controller must overlap vertically for plan measurement",
            )
            squared = dx * dx + dy * dy
        else:
            squared = dx * dx + dy * dy + dz_gap * dz_gap
        return {"controllerGapUm": _distance(squared, error)}

    raise ValueError("unsupported lift disconnect kind")


def lift_disconnects(entries, products, boxes, surveyed):
    if __package__:
        from .building_ifc import base_fact
    else:
        from building_ifc import base_fact

    require(
        isinstance(entries, dict) and set(entries) <= products.keys(),
        "unknown disconnect",
    )
    facts, details = [], {}
    for guid, a in sorted(entries.items()):
        require(isinstance(a, dict), "supply a disconnect record")
        trace = details[guid] = {}
        record = {
            k: a.get(k)
            for k in (
                "recordRef",
                "recordConfirmed",
                "disconnectConfirmed",
                "machineRoom",
                "controlArea",
                "inControlArea",
                "multiCar",
                "firstDisconnect",
                "groupAdjacent",
                "openSideConfirmed",
                "nearestEdgeConfirmed",
                "lift",
                "residential",
                "occupancyConfirmed",
                "controllerSpan",
                "sightOfController",
                "sightOfLift",
                "inRunwayEnclosure",
                "doorSwingsInward",
                "clearanceRelief",
                "workingSpaceConfirmed",
                "arcEncroaches",
            )
        }
        record["basis"] = a.get("unitBasis")
        try:
            require(
                surveyed and a.get("footprintConfirmed") is True,
                "verify the surveyed equipment envelopes",
            )
            require(
                a.get("doorGapUm") is None and a.get("controllerGapUm") is None,
                "measure distances in the model",
            )
            if a.get("kind") == "door":
                require(
                    record["machineRoom"] is True and record["lift"] == "other",
                    "verify machine room application",
                )
            else:
                require(
                    record["lift"] == "platformLift"
                    and a.get("controllerConfirmed") is True,
                    "verify the lift and motor controller association",
                )
            readings = measure(guid, a, products, boxes)
            trace.update(
                readings,
                reference=a.get("door") or a.get("controller"),
                measurementBasis=a["measurementBasis"],
            )
            record.update(readings)
        except (TypeError, ValueError, KeyError, IndexError, AttributeError) as exc:
            trace["problem"] = str(exc)
        for kind in (
            "Door",
            "Group",
            "Control",
            "Controller",
            "Sight",
            "Runway",
            "Swing",
        ):
            fact = base_fact(
                a,
                guid,
                "liftDisconnect" + kind,
                "determination",
                "problem" not in trace,
            )
            fact["liftDisconnectReview"] = record
            facts.append(fact)
    return facts, details
