"""One surveyed straight conduit exit. Positions come from IFC, never the sidecar."""

if __package__:
    from .building_ifc import inspection_record, require, review_context
    from .ductless_disconnect_ifc import _local
    from .inspection_cycle_ifc import _identified
    from .park_lot_ifc import _project
    from .wiring_support_ifc import _axis, _interval, _world
else:
    from building_ifc import inspection_record, require, review_context
    from ductless_disconnect_ifc import _local
    from inspection_cycle_ifc import _identified
    from park_lot_ifc import _project
    from wiring_support_ifc import _axis, _interval, _world


def _survey(run, entry, trace):
    unique = _identified(run.file)
    require(
        run.file.schema == "IFC4"
        and run.is_a() == "IfcCableCarrierSegment"
        and run.PredefinedType == "CONDUITSEGMENT"
        and entry.keys()
        == review_context(entry).keys()
        | {"boundary", "seals", "stationErrorUm", "runConfirmed"}
        and entry["runConfirmed"] is True,
        "confirm a straight IFC4 conduit with one surveyed exit and complete seal inventory",
    )
    _local(run, "OregonConduitSeal", unique)
    ids, extra = entry["seals"], entry["stationErrorUm"]
    require(
        isinstance(ids, list) and len(ids) <= 1 and type(extra) is int and extra >= 0,
        "resolve multiple seals and confirm per-station uncertainty",
    )
    (link,) = run.ReferencedBy
    boundary = entry["boundary"]
    objects = {o.GlobalId: o for o in link.RelatedObjects}
    require(
        link.is_a() == "IfcRelAssignsToProduct"
        and link.RelatingProduct == run
        and len(objects) == len(link.RelatedObjects) == 1 + len(ids)
        and set(objects) == {boundary, *ids}
        and unique(run, link, *objects.values())
        and not run.HasAssignments
        and all(
            not obj.IsTypedBy
            and not obj.IsDecomposedBy
            and not obj.Decomposes
            and not obj.Nests
            and not obj.IsNestedBy
            and len(obj.ContainedInStructure) <= 1
            and all(
                unique(rel, rel.RelatingStructure)
                and rel.RelatedElements.count(obj) == 1
                for rel in obj.ContainedInStructure
            )
            for obj in [run, *objects.values()]
        )
        and all(
            obj.HasAssignments == (link,) and not obj.ReferencedBy
            for obj in objects.values()
        ),
        "reconcile all survey markers with a single direct conduit assignment",
    )
    marker = objects[boundary]
    require(
        marker.is_a() == "IfcDiscreteAccessory"
        and marker.PredefinedType == "USERDEFINED"
        and marker.ObjectType == "DivisionTwoBoundary",
        "identify the reviewed boundary crossing",
    )
    context, scale_mm, precision_mm = _project(run.file)
    scale = 1000 * scale_mm
    (start, e0), (end, e1) = _axis(run, context, scale)
    delta = tuple(b - a for a, b in zip(start, end))
    square = sum(d * d for d in delta)
    precision = 2000 * precision_mm
    require(square > (2 * precision + e0 + e1) ** 2, "resolve distinct conduit ends")
    axis = max(range(3), key=lambda i: abs(delta[i]))
    stations = {}
    errors = []
    for key, obj in objects.items():
        point, error = _world(obj.ObjectPlacement, scale)
        t = (point[axis] - start[axis]) / delta[axis]
        require(
            0 <= t <= 1 and all(a + t * d == p for a, d, p in zip(start, delta, point)),
            "place every marker on the straight conduit axis",
        )
        stations[key] = t
        errors.append(error)
    trace["stationFractions"] = {key: str(t) for key, t in stations.items()}
    trace["boundary"] = boundary
    trace["seals"] = ids
    if not ids:
        return {"sealPresent": False}
    seal = objects[ids[0]]
    require(
        seal.is_a() == "IfcCableCarrierFitting"
        and seal.PredefinedType == "USERDEFINED"
        and seal.ObjectType == "BoundarySeal",
        "identify the assigned seal",
    )
    _local(seal, "OregonSealFitting", unique)
    trace["fitting"] = {}
    record, _ = inspection_record(
        seal,
        "OregonSealFitting",
        entry["recordRef"],
        dict.fromkeys(
            ("Accessible", "Identified", "MigrationMinimized", "Threaded"), "IfcBoolean"
        ),
        trace["fitting"],
    )
    separation = _interval(
        square * (stations[ids[0]] - stations[boundary]) ** 2,
        2 * (extra + precision) + sum(errors),
    )
    return dict(record, sealPresent=True, separationUm=separation)


def conduit_seal(run, entry, trace):
    try:
        return _survey(run, entry, trace)
    except (RuntimeError, ArithmeticError) as exc:
        raise ValueError("invalid conduit boundary survey") from exc
