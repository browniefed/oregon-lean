"""Read the completed inspection dates of one IFC4 pressure vessel or boiler.

Evidence only. No rule is applied, no interval is computed and no verdict is
drawn here.

The equipment is one IfcTank PRESSUREVESSEL or one IfcBoiler WATER or STEAM. An
inspection is one IfcTask assigned to that occurrence alone by its own
IfcRelAssignsToProcess. IFC4 has no INSPECTION task type, so the task is
USERDEFINED with ``ObjectType`` ``InternalInspection`` or
``ExternalInspection``. It is completed when its ``Status`` is ``Completed``,
and then its own IfcTaskTime states ``ActualFinish``. Scheduled, early and late
fields are never read.

``ActualFinish`` is a local civil time, ``YYYY-MM-DDThh:mm:ss`` with no zone
offset and no fraction. That it is local to the installation is part of what
``inspectionsConfirmed`` asserts. Only its civil date is reported.

For each kind the two latest distinct completed dates are reported as the
previous and the next inspection. With fewer than two, neither is reported.

The manifest entry carries the review context plus exactly
``inspectionsConfirmed`` and ``inspections``, the GlobalIds of every classified
inspection task on the occurrence, completed or not. It may also carry
``determinationRef``, the private identification of a reviewed legal
determination. ``inspection_cycle`` only checks its form. Whether the model
carries that determination is read separately by ``beverage_determination``.
"""

import re
from collections import Counter
from datetime import datetime

if __package__:
    from .building_ifc import require, review_context
else:
    from building_ifc import require, review_context


EQUIPMENT_KINDS = {
    ("IfcTank", "PRESSUREVESSEL"): "vessel",
    ("IfcBoiler", "WATER"): "waterBoiler",
    ("IfcBoiler", "STEAM"): "steamBoiler",
}
TASK_KIND = "USERDEFINED"
INSPECTIONS = {"InternalInspection": "internal", "ExternalInspection": "external"}
COMPLETED = "Completed"
EXTRAS = {"inspectionsConfirmed", "inspections"}
DETERMINATION_REF = "determinationRef"
DETERMINATION = "OregonPeriodicDetermination"
VESSEL = ("IfcTank", "PRESSUREVESSEL")
FAILURES = (
    AttributeError,
    TypeError,
    IndexError,
    KeyError,
    RuntimeError,
    OverflowError,
)
FORECASTS = {"PREDICTED", "SIMULATED"}
STAMP = re.compile("([0-9]{4})-([0-9]{2})-([0-9]{2})T([0-9]{2}):([0-9]{2}):([0-9]{2})")


def _civil(text):
    """One explicit local civil time. A zone offset or a fraction is refused."""
    require(isinstance(text, str), "record each actual time as a date and time")
    match = STAMP.fullmatch(text)
    require(match, "record each actual time as a local civil date and time")
    return datetime(*(int(part) for part in match.groups()))


def _mentions(process):
    label = getattr(process, "ObjectType", None)
    return isinstance(label, str) and "inspection" in label.lower()


def _classified(process):
    return (
        process.is_a() == "IfcTask"
        and process.PredefinedType == TASK_KIND
        and process.ObjectType in INSPECTIONS
    )


def _finished(task, model):
    """The civil date a completed task actually finished, or None if it is open."""
    time = task.TaskTime
    done = task.Status == COMPLETED
    if time is None:
        require(not done, "record when each completed inspection finished")
        return None
    require(
        time.is_a() == "IfcTaskTime" and model.get_total_inverses(time) == 1,
        "give each inspection task a time record of its own",
    )
    finish, share = time.ActualFinish, time.Completion
    if not done:
        require(
            finish is None and (share is None or share < 1),
            "resolve an inspection that finished without being completed",
        )
        return None
    require(
        finish is not None
        and (share is None or share == 1)
        and time.DataOrigin not in FORECASTS,
        "resolve a completed inspection without a recorded actual finish",
    )
    end = _civil(finish)
    require(
        time.ActualStart is None or _civil(time.ActualStart) <= end,
        "resolve an inspection that finished before it started",
    )
    return end.date().isoformat()


def _private(entry, name):
    """One nonblank private reference with no surrounding whitespace."""
    text = entry.get(name)
    return isinstance(text, str) and bool(text) and text == text.strip()


def _determination_ref(entry):
    """The optional determination reference, never the inspection record itself."""
    if DETERMINATION_REF not in entry:
        return None
    require(
        _private(entry, DETERMINATION_REF)
        and entry[DETERMINATION_REF] != entry.get("recordRef"),
        "identify the reviewed determination apart from the inspection record",
    )
    return entry[DETERMINATION_REF]


def _identified(model):
    """A test that each given root has a well formed GlobalId of its own."""
    counts = Counter(root.GlobalId for root in model.by_type("IfcRoot"))

    def unique(*objects):
        return all(
            isinstance(item.GlobalId, str)
            and re.fullmatch(r"[0-3][0-9A-Za-z_$]{21}", item.GlobalId)
            and counts[item.GlobalId] == 1
            for item in objects
        )

    return unique


def _declares(document):
    """Whether a document, or one it is tied to, is named as a determination."""
    related = [document]
    if document.is_a("IfcDocumentReference"):
        related.append(document.ReferencedDocument)
    elif document.is_a("IfcDocumentInformation"):
        related.extend(document.HasDocumentReferences)
    return any(
        isinstance(getattr(item, "Name", None), str)
        and "periodicdetermination" in re.sub(r"[\W_]", "", item.Name).lower()
        for item in related
        if item is not None
    )


