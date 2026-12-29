"""Trace the three reviewed direct cable feeds for one indoor split unit."""

if __package__:
    from .building_ifc import (
        inspection_record,
        occurrence_set,
        port_owner,
        require,
        review_context,
    )
    from .inspection_cycle_ifc import _identified
else:
    from building_ifc import (
        inspection_record,
        occurrence_set,
        port_owner,
        require,
        review_context,
    )
    from inspection_cycle_ifc import _identified


def _ports(unit):
    ports = [p for rel in unit.IsNestedBy for p in rel.RelatedObjects]
    ports.extend(rel.RelatingPort for rel in unit.HasPorts)
    require(
        not unit.IsTypedBy
        and not unit.IsDecomposedBy
        and not unit.Decomposes
        and not unit.Nests
        and not unit.ConnectedFrom
        and not unit.ConnectedTo
        and len(ports) == len(set(ports))
        and all(p.is_a("IfcDistributionPort") and port_owner(p) == unit for p in ports),
        "resolve port ownership, assemblies or alternate connections",
    )
    return ports


def _feed(unit, system, unique, trace):
    """Only a known alternative source can disprove a feed. Missing links stay unknown."""
    candidates = []
    for port in _ports(unit):
        if port.PredefinedType == "PIPE":
            require(port.SystemType == "REFRIGERATION", "verify refrigerant lines")
            continue
        require(
            port.PredefinedType == "CABLE"
            and port.SystemType in ("ELECTRICAL", "CONTROL")
            and port.FlowDirection in ("SOURCE", "SINK"),
            "identify every cable function",
        )
        if port.FlowDirection == "SINK" and port.SystemType == system:
            candidates.append(port)
    (sink,) = candidates
    (edge,) = list(sink.ConnectedFrom) + list(sink.ConnectedTo)
    src = edge.RelatingPort
    require(
        edge.RelatedPort == sink
        and edge.RealizingElement is None
        and src.is_a("IfcDistributionPort")
        and src.PredefinedType == "CABLE"
        and src.SystemType == system
        and src.FlowDirection == "SOURCE"
        and len(src.ConnectedFrom) + len(src.ConnectedTo) == 1
        and unique(src, edge, sink),
        "trace one directed cable from the reviewed source",
    )
    owner = port_owner(src)
    require(
        owner != unit and unique(owner) and src in _ports(owner),
        "verify the feed origin",
    )
    trace.setdefault("feeds", []).append((src.GlobalId, sink.GlobalId, edge.GlobalId))
    return owner


def _local(unit, name, unique):
    pset = occurrence_set(unit, name, "IfcPropertySet")
    (link,) = unit.file.get_inverse(pset)
    require(
        unique(link, pset)
        and link.is_a("IfcRelDefinesByProperties")
        and link.RelatedObjects == (unit,)
        and all(unit.file.get_total_inverses(p) == 1 for p in pset.HasProperties),
        "supply an individual occurrence survey",
    )


def ductless_disconnect(indoor, entry, trace):
    model = indoor.file
    unique = _identified(model)
    require(
        model.schema == "IFC4"
        and entry.keys()
        == review_context(entry).keys() | {"outdoor", "disconnect", "wiringConfirmed"}
        and entry["wiringConfirmed"] is True,
        "confirm the complete wiring inventory",
    )
    units = {o.GlobalId: o for o in model.by_type("IfcDistributionElement")}
    outdoor, switch = units[entry["outdoor"]], units[entry["disconnect"]]
    require(
        unique(indoor, outdoor, switch)
        and indoor.PredefinedType == "SPLITSYSTEM"
        and outdoor.is_a("IfcCondenser")
        and outdoor.PredefinedType == "AIRCOOLED"
        and switch.is_a("IfcSwitchingDevice")
        and switch.PredefinedType == "SWITCHDISCONNECTOR",
        "identify the indoor unit, outdoor condenser and disconnect",
    )
    _local(indoor, "OregonDuctlessDisconnect", unique)
    _local(switch, "OregonOutdoorSwitch", unique)
    require(
        _feed(outdoor, "ELECTRICAL", unique, trace) == switch,
        "trace the outdoor unit back to its disconnect",
    )
    record, _ = inspection_record(
        switch,
        "OregonOutdoorSwitch",
        entry["recordRef"],
        dict.fromkeys(
            ("AtOutdoor", "Lockable", "OutdoorComplianceVerified"), "IfcBoolean"
        ),
        trace.setdefault("switch", {}),
    )
    for system, field, alternate in (
        ("ELECTRICAL", "powerFromOutdoor", "IfcElectricDistributionBoard"),
        ("CONTROL", "controlFromOutdoor", "IfcController"),
    ):
        source = _feed(indoor, system, unique, trace)
        require(
            source == outdoor or source.is_a(alternate),
            "resolve intermediate equipment",
        )
        record[field] = source == outdoor
    return record
