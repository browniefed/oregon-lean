"""Verify the reviewed recall circuit components of one IFC4 elevator."""

import importlib.util
import unittest

from recall_control_ifc import recall_control


def guid(number):
    return f"{number:022d}"


LIFT = guid(40)
GROUP = guid(60)
# Entity number of each component and of the space containing it.
MACHINE_ROOM, CONTROL_SPACE, HOISTWAY, LOBBY, OTHER, CONTROL_ROOM, MACHINERY = range(
    30, 37
)
SMOKE, HEAT, PANEL, LINK_PANEL, UNIT, ANNUNCIATOR, RELAY, LINK_RELAY, CABLE = range(
    50, 59
)
ROLES = {
    SMOKE: "detector",
    HEAT: "detector",
    PANEL: "panel",
    LINK_PANEL: "interfacePanel",
    UNIT: "controlUnit",
    ANNUNCIATOR: "annunciator",
    RELAY: "relay",
    LINK_RELAY: "interfaceRelay",
    CABLE: "wiring",
}
HOME = {
    SMOKE: MACHINE_ROOM,
    HEAT: HOISTWAY,
    PANEL: LOBBY,
    LINK_PANEL: MACHINE_ROOM,
    UNIT: CONTROL_ROOM,
    ANNUNCIATOR: LOBBY,
    RELAY: OTHER,
    LINK_RELAY: CONTROL_SPACE,
    CABLE: OTHER,
}
KINDS = {
    MACHINE_ROOM: "machineRoom",
    CONTROL_SPACE: "controlSpace",
    HOISTWAY: "hoistway",
    LOBBY: "lobby",
    OTHER: "other",
    CONTROL_ROOM: "controlRoom",
    MACHINERY: "machinerySpace",
}
RESTRICTED = ("panel", "controlUnit", "separateUnit", "annunciator", "relay", "wiring")
SAMPLE = {
    "panel": PANEL,
    "interfacePanel": LINK_PANEL,
    "controlUnit": UNIT,
    "separateUnit": UNIT,
    "annunciator": ANNUNCIATOR,
    "relay": RELAY,
    "interfaceRelay": LINK_RELAY,
    "wiring": CABLE,
}

