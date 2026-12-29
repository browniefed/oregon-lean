"""Verify the reviewed power feed read from one IFC4 sump or sewage pump."""

import importlib.util
import unittest

from pump_protection_ifc import pump_protection


def guid(number):
    return f"{number:022d}"


SUMP, OUTLET, SEWAGE, BOARD = 10, 11, 12, 13
REF = "PRIVATE-PUMP"

STEP = """ISO-10303-21;
HEADER;
FILE_DESCRIPTION(('ViewDefinition [DesignTransferView]'),'2;1');
FILE_NAME('pump-protection.ifc','2026-12-29T00:00:00',('Test'),('Test'),'Test','Test','');
FILE_SCHEMA(('IFC4'));
ENDSEC;
DATA;
#1=IFCPROJECT('0000000000000000000001',$,'Synthetic survey',$,$,$,$,$,$);
#10=IFCPUMP('0000000000000000000010',$,'Sump pump',$,$,$,$,$,.SUMPPUMP.);
#11=IFCOUTLET('0000000000000000000011',$,'Receptacle',$,$,$,$,$,.POWEROUTLET.);
#12=IFCPUMP('0000000000000000000012',$,'Ejector',$,'SewagePump',$,$,$,.USERDEFINED.);
#13=IFCELECTRICDISTRIBUTIONBOARD('0000000000000000000013',$,'Panel',$,$,$,$,$,.DISTRIBUTIONBOARD.);
#20=IFCDISTRIBUTIONPORT('0000000000000000000020',$,$,$,$,$,$,.SOURCE.,.CABLE.,.ELECTRICAL.);
#21=IFCDISTRIBUTIONPORT('0000000000000000000021',$,$,$,$,$,$,.SINK.,.CABLE.,.ELECTRICAL.);
#22=IFCRELCONNECTSPORTS('0000000000000000000022',$,$,$,#20,#21,$);
#23=IFCDISTRIBUTIONPORT('0000000000000000000023',$,$,$,$,$,$,.SINK.,.PIPE.,.DRAINAGE.);
#24=IFCDISTRIBUTIONPORT('0000000000000000000024',$,$,$,$,$,$,.SOURCE.,.PIPE.,.DRAINAGE.);
#25=IFCDISTRIBUTIONPORT('0000000000000000000025',$,$,$,$,$,$,.SINK.,.CABLE.,.CONTROL.);
#26=IFCDISTRIBUTIONPORT('0000000000000000000026',$,$,$,$,$,$,.SINK.,.CABLE.,.ELECTRICAL.);
#27=IFCRELNESTS('0000000000000000000027',$,$,$,#10,(#21,#23,#24,#25));
#28=IFCRELNESTS('0000000000000000000028',$,$,$,#11,(#20,#26));
#30=IFCDISTRIBUTIONPORT('0000000000000000000030',$,$,$,$,$,$,.SOURCE.,.CABLE.,.ELECTRICAL.);
#31=IFCDISTRIBUTIONPORT('0000000000000000000031',$,$,$,$,$,$,.SINK.,.CABLE.,.ELECTRICAL.);
#32=IFCRELCONNECTSPORTS('0000000000000000000032',$,$,$,#30,#31,$);
#33=IFCDISTRIBUTIONPORT('0000000000000000000033',$,$,$,$,$,$,.SOURCE.,.PIPE.,.SEWAGE.);
#34=IFCDISTRIBUTIONPORT('0000000000000000000034',$,$,$,$,$,$,.SOURCE.,.CABLE.,.ELECTRICAL.);
#35=IFCRELCONNECTSPORTS('0000000000000000000035',$,$,$,#34,#26,$);
#37=IFCRELNESTS('0000000000000000000037',$,$,$,#12,(#31,#33));
#38=IFCRELNESTS('0000000000000000000038',$,$,$,#13,(#30,#34));
#40=IFCPROPERTYSINGLEVALUE('RecordRef',$,IFCIDENTIFIER('PRIVATE-PUMP'),$);
#41=IFCPROPERTYSINGLEVALUE('SingleReceptacle',$,IFCBOOLEAN(.T.),$);
#42=IFCPROPERTYSINGLEVALUE('LabelVerified',$,IFCBOOLEAN(.F.),$);
#44=IFCPROPERTYSET('0000000000000000000044',$,'OregonPumpOutlet',$,(#40,#41,#42));
#45=IFCRELDEFINESBYPROPERTIES('0000000000000000000045',$,$,$,(#11),#44);
#50=IFCPROPERTYSINGLEVALUE('RecordRef',$,IFCIDENTIFIER('PRIVATE-PUMP'),$);
#51=IFCPROPERTYSINGLEVALUE('GfciProtected',$,IFCBOOLEAN(.T.),$);
#54=IFCPROPERTYSET('0000000000000000000054',$,'OregonPumpProtection',$,(#50,#51));
#55=IFCRELDEFINESBYPROPERTIES('0000000000000000000055',$,$,$,(#10),#54);
ENDSEC;
END-ISO-10303-21;
"""

