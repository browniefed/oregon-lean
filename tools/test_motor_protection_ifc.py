"""Verify the reviewed supply chain read from one IFC4 electric motor."""

import importlib.util
import unittest

from motor_protection_ifc import motor_protection


def guid(number):
    return f"{number:022d}"


DRIVEN, PLAIN, LOW = 10, 11, 12
BOARD, AHEAD, DRIVE, FIRST, SECOND, ONLY, TRANSFORMER = 13, 14, 15, 16, 17, 18, 19

STEP = """ISO-10303-21;
HEADER;
FILE_DESCRIPTION(('ViewDefinition [DesignTransferView]'),'2;1');
FILE_NAME('motor-protection.ifc','2026-12-29T00:00:00',('Test'),('Test'),'Test','Test','');
FILE_SCHEMA(('IFC4'));
ENDSEC;
DATA;
#1=IFCPROJECT('0000000000000000000001',$,'Synthetic survey',$,$,$,$,$,$);
#10=IFCELECTRICMOTOR('0000000000000000000010',$,'Driven motor',$,$,$,$,$,.INDUCTION.);
#11=IFCELECTRICMOTOR('0000000000000000000011',$,'Plain motor',$,$,$,$,$,.INDUCTION.);
#12=IFCELECTRICMOTOR('0000000000000000000012',$,'Low voltage motor',$,$,$,$,$,.DC.);
#13=IFCELECTRICDISTRIBUTIONBOARD('0000000000000000000013',$,'Panel',$,$,$,$,$,.DISTRIBUTIONBOARD.);
#14=IFCPROTECTIVEDEVICE('0000000000000000000014',$,'Ahead of drive',$,'GFCI',$,$,$,.USERDEFINED.);
#15=IFCTRANSFORMER('0000000000000000000015',$,'Drive',$,$,$,$,$,.FREQUENCY.);
#16=IFCPROTECTIVEDEVICE('0000000000000000000016',$,'First',$,'SPGFCI',$,$,$,.USERDEFINED.);
#17=IFCPROTECTIVEDEVICE('0000000000000000000017',$,'Second',$,'GroundFaultProtection',$,$,$,.USERDEFINED.);
#18=IFCPROTECTIVEDEVICE('0000000000000000000018',$,'Only',$,'GFCI',$,$,$,.USERDEFINED.);
#19=IFCTRANSFORMER('0000000000000000000019',$,'Low voltage supply',$,$,$,$,$,.VOLTAGE.);
#20=IFCDISTRIBUTIONPORT('0000000000000000000020',$,$,$,$,$,$,.SOURCE.,.CABLE.,.ELECTRICAL.);
#21=IFCDISTRIBUTIONPORT('0000000000000000000021',$,$,$,$,$,$,.SINK.,.CABLE.,.ELECTRICAL.);
#22=IFCDISTRIBUTIONPORT('0000000000000000000022',$,$,$,$,$,$,.SOURCE.,.CABLE.,.ELECTRICAL.);
#23=IFCDISTRIBUTIONPORT('0000000000000000000023',$,$,$,$,$,$,.SINK.,.CABLE.,.ELECTRICAL.);
#24=IFCDISTRIBUTIONPORT('0000000000000000000024',$,$,$,$,$,$,.SOURCE.,.CABLE.,.ELECTRICAL.);
#25=IFCDISTRIBUTIONPORT('0000000000000000000025',$,$,$,$,$,$,.SINK.,.CABLE.,.ELECTRICAL.);
#26=IFCDISTRIBUTIONPORT('0000000000000000000026',$,$,$,$,$,$,.SOURCE.,.CABLE.,.ELECTRICAL.);
#27=IFCDISTRIBUTIONPORT('0000000000000000000027',$,$,$,$,$,$,.SINK.,.CABLE.,.ELECTRICAL.);
#28=IFCDISTRIBUTIONPORT('0000000000000000000028',$,$,$,$,$,$,.SOURCE.,.CABLE.,.ELECTRICAL.);
#29=IFCDISTRIBUTIONPORT('0000000000000000000029',$,$,$,$,$,$,.SINK.,.CABLE.,.ELECTRICAL.);
#30=IFCRELCONNECTSPORTS('0000000000000000000030',$,$,$,#20,#21,$);
#31=IFCRELCONNECTSPORTS('0000000000000000000031',$,$,$,#22,#23,$);
#32=IFCRELCONNECTSPORTS('0000000000000000000032',$,$,$,#24,#25,$);
#33=IFCRELCONNECTSPORTS('0000000000000000000033',$,$,$,#26,#27,$);
#34=IFCRELCONNECTSPORTS('0000000000000000000034',$,$,$,#28,#29,$);
#35=IFCDISTRIBUTIONPORT('0000000000000000000035',$,$,$,$,$,$,.SINK.,.CABLE.,.CONTROL.);
#36=IFCDISTRIBUTIONPORT('0000000000000000000036',$,$,$,$,$,$,.SOURCE.,.CABLE.,.CONTROL.);
#40=IFCDISTRIBUTIONPORT('0000000000000000000040',$,$,$,$,$,$,.SOURCE.,.CABLE.,.ELECTRICAL.);
#41=IFCDISTRIBUTIONPORT('0000000000000000000041',$,$,$,$,$,$,.SINK.,.CABLE.,.ELECTRICAL.);
#42=IFCDISTRIBUTIONPORT('0000000000000000000042',$,$,$,$,$,$,.SOURCE.,.CABLE.,.ELECTRICAL.);
#43=IFCDISTRIBUTIONPORT('0000000000000000000043',$,$,$,$,$,$,.SINK.,.CABLE.,.ELECTRICAL.);
#44=IFCRELCONNECTSPORTS('0000000000000000000044',$,$,$,#40,#41,$);
#45=IFCRELCONNECTSPORTS('0000000000000000000045',$,$,$,#42,#43,$);
#50=IFCDISTRIBUTIONPORT('0000000000000000000050',$,$,$,$,$,$,.SOURCE.,.CABLE.,.ELECTRICAL.);
#51=IFCDISTRIBUTIONPORT('0000000000000000000051',$,$,$,$,$,$,.SINK.,.CABLE.,.ELECTRICAL.);
#52=IFCRELCONNECTSPORTS('0000000000000000000052',$,$,$,#50,#51,$);
#53=IFCDISTRIBUTIONPORT('0000000000000000000053',$,$,$,$,$,$,.SINK.,.CABLE.,.ELECTRICAL.);
#60=IFCRELNESTS('0000000000000000000060',$,$,$,#10,(#29,#35));
#61=IFCRELNESTS('0000000000000000000061',$,$,$,#11,(#43));
#62=IFCRELNESTS('0000000000000000000062',$,$,$,#12,(#51));
#63=IFCRELNESTS('0000000000000000000063',$,$,$,#13,(#20,#40));
#64=IFCRELNESTS('0000000000000000000064',$,$,$,#14,(#21,#22));
#65=IFCRELNESTS('0000000000000000000065',$,$,$,#15,(#23,#24,#36));
#66=IFCRELNESTS('0000000000000000000066',$,$,$,#16,(#25,#26));
#67=IFCRELNESTS('0000000000000000000067',$,$,$,#17,(#27,#28));
#68=IFCRELNESTS('0000000000000000000068',$,$,$,#18,(#41,#42));
#69=IFCRELNESTS('0000000000000000000069',$,$,$,#19,(#50,#53));
ENDSEC;
END-ISO-10303-21;
"""

