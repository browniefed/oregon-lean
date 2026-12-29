"""Measure the reviewed IFC4 makeup air duct of one individual exhaust fan.

The subject is one untyped IfcFan, USERDEFINED with ``ObjectType``
``IndividualExhaust``, that has its own OregonGasMakeup occurrence record,
whose ``RecordRef`` is the manifest ``recordRef``. The caller reads the rest
of that record.

A single exclusive standalone IfcGroup whose ``ObjectType`` is ``GasMakeup``
assigns exactly that fan and one untyped RIGIDSEGMENT IfcDuctSegment whose
``ObjectType`` is ``MakeupAir``. Neither needs ports. The duct carries no
OregonGasMakeup record and has one Body in the project context: a single
IfcExtrudedAreaSolid of a plain IfcCircleProfileDef, swept along its own
axis. Hollow profiles, mapped items, meshes, openings, projections, type
geometry and any shape, representation, solid or profile that something else
also refers to are refused. Placements must be local and cardinal.

The model must declare one SI length unit in metres or millimetres and one
identity 3D context with an explicit positive precision.

The reviewer confirms that the circle is the clear inside air channel of the
duct, not its outside or its insulation. The manifest names the group and the
duct by GlobalId, sets surveyConfirmed and gives dimensionErrorUm as an
absolute bound on the error of that diameter.

The reading is the diameter in µm taken from the profile radius alone. No
property, quantity or name on the duct is read, so a declared nominal size
cannot change it. The error adds the survey bound, the model precision at
both ends of the diameter and float conversion, rounded outward. No verdict
is drawn, and an unsupported or inconsistent survey gives no reading at all.
"""

from fractions import Fraction
from math import ceil, floor, isfinite, ulp

if __package__:
    from .building_ifc import named_values, require, review_context
    from .ductless_disconnect_ifc import _local
    from .exhaust_opening_ifc import _axis, _frame
    from .inspection_cycle_ifc import _identified
    from .park_lot_ifc import _project
    from .solar_loop_ifc import _component, _groups, _named
else:
    from building_ifc import named_values, require, review_context
    from ductless_disconnect_ifc import _local
    from exhaust_opening_ifc import _axis, _frame
    from inspection_cycle_ifc import _identified
    from park_lot_ifc import _project
    from solar_loop_ifc import _component, _groups, _named


SURVEY_SET = "OregonGasMakeup"
SURVEY = {"group", "duct", "surveyConfirmed", "dimensionErrorUm"}
SAFE = 2**53
UNSUPPORTED = "supply one exact circular Body extrusion in the project context"


def _record(product, ref, unique):
    """The fan's one direct record, bound to the reviewed reference."""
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
        "match the gas makeup record to the reviewed one",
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
        and group.ObjectType == "GasMakeup"
        and not group.IsTypedBy
        and not group.IsDeclaredBy
        and not group.Decomposes
        and not group.IsDecomposedBy
        and not group.Nests
        and not group.IsNestedBy
        and not group.HasAssignments
        and not _named(group, SURVEY_SET)
        and list(group.IsGroupedBy) == [link],
        "resolve one standalone gas makeup group with a single assignment",
    )
    members = {obj.GlobalId: obj for obj in link.RelatedObjects}
    require(
        len(members) == len(link.RelatedObjects) == 2
        and members.keys() == {product.GlobalId, entry["duct"]}
        and unique(*members.values())
        and all(
            _groups(obj) == [link]
            and not obj.HasProjections
            and (obj == product or not _named(obj, SURVEY_SET))
            for obj in members.values()
        ),
        "match both exclusive group members to the reviewed makeup inventory",
    )
    duct = members[entry["duct"]]
    require(
        _component(duct, "IfcDuctSegment", "RIGIDSEGMENT", unique)
        and duct.ObjectType == "MakeupAir",
        "identify one untyped rigid makeup air duct segment",
    )
    return link, duct


