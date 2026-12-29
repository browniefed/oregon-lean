"""Verify the reviewed equipment roles and door signs of one IFC4 lift room."""

import importlib.util
import unittest

from lift_room_ifc import lift_room

ROOM = "0000000000000000000030"
DOOR = "0000000000000000000040"
HATCH = "0000000000000000000041"
CONTROLLER = "0000000000000000000050"
RELAY = "0000000000000000000051"
SIGN = "0000000000000000000060"

STEP = """ISO-10303-21;
HEADER;
FILE_DESCRIPTION(('ViewDefinition [DesignTransferView]'),'2;1');
FILE_NAME('lift-room.ifc','2026-12-29T00:00:00',('Test'),('Test'),'Test','Test','');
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
#40=IFCDOOR('0000000000000000000040',$,'Door',$,$,$,$,$,$,$,.DOOR.,.SINGLE_SWING_LEFT.,$);
#41=IFCDOOR('0000000000000000000041',$,'Hatch',$,$,$,$,$,$,$,.DOOR.,.SINGLE_SWING_LEFT.,$);
#42=IFCWALL('0000000000000000000042',$,'Wall',$,$,$,$,$,.STANDARD.);
#43=IFCRELCONTAINEDINSPATIALSTRUCTURE('0000000000000000000043',$,$,$,(#40,#41,#42),#23);
#44=IFCRELSPACEBOUNDARY('0000000000000000000044',$,$,$,#30,#40,$,.PHYSICAL.,.INTERNAL.);
#45=IFCRELSPACEBOUNDARY('0000000000000000000045',$,$,$,#30,#42,$,.PHYSICAL.,.INTERNAL.);
#46=IFCRELSPACEBOUNDARY('0000000000000000000046',$,$,$,#31,#41,$,.PHYSICAL.,.INTERNAL.);
#50=IFCCONTROLLER('0000000000000000000050',$,'Unit A',$,$,$,$,$,.PROGRAMMABLE.);
#51=IFCSWITCHINGDEVICE('0000000000000000000051',$,'Unit B',$,$,$,$,$,.RELAY.);
#52=IFCRELCONTAINEDINSPATIALSTRUCTURE('0000000000000000000052',$,$,$,(#50,#51),#30);
#60=IFCANNOTATION('0000000000000000000060',$,'Sign',$,'LiftRoomSign',$,$);
#61=IFCRELASSIGNSTOPRODUCT('0000000000000000000061',$,$,$,(#60),$,#40);
#62=IFCRELCONTAINEDINSPATIALSTRUCTURE('0000000000000000000062',$,$,$,(#60),#31);
ENDSEC;
END-ISO-10303-21;
"""