def _declarations(holder):
    return [
        link
        for link in holder.HasAssociations
        if link.is_a("IfcRelAssociatesDocument") and _declares(link.RelatingDocument)
    ]


def beverage_determination(obj, entry, trace):
    """Whether one pressure vessel carries the reviewed periodic determination.

    Evidence only. What the determination decides is not read here.

    True when the vessel's own IfcRelAssociatesDocument relates it, alone, to
    one IfcDocumentReference named ``OregonPeriodicDetermination`` whose
    ``Identification`` is the manifest ``determinationRef``. False when neither
    the manifest nor the vessel or its type declares a determination. Anything
    between the two is refused.
    """
    try:
        require(
            isinstance(entry, dict)
            and isinstance(entry.get("recordRef"), str)
            and bool(entry["recordRef"]),
            "confirm the independently reviewed inspection record",
        )
        ref = _determination_ref(entry)
        model = obj.file
        require(model.schema == "IFC4", "supply an IFC4 model")
        unique = _identified(model)
        require(
            unique(obj) and (obj.is_a(), obj.PredefinedType) == VESSEL,
            "resolve one pressure vessel",
        )
        for relation in obj.IsTypedBy:
            declared = relation.RelatingType
            require(
                len(obj.IsTypedBy) == 1
                and relation.is_a() == "IfcRelDefinesByType"
                and declared.is_a() == VESSEL[0] + "Type"
                and declared.PredefinedType == VESSEL[1]
                and not _declarations(declared),
                "declare a determination on the vessel occurrence alone",
            )
        links = _declarations(obj)
        if ref is None:
            require(not links, "review the determination the model declares")
            return False
        require(len(links) == 1, "associate one reviewed determination directly")
        link = links[0]
        document = link.RelatingDocument
        require(
            unique(link)
            and link.is_a() == "IfcRelAssociatesDocument"
            and link.RelatedObjects == (obj,)
            and document.is_a() == "IfcDocumentReference"
            and document.Name == DETERMINATION
            and document.Identification == ref
            and document.ReferencedDocument is None
            and document.DocumentRefForObjects == (link,),
            "bind one reviewed determination to this vessel alone",
        )
        require(
            not any(
                other != document
                and (
                    other.Identification == ref
                    or (_declares(other) and other.Identification == entry["recordRef"])
                )
                for kind in ("IfcDocumentReference", "IfcDocumentInformation")
                for other in model.by_type(kind)
            ),
            "resolve a document that conflicts with the reviewed determination",
        )
        trace.update(determination=link.GlobalId)
        return True
    except FAILURES as exc:
        raise ValueError("invalid IFC determination record") from exc


def inspection_cycle(obj, entry, trace):
    """Classify the equipment and report its two latest inspection dates per kind."""
    try:
        require(
            isinstance(entry, dict)
            and set(entry) - review_context(entry).keys() - {DETERMINATION_REF}
            == EXTRAS
            and entry["inspectionsConfirmed"] is True
            and isinstance(entry["inspections"], list)
            and all(isinstance(item, str) for item in entry["inspections"])
            and len(set(entry["inspections"])) == len(entry["inspections"])
            and isinstance(entry.get("recordRef"), str)
            and bool(entry["recordRef"]),
            "confirm the independently reviewed inspection tasks and their record",
        )
        _determination_ref(entry)
        model = obj.file
        require(model.schema == "IFC4", "supply an IFC4 model")
        unique = _identified(model)
        kind = (obj.is_a(), obj.PredefinedType)
        require(
            unique(obj) and kind in EQUIPMENT_KINDS,
            "resolve one pressure vessel or one water or steam boiler",
        )
        for relation in obj.IsTypedBy:
            declared = relation.RelatingType
            require(
                len(obj.IsTypedBy) == 1
                and relation.is_a() == "IfcRelDefinesByType"
                and declared.is_a() == kind[0] + "Type"
                and declared.PredefinedType == kind[1]
                and not any(
                    link.is_a("IfcRelAssignsToProcess")
                    and _mentions(link.RelatingProcess)
                    for link in declared.HasAssignments
                ),
                "resolve an equipment type that conflicts with the occurrence",
            )
        require(
            not any(
                _mentions(item)
                for link in obj.ReferencedBy
                for item in link.RelatedObjects
            ),
            "assign each inspection to the equipment as a process",
        )
        found = {}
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
                "assign each inspection task once, to this occurrence alone",
            )
            found[task.GlobalId] = (
                INSPECTIONS[task.ObjectType],
                _finished(task, model),
            )
        require(
            set(found) == set(entry["inspections"]),
            "match the inspection tasks to the reviewed inventory",
        )
        result = {"equipmentKind": EQUIPMENT_KINDS[kind]}
        for name in INSPECTIONS.values():
            dates = sorted(
                {date for group, date in found.values() if group == name and date}
            )
            if len(dates) >= 2:
                result[name + "Previous"], result[name + "Next"] = dates[-2:]
        trace.update(
            equipment=obj.GlobalId,
            equipmentKind=result["equipmentKind"],
            inspections=[
                {"task": guid, "kind": group, "finished": date}
                for guid, (group, date) in sorted(found.items())
            ],
        )
        return result
    except FAILURES as exc:
        raise ValueError("invalid IFC inspection record") from exc
