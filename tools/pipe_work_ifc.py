"""Read the service, the work and the inspections of one IFC4 pipe segment.

Evidence only. No rule is applied and no verdict is drawn here.

The subject is one IfcPipeSegment. Its service comes from the one
IfcDistributionSystem it is directly grouped into. IFC4 has REFRIGERATION in
IfcDistributionSystemEnum but no steam and no condensate value, so those two
are USERDEFINED with ``ObjectType`` ``Steam`` or ``PressurizedCondensate``.

The work is one IfcTask assigned to the segment alone by its own
IfcRelAssignsToProcess. It is USERDEFINED with ``ObjectType`` ``Fabrication``,
``Installation``, ``Repair`` or ``Alteration``, its ``Status`` is
``Completed`` and its own IfcTaskTime states ``ActualStart`` and
``ActualFinish``. Native INSTALLATION with no ObjectType is also accepted.
CONSTRUCTION, MAINTENANCE and RENOVATION need more specific evidence.

An inspection is one more such task with ``ObjectType`` ``PipingInspection``.
It is completed when its ``Status`` is ``Completed``, and then its instant is
its ``ActualFinish``. ``inspectedDuringWork`` is whether any completed
inspection instant lies in the work period, both ends included. An inspection
that also states ``ActualStart`` must lie wholly inside or wholly outside the
work period. One that straddles either end is refused.

Every time is a local civil time, ``YYYY-MM-DDThh:mm:ss`` with no zone offset
and no fraction. Scheduled, early and late fields are never read.

The manifest entry carries the review context plus exactly ``system``,
``workTask``, ``inspections`` and ``eventsConfirmed``. ``inspections`` lists
the GlobalId of every inspection task on the segment, completed or not.
"""

if __package__:
    from .building_ifc import inspection_record, require, review_context
    from .inspection_cycle_ifc import FAILURES, FORECASTS, _civil, _identified
else:
    from building_ifc import inspection_record, require, review_context
    from inspection_cycle_ifc import FAILURES, FORECASTS, _civil, _identified


SYSTEM = "IfcDistributionSystem"
USERDEFINED = "USERDEFINED"
SERVICES = {
    ("REFRIGERATION", None): "refrigerant",
    (USERDEFINED, "Steam"): "steam",
    (USERDEFINED, "PressurizedCondensate"): "condensate",
}
WORK = {
    "Fabrication": "fabrication",
    "Installation": "installation",
    "Repair": "repair",
    "Alteration": "alteration",
}
INSPECTION = "PipingInspection"
COMPLETED = "Completed"
EXTRAS = {"system", "workTask", "inspections", "eventsConfirmed"}
WORDS = ("inspect", "fabricat", "install", "repair", "alter")
TASK_KINDS = {"INSTALLATION", "CONSTRUCTION", "MAINTENANCE", "RENOVATION"}


def _mentions(process):
    """Whether a process reads as work or inspection, classified or not."""
    label = getattr(process, "ObjectType", None)
    return (
        isinstance(label, str) and any(word in label.lower() for word in WORDS)
    ) or (process.is_a("IfcTask") and process.PredefinedType in TASK_KINDS)


def _classified(process):
    if process.is_a() == "IfcTask" and process.PredefinedType == "INSTALLATION":
        return process.ObjectType is None
    return (
        process.is_a() == "IfcTask"
        and process.PredefinedType == USERDEFINED
        and (process.ObjectType in WORK or process.ObjectType == INSPECTION)
    )


def _period(task, model, both):
    """The actual start and finish of a task, or None while it is still open.

    ``both`` is set for the work task, which must be completed and must state
    its start. A completed inspection may leave its start unstated.
    """
    time = task.TaskTime
    done = task.Status == COMPLETED
    require(done or not both, "record the work as completed")
    if time is None:
        require(not done, "record when each completed task finished")
        return None
    require(
        time.is_a() == "IfcTaskTime" and model.get_total_inverses(time) == 1,
        "give each task a time record of its own",
    )
    start, finish, share = time.ActualStart, time.ActualFinish, time.Completion
    if not done:
        require(
            finish is None and (share is None or share < 1),
            "resolve an inspection that finished without being completed",
        )
        return None
    require(
        finish is not None
        and (start is not None or not both)
        and (share is None or share == 1)
        and time.DataOrigin not in FORECASTS,
        "resolve a completed task without its recorded actual times",
    )
    end = _civil(finish)
    begin = end if start is None else _civil(start)
    require(begin <= end, "resolve a task that finished before it started")
    return begin, end


def _service(obj, unique):
    """The one distribution system the segment is directly grouped into."""
    links = [
        link
        for link in obj.HasAssignments
        if link.is_a("IfcRelAssignsToGroup") and link.RelatingGroup.is_a("IfcSystem")
    ]
    require(len(links) == 1, "group the segment into one distribution system")
    link = links[0]
    system = link.RelatingGroup
    kind = (system.PredefinedType, system.ObjectType)
    require(
        unique(link, system)
        and link.is_a() == "IfcRelAssignsToGroup"
        and system.is_a() == SYSTEM
        and link.RelatedObjects.count(obj) == 1
        and link.RelatedObjectsType in (None, "PRODUCT")
        and kind in SERVICES
        and not system.IsTypedBy
        and not system.Nests
        and not system.IsNestedBy
        and not system.Decomposes
        and not system.IsDecomposedBy
        and not any(
            other.is_a("IfcRelAssignsToGroup") for other in system.HasAssignments
        ),
        "resolve one steam, refrigeration or pressurized condensate system",
    )
    return system, SERVICES[kind]


