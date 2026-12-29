"""Read one IFC4 elevator and the reviewed components of its Phase I recall circuit.

Evidence for Oregon BCD Table 2-L p3 2.27.3.2.8(b) to (e). No verdict is drawn
here.

The elevator is assigned, with every reviewed component of its recall
installation, to exactly one IfcGroup whose ObjectType is ``LiftRecallCircuit``.
The manifest entry carries the review context plus exactly ``group``,
``componentsConfirmed`` and ``components``. ``components`` gives the GlobalId and
reviewed role of every other member of that group. The list is reconciled with
the group, so an omission or an unlisted member is rejected rather than read as
absence.

A role is a review finding that the model can only bound: the IFC class and
PredefinedType must be the ones the role allows. ``interfacePanel`` and
``interfaceRelay`` record equipment reviewed as a necessary direct interface, and
are kept apart from ``panel`` and ``relay``. Each component's location comes only
from its single direct containment in a designated IfcSpace. No name,
description or property is read.

IFC4 has no relay item in IfcSwitchingDeviceTypeEnum, so a relay is an
IfcSwitchingDevice with PredefinedType USERDEFINED and ObjectType ``Relay``.
"""

import re
from collections import Counter

if __package__:
    from .building_ifc import require, review_context
    from .lift_recall_ifc import SPACE_KINDS as LIFT_SPACE_KINDS
else:
    from building_ifc import require, review_context
    from lift_recall_ifc import SPACE_KINDS as LIFT_SPACE_KINDS


SURVEY = {"group", "componentsConfirmed", "components"}
CIRCUIT = "LiftRecallCircuit"
ASSIGNMENT = "IfcRelAssignsToGroup"
CONTAINMENT = "IfcRelContainedInSpatialStructure"
# Control rooms and control spaces stay distinct kinds, as do machine rooms and
# machinery spaces.
SPACE_KINDS = {**LIFT_SPACE_KINDS, "OtherSpace": "other"}

# (IFC class, PredefinedType, ObjectType required when USERDEFINED)
SMOKE = ("IfcSensor", "SMOKESENSOR", None)
HEAT = ("IfcSensor", "HEATSENSOR", None)
CONTROLLER = ("IfcController", "PROGRAMMABLE", None)
RELAY = ("IfcSwitchingDevice", "USERDEFINED", "Relay")
CABLE = ("IfcCableSegment", "CABLESEGMENT", None)
ROLES = {
    "detector": (SMOKE, HEAT),
    "panel": (CONTROLLER,),
    "interfacePanel": (CONTROLLER,),
    "controlUnit": (CONTROLLER,),
    "separateUnit": (CONTROLLER,),
    "annunciator": (CONTROLLER,),
    "relay": (RELAY,),
    "interfaceRelay": (RELAY,),
    "wiring": (CABLE,),
}
DETECTOR_SPACES = {"machineRoom", "hoistway"}
RESTRICTED_ROLES = {
    "panel",
    "controlUnit",
    "separateUnit",
    "annunciator",
    "relay",
    "wiring",
}
RESTRICTED_SPACES = {"machineRoom", "controlSpace"}


def _classified(obj, kinds):
    """Whether the object, and any type assigned to it, is one of the kinds."""
    key = (
        obj.is_a(),
        obj.PredefinedType,
        obj.ObjectType if obj.PredefinedType == "USERDEFINED" else None,
    )
    if key not in kinds:
        return False
    for link in obj.IsTypedBy:
        kind = link.RelatingType
        if not (
            len(obj.IsTypedBy) == 1
            and link.is_a() == "IfcRelDefinesByType"
            and kind.is_a() == key[0] + "Type"
            and kind.PredefinedType == key[1]
            and (key[2] is None or kind.ElementType == key[2])
        ):
            return False
    return True


def _flat(obj):
    """Whether the object neither is, nor has, a part or nested component."""
    return not (obj.Decomposes or obj.IsDecomposedBy or obj.Nests or obj.IsNestedBy)


def _circuits(obj):
    return [
        link
        for link in obj.HasAssignments
        if link.is_a(ASSIGNMENT) and link.RelatingGroup.ObjectType == CIRCUIT
    ]


