"""Measure the horizontal clearance of a reviewed IFC4 photovoltaic system.

One untyped SOLARPANEL has its own OregonPvLocation occurrence record, read
by the caller. A single exclusive PvLocation group assigns the panel, one
USERDEFINED PvEnvelope proxy and zero or more untyped IfcUnitaryEquipment
occurrences. Each has one rectangular Body in the project context.

The reviewer confirms that the envelope covers the complete system including
attachments and that the equipment list contains exactly the serviceable
equipment on the same roof. The manifest names the group, envelope and
equipment by GlobalId, sets equipmentConfirmed and gives clearanceErrorUm
as a combined absolute bound before integer rounding. No verdict is drawn.
"""

if __package__:
    from .building_ifc import occurrence_set, require, review_context
    from .ductless_disconnect_ifc import _local
    from .exhaust_opening_ifc import _box, _plain
    from .inspection_cycle_ifc import _identified
    from .park_lot_ifc import _project
    from .solar_loop_ifc import _component, _groups, _named
    from .wiring_support_ifc import _interval
else:
    from building_ifc import occurrence_set, require, review_context
    from ductless_disconnect_ifc import _local
    from exhaust_opening_ifc import _box, _plain
    from inspection_cycle_ifc import _identified
    from park_lot_ifc import _project
    from solar_loop_ifc import _component, _groups, _named
    from wiring_support_ifc import _interval


SURVEY_SET = "OregonPvLocation"
SURVEY = {"group", "envelope", "equipment", "equipmentConfirmed", "clearanceErrorUm"}


def _inventory(product, entry):
    unique = _identified(product.file)
    require(
        _component(product, "IfcSolarDevice", "SOLARPANEL", unique),
        "identify one untyped IFC4 solar panel",
    )
    _local(product, SURVEY_SET, unique)
    pset = occurrence_set(product, SURVEY_SET, "IfcPropertySet")
    (definition,) = product.file.get_inverse(pset)
    require(
        _named(product, SURVEY_SET) == [pset]
        and definition.RelatingPropertyDefinition == pset
        and bool(pset.HasProperties),
        "supply one direct PV location occurrence survey",
    )
    (link,) = _groups(product)
    group = link.RelatingGroup
    require(
        unique(link, group)
        and link.is_a() == "IfcRelAssignsToGroup"
        and link.RelatedObjectsType in (None, "PRODUCT")
        and group.is_a() == "IfcGroup"
        and group.GlobalId == entry["group"]
        and group.ObjectType == "PvLocation"
        and not group.IsTypedBy
        and not group.IsDeclaredBy
        and not group.Decomposes
        and not group.IsDecomposedBy
        and not group.Nests
        and not group.IsNestedBy
        and not group.HasAssignments
        and not _named(group, SURVEY_SET)
        and list(group.IsGroupedBy) == [link],
        "resolve one standalone PV location group with a single assignment",
    )
    members = {obj.GlobalId: obj for obj in link.RelatedObjects}
    ids = entry["equipment"]
    require(
        len(members) == len(link.RelatedObjects) == len(ids) + 2
        and members.keys() == {product.GlobalId, entry["envelope"], *ids}
        and unique(*members.values())
        and all(
            _groups(obj) == [link]
            and not obj.HasProjections
            and (obj == product or not _named(obj, SURVEY_SET))
            for obj in members.values()
        ),
        "match every exclusive group member to the reviewed PV inventory",
    )
    envelope = members[entry["envelope"]]
    equipment = [members[key] for key in ids]
    require(
        _component(envelope, "IfcBuildingElementProxy", "USERDEFINED", unique)
        and envelope.ObjectType == "PvEnvelope"
        and all(
            unit.is_a() == "IfcUnitaryEquipment"
            and _plain(unit)
            and not unit.IsDeclaredBy
            for unit in equipment
        ),
        "identify one untyped PV envelope and all untyped unitary equipment",
    )
    return link, envelope, equipment


def _survey(product, entry, trace):
    require(
        product.file.schema == "IFC4"
        and isinstance(entry, dict)
        and isinstance(trace, dict)
        and entry.keys() == review_context(entry).keys() | SURVEY
        and entry["equipmentConfirmed"] is True
        and isinstance(entry["group"], str)
        and isinstance(entry["envelope"], str)
        and isinstance(entry["equipment"], list)
        and all(isinstance(key, str) for key in entry["equipment"])
        and type(entry["clearanceErrorUm"]) is int
        and entry["clearanceErrorUm"] >= 0,
        "confirm the PV inventory and supply a natural clearance error",
    )
    link, envelope, equipment = _inventory(product, entry)
    context, scale_mm, precision_mm = _project(product.file)
    boxes = {}

    def plan(obj):
        low, high, conversion = _box(obj, context, 1000 * scale_mm)
        slack = 2000 * precision_mm + conversion
        require(
            min(b - a for a, b in zip(low, high)) > 2 * slack,
            "resolve indistinguishable box faces",
        )
        boxes[obj.GlobalId] = [list(map(str, corner)) for corner in (low, high)]
        return tuple(zip(low[:2], high[:2]))

    footprint = plan(envelope)
    panel = plan(product)
    require(
        all(a <= c and d <= b for (a, b), (c, d) in zip(footprint, panel)),
        "include the entire solar panel in the system footprint",
    )

    def squared_gap(unit):
        return sum(
            max(0, c - b, a - d) ** 2 for (a, b), (c, d) in zip(footprint, plan(unit))
        )

    result = {"hasEquipment": bool(equipment)}
    if equipment:
        square = min(map(squared_gap, equipment))
        result["clearanceUm"] = _interval(square, entry["clearanceErrorUm"])
    trace.update(
        group=link.RelatingGroup.GlobalId,
        assignment=link.GlobalId,
        envelope=envelope.GlobalId,
        equipment=[unit.GlobalId for unit in equipment],
        boxesUm=boxes,
    )
    return result


def pv_location(product, entry, trace):
    """Return the equipment presence and, when present, minimum plan gap in µm."""
    try:
        return _survey(product, entry, trace)
    except (
        AttributeError,
        IndexError,
        KeyError,
        TypeError,
        RuntimeError,
        ArithmeticError,
    ) as exc:
        raise ValueError("invalid IFC PV location survey") from exc
