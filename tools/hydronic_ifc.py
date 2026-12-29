"""Read the reviewed IFC4 distribution system service of one hydronic pipe segment.

Evidence only. No rule is applied, no manufacturer or material compliance is
inferred, and no verdict is drawn here.

The subject is one untyped IFC4 IfcPipeSegment (RIGIDSEGMENT or
FLEXIBLESEGMENT) with its own individual OregonHydronic property set, read
elsewhere. It must belong directly and exclusively via a single unweighted
IfcRelAssignsToGroup to one standalone IfcDistributionSystem whose
classification is:

- PredefinedType HEATING and ObjectType Hydronic -> service 'hydronic'
- PredefinedType HEATING and ObjectType FloorHeating -> service 'floor'
- PredefinedType USERDEFINED and ObjectType GroundSourceLoop -> service 'ground'

The manifest entry carries the review context plus exactly ``system`` (the
system GlobalId) and ``systemConfirmed`` set to True.
"""

if __package__:
    from .building_ifc import (
        occurrence_definitions,
        occurrence_set,
        require,
        review_context,
    )
    from .ductless_disconnect_ifc import _local
    from .exhaust_opening_ifc import _plain
    from .inspection_cycle_ifc import _identified
else:
    from building_ifc import (
        occurrence_definitions,
        occurrence_set,
        require,
        review_context,
    )
    from ductless_disconnect_ifc import _local
    from exhaust_opening_ifc import _plain
    from inspection_cycle_ifc import _identified


SURVEY_SET = "OregonHydronic"
SURVEY = {"system", "systemConfirmed"}
SEGMENT_KINDS = {"RIGIDSEGMENT", "FLEXIBLESEGMENT"}
SERVICES = {
    ("HEATING", "Hydronic"): "hydronic",
    ("HEATING", "FloorHeating"): "floor",
    ("USERDEFINED", "GroundSourceLoop"): "ground",
}
INVALID = (
    AttributeError,
    IndexError,
    KeyError,
    TypeError,
    RuntimeError,
)


def _occurrence_survey(product, unique):
    """Require one non-empty direct occurrence OregonHydronic property set."""
    _local(product, SURVEY_SET, unique)
    pset = occurrence_set(product, SURVEY_SET, "IfcPropertySet")
    (rel,) = product.file.get_inverse(pset)
    matches = []
    for definition_rel in product.IsDefinedBy:
        source = definition_rel.RelatingPropertyDefinition
        items = (
            source.wrappedValue
            if source.is_a("IfcPropertySetDefinitionSet")
            else (source,)
        )
        matches.extend(
            item
            for item in items
            if isinstance(item.Name, str)
            and item.Name.strip().casefold() == SURVEY_SET.casefold()
        )
    require(
        matches == [pset]
        and rel.RelatingPropertyDefinition == pset
        and bool(pset.HasProperties),
        "supply one non-empty direct occurrence survey property set",
    )


def _ports(product):
    ports = [child for rel in product.IsNestedBy for child in rel.RelatedObjects]
    ports.extend(rel.RelatingPort for rel in product.HasPorts)
    return ports


def _survey(product, entry, trace):
    model = product.file
    require(
        model.schema == "IFC4"
        and isinstance(entry, dict)
        and isinstance(trace, dict)
        and entry.keys() == review_context(entry).keys() | SURVEY
        and entry["systemConfirmed"] is True
        and isinstance(entry["system"], str),
        "confirm the reviewed IFC4 hydronic system assignment",
    )
    unique = _identified(model)
    require(
        unique(product)
        and product.is_a() == "IfcPipeSegment"
        and product.PredefinedType in SEGMENT_KINDS
        and _plain(product)
        and not product.IsDeclaredBy,
        "identify one untyped IFC4 rigid or flexible pipe segment",
    )
    _occurrence_survey(product, unique)
    links = [
        rel
        for rel in product.HasAssignments
        if rel.is_a("IfcRelAssignsToGroup")
    ]
    require(
        len(links) == 1,
        "assign the pipe segment exclusively to one distribution system",
    )
    link = links[0]
    system = link.RelatingGroup
    require(
        unique(link, system)
        and link.is_a() == "IfcRelAssignsToGroup"
        and link.RelatingGroup == system
        and link.RelatedObjects.count(product) == 1
        and link.RelatedObjectsType in (None, "PRODUCT")
        and system.is_a() == "IfcDistributionSystem"
        and system.GlobalId == entry["system"]
        and (system.PredefinedType, system.ObjectType) in SERVICES
        and not system.IsTypedBy
        and not system.IsDeclaredBy
        and not system.Decomposes
        and not system.IsDecomposedBy
        and not system.Nests
        and not system.IsNestedBy
        and not system.HasAssignments
        and not occurrence_definitions(system, SURVEY_SET)
        and all(
            rel.is_a() == "IfcRelAssignsToGroup"
            and bool(rel.RelatedObjects)
            and len({obj.id() for obj in rel.RelatedObjects})
            == len(rel.RelatedObjects)
            and not any(member.is_a("IfcGroup") for member in rel.RelatedObjects)
            for rel in system.IsGroupedBy
        )
        and all(
            port.is_a("IfcDistributionPort")
            and all(
                rel.RelatingGroup == system
                for rel in port.HasAssignments
                if rel.is_a("IfcRelAssignsToGroup")
            )
            for port in _ports(product)
        ),
        "resolve one standalone hydronic, floor heating or ground-source loop system",
    )
    service = SERVICES[(system.PredefinedType, system.ObjectType)]
    trace.update(
        system=system.GlobalId,
        assignment=link.GlobalId,
        service=service,
    )
    return {"service": service}


def hydronic(product, entry, trace):
    """Return the hydronic service class derived from the reviewed IFC4 system."""
    try:
        return _survey(product, entry, trace)
    except INVALID as exc:
        raise ValueError("invalid IFC hydronic survey") from exc
