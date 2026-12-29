"""Direct tests for elapsed time in a reviewed IFC4 gas hold record."""

import importlib.util
import unittest

if __package__:
    from .gas_hold_ifc import gas_hold
else:
    from gas_hold_ifc import gas_hold

START = "2024-02-28T23:59:54Z"
FINISH = "2024-02-29T00:00:07Z"


@unittest.skipUnless(
    importlib.util.find_spec("ifcopenshell"), "optional IFC dependency"
)
class GasHold(unittest.TestCase):
    def root(self, kind, **fields):
        self.number += 1
        return self.model.create_entity(kind, GlobalId=f"{self.number:022d}", **fields)

    def assign(self, product, task):
        return self.root(
            "IfcRelAssignsToProcess", RelatedObjects=[product], RelatingProcess=task
        )

    def setUp(self):
        self.reset()

    def reset(self, schema="IFC4"):
        import ifcopenshell

        self.model = ifcopenshell.file(schema=schema)
        self.number = 0
        self.pipe = self.root("IfcPipeSegment", PredefinedType="RIGIDSEGMENT")
        self.other = self.root("IfcPipeSegment", PredefinedType="RIGIDSEGMENT")
        self.ref = self.model.create_entity(
            "IfcPropertySingleValue",
            Name="RecordRef",
            NominalValue=self.model.createIfcIdentifier("PRIVATE-RECORD"),
        )
        self.record = self.root(
            "IfcPropertySet", Name="OregonGasHold", HasProperties=[self.ref]
        )
        self.definition = self.root(
            "IfcRelDefinesByProperties",
            RelatedObjects=[self.pipe],
            RelatingPropertyDefinition=self.record,
        )
        self.time = self.model.create_entity(
            "IfcTaskTime",
            DataOrigin="MEASURED",
            ScheduleStart="2024-02-27T10:00:00Z",
            ScheduleFinish="2024-02-27T10:02:00Z",
            ActualStart=START,
            ActualFinish=FINISH,
            Completion=1.0,
        )
        self.task = self.root(
            "IfcTask",
            Name="Recorded hold",
            PredefinedType="USERDEFINED",
            ObjectType="PressureHold",
            Status="Completed",
            IsMilestone=False,
            TaskTime=self.time,
        )
        self.link = self.assign(self.pipe, self.task)
        self.entry = {
            "edition": "2023 ORSC",
            "recordRef": "PRIVATE-RECORD",
            "source": "PRIVATE-PROJECT",
            "scopeConfirmed": True,
            "exceptionsCleared": True,
            "recordConfirmed": True,
            "inventoryConfirmed": True,
            "task": self.task.GlobalId,
            "holdConfirmed": True,
            "timeErrorSeconds": 3,
        }
        self.trace = {"existing": True}

    def measure(self):
        return gas_hold(self.pipe, self.entry, self.trace)

    def reading(self, seconds, error):
        result = self.measure()
        self.assertEqual(result, {"heldSeconds": {"value": seconds, "error": error}})
        for value in result["heldSeconds"].values():
            self.assertIs(type(value), int)

    def rejected(self):
        self.assertEqual(self.measure(), {})
        self.assertEqual(self.trace, {"existing": True})

    def test_actual_utc_rollover_and_private_trace(self):
        import ifcopenshell.validate

        logger = ifcopenshell.validate.json_logger()
        ifcopenshell.validate.validate(self.model, logger)
        self.assertEqual(logger.statements, [])
        self.reading(13, 3)
        self.assertEqual(
            self.trace,
            {
                "existing": True,
                "segment": self.pipe.GlobalId,
                "record": self.record.GlobalId,
                "assignment": self.link.GlobalId,
                "task": self.task.GlobalId,
                "started": START,
                "finished": FINISH,
            },
        )

    def test_elapsed_includes_whole_days_and_zero_error(self):
        self.link.RelatedObjectsType = "PRODUCT"
        self.time.ActualFinish = "2024-03-01T00:00:07Z"
        self.entry["timeErrorSeconds"] = 0
        self.reading(86413, 0)

    def test_zero_elapsed_is_a_reading(self):
        self.time.ActualFinish = START
        self.time.Completion = self.time.DataOrigin = None
        self.reading(0, 3)

    def test_closed_review_entry(self):
        for entry, trace in ((None, {}), ([], {}), (self.entry, [])):
            self.assertEqual(gas_hold(self.pipe, entry, trace), {})
        for name in ("task", "recordRef", "holdConfirmed", "timeErrorSeconds"):
            with self.subTest(missing=name):
                self.reset()
                del self.entry[name]
                self.rejected()
        for name, values in {
            "task": (self.pipe.GlobalId, None, 1, [self.task.GlobalId]),
            "recordRef": ("", "OTHER", None),
            "scopeConfirmed": (1,),
            "holdConfirmed": (False, 1, "true", None),
            "timeErrorSeconds": (-1, True, False, 3.0, "3", None),
            "heldSeconds": (13,),
            "compliant": (True,),
        }.items():
            for value in values:
                with self.subTest(field=name, value=value):
                    self.reset()
                    self.entry[name] = value
                    self.rejected()

    def test_ifc4_rigid_occurrence_only(self):
        self.reset("IFC4X3")
        self.rejected()
        self.reset()
        self.pipe = self.root("IfcPipeFitting", PredefinedType="BEND")
        self.definition.RelatedObjects = self.link.RelatedObjects = [self.pipe]
        self.rejected()
        self.reset()
        self.pipe.PredefinedType = "FLEXIBLESEGMENT"
        self.rejected()
        self.reset()
        self.root(
            "IfcRelDefinesByType",
            RelatedObjects=[self.pipe],
            RelatingType=self.root("IfcPipeSegmentType", PredefinedType="RIGIDSEGMENT"),
        )
        self.rejected()

    def test_individual_record_with_exact_identifier(self):
        self.model.remove(self.definition)
        self.rejected()
        self.reset()
        self.record.Name = "OregonOtherRecord"
        self.rejected()
        self.reset()
        self.definition.RelatedObjects = [self.pipe, self.other]
        self.rejected()
        self.reset()
        self.ref.NominalValue = self.model.createIfcLabel(self.entry["recordRef"])
        self.rejected()
        self.reset()
        self.ref.Name = "OtherRef"
        self.rejected()
        self.reset()
        self.record.HasProperties = [
            self.ref,
            self.model.createIfcPropertySingleValue(
                "RecordRef", None, self.model.createIfcIdentifier("OTHER")
            ),
        ]
        self.rejected()

    def test_unique_identities(self):
        for role in ("pipe", "record", "definition", "task", "link"):
            with self.subTest(duplicate=role):
                self.reset()
                self.other.GlobalId = getattr(self, role).GlobalId
                self.rejected()
        self.reset()
        self.task.GlobalId = self.entry["task"] = "bad"
        self.rejected()

    def test_exclusive_process_assignment(self):
        self.model.remove(self.link)
        self.rejected()
        for targets in (("pipe", "other"), ("pipe", "pipe"), ("other",)):
            with self.subTest(targets=targets):
                self.reset()
                self.link.RelatedObjects = [getattr(self, name) for name in targets]
                self.rejected()
        self.reset()
        self.link.RelatedObjectsType = "PROCESS"
        self.rejected()
        self.reset()
        self.link.QuantityInProcess = self.model.create_entity(
            "IfcMeasureWithUnit",
            self.model.createIfcReal(1.0),
            self.model.create_entity("IfcSIUnit", UnitType="TIMEUNIT", Name="SECOND"),
        )
        self.rejected()
        self.reset()
        self.assign(self.other, self.task)
        self.rejected()
        self.reset()
        self.assign(self.pipe, self.task)
        self.rejected()
        self.reset()
        self.assign(
            self.pipe, self.root("IfcTask", ObjectType="Painting", IsMilestone=False)
        )
        self.rejected()

    def test_indirect_or_non_task_process(self):
        self.root(
            "IfcRelAssignsToProduct",
            RelatingProduct=self.other,
            RelatedObjects=[self.task],
        )
        self.rejected()
        self.reset()
        self.root(
            "IfcRelNests",
            RelatingObject=self.task,
            RelatedObjects=[self.root("IfcTask", IsMilestone=False)],
        )
        self.rejected()
        self.reset()
        procedure = self.root("IfcProcedure", ObjectType="PressureHold")
        self.link.RelatingProcess = procedure
        self.entry["task"] = procedure.GlobalId
        self.rejected()

    def test_completed_hold_task_with_own_time(self):
        for role, field, values in (
            ("task", "PredefinedType", ("NOTDEFINED", "INSTALLATION", None)),
            ("task", "ObjectType", ("PressureHold ", "pressurehold", None)),
            ("task", "Status", ("Started", "completed", None)),
            ("task", "IsMilestone", (True,)),
            ("task", "TaskTime", (None,)),
            ("time", "Completion", (0.5,)),
            ("time", "ActualDuration", ("PT13S", "PT14S")),
            ("time", "DataOrigin", ("PREDICTED", "SIMULATED")),
        ):
            for value in values:
                with self.subTest(field=field, value=value):
                    self.reset()
                    setattr(getattr(self, role), field, value)
                    self.rejected()
        self.reset()
        self.root("IfcTask", IsMilestone=False, TaskTime=self.time)
        self.rejected()

    def test_only_whole_second_utc_actuals(self):
        for field, stamp in (("ActualStart", START), ("ActualFinish", FINISH)):
            for value in (
                None,
                "",
                stamp[:10],
                stamp[:-1],
                stamp[:-1] + "+00:00",
                stamp[:-1] + ".000Z",
                stamp[:-1] + "z",
                stamp + " ",
                stamp.replace("T", " "),
                stamp.replace("-02-", "-2-"),
                stamp[:11] + "24:00:00Z",
                stamp[:17] + "60Z",
                "2024-02-30" + stamp[10:],
            ):
                with self.subTest(field=field, value=value):
                    self.reset()
                    setattr(self.time, field, value)
                    self.rejected()
        self.reset()
        self.time.ActualStart, self.time.ActualFinish = FINISH, START
        self.rejected()


if __name__ == "__main__":
    unittest.main()
