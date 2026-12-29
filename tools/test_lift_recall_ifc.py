"""Verify the reviewed recall detection and sprinkler inventory of one IFC4 lift space."""

import importlib.util
import unittest

from lift_recall_ifc import lift_recall

SPACE = "0000000000000000000030"
OTHER = "0000000000000000000031"
SMOKE = "0000000000000000000050"
HEAT = "0000000000000000000051"
SPRINKLER = "0000000000000000000052"

STEP = """ISO-10303-21;
HEADER;
FILE_DESCRIPTION(('ViewDefinition [DesignTransferView]'),'2;1');
FILE_NAME('lift-recall.ifc','2026-12-29T00:00:00',('Test'),('Test'),'Test','Test','');
FILE_SCHEMA(('IFC4'));
ENDSEC;
DATA;
#1=IFCPROJECT('0000000000000000000001',$,'Synthetic survey',$,$,$,$,$,$);
#22=IFCBUILDING('0000000000000000000022',$,'Tower',$,$,$,$,$,.ELEMENT.,$,$,$);
#23=IFCBUILDINGSTOREY('0000000000000000000023',$,'Roof',$,$,$,$,$,.ELEMENT.,0.);
#25=IFCRELAGGREGATES('0000000000000000000025',$,$,$,#22,(#23));
#30=IFCSPACE('0000000000000000000030',$,'Room',$,'MachineRoom',$,$,$,.ELEMENT.,.USERDEFINED.,$);
#31=IFCSPACE('0000000000000000000031',$,'Corridor',$,$,$,$,$,.ELEMENT.,.INTERNAL.,$);
#32=IFCRELAGGREGATES('0000000000000000000032',$,$,$,#23,(#30,#31));
#40=IFCCONTROLLER('0000000000000000000040',$,'Unit A',$,$,$,$,$,.PROGRAMMABLE.);
#50=IFCSENSOR('0000000000000000000050',$,'Device A',$,$,$,$,$,.SMOKESENSOR.);
#51=IFCSENSOR('0000000000000000000051',$,'Device B',$,$,$,$,$,.HEATSENSOR.);
#52=IFCFIRESUPPRESSIONTERMINAL('0000000000000000000052',$,'Device C',$,$,$,$,$,.SPRINKLER.);
#53=IFCRELCONTAINEDINSPATIALSTRUCTURE('0000000000000000000053',$,$,$,(#40,#50,#51,#52),#30);
#54=IFCSENSOR('0000000000000000000054',$,'Device D',$,$,$,$,$,.SMOKESENSOR.);
#55=IFCSENSOR('0000000000000000000055',$,'Device E',$,$,$,$,$,.FIRESENSOR.);
#56=IFCRELCONTAINEDINSPATIALSTRUCTURE('0000000000000000000056',$,$,$,(#54,#55),#31);
#57=IFCSENSORTYPE('0000000000000000000057',$,'Type A',$,$,$,$,$,$,.SMOKESENSOR.);
ENDSEC;
END-ISO-10303-21;
"""


