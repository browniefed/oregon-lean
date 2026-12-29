"""Reconcile one conduit bonding survey with its IFC4 group and bonding means."""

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
        and rel.RelatingGroup.ObjectType == "HazardBond"
    ]


def _method(obj, ref, unique, detail):
    require(
        obj.is_a() == "IfcCableCarrierFitting"
        and obj.PredefinedType == "USERDEFINED"
        and obj.ObjectType == "BondMethod"
        and not occurrence_definitions(obj, "OregonHazardBond"),
        "identify the bonding means",
    )
    _local(obj, "OregonBondMethod", unique)
    record, _ = inspection_record(
        obj,
        "OregonBondMethod",
        ref,
        {
            "Kind": "IfcLabel",
            "Tight": "IfcBoolean",
            "WrenchTight": "IfcBoolean",
            "Listed": "IfcBoolean",
        },
        detail,
    )
    # Do not infer the bonding means from an element name, material or type.
    require("kind" in record, "identify the kind of bonding means")
    return record


def hazard_bond(segment, entry, trace):
    unique = _identified(segment.file)
    require(
        segment.file.schema == "IFC4"
        and entry.keys()
        == review_context(entry).keys() | {"group", "methods", "groupConfirmed"}
        and entry["groupConfirmed"] is True,
        "confirm the reviewed bonding point and complete inventory of means",
    )
    methods = entry["methods"]
    require(
        isinstance(methods, list)
        and all(isinstance(x, str) for x in methods)
        and len(set(methods)) == len(methods)
        and segment.GlobalId not in methods,
        "identify each bonding means once",
    )
    (link,) = _groups(segment)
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
        "resolve the direct bonding group",
    )
    members = {obj.GlobalId: obj for obj in link.RelatedObjects}
    require(
        len(members) == len(link.RelatedObjects)
        and set(members) == {segment.GlobalId, *methods}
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
        "reconcile every bonding means and group assignment",
    )
    require(
        segment.is_a() == "IfcCableCarrierSegment"
        and segment.PredefinedType == "CONDUITSEGMENT"
        and not occurrence_definitions(segment, "OregonBondMethod"),
        "identify one bonding survey on a conduit segment",
    )
    _local(segment, "OregonHazardBond", unique)
    details = {key: {} for key in methods}
    trace.update(group=group.GlobalId, methods=details)
    return {
        "methods": [
            _method(members[key], entry["recordRef"], unique, details[key])
            for key in methods
        ]
    }
