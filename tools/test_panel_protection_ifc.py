"""Verify the reviewed overcurrent devices read from one IFC4 panelboard."""

import importlib.util
import unittest

from panel_protection_ifc import panel_protection


def guid(number):
    return f"{number:022d}"


PANEL, MAIN, BRANCH, FUSES, GROUP = 10, 20, 21, 22, 30
REF = "PRIVATE-PANEL"

STEP = """ISO-10303-21;
HEADER;
FILE_DESCRIPTION(('ViewDefinition [DesignTransferView]'),'2;1');
FILE_NAME('panel-protection.ifc','2026-12-29T00:00:00',('Test'),('Test'),'Test','Test','');
FILE_SCHEMA(('IFC4'));
ENDSEC;
DATA;
#1=IFCPROJECT('0000000000000000000001',$,'Synthetic survey',$,$,$,$,$,$);
#10=IFCELECTRICDISTRIBUTIONBOARD('0000000000000000000010',$,'Panel A',$,$,$,$,$,.DISTRIBUTIONBOARD.);
#11=IFCELECTRICDISTRIBUTIONBOARDTYPE('0000000000000000000011',$,'Panel',$,$,$,$,$,$,.DISTRIBUTIONBOARD.);
#12=IFCRELDEFINESBYTYPE('0000000000000000000012',$,$,$,(#10,#15),#11);
#15=IFCELECTRICDISTRIBUTIONBOARD('0000000000000000000015',$,'Panel B',$,$,$,$,$,.DISTRIBUTIONBOARD.);
#20=IFCPROTECTIVEDEVICE('0000000000000000000020',$,'Main',$,$,$,$,$,.CIRCUITBREAKER.);
#21=IFCPROTECTIVEDEVICE('0000000000000000000021',$,'Branch 1',$,$,$,$,$,.CIRCUITBREAKER.);
#22=IFCPROTECTIVEDEVICE('0000000000000000000022',$,'Branch 2',$,$,$,$,$,.FUSEDISCONNECTOR.);
#23=IFCPROTECTIVEDEVICE('0000000000000000000023',$,'Other main',$,$,$,$,$,.CIRCUITBREAKER.);
#25=IFCPROTECTIVEDEVICETYPE('0000000000000000000025',$,'Breaker',$,$,$,$,$,$,.CIRCUITBREAKER.);
#26=IFCRELDEFINESBYTYPE('0000000000000000000026',$,$,$,(#20,#21,#23),#25);
#30=IFCGROUP('0000000000000000000030',$,'Panel A protection',$,'PanelProtection');
#31=IFCRELASSIGNSTOGROUP('0000000000000000000031',$,$,$,(#10,#20,#21,#22),$,#30);
#35=IFCGROUP('0000000000000000000035',$,'Panel B protection',$,'PanelProtection');
#36=IFCRELASSIGNSTOGROUP('0000000000000000000036',$,$,$,(#15,#23),.PRODUCT.,#35);
#40=IFCPROPERTYSINGLEVALUE('RecordRef',$,IFCIDENTIFIER('PRIVATE-PANEL'),$);
#41=IFCPROPERTYSINGLEVALUE('RatingMilliA',$,IFCINTEGER(200000),$);
#42=IFCPROPERTYSINGLEVALUE('RatingMilliAError',$,IFCINTEGER(0),$);
#43=IFCPROPERTYSINGLEVALUE('Poles',$,IFCINTEGER(2),$);
#44=IFCPROPERTYSET('0000000000000000000044',$,'OregonOvercurrent',$,(#40,#41,#42,#43));
#45=IFCRELDEFINESBYPROPERTIES('0000000000000000000045',$,$,$,(#20),#44);
#50=IFCPROPERTYSINGLEVALUE('RecordRef',$,IFCIDENTIFIER('PRIVATE-PANEL'),$);
#51=IFCPROPERTYSINGLEVALUE('RatingMilliA',$,IFCINTEGER(20000),$);
#52=IFCPROPERTYSINGLEVALUE('RatingMilliAError',$,IFCINTEGER(0),$);
#53=IFCPROPERTYSINGLEVALUE('Poles',$,IFCINTEGER(1),$);
#54=IFCPROPERTYSET('0000000000000000000054',$,'OregonOvercurrent',$,(#50,#51,#52,#53));
#55=IFCRELDEFINESBYPROPERTIES('0000000000000000000055',$,$,$,(#21),#54);
#60=IFCPROPERTYSINGLEVALUE('RecordRef',$,IFCIDENTIFIER('PRIVATE-PANEL'),$);
#61=IFCPROPERTYSINGLEVALUE('RatingMilliA',$,IFCINTEGER(30000),$);
#62=IFCPROPERTYSINGLEVALUE('RatingMilliAError',$,IFCINTEGER(500),$);
#63=IFCPROPERTYSINGLEVALUE('Poles',$,IFCINTEGER(3),$);
#64=IFCPROPERTYSET('0000000000000000000064',$,'OregonOvercurrent',$,(#60,#61,#62,#63));
#65=IFCRELDEFINESBYPROPERTIES('0000000000000000000065',$,$,$,(#22),#64);
#70=IFCPROPERTYSINGLEVALUE('RecordRef',$,IFCIDENTIFIER('PRIVATE-PANEL'),$);
#71=IFCPROPERTYSINGLEVALUE('RatingMilliA',$,IFCINTEGER(100000),$);
#72=IFCPROPERTYSINGLEVALUE('RatingMilliAError',$,IFCINTEGER(0),$);
#73=IFCPROPERTYSINGLEVALUE('Poles',$,IFCINTEGER(2),$);
#74=IFCPROPERTYSET('0000000000000000000074',$,'OregonOvercurrent',$,(#70,#71,#72,#73));
#75=IFCRELDEFINESBYPROPERTIES('0000000000000000000075',$,$,$,(#23),#74);
ENDSEC;
END-ISO-10303-21;
"""