@unittest.skipUnless(
    importlib.util.find_spec("ifcopenshell"), "optional IFC dependency"
)
class LiftRecall(unittest.TestCase):
    def setUp(self):
        import ifcopenshell

        self.model = ifcopenshell.file.from_string(STEP)
        self.entry = {
            "edition": "2024 Oregon Elevator Specialty Code",
            "recordRef": "PRIVATE-SPACE",
            "source": "PRIVATE-PROJECT",
            "scopeConfirmed": True,
            "exceptionsCleared": True,
            "recordConfirmed": True,
            "inventoryConfirmed": True,
            "devicesConfirmed": True,
            "devices": [SMOKE, HEAT, SPRINKLER],
            "recall": [SMOKE, HEAT],
        }

    def measure(self):
        self.trace = {}
        return lift_recall(self.model.by_guid(SPACE), self.entry, self.trace)

    def rejected(self):
        with self.assertRaises(ValueError):
            self.measure()

    def relate(self, kind, number, **attributes):
        return self.model.create_entity(
            kind, GlobalId=f"{number:022d}", **attributes
        )

    def contain(self, *numbers):
        self.model[53].RelatedElements = tuple(self.model[n] for n in numbers)

    def test_reading(self):
        self.assertEqual(
            self.measure(),
            {
                "spaceKind": "machineRoom",
                "sprinklersPresent": True,
                "smokePresent": True,
                "otherAutomaticPresent": True,
            },
        )
        self.assertEqual(
            self.trace,
            {
                "space": SPACE,
                "spaceKind": "machineRoom",
                "devices": [
                    {"id": SMOKE, "kind": "smoke"},
                    {"id": HEAT, "kind": "heat"},
                    {"id": SPRINKLER, "kind": "sprinkler"},
                ],
                "recall": [SMOKE, HEAT],
            },
        )

    def test_space_kind(self):
        for designation, kind in {
            "LiftLobby": "lobby",
            "MachineRoom": "machineRoom",
            "MachinerySpace": "machinerySpace",
            "ControlSpace": "controlSpace",
            "ControlRoom": "controlRoom",
            "LiftHoistway": "hoistway",
        }.items():
            self.model[30].ObjectType = designation
            self.assertEqual(self.measure()["spaceKind"], kind)
        for designation in ("liftlobby", "Lift Lobby", "Hoistway", "Lobby", None):
            self.model[30].ObjectType = designation
            self.rejected()
        self.model[30].ObjectType = "LiftLobby"
        self.model[30].PredefinedType = "INTERNAL"
        self.rejected()
        self.model[30].PredefinedType = "USERDEFINED"
        self.model[30].CompositionType = "PARTIAL"
        self.rejected()

    def test_only_confirmed_recall_counts(self):
        for recall, smoke, other in (
            ([], False, False),
            ([SMOKE], True, False),
            ([HEAT], False, True),
            ([HEAT, SMOKE], True, True),
        ):
            self.entry["recall"] = recall
            result = self.measure()
            self.assertEqual(result["smokePresent"], smoke)
            self.assertEqual(result["otherAutomaticPresent"], other)
            self.assertTrue(result["sprinklersPresent"])

    def test_empty_inventory(self):
        self.contain(40)
        self.rejected()
        self.entry["devices"] = []
        self.rejected()
        self.entry["recall"] = []
        self.assertEqual(
            self.measure(),
            {
                "spaceKind": "machineRoom",
                "sprinklersPresent": False,
                "smokePresent": False,
                "otherAutomaticPresent": False,
            },
        )
        self.assertEqual(self.trace["devices"], [])
        self.model[53].RelatingStructure = self.model[31]
        self.measure()

    def test_sprinklers(self):
        self.contain(40, 50, 51)
        self.entry["devices"] = [SMOKE, HEAT]
        self.assertFalse(self.measure()["sprinklersPresent"])
        self.contain(40, 52)
        self.entry["devices"] = [SPRINKLER]
        self.entry["recall"] = []
        self.assertEqual(
            self.measure(),
            {
                "spaceKind": "machineRoom",
                "sprinklersPresent": True,
                "smokePresent": False,
                "otherAutomaticPresent": False,
            },
        )

    def test_devices(self):
        for invalid in (
            None,
            SMOKE,
            [],
            [SMOKE, HEAT],
            [SMOKE, HEAT, SPRINKLER, SPRINKLER],
            [SMOKE, HEAT, SPRINKLER, "0000000000000000000040"],
            [SMOKE, HEAT, SPRINKLER, "0000000000000000000054"],
            [SMOKE, HEAT, None],
            [{"id": SMOKE}, HEAT, SPRINKLER],
            (SMOKE, HEAT, SPRINKLER),
        ):
            self.entry["devices"] = invalid
            self.rejected()
        self.entry["devices"] = [SPRINKLER, HEAT, SMOKE]
        self.measure()

    def test_recall(self):
        for invalid in (
            None,
            SMOKE,
            [SPRINKLER],
            [SMOKE, SPRINKLER],
            [SMOKE, SMOKE],
            ["0000000000000000000054"],
            ["0000000000000000000040"],
            [None],
            (SMOKE,),
        ):
            self.entry["recall"] = invalid
            self.rejected()

    def test_unsupported_devices(self):
        for kind in ("FIRESENSOR", "COSENSOR", "USERDEFINED", "NOTDEFINED", None):
            self.model[51].PredefinedType = kind
            self.rejected()
        self.model[51].PredefinedType = "HEATSENSOR"
        for kind in ("FIREHYDRANT", "HOSEREEL", "USERDEFINED", "NOTDEFINED", None):
            self.model[52].PredefinedType = kind
            self.rejected()
        self.model[52].PredefinedType = "SPRINKLER"
        self.measure()
        # An unsupported device is rejected even where the reviewer omits it.
        self.contain(40, 50, 51, 52, 55)
        self.rejected()
        self.entry["devices"].append("0000000000000000000055")
        self.rejected()

    def test_other_elements_are_not_inventoried(self):
        alarm = self.relate("IfcAlarm", 70, PredefinedType="BELL")
        self.contain(40, 50, 51, 52)
        self.relate(
            "IfcRelContainedInSpatialStructure",
            71,
            RelatedElements=[alarm],
            RelatingStructure=self.model[30],
        )
        self.measure()
        self.entry["devices"].append(alarm.GlobalId)
        self.rejected()

    def test_names_are_not_read(self):
        self.model[51].Name = "Smoke detector"
        self.model[51].Description = "Phase I recall"
        self.model[51].ObjectType = "SMOKESENSOR"
        self.entry["recall"] = [HEAT]
        result = self.measure()
        self.assertFalse(result["smokePresent"])
        self.assertTrue(result["otherAutomaticPresent"])

    def test_device_type(self):
        link = self.relate(
            "IfcRelDefinesByType",
            70,
            RelatedObjects=[self.model[50]],
            RelatingType=self.model[57],
        )
        self.measure()
        self.model[57].PredefinedType = "HEATSENSOR"
        self.rejected()
        self.model[57].PredefinedType = "SMOKESENSOR"
        link.RelatedObjects = (self.model[52],)
        self.rejected()
        link.RelatedObjects = (self.model[50],)
        self.relate(
            "IfcRelDefinesByType",
            71,
            RelatedObjects=[self.model[50]],
            RelatingType=self.relate(
                "IfcSensorType", 72, PredefinedType="SMOKESENSOR"
            ),
        )
        self.rejected()

    def test_multiple_containment(self):
        self.model[56].RelatedElements = (
            self.model[54],
            self.model[55],
            self.model[51],
        )
        self.rejected()

    def test_split_containment(self):
        self.contain(40, 50, 51)
        self.rejected()
        link = self.relate(
            "IfcRelContainedInSpatialStructure",
            70,
            RelatedElements=[self.model[52]],
            RelatingStructure=self.model[30],
        )
        self.measure()
        link.RelatedElements = (self.model[52], self.model[51])
        self.rejected()

    def test_referenced_device(self):
        link = self.relate(
            "IfcRelReferencedInSpatialStructure",
            70,
            RelatedElements=[self.model[54]],
            RelatingStructure=self.model[30],
        )
        self.rejected()
        self.entry["devices"].append("0000000000000000000054")
        self.rejected()
        self.entry["devices"].pop()
        link.RelatedElements = (self.model[51],)
        link.RelatingStructure = self.model[31]
        self.rejected()
        # Referencing something other than a device does not disturb the inventory.
        link.RelatedElements = (self.model[40],)
        self.measure()

    def test_nested_device(self):
        link = self.relate(
            "IfcRelNests",
            70,
            RelatingObject=self.model[40],
            RelatedObjects=[self.model[54]],
        )
        # The corridor sensor remains contained there, yet its host is in the room.
        self.rejected()
        self.model[56].RelatedElements = (self.model[55],)
        self.rejected()
        link.RelatedObjects = (self.model[51],)
        self.rejected()
        link.RelatingObject = self.model[51]
        link.RelatedObjects = (self.model[40],)
        self.rejected()

    def test_aggregated_device(self):
        self.model[56].RelatedElements = (self.model[55],)
        self.measure()
        outer = self.relate("IfcElementAssembly", 70)
        inner = self.relate("IfcElementAssembly", 71)
        self.relate(
            "IfcRelAggregates", 72, RelatingObject=outer, RelatedObjects=[inner]
        )
        self.relate(
            "IfcRelAggregates",
            73,
            RelatingObject=inner,
            RelatedObjects=[self.model[54]],
        )
        self.measure()
        self.contain(40, 50, 51, 52, self.model.by_guid(outer.GlobalId).id())
        self.rejected()

    def test_subdivided_space(self):
        self.relate(
            "IfcRelAggregates",
            70,
            RelatingObject=self.model[30],
            RelatedObjects=[self.model[31]],
        )
        self.rejected()

    def test_other_objects(self):
        with self.assertRaises(ValueError):
            lift_recall(self.model.by_guid(SMOKE), self.entry, {})
        self.entry["devices"] = ["0000000000000000000054", "0000000000000000000055"]
        self.entry["recall"] = []
        with self.assertRaises(ValueError):
            lift_recall(self.model.by_guid(OTHER), self.entry, {})

    def test_identity(self):
        self.model[51].GlobalId = SMOKE
        self.rejected()
        self.model[51].GlobalId = HEAT
        self.model[54].GlobalId = SPRINKLER
        self.rejected()
        self.model[54].GlobalId = "0000000000000000000054"
        self.model[53].GlobalId = "short"
        self.rejected()

    def test_entry(self):
        for key in ("devicesConfirmed", "devices", "recall"):
            original = self.entry.pop(key)
            self.rejected()
            self.entry[key] = original
        for key, values in {
            "devicesConfirmed": (False, 1, "true", None),
            "scopeConfirmed": ("yes",),
            "recallConfirmed": (True,),
            "spaceKind": ("lobby",),
            "sprinklersPresent": (False,),
            "smokePresent": (True,),
            "otherAutomaticPresent": (True,),
            "sprinklers": ([],),
        }.items():
            original = self.entry.get(key)
            for value in values:
                self.entry[key] = value
                self.rejected()
            if original is None:
                del self.entry[key]
            else:
                self.entry[key] = original
        self.measure()
        with self.assertRaises(ValueError):
            lift_recall(self.model.by_guid(SPACE), None, {})

    def test_schema(self):
        import ifcopenshell

        self.entry["devices"] = self.entry["recall"] = []
        for schema, valid in (("IFC4", True), ("IFC4X3", False)):
            model = ifcopenshell.file(schema=schema)
            space = model.create_entity(
                "IfcSpace",
                GlobalId=SPACE,
                ObjectType="LiftHoistway",
                CompositionType="ELEMENT",
                PredefinedType="USERDEFINED",
            )
            if valid:
                self.assertEqual(
                    lift_recall(space, self.entry, {})["spaceKind"], "hoistway"
                )
            else:
                with self.assertRaises(ValueError):
                    lift_recall(space, self.entry, {})


if __name__ == "__main__":
    unittest.main()
