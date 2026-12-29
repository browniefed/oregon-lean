"""Positive IFC4 evidence of elevator presence, without inferring service or geometry."""

import re


def _is(obj, kind):
    return callable(getattr(obj, "is_a", None)) and obj.is_a(kind)


def _designation(element):
    if not _is(element, "IfcTransportElement"):
        raise ValueError("identify an IfcTransportElement for each elevator")
    types = element.IsTypedBy
    if not types:
        if element.PredefinedType != "ELEVATOR":
            raise ValueError("verify an explicit ELEVATOR designation")
        return
    if len(types) != 1:
        raise ValueError("resolve multiple elevator type assignments")
    assigned = types[0].RelatingType
    if (
        not _is(assigned, "IfcTransportElementType")
        or assigned.PredefinedType != "ELEVATOR"
        or element.PredefinedType not in (None, "ELEVATOR")
    ):
        raise ValueError("resolve conflicting elevator designations")


def _parent(spatial):
    parents = spatial.Decomposes
    if len(parents) != 1 or spatial.Nests:
        raise ValueError("verify a unique spatial aggregation parent")
    # Spatial elements have no ContainedInStructure inverse in IFC4. Reject a
    # second path through an invalid containment relationship as well.
    if any(
        rel.is_a("IfcRelContainedInSpatialStructure")
        and spatial in (rel.RelatedElements or ())
        for rel in spatial.file.get_inverse(spatial)
    ):
        raise ValueError("resolve conflicting spatial containment")
    return parents[0].RelatingObject


def _container(element, building):
    relations = element.ContainedInStructure
    if len(relations) != 1 or element.Decomposes or element.Nests:
        raise ValueError("verify unique elevator containment")
    container = parent = relations[0].RelatingStructure
    if _is(parent, "IfcSpace"):
        parent = _parent(parent)
    if _is(parent, "IfcBuildingStorey"):
        parent = _parent(parent)
    if parent != building:
        raise ValueError("verify elevator containment in the reviewed building")
    return container


def evidence(building, entry, trace) -> bool:
    """Return True for confirmed elevator GUIDs or raise ValueError without updating trace.

    A review can establish presence from a subset of the building's elevators.
    Neither omitted nor empty lists establish absence.
    """
    if (
        not _is(building, "IfcBuilding")
        or building.file.schema != "IFC4"
        or not isinstance(trace, dict)
    ):
        raise ValueError("expected an IFC4 building and trace record")
    if not isinstance(entry, dict) or entry.get("elevatorsConfirmed") is not True:
        raise ValueError("confirm the reviewed elevators")
    ids = entry.get("elevators")
    if (
        not isinstance(ids, list)
        or not ids
        or not all(
            isinstance(g, str) and re.fullmatch(r"[0-3][\w$]{21}", g, re.ASCII)
            for g in ids
        )
        or len(set(ids)) != len(ids)
    ):
        raise ValueError("list distinct reviewed elevator GlobalIds")

    # A single by_guid lookup can hide duplicate identifiers in the model.
    selected = dict.fromkeys(ids)
    for obj in building.file.by_type("IfcRoot"):
        guid = obj.GlobalId
        if guid in selected:
            if selected[guid] is not None:
                raise ValueError("resolve duplicate elevator GlobalIds in the model")
            selected[guid] = obj

    verified = {}
    for guid, element in selected.items():
        _designation(element)
        container = _container(element, building)
        verified[guid] = {"step": element.id(), "container": container.GlobalId}
    trace["elevators"] = verified
    return True
