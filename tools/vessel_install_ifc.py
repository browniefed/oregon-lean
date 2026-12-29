"""IFC4 pressure vessel, direct nozzle connections and individual plate surveys.

Only directly mounted relief valves and directly connected pipe segments
are supported. Physical access to the data plates is an inspection finding.
"""

import re
from collections import Counter

if __package__:
    from .building_ifc import (
        occurrence_definitions,
        port_owner,
        require,
        review_context,
    )
else:
    from building_ifc import occurrence_definitions, port_owner, require, review_context

PLATE = "OregonVesselPlate"


def _plate(obj, unique):
    """Read one local inspection flag. No flag means unknown, not inaccessible."""
    definitions = occurrence_definitions(obj, PLATE)
    if not definitions:
        return None
    (pset,) = definitions
    (link,) = obj.file.get_inverse(pset)
    (flag,) = pset.HasProperties
    require(
        pset.is_a("IfcPropertySet")
        and unique(pset)
        and unique(link)
        and link.is_a("IfcRelDefinesByProperties")
        and link.RelatingPropertyDefinition == pset
        and link.RelatedObjects == (obj,)
        and flag.is_a("IfcPropertySingleValue")
        and flag.Name == "AvailableForReview"
        and obj.file.get_total_inverses(flag) == 1
        and flag.Unit is None
        and flag.NominalValue.is_a() == "IfcBoolean"
        and type(flag.NominalValue.wrappedValue) is bool,
        "verify each plate inspection on its own occurrence",
    )
    return flag.NominalValue.wrappedValue


def _ports(obj):
    require(
        not obj.IsTypedBy
        and not obj.IsDecomposedBy
        and not obj.Decomposes
        and not obj.Nests
        and not obj.ConnectedTo
        and not obj.ConnectedFrom,
        "resolve types, assemblies and non-port connections",
    )
    ports = [p for link in obj.IsNestedBy for p in link.RelatedObjects]
    ports.extend(link.RelatingPort for link in obj.HasPorts)
    require(
        len(set(ports)) == len(ports)
        and all(p.is_a("IfcDistributionPort") and port_owner(p) == obj for p in ports),
        "resolve port ownership and hidden assembly components",
    )
    return ports


def _connection(nozzle, unique):
    (edge,) = list(nozzle.ConnectedFrom) + list(nozzle.ConnectedTo)
    source, sink = edge.RelatingPort, edge.RelatedPort
    require(
        unique(edge)
        and source != sink
        and nozzle in (source, sink)
        and edge.RealizingElement is None
        and source.FlowDirection == "SOURCE"
        and sink.FlowDirection == "SINK"
        and source.SystemType not in (None, "NOTDEFINED")
        and source.SystemType == sink.SystemType
        and all(
            unique(p)
            and p.is_a("IfcDistributionPort")
            and p.PredefinedType == "PIPE"
            and not p.IsNestedBy
            and not p.IsDecomposedBy
            and len(p.ConnectedFrom) + len(p.ConnectedTo) == 1
            for p in (source, sink)
        ),
        "verify a unique direct source-to-sink pipe connection",
    )
    peer = sink if nozzle == source else source
    owner = port_owner(peer)
    require(
        unique(owner) and peer in _ports(owner), "resolve the directly attached element"
    )
    if owner.is_a() == "IfcValve" and owner.PredefinedType == "PRESSURERELIEF":
        require(nozzle == source, "verify relief flow leaves the vessel")
        require(
            all(
                p == peer or not (p.ConnectedFrom or p.ConnectedTo)
                for p in _ports(owner)
            ),
            "review discharge piping beyond the directly mounted relief device",
        )
        return owner, "relief"
    require(
        owner.is_a() == "IfcPipeSegment"
        and owner.PredefinedType in ("RIGIDSEGMENT", "FLEXIBLESEGMENT"),
        "review unsupported nozzle fittings and indirect relief paths",
    )
    return owner, "pipe"


def vessel_install(obj, entry, trace):
    """Cross-check every direct connection against the reviewed port-to-peer map."""
    try:
        require(
            obj.file.schema == "IFC4"
            and obj.is_a() == "IfcTank"
            and obj.PredefinedType == "PRESSUREVESSEL"
            and isinstance(entry, dict)
            and set(entry) - review_context(entry).keys()
            == {"nozzles", "connectionsConfirmed"}
            and entry["connectionsConfirmed"] is True
            and isinstance(entry["nozzles"], dict),
            "confirm one pressure vessel and its complete direct connection inventory",
        )
        counts = Counter(i.GlobalId for i in obj.file.by_type("IfcRoot"))

        def unique(item):
            key = item.GlobalId
            return (
                isinstance(key, str)
                and re.fullmatch(r"[0-3][0-9A-Za-z_$]{21}", key)
                and counts[key] == 1
            )

        require(unique(obj), "verify the vessel identifier")
        ports = _ports(obj)
        refs = entry["nozzles"]
        require(
            len(ports) == len(refs) and set(refs) == {p.GlobalId for p in ports},
            "match every surveyed vessel port",
        )
        components = {}
        plates = []
        for nozzle in ports:
            peer, role = _connection(nozzle, unique)
            require(
                peer.GlobalId == refs[nozzle.GlobalId]
                and peer.GlobalId not in components,
                "verify a distinct peer for each nozzle",
            )
            components[peer.GlobalId] = {"nozzle": nozzle.GlobalId, "role": role}
            if role == "relief":
                available = _plate(peer, unique)
                components[peer.GlobalId]["plateAvailable"] = available
                plates.append(available)
        trace["connections"] = components
        return {
            "nameplateAvailable": _plate(obj, unique),
            "reliefPresent": bool(plates),
            "reliefPlatesAvailable": (
                all(plates) if plates and None not in plates else None
            ),
            "nozzlePipingPresent": any(
                item["role"] == "pipe" for item in components.values()
            ),
        }
    except (AttributeError, IndexError, KeyError, TypeError, RuntimeError) as exc:
        raise ValueError("invalid pressure vessel connection survey") from exc
