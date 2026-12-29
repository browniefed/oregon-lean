"""Verify the inspection dates read from one IFC4 vessel or boiler."""

import importlib.util
import unittest

from inspection_cycle_ifc import beverage_determination, inspection_cycle

VESSEL = "0000000000000000000022"
BOILER = "0000000000000000000040"

STEP = """ISO-10303-21;
HEADER;
FILE_DESCRIPTION(('ViewDefinition [DesignTransferView]'),'2;1');
FILE_NAME('inspection-cycle.ifc','2026-12-29T00:00:00',('Test'),('Test'),'Test','Test','');
FILE_SCHEMA(('IFC4'));
ENDSEC;
DATA;
#1=IFCPROJECT('0000000000000000000001',$,'Synthetic survey',$,$,$,$,$,$);
#22=IFCTANK('0000000000000000000022',$,'Vessel',$,$,$,$,$,.PRESSUREVESSEL.);
#40=IFCBOILER('0000000000000000000040',$,'Boiler',$,$,$,$,$,.STEAM.);
#50=IFCTASKTIME($,$,$,$,$,'2030-01-01T08:00:00','2030-01-02T17:00:00',$,$,$,$,$,$,$,$,$,'2022-03-01T08:00:00','2022-03-01T16:30:00',$,1.);
#51=IFCTASK('0000000000000000000051',$,'Internal',$,'InternalInspection',$,$,'Completed',$,.F.,$,#50,.USERDEFINED.);
#52=IFCRELASSIGNSTOPROCESS('0000000000000000000052',$,$,$,(#22),$,#51,$);
#53=IFCTASKTIME($,$,$,$,$,$,$,$,$,$,$,$,$,$,$,$,$,'2024-03-04T23:59:59',$,$);
#54=IFCTASK('0000000000000000000054',$,'Internal',$,'InternalInspection',$,$,'Completed',$,.F.,$,#53,.USERDEFINED.);
#55=IFCRELASSIGNSTOPROCESS('0000000000000000000055',$,$,$,(#22),.PRODUCT.,#54,$);
#56=IFCTASKTIME($,.MEASURED.,$,$,$,$,$,$,$,$,$,$,$,$,$,$,$,'2023-06-15T00:00:00',$,$);
#57=IFCTASK('0000000000000000000057',$,'External',$,'ExternalInspection',$,$,'Completed',$,.F.,$,#56,.USERDEFINED.);
#58=IFCRELASSIGNSTOPROCESS('0000000000000000000058',$,$,$,(#22),$,#57,$);
#59=IFCTASKTIME($,$,$,$,$,$,$,$,$,$,$,$,$,$,$,$,$,'2024-06-14T12:00:00',$,$);
#60=IFCTASK('0000000000000000000060',$,'External',$,'ExternalInspection',$,$,'Completed',$,.F.,$,#59,.USERDEFINED.);
#61=IFCRELASSIGNSTOPROCESS('0000000000000000000061',$,$,$,(#22),$,#60,$);
ENDSEC;
END-ISO-10303-21;
"""

TASKS = [f"{n:022d}" for n in (51, 54, 57, 60)]
DATES = {
    "internalPrevious": "2022-03-01",
    "internalNext": "2024-03-04",
    "externalPrevious": "2023-06-15",
    "externalNext": "2024-06-14",
}


