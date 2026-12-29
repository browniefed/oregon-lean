"""Measure whether a reviewed IFC4 gas pipe lies under a building or slab.

One untyped RIGIDSEGMENT pipe segment has its own OregonGasPipe occurrence
record, whose ``RecordRef`` is the manifest ``recordRef``. The caller reads
the rest of that record. The segment has one direct material association to
a single IfcMaterial whose ``Category`` is exactly ``plastic``, ``steel`` or
``other`` and equals the reviewed ``materialClass``.

A single exclusive GasPipe group assigns the segment and every footprint,
at least one. Each footprint is an untyped BASESLAB or FLOOR slab. The
segment and each footprint have one rectangular Body in the project context.

The reviewer confirms that the footprints together are the full plan of the
relevant building or slab, that the segment is below them and that its
body is the outer envelope of a straight horizontal pipe over the entire
run, so that the body's plan is exact. The manifest names the group and the
footprints by GlobalId, states materialClass, sets surveyConfirmed and gives
positionErrorUm as a combined absolute bound on relative position on each axis.

The reading is the material class and whether the plans overlap with positive
area. The pipe must clear the underside of every slab. No verdict is drawn, and a
tangent, unresolved or inconsistent survey gives no reading at all.
"""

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


SURVEY_SET = "OregonGasPipe"
SURVEY = {
    "group",
    "footprints",
    "materialClass",
    "surveyConfirmed",
    "positionErrorUm",
}
MATERIALS = ("plastic", "steel", "other")
FOOTPRINTS = ("BASESLAB", "FLOOR")


def _record(product, ref, unique):
    """The segment's one direct pipe record, bound to the reviewed reference."""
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
        "match the gas pipe record to the reviewed one",
    )


def _material(product, reviewed, unique):
    """The segment's only material association and its reviewed class."""
    (link,) = [
        rel for rel in product.HasAssociations if rel.is_a("IfcRelAssociatesMaterial")
    ]
    material = link.RelatingMaterial
    require(
        unique(link)
        and link.is_a() == "IfcRelAssociatesMaterial"
        and link.RelatedObjects == (product,)
        and material.is_a() == "IfcMaterial"
        and not material.IsRelatedWith
        and not material.RelatesTo
        and type(material.Category) is str
        and material.Category in MATERIALS
        and material.Category == reviewed,
        "match one direct pipe material category to the reviewed class",
    )
    return link, material.Category


def _inventory(product, entry, unique):
    (link,) = _groups(product)
    group = link.RelatingGroup
    require(
        unique(link, group)
        and link.is_a() == "IfcRelAssignsToGroup"
        and link.RelatedObjectsType in (None, "PRODUCT")
        and group.is_a() == "IfcGroup"
        and group.GlobalId == entry["group"]
        and group.ObjectType == "GasPipe"
        and not group.IsTypedBy
        and not group.IsDeclaredBy
        and not group.Decomposes
        and not group.IsDecomposedBy
        and not group.Nests
        and not group.IsNestedBy
        and not group.HasAssignments
        and not _named(group, SURVEY_SET)
        and list(group.IsGroupedBy) == [link],
        "resolve one standalone gas pipe group with a single assignment",
    )
    members = {obj.GlobalId: obj for obj in link.RelatedObjects}
    ids = entry["footprints"]
    require(
        len(ids) >= 1
        and len(members) == len(link.RelatedObjects) == len(ids) + 1
        and members.keys() == {product.GlobalId, *ids}
        and unique(*members.values())
        and all(
            _groups(obj) == [link]
            and not obj.HasProjections
            and (obj == product or not _named(obj, SURVEY_SET))
            for obj in members.values()
        ),
        "match every exclusive group member to the reviewed footprint inventory",
    )
    slabs = [members[key] for key in ids]
    require(
        all(
            any(_component(obj, "IfcSlab", kind, unique) for kind in FOOTPRINTS)
            for obj in slabs
        ),
        "identify every footprint as an untyped base or floor slab",
    )
    return link, slabs


def _survey(product, entry, trace):
    require(
        product.file.schema == "IFC4"
        and isinstance(entry, dict)
        and isinstance(trace, dict)
        and entry.keys() == review_context(entry).keys() | SURVEY
        and entry["surveyConfirmed"] is True
        and isinstance(entry["group"], str)
        and isinstance(entry["footprints"], list)
        and all(isinstance(key, str) for key in entry["footprints"])
        and type(entry["materialClass"]) is str
        and entry["materialClass"] in MATERIALS
        and type(entry["positionErrorUm"]) is int
        and entry["positionErrorUm"] >= 0,
        "confirm the gas pipe survey and supply a natural position error",
    )
    unique = _identified(product.file)
    require(
        _component(product, "IfcPipeSegment", "RIGIDSEGMENT", unique),
        "identify one untyped IFC4 rigid pipe segment",
    )
    _record(product, entry["recordRef"], unique)
    association, category = _material(product, entry["materialClass"], unique)
    link, slabs = _inventory(product, entry, unique)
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

    pipe, pipe_slack = bounds(product)
    width, length = sorted(b - a for a, b in pipe[:2])
    require(
        width == pipe[2][1] - pipe[2][0] and length > width + 2 * pipe_slack,
        "use a straight horizontal run with a square outer envelope",
    )
    over = []
    for slab in slabs:
        sides, slack = bounds(slab)
        error = pipe_slack + slack + entry["positionErrorUm"]
        require(
            pipe[2][1] + error < sides[2][0],
            "verify the entire pipe envelope is below every footprint",
        )
        # On each plan axis the least margin by which each interval starts
        # before the other ends. Both positive means the interiors meet.
        margins = [min(b - c, d - a) for (a, b), (c, d) in zip(pipe[:2], sides[:2])]
        if all(margin > error for margin in margins):
            over.append(slab.GlobalId)
        else:
            # Tangency is a zero margin, so it is never resolved either way.
            require(
                any(margin < -error for margin in margins),
                "resolve the pipe plan against every footprint",
            )
    trace.update(
        group=link.RelatingGroup.GlobalId,
        assignment=link.GlobalId,
        footprints=[obj.GlobalId for obj in slabs],
        materialAssociation=association.GlobalId,
        boxesUm=boxes,
        overFootprints=over,
    )
    return {"pipeMaterial": category, "underFootprint": bool(over)}


def gas_pipe(product, entry, trace):
    """Return the pipe's material class and whether its plan is under a footprint.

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
