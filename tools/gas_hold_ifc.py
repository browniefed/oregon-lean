"""Measure how long a recorded pressure hold on one IFC4 gas pipe segment lasted.

Evidence only, read back from a record of something already done. No duration
is required, no pressure is read and no verdict is drawn here.

The subject is one untyped IfcPipeSegment RIGIDSEGMENT with its own
OregonGasHold occurrence record, whose ``RecordRef`` is the manifest
``recordRef``. The caller reads the rest of that record.

The hold is the one IfcTask assigned to the segment, alone, by the segment's
only IfcRelAssignsToProcess. IFC4 has no pressure test task type, so the task
is USERDEFINED with ``ObjectType`` ``PressureHold``. Its ``Status`` is
``Completed``, it is not a milestone and its own IfcTaskTime states
``ActualStart`` and ``ActualFinish``. A segment with any other process
assignment gives no reading.

Each time is UTC, ``YYYY-MM-DDThh:mm:ssZ`` with no offset and no fraction.
The reading is the whole seconds from start to finish. Scheduled, early and
late fields are never read, and a stated ``ActualDuration`` is refused rather
than reconciled.

The manifest entry carries the review context plus exactly ``task``, the
GlobalId of the hold task, ``holdConfirmed``, set once the actual hold times
were explicitly reviewed, and ``timeErrorSeconds``, a combined absolute bound
on the elapsed time.
"""

if __package__:
    from .building_ifc import named_values, require, review_context
    from .ductless_disconnect_ifc import _local
    from .inspection_cycle_ifc import FAILURES, FORECASTS, _civil, _identified
    from .pipe_work_ifc import COMPLETED, USERDEFINED
    from .solar_loop_ifc import _component, _named
else:
    from building_ifc import named_values, require, review_context
    from ductless_disconnect_ifc import _local
    from inspection_cycle_ifc import FAILURES, FORECASTS, _civil, _identified
    from pipe_work_ifc import COMPLETED, USERDEFINED
    from solar_loop_ifc import _component, _named


HOLD_SET = "OregonGasHold"
HOLD = "PressureHold"
EXTRAS = {"task", "holdConfirmed", "timeErrorSeconds"}


def _utc(text):
    """One explicit UTC time in whole seconds. Anything but a final Z is refused."""
    require(
        isinstance(text, str) and text.endswith("Z"),
        "record each actual hold time in UTC",
    )
    return _civil(text[:-1])


def _record(product, ref, unique):
    """The segment's one direct hold record, bound to the reviewed reference."""
    _local(product, HOLD_SET, unique)
    (pset,) = _named(product, HOLD_SET)
    (definition,) = product.file.get_inverse(pset)
    mark = named_values(pset.HasProperties)["RecordRef"]
    require(
        definition.RelatingPropertyDefinition == pset
        and mark.is_a() == "IfcPropertySingleValue"
        and mark.Unit is None
        and mark.NominalValue is not None
        and mark.NominalValue.is_a() == "IfcIdentifier"
        and mark.NominalValue.wrappedValue == ref,
        "match the hold record to the reviewed one",
    )
    return pset


def _hold(product, task_id, unique):
    """The segment's only process assignment and its completed hold task."""
    model = product.file
    require(
        not any(
            item.is_a("IfcProcess")
            for link in product.ReferencedBy
            for item in link.RelatedObjects
        ),
        "assign the hold to the segment as a process",
    )
    (link,) = [
        rel for rel in product.HasAssignments if rel.is_a("IfcRelAssignsToProcess")
    ]
    task = link.RelatingProcess
    require(
        unique(task, link)
        and link.is_a() == "IfcRelAssignsToProcess"
        and link.RelatedObjects == (product,)
        and link.RelatedObjectsType in (None, "PRODUCT")
        and link.QuantityInProcess is None
        and task.is_a() == "IfcTask"
        and task.GlobalId == task_id
        and task.PredefinedType == USERDEFINED
        and task.ObjectType == HOLD
        and task.Status == COMPLETED
        and task.IsMilestone is False
        and task.OperatesOn == (link,)
        and not task.IsTypedBy
        and not task.IsNestedBy
        and not any(
            other.is_a("IfcRelAssignsToProduct") or other.is_a("IfcRelAssignsToProcess")
            for other in task.HasAssignments
        ),
        "assign one completed pressure hold task to this segment alone",
    )
    time = task.TaskTime
    require(
        time is not None
        and time.is_a() == "IfcTaskTime"
        and model.get_total_inverses(time) == 1
        and time.Completion in (None, 1)
        and time.ActualDuration is None
        and time.DataOrigin not in FORECASTS,
        "give the hold task one unambiguous actual time record of its own",
    )
    began, ended = _utc(time.ActualStart), _utc(time.ActualFinish)
    require(began <= ended, "resolve a hold that finished before it started")
    return link, task, began, ended


def _measure(product, entry, trace):
    require(
        product.file.schema == "IFC4"
        and isinstance(entry, dict)
        and isinstance(trace, dict)
        and entry.keys() == review_context(entry).keys() | EXTRAS
        and entry["holdConfirmed"] is True
        and isinstance(entry["task"], str)
        and isinstance(entry.get("recordRef"), str)
        and bool(entry["recordRef"].strip())
        and type(entry["timeErrorSeconds"]) is int
        and entry["timeErrorSeconds"] >= 0,
        "confirm the reviewed hold times and supply a natural time error",
    )
    unique = _identified(product.file)
    require(
        _component(product, "IfcPipeSegment", "RIGIDSEGMENT", unique),
        "identify one untyped IFC4 rigid pipe segment",
    )
    pset = _record(product, entry["recordRef"], unique)
    link, task, began, ended = _hold(product, entry["task"], unique)
    delta = ended - began
    seconds = delta.days * 86400 + delta.seconds
    trace.update(
        segment=product.GlobalId,
        record=pset.GlobalId,
        assignment=link.GlobalId,
        task=task.GlobalId,
        started=began.isoformat() + "Z",
        finished=ended.isoformat() + "Z",
    )
    return {"heldSeconds": {"value": seconds, "error": entry["timeErrorSeconds"]}}


def gas_hold(product, entry, trace):
    """Return the recorded hold duration in whole seconds with its error bound.

    Evidence that is invalid or ambiguous gives no reading and leaves the
    trace untouched, so nothing partial can reach a decision.
    """
    try:
        return _measure(product, entry, trace)
    except (*FAILURES, ValueError, ArithmeticError):
        return {}
