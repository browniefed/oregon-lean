"""Trace a reviewed IFC4 drainage path from a water closet through a wet vent.

The trace only counts junctions; thresholds and permit decisions stay in Lean.
"""

if __package__:
    from .building_ifc import port_owner, require
else:
    from building_ifc import port_owner, require

# Reviewed inlets per supported step; every step has exactly one outlet.
INLETS = {"IfcPipeSegment": 1, "BEND": 1, "JUNCTION": 2}
FLOWS = ("SINK", "SOURCE")


def _ids(value):
    return (
        isinstance(value, list)
        and bool(value)
        and all(isinstance(g, str) and g.strip() for g in value)
        and len(set(value)) == len(value)
    )


def _drain(port, owner):
    require(
        port.is_a("IfcDistributionPort") and port_owner(port) == owner,
        "resolve unique drainage port ownership",
    )
    require(
        port.PredefinedType == "PIPE"
        and port.SystemType == "DRAINAGE"
        and port.FlowDirection in FLOWS,
        "verify explicit drainage pipe ports",
    )


def _ports(obj, seen):
    """Return (sinks, sources) for the entire port inventory of one element."""
    nested = [p for rel in obj.IsNestedBy for p in rel.RelatedObjects]
    require(
        all(p.is_a("IfcPort") for p in nested),
        "resolve unique drainage port inventory",
    )
    ports = nested + [rel.RelatingPort for rel in obj.HasPorts]
    ids = [p.GlobalId for p in ports]
    require(
        len(set(ids)) == len(ids) and not seen.intersection(ids),
        "resolve unique drainage port inventory",
    )
    seen.update(ids)
    sides = {flow: [] for flow in FLOWS}
    for port in sorted(ports, key=lambda p: p.GlobalId):
        _drain(port, obj)
        sides[port.FlowDirection].append(port)
    return sides["SINK"], sides["SOURCE"]


def _system(port, owner):
    """Identify the assigned drainage system, if any, of a port and its owner."""
    groups = {
        rel.RelatingGroup.GlobalId
        for obj in (port, owner)
        for rel in obj.HasAssignments
        if rel.is_a("IfcRelAssignsToGroup")
        and rel.RelatingGroup.is_a("IfcDistributionSystem")
        and rel.RelatingGroup.PredefinedType == "DRAINAGE"
    }
    require(len(groups) <= 1, "reconcile one drainage system")
    return next(iter(groups), None)


def _peer(port):
    """Follow the single IfcRelConnectsPorts, RelatingPort source to RelatedPort sink."""
    edges = list(port.ConnectedTo) + list(port.ConnectedFrom)
    require(len(edges) == 1, "identify one connection per drainage port")
    edge = edges[0]
    source, sink = edge.RelatingPort, edge.RelatedPort
    require(
        edge.is_a("IfcRelConnectsPorts")
        and edge.RealizingElement is None
        and source != sink
        and port in (source, sink)
        and port.FlowDirection == ("SOURCE" if port == source else "SINK"),
        "verify a directed source-to-sink connection",
    )
    return edge, sink if port == source else source


def _outside(port, system, reserved):
    """Resolve the far end of a connection leaving the reviewed path."""
    edge, peer = _peer(port)
    owner = port_owner(peer)
    _drain(peer, owner)
    require(_peer(peer)[1] == port, "verify a directed source-to-sink connection")
    require(
        owner.GlobalId not in reserved and _system(peer, owner) == system,
        "verify an outside connection of the same drainage system",
    )
    return edge, peer, owner


def trace_path(toilet, entry, trace):
    """Count the junctions downstream of the one where the toilet joins the wet vent.

    The first reviewed junction is where the toilet drain joins; the result is the
    number of later two-inlet junctions on the reviewed path.  Graph identity stays
    in the private trace.
    """
    require(isinstance(trace, dict), "expected a private trace object")
    require(isinstance(entry, dict), "expected a wet vent path record")
    require(
        entry.get("pathConfirmed") is True and entry.get("junctionsConfirmed") is True,
        "confirm the reviewed drainage path and junctions",
    )
    path, junctions = entry.get("path"), entry.get("junctions")
    require(_ids(path) and _ids(junctions), "list unique path and junction GlobalIds")
    require(
        [g for g in path if g in set(junctions)] == junctions,
        "list path junctions in flow order",
    )
    require(
        callable(getattr(toilet, "is_a", None))
        and toilet.is_a("IfcSanitaryTerminal")
        and toilet.PredefinedType == "TOILETPAN"
        and getattr(getattr(toilet, "file", None), "schema", None) == "IFC4",
        "expected an IFC4 IfcSanitaryTerminal TOILETPAN",
    )
    require(toilet.GlobalId not in path, "exclude the toilet from its downstream path")

    reserved = {toilet.GlobalId, *path}
    seen = set()
    steps = trace["steps"] = []
    inlets = trace["inlets"] = {}
    trace["toilet"] = toilet.GlobalId

    sinks, sources = _ports(toilet, seen)
    require(
        not sinks and len(sources) == 1,
        "verify one drainage outlet and no inlet on the toilet",
    )
    outlet = sources[0]
    system = trace["system"] = _system(outlet, toilet)

    found = []
    kind = None
    for guid in path:
        edge, sink = _peer(outlet)
        obj = port_owner(sink)
        require(obj.GlobalId == guid, "follow the reviewed path in flow order")
        if obj.is_a("IfcPipeSegment"):
            kind = "IfcPipeSegment"
        else:
            kind = obj.PredefinedType if obj.is_a("IfcPipeFitting") else None
            require(kind in INLETS, "unsupported drainage path step")
        sinks, sources = _ports(obj, seen)
        require(
            sink in sinks and len(sinks) == INLETS[kind] and len(sources) == 1,
            "reconcile reviewed inlets and one outlet",
        )
        require(
            _peer(sink)[1] == outlet
            and all(_system(p, obj) == system for p in sinks + sources),
            "reconcile one drainage system",
        )
        steps.append(
            {
                "element": guid,
                "kind": kind,
                "edge": edge.GlobalId,
                "source": outlet.GlobalId,
                "sink": sink.GlobalId,
            }
        )
        if kind == "JUNCTION":
            extra = next(p for p in sinks if p != sink)
            edge, peer, owner = _outside(extra, system, reserved)
            require(
                owner.is_a("IfcPipeSegment"),
                "verify an outside upstream pipe segment on each junction inlet",
            )
            reserved.add(owner.GlobalId)
            inlets[guid] = {
                "edge": edge.GlobalId,
                "source": peer.GlobalId,
                "sink": extra.GlobalId,
                "segment": owner.GlobalId,
            }
            found.append(guid)
        outlet = sources[0]

    require(kind == "IfcPipeSegment", "end the path at a pipe segment boundary")
    require(found == junctions, "reconcile every two-inlet junction in flow order")
    boundary = trace["outlet"] = {"port": outlet.GlobalId}
    edges = list(outlet.ConnectedTo) + list(outlet.ConnectedFrom)
    if edges:
        # Also rejects an outlet returning to the path or to a junction's inlet run.
        edge, peer, owner = _outside(outlet, system, reserved)
        boundary.update(edge=edge.GlobalId, sink=peer.GlobalId, element=owner.GlobalId)
    trace["joined"] = junctions[0]
    trace["downstream"] = junctions[1:]
    return len(junctions) - 1
