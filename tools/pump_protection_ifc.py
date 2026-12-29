"""Trace the one reviewed power feed of a sump or sewage pump in an IFC4 model.

Evidence for OESC 422.5(A)(6) only. Nothing is compared with a rule and no
verdict is drawn here.

The subject is one IfcPump whose PredefinedType is SUMPPUMP, read as ``sump``,
or USERDEFINED with the ObjectType ``SewagePump``, read as ``sewage``. A
SUMPPUMP that also carries that ObjectType is refused as contradictory.

The pump has exactly one nested IfcDistributionPort that is a CABLE, ELECTRICAL
SINK. One IfcRelConnectsPorts, without a realizing element, runs to it from a
nested CABLE, ELECTRICAL SOURCE port that has no other connection. The owner of
that source is the feed:

* IfcOutlet, POWEROUTLET, read as ``receptacle``. The outlet carries its own
  occurrence IfcPropertySet ``OregonPumpOutlet`` with exactly ``RecordRef``
  (IfcIdentifier, equal to the entry's ``recordRef``) and the IfcBoolean values
  ``SingleReceptacle`` and ``LabelVerified``.
* IfcElectricDistributionBoard, DISTRIBUTIONBOARD, read as ``hardwired``. No
  outlet record is read.

Any other origin, an intermediate element or a missing link is refused rather
than read as either connection. Further pump ports may be CONTROL cables or
PIPE ports of a drainage system. The manifest entry carries the review context
plus exactly ``feed``, the GlobalId of the feed, and ``wiringConfirmed``.
"""

if __package__:
    from .building_ifc import inspection_record, port_owner, require, review_context
    from .ductless_disconnect_ifc import _local, _ports
    from .inspection_cycle_ifc import FAILURES, _identified
else:
    from building_ifc import inspection_record, port_owner, require, review_context
    from ductless_disconnect_ifc import _local, _ports
    from inspection_cycle_ifc import FAILURES, _identified


EXTRAS = {"feed", "wiringConfirmed"}
SEWAGE = "SewagePump"
DRAINS = ("DRAINAGE", "SEWAGE", "STORMWATER", "WASTEWATER")
ORIGINS = {
    ("IfcOutlet", "POWEROUTLET"): "receptacle",
    ("IfcElectricDistributionBoard", "DISTRIBUTIONBOARD"): "hardwired",
}
RECORD = "OregonPumpOutlet"
FIELDS = {"SingleReceptacle": "IfcBoolean", "LabelVerified": "IfcBoolean"}


def _nested(port, owner):
    """Whether the port belongs to its owner by one nesting and nothing else."""
    return (
        not port.ContainedIn
        and len(port.Nests) == 1
        and port.Nests[0].is_a() == "IfcRelNests"
        and port.Nests[0].RelatingObject == owner
    )


def _feed(pump, unique, trace):
    """The owner of the one source wired straight to the pump's power inlet."""
    inlets = []
    for port in _ports(pump):
        if port.PredefinedType == "PIPE":
            require(port.SystemType in DRAINS, "verify the pump piping")
            continue
        require(
            port.PredefinedType == "CABLE"
            and port.SystemType in ("ELECTRICAL", "CONTROL")
            and port.FlowDirection in ("SOURCE", "SINK"),
            "identify every cable function",
        )
        if port.SystemType == "ELECTRICAL":
            require(port.FlowDirection == "SINK", "resolve power leaving the pump")
            inlets.append(port)
    require(len(inlets) == 1, "trace exactly one power feed to the pump")
    (sink,) = inlets
    edges = [*sink.ConnectedFrom, *sink.ConnectedTo]
    require(len(edges) == 1, "trace exactly one cable to the pump")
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
        owner != pump
        and unique(owner)
        and src in _ports(owner)
        and _nested(sink, pump)
        and _nested(src, owner),
        "verify the feed origin",
    )
    trace.setdefault("feeds", []).append((src.GlobalId, sink.GlobalId, edge.GlobalId))
    return owner


def pump_protection(obj, entry, trace):
    """Report the pump kind, how it is connected and any reviewed outlet record."""
    try:
        require(
            isinstance(entry, dict)
            and set(entry) - review_context(entry).keys() == EXTRAS
            and entry["wiringConfirmed"] is True
            and isinstance(entry["feed"], str),
            "confirm the complete wiring inventory and the pump feed",
        )
        model = obj.file
        require(model.schema == "IFC4", "supply an IFC4 model")
        unique = _identified(model)
        kind, label = obj.PredefinedType, obj.ObjectType
        require(
            unique(obj)
            and obj.is_a() == "IfcPump"
            and (
                (kind == "SUMPPUMP" and label != SEWAGE)
                or (kind == "USERDEFINED" and label == SEWAGE)
            ),
            "identify one sump or sewage pump",
        )
        found = {}
        source = _feed(obj, unique, found)
        connection = ORIGINS.get((source.is_a(), source.PredefinedType))
        require(
            connection is not None and source.GlobalId == entry["feed"],
            "reconcile the feed with the reviewed receptacle or panelboard",
        )
        result = {
            "pump": "sump" if kind == "SUMPPUMP" else "sewage",
            "connection": connection,
        }
        if connection == "receptacle":
            require(
                isinstance(entry.get("recordRef"), str),
                "nominate the outlet inspection record",
            )
            _local(source, RECORD, unique)
            detail = {}
            record, _ = inspection_record(
                source, RECORD, entry["recordRef"], FIELDS, detail
            )
            require(
                record.keys() == {"singleReceptacle", "labelVerified"},
                "record the receptacle count and the label check",
            )
            result.update(record)
            found["outlet"] = detail
        trace.update(found, pump=obj.GlobalId, feed=source.GlobalId)
        return result
    except FAILURES as exc:
        raise ValueError("invalid IFC pump protection survey") from exc
