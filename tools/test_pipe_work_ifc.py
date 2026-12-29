"""Verify the service, work and inspections read from one IFC4 pipe segment."""

import importlib.util
import unittest

from pipe_work_ifc import pipe_work

PIPE = "0000000000000000000010"
SYSTEM = "0000000000000000000020"
WORK = "0000000000000000000031"
INSPECTION = "0000000000000000000041"

STEP = """ISO-10303-21;
HEADER;
FILE_DESCRIPTION(('ViewDefinition [DesignTransferView]'),'2;1');
FILE_NAME('pipe-work.ifc','2026-12-29T00:00:00',('Test'),('Test'),'Test','Test','');
FILE_SCHEMA(('IFC4'));
ENDSEC;
DATA;
#1=IFCPROJECT('0000000000000000000001',$,'Synthetic survey',$,$,$,$,$,$);
#10=IFCPIPESEGMENT('0000000000000000000010',$,'Pipe',$,$,$,$,$,.RIGIDSEGMENT.);
#11=IFCPIPESEGMENT('0000000000000000000011',$,'Neighbour',$,$,$,$,$,.RIGIDSEGMENT.);
#20=IFCDISTRIBUTIONSYSTEM('0000000000000000000020',$,'Steam',$,'Steam',$,.USERDEFINED.);
#21=IFCRELASSIGNSTOGROUP('0000000000000000000021',$,$,$,(#10,#11),$,#20);
#30=IFCTASKTIME($,$,$,$,$,'2030-01-01T08:00:00','2030-01-02T17:00:00',$,$,$,$,$,$,$,$,$,'2024-03-04T08:00:00','2024-03-08T17:00:00',$,1.);
#31=IFCTASK('0000000000000000000031',$,'Work',$,'Installation',$,$,'Completed',$,.F.,$,#30,.USERDEFINED.);
#32=IFCRELASSIGNSTOPROCESS('0000000000000000000032',$,$,$,(#10),$,#31,$);
#40=IFCTASKTIME($,.MEASURED.,$,$,$,$,$,$,$,$,$,$,$,$,$,$,'2024-03-06T09:00:00','2024-03-06T11:30:00',$,$);
#41=IFCTASK('0000000000000000000041',$,'Inspection',$,'PipingInspection',$,$,'Completed',$,.F.,$,#40,.USERDEFINED.);
#42=IFCRELASSIGNSTOPROCESS('0000000000000000000042',$,$,$,(#10),.PRODUCT.,#41,$);
ENDSEC;
END-ISO-10303-21;
"""

READING = {"service": "steam", "work": "installation", "inspectedDuringWork": True}