@unittest.skipUnless(
    importlib.util.find_spec("ifcopenshell"), "optional IFC dependency"
)
class LiftRoom(unittest.TestCase):
    def setUp(self):
        import ifcopenshell

        self.model = ifcopenshell.file.from_string(STEP)
        self.entry = {
            "edition": "2024 Oregon Elevator Specialty Code",
            "recordRef": "PRIVATE-ROOM",
            "source": "PRIVATE-PROJECT",
            "scopeConfirmed": True,
            "exceptionsCleared": True,
            "recordConfirmed": True,
            "inventoryConfirmed": True,
            "equipment": [
                {"id": CONTROLLER, "role": "elevator"},
                {"id": RELAY, "role": "exclusiveElevatorSecurityRelay"},
            ],
            "equipmentConfirmed": True,
            "doors": [DOOR],
            "doorsConfirmed": True,
            "signsConfirmed": True,
        }

    def measure(self):
        self.trace = {}
        return lift_room(self.model.by_guid(ROOM), self.entry, self.trace)

    def rejected(self):
        with self.assertRaises(ValueError):
            self.measure()

    def role(self, role):
        self.entry["equipment"][1]["role"] = role
        return self.measure()

    def test_reading(self):
        self.assertEqual(
            self.measure(),
            {
                "roomKind": "machineRoom",
                "unrelatedPresent": False,
                "prohibitedSecurityPresent": False,
                "allDoorsSigned": True,
            },
        )
        self.assertEqual(self.trace["room"], ROOM)
        self.assertEqual(self.trace["doors"], [{"id": DOOR, "signs": [SIGN]}])
        self.assertEqual(self.trace["equipment"], self.entry["equipment"])

    def test_room_kind(self):
        for designation, kind in {
            "MachinerySpace": "machinerySpace",
            "ControlSpace": "controlSpace",
            "ControlRoom": "controlRoom",
        }.items():
            self.model[30].ObjectType = designation
            self.assertEqual(self.measure()["roomKind"], kind)
        for designation in ("machineroom", "Machine Room", "Hoistway", None):
            self.model[30].ObjectType = designation
            self.rejected()
        self.model[30].ObjectType = "MachineRoom"
        self.model[30].PredefinedType = "INTERNAL"
        self.rejected()
        self.model[30].PredefinedType = "USERDEFINED"
        self.model[30].CompositionType = "PARTIAL"
        self.rejected()

    def test_hidden_equipment(self):
        self.model.create_entity(
            "IfcRelAggregates",
            GlobalId="0000000000000000000080",
            RelatingObject=self.model[50],
            RelatedObjects=[self.model[42]],
        )
        self.rejected()

    def test_conflicting_sign_reference(self):
        self.model.create_entity(
            "IfcRelReferencedInSpatialStructure",
            GlobalId="0000000000000000000081",
            RelatedElements=[self.model[60]],
            RelatingStructure=self.model[30],
        )
        self.rejected()

    def test_other_objects(self):
        with self.assertRaises(ValueError):
            lift_room(self.model.by_guid(DOOR), self.entry, {})
        with self.assertRaises(ValueError):
            lift_room(self.model.by_guid("0000000000000000000031"), self.entry, {})

    def test_roles(self):
        for role, unrelated, prohibited in (
            ("elevator", False, False),
            ("exclusiveElevatorSecurityInterface", False, False),
            ("unrelated", True, False),
            ("security", False, True),
        ):
            result = self.role(role)
            self.assertEqual(result["unrelatedPresent"], unrelated)
            self.assertEqual(result["prohibitedSecurityPresent"], prohibited)
            self.assertTrue(result["allDoorsSigned"])
        self.entry["equipment"][0]["role"] = "unrelated"
        result = self.role("security")
        self.assertTrue(result["unrelatedPresent"])
        self.assertTrue(result["prohibitedSecurityPresent"])
        for role in ("securityRelay", "Elevator", "", None, True):
            self.entry["equipment"][1]["role"] = role
            self.rejected()

    def test_names_are_not_read(self):
        self.model[50].Name = "Security camera recorder"
        self.model[50].Description = "Unrelated storage"
        self.model[60].Name = "No entry"
        self.model[60].Description = None
        result = self.measure()
        self.assertFalse(result["unrelatedPresent"])
        self.assertFalse(result["prohibitedSecurityPresent"])
        self.assertTrue(result["allDoorsSigned"])

    def test_inventory(self):
        controller, relay = self.entry["equipment"]
        for invalid in (
            [],
            None,
            [controller],
            [controller, relay, relay],
            [controller, relay, {"id": DOOR, "role": "elevator"}],
            [controller, {"id": RELAY}],
            [controller, {"id": RELAY, "role": "elevator", "note": "reviewed"}],
            [controller, {"id": None, "role": "elevator"}],
            [controller, "0000000000000000000051"],
        ):
            self.entry["equipment"] = invalid
            self.rejected()
        self.entry["equipment"] = [relay, controller]
        self.measure()
        # A contained door is equipment the reviewer must also classify.
        self.model[43].RelatedElements = (self.model[41], self.model[42])
        self.model[52].RelatedElements = (
            self.model[50],
            self.model[51],
            self.model[40],
        )
        self.rejected()
        self.entry["equipment"].append({"id": DOOR, "role": "elevator"})
        self.assertTrue(self.measure()["allDoorsSigned"])

    def test_containment(self):
        self.model[52].RelatedElements = (self.model[50],)
        self.rejected()
        self.model.create_entity(
            "IfcRelContainedInSpatialStructure",
            GlobalId="0000000000000000000070",
            RelatedElements=[self.model[51]],
            RelatingStructure=self.model[30],
        )
        self.measure()
        self.model.create_entity(
            "IfcRelReferencedInSpatialStructure",
            GlobalId="0000000000000000000071",
            RelatedElements=[self.model[42]],
            RelatingStructure=self.model[30],
        )
        self.rejected()

    def test_subdivided_room(self):
        self.model.create_entity(
            "IfcRelAggregates",
            GlobalId="0000000000000000000070",
            RelatingObject=self.model[30],
            RelatedObjects=[self.model[31]],
        )
        self.rejected()

    def test_missing_sign(self):
        self.model[61].RelatingProduct = self.model[41]
        self.assertFalse(self.measure()["allDoorsSigned"])
        self.assertEqual(self.trace["doors"], [{"id": DOOR, "signs": []}])
        self.entry["signsConfirmed"] = False
        self.rejected()

    def test_second_door(self):
        self.model[46].RelatingSpace = self.model[30]
        self.rejected()
        self.entry["doors"] = [DOOR, HATCH]
        self.assertFalse(self.measure()["allDoorsSigned"])
        sign = self.model.create_entity(
            "IfcAnnotation",
            GlobalId="0000000000000000000070",
            ObjectType="LiftRoomSign",
        )
        self.model.create_entity(
            "IfcRelAssignsToProduct",
            GlobalId="0000000000000000000071",
            RelatedObjects=[sign],
            RelatingProduct=self.model[41],
        )
        # A sign with no location cannot be shown to be outside the room.
        self.rejected()
        self.model[62].RelatedElements = (self.model[60], sign)
        self.assertTrue(self.measure()["allDoorsSigned"])
        self.entry["doors"] = [HATCH]
        self.rejected()

    def test_doors(self):
        for invalid in ([], None, [HATCH], [DOOR, DOOR], [DOOR, HATCH], [None], DOOR):
            self.entry["doors"] = invalid
            self.rejected()
        self.entry["doors"] = [DOOR]
        self.model[44].PhysicalOrVirtualBoundary = "VIRTUAL"
        self.rejected()
        self.model[44].PhysicalOrVirtualBoundary = "PHYSICAL"
        self.model[44].RelatedBuildingElement = None
        self.rejected()
        self.model[44].RelatedBuildingElement = self.model[40]
        self.model[45].RelatedBuildingElement = self.model.create_entity(
            "IfcVirtualElement", GlobalId="0000000000000000000070"
        )
        self.rejected()

    def test_sign_evidence(self):
        self.model[60].ObjectType = "liftroomsign"
        self.assertFalse(self.measure()["allDoorsSigned"])
        self.model[60].ObjectType = "LiftRoomSign"
        # A sign inside the room is not an exterior sign, so the survey is unresolved.
        self.model[62].RelatingStructure = self.model[30]
        self.rejected()
        self.model[62].RelatingStructure = self.model[31]
        self.model[61].RelatingProduct = self.model[42]
        self.rejected()
        self.model[61].RelatingProduct = self.model[40]
        self.model.create_entity(
            "IfcRelAssignsToProduct",
            GlobalId="0000000000000000000070",
            RelatedObjects=[self.model[60]],
            RelatingProduct=self.model[41],
        )
        self.rejected()

    def test_unassigned_sign(self):
        self.model.create_entity(
            "IfcAnnotation",
            GlobalId="0000000000000000000070",
            ObjectType="LiftRoomSign",
        )
        self.rejected()

    def test_identity(self):
        self.model[51].GlobalId = CONTROLLER
        self.rejected()
        self.model[51].GlobalId = RELAY
        self.model[60].GlobalId = "short"
        self.rejected()

    def test_entry(self):
        for key in (
            "equipment",
            "equipmentConfirmed",
            "doors",
            "doorsConfirmed",
            "signsConfirmed",
        ):
            original = self.entry.pop(key)
            self.rejected()
            self.entry[key] = original
        for key, values in {
            "equipmentConfirmed": (False, 1, None),
            "doorsConfirmed": (False, 1, None),
            "signsConfirmed": (False, 1, None),
            "scopeConfirmed": ("yes",),
            "roomKind": ("machineRoom",),
            "allDoorsSigned": (True,),
            "unrelatedPresent": (False,),
            "prohibitedSecurityPresent": (False,),
            "signText": ("ELEVATOR MACHINE ROOM",),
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
            lift_room(self.model.by_guid(ROOM), None, {})


if __name__ == "__main__":
    unittest.main()