def reading(kind, value, error, poles):
    return {
        "kind": kind,
        "ratingMilliA": {"value": value, "error": error},
        "poles": poles,
    }


READING = {
    "mains": [reading("breaker", 200000, 0, 2)],
    "branches": [reading("breaker", 20000, 0, 1), reading("fuseSet", 30000, 500, 3)],
}


@unittest.skipUnless(
    importlib.util.find_spec("ifcopenshell"), "optional IFC dependency"
)
class PanelProtection(unittest.TestCase):
    def setUp(self):
        import ifcopenshell

        self.model = ifcopenshell.file.from_string(STEP)
        self.panel = self.model[PANEL]
        self.entry = {
            "edition": "2023 OESC",
            "recordRef": REF,
            "source": "PRIVATE-PROJECT",
            "scopeConfirmed": True,
            "exceptionsCleared": True,
            "recordConfirmed": True,
            "inventoryConfirmed": True,
            "devicesConfirmed": True,
            "group": guid(GROUP),
            "mains": [guid(MAIN)],
            "branches": [guid(BRANCH), guid(FUSES)],
        }

    def measure(self):
        self.trace = {}
        return panel_protection(self.panel, self.entry, self.trace)

    def rejected(self):
        with self.assertRaises(ValueError):
            self.measure()

    def relate(self, kind, number, **attributes):
        return self.model.create_entity(kind, GlobalId=guid(number), **attributes)

    def members(self, *numbers):
        self.model[31].RelatedObjects = tuple(self.model[n] for n in numbers)

    def value(self, number, kind, value):
        self.model[number].NominalValue = self.model.create_entity(kind, value)

    def record(self, number, **values):
        """A further complete overcurrent record, not yet tied to any object."""
        fields = {
            "RecordRef": ("IfcIdentifier", REF),
            "RatingMilliA": ("IfcInteger", 15000),
            "RatingMilliAError": ("IfcInteger", 0),
            "Poles": ("IfcInteger", 1),
        }
        fields.update(values)
        return self.relate(
            "IfcPropertySet",
            number,
            Name="OregonOvercurrent",
            HasProperties=[
                self.model.create_entity(
                    "IfcPropertySingleValue",
                    Name=name,
                    NominalValue=self.model.create_entity(kind, value),
                )
                for name, (kind, value) in fields.items()
            ],
        )

    def device(self, number, kind="CIRCUITBREAKER", recorded=True, grouped=True):
        """Add one more device, by default recorded and in the panel's group."""
        item = self.relate("IfcProtectiveDevice", number, PredefinedType=kind)
        if recorded:
            self.relate(
                "IfcRelDefinesByProperties",
                number + 2,
                RelatedObjects=[item],
                RelatingPropertyDefinition=self.record(number + 1),
            )
        if grouped:
            link = self.model[31]
            link.RelatedObjects = (*link.RelatedObjects, item)
        return item

    def test_schema_enumerations(self):
        import ifcopenshell

        schema = ifcopenshell.ifcopenshell_wrapper.schema_by_name("IFC4")
        for name, items in {
            "IfcElectricDistributionBoardTypeEnum": (
                "DISTRIBUTIONBOARD",
                "SWITCHBOARD",
                "CONSUMERUNIT",
                "MOTORCONTROLCENTRE",
            ),
            "IfcProtectiveDeviceTypeEnum": ("CIRCUITBREAKER", "FUSEDISCONNECTOR"),
        }.items():
            found = schema.declaration_by_name(name).enumeration_items()
            self.assertLessEqual(set(items), set(found), name)

    def test_reading(self):
        self.assertEqual(self.measure(), READING)
        self.assertEqual(
            self.trace,
            {
                "panel": guid(PANEL),
                "group": guid(GROUP),
                "mains": [
                    {
                        "device": guid(MAIN),
                        "definition": guid(44),
                        "steps": {
                            "RecordRef": 40,
                            "RatingMilliA": 41,
                            "RatingMilliAError": 42,
                            "Poles": 43,
                        },
                    }
                ],
                "branches": [
                    {
                        "device": guid(BRANCH),
                        "definition": guid(54),
                        "steps": {
                            "RecordRef": 50,
                            "RatingMilliA": 51,
                            "RatingMilliAError": 52,
                            "Poles": 53,
                        },
                    },
                    {
                        "device": guid(FUSES),
                        "definition": guid(64),
                        "steps": {
                            "RecordRef": 60,
                            "RatingMilliA": 61,
                            "RatingMilliAError": 62,
                            "Poles": 63,
                        },
                    },
                ],
            },
        )

    def test_manifest_order_and_roles_are_kept(self):
        self.entry["mains"] = [guid(FUSES), guid(MAIN)]
        self.entry["branches"] = [guid(BRANCH)]
        self.assertEqual(
            self.measure(),
            {
                "mains": [READING["branches"][1], READING["mains"][0]],
                "branches": [READING["branches"][0]],
            },
        )

    def test_empty_lists(self):
        self.members(PANEL, BRANCH, FUSES)
        self.entry["mains"] = []
        self.assertEqual(self.measure(), {"mains": [], "branches": READING["branches"]})
        self.members(PANEL, MAIN)
        self.entry.update(mains=[guid(MAIN)], branches=[])
        self.assertEqual(self.measure(), {"mains": READING["mains"], "branches": []})
        self.members(PANEL)
        self.entry["mains"] = []
        self.assertEqual(self.measure(), {"mains": [], "branches": []})

    def test_untyped_occurrences_and_explicit_product_assignment(self):
        self.model.remove(self.model[12])
        self.model.remove(self.model[26])
        self.model[31].RelatedObjectsType = "PRODUCT"
        self.assertEqual(self.measure(), READING)

    def test_neighbour_panel_is_read_alone(self):
        self.panel = self.model[15]
        self.entry.update(group=guid(35), mains=[guid(23)], branches=[])
        self.assertEqual(
            self.measure(),
            {"mains": [reading("breaker", 100000, 0, 2)], "branches": []},
        )

    def test_manifest_fields(self):
        for name in ("group", "mains", "branches", "devicesConfirmed", "recordRef"):
            with self.subTest(missing=name):
                self.setUp()
                del self.entry[name]
                self.rejected()
        for name, value in (
            ("devicesConfirmed", 1),
            ("devicesConfirmed", False),
            ("group", None),
            ("group", guid(35)),
            ("recordRef", ""),
            ("recordRef", " "),
            ("recordRef", "OTHER-RECORD"),
            ("mains", guid(MAIN)),
            ("mains", (guid(MAIN),)),
            ("mains", [None]),
            ("branches", None),
            ("branches", [{"id": guid(BRANCH)}, guid(FUSES)]),
            ("panel", guid(PANEL)),
            ("panelConfirmed", True),
        ):
            with self.subTest(name=name, value=value):
                self.setUp()
                self.entry[name] = value
                self.rejected()
        self.setUp()
        self.entry = [self.entry]
        self.rejected()

    def test_inventory_reconciliation(self):
        for mains, branches in (
            ([], [guid(BRANCH), guid(FUSES)]),
            ([guid(MAIN)], [guid(BRANCH)]),
            ([guid(MAIN), guid(MAIN)], [guid(BRANCH), guid(FUSES)]),
            ([guid(MAIN), guid(BRANCH)], [guid(BRANCH), guid(FUSES)]),
            ([guid(MAIN), guid(23)], [guid(BRANCH), guid(FUSES)]),
            ([guid(MAIN), guid(999)], [guid(BRANCH), guid(FUSES)]),
            ([guid(MAIN), guid(PANEL)], [guid(BRANCH), guid(FUSES)]),
        ):
            with self.subTest(mains=mains, branches=branches):
                self.entry.update(mains=mains, branches=branches)
                self.rejected()

    def test_unlisted_group_member(self):
        self.device(80)
        self.rejected()
        self.entry["branches"].append(guid(80))
        self.assertEqual(
            self.measure()["branches"][-1], reading("breaker", 15000, 0, 1)
        )

    def test_group_members_must_be_the_panel_and_devices(self):
        for kind, attributes in (
            ("IfcElectricDistributionBoard", {"PredefinedType": "DISTRIBUTIONBOARD"}),
            ("IfcSwitchingDevice", {"PredefinedType": "SWITCHDISCONNECTOR"}),
            ("IfcProtectiveDeviceTrippingUnit", {"PredefinedType": "ELECTRONIC"}),
            ("IfcProtectiveDeviceType", {"PredefinedType": "CIRCUITBREAKER"}),
        ):
            with self.subTest(kind=kind):
                self.setUp()
                item = self.relate(kind, 80, **attributes)
                if not kind.endswith("Type"):
                    self.relate(
                        "IfcRelDefinesByProperties",
                        82,
                        RelatedObjects=[item],
                        RelatingPropertyDefinition=self.record(81),
                    )
                link = self.model[31]
                link.RelatedObjects = (*link.RelatedObjects, item)
                self.entry["branches"].append(guid(80))
                self.rejected()

    def test_group_shape(self):
        def second_relation():
            self.members(PANEL, MAIN, BRANCH)
            self.relate(
                "IfcRelAssignsToGroup",
                80,
                RelatedObjects=[self.model[FUSES]],
                RelatingGroup=self.model[GROUP],
            )

        def other_group():
            self.relate(
                "IfcRelAssignsToGroup",
                81,
                RelatedObjects=[self.model[BRANCH]],
                RelatingGroup=self.relate("IfcGroup", 80, ObjectType="PanelProtection"),
            )

        def panel_twice():
            self.relate(
                "IfcRelAssignsToGroup",
                80,
                RelatedObjects=[self.panel],
                RelatingGroup=self.model[35],
            )

        def nested_group():
            self.relate(
                "IfcRelAssignsToGroup",
                81,
                RelatedObjects=[self.model[GROUP]],
                RelatingGroup=self.relate("IfcGroup", 80, ObjectType="Protection"),
            )

        def aggregated_group():
            self.relate(
                "IfcRelAggregates",
                81,
                RelatingObject=self.model[GROUP],
                RelatedObjects=[self.relate("IfcGroup", 80)],
            )

        def repeated_member():
            self.members(PANEL, MAIN, BRANCH, FUSES, MAIN)

        def system():
            members = self.model[31].RelatedObjects
            self.model.remove(self.model[31])
            self.model.remove(self.model[GROUP])
            self.relate(
                "IfcRelAssignsToGroup",
                31,
                RelatedObjects=members,
                RelatingGroup=self.relate(
                    "IfcDistributionSystem",
                    GROUP,
                    ObjectType="PanelProtection",
                    PredefinedType="ELECTRICAL",
                ),
            )

        def wrong_label():
            self.model[GROUP].ObjectType = "panelprotection"

        def control_members():
            self.model[31].RelatedObjectsType = "CONTROL"

        def panel_absent():
            self.members(MAIN, BRANCH, FUSES)

        for change in (
            second_relation,
            other_group,
            panel_twice,
            nested_group,
            aggregated_group,
            repeated_member,
            system,
            wrong_label,
            control_members,
            panel_absent,
        ):
            with self.subTest(change=change.__name__):
                self.setUp()
                change()
                self.rejected()

    def test_identifiers(self):
        for number, value in (
            (PANEL, guid(15)),
            (MAIN, guid(23)),
            (GROUP, guid(35)),
            (31, guid(36)),
            (44, guid(54)),
            (45, guid(55)),
            (FUSES, "short"),
        ):
            with self.subTest(number=number):
                self.setUp()
                self.model[number].GlobalId = value
                if number in (MAIN, FUSES, GROUP):
                    self.entry = {
                        key: (
                            value
                            if item == guid(number)
                            else [value if x == guid(number) else x for x in item]
                            if isinstance(item, list)
                            else item
                        )
                        for key, item in self.entry.items()
                    }
                self.rejected()

    def test_schema_and_panel_classification(self):
        import ifcopenshell

        self.model = ifcopenshell.file.from_string(
            STEP.replace("('IFC4')", "('IFC4X3_ADD2')")
        )
        self.panel = self.model[PANEL]
        self.rejected()
        for kind in ("SWITCHBOARD", "CONSUMERUNIT", "MOTORCONTROLCENTRE", "NOTDEFINED"):
            with self.subTest(kind=kind):
                self.setUp()
                self.panel.PredefinedType = kind
                self.rejected()
                self.model[11].PredefinedType = kind
                self.rejected()
        self.setUp()
        self.panel.PredefinedType = None
        self.rejected()
        self.setUp()
        self.panel = self.model[MAIN]
        self.rejected()

    def test_panel_type(self):
        def mismatched():
            self.model[11].PredefinedType = "SWITCHBOARD"

        def second():
            self.model[12].RelatedObjects = (self.model[15],)
            self.relate(
                "IfcRelDefinesByType",
                81,
                RelatedObjects=[self.panel],
                RelatingType=self.relate(
                    "IfcElectricDistributionBoardType",
                    80,
                    PredefinedType="DISTRIBUTIONBOARD",
                ),
            )
            self.relate(
                "IfcRelDefinesByType",
                82,
                RelatedObjects=[self.panel],
                RelatingType=self.model[11],
            )

        def wrong_class():
            self.model[12].RelatingType = self.model[25]

        def grouped_type():
            self.relate(
                "IfcRelAssignsToGroup",
                81,
                RelatedObjects=[self.model[11]],
                RelatingGroup=self.relate("IfcGroup", 80, ObjectType="PanelProtection"),
            )

        for change in (mismatched, second, wrong_class, grouped_type):
            with self.subTest(change=change.__name__):
                self.setUp()
                change()
                self.rejected()

    def test_device_classification(self):
        for kind in (
            "EARTHLEAKAGECIRCUITBREAKER",
            "RESIDUALCURRENTCIRCUITBREAKER",
            "RESIDUALCURRENTSWITCH",
            "EARTHINGSWITCH",
            "VARISTOR",
            "USERDEFINED",
            "NOTDEFINED",
            None,
        ):
            with self.subTest(kind=kind):
                self.setUp()
                self.model[FUSES].PredefinedType = kind
                self.rejected()
        # A typed occurrence must agree with its one type.
        self.setUp()
        self.model[BRANCH].PredefinedType = "FUSEDISCONNECTOR"
        self.rejected()
        self.setUp()
        self.model[25].PredefinedType = "FUSEDISCONNECTOR"
        self.rejected()
        self.setUp()
        self.model[26].RelatedObjects = (self.model[MAIN], self.model[23])
        self.model[BRANCH].PredefinedType = "FUSEDISCONNECTOR"
        self.assertEqual(self.measure()["branches"][0]["kind"], "fuseSet")
        self.relate(
            "IfcRelDefinesByType",
            80,
            RelatedObjects=[self.model[BRANCH]],
            RelatingType=self.model[11],
        )
        self.rejected()

    def test_type_level_record_is_refused(self):
        self.model[25].HasPropertySets = [self.record(80)]
        self.rejected()
        self.setUp()
        self.model[25].HasPropertySets = [
            self.relate("IfcPropertySet", 80, Name="Pset_ProtectiveDeviceTypeCommon")
        ]
        self.assertEqual(self.measure(), READING)

    def test_record_ownership(self):
        def missing():
            self.model.remove(self.model[55])

        def duplicate():
            self.relate(
                "IfcRelDefinesByProperties",
                81,
                RelatedObjects=[self.model[BRANCH]],
                RelatingPropertyDefinition=self.record(80),
            )

        def shared_relation():
            self.model[55].RelatedObjects = (self.model[BRANCH], self.model[23])

        def shared_set():
            self.relate(
                "IfcRelDefinesByProperties",
                80,
                RelatedObjects=[self.model[15]],
                RelatingPropertyDefinition=self.model[54],
            )

        def repeated_relation():
            self.relate(
                "IfcRelDefinesByProperties",
                80,
                RelatedObjects=[self.model[BRANCH]],
                RelatingPropertyDefinition=self.model[54],
            )

        def shared_property():
            self.model[64].HasProperties = (
                self.model[60],
                self.model[51],
                self.model[62],
                self.model[63],
            )

        def typed_set():
            self.model[25].HasPropertySets = [self.model[54]]

        def quantities():
            self.model.remove(self.model[54])
            self.model[55].RelatingPropertyDefinition = self.relate(
                "IfcElementQuantity", 54, Name="OregonOvercurrent"
            )

        for change in (
            missing,
            duplicate,
            shared_relation,
            shared_set,
            repeated_relation,
            shared_property,
            typed_set,
            quantities,
        ):
            with self.subTest(change=change.__name__):
                self.setUp()
                change()
                self.rejected()

    def test_record_fields(self):
        for number, kind, value in (
            (50, "IfcIdentifier", "OTHER-RECORD"),
            (50, "IfcLabel", REF),
            (50, "IfcIdentifier", REF + " "),
            (51, "IfcInteger", 0),
            (51, "IfcInteger", -20000),
            (51, "IfcReal", 20000.0),
            (51, "IfcElectricCurrentMeasure", 20.0),
            (51, "IfcBoolean", True),
            (51, "IfcLabel", "20000"),
            (52, "IfcInteger", -1),
            (52, "IfcReal", 0.0),
            (53, "IfcInteger", 0),
            (53, "IfcInteger", -1),
            (53, "IfcCountMeasure", 1.0),
            (53, "IfcBoolean", True),
        ):
            with self.subTest(number=number, kind=kind, value=value):
                self.setUp()
                self.value(number, kind, value)
                self.rejected()
        for number in (50, 51, 52, 53):
            with self.subTest(removed=number):
                self.setUp()
                self.model[54].HasProperties = tuple(
                    item for item in self.model[54].HasProperties if item.id() != number
                )
                self.rejected()
            with self.subTest(empty=number):
                self.setUp()
                self.model[number].NominalValue = None
                self.rejected()
        for name in ("ratingMilliA", "Rating", "Poles ", "Component.A.Amps"):
            with self.subTest(extra=name):
                self.setUp()
                self.model[54].HasProperties = (
                    *self.model[54].HasProperties,
                    self.model.create_entity(
                        "IfcPropertySingleValue",
                        Name=name,
                        NominalValue=self.model.create_entity("IfcInteger", 1),
                    ),
                )
                self.rejected()
        self.setUp()
        self.model[51].Unit = self.model.create_entity(
            "IfcSIUnit", UnitType="ELECTRICCURRENTUNIT", Prefix="MILLI", Name="AMPERE"
        )
        self.rejected()

    def test_error_is_not_bounded_here(self):
        """No bound on the error is applied here. The caller judges it."""
        self.value(52, "IfcInteger", 25000)
        self.assertEqual(
            self.measure()["branches"][0]["ratingMilliA"],
            {"value": 20000, "error": 25000},
        )

    def test_device_parts_and_trip_units(self):
        def trip_unit():
            self.relate(
                "IfcRelFlowControlElements",
                81,
                RelatedControlElements=[
                    self.relate(
                        "IfcProtectiveDeviceTrippingUnit",
                        80,
                        PredefinedType="ELECTRONIC",
                    )
                ],
                RelatingFlowElement=self.model[MAIN],
            )

        def aggregated_part():
            self.relate(
                "IfcRelAggregates",
                81,
                RelatingObject=self.model[MAIN],
                RelatedObjects=[self.relate("IfcDistributionPort", 80)],
            )

        def nested_part():
            self.relate(
                "IfcRelNests",
                81,
                RelatingObject=self.model[MAIN],
                RelatedObjects=[
                    self.relate(
                        "IfcProtectiveDeviceTrippingUnit",
                        80,
                        PredefinedType="THERMAL",
                    )
                ],
            )

        for change in (trip_unit, aggregated_part, nested_part):
            with self.subTest(change=change.__name__):
                self.setUp()
                change()
                self.rejected()
        self.setUp()
        self.relate(
            "IfcRelNests",
            81,
            RelatingObject=self.model[MAIN],
            RelatedObjects=[self.relate("IfcDistributionPort", 80)],
        )
        self.assertEqual(self.measure(), READING)

    def test_panel_parts(self):
        """A device held by the panel must be reviewed. Other parts are ignored."""
        for kind in ("IfcRelAggregates", "IfcRelNests"):
            with self.subTest(kind=kind):
                self.setUp()
                held = self.relate(
                    kind,
                    90,
                    RelatingObject=self.panel,
                    RelatedObjects=[
                        self.model[MAIN],
                        self.model[BRANCH],
                        self.relate("IfcDistributionPort", 91),
                    ],
                )
                self.assertEqual(self.measure(), READING)
                extra = self.device(80, grouped=False)
                held.RelatedObjects = (*held.RelatedObjects, extra)
                self.rejected()
                link = self.model[31]
                link.RelatedObjects = (*link.RelatedObjects, extra)
                self.entry["branches"].append(guid(80))
                self.assertEqual(len(self.measure()["branches"]), 3)

    def test_device_held_elsewhere(self):
        for kind in ("IfcRelAggregates", "IfcRelNests"):
            with self.subTest(kind=kind):
                self.setUp()
                self.relate(
                    kind,
                    90,
                    RelatingObject=self.model[15],
                    RelatedObjects=[self.model[BRANCH]],
                )
                self.rejected()

    def test_malformed_model_is_reported_as_invalid(self):
        self.model[31].RelatingGroup = self.model.create_entity("IfcGroup")
        self.model[GROUP].ObjectType = None
        with self.assertRaises(ValueError):
            panel_protection(self.panel, self.entry, {})
        with self.assertRaises(ValueError):
            panel_protection(None, self.entry, {})


if __name__ == "__main__":
    unittest.main()