@unittest.skipUnless(
    importlib.util.find_spec("ifcopenshell"), "optional IFC dependency"
)
class InspectionCycle(unittest.TestCase):
    def setUp(self):
        import ifcopenshell

        self.model = ifcopenshell.file.from_string(STEP)
        self.subject = VESSEL
        self.number = None
        self.entry = {
            "edition": "2024 OBPVSC",
            "recordRef": "PRIVATE-RECORD",
            "source": "PRIVATE-PROJECT",
            "scopeConfirmed": True,
            "exceptionsCleared": True,
            "recordConfirmed": True,
            "inventoryConfirmed": True,
            "inspectionsConfirmed": True,
            "inspections": list(TASKS),
        }

    def measure(self):
        self.trace = {}
        if self.number:
            obj = self.model[self.number]
        else:
            obj = self.model.by_guid(self.subject)
        return inspection_cycle(obj, self.entry, self.trace)

    def rejected(self):
        with self.assertRaises(ValueError):
            self.measure()

    def relate(self, kind, number, **attributes):
        return self.model.create_entity(kind, GlobalId=f"{number:022d}", **attributes)

    def inspect(self, number, finish, label="InternalInspection", listed=True, **task):
        """Add one more inspection task on the subject and list it for review."""
        time = self.model.create_entity("IfcTaskTime", ActualFinish=finish)
        fields = {
            "ObjectType": label,
            "Status": "Completed" if finish else None,
            "IsMilestone": False,
            "TaskTime": time,
            "PredefinedType": "USERDEFINED",
        }
        fields.update(task)
        item = self.relate("IfcTask", number, **fields)
        link = self.relate(
            "IfcRelAssignsToProcess",
            number + 1,
            RelatedObjects=(self.model.by_guid(self.subject),),
            RelatingProcess=item,
        )
        if listed:
            self.entry["inspections"].append(item.GlobalId)
        return item, link

    def test_reading(self):
        self.assertEqual(self.measure(), {"equipmentKind": "vessel", **DATES})
        self.assertEqual(
            self.trace,
            {
                "equipment": VESSEL,
                "equipmentKind": "vessel",
                "inspections": [
                    {"task": TASKS[0], "kind": "internal", "finished": "2022-03-01"},
                    {"task": TASKS[1], "kind": "internal", "finished": "2024-03-04"},
                    {"task": TASKS[2], "kind": "external", "finished": "2023-06-15"},
                    {"task": TASKS[3], "kind": "external", "finished": "2024-06-14"},
                ],
            },
        )

    def test_equipment_kind(self):
        self.subject = BOILER
        self.entry["inspections"] = []
        for kind, name in (("STEAM", "steamBoiler"), ("WATER", "waterBoiler")):
            self.model[40].PredefinedType = kind
            self.assertEqual(self.measure(), {"equipmentKind": name})
        for kind in ("USERDEFINED", "NOTDEFINED", None):
            self.model[40].PredefinedType = kind
            self.rejected()
        self.subject = VESSEL
        for kind in ("STORAGE", "EXPANSION", "VESSEL", None):
            self.model[22].PredefinedType = kind
            self.rejected()

    def test_other_class_rejected(self):
        self.relate("IfcValve", 70, PredefinedType="PRESSURERELIEF")
        self.subject = f"{70:022d}"
        self.entry["inspections"] = []
        self.rejected()

    def test_equipment_type(self):
        kind = self.relate("IfcTankType", 70, PredefinedType="PRESSUREVESSEL")
        self.relate(
            "IfcRelDefinesByType",
            71,
            RelatedObjects=(self.model[22],),
            RelatingType=kind,
        )
        self.assertEqual(self.measure()["equipmentKind"], "vessel")
        kind.PredefinedType = "STORAGE"
        self.rejected()
        kind.PredefinedType = "PRESSUREVESSEL"
        task = self.relate(
            "IfcTask",
            72,
            ObjectType="InternalInspection",
            IsMilestone=False,
            PredefinedType="USERDEFINED",
        )
        self.relate(
            "IfcRelAssignsToProcess", 73, RelatedObjects=(kind,), RelatingProcess=task
        )
        self.rejected()

    def test_history_takes_two_latest(self):
        self.inspect(70, "2019-02-02T09:00:00")
        self.inspect(72, "2025-07-08T09:00:00")
        self.inspect(74, "2021-01-01T09:00:00", "ExternalInspection")
        result = self.measure()
        self.assertEqual(
            (result["internalPrevious"], result["internalNext"]),
            ("2024-03-04", "2025-07-08"),
        )
        self.assertEqual(
            (result["externalPrevious"], result["externalNext"]),
            ("2023-06-15", "2024-06-14"),
        )

    def test_same_day_is_one_date(self):
        self.inspect(70, "2024-03-04T06:00:00")
        self.assertEqual(self.measure(), {"equipmentKind": "vessel", **DATES})
        self.model[50].ActualFinish = "2024-03-04T01:00:00"
        self.model[50].ActualStart = None
        result = self.measure()
        self.assertNotIn("internalPrevious", result)
        self.assertNotIn("internalNext", result)
        self.assertEqual(result["externalNext"], "2024-06-14")

    def test_fewer_than_two(self):
        self.model.remove(self.model[52])
        self.model.remove(self.model[61])
        self.entry["inspections"] = [TASKS[1], TASKS[2]]
        self.assertEqual(self.measure(), {"equipmentKind": "vessel"})
        self.assertEqual(
            [item["finished"] for item in self.trace["inspections"]],
            ["2024-03-04", "2023-06-15"],
        )
        for number in (55, 58):
            self.model.remove(self.model[number])
        self.entry["inspections"] = []
        self.assertEqual(self.measure(), {"equipmentKind": "vessel"})
        self.assertEqual(self.trace["inspections"], [])

    def test_open_task_listed_without_date(self):
        item, _ = self.inspect(70, None, Status="Started")
        item.TaskTime.ScheduleFinish = "2031-01-01T00:00:00"
        item.TaskTime.ActualStart = "2026-01-01T00:00:00"
        item.TaskTime.Completion = 0.5
        self.assertEqual(self.measure(), {"equipmentKind": "vessel", **DATES})
        self.assertIn(
            {"task": item.GlobalId, "kind": "internal", "finished": None},
            self.trace["inspections"],
        )
        item.TaskTime = None
        self.assertEqual(self.measure(), {"equipmentKind": "vessel", **DATES})
        item.Status = "Completed"
        self.rejected()

    def test_scheduled_fields_ignored(self):
        time = self.model[53]
        for name in ("ScheduleStart", "ScheduleFinish", "EarlyFinish", "LateFinish"):
            setattr(time, name, "not a date")
        time.StatusTime = "2099-01-01T00:00:00Z"
        self.assertEqual(self.measure(), {"equipmentKind": "vessel", **DATES})

    def test_completion_state(self):
        task, time = self.model[54], self.model[53]
        for status in (None, "Started", "COMPLETED", "completed"):
            task.Status = status
            self.rejected()
        task.Status = "Completed"
        time.Completion = 0.9
        self.rejected()
        time.Completion = 1.0
        self.measure()
        time.ActualFinish = None
        self.rejected()
        time.ActualFinish = "2024-03-04T23:59:59"
        for origin in ("PREDICTED", "SIMULATED"):
            time.DataOrigin = origin
            self.rejected()
        time.DataOrigin = "MEASURED"
        self.measure()
        task.Status = "Started"
        time.ActualFinish = None
        self.rejected()
        time.Completion = None
        self.assertNotIn("internalNext", self.measure())

    def test_malformed_dates(self):
        time = self.model[53]
        for text in (
            "2024-03-04",
            "2024-03-04T23:59:59Z",
            "2024-03-04T23:59:59+00:00",
            "2024-03-04T23:59:59-08:00",
            "2024-03-04T23:59:59.5",
            "2024-03-04T23:59",
            "2024-03-04 23:59:59",
            "2024-3-4T23:59:59",
            "20240304T235959",
            "2024-02-30T00:00:00",
            "2023-02-29T00:00:00",
            "2024-13-01T00:00:00",
            "2024-03-04T24:00:00",
            "2024-03-04T23:59:60",
            "0000-03-04T00:00:00",
            " 2024-03-04T23:59:59",
            "2024-03-04T23:59:59\n",
            "٢٠٢٤-03-04T23:59:59",
            "",
        ):
            time.ActualFinish = text
            self.rejected()
        time.ActualFinish = "2024-02-29T00:00:00"
        self.assertEqual(self.measure()["internalNext"], "2024-02-29")

    def test_actual_start(self):
        time = self.model[53]
        time.ActualStart = "2024-03-04T23:59:59"
        self.measure()
        time.ActualStart = "2024-03-05T00:00:00"
        self.rejected()
        time.ActualStart = "2024-03-04T08:00:00Z"
        self.rejected()

    def test_shared_task_time(self):
        self.model[54].TaskTime = self.model[50]
        self.rejected()

    def test_recurring_task_time(self):
        time = self.model.create_entity(
            "IfcTaskTimeRecurring",
            ActualFinish="2024-03-04T23:59:59",
            Recurrence=self.model.create_entity(
                "IfcRecurrencePattern", RecurrenceType="YEARLY_BY_DAY_OF_MONTH"
            ),
        )
        self.model[54].TaskTime = time
        self.rejected()

    def test_inventory(self):
        self.entry["inspections"] = TASKS[:3]
        self.rejected()
        self.entry["inspections"] = TASKS + [f"{99:022d}"]
        self.rejected()
        self.entry["inspections"] = TASKS + TASKS[:1]
        self.rejected()
        self.entry["inspections"] = TASKS[::-1]
        self.assertEqual(self.measure(), {"equipmentKind": "vessel", **DATES})
        self.entry["inspections"] = tuple(TASKS)
        self.rejected()
        self.entry["inspections"] = TASKS[:3] + [None]
        self.rejected()

    def test_unlisted_task_rejected(self):
        self.inspect(70, None, listed=False, Status=None)
        self.rejected()

    def test_manifest(self):
        for change in (
            {"inspectionsConfirmed": False},
            {"inspectionsConfirmed": 1},
            {"recordRef": ""},
            {"recordRef": None},
            {"inventoryConfirmed": "yes"},
            {"ratingsConfirmed": True},
            {"override": "2024-01-01"},
            {"internalNext": "2024-01-01"},
        ):
            kept = dict(self.entry)
            self.entry.update(change)
            self.rejected()
            self.entry = kept
        for name in ("inspectionsConfirmed", "inspections", "recordRef"):
            kept = dict(self.entry)
            del self.entry[name]
            self.rejected()
            self.entry = kept
        self.entry = None
        self.rejected()

    def test_schema(self):
        import ifcopenshell

        self.model = ifcopenshell.file.from_string(
            STEP.replace("FILE_SCHEMA(('IFC4'))", "FILE_SCHEMA(('IFC4X3_ADD2'))")
        )
        self.assertEqual(self.model.schema, "IFC4X3")
        self.rejected()

    def test_duplicate_ids(self):
        self.number = 22
        for number in (22, 51, 52):
            kept = self.model[number].GlobalId
            self.model[number].GlobalId = "0000000000000000000001"
            self.rejected()
            self.model[number].GlobalId = "short"
            self.rejected()
            self.model[number].GlobalId = kept
        self.measure()

    def test_misclassified_inspection(self):
        task = self.model[54]
        for kind in ("MAINTENANCE", "OPERATION", "NOTDEFINED", None):
            task.PredefinedType = kind
            self.rejected()
        task.PredefinedType = "USERDEFINED"
        for label in (
            "internalinspection",
            "Internal Inspection",
            "INSPECTION",
            "InternalInspection ",
            "HydrostaticInspection",
        ):
            task.ObjectType = label
            self.rejected()

    def test_other_processes_ignored(self):
        self.inspect(70, "2026-01-01T00:00:00", "Repair", listed=False)
        self.inspect(
            72, "2026-01-01T00:00:00", None, listed=False, PredefinedType="MAINTENANCE"
        )
        event = self.relate("IfcEvent", 74, ObjectType="Startup")
        self.relate(
            "IfcRelAssignsToProcess",
            75,
            RelatedObjects=(self.model[22],),
            RelatingProcess=event,
        )
        group = self.relate("IfcGroup", 76)
        self.relate(
            "IfcRelAssignsToGroup",
            77,
            RelatedObjects=(self.model[22],),
            RelatingGroup=group,
        )
        self.assertEqual(self.measure(), {"equipmentKind": "vessel", **DATES})
        event.ObjectType = "ExternalInspection"
        self.rejected()

    def test_other_equipment_tasks_ignored(self):
        self.subject = BOILER
        item, _link = self.inspect(70, "2026-01-01T00:00:00", listed=False)
        self.subject = VESSEL
        self.assertEqual(self.measure(), {"equipmentKind": "vessel", **DATES})
        self.subject = BOILER
        self.entry["inspections"] = [item.GlobalId]
        self.assertEqual(self.measure(), {"equipmentKind": "steamBoiler"})

    def test_shared_assignment(self):
        self.model[55].RelatedObjects = (self.model[22], self.model[40])
        self.rejected()

    def test_repeated_assignment(self):
        self.relate(
            "IfcRelAssignsToProcess",
            70,
            RelatedObjects=(self.model[22],),
            RelatingProcess=self.model[54],
        )
        self.rejected()

    def test_task_on_other_equipment_too(self):
        self.relate(
            "IfcRelAssignsToProcess",
            70,
            RelatedObjects=(self.model[40],),
            RelatingProcess=self.model[54],
        )
        self.rejected()

    def test_assignment_details(self):
        link = self.model[55]
        link.RelatedObjectsType = "PROCESS"
        self.rejected()
        link.RelatedObjectsType = None
        link.QuantityInProcess = self.model.create_entity(
            "IfcMeasureWithUnit",
            ValueComponent=self.model.create_entity("IfcCountMeasure", 1),
            UnitComponent=self.model.create_entity(
                "IfcSIUnit", UnitType="TIMEUNIT", Name="SECOND"
            ),
        )
        self.rejected()

    def test_product_assignment_competes(self):
        self.relate(
            "IfcRelAssignsToProduct",
            70,
            RelatedObjects=(self.model[54],),
            RelatingProduct=self.model[40],
        )
        self.rejected()

    def test_inspection_referenced_by_product(self):
        task = self.relate(
            "IfcTask",
            70,
            ObjectType="ExternalInspection",
            IsMilestone=False,
            PredefinedType="USERDEFINED",
        )
        link = self.relate(
            "IfcRelAssignsToProduct",
            71,
            RelatedObjects=(task,),
            RelatingProduct=self.model[22],
        )
        self.rejected()
        task.ObjectType = "Repair"
        self.assertEqual(self.measure(), {"equipmentKind": "vessel", **DATES})
        self.assertTrue(link)

    def test_typed_task(self):
        kind = self.relate("IfcTaskType", 70, PredefinedType="MAINTENANCE")
        self.relate(
            "IfcRelDefinesByType",
            71,
            RelatedObjects=(self.model[54],),
            RelatingType=kind,
        )
        self.rejected()

    def test_summary_task(self):
        part = self.relate("IfcTask", 70, IsMilestone=False)
        self.relate(
            "IfcRelNests", 71, RelatingObject=self.model[54], RelatedObjects=(part,)
        )
        self.rejected()

    def test_nested_under_schedule_summary(self):
        parent = self.relate("IfcTask", 70, IsMilestone=False)
        self.relate(
            "IfcRelNests",
            71,
            RelatingObject=parent,
            RelatedObjects=tuple(self.model[n] for n in (51, 54, 57, 60)),
        )
        schedule = self.relate(
            "IfcWorkSchedule",
            72,
            CreationDate="2020-01-01T00:00:00",
            StartTime="2020-01-01T00:00:00",
        )
        self.relate(
            "IfcRelAssignsToControl",
            73,
            RelatedObjects=(self.model[54],),
            RelatingControl=schedule,
        )
        self.assertEqual(self.measure(), {"equipmentKind": "vessel", **DATES})

    def test_failures_are_value_errors(self):
        with self.assertRaises(ValueError):
            inspection_cycle(None, self.entry, {})
        with self.assertRaises(ValueError):
            inspection_cycle(self.model[1], self.entry, {})

    def test_trace_untouched_on_rejection(self):
        self.model[53].ActualFinish = "2024-03-04"
        self.rejected()
        self.assertEqual(self.trace, {})

    def test_determination_ref_is_optional_and_unread(self):
        self.entry["determinationRef"] = "PRIVATE-DETERMINATION"
        self.assertEqual(self.measure(), {"equipmentKind": "vessel", **DATES})
        self.assertNotIn("determination", self.trace)
        for ref in ("", " ", " PRIVATE ", None, 7, True, "PRIVATE-RECORD"):
            self.entry["determinationRef"] = ref
            self.rejected()


