"""Read one IFC4 lift room, its reviewed equipment inventory and its door signs.

The manifest entry carries the review context plus exactly ``equipment``,
``equipmentConfirmed``, ``doors``, ``doorsConfirmed`` and ``signsConfirmed``.
``equipment`` lists ``{"id": GlobalId, "role": role}`` for every IfcElement the
space directly contains, and ``doors`` lists the GlobalId of every access door.
Both are reconciled with the model, so an omission is rejected rather than read
as absence. ``signsConfirmed`` attests that every installed exterior room sign is
modelled as a ``LiftRoomSign`` annotation assigned to its door. Roles and signs
come only from those classifications. No name, description or sign text is read.
"""

import re
from collections import Counter

if __package__:
    from .building_ifc import require, review_context
else:
    from building_ifc import require, review_context


SURVEY = {
    "equipment",
    "equipmentConfirmed",
    "doors",
    "doorsConfirmed",
    "signsConfirmed",
}
ROOM_KINDS = {
    "MachineRoom": "machineRoom",
    "MachinerySpace": "machinerySpace",
    "ControlSpace": "controlSpace",
    "ControlRoom": "controlRoom",
}
# A security role is permitted only where the reviewer names it as an interface
# or relay whose sole function is elevator control. Any other security is not.
PERMITTED_SECURITY = {
    "exclusiveElevatorSecurityInterface",
    "exclusiveElevatorSecurityRelay",
}
ROLES = {"elevator", "unrelated", "security"} | PERMITTED_SECURITY
SIGN = "LiftRoomSign"
DOORLESS = ("IfcOpeningElement", "IfcVirtualElement")


def _inventory(space, roles, unique):
    """Every directly contained element, reconciled with the reviewed roles."""
    require(
        not space.ReferencesElements,
        "contain each element directly instead of referencing it into the room",
    )
    found = []
    for link in space.ContainsElements:
        require(
            unique(link)
            and link.is_a() == "IfcRelContainedInSpatialStructure"
            and link.RelatingStructure == space,
            "resolve the room containment",
        )
        for obj in link.RelatedElements:
            if obj.is_a("IfcAnnotation"):
                continue
            require(
                unique(obj)
                and obj.is_a("IfcElement")
                and not any(obj.is_a(kind) for kind in DOORLESS)
                and link.RelatedElements.count(obj) == 1
                and len(obj.ContainedInStructure) == 1
                and not obj.ReferencedInStructures
                and not obj.Decomposes
                and not obj.Nests
                and not obj.IsNestedBy
                and not obj.IsDecomposedBy,
                "resolve each directly contained element and its single containment",
            )
            found.append(obj.GlobalId)
    require(
        len(found) == len(roles) and set(found) == set(roles),
        "reconcile every directly contained element with the reviewed inventory",
    )


def _access(space, listed, unique):
    """Every door bounding the room, reconciled with the reviewed access doors."""
    doors = []
    for boundary in space.BoundedBy:
        element = boundary.RelatedBuildingElement
        require(
            unique(boundary)
            and boundary.is_a("IfcRelSpaceBoundary")
            and boundary.RelatingSpace == space
            and boundary.PhysicalOrVirtualBoundary == "PHYSICAL"
            and element is not None
            and not any(element.is_a(kind) for kind in DOORLESS),
            "resolve a virtual, unfilled or doorless room boundary",
        )
        if element.is_a("IfcDoor"):
            require(unique(element), "resolve each access door")
            doors.append(element)
    ids = [door.GlobalId for door in doors]
    require(
        len(ids) == len(listed) and set(ids) == set(listed),
        "reconcile one space boundary per access door with the reviewed doors",
    )
    return doors


def _signs(door, space, unique):
    """Room signs assigned to this door, each located outside the room."""
    signs = []
    for link in door.ReferencedBy:
        for sign in link.RelatedObjects:
            if not (sign.is_a("IfcAnnotation") and sign.ObjectType == SIGN):
                continue
            (containment,) = sign.ContainedInStructure
            require(
                unique(link, sign, containment)
                and link.is_a() == "IfcRelAssignsToProduct"
                and link.RelatedObjects.count(sign) == 1
                and len(sign.HasAssignments) == 1
                and containment.is_a() == "IfcRelContainedInSpatialStructure"
                and containment.RelatedElements.count(sign) == 1
                and containment.RelatingStructure != space
                and not any(
                    ref.is_a("IfcRelReferencedInSpatialStructure")
                    for ref in sign.file.get_inverse(sign)
                ),
                "resolve each room sign, its single door and its exterior location",
            )
            signs.append(sign.GlobalId)
    return signs


def lift_room(obj, entry, trace):
    """Classify the room, its reviewed equipment roles and its door signs."""
    try:
        require(
            isinstance(entry, dict)
            and set(entry) - review_context(entry).keys() == SURVEY
            and entry["equipmentConfirmed"] is True
            and entry["doorsConfirmed"] is True
            and entry["signsConfirmed"] is True,
            "confirm the equipment inventory, access doors and sign survey",
        )
        manifest = entry["equipment"]
        require(
            isinstance(manifest, list)
            and manifest
            and all(
                isinstance(item, dict)
                and set(item) == {"id", "role"}
                and isinstance(item["id"], str)
                and isinstance(item["role"], str)
                and item["role"] in ROLES
                for item in manifest
            ),
            "list the id and reviewed role of every directly contained element",
        )
        roles = {item["id"]: item["role"] for item in manifest}
        listed = entry["doors"]
        require(
            len(roles) == len(manifest)
            and isinstance(listed, list)
            and listed
            and all(isinstance(door, str) for door in listed)
            and len(set(listed)) == len(listed),
            "list each contained element and each access door once",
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
            and obj.ObjectType in ROOM_KINDS
            and not obj.IsTypedBy
            and not obj.IsDecomposedBy
            and not obj.IsNestedBy
            and not obj.Nests,
            "resolve the room designation and any competing space assignments",
        )
        _inventory(obj, roles, unique)
        doors = _access(obj, listed, unique)
        # A sign assigned to no door, or to several, leaves the survey unresolved.
        for sign in model.by_type("IfcAnnotation"):
            if sign.ObjectType == SIGN:
                (link,) = sign.HasAssignments
                require(
                    link.is_a() == "IfcRelAssignsToProduct"
                    and link.RelatingProduct is not None
                    and link.RelatingProduct.is_a("IfcDoor"),
                    "assign each room sign to one door",
                )
        signs = {door.GlobalId: _signs(door, obj, unique) for door in doors}
        kind = ROOM_KINDS[obj.ObjectType]
        trace.update(
            room=obj.GlobalId,
            roomKind=kind,
            equipment=[dict(item) for item in manifest],
            doors=[{"id": door, "signs": found} for door, found in signs.items()],
        )
        return {
            "roomKind": kind,
            "unrelatedPresent": "unrelated" in roles.values(),
            "prohibitedSecurityPresent": "security" in roles.values(),
            "allDoorsSigned": all(signs.values()),
        }
    except (
        AttributeError,
        TypeError,
        IndexError,
        KeyError,
        RuntimeError,
    ) as exc:
        raise ValueError("invalid IFC lift room survey") from exc