def _placed(duct, solid, scale):
    """Only rigid cardinal frames carry the circle, so its size survives."""
    frames = [] if solid.Position is None else [solid.Position]
    placement = duct.ObjectPlacement
    require(placement is not None, "place the makeup air duct")
    seen = set()
    while placement is not None:
        require(
            placement.is_a() == "IfcLocalPlacement" and placement.id() not in seen,
            "resolve unsupported or circular placement",
        )
        seen.add(placement.id())
        frames.append(placement.RelativePlacement)
        placement = placement.PlacementRelTo
    for frame in frames:
        _frame(frame, scale)


def _circle(duct, context, scale):
    """Exact radius in µm of the duct's sole unshared circular extrusion."""
    model = duct.file
    shape = duct.Representation
    (rep,) = shape.Representations
    (solid,) = rep.Items
    profile = solid.SweptArea
    require(
        shape.is_a() == "IfcProductDefinitionShape"
        and rep.is_a() == "IfcShapeRepresentation"
        and rep.ContextOfItems == context
        and rep.RepresentationIdentifier == "Body"
        and rep.RepresentationType == "SweptSolid"
        and solid.is_a() == "IfcExtrudedAreaSolid"
        and profile.is_a() == "IfcCircleProfileDef"
        and profile.ProfileType == "AREA"
        # One referrer each: the duct, its shape, its body and its solid.
        and all(
            model.get_total_inverses(part) == 1 for part in (shape, rep, solid, profile)
        ),
        UNSUPPORTED,
    )
    radius, depth = profile.Radius, solid.Depth
    require(
        all(type(n) is float and isfinite(n) and n > 0 for n in (radius, depth)),
        UNSUPPORTED,
    )
    require(
        _axis(solid.ExtrudedDirection)[:2] == (0, 0), "extrude along the solid axis"
    )
    if profile.Position is not None:
        centre = profile.Position.Location
        turn = profile.Position.RefDirection
        require(
            profile.Position.is_a() == "IfcAxis2Placement2D"
            and centre.is_a("IfcCartesianPoint")
            and len(centre.Coordinates) == 2
            and all(type(n) is float and isfinite(n) for n in centre.Coordinates)
            and (turn is None or bool(_axis(turn, 2))),
            UNSUPPORTED,
        )
    _placed(duct, solid, scale)
    return Fraction(str(radius)) * scale, Fraction(ulp(radius)) * scale


def _survey(product, entry, trace):
    require(
        product.file.schema == "IFC4"
        and isinstance(entry, dict)
        and isinstance(trace, dict)
        and entry.keys() == review_context(entry).keys() | SURVEY
        and entry["surveyConfirmed"] is True
        and all(isinstance(entry[name], str) for name in ("group", "duct"))
        and type(entry["dimensionErrorUm"]) is int
        and entry["dimensionErrorUm"] >= 0,
        "confirm the gas makeup survey and supply a natural dimension error",
    )
    unique = _identified(product.file)
    require(
        _component(product, "IfcFan", "USERDEFINED", unique)
        and product.ObjectType == "IndividualExhaust",
        "identify one untyped IFC4 individual exhaust fan",
    )
    _record(product, entry["recordRef"], unique)
    link, duct = _inventory(product, entry, unique)
    context, scale_mm, precision_mm = _project(product.file)
    radius, step = _circle(duct, context, 1000 * scale_mm)
    diameter = 2 * radius
    # Either end of the diameter may sit one precision away. Two ulps of the
    # radius cover STEP parsing and the decimal round trip, doubled across.
    slack = 2000 * precision_mm + 4 * step
    require(diameter > 2 * slack, "resolve a circle larger than the precision")
    value = floor(diameter)
    error = ceil(entry["dimensionErrorUm"] + slack + diameter - value)
    require(
        0 < value and value + error < SAFE,
        "keep the diameter and its error within exact integer micrometres",
    )
    trace.update(
        group=link.RelatingGroup.GlobalId,
        assignment=link.GlobalId,
        duct=duct.GlobalId,
        radiusUm=str(radius),
    )
    return {"diameterUm": {"value": value, "error": error}}


def gas_makeup(product, entry, trace):
    """Return the clear inside diameter of the makeup air duct in µm.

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