def pipe_work(obj, entry, trace):
    """Report the service, the work and whether it was inspected while under way."""
    try:
        require(
            isinstance(entry, dict)
            and set(entry) - review_context(entry).keys() == EXTRAS
            and entry["eventsConfirmed"] is True
            and isinstance(entry["system"], str)
            and isinstance(entry["workTask"], str)
            and isinstance(entry["inspections"], list)
            and all(isinstance(item, str) for item in entry["inspections"])
            and len(set(entry["inspections"])) == len(entry["inspections"])
            and isinstance(entry.get("recordRef"), str)
            and bool(entry["recordRef"]),
            "confirm the independently reviewed pipe work events and their record",
        )
        model = obj.file
        require(model.schema == "IFC4", "supply an IFC4 model")
        unique = _identified(model)
        require(
            unique(obj) and obj.is_a() == "IfcPipeSegment",
            "resolve one pipe segment",
        )
        for relation in obj.IsTypedBy:
            declared = relation.RelatingType
            require(
                len(obj.IsTypedBy) == 1
                and relation.is_a() == "IfcRelDefinesByType"
                and declared.is_a() == "IfcPipeSegmentType"
                and not any(
                    link.is_a("IfcRelAssignsToProcess")
                    and _mentions(link.RelatingProcess)
                    for link in declared.HasAssignments
                ),
                "record the work on the segment occurrence alone",
            )
        require(
            not any(
                _mentions(item)
                for link in obj.ReferencedBy
                for item in link.RelatedObjects
            ),
            "assign each event to the segment as a process",
        )
        system, service = _service(obj, unique)
        require(
            system.GlobalId == entry["system"],
            "match the distribution system to the reviewed one",
        )
        work, inspections = {}, {}
        for link in obj.HasAssignments:
            if not link.is_a("IfcRelAssignsToProcess"):
                continue
            task = link.RelatingProcess
            if not (_mentions(task) or _classified(task)):
                continue
            require(
                _classified(task)
                and unique(task, link)
                and link.is_a() == "IfcRelAssignsToProcess"
                and link.RelatedObjects == (obj,)
                and link.RelatedObjectsType in (None, "PRODUCT")
                and link.QuantityInProcess is None
                and task.OperatesOn == (link,)
                and not task.IsTypedBy
                and not task.IsNestedBy
                and not any(
                    other.is_a("IfcRelAssignsToProduct")
                    or other.is_a("IfcRelAssignsToProcess")
                    for other in task.HasAssignments
                ),
                "assign each event task once, to this segment alone",
            )
            if task.ObjectType == INSPECTION:
                inspections[task.GlobalId] = _period(task, model, False)
            else:
                work[task.GlobalId] = (
                    WORK[task.ObjectType or "Installation"],
                    _period(task, model, True),
                )
        require(
            set(work) == {entry["workTask"]}
            and set(inspections) == set(entry["inspections"]),
            "match one work task and the inspection tasks to the reviewed inventory",
        )
        kind, (began, ended) = work[entry["workTask"]]
        during = {}
        for guid, period in inspections.items():
            if period is None:
                continue
            start, finish = period
            inside = began <= start and finish <= ended
            require(
                inside or finish < began or ended < start,
                "resolve an inspection that only partly overlaps the work",
            )
            during[guid] = inside
        result = {
            "service": service,
            "work": kind,
            "inspectedDuringWork": any(during.values()),
        }
        trace.update(
            segment=obj.GlobalId,
            system=system.GlobalId,
            service=service,
            work={
                "task": entry["workTask"],
                "kind": kind,
                "started": began.isoformat(),
                "finished": ended.isoformat(),
            },
            inspections=[
                {
                    "task": guid,
                    "finished": period and period[1].isoformat(),
                    "duringWork": during.get(guid),
                }
                for guid, period in sorted(inspections.items())
            ],
        )
        return result
    except FAILURES as exc:
        raise ValueError("invalid IFC pipe work record") from exc


OWNER_FLAGS = (
    "ProgramDeveloped",
    "ProgramCertified",
    "ProgramMaintained",
    "ProgramMeetsSectionIXPartQW",
    "ProgramReviewedForConformance",
    "ProgramReviewerAuthorized",
    "ProgramReviewerPerformsWeldingInspections",
    "CodeRepair",
    "ProperRepairMaterials",
    "CodeMaterials",
    "NoticeGiven",
    "NoticeBeforeWelding",
    "RecipientDeputyInspector",
    "RecipientSpecialInspector",
    "RecipientProcessPipingInspector",
    "ProposedWorkReviewed",
    "ReviewerIsRecipient",
    "CompletedWorkInspected",
    "InspectorIsRecipient",
)


def owner_record(obj, ref, trace):
    """Link a positive completion inspection claim to a completed inspection task."""
    fields = dict.fromkeys(OWNER_FLAGS, "IfcBoolean")
    fields["CompletionTask"] = "IfcIdentifier"
    detail = trace["ownerWelding"] = {}
    record, _ = inspection_record(obj, "OregonOwnerWelding", ref, fields, detail)
    record["workCompleted"] = True  # pipe_work already checked the work task
    completion = record.pop("completionTask", None)
    if record.get("completedWorkInspected") is True:
        require(
            any(
                task["task"] == completion
                and task["finished"]
                and task["finished"] >= trace["work"]["finished"]
                for task in trace["inspections"]
            ),
            "match a completed inspection at or after work completion",
        )
    else:
        require(
            completion is None, "resolve inconsistent completion inspection evidence"
        )
    return record
