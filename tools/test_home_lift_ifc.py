"""Verify the reviewed access doors and panels of one IFC4 residential lift room."""

import importlib.util
import unittest

from home_lift_ifc import home_lift

ROOM = "0000000000000000000030"
SHAFT = "0000000000000000000031"
DOOR = "0000000000000000000040"
SPARE = "0000000000000000000041"
PANEL = "0000000000000000000042"
LANDING = "0000000000000000000043"

STEP = """ISO-10303-21;
HEADER;
FILE_DESCRIPTION(('ViewDefinition [DesignTransferView]'),'2;1');
FILE_NAME('home-lift.ifc','2026-12-29T00:00:00',('Test'),('Test'),'Test','Test','');
FILE_SCHEMA(('IFC4'));
ENDSEC;
DATA;
#1=IFCPROJECT('0000000000000000000001',$,'Synthetic survey',$,$,$,$,$,$);
#22=IFCBUILDING('0000000000000000000022',$,'House',$,$,$,$,$,.ELEMENT.,$,$,$);
#23=IFCBUILDINGSTOREY('0000000000000000000023',$,'Ground',$,$,$,$,$,.ELEMENT.,0.);
#25=IFCRELAGGREGATES('0000000000000000000025',$,$,$,#22,(#23));
#30=IFCSPACE('0000000000000000000030',$,'Room',$,'HomeLiftMachineRoom',$,$,$,.ELEMENT.,.USERDEFINED.,$);
#31=IFCSPACE('0000000000000000000031',$,'Shaft',$,'HomeLiftHoistway',$,$,$,.ELEMENT.,.USERDEFINED.,$);
#32=IFCSPACE('0000000000000000000032',$,'Hall',$,$,$,$,$,.ELEMENT.,.INTERNAL.,$);
#33=IFCRELAGGREGATES('0000000000000000000033',$,$,$,#23,(#30,#31,#32));
#40=IFCDOOR('0000000000000000000040',$,'Door',$,$,$,$,$,$,$,.DOOR.,.SINGLE_SWING_LEFT.,$);
#41=IFCDOOR('0000000000000000000041',$,'Spare',$,$,$,$,$,$,$,.DOOR.,.SINGLE_SWING_LEFT.,$);
#42=IFCDOOR('0000000000000000000042',$,'Panel',$,'LiftAccessPanel',$,$,$,$,$,.USERDEFINED.,.NOTDEFINED.,$);
#43=IFCDOOR('0000000000000000000043',$,'Landing',$,'LiftLandingDoor',$,$,$,$,$,.USERDEFINED.,.NOTDEFINED.,$);
#44=IFCWALL('0000000000000000000044',$,'Wall',$,$,$,$,$,.STANDARD.);
#45=IFCRELCONTAINEDINSPATIALSTRUCTURE('0000000000000000000045',$,$,$,(#40,#41,#42,#43,#44),#23);
#50=IFCRELSPACEBOUNDARY('0000000000000000000050',$,$,$,#30,#40,$,.PHYSICAL.,.INTERNAL.);
#51=IFCRELSPACEBOUNDARY('0000000000000000000051',$,$,$,#30,#44,$,.PHYSICAL.,.INTERNAL.);
#52=IFCRELSPACEBOUNDARY('0000000000000000000052',$,$,$,#31,#42,$,.PHYSICAL.,.INTERNAL.);
#53=IFCRELSPACEBOUNDARY('0000000000000000000053',$,$,$,#31,#43,$,.PHYSICAL.,.INTERNAL.);
#54=IFCRELSPACEBOUNDARY('0000000000000000000054',$,$,$,#31,#44,$,.PHYSICAL.,.INTERNAL.);
#55=IFCRELSPACEBOUNDARY('0000000000000000000055',$,$,$,#32,#41,$,.PHYSICAL.,.INTERNAL.);
#60=IFCPROPERTYSINGLEVALUE('Lockable',$,IFCBOOLEAN(.T.),$);
#61=IFCPROPERTYSET('0000000000000000000061',$,'OregonHomeLiftAccess',$,(#60));
#62=IFCRELDEFINESBYPROPERTIES('0000000000000000000062',$,$,$,(#40),#61);
#63=IFCPROPERTYSINGLEVALUE('Lockable',$,IFCBOOLEAN(.F.),$);
#64=IFCPROPERTYSET('0000000000000000000064',$,'OregonHomeLiftAccess',$,(#63));
#65=IFCRELDEFINESBYPROPERTIES('0000000000000000000065',$,$,$,(#41),#64);
#66=IFCPROPERTYSINGLEVALUE('InCeiling',$,IFCBOOLEAN(.F.),$);
#67=IFCPROPERTYSET('0000000000000000000067',$,'OregonHomeLiftAccess',$,(#66));
#68=IFCRELDEFINESBYPROPERTIES('0000000000000000000068',$,$,$,(#42),#67);
ENDSEC;
END-ISO-10303-21;
"""


