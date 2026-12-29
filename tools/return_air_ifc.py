"""Resolve the reviewed IFC4 dwelling units on each side of one return grille.

The grille is an untyped IfcAirTerminal GRILLE with its own OregonReturnAir
survey, read elsewhere. One ReturnSources IfcGroup holds, in a single direct
assignment, the grille and every space the return air is taken from. One
ReturnDestinations IfcGroup likewise holds the grille and every space that air
is discharged into. A space may take both roles. The manifest lists the spaces
of each role and confirms that both inventories are complete with
pathsConfirmed.

Every listed space is an untyped leaf IfcSpace ELEMENT held directly by exactly
one DwellingUnit IfcZone. Such a zone stands alone, has a single assignment and
holds only spaces of that kind. Only the distinct zones of each role are
returned. Whether the air may pass between them is decided elsewhere.
"""

import re

if __package__:
    from .building_ifc import require, review_context
    from .ductless_disconnect_ifc import _local
    from .exhaust_opening_ifc import _plain
    from .inspection_cycle_ifc import _identified
else:
    from building_ifc import require, review_context
    from ductless_disconnect_ifc import _local
    from exhaust_opening_ifc import _plain
    from inspection_cycle_ifc import _identified


SURVEY_SET = "OregonReturnAir"
ROLES = {"sources": "ReturnSources", "destinations": "ReturnDestinations"}
DWELLING = "DwellingUnit"
SURVEY = {"pathsConfirmed", *ROLES}
INVALID = (
    AttributeError,
    IndexError,
    KeyError,
    TypeError,
    RuntimeError,
    ArithmeticError,
)


def _folded(label):
    return isinstance(label, str) and re.sub(r"[\W_]", "", label).lower()


def _links(obj, label):
    """Every group assignment whose group label reads like the given one.

    A near miss in the label, or a group of another class, is kept here so
    that the exact checks reject it instead of overlooking it.
    """
    return [
        rel
        for rel in obj.HasAssignments
        if rel.is_a("IfcRelAssignsToGroup")
        and _folded(rel.RelatingGroup.ObjectType) == _folded(label)
    ]


def _assignment(group, kind, label, unique):
    """The single direct assignment of a standalone group, or None."""
    if (
        len(group.IsGroupedBy) != 1
        or group.is_a() != kind
        or group.ObjectType != label
        or group.HasAssignments
        or group.IsDecomposedBy
        or group.Decomposes
        or group.IsNestedBy
        or group.Nests
    ):
        return None
    (link,) = group.IsGroupedBy
    members = link.RelatedObjects
    if (
        not unique(group, link, *members)
        or link.is_a() != "IfcRelAssignsToGroup"
        or len({obj.id() for obj in members}) != len(members)
    ):
        return None
    return link


def _space(obj, unique):
    """One untyped leaf space that is neither a complex nor a part of one."""
    return (
        unique(obj)
        and obj.is_a() == "IfcSpace"
        and obj.CompositionType == "ELEMENT"
        and not obj.IsTypedBy
        and not obj.IsDecomposedBy
        and not obj.IsNestedBy
        and not obj.Nests
        and not any(rel.RelatingObject.is_a("IfcSpace") for rel in obj.Decomposes)
    )


def _unit(space, unique, known):
    """The one dwelling zone that directly and unambiguously holds a space."""
    links = _links(space, DWELLING)
    require(len(links) == 1, "place each space in exactly one dwelling unit zone")
    zone = links[0].RelatingGroup
    if zone.id() not in known:
        link = _assignment(zone, "IfcZone", DWELLING, unique)
        require(
            link is not None
            and all(
                _space(member, unique) and _links(member, DWELLING) == [link]
                for member in link.RelatedObjects
            ),
            "group plain spaces in one direct assignment of each dwelling unit zone",
        )
        known[zone.id()] = zone.GlobalId
    return known[zone.id()]


def _role(grille, label, ids, unique):
    """Match the listed spaces to the grille's one group of this role."""
    require(
        isinstance(ids, list)
        and ids
        and all(isinstance(key, str) for key in ids)
        and len(set(ids)) == len(ids),
        "list each source and destination space once",
    )
    links = _links(grille, label)
    require(len(links) == 1, "assign the grille to one group of each role")
    group = links[0].RelatingGroup
    link = _assignment(group, "IfcGroup", label, unique)
    require(link is not None, "hold each role in one direct group assignment")
    members = {obj.GlobalId: obj for obj in link.RelatedObjects}
    require(
        len(link.RelatedObjects) == len(ids) + 1
        and set(members) == {grille.GlobalId, *ids}
        and members[grille.GlobalId] == grille,
        "match the listed spaces to the group of each role",
    )
    spaces = [members[key] for key in ids]
    require(
        all(_space(space, unique) for space in spaces),
        "list untyped leaf spaces only",
    )
    return group, link, spaces


def _survey(grille, entry, trace):
    model = grille.file
    require(
        model.schema == "IFC4"
        and entry.keys() == review_context(entry).keys() | SURVEY
        and entry["pathsConfirmed"] is True,
        "confirm the complete return air paths without overrides",
    )
    unique = _identified(model)
    require(
        unique(grille)
        and grille.is_a() == "IfcAirTerminal"
        and grille.PredefinedType == "GRILLE"
        and _plain(grille),
        "identify a single untyped IFC4 return grille",
    )
    _local(grille, SURVEY_SET, unique)
    known, result, found, units = {}, {}, {}, {}
    for name, label in ROLES.items():
        group, link, spaces = _role(grille, label, entry[name], unique)
        for space in spaces:
            units[space.GlobalId] = _unit(space, unique, known)
        result[name[:-1] + "Units"] = sorted({units[s.GlobalId] for s in spaces})
        found[name[:-1] + "Group"] = group.GlobalId
        found[name[:-1] + "Assignment"] = link.GlobalId
    trace.update(found)
    trace["dwellingUnits"] = dict(sorted(units.items()))
    return result


def return_air(product, entry, trace):
    """Return the dwelling unit zones the grille draws from and discharges to."""
    try:
        return _survey(product, entry, trace)
    except INVALID as exc:
        raise ValueError("invalid IFC return air survey") from exc
