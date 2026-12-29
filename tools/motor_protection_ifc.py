"""Trace the reviewed supply chain of one electric motor in an IFC4 model.

Evidence only. Nothing is compared with a rule and no verdict is drawn here.
What the upstream protection is, what role a drive plays and what the motor
itself records are review findings that the caller must settle.

The subject is one IfcElectricMotor of any PredefinedType. It has exactly one
nested IfcDistributionPort that is a CABLE, ELECTRICAL SINK and no ELECTRICAL
SOURCE. From that inlet the chain is followed upstream, one cable at a time.
Each cable is one IfcRelConnectsPorts, without a realizing element, that runs
to the inlet from a nested CABLE, ELECTRICAL SOURCE port with no other
connection. The owner of that source is either the next device or the supply.

A device is an IfcProtectiveDevice whose PredefinedType is USERDEFINED and
whose ObjectType is ``GFCI``, ``SPGFCI`` or ``GroundFaultProtection``, the last
read as ``otherGroundFault``. It has exactly two ports, one power inlet and one
power outlet, so nothing branches off it and no control cable reaches it. It
has no assigned control element, which is how IFC4 attaches a tripping unit.
Every other IfcProtectiveDevice kind, and any other element met on the way, is
refused rather than skipped.

The chain ends at the first supply it meets:

* IfcTransformer, FREQUENCY or INVERTER, read as ``converter``. A drive has
  exactly one power outlet. Whatever feeds the drive is not read.
* IfcElectricDistributionBoard, DISTRIBUTIONBOARD, read as ``board``.
* IfcTransformer, VOLTAGE, read as ``transformer``.

The motor and the supply may carry CONTROL cables besides, but no assigned
IfcProtectiveDeviceTrippingUnit. The manifest entry carries the review context
plus exactly ``supply``, the GlobalId of the supply, ``devices``, the GlobalIds
of the devices in order from the supply to the motor, and ``wiringConfirmed``.
A device is located only by its traced position, so a list that omits, adds or
reorders a device is refused. The list may be empty.
"""

if __package__:
    from .building_ifc import port_owner, require, review_context
    from .ductless_disconnect_ifc import _ports
    from .inspection_cycle_ifc import FAILURES, _identified
    from .pump_protection_ifc import _nested
else:
    from building_ifc import port_owner, require, review_context
    from ductless_disconnect_ifc import _ports
    from inspection_cycle_ifc import FAILURES, _identified
    from pump_protection_ifc import _nested


EXTRAS = {"supply", "devices", "wiringConfirmed"}
MOTOR = "IfcElectricMotor"
DEVICE = ("IfcProtectiveDevice", "USERDEFINED")
DEVICES = {
    "GFCI": "GFCI",
    "SPGFCI": "SPGFCI",
    "GroundFaultProtection": "otherGroundFault",
}
SUPPLIES = {
    ("IfcTransformer", "FREQUENCY"): "converter",
    ("IfcTransformer", "INVERTER"): "converter",
    ("IfcElectricDistributionBoard", "DISTRIBUTIONBOARD"): "board",
    ("IfcTransformer", "VOLTAGE"): "transformer",
}
TRIPPING = "IfcProtectiveDeviceTrippingUnit"


def _power(unit):
    """The unit's power inlets and outlets. Its other ports are control cables."""
    inlets, outlets = [], []
    for port in _ports(unit):
        require(
            port.PredefinedType == "CABLE"
            and port.SystemType in ("ELECTRICAL", "CONTROL")
            and port.FlowDirection in ("SOURCE", "SINK"),
            "identify every cable function",
        )
        if port.SystemType == "ELECTRICAL":
            (inlets if port.FlowDirection == "SINK" else outlets).append(port)
    return inlets, outlets


def _controls(unit):
    return [
        item for link in unit.HasControlElements for item in link.RelatedControlElements
    ]


def _upstream(unit, sink, unique):
    """The one source wired straight to this inlet, its owner and the cable."""
    edges = [*sink.ConnectedFrom, *sink.ConnectedTo]
    require(len(edges) == 1, "trace exactly one cable to each power inlet")
    (edge,) = edges
    src = edge.RelatingPort
    require(
        edge.is_a() == "IfcRelConnectsPorts"
        and edge.RelatedPort == sink
        and edge.RealizingElement is None
        and src != sink
        and src.is_a("IfcDistributionPort")
        and src.PredefinedType == "CABLE"
        and src.SystemType == "ELECTRICAL"
        and src.FlowDirection == "SOURCE"
        and len(src.ConnectedFrom) + len(src.ConnectedTo) == 1
        and unique(src, edge, sink),
        "trace one directed cable from the reviewed source",
    )
    owner = port_owner(src)
    require(
        owner != unit
        and unique(owner)
        and src in _ports(owner)
        and _nested(sink, unit)
        and _nested(src, owner),
        "verify the origin of every cable",
    )
    return src, owner, edge


def motor_protection(obj, entry, trace):
    """Report the supply kind and the ground-fault devices between it and the motor."""
    try:
        require(
            isinstance(entry, dict)
            and set(entry) - review_context(entry).keys() == EXTRAS
            and entry["wiringConfirmed"] is True
            and isinstance(entry["supply"], str),
            "confirm the complete wiring inventory, the supply and its devices",
        )
        model = obj.file
        require(model.schema == "IFC4", "supply an IFC4 model")
        unique = _identified(model)
        require(unique(obj) and obj.is_a() == MOTOR, "identify one electric motor")
        inlets, outlets = _power(obj)
        require(
            len(inlets) == 1
            and not outlets
            and not any(item.is_a(TRIPPING) for item in _controls(obj)),
            "trace exactly one power feed to the motor",
        )
        unit, (sink,) = obj, inlets
        devices, feeds = [], []
        while True:
            src, owner, edge = _upstream(unit, sink, unique)
            feeds.append((src.GlobalId, sink.GlobalId, edge.GlobalId))
            inlets, outlets = _power(owner)
            supply = SUPPLIES.get((owner.is_a(), owner.PredefinedType))
            if supply is not None:
                break
            require(
                (owner.is_a(), owner.PredefinedType) == DEVICE
                and owner.ObjectType in DEVICES
                and not _controls(owner)
                and len(_ports(owner)) == 2
                and len(inlets) == 1
                and outlets == [src],
                "identify every device on the way as one unbranched ground-fault device",
            )
            devices.append(owner)
            unit, (sink,) = owner, inlets
        require(
            not any(item.is_a(TRIPPING) for item in _controls(owner))
            and (supply != "converter" or outlets == [src]),
            "resolve branches and tripping units at the supply",
        )
        devices.reverse()
        feeds.reverse()
        located = [item.GlobalId for item in devices]
        require(
            owner.GlobalId == entry["supply"] and located == entry["devices"],
            "reconcile the traced chain with the reviewed supply and device order",
        )
        trace.update(
            motor=obj.GlobalId, supply=owner.GlobalId, devices=located, feeds=feeds
        )
        return {
            "supplyKind": supply,
            "devices": [DEVICES[item.ObjectType] for item in devices],
        }
    except FAILURES as exc:
        raise ValueError("invalid IFC motor protection survey") from exc