RECEPTACLE = {
    "pump": "sump",
    "connection": "receptacle",
    "singleReceptacle": True,
    "labelVerified": False,
}
HARDWIRED = {"pump": "sewage", "connection": "hardwired"}


@unittest.skipUnless(
    importlib.util.find_spec("ifcopenshell"), "optional IFC dependency"
)
class PumpProtection(unittest.TestCase):
    def setUp(self):
        import ifcopenshell

        self.model = ifcopenshell.file.from_string(STEP)
        self.pump = self.model[SUMP]
        self.entry = {
            "edition": "2023 OESC",
            "recordRef": REF,
            "source": "PRIVATE-PROJECT",
            "scopeConfirmed": True,
            "exceptionsCleared": True,
            "recordConfirmed": True,
            "inventoryConfirmed": True,
            "wiringConfirmed": True,
            "feed": guid(OUTLET),
        }

    def sewage(self):
        self.pump = self.model[SEWAGE]
        self.entry["feed"] = guid(BOARD)

    def measure(self):
        self.trace = {}
        return pump_protection(self.pump, self.entry, self.trace)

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

    def value(self, number, kind, value):
        self.model[number].NominalValue = self.model.create_entity(kind, value)

    def test_schema_enumerations(self):
        import ifcopenshell

        schema = ifcopenshell.ifcopenshell_wrapper.schema_by_name("IFC4")
        for name, items in {
            "IfcPumpTypeEnum": ("SUMPPUMP", "USERDEFINED"),
            "IfcOutletTypeEnum": ("POWEROUTLET",),
            "IfcElectricDistributionBoardTypeEnum": ("DISTRIBUTIONBOARD",),
            "IfcDistributionSystemEnum": (
                "ELECTRICAL",
                "CONTROL",
                "DRAINAGE",
                "SEWAGE",
                "STORMWATER",
                "WASTEWATER",
            ),
        }.items():
            found = schema.declaration_by_name(name).enumeration_items()
            self.assertLessEqual(set(items), set(found), name)

    def test_receptacle(self):
        self.assertEqual(self.measure(), RECEPTACLE)
        self.assertEqual(
            self.trace,
            {
                "pump": guid(SUMP),
                "feed": guid(OUTLET),
                "feeds": [(guid(20), guid(21), guid(22))],
                "outlet": {
                    "definition": guid(44),
                    "steps": {
                        "RecordRef": 40,
                        "SingleReceptacle": 41,
                        "LabelVerified": 42,
                    },
                },
            },
        )

    def test_hardwired(self):
        self.sewage()
        self.assertEqual(self.measure(), HARDWIRED)
        self.assertEqual(
            self.trace,
            {
                "pump": guid(SEWAGE),
                "feed": guid(BOARD),
                "feeds": [(guid(30), guid(31), guid(32))],
            },
        )

    def test_hardwired_reads_no_outlet_record(self):
        """The record reference and any outlet survey are for receptacles only."""
        self.sewage()
        del self.entry["recordRef"]
        self.assertEqual(self.measure(), HARDWIRED)
        self.relate(
            "IfcRelDefinesByProperties",
            81,
            RelatedObjects=[self.model[BOARD]],
            RelatingPropertyDefinition=self.relate(
                "IfcPropertySet", 80, Name="OregonPumpOutlet"
            ),
        )
        self.assertEqual(self.measure(), HARDWIRED)

    def test_record_values_are_reported_not_judged(self):
        for single in (True, False):
            for label in (True, False):
                with self.subTest(single=single, label=label):
                    self.setUp()
                    self.value(41, "IfcBoolean", single)
                    self.value(42, "IfcBoolean", label)
                    self.assertEqual(
                        self.measure(),
                        {
                            **RECEPTACLE,
                            "singleReceptacle": single,
                            "labelVerified": label,
                        },
                    )

    def test_kind_follows_the_pump_not_the_feed(self):
        self.pump.PredefinedType = "USERDEFINED"
        self.pump.ObjectType = "SewagePump"
        self.assertEqual(self.measure(), {**RECEPTACLE, "pump": "sewage"})
        self.setUp()
        self.sewage()
        self.pump.PredefinedType = "SUMPPUMP"
        self.pump.ObjectType = None
        self.assertEqual(self.measure(), {**HARDWIRED, "pump": "sump"})
        self.pump.ObjectType = "Basement sump"
        self.assertEqual(self.measure(), {**HARDWIRED, "pump": "sump"})

    def test_manifest_fields(self):
        for name in ("feed", "wiringConfirmed", "recordRef"):
            with self.subTest(missing=name):
                self.setUp()
                del self.entry[name]
                self.rejected()
        for name, value in (
            ("wiringConfirmed", 1),
            ("wiringConfirmed", False),
            ("wiringConfirmed", "true"),
            ("feed", None),
            ("feed", [guid(OUTLET)]),
            ("feed", guid(BOARD)),
            ("feed", guid(SUMP)),
            ("feed", guid(999)),
            ("recordRef", ""),
            ("recordRef", " "),
            ("recordRef", None),
            ("recordRef", "OTHER-RECORD"),
            ("connection", "receptacle"),
            ("pump", "sump"),
            ("singleReceptacle", True),
            ("outlet", guid(OUTLET)),
        ):
            with self.subTest(name=name, value=value):
                self.setUp()
                self.entry[name] = value
                self.rejected()
        self.setUp()
        self.entry = [self.entry]
        self.rejected()
        self.setUp()
        self.sewage()
        self.entry["feed"] = guid(OUTLET)
        self.rejected()

    def test_schema_and_pump_classification(self):
        import ifcopenshell

        self.model = ifcopenshell.file.from_string(
            STEP.replace("('IFC4')", "('IFC4X3_ADD2')")
        )
        self.pump = self.model[SUMP]
        self.rejected()
        for kind, label in (
            ("SUMPPUMP", "SewagePump"),
            ("USERDEFINED", None),
            ("USERDEFINED", "sewagepump"),
            ("USERDEFINED", "SewagePump "),
            ("USERDEFINED", "SumpPump"),
            ("SUBMERSIBLEPUMP", "SewagePump"),
            ("SUBMERSIBLEPUMP", None),
            ("CIRCULATOR", None),
            ("NOTDEFINED", "SewagePump"),
            (None, "SewagePump"),
            (None, None),
        ):
            with self.subTest(kind=kind, label=label):
                self.setUp()
                self.pump.PredefinedType = kind
                self.pump.ObjectType = label
                self.rejected()
        for number in (OUTLET, BOARD, 21):
            with self.subTest(subject=number):
                self.setUp()
                self.pump = self.model[number]
                self.rejected()

    def test_feed_origin_classification(self):
        for number, kind in (
            (OUTLET, "DATAOUTLET"),
            (OUTLET, "COMMUNICATIONSOUTLET"),
            (OUTLET, "USERDEFINED"),
            (OUTLET, "NOTDEFINED"),
            (OUTLET, None),
            (BOARD, "SWITCHBOARD"),
            (BOARD, "CONSUMERUNIT"),
            (BOARD, "MOTORCONTROLCENTRE"),
            (BOARD, None),
        ):
            with self.subTest(number=number, kind=kind):
                self.setUp()
                if number == BOARD:
                    self.sewage()
                self.model[number].PredefinedType = kind
                self.rejected()
        for kind, attributes in (
            ("IfcSwitchingDevice", {"PredefinedType": "SWITCHDISCONNECTOR"}),
            ("IfcJunctionBox", {"PredefinedType": "POWER"}),
            ("IfcProtectiveDevice", {"PredefinedType": "CIRCUITBREAKER"}),
            ("IfcCableSegment", {"PredefinedType": "CABLESEGMENT"}),
            ("IfcElectricMotor", {"PredefinedType": "INDUCTION"}),
        ):
            with self.subTest(kind=kind):
                self.setUp()
                self.sewage()
                other = self.relate(kind, 80, **attributes)
                self.model[38].RelatingObject = other
                self.entry["feed"] = guid(80)
                self.rejected()

    def test_feed_must_be_traced(self):
        def no_link():
            self.model.remove(self.model[22])

        def reversed_link():
            link = self.model[22]
            link.RelatingPort, link.RelatedPort = link.RelatedPort, link.RelatingPort

        def realized():
            self.model[22].RealizingElement = self.relate(
                "IfcCableSegment", 80, PredefinedType="CABLESEGMENT"
            )

        def second_link():
            extra = self.port(80, "SOURCE")
            self.nest(38, extra)
            self.relate(
                "IfcRelConnectsPorts",
                81,
                RelatingPort=extra,
                RelatedPort=self.model[21],
            )

        def shared_source():
            extra = self.port(80, "SINK")
            self.nest(37, extra)
            self.model[SEWAGE].PredefinedType = "SUMPPUMP"
            self.relate(
                "IfcRelConnectsPorts",
                81,
                RelatingPort=self.model[20],
                RelatedPort=extra,
            )

        def second_inlet():
            self.nest(27, self.port(80, "SINK"))

        def no_inlet():
            self.model[27].RelatedObjects = tuple(self.model[n] for n in (23, 24, 25))

        def power_outlet_on_pump():
            self.nest(27, self.port(80, "SOURCE"))

        def control_inlet_only():
            self.model[21].SystemType = "CONTROL"

        def sink_origin():
            self.model[20].FlowDirection = "SINK"

        def control_origin():
            self.model[20].SystemType = "CONTROL"

        def pipe_origin():
            self.model[20].PredefinedType = "PIPE"

        def looped():
            self.model[28].RelatedObjects = (self.model[26],)
            self.nest(27, self.model[20])

        def orphan_origin():
            self.model[28].RelatedObjects = (self.model[26],)

        for change in (
            no_link,
            reversed_link,
            realized,
            second_link,
            shared_source,
            second_inlet,
            no_inlet,
            power_outlet_on_pump,
            control_inlet_only,
            sink_origin,
            control_origin,
            pipe_origin,
            looped,
            orphan_origin,
        ):
            with self.subTest(change=change.__name__):
                self.setUp()
                change()
                self.rejected()

    def test_ports_must_be_nested(self):
        """A port tied on by the older containment relation is not read."""
        for port, owner, relation, rest in (
            (21, SUMP, 27, (23, 24, 25)),
            (20, OUTLET, 28, (26,)),
        ):
            with self.subTest(port=port):
                self.setUp()
                self.model[relation].RelatedObjects = tuple(self.model[n] for n in rest)
                self.relate(
                    "IfcRelConnectsPortToElement",
                    80,
                    RelatingPort=self.model[port],
                    RelatedElement=self.model[owner],
                )
                self.rejected()
        self.setUp()
        self.relate(
            "IfcRelConnectsPortToElement",
            80,
            RelatingPort=self.model[21],
            RelatedElement=self.model[SUMP],
        )
        self.rejected()

    def test_pump_ports(self):
        for kind, system, flow in (
            ("PIPE", "DRAINAGE", "SOURCE"),
            ("PIPE", "SEWAGE", "SINK"),
            ("PIPE", "STORMWATER", "SOURCE"),
            ("PIPE", "WASTEWATER", "SOURCE"),
            ("PIPE", "DRAINAGE", "NOTDEFINED"),
            ("CABLE", "CONTROL", "SOURCE"),
            ("CABLE", "CONTROL", "SINK"),
        ):
            with self.subTest(kind=kind, system=system, flow=flow):
                self.setUp()
                self.nest(27, self.port(80, flow, kind, system))
                self.assertEqual(self.measure(), RECEPTACLE)
        for kind, system, flow in (
            ("PIPE", "REFRIGERATION", "SOURCE"),
            ("PIPE", "DOMESTICCOLDWATER", "SINK"),
            ("PIPE", "ELECTRICAL", "SINK"),
            ("PIPE", None, "SOURCE"),
            ("DUCT", "VENTILATION", "SOURCE"),
            ("CABLE", "SIGNAL", "SINK"),
            ("CABLE", "DATA", "SINK"),
            ("CABLE", "CONTROL", "SOURCEANDSINK"),
            ("CABLE", "CONTROL", "NOTDEFINED"),
            ("CABLE", None, "SINK"),
            ("CABLECARRIER", "ELECTRICAL", "SINK"),
            (None, "ELECTRICAL", "SINK"),
            (None, None, None),
        ):
            with self.subTest(kind=kind, system=system, flow=flow):
                self.setUp()
                self.nest(27, self.port(80, flow, kind, system))
                self.rejected()

    def test_pump_assemblies_and_types(self):
        def typed():
            self.relate(
                "IfcRelDefinesByType",
                81,
                RelatedObjects=[self.pump],
                RelatingType=self.relate("IfcPumpType", 80, PredefinedType="SUMPPUMP"),
            )

        def aggregated():
            self.relate(
                "IfcRelAggregates",
                81,
                RelatingObject=self.pump,
                RelatedObjects=[
                    self.relate("IfcElectricMotor", 80, PredefinedType="INDUCTION")
                ],
            )

        def part():
            self.relate(
                "IfcRelAggregates",
                81,
                RelatingObject=self.relate("IfcElementAssembly", 80),
                RelatedObjects=[self.pump],
            )

        def nested_part():
            self.nest(
                27,
                self.relate("IfcElectricMotor", 80, PredefinedType="INDUCTION"),
            )

        def element_connection():
            self.relate(
                "IfcRelConnectsElements",
                80,
                RelatingElement=self.model[BOARD],
                RelatedElement=self.pump,
            )

        def port_listed_twice():
            self.nest(27, self.model[23])

        def typed_outlet():
            self.relate(
                "IfcRelDefinesByType",
                81,
                RelatedObjects=[self.model[OUTLET]],
                RelatingType=self.relate(
                    "IfcOutletType", 80, PredefinedType="POWEROUTLET"
                ),
            )

        for change in (
            typed,
            aggregated,
            part,
            nested_part,
            element_connection,
            port_listed_twice,
            typed_outlet,
        ):
            with self.subTest(change=change.__name__):
                self.setUp()
                change()
                self.rejected()

    def test_system_assignment_must_agree(self):
        system = self.relate("IfcDistributionSystem", 80, PredefinedType="ELECTRICAL")
        self.relate(
            "IfcRelAssignsToGroup",
            81,
            RelatedObjects=[self.model[20]],
            RelatingGroup=system,
        )
        self.assertEqual(self.measure(), RECEPTACLE)
        system.PredefinedType = "LIGHTING"
        self.rejected()

    def test_identifiers(self):
        for number, value in (
            (SUMP, guid(SEWAGE)),
            (OUTLET, guid(BOARD)),
            (20, guid(30)),
            (21, guid(31)),
            (22, guid(32)),
            (44, guid(54)),
            (45, guid(55)),
            (OUTLET, "short"),
        ):
            with self.subTest(number=number, value=value):
                self.setUp()
                self.model[number].GlobalId = value
                if number == OUTLET:
                    self.entry["feed"] = value
                self.rejected()

    def test_outlet_record_ownership(self):
        def record(number):
            return self.relate(
                "IfcPropertySet",
                number,
                Name="OregonPumpOutlet",
                HasProperties=[
                    self.model.create_entity(
                        "IfcPropertySingleValue",
                        Name=name,
                        NominalValue=self.model.create_entity(kind, value),
                    )
                    for name, kind, value in (
                        ("RecordRef", "IfcIdentifier", REF),
                        ("SingleReceptacle", "IfcBoolean", True),
                        ("LabelVerified", "IfcBoolean", True),
                    )
                ],
            )

        def missing():
            self.model.remove(self.model[45])

        def duplicate():
            self.relate(
                "IfcRelDefinesByProperties",
                81,
                RelatedObjects=[self.model[OUTLET]],
                RelatingPropertyDefinition=record(80),
            )

        def shared_relation():
            self.model[45].RelatedObjects = (self.model[OUTLET], self.model[BOARD])

        def shared_set():
            self.relate(
                "IfcRelDefinesByProperties",
                80,
                RelatedObjects=[self.model[BOARD]],
                RelatingPropertyDefinition=self.model[44],
            )

        def shared_property():
            self.model[44].HasProperties = (
                self.model[50],
                self.model[41],
                self.model[42],
            )

        def on_the_pump():
            self.model[45].RelatedObjects = (self.pump,)

        def quantities():
            self.model.remove(self.model[44])
            self.model[45].RelatingPropertyDefinition = self.relate(
                "IfcElementQuantity", 44, Name="OregonPumpOutlet"
            )

        def renamed():
            self.model[44].Name = "OregonPumpProtection"

        for change in (
            missing,
            duplicate,
            shared_relation,
            shared_set,
            shared_property,
            on_the_pump,
            quantities,
            renamed,
        ):
            with self.subTest(change=change.__name__):
                self.setUp()
                change()
                self.rejected()

    def test_outlet_record_fields(self):
        for number, kind, value in (
            (40, "IfcIdentifier", "OTHER-RECORD"),
            (40, "IfcLabel", REF),
            (40, "IfcIdentifier", REF + " "),
            (41, "IfcLogical", True),
            (41, "IfcInteger", 1),
            (41, "IfcLabel", "true"),
            (42, "IfcLogical", False),
            (42, "IfcInteger", 0),
            (42, "IfcText", "verified"),
        ):
            with self.subTest(number=number, kind=kind, value=value):
                self.setUp()
                self.value(number, kind, value)
                self.rejected()
        for number in (40, 41, 42):
            with self.subTest(removed=number):
                self.setUp()
                self.model[44].HasProperties = tuple(
                    item for item in self.model[44].HasProperties if item.id() != number
                )
                self.rejected()
            with self.subTest(empty=number):
                self.setUp()
                self.model[number].NominalValue = None
                self.rejected()
        for name in ("singleReceptacle", "GfciProtected", "LabelVerified "):
            with self.subTest(extra=name):
                self.setUp()
                self.model[44].HasProperties = (
                    *self.model[44].HasProperties,
                    self.model.create_entity(
                        "IfcPropertySingleValue",
                        Name=name,
                        NominalValue=self.model.create_entity("IfcBoolean", True),
                    ),
                )
                self.rejected()
        self.setUp()
        self.model[41].Unit = self.model.create_entity(
            "IfcSIUnit", UnitType="ELECTRICCURRENTUNIT", Name="AMPERE"
        )
        self.rejected()

    def test_rejection_leaves_the_trace_empty(self):
        self.value(41, "IfcInteger", 1)
        self.rejected()
        self.assertEqual(self.trace, {})

    def test_malformed_input_is_reported_as_invalid(self):
        with self.assertRaises(ValueError):
            pump_protection(None, self.entry, {})
        with self.assertRaises(ValueError):
            pump_protection(self.pump, None, {})
        self.model[22].RelatingPort = self.model.create_entity("IfcDistributionPort")
        self.rejected()


if __name__ == "__main__":
    unittest.main()