STEP = """ISO-10303-21;
HEADER;
FILE_DESCRIPTION(('ViewDefinition [DesignTransferView]'),'2;1');
FILE_NAME('recall-control.ifc','2026-12-29T00:00:00',('Test'),('Test'),'Test','Test','');
FILE_SCHEMA(('IFC4'));
ENDSEC;
DATA;
#1=IFCPROJECT('0000000000000000000001',$,'Synthetic survey',$,$,$,$,$,$);
#22=IFCBUILDING('0000000000000000000022',$,'Tower',$,$,$,$,$,.ELEMENT.,$,$,$);
#23=IFCBUILDINGSTOREY('0000000000000000000023',$,'Roof',$,$,$,$,$,.ELEMENT.,0.);
#25=IFCRELAGGREGATES('0000000000000000000025',$,$,$,#22,(#23));
#30=IFCSPACE('0000000000000000000030',$,'A',$,'MachineRoom',$,$,$,.ELEMENT.,.USERDEFINED.,$);
#31=IFCSPACE('0000000000000000000031',$,'B',$,'ControlSpace',$,$,$,.ELEMENT.,.USERDEFINED.,$);
#32=IFCSPACE('0000000000000000000032',$,'C',$,'LiftHoistway',$,$,$,.ELEMENT.,.USERDEFINED.,$);
#33=IFCSPACE('0000000000000000000033',$,'D',$,'LiftLobby',$,$,$,.ELEMENT.,.USERDEFINED.,$);
#34=IFCSPACE('0000000000000000000034',$,'E',$,'OtherSpace',$,$,$,.ELEMENT.,.USERDEFINED.,$);
#35=IFCSPACE('0000000000000000000035',$,'F',$,'ControlRoom',$,$,$,.ELEMENT.,.USERDEFINED.,$);
#36=IFCSPACE('0000000000000000000036',$,'G',$,'MachinerySpace',$,$,$,.ELEMENT.,.USERDEFINED.,$);
#37=IFCSPACE('0000000000000000000037',$,'H',$,$,$,$,$,.ELEMENT.,.INTERNAL.,$);
#38=IFCRELAGGREGATES('0000000000000000000038',$,$,$,#23,(#30,#31,#32,#33,#34,#35,#36,#37));
#40=IFCTRANSPORTELEMENT('0000000000000000000040',$,'Car A',$,$,$,$,$,.ELEVATOR.);
#41=IFCTRANSPORTELEMENT('0000000000000000000041',$,'Car B',$,$,$,$,$,.ELEVATOR.);
#42=IFCRELCONTAINEDINSPATIALSTRUCTURE('0000000000000000000042',$,$,$,(#40,#41),#23);
#50=IFCSENSOR('0000000000000000000050',$,'Device A',$,$,$,$,$,.SMOKESENSOR.);
#51=IFCSENSOR('0000000000000000000051',$,'Device B',$,$,$,$,$,.HEATSENSOR.);
#52=IFCCONTROLLER('0000000000000000000052',$,'Device C',$,$,$,$,$,.PROGRAMMABLE.);
#53=IFCCONTROLLER('0000000000000000000053',$,'Device D',$,$,$,$,$,.PROGRAMMABLE.);
#54=IFCCONTROLLER('0000000000000000000054',$,'Device E',$,$,$,$,$,.PROGRAMMABLE.);
#55=IFCCONTROLLER('0000000000000000000055',$,'Device F',$,$,$,$,$,.PROGRAMMABLE.);
#56=IFCSWITCHINGDEVICE('0000000000000000000056',$,'Device G',$,'Relay',$,$,$,.USERDEFINED.);
#57=IFCSWITCHINGDEVICE('0000000000000000000057',$,'Device H',$,'Relay',$,$,$,.USERDEFINED.);
#58=IFCCABLESEGMENT('0000000000000000000058',$,'Device I',$,$,$,$,$,.CABLESEGMENT.);
#60=IFCGROUP('0000000000000000000060',$,'Circuit A',$,'LiftRecallCircuit');
#61=IFCRELASSIGNSTOGROUP('0000000000000000000061',$,$,$,(#40,#50,#51,#52,#53,#54,#55,#56,#57,#58),$,#60);
#70=IFCRELCONTAINEDINSPATIALSTRUCTURE('0000000000000000000070',$,$,$,(#50,#53),#30);
#71=IFCRELCONTAINEDINSPATIALSTRUCTURE('0000000000000000000071',$,$,$,(#57),#31);
#72=IFCRELCONTAINEDINSPATIALSTRUCTURE('0000000000000000000072',$,$,$,(#51),#32);
#73=IFCRELCONTAINEDINSPATIALSTRUCTURE('0000000000000000000073',$,$,$,(#52,#55),#33);
#74=IFCRELCONTAINEDINSPATIALSTRUCTURE('0000000000000000000074',$,$,$,(#56,#58),#34);
#75=IFCRELCONTAINEDINSPATIALSTRUCTURE('0000000000000000000075',$,$,$,(#54),#35);
#80=IFCSENSOR('0000000000000000000080',$,'Device J',$,$,$,$,$,.SMOKESENSOR.);
#81=IFCSENSOR('0000000000000000000081',$,'Device K',$,$,$,$,$,.FIRESENSOR.);
#82=IFCCONTROLLER('0000000000000000000082',$,'Device L',$,$,$,$,$,.PROGRAMMABLE.);
#83=IFCRELCONTAINEDINSPATIALSTRUCTURE('0000000000000000000083',$,$,$,(#80,#81,#82),#36);
ENDSEC;
END-ISO-10303-21;
"""


