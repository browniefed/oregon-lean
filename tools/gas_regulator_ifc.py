"""Measure the vent discharge distances of a reviewed IFC4 LP-gas regulator.

One untyped PRESSUREREDUCING valve has its own OregonGasRegulator occurrence
record, read by the caller. A single exclusive GasRegulator group assigns the
valve, one untyped RIGIDSEGMENT pipe segment and every receptor. The segment
and each receptor have one rectangular Body in the project context.

The reviewer confirms that the segment body covers the complete point of vent
discharge, that the openings are all the windows and doors wholly below it and that
the hazards are all the exterior ignition sources, direct-vent appliance
openings and mechanical ventilation air intakes. The manifest names the
group, discharge, openings and hazards by GlobalId, sets surveyConfirmed and
gives distanceErrorUm as a combined absolute bound before integer rounding.
An empty list gives no reading for that category. No verdict is drawn, and
an unsupported or inconsistent survey gives no reading at all.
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


SURVEY_SET = "OregonGasRegulator"
SURVEY = {
    "group",
    "discharge",
    "openings",
    "hazards",
    "surveyConfirmed",
    "distanceErrorUm",
}
OPENINGS = {"IfcDoor": None, "IfcWindow": None}
# Exact classes only. None accepts any predefined type of that class.
HAZARDS = {
    "IfcAirTerminal": {"GRILLE", "LOUVRE"},
    "IfcBurner": None,
    "IfcCondenser": None,
    "IfcElectricAppliance": None,
    "IfcElectricDistributionBoard": None,
    "IfcElectricGenerator": None,
    "IfcElectricMotor": None,
    "IfcLightFixture": None,
    "IfcOutlet": None,
    "IfcSwitchingDevice": None,
    "IfcUnitaryEquipment": None,
}


def _receptor(obj, kinds):
    return (
        obj.is_a() in kinds
        and (kinds[obj.is_a()] is None or obj.PredefinedType in kinds[obj.is_a()])
        and _plain(obj)
        and not obj.IsDeclaredBy
    )


def _inventory(product, entry):
    unique = _identified(product.file)
    require(
        _component(product, "IfcValve", "PRESSUREREDUCING", unique),
        "identify one untyped IFC4 pressure reducing valve",
    )
    _local(product, SURVEY_SET, unique)
    pset = occurrence_set(product, SURVEY_SET, "IfcPropertySet")
    (definition,) = product.file.get_inverse(pset)
    require(
        _named(product, SURVEY_SET) == [pset]
        and definition.RelatingPropertyDefinition == pset
        and bool(pset.HasProperties),
        "supply one direct gas regulator occurrence survey",
    )
    (link,) = _groups(product)
    group = link.RelatingGroup
    require(
        unique(link, group)
        and link.is_a() == "IfcRelAssignsToGroup"
        and link.RelatedObjectsType in (None, "PRODUCT")
        and group.is_a() == "IfcGroup"
        and group.GlobalId == entry["group"]
        and group.ObjectType == "GasRegulator"
        and not group.IsTypedBy
        and not group.IsDeclaredBy
        and not group.Decomposes
        and not group.IsDecomposedBy
        and not group.Nests
        and not group.IsNestedBy
        and not group.HasAssignments
        and not _named(group, SURVEY_SET)
        and list(group.IsGroupedBy) == [link],
        "resolve one standalone gas regulator group with a single assignment",
    )
    members = {obj.GlobalId: obj for obj in link.RelatedObjects}
    ids = entry["openings"] + entry["hazards"]
    require(
        len(members) == len(link.RelatedObjects) == len(ids) + 2
        and members.keys() == {product.GlobalId, entry["discharge"], *ids}
        and unique(*members.values())
        and all(
            _groups(obj) == [link]
            and not obj.HasProjections
            and (obj == product or not _named(obj, SURVEY_SET))
            for obj in members.values()
        ),
        "match every exclusive group member to the reviewed regulator inventory",
    )
    discharge = members[entry["discharge"]]
    openings = [members[key] for key in entry["openings"]]
    hazards = [members[key] for key in entry["hazards"]]
    require(
        _component(discharge, "IfcPipeSegment", "RIGIDSEGMENT", unique)
        and all(_receptor(obj, OPENINGS) for obj in openings)
        and all(_receptor(obj, HAZARDS) for obj in hazards),
        "identify one untyped discharge segment and all untyped receptors",
    )
    return link, discharge, openings, hazards


def _survey(product, entry, trace):
    require(
        product.file.schema == "IFC4"
        and isinstance(entry, dict)
        and isinstance(trace, dict)
        and entry.keys() == review_context(entry).keys() | SURVEY
        and entry["surveyConfirmed"] is True
        and isinstance(entry["group"], str)
        and isinstance(entry["discharge"], str)
        and all(
            isinstance(entry[name], list)
            and all(isinstance(key, str) for key in entry[name])
            for name in ("openings", "hazards")
        )
        and type(entry["distanceErrorUm"]) is int
        and entry["distanceErrorUm"] >= 0,
        "confirm the regulator survey and supply a natural distance error",
    )
    link, discharge, openings, hazards = _inventory(product, entry)
    context, scale_mm, precision_mm = _project(product.file)
    boxes = {}

    def solid(obj):
        low, high, conversion = _box(obj, context, 1000 * scale_mm)
        slack = 2000 * precision_mm + conversion
        require(
            min(b - a for a, b in zip(low, high)) > 2 * slack,
            "resolve indistinguishable box faces",
        )
        boxes[obj.GlobalId] = [list(map(str, corner)) for corner in (low, high)]
        return tuple(zip(low, high)), slack

    source, source_slack = solid(discharge)

    def nearest(receptors, axes):
        """The least squared gap, its receptor and a bound covering them all."""
        best = None
        allowance = 0
        for obj in receptors:
            sides, slack = solid(obj)
            allowance = max(allowance, slack)
            if axes == 2:
                # Only an opening wholly and unambiguously below the discharge
                # is measured in plan. Anything else is an inconsistent review.
                require(
                    sides[2][1] + slack + source_slack + entry["distanceErrorUm"]
                    < source[2][0],
                    "list only openings below the point of discharge",
                )
            square = sum(
                max(0, c - b, a - d) ** 2
                for (a, b), (c, d) in list(zip(source, sides))[:axes]
            )
            if best is None or square < best[0]:
                best = (square, obj.GlobalId)
        allowance += source_slack + entry["distanceErrorUm"]
        return _interval(best[0], allowance), best[1]

    result = {"hasBelow": bool(openings), "hasHazard": bool(hazards)}
    found = {}
    if openings:
        result["belowUm"], found["nearestOpening"] = nearest(openings, 2)
    if hazards:
        result["hazardUm"], found["nearestHazard"] = nearest(hazards, 3)
    trace.update(
        group=link.RelatingGroup.GlobalId,
        assignment=link.GlobalId,
        discharge=discharge.GlobalId,
        openings=[obj.GlobalId for obj in openings],
        hazards=[obj.GlobalId for obj in hazards],
        boxesUm=boxes,
        **found,
    )
    return result


def gas_regulator(product, entry, trace):
    """Return the nearest plan gap to openings and 3D gap to hazards in µm.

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
