"""Read the access doors or panels of one IFC4 residential lift room or hoistway.

The manifest entry carries the review context plus exactly ``accessConfirmed``
and ``access``. ``access`` lists the GlobalId of every door of a machine room, or
of every access panel of a hoistway, and may be empty only because the reviewer
confirmed it. It is reconciled with the physical space boundaries of the room,
so an omission is rejected rather than read as absence.

A hoistway door is read only through its classification. ``LiftAccessPanel``
is an access panel and ``LiftLandingDoor`` is a landing door, which is left out
of the inventory. Any other door bounding a hoistway is rejected. ``Lockable``
and ``InCeiling`` come only from the ``OregonHomeLiftAccess`` property set of
the door occurrence. No name, description, geometry or placement is read.
"""

import re
from collections import Counter

if __package__:
    from .building_ifc import require, review_context
else:
    from building_ifc import require, review_context


SURVEY = {"accessConfirmed", "access"}
ROOM_KINDS = {
    "HomeLiftMachineRoom": "machineRoom",
    "HomeLiftHoistway": "hoistway",
}
PANEL = "LiftAccessPanel"
LANDING = "LiftLandingDoor"
PSET = "OregonHomeLiftAccess"
FLAGS = {"machineRoom": "Lockable", "hoistway": "InCeiling"}
DOORLESS = ("IfcOpeningElement", "IfcVirtualElement")


def _label(text):
    return text.strip().casefold() if isinstance(text, str) else None


def _sets(door):
    """Every property set on this door that could be read as the access set."""
    found = []
    for link in door.IsDefinedBy:
        source = link.RelatingPropertyDefinition
        definitions = (
            source.wrappedValue
            if source.is_a("IfcPropertySetDefinitionSet")
            else (source,)
        )
        for definition in definitions:
            if _label(definition.Name) == PSET.casefold():
                found.append((link, definition))
    return found


def _flag(door, name, unique):
    """The single occurrence boolean recorded for this door alone."""
    require(
        not door.IsTypedBy and not door.IsDeclaredBy,
        "resolve door type overrides",
    )
    ((link, pset),) = _sets(door)
    model = door.file
    require(
        link.is_a() == "IfcRelDefinesByProperties"
        and link.RelatingPropertyDefinition == pset
        and link.RelatedObjects == (door,)
        and pset.is_a() == "IfcPropertySet"
        and pset.Name == PSET
        and unique(link, pset)
        and model.get_total_inverses(pset) == 1
        and len(pset.HasProperties) == 1,
        "assign one access property set with one property to this door alone",
    )
    (prop,) = pset.HasProperties
    require(
        prop.is_a() == "IfcPropertySingleValue"
        and prop.Name == name
        and model.get_total_inverses(prop) == 1
        and prop.Unit is None
        and prop.NominalValue is not None
        and prop.NominalValue.is_a() == "IfcBoolean"
        and type(prop.NominalValue.wrappedValue) is bool,
        "record the access property as a single IfcBoolean",
    )
    return prop.NominalValue.wrappedValue


def _doors(space, unique):
    """Every door physically bounding the room, one boundary each."""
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
            require(
                unique(element)
                and not element.Decomposes
                and not element.IsDecomposedBy
                and not element.Nests
                and not element.IsNestedBy,
                "resolve each bounding door",
            )
            doors.append(element)
    require(
        len({door.GlobalId for door in doors}) == len(doors),
        "bound the room once by each door",
    )
    return doors


def _classified(door):
    """The lift classification of a door, or None for an ordinary door."""
    label = _label(door.ObjectType)
    if label not in (PANEL.casefold(), LANDING.casefold()):
        return None
    require(
        door.ObjectType in (PANEL, LANDING) and door.PredefinedType == "USERDEFINED",
        "resolve the lift door classification",
    )
    return door.ObjectType


def home_lift(obj, entry, trace):
    """Classify the room and read its reviewed access doors or panels."""
    try:
        require(
            isinstance(entry, dict)
            and set(entry) - review_context(entry).keys() == SURVEY
            and entry["accessConfirmed"] is True,
            "confirm the access inventory",
        )
        listed = entry["access"]
        require(
            isinstance(listed, list)
            and all(isinstance(door, str) for door in listed)
            and len(set(listed)) == len(listed),
            "list each access door or panel once",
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
        # A classified lift door bounding no space could belong to this room.
        for door in model.by_type("IfcDoor"):
            require(
                _classified(door) is None or door.ProvidesBoundaries,
                "bound a space with each access panel and landing door",
            )
        kind = ROOM_KINDS[obj.ObjectType]
        access, landing = [], []
        for door in _doors(obj, unique):
            label = _classified(door)
            if kind == "machineRoom":
                require(label is None, "resolve a hoistway door on a machine room")
                access.append(door)
            elif label == PANEL:
                access.append(door)
            else:
                require(
                    label == LANDING and not _sets(door),
                    "classify every hoistway door as an access panel or landing door",
                )
                landing.append(door.GlobalId)
        ids = [door.GlobalId for door in access]
        require(
            len(ids) == len(listed) and set(ids) == set(listed),
            "reconcile the bounding doors or panels with the reviewed access",
        )
        flags = {door.GlobalId: _flag(door, FLAGS[kind], unique) for door in access}
        trace.update(
            room=obj.GlobalId,
            roomKind=kind,
            access=[
                {"id": door, FLAGS[kind][0].lower() + FLAGS[kind][1:]: flag}
                for door, flag in flags.items()
            ],
        )
        if kind == "machineRoom":
            # A mix of lockable and non-lockable doors needs a security
            # review. Neither the existence of a lock nor an unlocked
            # secondary door establishes whether the room can be secured.
            states = set(flags.values())
            return {
                "roomKind": kind,
                "hasDoor": bool(flags),
                "doorsLockable": None if len(states) > 1 else True in states,
            }
        trace.update(landingDoors=landing)
        return {
            "roomKind": kind,
            "panelsPresent": bool(flags),
            "ceilingPanel": any(flags.values()),
        }
    except (
        AttributeError,
        TypeError,
        IndexError,
        KeyError,
        RuntimeError,
    ) as exc:
        raise ValueError("invalid IFC home lift access survey") from exc
