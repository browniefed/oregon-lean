"""Read one IFC4 lift space and its reviewed fire detection and sprinkler inventory.

Evidence for Oregon BCD Table 2-L 2.27.3.2.1 and 2.27.3.2.8(a). No verdict is
drawn here.

The manifest entry carries the review context plus exactly ``devicesConfirmed``,
``devices`` and ``recall``. ``devices`` lists the GlobalId of every IfcSensor and
IfcFireSuppressionTerminal the space directly contains, and ``recall`` lists the
subset of those sensors confirmed to initiate Phase I elevator recall. Both are
reconciled with the model, so an omission is rejected rather than read as
absence. Either list may be empty. Device kinds come only from the IFC class and
PredefinedType. No name, description, property or system assignment is read.
"""

import re
from collections import Counter

if __package__:
    from .building_ifc import require, review_context
else:
    from building_ifc import require, review_context


SURVEY = {"devicesConfirmed", "devices", "recall"}
SPACE_KINDS = {
    "LiftLobby": "lobby",
    "MachineRoom": "machineRoom",
    "MachinerySpace": "machinerySpace",
    "ControlSpace": "controlSpace",
    "ControlRoom": "controlRoom",
    "LiftHoistway": "hoistway",
}
DEVICE_KINDS = {
    ("IfcSensor", "SMOKESENSOR"): "smoke",
    ("IfcSensor", "HEATSENSOR"): "heat",
    ("IfcFireSuppressionTerminal", "SPRINKLER"): "sprinkler",
}
DEVICE_CLASSES = ("IfcSensor", "IfcFireSuppressionTerminal")
CONTAINMENT = "IfcRelContainedInSpatialStructure"


def _is_device(obj):
    return any(obj.is_a(kind) for kind in DEVICE_CLASSES)


def _kind(device):
    """The supported kind, agreeing with the device type where one is assigned."""
    key = (device.is_a(), device.PredefinedType)
    require(key in DEVICE_KINDS, "resolve an unsupported sensor or suppression terminal")
    for link in device.IsTypedBy:
        kind = link.RelatingType
        require(
            len(device.IsTypedBy) == 1
            and link.is_a() == "IfcRelDefinesByType"
            and kind.is_a() == key[0] + "Type"
            and kind.PredefinedType == key[1],
            "resolve a device type that conflicts with the device classification",
        )
    return DEVICE_KINDS[key]


def _inventory(space, unique):
    """Kind of every sensor and suppression terminal the space directly contains."""
    found = {}
    for link in space.ContainsElements:
        require(
            unique(link) and link.is_a() == CONTAINMENT and link.RelatingStructure == space,
            "resolve the space containment",
        )
        for obj in link.RelatedElements:
            if not _is_device(obj):
                continue
            (containment,) = obj.ContainedInStructure
            require(
                unique(obj)
                and containment == link
                and link.RelatedElements.count(obj) == 1
                and obj.GlobalId not in found
                and not obj.ReferencedInStructures
                and not obj.Decomposes
                and not obj.Nests
                and not obj.IsNestedBy
                and not obj.IsDecomposedBy,
                "resolve each contained device and its single containment",
            )
            found[obj.GlobalId] = _kind(obj)
    return found


def _within(obj, space):
    """Whether the object or anything hosting it is located in the space."""
    seen = set()
    pending = [obj]
    while pending:
        item = pending.pop()
        if item.id() in seen:
            continue
        seen.add(item.id())
        if item == space or any(
            link.RelatingStructure == space
            for link in (
                *getattr(item, "ContainedInStructure", ()),
                *getattr(item, "ReferencedInStructures", ()),
            )
        ):
            return True
        pending.extend(
            link.RelatingObject
            for link in (*getattr(item, "Decomposes", ()), *getattr(item, "Nests", ()))
        )
    return False


def lift_recall(obj, entry, trace):
    """Classify the space and its confirmed recall detection and sprinklers."""
    try:
        require(
            isinstance(entry, dict)
            and set(entry) - review_context(entry).keys() == SURVEY
            and entry["devicesConfirmed"] is True,
            "confirm the detection and sprinkler inventory",
        )
        listed, recall = entry["devices"], entry["recall"]
        require(
            all(
                isinstance(ids, list)
                and all(isinstance(item, str) for item in ids)
                and len(set(ids)) == len(ids)
                for ids in (listed, recall)
            )
            and set(recall) <= set(listed),
            "list each contained device once and each recall sensor among them",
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
            and obj.is_a("IfcSpace")
            and obj.PredefinedType == "USERDEFINED"
            and obj.CompositionType == "ELEMENT"
            and obj.ObjectType in SPACE_KINDS
            and not obj.IsTypedBy
            and not obj.IsDecomposedBy
            and not obj.IsNestedBy
            and not obj.Nests,
            "resolve the space designation and any competing space assignments",
        )
        found = _inventory(obj, unique)
        # A device referenced into the space, or carried by a host located in it,
        # is in the space without being part of the reviewed inventory.
        for kind in DEVICE_CLASSES:
            for device in model.by_type(kind):
                require(
                    device.GlobalId in found or not _within(device, obj),
                    "contain each device directly instead of referencing or nesting it",
                )
        require(
            set(found) == set(listed),
            "reconcile every directly contained device with the reviewed inventory",
        )
        require(
            all(found[item] != "sprinkler" for item in recall),
            "list only sensors as recall initiating devices",
        )
        kind = SPACE_KINDS[obj.ObjectType]
        serving = {found[item] for item in recall}
        trace.update(
            space=obj.GlobalId,
            spaceKind=kind,
            devices=[{"id": item, "kind": found[item]} for item in listed],
            recall=list(recall),
        )
        return {
            "spaceKind": kind,
            "sprinklersPresent": "sprinkler" in found.values(),
            "smokePresent": "smoke" in serving,
            "otherAutomaticPresent": "heat" in serving,
        }
    except (
        AttributeError,
        TypeError,
        IndexError,
        KeyError,
        RuntimeError,
    ) as exc:
        raise ValueError("invalid IFC lift recall survey") from exc