@unittest.skipUnless(
    importlib.util.find_spec("ifcopenshell"), "optional IFC dependency"
)
class PipeWork(unittest.TestCase):
    def setUp(self):
        import ifcopenshell

        self.model = ifcopenshell.file.from_string(STEP)
        self.pipe = self.model[10]
        self.entry = {
            "edition": "2024 OBPVSC",
            "recordRef": "PRIVATE-RECORD",
            "source": "PRIVATE-PROJECT",
            "scopeConfirmed": True,
            "exceptionsCleared": True,
            "recordConfirmed": True,
            "inventoryConfirmed": True,
            "eventsConfirmed": True,
            "system": SYSTEM,
            "workTask": WORK,
            "inspections": [INSPECTION],
        }

    def measure(self):
        self.trace = {}
        return pipe_work(self.pipe, self.entry, self.trace)

    def rejected(self):
        with self.assertRaises(ValueError):
            self.measure()

    def during(self):
        return self.measure()["inspectedDuringWork"]

    def relate(self, kind, number, **attributes):
        return self.model.create_entity(kind, GlobalId=f"{number:022d}", **attributes)

    def task(self, number, label, start, finish, listed=True, **fields):
        """Add one more task on the pipe, listed as an inspection for review."""
        time = self.model.create_entity(
            "IfcTaskTime", ActualStart=start, ActualFinish=finish
        )
        values = {
            "ObjectType": label,
            "Status": "Completed" if finish else None,
            "IsMilestone": False,
            "TaskTime": time,
            "PredefinedType": "USERDEFINED",
        }
        values.update(fields)
        item = self.relate("IfcTask", number, **values)
        link = self.relate(
            "IfcRelAssignsToProcess",
            number + 1,
            RelatedObjects=(self.pipe,),
            RelatingProcess=item,
        )
        if listed:
            self.entry["inspections"].append(item.GlobalId)
        return item, link

    def inspected(self, start, finish):
        """Move the fixture inspection."""
        self.model[40].ActualStart = start
        self.model[40].ActualFinish = finish

    def test_reading(self):
        self.assertEqual(self.measure(), READING)
        self.assertEqual(
            self.trace,
            {
                "segment": PIPE,
                "system": SYSTEM,
                "service": "steam",
                "work": {
                    "task": WORK,
                    "kind": "installation",
                    "started": "2024-03-04T08:00:00",
                    "finished": "2024-03-08T17:00:00",
                },
                "inspections": [
                    {
                        "task": INSPECTION,
                        "finished": "2024-03-06T11:30:00",
                        "duringWork": True,
                    }
                ],
            },
        )

    def test_services(self):
        system = self.model[20]
        for kind, label, name in (
            ("REFRIGERATION", None, "refrigerant"),
            ("USERDEFINED", "PressurizedCondensate", "condensate"),
            ("USERDEFINED", "Steam", "steam"),
        ):
            system.PredefinedType, system.ObjectType = kind, label
            self.assertEqual(self.measure()["service"], name)
        for kind, label in (
            ("REFRIGERATION", "Steam"),
            ("USERDEFINED", "steam"),
            ("USERDEFINED", "Condensate"),
            ("USERDEFINED", None),
            ("HEATING", None),
            ("HEATING", "Steam"),
            ("NOTDEFINED", "Steam"),
            (None, "Steam"),
        ):
            system.PredefinedType, system.ObjectType = kind, label
            self.rejected()

    def test_work_kinds(self):
        for label in ("Fabrication", "Installation", "Repair", "Alteration"):
            self.model[31].ObjectType = label
            self.assertEqual(self.measure()["work"], label.lower())
        for label in ("installation", "Reinstallation", "Replacement", None):
            self.model[31].ObjectType = label
            self.rejected()

    def test_predefined_task_kinds(self):
        for kind in ("INSTALLATION", "MAINTENANCE", "RENOVATION", "CONSTRUCTION"):
            self.model[31].PredefinedType = kind
            self.rejected()
        self.model[31].PredefinedType = "USERDEFINED"
        self.model[31].ObjectType = None
        self.model[31].PredefinedType = "INSTALLATION"
        self.assertEqual(self.measure()["work"], "installation")
        self.model[31].PredefinedType = "NOTDEFINED"
        self.rejected()

    def test_other_class_rejected(self):
        self.pipe = self.relate("IfcPipeFitting", 70, PredefinedType="BEND")
        self.rejected()

    def test_schema_rejected(self):
        import ifcopenshell

        self.pipe = ifcopenshell.file(schema="IFC4X3").create_entity(
            "IfcPipeSegment", GlobalId=PIPE
        )
        self.rejected()

    def test_no_inspection(self):
        self.model.remove(self.model[42])
        self.entry["inspections"] = []
        self.assertEqual(self.measure(), {**READING, "inspectedDuringWork": False})
        self.assertEqual(self.trace["inspections"], [])

    def test_instant_bounds_are_inclusive(self):
        for finish, expected in (
            ("2024-03-04T07:59:59", False),
            ("2024-03-04T08:00:00", True),
            ("2024-03-08T17:00:00", True),
            ("2024-03-08T17:00:01", False),
            ("2023-03-06T11:30:00", False),
        ):
            self.inspected(None, finish)
            self.assertEqual(self.during(), expected, finish)

    def test_inspection_interval(self):
        for start, finish, expected in (
            ("2024-03-04T08:00:00", "2024-03-08T17:00:00", True),
            ("2024-03-06T09:00:00", "2024-03-06T09:00:00", True),
            ("2024-03-01T09:00:00", "2024-03-04T07:59:59", False),
            ("2024-03-08T17:00:01", "2024-03-09T09:00:00", False),
        ):
            self.inspected(start, finish)
            self.assertEqual(self.during(), expected, (start, finish))

    def test_partial_overlap_rejected(self):
        for start, finish in (
            ("2024-03-04T07:59:59", "2024-03-04T08:00:00"),
            ("2024-03-01T09:00:00", "2024-03-06T11:30:00"),
            ("2024-03-08T17:00:00", "2024-03-08T17:00:01"),
            ("2024-03-06T09:00:00", "2024-03-12T09:00:00"),
            ("2024-03-01T09:00:00", "2024-03-12T09:00:00"),
        ):
            self.inspected(start, finish)
            self.rejected()

    def test_any_inspection_counts(self):
        self.inspected(None, "2024-02-01T09:00:00")
        self.assertFalse(self.during())
        item, _ = self.task(50, "PipingInspection", None, "2024-04-01T09:00:00")
        self.assertFalse(self.during())
        item.TaskTime.ActualFinish = "2024-03-05T09:00:00"
        self.assertTrue(self.during())
        self.assertEqual(
            [row["duringWork"] for row in self.trace["inspections"]], [False, True]
        )

    def test_open_inspection_is_inventoried_not_counted(self):
        self.inspected(None, "2024-02-01T09:00:00")
        item, _ = self.task(50, "PipingInspection", "2024-03-05T09:00:00", None)
        self.assertFalse(self.during())
        self.assertEqual(
            self.trace["inspections"][1],
            {"task": item.GlobalId, "finished": None, "duringWork": None},
        )
        item.TaskTime = None
        self.assertFalse(self.during())
        item.Status = "Completed"
        self.rejected()

    def test_open_inspection_with_finish_rejected(self):
        self.model[41].Status = "Started"
        self.rejected()
        self.model[40].ActualFinish = None
        self.assertFalse(self.during())
        self.model[40].Completion = 1.0
        self.rejected()

    def test_work_must_be_completed_with_both_times(self):
        for change in (
            lambda: setattr(self.model[31], "Status", None),
            lambda: setattr(self.model[31], "Status", "completed"),
            lambda: setattr(self.model[31], "TaskTime", None),
            lambda: setattr(self.model[30], "ActualStart", None),
            lambda: setattr(self.model[30], "ActualFinish", None),
            lambda: setattr(self.model[30], "Completion", 0.5),
            lambda: setattr(self.model[30], "DataOrigin", "PREDICTED"),
            lambda: setattr(self.model[30], "ActualStart", "2024-03-08T17:00:01"),
        ):
            self.setUp()
            change()
            self.rejected()

    def test_instant_work(self):
        self.model[30].ActualStart = self.model[30].ActualFinish = "2024-03-06T11:30:00"
        self.inspected(None, "2024-03-06T11:30:00")
        self.assertTrue(self.during())

    def test_invalid_times_rejected(self):
        for number, field in (
            (30, "ActualStart"),
            (30, "ActualFinish"),
            (40, "ActualStart"),
            (40, "ActualFinish"),
        ):
            for text in (
                "2024-03-06",
                "2024-03-06T11:30:00Z",
                "2024-03-06T11:30:00+00:00",
                "2024-03-06T11:30:00.5",
                "2024-02-30T11:30:00",
                "2024-03-06T24:00:00",
                "2024-03-06 11:30:00",
                "",
            ):
                self.setUp()
                setattr(self.model[number], field, text)
                self.rejected()

    def test_inspection_finished_before_it_started_rejected(self):
        self.inspected("2024-03-06T11:30:01", "2024-03-06T11:30:00")
        self.rejected()

    def test_forecast_inspection_rejected(self):
        self.model[40].DataOrigin = "SIMULATED"
        self.rejected()

    def test_shared_time_rejected(self):
        self.model[41].TaskTime = self.model[30]
        self.rejected()

    def test_two_work_tasks_rejected(self):
        self.task(50, "Repair", "2025-01-01T08:00:00", "2025-01-02T08:00:00", False)
        self.rejected()
        self.entry["workTask"] = f"{50:022d}"
        self.rejected()

    def test_no_work_task_rejected(self):
        self.model.remove(self.model[32])
        self.rejected()

    def test_inventory_must_be_complete(self):
        self.entry["inspections"] = []
        self.rejected()
        self.entry["inspections"] = [INSPECTION, f"{99:022d}"]
        self.rejected()
        self.entry["inspections"] = [INSPECTION, INSPECTION]
        self.rejected()
        self.entry["inspections"] = [INSPECTION]
        self.task(50, "PipingInspection", None, "2020-01-01T09:00:00", False)
        self.rejected()

    def test_inventory_roles_do_not_swap(self):
        self.entry["workTask"], self.entry["inspections"] = INSPECTION, [WORK]
        self.rejected()

    def test_unclassified_events_rejected(self):
        for label, fields in (
            ("Piping inspection", {}),
            ("PipingInspection", {"PredefinedType": "NOTDEFINED"}),
            ("Weld repair", {}),
            ("InstallationCheck", {}),
            (None, {"PredefinedType": "MAINTENANCE"}),
        ):
            self.setUp()
            self.task(50, label, None, "2020-01-01T09:00:00", False, **fields)
            self.rejected()

    def test_unrelated_task_ignored(self):
        self.task(50, "Painting", None, "2024-03-06T09:00:00", False)
        self.task(
            60, None, None, "2024-03-06T09:00:00", False, PredefinedType="LOGISTIC"
        )
        self.assertEqual(self.measure(), READING)

    def test_non_task_event_rejected(self):
        event = self.relate("IfcProcedure", 50, ObjectType="PipingInspection")
        self.relate(
            "IfcRelAssignsToProcess",
            51,
            RelatedObjects=(self.pipe,),
            RelatingProcess=event,
        )
        self.rejected()

    def test_shared_assignment_rejected(self):
        for number in (32, 42):
            self.setUp()
            self.model[number].RelatedObjects = (self.pipe, self.model[11])
            self.rejected()

    def test_second_assignment_rejected(self):
        for number, other in ((31, 11), (41, 11), (41, 10)):
            self.setUp()
            self.relate(
                "IfcRelAssignsToProcess",
                80,
                RelatedObjects=(self.model[other],),
                RelatingProcess=self.model[number],
            )
            self.rejected()

    def test_assignment_details_rejected(self):
        self.model[42].RelatedObjectsType = "PROCESS"
        self.rejected()
        self.setUp()
        self.model[42].QuantityInProcess = self.model.create_entity(
            "IfcMeasureWithUnit",
            self.model.create_entity("IfcReal", 1.0),
            self.model.create_entity("IfcSIUnit", UnitType="TIMEUNIT", Name="SECOND"),
        )
        self.rejected()

    def test_task_tied_elsewhere_rejected(self):
        self.relate(
            "IfcRelAssignsToProduct",
            80,
            RelatedObjects=(self.model[41],),
            RelatingProduct=self.model[11],
        )
        self.rejected()
        self.setUp()
        self.relate(
            "IfcRelAssignsToProduct",
            80,
            RelatedObjects=(self.model[41],),
            RelatingProduct=self.pipe,
        )
        self.rejected()
        self.setUp()
        child = self.relate("IfcTask", 80, IsMilestone=False)
        self.relate(
            "IfcRelNests", 81, RelatingObject=self.model[31], RelatedObjects=(child,)
        )
        self.rejected()

    def test_event_on_type_rejected(self):
        kind = self.relate("IfcPipeSegmentType", 80, PredefinedType="RIGIDSEGMENT")
        self.relate(
            "IfcRelDefinesByType", 81, RelatedObjects=(self.pipe,), RelatingType=kind
        )
        self.assertEqual(self.measure(), READING)
        item = self.relate(
            "IfcTask",
            82,
            ObjectType="Repair",
            IsMilestone=False,
            PredefinedType="USERDEFINED",
        )
        self.relate(
            "IfcRelAssignsToProcess", 83, RelatedObjects=(kind,), RelatingProcess=item
        )
        self.rejected()

    def test_duplicate_identity_rejected(self):
        for number in (10, 20, 21, 31, 32, 41, 42):
            self.setUp()
            self.relate("IfcBuildingElementProxy", 0).GlobalId = self.model[
                number
            ].GlobalId
            self.rejected()
        self.setUp()
        self.model[41].GlobalId = "not-a-guid"
        self.entry["inspections"] = ["not-a-guid"]
        self.rejected()

    def test_system_must_match_manifest(self):
        self.entry["system"] = PIPE
        self.rejected()

    def test_ungrouped_rejected(self):
        self.model[21].RelatedObjects = (self.model[11],)
        self.rejected()

    def test_second_system_rejected(self):
        for kind, fields in (
            ("IfcDistributionSystem", {"PredefinedType": "REFRIGERATION"}),
            (
                "IfcDistributionSystem",
                {"PredefinedType": "USERDEFINED", "ObjectType": "Steam"},
            ),
            ("IfcSystem", {}),
        ):
            self.setUp()
            other = self.relate(kind, 80, **fields)
            self.relate(
                "IfcRelAssignsToGroup",
                81,
                RelatedObjects=(self.pipe,),
                RelatingGroup=other,
            )
            self.rejected()

    def test_plain_group_ignored(self):
        other = self.relate("IfcGroup", 80)
        self.relate(
            "IfcRelAssignsToGroup", 81, RelatedObjects=(self.pipe,), RelatingGroup=other
        )
        self.assertEqual(self.measure(), READING)

    def test_indirect_system_rejected(self):
        parent = self.relate("IfcDistributionSystem", 80, PredefinedType="HEATING")
        self.relate(
            "IfcRelAssignsToGroup",
            81,
            RelatedObjects=(self.model[20],),
            RelatingGroup=parent,
        )
        self.rejected()
        self.setUp()
        parent = self.relate("IfcDistributionSystem", 80, PredefinedType="HEATING")
        self.relate(
            "IfcRelAggregates",
            81,
            RelatingObject=parent,
            RelatedObjects=(self.model[20],),
        )
        self.rejected()

    def test_circuit_rejected(self):
        self.model.remove(self.model[21])
        self.model.remove(self.model[20])
        circuit = self.relate(
            "IfcDistributionCircuit", 20, PredefinedType="REFRIGERATION"
        )
        self.relate(
            "IfcRelAssignsToGroup",
            21,
            RelatedObjects=(self.pipe,),
            RelatingGroup=circuit,
        )
        self.rejected()

    def test_manifest(self):
        for name in (
            "eventsConfirmed",
            "system",
            "workTask",
            "inspections",
            "recordRef",
        ):
            self.setUp()
            del self.entry[name]
            self.rejected()
        for name, value in (
            ("eventsConfirmed", False),
            ("eventsConfirmed", 1),
            ("inspections", (INSPECTION,)),
            ("inspections", [41]),
            ("inspections", None),
            ("workTask", None),
            ("system", None),
            ("recordRef", ""),
            ("scopeConfirmed", "yes"),
            ("unexpected", True),
        ):
            self.setUp()
            self.entry[name] = value
            self.rejected()
        self.pipe = self.model[10]
        with self.assertRaises(ValueError):
            pipe_work(self.pipe, None, {})

    def test_trace_untouched_on_rejection(self):
        self.model[41].Status = "Started"
        self.rejected()
        self.assertEqual(self.trace, {})


if __name__ == "__main__":
    unittest.main()
