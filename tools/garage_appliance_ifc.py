"""Measure a reviewed IFC4 garage appliance and its ignition source above the floor.

One untyped appliance, a USERDEFINED unitary equipment whose ``ObjectType``
is ``GasFurnace`` or a WATER boiler, has its own OregonGarageAppliance
occurrence record, whose ``RecordRef`` is the manifest ``recordRef``. The
caller reads the rest of that record.

A single exclusive GarageAppliance group assigns the appliance, one untyped
FLOOR or BASESLAB slab and one untyped USERDEFINED building element proxy
whose ``ObjectType`` is ``IgnitionSource``. Each of the three has one
rectangular Body in the project context.

The reviewer confirms that the slab's upper face is the garage floor under
the appliance, that the appliance body is its outer envelope and that the
proxy bounds the lowest source of ignition. The manifest names the group,
floor and ignition by GlobalId, sets surveyConfirmed and gives
positionErrorUm as a combined absolute bound on relative position on each axis.

The floor must cover the appliance plan, the proxy must lie inside the
appliance and both lower faces must clear the floor, including uncertainty. The
readings are the heights of the two lower faces above the floor in µm. No
verdict is drawn, and an unsupported or inconsistent survey gives no reading
at all.
"""

from math import ceil, floor

if __package__:
    from .building_ifc import named_values, require, review_context
    from .ductless_disconnect_ifc import _local
    from .exhaust_opening_ifc import _box
    from .inspection_cycle_ifc import _identified
    from .park_lot_ifc import _project
    from .solar_loop_ifc import _component, _groups, _named
else:
    from building_ifc import named_values, require, review_context
    from ductless_disconnect_ifc import _local
    from exhaust_opening_ifc import _box
    from inspection_cycle_ifc import _identified
    from park_lot_ifc import _project
    from solar_loop_ifc import _component, _groups, _named


SURVEY_SET = "OregonGarageAppliance"
SURVEY = {"group", "floor", "ignition", "surveyConfirmed", "positionErrorUm"}
FLOORS = ("FLOOR", "BASESLAB")


def _appliance(product, unique):
    return (
        _component(product, "IfcUnitaryEquipment", "USERDEFINED", unique)
        and product.ObjectType == "GasFurnace"
    ) or _component(product, "IfcBoiler", "WATER", unique)


def _record(product, ref, unique):
    """The appliance's one direct record, bound to the reviewed reference."""
    _local(product, SURVEY_SET, unique)
    (pset,) = _named(product, SURVEY_SET)
    (definition,) = product.file.get_inverse(pset)
    mark = named_values(pset.HasProperties)["RecordRef"]
    require(
        definition.RelatingPropertyDefinition == pset
        and mark.is_a() == "IfcPropertySingleValue"
        and mark.Unit is None
        and mark.NominalValue is not None
        and mark.NominalValue.is_a() == "IfcIdentifier"
        and mark.NominalValue.wrappedValue == ref,
        "match the garage appliance record to the reviewed one",
    )


def _inventory(product, entry, unique):
    (link,) = _groups(product)
    group = link.RelatingGroup
    require(
        unique(link, group)
        and link.is_a() == "IfcRelAssignsToGroup"
        and link.RelatedObjectsType in (None, "PRODUCT")
        and group.is_a() == "IfcGroup"
        and group.GlobalId == entry["group"]
        and group.ObjectType == "GarageAppliance"
        and not group.IsTypedBy
        and not group.IsDeclaredBy
        and not group.Decomposes
        and not group.IsDecomposedBy
        and not group.Nests
        and not group.IsNestedBy
        and not group.HasAssignments
        and not _named(group, SURVEY_SET)
        and list(group.IsGroupedBy) == [link],
        "resolve one standalone garage appliance group with a single assignment",
    )
    members = {obj.GlobalId: obj for obj in link.RelatedObjects}
    require(
        len(members) == len(link.RelatedObjects) == 3
        and members.keys() == {product.GlobalId, entry["floor"], entry["ignition"]}
        and unique(*members.values())
        and all(
            _groups(obj) == [link]
            and not obj.HasProjections
            and (obj == product or not _named(obj, SURVEY_SET))
            for obj in members.values()
        ),
        "match every exclusive group member to the reviewed appliance inventory",
    )
    slab, source = members[entry["floor"]], members[entry["ignition"]]
    require(
        any(_component(slab, "IfcSlab", kind, unique) for kind in FLOORS)
        and _component(source, "IfcBuildingElementProxy", "USERDEFINED", unique)
        and source.ObjectType == "IgnitionSource",
        "identify one untyped floor slab and one untyped ignition source proxy",
    )
    return link, slab, source