@unittest.skipUnless(
    importlib.util.find_spec("ifcopenshell"), "optional IFC dependency"
)
class RecallControl(unittest.TestCase):
    def setUp(self):
        import ifcopenshell

        self.model = ifcopenshell.file.from_string(STEP)
        self.entry = {
            "edition": "2024 Oregon Elevator Specialty Code",
            "recordRef": "PRIVATE-LIFT",
            "source": "PRIVATE-PROJECT",
            "scopeConfirmed": True,
            "exceptionsCleared": True,
            "recordConfirmed": True,
            "inventoryConfirmed": True,
            "group": GROUP,
            "componentsConfirmed": True,
            "components": [
                {"id": guid(number), "role": role} for number, role in ROLES.items()
            ],
        }

    def measure(self):
        self.trace = {}
        return recall_control(self.model.by_guid(LIFT), self.entry, self.trace)

    def rejected(self):
        with self.assertRaises(ValueError):
            self.measure()

    def relate(self, kind, number, **attributes):
        return self.model.create_entity(kind, GlobalId=guid(number), **attributes)

    def place(self, number, space):
        """Move one component into another space, keeping a single containment."""
        item = self.model[number]
        for link in item.ContainedInStructure:
            link.RelatedElements = tuple(
                other for other in link.RelatedElements if other != item
            )
        self.relate(
            "IfcRelContainedInSpatialStructure",
            900 + len(self.model.by_type("IfcRelContainedInSpatialStructure")),
            RelatedElements=[item],
            RelatingStructure=self.model[space],
        )

    def role(self, number, role):
        for item in self.entry["components"]:
            if item["id"] == guid(number):
                item["role"] = role

    def members(self, *numbers):
        self.model[61].RelatedObjects = tuple(self.model[n] for n in numbers)

    def test_schema_enumerations(self):
        import ifcopenshell

        schema = ifcopenshell.ifcopenshell_wrapper.schema_by_name("IFC4")
        for name, items in {
            "IfcTransportElementTypeEnum": ("ELEVATOR",),
            "IfcSensorTypeEnum": ("SMOKESENSOR", "HEATSENSOR"),
            "IfcControllerTypeEnum": ("PROGRAMMABLE",),
            "IfcSwitchingDeviceTypeEnum": ("USERDEFINED",),
            "IfcCableSegmentTypeEnum": ("CABLESEGMENT",),
            "IfcSpaceTypeEnum": ("USERDEFINED",),
        }.items():
            found = schema.declaration_by_name(name).enumeration_items()
            self.assertLessEqual(set(items), set(found), name)
        # IFC4 has no relay switching device, hence the USERDEFINED designation.
        self.assertNotIn(
            "RELAY",
            schema.declaration_by_name(
                "IfcSwitchingDeviceTypeEnum"
            ).enumeration_items(),
        )

    def test_reading(self):
        self.assertEqual(
            self.measure(),
            {
                "devicesConfined": True,
                "controlUnitPresent": True,
                "separateUnitPresent": False,
                "annunciatorPresent": True,
                "restrictedEquipment": False,
            },
        )
        self.assertEqual(
            self.trace,
            {
                "elevator": LIFT,
                "group": GROUP,
                "components": [
                    {
                        "id": guid(number),
                        "role": role,
                        "space": guid(HOME[number]),
                        "spaceKind": KINDS[HOME[number]],
                    }
                    for number, role in ROLES.items()
                ],
            },
        )

    def test_flags_are_booleans(self):
        self.assertTrue(all(type(value) is bool for value in self.measure().values()))

    def test_manifest_order_is_free(self):
        expected = self.measure()
        self.entry["components"].reverse()
        self.assertEqual(self.measure(), expected)
        self.assertEqual(self.trace["components"][0]["id"], guid(CABLE))

    def test_detector_confinement(self):
        for space, confined in (
            (MACHINE_ROOM, True),
            (HOISTWAY, True),
            (CONTROL_SPACE, False),
            (LOBBY, False),
            (OTHER, False),
            (CONTROL_ROOM, False),
            (MACHINERY, False),
        ):
            self.place(HEAT, space)
            self.assertIs(self.measure()["devicesConfined"], confined, space)
        # One stray detector is enough, whichever kind it is.
        self.place(HEAT, HOISTWAY)
        self.place(SMOKE, LOBBY)
        self.assertFalse(self.measure()["devicesConfined"])
        # Other equipment never affects the detector reading.
        self.place(SMOKE, HOISTWAY)
        self.place(PANEL, LOBBY)
        self.assertTrue(self.measure()["devicesConfined"])

    def test_detectors(self):
        self.members(40, 51, 52, 53, 54, 55, 56, 57, 58)
        self.entry["components"] = self.entry["components"][1:]
        self.assertTrue(self.measure()["devicesConfined"])
        self.members(40, 52, 53, 54, 55, 56, 57, 58)
        self.entry["components"] = self.entry["components"][1:]
        self.rejected()

    def test_units(self):
        for role, unit, separate, annunciator in (
            ("controlUnit", True, False, True),
            ("separateUnit", True, True, True),
            ("panel", False, False, True),
            ("interfacePanel", False, False, True),
        ):
            self.role(UNIT, role)
            result = self.measure()
            self.assertIs(result["controlUnitPresent"], unit, role)
            self.assertIs(result["separateUnitPresent"], separate, role)
            self.assertIs(result["annunciatorPresent"], annunciator, role)
        self.role(ANNUNCIATOR, "panel")
        self.assertFalse(self.measure()["annunciatorPresent"])
        self.role(ANNUNCIATOR, "separateUnit")
        self.role(UNIT, "controlUnit")
        result = self.measure()
        self.assertTrue(result["controlUnitPresent"])
        self.assertTrue(result["separateUnitPresent"])

    def test_restricted_equipment(self):
        for role in RESTRICTED:
            self.setUp()
            number = SAMPLE[role]
            self.role(number, role)
            for space, restricted in (
                (MACHINE_ROOM, True),
                (CONTROL_SPACE, True),
                (HOISTWAY, False),
                (LOBBY, False),
                (OTHER, False),
                (CONTROL_ROOM, False),
                (MACHINERY, False),
            ):
                self.place(number, space)
                self.assertIs(
                    self.measure()["restrictedEquipment"], restricted, (role, space)
                )

    def test_interfaces_and_detectors_are_not_restricted(self):
        for number in (LINK_PANEL, LINK_RELAY, SMOKE, HEAT):
            for space in (MACHINE_ROOM, CONTROL_SPACE):
                self.place(number, space)
                self.assertFalse(self.measure()["restrictedEquipment"])
        # The same equipment reviewed without the interface finding is restricted.
        self.role(LINK_PANEL, "panel")
        self.assertTrue(self.measure()["restrictedEquipment"])
        self.role(LINK_PANEL, "interfacePanel")
        self.role(LINK_RELAY, "relay")
        self.assertTrue(self.measure()["restrictedEquipment"])

    def test_entry(self):
        self.entry["unreviewed"] = True
        self.rejected()
        del self.entry["unreviewed"]
        for name in ("group", "componentsConfirmed", "components"):
            self.setUp()
            del self.entry[name]
            self.rejected()
        for name, invalid in (
            ("componentsConfirmed", False),
            ("componentsConfirmed", 1),
            ("componentsConfirmed", "true"),
            ("group", None),
            ("group", guid(61)),
            ("group", guid(40)),
            ("group", [GROUP]),
        ):
            self.setUp()
            self.entry[name] = invalid
            self.rejected()
        self.setUp()
        self.entry = [self.entry]
        self.rejected()

    def test_overrides_are_rejected(self):
        for name, value in (
            ("space", guid(HOISTWAY)),
            ("spaceKind", "hoistway"),
            ("kind", "smoke"),
            ("interface", True),
        ):
            self.setUp()
            self.entry["components"][0][name] = value
            self.rejected()
        for name, value in (
            ("devicesConfined", True),
            ("restrictedEquipment", False),
            ("controlUnitPresent", True),
            ("spaces", {}),
        ):
            self.setUp()
            self.entry[name] = value
            self.rejected()

    def test_components(self):
        good = self.entry["components"]
        for invalid in (
            None,
            {},
            tuple(good),
            [],
            good[:-1],
            good + [good[0]],
            good + [{"id": guid(SMOKE), "role": "panel"}],
            good + [{"id": LIFT, "role": "panel"}],
            good + [{"id": guid(82), "role": "panel"}],
            good + [{"id": guid(99), "role": "panel"}],
            good[:-1] + [guid(CABLE)],
            good[:-1] + [{"id": guid(CABLE)}],
            good[:-1] + [{"id": guid(CABLE), "role": None}],
            good[:-1] + [{"id": guid(CABLE), "role": "cable"}],
            good[:-1] + [{"id": guid(CABLE), "role": "Wiring"}],
            good[:-1] + [{"id": guid(CABLE), "role": ["wiring"]}],
            good[:-1] + [{"id": None, "role": "wiring"}],
            good[:-1] + [{"id": 58, "role": "wiring"}],
        ):
            self.entry["components"] = invalid
            self.rejected()

    def test_roles_follow_classification(self):
        allowed = {
            SMOKE: {"detector"},
            HEAT: {"detector"},
            PANEL: {
                "panel",
                "interfacePanel",
                "controlUnit",
                "separateUnit",
                "annunciator",
            },
            RELAY: {"relay", "interfaceRelay"},
            CABLE: {"wiring"},
        }
        for number, roles in allowed.items():
            for role in set(ROLES.values()):
                self.setUp()
                self.role(number, role)
                if role in roles:
                    self.measure()
                else:
                    self.rejected()

    def test_unsupported_devices(self):
        for number, attribute, value in (
            (SMOKE, "PredefinedType", "FIRESENSOR"),
            (SMOKE, "PredefinedType", "USERDEFINED"),
            (SMOKE, "PredefinedType", None),
            (PANEL, "PredefinedType", "FLOATING"),
            (PANEL, "PredefinedType", "NOTDEFINED"),
            (RELAY, "PredefinedType", "CONTACTOR"),
            (RELAY, "PredefinedType", "NOTDEFINED"),
            (RELAY, "ObjectType", "relay"),
            (RELAY, "ObjectType", "Contactor"),
            (RELAY, "ObjectType", None),
            (CABLE, "PredefinedType", "CONDUCTORSEGMENT"),
            (CABLE, "PredefinedType", "USERDEFINED"),
        ):
            self.setUp()
            setattr(self.model[number], attribute, value)
            self.rejected()
        for kind, role in (
            ("IfcAlarm", "annunciator"),
            ("IfcUnitaryControlElement", "panel"),
            ("IfcProtectiveDevice", "relay"),
            ("IfcElectricTimeControl", "relay"),
            ("IfcCableCarrierSegment", "wiring"),
            ("IfcFireSuppressionTerminal", "detector"),
            ("IfcBuildingElementProxy", "panel"),
        ):
            self.setUp()
            extra = self.relate(kind, 90)
            self.model[74].RelatedElements = (*self.model[74].RelatedElements, extra)
            self.members(40, *ROLES, extra.id())
            self.entry["components"].append({"id": guid(90), "role": role})
            self.rejected()

    def test_elevator(self):
        self.model[40].PredefinedType = "ESCALATOR"
        self.rejected()
        self.model[40].PredefinedType = "USERDEFINED"
        self.model[40].ObjectType = "ELEVATOR"
        self.rejected()
        self.model[40].PredefinedType = None
        self.rejected()
        self.model[40].PredefinedType = "ELEVATOR"
        self.measure()
        with self.assertRaises(ValueError):
            recall_control(self.model[PANEL], self.entry, {})
        with self.assertRaises(ValueError):
            recall_control(self.model[41], self.entry, {})
        with self.assertRaises(ValueError):
            recall_control(self.model[60], self.entry, {})

    def test_type_objects(self):
        for number, kind, attributes, conflict in (
            (40, "IfcTransportElementType", {"PredefinedType": "ELEVATOR"}, "ESCALATOR"),
            (SMOKE, "IfcSensorType", {"PredefinedType": "SMOKESENSOR"}, "HEATSENSOR"),
            (PANEL, "IfcControllerType", {"PredefinedType": "PROGRAMMABLE"}, "FLOATING"),
            (
                RELAY,
                "IfcSwitchingDeviceType",
                {"PredefinedType": "USERDEFINED", "ElementType": "Relay"},
                "CONTACTOR",
            ),
            (
                CABLE,
                "IfcCableSegmentType",
                {"PredefinedType": "CABLESEGMENT"},
                "BUSBARSEGMENT",
            ),
        ):
            self.setUp()
            style = self.relate(kind, 91, **attributes)
            self.relate(
                "IfcRelDefinesByType",
                92,
                RelatedObjects=[self.model[number]],
                RelatingType=style,
            )
            self.measure()
            style.PredefinedType = conflict
            self.rejected()
            style.PredefinedType = attributes["PredefinedType"]
            if "ElementType" in attributes:
                style.ElementType = "Contactor"
                self.rejected()
                style.ElementType = "Relay"
            self.measure()
            other = self.relate(kind, 93, **attributes)
            self.relate(
                "IfcRelDefinesByType",
                94,
                RelatedObjects=[self.model[number]],
                RelatingType=other,
            )
            self.rejected()
        self.setUp()
        style = self.relate("IfcControllerType", 91, PredefinedType="PROGRAMMABLE")
        self.relate(
            "IfcRelDefinesByType",
            92,
            RelatedObjects=[self.model[SMOKE]],
            RelatingType=style,
        )
        self.rejected()

    def test_group(self):
        self.model[60].ObjectType = "liftrecallcircuit"
        self.rejected()
        self.model[60].ObjectType = None
        self.rejected()
        self.model[60].ObjectType = "LiftRecallCircuit"
        self.measure()
        for kind in ("IfcSystem", "IfcDistributionSystem", "IfcZone"):
            self.setUp()
            other = self.relate(kind, 95, ObjectType="LiftRecallCircuit")
            self.model[61].RelatingGroup = other
            self.entry["group"] = guid(95)
            self.rejected()

    def test_one_circuit_per_elevator(self):
        self.members(*ROLES)
        self.rejected()
        self.setUp()
        other = self.relate("IfcGroup", 95, ObjectType="LiftRecallCircuit")
        self.relate(
            "IfcRelAssignsToGroup",
            96,
            RelatedObjects=[self.model[40]],
            RelatingGroup=other,
        )
        self.rejected()
        self.entry["group"] = guid(95)
        self.rejected()

    def test_split_assignment(self):
        self.members(40, *list(ROLES)[:-1])
        self.relate(
            "IfcRelAssignsToGroup",
            96,
            RelatedObjects=[self.model[CABLE]],
            RelatingGroup=self.model[60],
        )
        self.rejected()

    def test_second_assignment_hides_members(self):
        self.relate(
            "IfcRelAssignsToGroup",
            96,
            RelatedObjects=[self.model[80]],
            RelatingGroup=self.model[60],
        )
        self.rejected()

    def test_weighted_assignment(self):
        members = self.model[61].RelatedObjects
        self.model.remove(self.model[61])
        self.relate(
            "IfcRelAssignsToGroupByFactor",
            96,
            RelatedObjects=members,
            RelatingGroup=self.model[60],
            Factor=1.0,
        )
        self.rejected()

    def test_type_of_another_class(self):
        style = self.relate(
            "IfcProtectiveDeviceType",
            91,
            PredefinedType="USERDEFINED",
            ElementType="Relay",
        )
        self.relate(
            "IfcRelDefinesByType",
            92,
            RelatedObjects=[self.model[RELAY]],
            RelatingType=style,
        )
        self.rejected()

    def test_shared_components(self):
        other = self.relate("IfcGroup", 95, ObjectType="LiftRecallCircuit")
        self.relate(
            "IfcRelAssignsToGroup",
            96,
            RelatedObjects=[self.model[41], self.model[SMOKE]],
            RelatingGroup=other,
        )
        self.rejected()

    def test_unrelated_groups_are_ignored(self):
        other = self.relate("IfcGroup", 95, ObjectType="LiftRecallCircuit")
        self.relate(
            "IfcRelAssignsToGroup",
            96,
            RelatedObjects=[self.model[41], self.model[80]],
            RelatingGroup=other,
        )
        system = self.relate("IfcDistributionSystem", 97, PredefinedType="FIREPROTECTION")
        self.relate(
            "IfcRelAssignsToGroup",
            98,
            RelatedObjects=[self.model[40], self.model[SMOKE], self.model[80]],
            RelatingGroup=system,
        )
        self.measure()

    def test_hidden_members(self):
        for number in (80, 81, 82, 41, 37, 23):
            self.setUp()
            self.members(40, *ROLES, number)
            self.rejected()
        self.setUp()
        self.members(40, *ROLES, SMOKE)
        self.rejected()
        self.setUp()
        self.members(40, 40, *ROLES)
        self.rejected()

    def test_nested_groups(self):
        inner = self.relate("IfcGroup", 95, ObjectType="LiftRecallCircuit")
        self.relate(
            "IfcRelAssignsToGroup",
            96,
            RelatedObjects=[self.model[80]],
            RelatingGroup=inner,
        )
        self.members(40, *ROLES, inner.id())
        self.rejected()
        self.entry["components"].append({"id": guid(95), "role": "detector"})
        self.rejected()
        self.setUp()
        outer = self.relate("IfcGroup", 95)
        self.relate(
            "IfcRelAssignsToGroup",
            96,
            RelatedObjects=[self.model[60]],
            RelatingGroup=outer,
        )
        self.rejected()
        for kind in ("IfcRelNests", "IfcRelAggregates"):
            self.setUp()
            outer = self.relate("IfcGroup", 95)
            self.relate(kind, 96, RelatingObject=outer, RelatedObjects=[self.model[60]])
            self.rejected()

    def test_nested_components(self):
        for number in (40, SMOKE, PANEL, RELAY, CABLE):
            for kind in ("IfcRelNests", "IfcRelAggregates"):
                self.setUp()
                self.relate(
                    kind,
                    96,
                    RelatingObject=self.model[number],
                    RelatedObjects=[self.model[82]],
                )
                self.rejected()
                self.setUp()
                self.relate(
                    kind,
                    96,
                    RelatingObject=self.model[82],
                    RelatedObjects=[self.model[number]],
                )
                self.rejected()

    def test_containment(self):
        # No containment at all.
        self.model[72].RelatedElements = (self.model[80],)
        self.model[83].RelatedElements = (self.model[81], self.model[82])
        self.rejected()
        # Contained twice.
        self.setUp()
        self.model[71].RelatedElements = (self.model[LINK_RELAY], self.model[HEAT])
        self.rejected()
        # Listed twice by one relationship.
        self.setUp()
        self.model[72].RelatedElements = (self.model[HEAT], self.model[HEAT])
        self.rejected()
        # Referenced into a second space.
        self.setUp()
        self.relate(
            "IfcRelReferencedInSpatialStructure",
            96,
            RelatedElements=[self.model[HEAT]],
            RelatingStructure=self.model[LOBBY],
        )
        self.rejected()
        # Contained in something other than a designated space.
        for number in (23, 22, 37):
            self.setUp()
            self.model[72].RelatingStructure = self.model[number]
            self.rejected()

    def test_space_designation(self):
        for designation in ("lifthoistway", "Hoistway", "Lift Hoistway", "Shaft", None):
            self.model[32].ObjectType = designation
            self.rejected()
        self.model[32].ObjectType = "LiftHoistway"
        self.model[32].PredefinedType = "INTERNAL"
        self.rejected()
        self.model[32].PredefinedType = "USERDEFINED"
        self.model[32].CompositionType = "PARTIAL"
        self.rejected()
        self.model[32].CompositionType = "ELEMENT"
        self.measure()
        style = self.relate("IfcSpaceType", 91, PredefinedType="USERDEFINED")
        self.relate(
            "IfcRelDefinesByType",
            92,
            RelatedObjects=[self.model[32]],
            RelatingType=style,
        )
        self.rejected()
        for kind in ("IfcRelNests", "IfcRelAggregates"):
            self.setUp()
            self.relate(
                kind,
                96,
                RelatingObject=self.model[32],
                RelatedObjects=[self.model[37]],
            )
            self.rejected()

    def test_rooms_and_spaces_stay_distinct(self):
        self.place(UNIT, CONTROL_SPACE)
        self.assertTrue(self.measure()["restrictedEquipment"])
        self.place(UNIT, CONTROL_ROOM)
        self.assertFalse(self.measure()["restrictedEquipment"])
        self.place(UNIT, MACHINE_ROOM)
        self.assertTrue(self.measure()["restrictedEquipment"])
        self.place(UNIT, MACHINERY)
        self.assertFalse(self.measure()["restrictedEquipment"])
        self.place(HEAT, MACHINERY)
        self.assertFalse(self.measure()["devicesConfined"])

    def test_duplicate_identifiers(self):
        for number, duplicate in (
            (80, LIFT),
            (80, GROUP),
            (80, guid(61)),
            (80, guid(SMOKE)),
            (80, guid(HOISTWAY)),
            (80, guid(72)),
            (HEAT, "bad"),
            (HEAT, "4000000000000000000051"),
        ):
            self.setUp()
            self.model[number].GlobalId = duplicate
            if number == HEAT:
                self.entry["components"][1]["id"] = duplicate
            self.rejected()

    def test_schema(self):
        import ifcopenshell

        model = ifcopenshell.file(schema="IFC4X3")
        lift = model.create_entity(
            "IfcTransportElement", GlobalId=LIFT, PredefinedType="ELEVATOR"
        )
        with self.assertRaises(ValueError):
            recall_control(lift, self.entry, {})


if __name__ == "__main__":
    unittest.main()