CONVERTER = {"supplyKind": "converter", "devices": ["SPGFCI", "otherGroundFault"]}
FROM_BOARD = {"supplyKind": "board", "devices": ["GFCI"]}
FROM_TRANSFORMER = {"supplyKind": "transformer", "devices": []}


@unittest.skipUnless(
    importlib.util.find_spec("ifcopenshell"), "optional IFC dependency"
)
class MotorProtection(unittest.TestCase):
    def setUp(self):
        import ifcopenshell

        self.model = ifcopenshell.file.from_string(STEP)
        self.motor = self.model[DRIVEN]
        self.entry = {
            "edition": "2023 OESC",
            "recordRef": "PRIVATE-MOTOR",
            "source": "PRIVATE-PROJECT",
            "scopeConfirmed": True,
            "exceptionsCleared": True,
            "recordConfirmed": True,
            "inventoryConfirmed": True,
            "wiringConfirmed": True,
            "supply": guid(DRIVE),
            "devices": [guid(FIRST), guid(SECOND)],
        }

    def plain(self):
        self.motor = self.model[PLAIN]
        self.entry.update(supply=guid(BOARD), devices=[guid(ONLY)])

    def low(self):
        self.motor = self.model[LOW]
        self.entry.update(supply=guid(TRANSFORMER), devices=[])

    def measure(self):
        self.trace = {}
        return motor_protection(self.motor, self.entry, self.trace)

    def rejected(self):
        with self.assertRaises(ValueError):
            self.measure()

    def relate(self, kind, number, **attributes):
        return self.model.create_entity(kind, GlobalId=guid(number), **attributes)

    def port(self, number, flow, kind="CABLE", system="ELECTRICAL"):
        return self.relate(
            "IfcDistributionPort",
            number,
            FlowDirection=flow,
            PredefinedType=kind,
            SystemType=system,
        )

    def nest(self, relation, *ports):
        link = self.model[relation]
        link.RelatedObjects = (*link.RelatedObjects, *ports)

    def connect(self, number, source, sink):
        return self.relate(
            "IfcRelConnectsPorts", number, RelatingPort=source, RelatedPort=sink
        )

    def control(self, owner, kind=None):
        """Assign a control element the way IFC4 attaches a tripping unit."""
        self.relate(
            "IfcRelFlowControlElements",
            81,
            RelatingFlowElement=self.model[owner],
            RelatedControlElements=[
                self.relate(kind or "IfcProtectiveDeviceTrippingUnit", 80)
            ],
        )

    def test_schema_enumerations(self):
        import ifcopenshell

        schema = ifcopenshell.ifcopenshell_wrapper.schema_by_name("IFC4")
        for name, items in {
            "IfcTransformerTypeEnum": ("FREQUENCY", "INVERTER", "VOLTAGE"),
            "IfcProtectiveDeviceTypeEnum": ("USERDEFINED",),
            "IfcElectricDistributionBoardTypeEnum": ("DISTRIBUTIONBOARD",),
            "IfcDistributionSystemEnum": ("ELECTRICAL", "CONTROL"),
        }.items():
            found = schema.declaration_by_name(name).enumeration_items()
            self.assertLessEqual(set(items), set(found), name)
        for name in ("IfcElectricMotor", "IfcProtectiveDeviceTrippingUnit"):
            schema.declaration_by_name(name)

    def test_converter(self):
        self.assertEqual(self.measure(), CONVERTER)
        self.assertEqual(
            self.trace,
            {
                "motor": guid(DRIVEN),
                "supply": guid(DRIVE),
                "devices": [guid(FIRST), guid(SECOND)],
                "feeds": [
                    (guid(24), guid(25), guid(32)),
                    (guid(26), guid(27), guid(33)),
                    (guid(28), guid(29), guid(34)),
                ],
            },
        )

    def test_inverter_is_a_converter(self):
        self.model[DRIVE].PredefinedType = "INVERTER"
        self.assertEqual(self.measure(), CONVERTER)

    def test_board(self):
        self.plain()
        self.assertEqual(self.measure(), FROM_BOARD)
        self.assertEqual(
            self.trace,
            {
                "motor": guid(PLAIN),
                "supply": guid(BOARD),
                "devices": [guid(ONLY)],
                "feeds": [
                    (guid(40), guid(41), guid(44)),
                    (guid(42), guid(43), guid(45)),
                ],
            },
        )

    def test_transformer(self):
        self.low()
        self.assertEqual(self.measure(), FROM_TRANSFORMER)
        self.assertEqual(
            self.trace,
            {
                "motor": guid(LOW),
                "supply": guid(TRANSFORMER),
                "devices": [],
                "feeds": [(guid(50), guid(51), guid(52))],
            },
        )

    def test_devices_are_optional_for_every_supply(self):
        self.model.remove(self.model[32])
        self.model.remove(self.model[34])
        self.connect(80, self.model[24], self.model[29])
        self.entry["devices"] = []
        self.assertEqual(self.measure(), {"supplyKind": "converter", "devices": []})
        self.setUp()
        self.plain()
        self.model.remove(self.model[44])
        self.model.remove(self.model[45])
        self.connect(80, self.model[40], self.model[43])
        self.entry["devices"] = []
        self.assertEqual(self.measure(), {"supplyKind": "board", "devices": []})

    def test_devices_are_reported_in_order_not_judged(self):
        for first in ("GFCI", "SPGFCI", "GroundFaultProtection"):
            for second in ("GFCI", "SPGFCI", "GroundFaultProtection"):
                with self.subTest(first=first, second=second):
                    self.setUp()
                    self.model[FIRST].ObjectType = first
                    self.model[SECOND].ObjectType = second
                    names = {"GroundFaultProtection": "otherGroundFault"}
                    self.assertEqual(
                        self.measure(),
                        {
                            "supplyKind": "converter",
                            "devices": [
                                names.get(first, first),
                                names.get(second, second),
                            ],
                        },
                    )

    def test_the_chain_ends_at_the_first_supply(self):
        """What feeds the drive is not read, whatever it is."""
        self.model[AHEAD].PredefinedType = "CIRCUITBREAKER"
        self.model.remove(self.model[31])
        self.nest(65, self.port(80, "SINK"))
        self.assertEqual(self.measure(), CONVERTER)

    def test_any_motor_kind_is_read(self):
        for kind in ("DC", "INDUCTION", "POLYPHASE", "USERDEFINED", "NOTDEFINED", None):
            with self.subTest(kind=kind):
                self.setUp()
                self.motor.PredefinedType = kind
                self.assertEqual(self.measure(), CONVERTER)

    def test_manifest_fields(self):
        for name in ("supply", "devices", "wiringConfirmed"):
            with self.subTest(missing=name):
                self.setUp()
                del self.entry[name]
                self.rejected()
        for name, value in (
            ("wiringConfirmed", 1),
            ("wiringConfirmed", False),
            ("wiringConfirmed", "true"),
            ("supply", None),
            ("supply", [guid(DRIVE)]),
            ("supply", guid(BOARD)),
            ("supply", guid(DRIVEN)),
            ("supply", guid(999)),
            ("devices", None),
            ("devices", guid(FIRST)),
            ("devices", (guid(FIRST), guid(SECOND))),
            ("devices", []),
            ("devices", [guid(FIRST)]),
            ("devices", [guid(SECOND)]),
            ("devices", [guid(SECOND), guid(FIRST)]),
            ("devices", [guid(FIRST), guid(SECOND), guid(SECOND)]),
            ("devices", [guid(AHEAD), guid(FIRST), guid(SECOND)]),
            ("devices", [guid(FIRST), guid(SECOND), guid(ONLY)]),
            ("devices", [guid(FIRST), None]),
            ("devices", [guid(FIRST), FIRST]),
            ("supplyKind", "converter"),
            ("drive", guid(DRIVE)),
            ("motor", guid(DRIVEN)),
        ):
            with self.subTest(name=name, value=value):
                self.setUp()
                self.entry[name] = value
                self.rejected()
        self.setUp()
        self.entry = [self.entry]
        self.rejected()
        self.setUp()
        self.plain()
        self.entry["supply"] = guid(DRIVE)
        self.rejected()
        self.setUp()
        self.low()
        self.entry["devices"] = [guid(ONLY)]
        self.rejected()

    def test_review_context_is_optional_here(self):
        del self.entry["recordRef"]
        self.assertEqual(self.measure(), CONVERTER)

    def test_schema_and_subject(self):
        import ifcopenshell

        self.model = ifcopenshell.file.from_string(
            STEP.replace("('IFC4')", "('IFC4X3_ADD2')")
        )
        self.motor = self.model[DRIVEN]
        self.rejected()
        for number in (DRIVE, SECOND, BOARD, 29):
            with self.subTest(subject=number):
                self.setUp()
                self.motor = self.model[number]
                self.rejected()
        self.setUp()
        self.motor = self.relate(
            "IfcElectricGenerator", 80, PredefinedType="ENGINEGENERATOR"
        )
        self.model[60].RelatingObject = self.motor
        self.rejected()

    def test_device_classification(self):
        for kind, label in (
            ("USERDEFINED", None),
            ("USERDEFINED", "gfci"),
            ("USERDEFINED", "GFCI "),
            ("USERDEFINED", "GFPE"),
            ("USERDEFINED", "otherGroundFault"),
            ("USERDEFINED", "AFCI"),
            ("CIRCUITBREAKER", "GFCI"),
            ("CIRCUITBREAKER", None),
            ("EARTHLEAKAGECIRCUITBREAKER", "GFCI"),
            ("EARTHINGSWITCH", "GroundFaultProtection"),
            ("RESIDUALCURRENTCIRCUITBREAKER", "SPGFCI"),
            ("RESIDUALCURRENTSWITCH", None),
            ("FUSEDISCONNECTOR", None),
            ("VARISTOR", None),
            ("NOTDEFINED", "GFCI"),
            (None, "GFCI"),
        ):
            for number in (FIRST, SECOND):
                with self.subTest(kind=kind, label=label, number=number):
                    self.setUp()
                    self.model[number].PredefinedType = kind
                    self.model[number].ObjectType = label
                    self.rejected()

    def test_other_elements_on_the_way_are_not_skipped(self):
        for kind, attributes in (
            ("IfcSwitchingDevice", {"PredefinedType": "SWITCHDISCONNECTOR"}),
            ("IfcSwitchingDevice", {"PredefinedType": "CONTACTOR"}),
            ("IfcJunctionBox", {"PredefinedType": "POWER"}),
            ("IfcCableSegment", {"PredefinedType": "CABLESEGMENT"}),
            ("IfcElectricMotor", {"PredefinedType": "INDUCTION"}),
            ("IfcMotorConnection", {"PredefinedType": "DIRECTDRIVE"}),
            ("IfcProtectiveDeviceTrippingUnit", {"PredefinedType": "ELECTRONIC"}),
            ("IfcOutlet", {"PredefinedType": "POWEROUTLET"}),
        ):
            for relation in (66, 67):
                with self.subTest(kind=kind, relation=relation):
                    self.setUp()
                    self.model[relation].RelatingObject = self.relate(
                        kind, 80, ObjectType="GFCI", **attributes
                    )
                    self.entry["devices"][relation - 66] = guid(80)
                    self.rejected()

    def test_supply_classification(self):
        for number, kind in (
            (DRIVE, "RECTIFIER"),
            (DRIVE, "CURRENT"),
            (DRIVE, "USERDEFINED"),
            (DRIVE, "NOTDEFINED"),
            (DRIVE, None),
            (BOARD, "SWITCHBOARD"),
            (BOARD, "CONSUMERUNIT"),
            (BOARD, "MOTORCONTROLCENTRE"),
            (BOARD, None),
            (TRANSFORMER, "CURRENT"),
            (TRANSFORMER, "RECTIFIER"),
            (TRANSFORMER, None),
        ):
            with self.subTest(number=number, kind=kind):
                self.setUp()
                if number == BOARD:
                    self.plain()
                elif number == TRANSFORMER:
                    self.low()
                self.model[number].PredefinedType = kind
                self.rejected()
        for kind, attributes in (
            ("IfcElectricGenerator", {"PredefinedType": "ENGINEGENERATOR"}),
            ("IfcElectricFlowStorageDevice", {"PredefinedType": "UPS"}),
            ("IfcSwitchingDevice", {"PredefinedType": "STARTER"}),
            ("IfcOutlet", {"PredefinedType": "POWEROUTLET"}),
            ("IfcController", {"PredefinedType": "PROGRAMMABLE"}),
        ):
            with self.subTest(kind=kind):
                self.setUp()
                self.low()
                self.model[69].RelatingObject = self.relate(kind, 80, **attributes)
                self.entry["supply"] = guid(80)
                self.rejected()

    def test_supply_kind_follows_the_first_supply_met(self):
        self.plain()
        self.model[BOARD].PredefinedType = "SWITCHBOARD"
        self.model[63].RelatingObject = self.model[TRANSFORMER]
        self.nest(69, self.model[20], self.model[40])
        self.model[63].RelatedObjects = (self.port(80, "SOURCE"),)
        self.entry["supply"] = guid(TRANSFORMER)
        self.assertEqual(
            self.measure(), {"supplyKind": "transformer", "devices": ["GFCI"]}
        )

    def test_every_cable_must_be_traced(self):
        for edge in (32, 33, 34):

            def no_link(edge=edge):
                self.model.remove(self.model[edge])

            def reversed_link(edge=edge):
                link = self.model[edge]
                link.RelatingPort, link.RelatedPort = (
                    link.RelatedPort,
                    link.RelatingPort,
                )

            def realized(edge=edge):
                self.model[edge].RealizingElement = self.relate(
                    "IfcCableSegment", 80, PredefinedType="CABLESEGMENT"
                )

            def second_link(edge=edge):
                extra = self.port(80, "SOURCE")
                self.nest(63, extra)
                self.connect(81, extra, self.model[edge].RelatedPort)

            def shared_source(edge=edge):
                extra = self.port(80, "SINK")
                self.nest(61, extra)
                self.connect(81, self.model[edge].RelatingPort, extra)

            def shared_source_reversed(edge=edge):
                extra = self.port(80, "SOURCE")
                self.nest(63, extra)
                self.connect(81, extra, self.model[edge].RelatingPort)

            def sink_origin(edge=edge):
                self.model[edge].RelatingPort.FlowDirection = "SINK"

            def bidirectional_origin(edge=edge):
                self.model[edge].RelatingPort.FlowDirection = "SOURCEANDSINK"

            def control_origin(edge=edge):
                self.model[edge].RelatingPort.SystemType = "CONTROL"

            def lighting_origin(edge=edge):
                self.model[edge].RelatingPort.SystemType = "LIGHTING"

            def carrier_origin(edge=edge):
                self.model[edge].RelatingPort.PredefinedType = "CABLECARRIER"

            for change in (
                no_link,
                reversed_link,
                realized,
                second_link,
                shared_source,
                shared_source_reversed,
                sink_origin,
                bidirectional_origin,
                control_origin,
                lighting_origin,
                carrier_origin,
            ):
                with self.subTest(change=change.__name__, edge=edge):
                    self.setUp()
                    change()
                    self.rejected()

    def test_supply_origin_port(self):
        """A board or transformer may have many outlets, so each origin is checked."""
        for change, port in ((self.plain, 40), (self.low, 50)):
            for name, value in (
                ("FlowDirection", "SINK"),
                ("FlowDirection", "SOURCEANDSINK"),
                ("FlowDirection", None),
                ("SystemType", "CONTROL"),
                ("SystemType", "LIGHTING"),
                ("PredefinedType", "CABLECARRIER"),
            ):
                with self.subTest(port=port, name=name, value=value):
                    self.setUp()
                    change()
                    setattr(self.model[port], name, value)
                    self.rejected()

    def test_motor_ports(self):
        for kind, system, flow in (
            ("CABLE", "CONTROL", "SOURCE"),
            ("CABLE", "CONTROL", "SINK"),
        ):
            with self.subTest(kind=kind, system=system, flow=flow):
                self.setUp()
                self.nest(60, self.port(80, flow, kind, system))
                self.assertEqual(self.measure(), CONVERTER)
        for kind, system, flow in (
            ("CABLE", "ELECTRICAL", "SINK"),
            ("CABLE", "ELECTRICAL", "SOURCE"),
            ("CABLE", "ELECTRICAL", "SOURCEANDSINK"),
            ("CABLE", "ELECTRICAL", "NOTDEFINED"),
            ("CABLE", "CONTROL", "SOURCEANDSINK"),
            ("CABLE", "SIGNAL", "SINK"),
            ("CABLE", "EARTHING", "SINK"),
            ("CABLE", None, "SINK"),
            ("CABLECARRIER", "ELECTRICAL", "SINK"),
            ("PIPE", "DRAINAGE", "SOURCE"),
            (None, "ELECTRICAL", "SINK"),
            (None, None, None),
        ):
            with self.subTest(kind=kind, system=system, flow=flow):
                self.setUp()
                self.nest(60, self.port(80, flow, kind, system))
                self.rejected()
        self.setUp()
        self.model[60].RelatedObjects = (self.model[35],)
        self.rejected()

    def test_devices_do_not_branch(self):
        for relation in (66, 67):
            for flow, system in (
                ("SOURCE", "ELECTRICAL"),
                ("SINK", "ELECTRICAL"),
                ("SOURCE", "CONTROL"),
                ("SINK", "CONTROL"),
            ):
                with self.subTest(relation=relation, flow=flow, system=system):
                    self.setUp()
                    self.nest(relation, self.port(80, flow, system=system))
                    self.rejected()
            with self.subTest(relation=relation, change="fed twice"):
                self.setUp()
                extra, origin = self.port(80, "SINK"), self.port(81, "SOURCE")
                self.nest(relation, extra)
                self.nest(63, origin)
                self.connect(82, origin, extra)
                self.rejected()
            with self.subTest(relation=relation, change="second load"):
                self.setUp()
                extra, load = self.port(80, "SOURCE"), self.port(81, "SINK")
                self.nest(relation, extra)
                self.nest(61, load)
                self.connect(82, extra, load)
                self.rejected()

    def test_a_drive_has_one_output(self):
        extra, load = self.port(80, "SOURCE"), self.port(81, "SINK")
        self.nest(65, extra)
        self.rejected()
        self.nest(61, load)
        self.connect(82, extra, load)
        self.rejected()
        self.setUp()
        self.nest(65, self.port(80, "SOURCE", system="CONTROL"))
        self.assertEqual(self.measure(), CONVERTER)
        for change in (self.plain, self.low):
            with self.subTest(change=change.__name__):
                self.setUp()
                change()
                expected = self.measure()
                self.nest(63, self.port(80, "SOURCE"))
                self.nest(69, self.port(81, "SOURCE"))
                self.assertEqual(self.measure(), expected)

    def test_tripping_units(self):
        for owner in (DRIVEN, FIRST, SECOND, DRIVE):
            with self.subTest(owner=owner):
                self.setUp()
                self.control(owner)
                self.rejected()
        for owner in (FIRST, SECOND):
            for kind in ("IfcController", "IfcSensor", "IfcActuator"):
                with self.subTest(owner=owner, kind=kind):
                    self.setUp()
                    self.control(owner, kind)
                    self.rejected()
        for owner in (DRIVEN, DRIVE):
            with self.subTest(owner=owner, kind="IfcController"):
                self.setUp()
                self.control(owner, "IfcController")
                self.assertEqual(self.measure(), CONVERTER)
        self.setUp()
        self.control(AHEAD)
        self.assertEqual(self.measure(), CONVERTER)
        for change in (self.plain, self.low):
            with self.subTest(change=change.__name__):
                self.setUp()
                change()
                self.control(int(self.entry["supply"]))
                self.rejected()

    def test_nested_or_aggregated_tripping_units(self):
        def nested():
            self.nest(66, self.relate("IfcProtectiveDeviceTrippingUnit", 80))

        def aggregated():
            self.relate(
                "IfcRelAggregates",
                81,
                RelatingObject=self.model[SECOND],
                RelatedObjects=[self.relate("IfcProtectiveDeviceTrippingUnit", 80)],
            )

        def part():
            self.relate(
                "IfcRelAggregates",
                81,
                RelatingObject=self.relate("IfcElementAssembly", 80),
                RelatedObjects=[self.model[FIRST]],
            )

        def typed():
            self.relate(
                "IfcRelDefinesByType",
                81,
                RelatedObjects=[self.model[SECOND]],
                RelatingType=self.relate(
                    "IfcProtectiveDeviceType", 80, PredefinedType="USERDEFINED"
                ),
            )

        def element_connection():
            self.relate(
                "IfcRelConnectsElements",
                81,
                RelatingElement=self.relate("IfcProtectiveDeviceTrippingUnit", 80),
                RelatedElement=self.model[FIRST],
            )

        def typed_motor():
            self.relate(
                "IfcRelDefinesByType",
                81,
                RelatedObjects=[self.motor],
                RelatingType=self.relate(
                    "IfcElectricMotorType", 80, PredefinedType="INDUCTION"
                ),
            )

        def typed_drive():
            self.relate(
                "IfcRelDefinesByType",
                81,
                RelatedObjects=[self.model[DRIVE]],
                RelatingType=self.relate(
                    "IfcTransformerType", 80, PredefinedType="FREQUENCY"
                ),
            )

        def port_listed_twice():
            self.nest(67, self.model[27])

        for change in (
            nested,
            aggregated,
            part,
            typed,
            element_connection,
            typed_motor,
            typed_drive,
            port_listed_twice,
        ):
            with self.subTest(change=change.__name__):
                self.setUp()
                change()
                self.rejected()

    def test_ports_must_be_nested(self):
        """A port tied on by the older containment relation is not read."""
        for port, owner, relation in (
            (29, DRIVEN, 60),
            (28, SECOND, 67),
            (27, SECOND, 67),
            (26, FIRST, 66),
            (25, FIRST, 66),
            (24, DRIVE, 65),
        ):
            with self.subTest(port=port):
                self.setUp()
                link = self.model[relation]
                link.RelatedObjects = tuple(
                    item for item in link.RelatedObjects if item.id() != port
                )
                self.relate(
                    "IfcRelConnectsPortToElement",
                    80,
                    RelatingPort=self.model[port],
                    RelatedElement=self.model[owner],
                )
                self.rejected()
            with self.subTest(port=port, change="both"):
                self.setUp()
                self.relate(
                    "IfcRelConnectsPortToElement",
                    80,
                    RelatingPort=self.model[port],
                    RelatedElement=self.model[owner],
                )
                self.rejected()
        for port, relation in ((28, 66), (26, 65), (24, 60)):
            with self.subTest(port=port, change="shared owner"):
                self.setUp()
                self.nest(relation, self.model[port])
                self.rejected()
        self.setUp()
        self.model[65].RelatedObjects = (self.model[23], self.model[36])
        self.rejected()

    def test_looped_cable(self):
        self.model[65].RelatedObjects = (self.model[23], self.model[36])
        self.nest(66, self.model[24])
        self.rejected()

    def test_system_assignment_must_agree(self):
        system = self.relate("IfcDistributionSystem", 80, PredefinedType="ELECTRICAL")
        self.relate(
            "IfcRelAssignsToGroup",
            81,
            RelatedObjects=[self.model[n] for n in (24, 26, 28)],
            RelatingGroup=system,
        )
        self.assertEqual(self.measure(), CONVERTER)
        system.PredefinedType = "LIGHTING"
        self.rejected()

    def test_identifiers(self):
        for number, value in (
            (DRIVEN, guid(PLAIN)),
            (DRIVE, guid(TRANSFORMER)),
            (FIRST, guid(ONLY)),
            (SECOND, guid(AHEAD)),
            (24, guid(40)),
            (25, guid(41)),
            (27, guid(43)),
            (28, guid(42)),
            (32, guid(44)),
            (34, guid(45)),
            (SECOND, "short"),
            (DRIVE, None),
        ):
            with self.subTest(number=number, value=value):
                self.setUp()
                self.model[number].GlobalId = value
                if number == DRIVE:
                    self.entry["supply"] = value
                elif number in (FIRST, SECOND):
                    self.entry["devices"][number - FIRST] = value
                self.rejected()

    def test_rejection_leaves_the_trace_empty(self):
        self.entry["devices"].reverse()
        self.rejected()
        self.assertEqual(self.trace, {})
        self.setUp()
        self.model[BOARD].PredefinedType = "SWITCHBOARD"
        self.plain()
        self.rejected()
        self.assertEqual(self.trace, {})

    def test_malformed_input_is_reported_as_invalid(self):
        with self.assertRaises(ValueError):
            motor_protection(None, self.entry, {})
        with self.assertRaises(ValueError):
            motor_protection(self.motor, None, {})
        self.model[33].RelatingPort = self.model.create_entity("IfcDistributionPort")
        self.rejected()


if __name__ == "__main__":
    unittest.main()
