"""Read one IFC4 panelboard and the reviewed overcurrent devices that protect it.

Evidence for OESC 408.36 only. No rating is compared and no verdict is drawn
here. Whether a listed main actually protects the panel, where it sits and how
the supply is arranged are review findings that the caller must settle.

The subject is one IfcElectricDistributionBoard whose PredefinedType is
DISTRIBUTIONBOARD. IFC4 also has SWITCHBOARD, CONSUMERUNIT and
MOTORCONTROLCENTRE. None of them is read as a panelboard.

The panel is assigned, with every one of its overcurrent devices, to exactly
one IfcGroup whose ObjectType is ``PanelProtection``, by that group's single
IfcRelAssignsToGroup. The group holds the one panel and IfcProtectiveDevice
occurrences, nothing else. The manifest entry carries the review context plus
exactly ``group``, ``mains``, ``branches`` and ``devicesConfirmed``. ``mains``
and ``branches`` list device GlobalIds. Together they must name every device of
the group once, so an omission or an unlisted member is rejected rather than
read as absence. Either list may be empty.

A device is CIRCUITBREAKER, read as ``breaker``, or FUSEDISCONNECTOR, read as
``fuseSet`` for one reviewed set of fuses. Each carries its own occurrence
IfcPropertySet ``OregonOvercurrent`` with exactly ``RecordRef`` (IfcIdentifier,
equal to the entry's ``recordRef``) and the IfcInteger values ``RatingMilliA``,
``RatingMilliAError`` and ``Poles``, all without a unit. The set, its relation
and its properties may not be shared with any other object, and a type may not
declare a set of that name.
"""

if __package__:
    from .building_ifc import (
        inspection_record,
        occurrence_set,
        require,
        review_context,
    )
    from .inspection_cycle_ifc import FAILURES, _identified
else:
    from building_ifc import inspection_record, occurrence_set, require, review_context
    from inspection_cycle_ifc import FAILURES, _identified


EXTRAS = {"group", "mains", "branches", "devicesConfirmed"}
PROTECTION = "PanelProtection"
ASSIGNMENT = "IfcRelAssignsToGroup"
PANEL = ("IfcElectricDistributionBoard", "DISTRIBUTIONBOARD")
DEVICE = "IfcProtectiveDevice"
KINDS = {"CIRCUITBREAKER": "breaker", "FUSEDISCONNECTOR": "fuseSet"}
RECORD = "OregonOvercurrent"
FIELDS = {
    "RatingMilliA": "IfcInteger",
    "RatingMilliAError": "IfcInteger",
    "Poles": "IfcInteger",
}


def _protections(obj):
    return [
        link
        for link in obj.HasAssignments
        if link.is_a(ASSIGNMENT) and link.RelatingGroup.ObjectType == PROTECTION
    ]


def _typed(obj, kind):
    """Whether any type assigned to the occurrence is the one matching type."""
    for link in obj.IsTypedBy:
        declared = link.RelatingType
        if not (
            len(obj.IsTypedBy) == 1
            and link.is_a() == "IfcRelDefinesByType"
            and declared.is_a() == obj.is_a() + "Type"
            and declared.PredefinedType == kind
            and not _protections(declared)
            and not any(item.Name == RECORD for item in declared.HasPropertySets or ())
        ):
            return False
    return True


def _hosts(obj):
    """Every object the occurrence is a part or a nested component of."""
    return [link.RelatingObject for link in (*obj.Decomposes, *obj.Nests)]


def _parts(obj):
    return [
        part
        for link in (*obj.IsDecomposedBy, *obj.IsNestedBy)
        for part in link.RelatedObjects
    ]