def _height(gap, allowance):
    """Enclose a non-negative exact height plus or minus allowance in µm."""
    value = floor(gap)
    return {"value": value, "error": ceil(allowance + gap - value)}


def _survey(product, entry, trace):
    require(
        product.file.schema == "IFC4"
        and isinstance(entry, dict)
        and isinstance(trace, dict)
        and entry.keys() == review_context(entry).keys() | SURVEY
        and entry["surveyConfirmed"] is True
        and all(isinstance(entry[name], str) for name in ("group", "floor", "ignition"))
        and type(entry["positionErrorUm"]) is int
        and entry["positionErrorUm"] >= 0,
        "confirm the garage appliance survey and supply a natural position error",
    )
    unique = _identified(product.file)
    require(
        _appliance(product, unique),
        "identify one untyped IFC4 gas furnace or water boiler",
    )
    _record(product, entry["recordRef"], unique)
    link, slab, source = _inventory(product, entry, unique)
    context, scale_mm, precision_mm = _project(product.file)
    boxes = {}

    def bounds(obj):
        low, high, conversion = _box(obj, context, 1000 * scale_mm)
        slack = 2000 * precision_mm + conversion
        require(
            min(b - a for a, b in zip(low, high)) > 2 * slack,
            "resolve indistinguishable box faces",
        )
        boxes[obj.GlobalId] = [list(map(str, corner)) for corner in (low, high)]
        return tuple(zip(low, high)), slack

    unit, unit_slack = bounds(product)
    ground, ground_slack = bounds(slab)
    spark, spark_slack = bounds(source)
    top = ground[2][1]
    error = entry["positionErrorUm"]
    unit_error = unit_slack + ground_slack + error
    spark_error = spark_slack + ground_slack + error

    def contains(outer, inner, allowance):
        return all(
            c + allowance < a and b + allowance < d
            for (a, b), (c, d) in zip(inner, outer)
        )

    require(
        contains(ground[:2], unit[:2], unit_error),
        "cover the whole appliance plan with the garage floor",
    )
    require(
        contains(unit, spark, unit_slack + spark_slack + error),
        "place the ignition source inside the appliance",
    )
    require(
        unit[2][0] > top + unit_error and spark[2][0] > top + spark_error,
        "resolve the appliance and ignition source above the floor",
    )
    result = {
        "applianceUm": _height(unit[2][0] - top, unit_error),
        "ignitionUm": _height(spark[2][0] - top, spark_error),
    }
    trace.update(
        group=link.RelatingGroup.GlobalId,
        assignment=link.GlobalId,
        floor=slab.GlobalId,
        ignition=source.GlobalId,
        boxesUm=boxes,
    )
    return result


def garage_appliance(product, entry, trace):
    """Return the appliance and ignition source heights above the floor in µm.

    A survey that cannot be measured gives no reading and leaves the trace
    untouched, so nothing partial can reach a decision.
    """
    try:
        return _survey(product, entry, trace)
    except (
        AttributeError,
        IndexError,
        KeyError,
        TypeError,
        ValueError,
        RuntimeError,
        ArithmeticError,
    ):
        return {}