LINK = f"{81:022d}"


@unittest.skipUnless(
    importlib.util.find_spec("ifcopenshell"), "optional IFC dependency"
)
class BeverageDetermination(unittest.TestCase):
    def setUp(self):
        import ifcopenshell

        self.model = ifcopenshell.file.from_string(STEP)
        self.vessel, self.boiler = self.model[22], self.model[40]
        self.subject = self.vessel
        self.entry = {
            "recordRef": "PRIVATE-RECORD",
            "determinationRef": "PRIVATE-DETERMINATION",
        }
        self.document = self.refer()
        self.link = self.associate(81, self.document)

    def refer(self, name="OregonPeriodicDetermination", ref="PRIVATE-DETERMINATION"):
        return self.model.create_entity(
            "IfcDocumentReference", Identification=ref, Name=name
        )

    def relate(self, kind, number, **attributes):
        return self.model.create_entity(kind, GlobalId=f"{number:022d}", **attributes)

    def associate(self, number, document, *objects):
        return self.relate(
            "IfcRelAssociatesDocument",
            number,
            RelatedObjects=objects or (self.vessel,),
            RelatingDocument=document,
        )

    def typed(self, kind="PRESSUREVESSEL"):
        declared = self.relate("IfcTankType", 90, PredefinedType=kind)
        self.relate(
            "IfcRelDefinesByType",
            91,
            RelatedObjects=(self.vessel,),
            RelatingType=declared,
        )
        return declared

    def read(self):
        self.trace = {}
        return beverage_determination(self.subject, self.entry, self.trace)

    def rejected(self):
        with self.assertRaises(ValueError):
            self.read()
        self.assertEqual(self.trace, {})

    def test_reading(self):
        self.assertIs(self.read(), True)
        self.assertEqual(self.trace, {"determination": LINK})
        self.document.Location = "private://determination"
        self.document.Description = "Reviewed"
        self.typed()
        self.assertIs(self.read(), True)

    def test_full_manifest_entry(self):
        self.entry.update(
            edition="2024 OBPVSC",
            source="PRIVATE-PROJECT",
            inspectionsConfirmed=True,
            inspections=list(TASKS),
        )
        self.assertIs(self.read(), True)

    def test_nothing_declared(self):
        self.model.remove(self.link)
        self.model.remove(self.document)
        del self.entry["determinationRef"]
        self.assertIs(self.read(), False)
        self.assertEqual(self.trace, {})
        self.typed()
        self.associate(82, self.refer("OperatingManual", "PRIVATE-MANUAL"))
        self.assertIs(self.read(), False)

    def test_claim_without_document(self):
        self.model.remove(self.link)
        self.rejected()
        self.model.remove(self.document)
        self.rejected()

    def test_document_without_claim(self):
        del self.entry["determinationRef"]
        self.rejected()

    def test_manifest(self):
        for ref in ("", " ", " PRIVATE-DETERMINATION", None, 7, True):
            self.entry["determinationRef"] = ref
            self.rejected()
        self.entry["determinationRef"] = "PRIVATE-DETERMINATION"
        for ref in ("", None, 7):
            self.entry["recordRef"] = ref
            self.rejected()
        del self.entry["recordRef"]
        self.rejected()
        self.entry = None
        self.rejected()

    def test_record_is_not_a_determination(self):
        self.entry["determinationRef"] = "PRIVATE-RECORD"
        self.document.Identification = "PRIVATE-RECORD"
        self.rejected()

    def test_identification(self):
        for ref in ("OTHER", "private-determination", "PRIVATE-DETERMINATION ", None):
            self.document.Identification = ref
            self.rejected()

    def test_name(self):
        for name in (
            "oregonperiodicdetermination",
            "Oregon Periodic Determination",
            "OregonPeriodicDetermination ",
            "OregonPeriodicDeterminationDraft",
            "Oregon_Periodic-Determination",
            "OregonDetermination",
            None,
        ):
            self.document.Name = name
            self.rejected()

    def test_unrelated_documents_ignored(self):
        self.associate(82, self.refer("OperatingManual", "PRIVATE-MANUAL"))
        information = self.model.create_entity(
            "IfcDocumentInformation", Identification="PRIVATE-DATA", Name="DataReport"
        )
        self.associate(83, information)
        self.associate(84, self.refer("OperatingManual", "PRIVATE-RECORD"), self.boiler)
        self.assertIs(self.read(), True)
        self.assertEqual(self.trace, {"determination": LINK})

    def test_other_vessel_determination_ignored(self):
        other = self.relate("IfcTank", 85, PredefinedType="PRESSUREVESSEL")
        document = self.refer(ref="PRIVATE-OTHER")
        self.associate(86, document, other)
        self.assertIs(self.read(), True)
        document.Identification = "PRIVATE-DETERMINATION"
        self.rejected()
        document.Identification = "PRIVATE-RECORD"
        self.rejected()

    def test_shared_association(self):
        self.link.RelatedObjects = (self.vessel, self.boiler)
        self.rejected()

    def test_reference_associated_twice(self):
        self.associate(82, self.document, self.boiler)
        self.rejected()

    def test_repeated_association(self):
        self.associate(82, self.document)
        self.rejected()

    def test_two_determinations(self):
        extra = self.associate(82, self.refer(ref="PRIVATE-SECOND"))
        self.rejected()
        extra.RelatingDocument.Identification = "PRIVATE-DETERMINATION"
        self.rejected()
        extra.RelatingDocument.Name = "Oregon periodic determination (superseded)"
        extra.RelatingDocument.Identification = "PRIVATE-SECOND"
        self.rejected()

    def test_identification_reused(self):
        self.associate(82, self.refer("OperatingManual"), self.boiler)
        self.rejected()

    def test_unassociated_reference_reuses_identification(self):
        self.refer("OperatingManual")
        self.rejected()

    def test_document_information(self):
        information = self.model.create_entity(
            "IfcDocumentInformation",
            Identification="PRIVATE-FILE",
            Name="Determination file",
        )
        self.document.ReferencedDocument = information
        self.rejected()
        self.document.ReferencedDocument = None
        self.assertIs(self.read(), True)
        information.Identification = "PRIVATE-DETERMINATION"
        self.rejected()
        information.Identification = "PRIVATE-FILE"
        information.Name = "OregonPeriodicDetermination"
        self.associate(82, information)
        self.rejected()

    def test_information_in_place_of_reference(self):
        self.model.remove(self.link)
        self.model.remove(self.document)
        information = self.model.create_entity(
            "IfcDocumentInformation",
            Identification="PRIVATE-DETERMINATION",
            Name="OregonPeriodicDetermination",
        )
        self.associate(82, information)
        self.rejected()

    def test_declared_by_type(self):
        declared = self.typed()
        extra = self.associate(82, self.refer(ref="PRIVATE-TYPE"), declared)
        self.rejected()
        self.model.remove(extra)
        self.assertIs(self.read(), True)
        self.link.RelatedObjects = (declared,)
        self.rejected()
        del self.entry["determinationRef"]
        self.rejected()

    def test_equipment_type(self):
        declared = self.typed("STORAGE")
        self.rejected()
        declared.PredefinedType = "PRESSUREVESSEL"
        self.assertIs(self.read(), True)

    def test_equipment(self):
        for kind in ("STORAGE", "EXPANSION", "USERDEFINED", None):
            self.vessel.PredefinedType = kind
            self.rejected()
        self.vessel.PredefinedType = "PRESSUREVESSEL"
        self.link.RelatedObjects = (self.boiler,)
        self.subject = self.boiler
        self.rejected()
        del self.entry["determinationRef"]
        self.model.remove(self.link)
        self.rejected()

    def test_duplicate_ids(self):
        for item in (self.vessel, self.link):
            kept = item.GlobalId
            for guid in ("0000000000000000000001", "short"):
                item.GlobalId = guid
                self.rejected()
            item.GlobalId = kept
        self.assertIs(self.read(), True)

    def test_schema(self):
        import ifcopenshell

        self.model = ifcopenshell.file.from_string(
            STEP.replace("FILE_SCHEMA(('IFC4'))", "FILE_SCHEMA(('IFC4X3_ADD2'))")
        )
        self.vessel = self.subject = self.model[22]
        self.associate(81, self.refer())
        self.rejected()

    def test_failures_are_value_errors(self):
        for obj in (None, self.model[1], self.document):
            self.subject = obj
            self.rejected()


if __name__ == "__main__":
    unittest.main()