def _device(device, ref, model, unique):
    """One reviewed device reading and the model steps it came from."""
    kind = device.PredefinedType
    require(
        unique(device)
        and device.is_a() == DEVICE
        and kind in KINDS
        and _typed(device, kind),
        "resolve a device that is not one circuit breaker or reviewed fuse set",
    )
    require(
        not device.HasControlElements
        and not device.IsDecomposedBy
        and all(part.is_a("IfcDistributionPort") for part in _parts(device)),
        "resolve device controls, parts or separate trip units",
    )
    definition = occurrence_set(device, RECORD, "IfcPropertySet")
    links = [
        link
        for link in device.IsDefinedBy
        if link.RelatingPropertyDefinition == definition
    ]
    require(
        len(links) == 1
        and unique(definition, links[0])
        and links[0].is_a() == "IfcRelDefinesByProperties"
        and tuple(links[0].RelatedObjects) == (device,)
        and tuple(definition.DefinesOccurrence) == (links[0],)
        and not definition.DefinesType
        and all(
            model.get_total_inverses(item) == 1 for item in definition.HasProperties
        ),
        "give each device an overcurrent record of its own",
    )
    detail = {"device": device.GlobalId}
    record, _ = inspection_record(device, RECORD, ref, FIELDS, detail)
    require(
        record.keys() == {"ratingMilliA", "ratingMilliAError", "poles"}
        and record["ratingMilliA"] > 0
        and record["poles"] > 0,
        "record a positive rating, its error and the poles of each device",
    )
    return detail, {
        "kind": KINDS[kind],
        "ratingMilliA": {
            "value": record["ratingMilliA"],
            "error": record["ratingMilliAError"],
        },
        "poles": record["poles"],
    }


def panel_protection(obj, entry, trace):
    """Report the reviewed main and branch overcurrent devices of one panel."""
    try:
        require(
            isinstance(entry, dict)
            and set(entry) - review_context(entry).keys() == EXTRAS
            and entry["devicesConfirmed"] is True
            and isinstance(entry["group"], str)
            and isinstance(entry.get("recordRef"), str)
            and bool(entry["recordRef"].strip()),
            "confirm the panel protection group, its devices and their record",
        )
        mains, branches = entry["mains"], entry["branches"]
        require(
            all(
                isinstance(items, list) and all(isinstance(key, str) for key in items)
                for items in (mains, branches)
            ),
            "list the main and the branch devices by identifier",
        )
        listed = [*mains, *branches]
        require(
            len(set(listed)) == len(listed) and obj.GlobalId not in listed,
            "list each device once, as a main or a branch, and the panel not at all",
        )
        model = obj.file
        require(model.schema == "IFC4", "supply an IFC4 model")
        unique = _identified(model)
        require(
            unique(obj)
            and (obj.is_a(), obj.PredefinedType) == PANEL
            and _typed(obj, PANEL[1]),
            "resolve one panelboard and any type assigned to it",
        )
        protections = _protections(obj)
        require(
            len(protections) == 1, "assign the panel to exactly one protection group"
        )
        (link,) = protections
        group = link.RelatingGroup
        require(
            unique(link, group)
            and link.is_a() == ASSIGNMENT
            and link.RelatedObjectsType in (None, "PRODUCT")
            and group.is_a() == "IfcGroup"
            and group.GlobalId == entry["group"]
            and tuple(group.IsGroupedBy) == (link,)
            and not group.IsTypedBy
            and not group.Decomposes
            and not group.IsDecomposedBy
            and not group.Nests
            and not group.IsNestedBy
            and not any(item.is_a(ASSIGNMENT) for item in group.HasAssignments),
            "resolve the reviewed protection group, its assignment and any nesting",
        )
        members = list(link.RelatedObjects)
        require(
            len({member.id() for member in members}) == len(members)
            and all(unique(member) for member in members)
            and {member.GlobalId for member in members} == {obj.GlobalId, *listed}
            and all(_protections(member) == protections for member in members),
            "reconcile every member of the protection group with the reviewed devices",
        )
        require(
            all(
                part in members
                for part in _parts(obj)
                if part.is_a("IfcProtectiveDevice")
            ),
            "list every protective device that is a part of the panel",
        )
        found = {}
        for member in members:
            if member == obj:
                continue
            require(
                all(host == obj for host in _hosts(member)),
                "resolve a device that is a part of something other than this panel",
            )
            found[member.GlobalId] = _device(member, entry["recordRef"], model, unique)
        result = {}
        trace.update(panel=obj.GlobalId, group=group.GlobalId)
        for name, keys in (("mains", mains), ("branches", branches)):
            trace[name] = [found[key][0] for key in keys]
            result[name] = [found[key][1] for key in keys]
        return result
    except FAILURES as exc:
        raise ValueError("invalid IFC panel protection survey") from exc