def _space_kind(obj, unique):
    """Kind of the one designated space that directly contains the component."""
    require(
        len(obj.ContainedInStructure) == 1 and not obj.ReferencedInStructures,
        "contain each component directly in exactly one space",
    )
    (link,) = obj.ContainedInStructure
    space = link.RelatingStructure
    require(
        unique(link, space)
        and link.is_a() == CONTAINMENT
        and link.RelatedElements.count(obj) == 1
        and space.is_a() == "IfcSpace"
        and space.PredefinedType == "USERDEFINED"
        and space.CompositionType == "ELEMENT"
        and space.ObjectType in SPACE_KINDS
        and not space.IsTypedBy
        and not space.IsDecomposedBy
        and not space.IsNestedBy
        and not space.Nests,
        "resolve the space designation and containment of each component",
    )
    return space.GlobalId, SPACE_KINDS[space.ObjectType]


def recall_control(obj, entry, trace):
    """Locate each reviewed component of the elevator's recall circuit."""
    try:
        require(
            isinstance(entry, dict)
            and set(entry) - review_context(entry).keys() == SURVEY
            and entry["componentsConfirmed"] is True
            and isinstance(entry["group"], str),
            "confirm the recall circuit and its component inventory",
        )
        listed = entry["components"]
        require(
            isinstance(listed, list)
            and all(
                isinstance(item, dict)
                and set(item) == {"id", "role"}
                and isinstance(item["id"], str)
                and isinstance(item["role"], str)
                and item["role"] in ROLES
                for item in listed
            ),
            "give only the identifier and a supported role of each component",
        )
        roles = {item["id"]: item["role"] for item in listed}
        require(
            len(roles) == len(listed) and obj.GlobalId not in roles,
            "list each component once and the elevator not at all",
        )
        require(
            "detector" in roles.values(),
            "list at least one recall initiating detector",
        )
        model = obj.file
        require(model.schema == "IFC4", "supply an IFC4 model")
        counts = Counter(root.GlobalId for root in model.by_type("IfcRoot"))

        def unique(*objects):
            return all(
                isinstance(item.GlobalId, str)
                and re.fullmatch(r"[0-3][0-9A-Za-z_$]{21}", item.GlobalId)
                and counts[item.GlobalId] == 1
                for item in objects
            )

        require(
            unique(obj)
            and _classified(obj, {("IfcTransportElement", "ELEVATOR", None)})
            and _flat(obj),
            "resolve the elevator classification and any parts or nesting",
        )
        circuits = _circuits(obj)
        require(len(circuits) == 1, "assign the elevator to exactly one recall circuit")
        (link,) = circuits
        group = link.RelatingGroup
        require(
            unique(link, group)
            and link.is_a() == ASSIGNMENT
            and group.is_a() == "IfcGroup"
            and group.GlobalId == entry["group"]
            and len(group.IsGroupedBy) == 1
            and _flat(group)
            and not any(item.is_a(ASSIGNMENT) for item in group.HasAssignments),
            "resolve the reviewed recall circuit group, its assignment and any nesting",
        )
        members = list(link.RelatedObjects)
        require(
            len({member.id() for member in members}) == len(members)
            and all(unique(member) for member in members)
            and {member.GlobalId for member in members} == {obj.GlobalId, *roles},
            "reconcile every member of the recall circuit with the reviewed components",
        )
        located = {}
        for member in members:
            if member == obj:
                continue
            require(
                _circuits(member) == circuits,
                "assign each component to this recall circuit only",
            )
            require(
                _classified(member, ROLES[roles[member.GlobalId]]),
                "resolve a component whose classification does not support its role",
            )
            require(_flat(member), "list each component directly instead of nesting it")
            located[member.GlobalId] = _space_kind(member, unique)
        components = [
            {
                "id": item["id"],
                "role": item["role"],
                "space": located[item["id"]][0],
                "spaceKind": located[item["id"]][1],
            }
            for item in listed
        ]
        trace.update(elevator=obj.GlobalId, group=group.GlobalId, components=components)
        present = set(roles.values())
        return {
            "devicesConfined": all(
                item["spaceKind"] in DETECTOR_SPACES
                for item in components
                if item["role"] == "detector"
            ),
            "controlUnitPresent": bool(present & {"controlUnit", "separateUnit"}),
            "separateUnitPresent": "separateUnit" in present,
            "annunciatorPresent": "annunciator" in present,
            "restrictedEquipment": any(
                item["role"] in RESTRICTED_ROLES
                and item["spaceKind"] in RESTRICTED_SPACES
                for item in components
            ),
        }
    except (
        AttributeError,
        TypeError,
        IndexError,
        KeyError,
        RuntimeError,
    ) as exc:
        raise ValueError("invalid IFC lift recall control survey") from exc