@unittest.skipUnless(
    importlib.util.find_spec("ifcopenshell"), "optional IFC dependency"
)
class HomeLift(unittest.TestCase):
    def setUp(self):
        import ifcopenshell

        self.model = ifcopenshell.file.from_string(STEP)
        self.subject = ROOM
        self.entry = {
            "edition": "2024 Oregon Elevator Specialty Code",
            "recordRef": "PRIVATE-ROOM",
            "source": "PRIVATE-PROJECT",
            "scopeConfirmed": True,
            "exceptionsCleared": True,
            "recordConfirmed": True,
            "inventoryConfirmed": True,
            "accessConfirmed": True,
            "access": [DOOR],
        }

    def measure(self):
        self.trace = {}
        return home_lift(self.model.by_guid(self.subject), self.entry, self.trace)

    def rejected(self):
        with self.assertRaises(ValueError):
            self.measure()

    def hoistway(self):
        self.subject = SHAFT
        self.entry["access"] = [PANEL]

    def value(self, step_id, value):
        self.model[step_id].NominalValue = self.model.create_entity(
            "IfcBoolean", value
        )

    def test_machine_room(self):
        self.assertEqual(
            self.measure(),
            {"roomKind": "machineRoom", "hasDoor": True, "doorsLockable": True},
        )
        self.assertEqual(
            self.trace,
            {
                "room": ROOM,
                "roomKind": "machineRoom",
                "access": [{"id": DOOR, "lockable": True}],
            },
        )
        self.value(60, False)
        self.assertEqual(
            self.measure(),
            {"roomKind": "machineRoom", "hasDoor": True, "doorsLockable": False},
        )

    def test_hoistway(self):
        self.hoistway()
        self.assertEqual(
            self.measure(),
            {"roomKind": "hoistway", "panelsPresent": True, "ceilingPanel": False},
        )
        self.assertEqual(
            self.trace,
            {
                "room": SHAFT,
                "roomKind": "hoistway",
                "access": [{"id": PANEL, "inCeiling": False}],
                "landingDoors": [LANDING],
            },
        )
        self.value(66, True)
        self.assertTrue(self.measure()["ceilingPanel"])

    def test_every_machine_room_door(self):
        self.model[55].RelatingSpace = self.model[30]
        self.rejected()
        self.entry["access"] = [SPARE, DOOR]
        self.assertEqual(
            self.measure(),
            {"roomKind": "machineRoom", "hasDoor": True, "doorsLockable": None},
        )
        self.value(63, True)
        self.assertTrue(self.measure()["doorsLockable"])
        self.entry["access"] = [SPARE]
        self.rejected()

    def test_confirmed_empty_machine_room(self):
        self.entry["access"] = []
        self.rejected()
        self.model.remove(self.model[50])
        self.assertEqual(
            self.measure(),
            {"roomKind": "machineRoom", "hasDoor": False, "doorsLockable": False},
        )
        self.assertEqual(self.trace["access"], [])
        self.entry["accessConfirmed"] = False
        self.rejected()

    def test_confirmed_empty_hoistway(self):
        self.hoistway()
        self.entry["access"] = []
        self.rejected()
        self.model.remove(self.model[52])
        # The panel now bounds no space, so it could still belong to the hoistway.
        self.rejected()
        self.model[42].ObjectType = None
        self.model[42].PredefinedType = "DOOR"
        self.assertEqual(
            self.measure(),
            {"roomKind": "hoistway", "panelsPresent": False, "ceilingPanel": False},
        )
        self.assertEqual(self.trace["landingDoors"], [LANDING])

    def test_any_ceiling_panel(self):
        self.hoistway()
        panel = self.model.create_entity(
            "IfcDoor",
            GlobalId="0000000000000000000070",
            ObjectType="LiftAccessPanel",
            PredefinedType="USERDEFINED",
        )
        self.model.create_entity(
            "IfcRelSpaceBoundary",
            GlobalId="0000000000000000000071",
            RelatingSpace=self.model[31],
            RelatedBuildingElement=panel,
            PhysicalOrVirtualBoundary="PHYSICAL",
            InternalOrExternalBoundary="INTERNAL",
        )
        self.rejected()
        self.entry["access"] = [PANEL, panel.GlobalId]
        # The second panel has no recorded position.
        self.rejected()
        prop = self.model.create_entity(
            "IfcPropertySingleValue",
            Name="InCeiling",
            NominalValue=self.model.create_entity("IfcBoolean", True),
        )
        self.model.create_entity(
            "IfcRelDefinesByProperties",
            GlobalId="0000000000000000000072",
            RelatedObjects=[panel],
            RelatingPropertyDefinition=self.model.create_entity(
                "IfcPropertySet",
                GlobalId="0000000000000000000073",
                Name="OregonHomeLiftAccess",
                HasProperties=[prop],
            ),
        )
        self.assertEqual(
            self.measure(),
            {"roomKind": "hoistway", "panelsPresent": True, "ceilingPanel": True},
        )

    def test_hoistway_door_classification(self):
        self.hoistway()
        # A landing door is never an access panel, whatever the reviewer lists.
        self.entry["access"] = [PANEL, LANDING]
        self.rejected()
        self.entry["access"] = [PANEL]
        for label in ("liftlandingdoor", "Lift Landing Door", "LandingDoor", None):
            self.model[43].ObjectType = label
            self.rejected()
        self.model[43].ObjectType = "LiftLandingDoor"
        self.model[43].PredefinedType = "DOOR"
        self.rejected()
        self.model[43].PredefinedType = "USERDEFINED"
        self.model[42].PredefinedType = "TRAPDOOR"
        self.rejected()
        self.model[42].PredefinedType = "USERDEFINED"
        self.model[42].ObjectType = "liftaccesspanel"
        self.rejected()
        self.model[42].ObjectType = "LiftAccessPanel"
        # An unclassified door on a hoistway is neither excluded nor read.
        self.model[55].RelatingSpace = self.model[31]
        self.rejected()
        self.entry["access"] = [PANEL, SPARE]
        self.rejected()

    def test_landing_door_carries_no_access_record(self):
        self.hoistway()
        self.model[65].RelatedObjects = (self.model[43],)
        self.rejected()

    def test_classified_door_on_machine_room(self):
        for label in ("LiftAccessPanel", "LiftLandingDoor"):
            self.model[40].ObjectType = label
            self.model[40].PredefinedType = "USERDEFINED"
            self.rejected()
        self.model[40].ObjectType = "Fire door"
        self.assertTrue(self.measure()["doorsLockable"])

    def test_wrong_property_for_room(self):
        self.model[60].Name = "InCeiling"
        self.rejected()
        self.model[60].Name = "lockable"
        self.rejected()
        self.model[60].Name = "Lockable"
        self.hoistway()
        self.model[66].Name = "Lockable"
        self.rejected()

    def test_property_value(self):
        for value in (
            self.model.create_entity("IfcLogical", True),
            self.model.create_entity("IfcLogical", "UNKNOWN"),
            self.model.create_entity("IfcLabel", "TRUE"),
            self.model.create_entity("IfcInteger", 1),
            None,
        ):
            self.model[60].NominalValue = value
            self.rejected()
        self.value(60, True)
        self.measure()
        self.model[60].Unit = self.model.create_entity(
            "IfcSIUnit", UnitType="LENGTHUNIT", Name="METRE"
        )
        self.rejected()

    def test_property_set(self):
        self.model[61].Name = "oregonhomeliftaccess"
        self.rejected()
        self.model[61].Name = "OregonHomeLiftAccess"
        self.model[61].HasProperties = (
            self.model[60],
            self.model.create_entity(
                "IfcPropertySingleValue",
                Name="InCeiling",
                NominalValue=self.model.create_entity("IfcBoolean", False),
            ),
        )
        self.rejected()
        self.model[61].HasProperties = (self.model[60],)
        self.measure()
        self.model.remove(self.model[62])
        self.rejected()

    def test_duplicate_property_set(self):
        self.model[65].RelatedObjects = (self.model[40],)
        self.rejected()

    def test_shared_property_set(self):
        self.model[62].RelatedObjects = (self.model[40], self.model[41])
        self.rejected()
        self.model[62].RelatedObjects = (self.model[40],)
        self.model[64].HasProperties = (self.model[60],)
        self.rejected()

    def test_type_override(self):
        style = self.model.create_entity(
            "IfcDoorType",
            GlobalId="0000000000000000000070",
            PredefinedType="DOOR",
            OperationType="SINGLE_SWING_LEFT",
        )
        self.model.create_entity(
            "IfcRelDefinesByType",
            GlobalId="0000000000000000000071",
            RelatedObjects=[self.model[40]],
            RelatingType=style,
        )
        self.rejected()

    def test_boundaries(self):
        self.model[50].PhysicalOrVirtualBoundary = "VIRTUAL"
        self.rejected()
        self.model[50].PhysicalOrVirtualBoundary = "PHYSICAL"
        self.model[51].RelatedBuildingElement = None
        self.rejected()
        self.model[51].RelatedBuildingElement = self.model.create_entity(
            "IfcVirtualElement", GlobalId="0000000000000000000070"
        )
        self.rejected()
        self.model[51].RelatedBuildingElement = self.model[44]
        self.measure()
        # Two boundaries to one door leave the door count unresolved.
        self.model[51].RelatedBuildingElement = self.model[40]
        self.rejected()

    def test_decomposed_door(self):
        self.model.create_entity(
            "IfcRelAggregates",
            GlobalId="0000000000000000000070",
            RelatingObject=self.model[40],
            RelatedObjects=[self.model[41]],
        )
        self.rejected()

    def test_names_are_not_read(self):
        self.model[40].Name = "Unlockable ceiling hatch"
        self.model[40].Description = "No lock"
        self.model[30].Name = "Hoistway"
        self.assertEqual(
            self.measure(),
            {"roomKind": "machineRoom", "hasDoor": True, "doorsLockable": True},
        )

    def test_room(self):
        for label in ("homeliftmachineroom", "MachineRoom", "Hoistway", None):
            self.model[30].ObjectType = label
            self.rejected()
        self.model[30].ObjectType = "HomeLiftMachineRoom"
        self.model[30].PredefinedType = "INTERNAL"
        self.rejected()
        self.model[30].PredefinedType = "USERDEFINED"
        self.model[30].CompositionType = "PARTIAL"
        self.rejected()
        self.model[30].CompositionType = "ELEMENT"
        self.model.create_entity(
            "IfcRelAggregates",
            GlobalId="0000000000000000000070",
            RelatingObject=self.model[30],
            RelatedObjects=[self.model[32]],
        )
        self.rejected()

    def test_other_objects(self):
        for guid in (DOOR, "0000000000000000000032"):
            with self.assertRaises(ValueError):
                home_lift(self.model.by_guid(guid), self.entry, {})

    def test_identity(self):
        self.model[41].GlobalId = DOOR
        self.rejected()
        self.model[41].GlobalId = SPARE
        self.model[61].GlobalId = "short"
        self.rejected()
        self.model[61].GlobalId = "0000000000000000000061"
        self.model[50].GlobalId = "0000000000000000000051"
        self.rejected()

    def test_schema(self):
        import ifcopenshell

        for schema in ("IFC2X3", "IFC4X3"):
            room = ifcopenshell.file(schema=schema).create_entity(
                "IfcSpace",
                GlobalId=ROOM,
                ObjectType="HomeLiftMachineRoom",
                CompositionType="ELEMENT",
            )
            self.entry["access"] = []
            with self.assertRaises(ValueError):
                home_lift(room, self.entry, {})

    def test_access(self):
        for invalid in (None, [], [SPARE], [DOOR, DOOR], [DOOR, SPARE], [None], DOOR):
            self.entry["access"] = invalid
            self.rejected()

    def test_entry(self):
        for key in ("access", "accessConfirmed"):
            original = self.entry.pop(key)
            self.rejected()
            self.entry[key] = original
        for key, values in {
            "accessConfirmed": (False, 1, "true", None),
            "scopeConfirmed": ("yes",),
            "roomKind": ("machineRoom",),
            "hasDoor": (True,),
            "doorsLockable": (True,),
            "panelsPresent": (False,),
            "ceilingPanel": (False,),
            "doors": ([DOOR],),
            "doorsConfirmed": (True,),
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
            home_lift(self.model.by_guid(ROOM), None, {})


if __name__ == "__main__":
    unittest.main()
