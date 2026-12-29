"""Read the reviewed IFC4 solar loop of one collector and its relief setting.

Evidence only. No rule is applied, no verdict is drawn, and nothing here
assumes the relief valve protects the collector or any other component.

The subject is one untyped IFC4 IfcSolarDevice (SOLARCOLLECTOR) with its own
individual OregonSolarLoop property set, read elsewhere. It must belong
directly and exclusively via a single unweighted IfcRelAssignsToGroup to one
standalone IfcDistributionSystem with PredefinedType HEATING and ObjectType:

- DirectSolarLoop -> indirect False
- IndirectSolarLoop -> indirect True

That same assignment holds exactly the collector and one untyped IfcValve
(PRESSURERELIEF). The valve carries its own individual OregonReliefSetting
record whose RecordRef matches the review and whose SettingPa and
SettingPaError are non-negative IfcInteger pascals. No other assignment of the
system may hold a solar device, a pressure relief valve or either record.

The manifest entry carries the review context plus exactly ``system`` and
``valve`` (GlobalIds) and ``loopConfirmed`` set to True.
"""

if __package__:
    from .building_ifc import (
        inspection_record,
        occurrence_set,
        require,
        review_context,
    )
    from .ductless_disconnect_ifc import _local
    from .exhaust_opening_ifc import _plain
    from .inspection_cycle_ifc import _identified
else:
    from building_ifc import (
        inspection_record,
        occurrence_set,
        require,
        review_context,
    )
    from ductless_disconnect_ifc import _local
    from exhaust_opening_ifc import _plain
    from inspection_cycle_ifc import _identified


SURVEY_SET = "OregonSolarLoop"
SETTING_SET = "OregonReliefSetting"
SURVEY = {"system", "valve", "loopConfirmed"}
LOOPS = {"DirectSolarLoop": False, "IndirectSolarLoop": True}
FIELDS = {"SettingPa": "IfcInteger", "SettingPaError": "IfcInteger"}
INVALID = (
    AttributeError,
    IndexError,
    KeyError,
    TypeError,
    RuntimeError,
)


def _named(product, name):
    """Every occurrence definition whose name could be read as the given set."""
    matches = []
    for relation in product.IsDefinedBy:
        source = relation.RelatingPropertyDefinition
        items = (
            source.wrappedValue
            if source.is_a("IfcPropertySetDefinitionSet")
            else (source,)
        )
        matches.extend(
            item
            for item in items
            if isinstance(item.Name, str)
            and item.Name.strip().casefold() == name.casefold()
        )
    return matches


def _individual(product, name, other, unique):
    """Require one non-empty direct occurrence set, and none of the other."""
    _local(product, name, unique)
    pset = occurrence_set(product, name, "IfcPropertySet")
    (rel,) = product.file.get_inverse(pset)
    require(
        _named(product, name) == [pset]
        and rel.RelatingPropertyDefinition == pset
        and bool(pset.HasProperties)
        and not _named(product, other),
        "supply one non-empty direct occurrence survey property set",
    )


def _ports(product):
    ports = [child for rel in product.IsNestedBy for child in rel.RelatedObjects]
    ports.extend(rel.RelatingPort for rel in product.HasPorts)
    return ports


def _groups(product):
    return [rel for rel in product.HasAssignments if rel.is_a("IfcRelAssignsToGroup")]


def _component(product, kind, predefined, unique):
    return (
        unique(product)
        and product.is_a() == kind
        and product.PredefinedType == predefined
        and _plain(product)
        and not product.IsDeclaredBy
    )


def _bystander(member):
    """Whether another member of the system plainly is neither subject."""
    return (
        not member.is_a("IfcGroup")
        and not member.is_a("IfcSolarDevice")
        and not (member.is_a("IfcValve") and member.PredefinedType == "PRESSURERELIEF")
        and not _named(member, SURVEY_SET)
        and not _named(member, SETTING_SET)
    )


def _survey(product, entry, trace):
    model = product.file
    require(
        model.schema == "IFC4"
        and isinstance(entry, dict)
        and isinstance(trace, dict)
        and entry.keys() == review_context(entry).keys() | SURVEY
        and entry["loopConfirmed"] is True
        and isinstance(entry["system"], str)
        and isinstance(entry["valve"], str)
        and isinstance(entry.get("recordRef"), str),
        "confirm the reviewed IFC4 solar loop assignment",
    )
    unique = _identified(model)
    require(
        _component(product, "IfcSolarDevice", "SOLARCOLLECTOR", unique),
        "identify one untyped IFC4 solar collector",
    )
    _individual(product, SURVEY_SET, SETTING_SET, unique)
    links = _groups(product)
    require(
        len(links) == 1,
        "assign the collector exclusively to one distribution system",
    )
    link = links[0]
    system = link.RelatingGroup
    require(
        unique(link, system)
        and link.is_a() == "IfcRelAssignsToGroup"
        and link.RelatedObjects.count(product) == 1
        and len(link.RelatedObjects) == 2
        and link.RelatedObjectsType in (None, "PRODUCT")
        and system.is_a() == "IfcDistributionSystem"
        and system.GlobalId == entry["system"]
        and system.PredefinedType == "HEATING"
        and system.ObjectType in LOOPS
        and not system.IsTypedBy
        and not system.IsDeclaredBy
        and not system.Decomposes
        and not system.IsDecomposedBy
        and not system.Nests
        and not system.IsNestedBy
        and not system.HasAssignments
        and not _named(system, SURVEY_SET)
        and not _named(system, SETTING_SET)
        and list(system.IsGroupedBy).count(link) == 1
        and all(
            rel.is_a() == "IfcRelAssignsToGroup"
            and bool(rel.RelatedObjects)
            and len({obj.id() for obj in rel.RelatedObjects}) == len(rel.RelatedObjects)
            and all(_bystander(member) for member in rel.RelatedObjects)
            for rel in system.IsGroupedBy
            if rel != link
        ),
        "resolve one standalone direct or indirect solar loop system",
    )
    (valve,) = (member for member in link.RelatedObjects if member != product)
    require(
        _component(valve, "IfcValve", "PRESSURERELIEF", unique)
        and valve.GlobalId == entry["valve"]
        and _groups(valve) == [link]
        and all(
            port.is_a("IfcDistributionPort")
            and all(rel.RelatingGroup == system for rel in _groups(port))
            for member in (product, valve)
            for port in _ports(member)
        ),
        "identify the one untyped pressure relief valve assigned with the collector",
    )
    _individual(valve, SETTING_SET, SURVEY_SET, unique)
    detail = {}
    record, _ = inspection_record(
        valve, SETTING_SET, entry["recordRef"], FIELDS, detail
    )
    require(
        record.keys() == {"settingPa", "settingPaError"}
        and all(type(v) is int and v >= 0 for v in record.values()),
        "record the relief valve setting and its error",
    )
    indirect = LOOPS[system.ObjectType]
    trace.update(
        system=system.GlobalId,
        assignment=link.GlobalId,
        valve=valve.GlobalId,
        setting=detail,
        indirect=indirect,
    )
    return {
        "indirect": indirect,
        "settingPa": {
            "value": record["settingPa"],
            "error": record["settingPaError"],
        },
    }


def solar_loop(product, entry, trace):
    """Return the loop kind and recorded relief setting of one reviewed collector."""
    try:
        return _survey(product, entry, trace)
    except INVALID as exc:
        raise ValueError("invalid IFC solar loop survey") from exc
