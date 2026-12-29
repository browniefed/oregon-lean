"""Reconcile one PV shutdown survey with its IFC4 group and device locations."""

if __package__:
    from .building_ifc import (
        inspection_record,
        occurrence_definitions,
        require,
        review_context,
    )
    from .ductless_disconnect_ifc import _local
    from .inspection_cycle_ifc import _identified
else:
    from building_ifc import (
        inspection_record,
        occurrence_definitions,
        require,
        review_context,
    )
    from ductless_disconnect_ifc import _local
    from inspection_cycle_ifc import _identified


def _groups(obj):
    return [
        rel
        for rel in obj.HasAssignments
        if rel.is_a("IfcRelAssignsToGroup")
        and rel.RelatingGroup.ObjectType == "RapidShutdown"
    ]


def _initiator(obj, ref, unique, detail):
    require(
        obj.is_a() == "IfcSwitchingDevice"
        and obj.PredefinedType
        in ("SWITCHDISCONNECTOR", "TOGGLESWITCH", "EMERGENCYSTOP", "MOMENTARYSWITCH"),
        "identify the initiation device",
    )
    _local(obj, "OregonInitiator", unique)
    record, _ = inspection_record(
        obj,
        "OregonInitiator",
        ref,
        {
            "Role": "IfcLabel",
            "Listed": "IfcBoolean",
            "Specified": "IfcBoolean",
            "ReadilyAccessible": "IfcBoolean",
        },
        detail,
    )
    require(
        record.get("role") not in ("service", "pv")
        or obj.PredefinedType == "SWITCHDISCONNECTOR",
        "verify the disconnect type and role",
    )
    # Do not infer exposure from an element name, coordinate or building storey.
    if obj.ContainedInStructure:
        (rel,) = obj.ContainedInStructure
        room = rel.RelatingStructure
        require(
            unique(rel, room)
            and rel.RelatedElements.count(obj) == 1
            and not obj.ReferencedInStructures,
            "resolve conflicting spatial assignments",
        )
        if (
            room.is_a("IfcSpace")
            and not room.IsTypedBy
            and room.PredefinedType in ("EXTERNAL", "INTERNAL")
        ):
            record["outdoor"] = room.PredefinedType == "EXTERNAL"
            detail["space"] = room.GlobalId
    return record


def solar_shutdown(panel, entry, trace):
    unique = _identified(panel.file)
    require(
        panel.file.schema == "IFC4"
        and entry.keys()
        == review_context(entry).keys()
        | {"group", "panels", "initiators", "groupConfirmed"}
        and entry["groupConfirmed"] is True,
        "confirm the reviewed system and complete device inventory",
    )
    panels, switches = entry["panels"], entry["initiators"]
    require(
        isinstance(panels, list)
        and isinstance(switches, list)
        and all(isinstance(x, str) for x in panels + switches)
        and len(set(panels + switches)) == len(panels) + len(switches)
        and panel.GlobalId in panels,
        "identify each panel and initiation device once",
    )
    (link,) = _groups(panel)
    group = link.RelatingGroup
    require(
        unique(group, link)
        and group.is_a() == "IfcGroup"
        and group.GlobalId == entry["group"]
        and group.IsGroupedBy == (link,)
        and link.is_a() == "IfcRelAssignsToGroup"
        and not group.HasAssignments
        and not group.IsDecomposedBy
        and not group.IsNestedBy
        and not group.Nests
        and not group.Decomposes,
        "resolve the direct shutdown group",
    )
    members = {obj.GlobalId: obj for obj in link.RelatedObjects}
    require(
        len(members) == len(link.RelatedObjects)
        and set(members) == set(panels + switches)
        and all(
            unique(obj)
            and _groups(obj) == [link]
            and not obj.IsTypedBy
            and not obj.IsDecomposedBy
            and not obj.Decomposes
            and not obj.Nests
            and all(
                child.is_a("IfcDistributionPort")
                for rel in obj.IsNestedBy
                for child in rel.RelatedObjects
            )
            for obj in members.values()
        ),
        "reconcile every device and group assignment",
    )
    for key in panels:
        obj = members[key]
        require(
            obj.is_a() == "IfcSolarDevice"
            and obj.PredefinedType == "SOLARPANEL"
            and (
                obj == panel or not occurrence_definitions(obj, "OregonSolarShutdown")
            ),
            "identify one system survey on a photovoltaic panel",
        )
    _local(panel, "OregonSolarShutdown", unique)
    details = {key: {} for key in switches}
    trace.update(group=group.GlobalId, panels=panels, initiators=details)
    return {
        "devices": [
            _initiator(members[key], entry["recordRef"], unique, details[key])
            for key in switches
        ]
    }
