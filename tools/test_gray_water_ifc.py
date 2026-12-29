"""Verify the nominal inlet and overflow pipe readings of one gray water tank."""

import importlib.util
import unittest

from gray_water_ifc import gray_water

TANK = "0000000000000000000010"
INLET = "0000000000000000000020"
OVERFLOW = "0000000000000000000030"

STEP = """ISO-10303-21;
HEADER;
FILE_DESCRIPTION(('ViewDefinition [DesignTransferView]'),'2;1');
FILE_NAME('gray-water.ifc','2026-12-28T00:00:00',('Test'),('Test'),'Test','Test','');
FILE_SCHEMA(('IFC4'));
ENDSEC;
DATA;
#1=IFCPROJECT('0000000000000000000001',$,'Synthetic tank',$,$,$,$,$,#2);
#2=IFCUNITASSIGNMENT((#3));
#3=IFCSIUNIT(*,.LENGTHUNIT.,.MILLI.,.METRE.);
#4=IFCSIUNIT(*,.LENGTHUNIT.,.MILLI.,.METRE.);
#5=IFCSIUNIT(*,.LENGTHUNIT.,$,.METRE.);
#10=IFCTANK('0000000000000000000010',$,'Tank','Gray water','GrayWaterHoldingTank',$,$,$,.USERDEFINED.);
#20=IFCPIPESEGMENT('0000000000000000000020',$,'Inlet',$,$,$,$,$,.RIGIDSEGMENT.);
#21=IFCRELCONNECTSELEMENTS('0000000000000000000021',$,'GrayWaterInlet',$,$,#10,#20);
#22=IFCPROPERTYSET('0000000000000000000022',$,'Pset_PipeSegmentTypeCommon',$,(#23,#25));
#23=IFCPROPERTYSINGLEVALUE('NominalDiameter',$,IFCPOSITIVELENGTHMEASURE(50.),#4);
#24=IFCRELDEFINESBYPROPERTIES('0000000000000000000024',$,$,$,(#20),#22);
#25=IFCPROPERTYSINGLEVALUE('OuterDiameter',$,IFCPOSITIVELENGTHMEASURE(60.3),#4);
#30=IFCPIPESEGMENT('0000000000000000000030',$,'Overflow',$,$,$,$,$,.RIGIDSEGMENT.);
#31=IFCRELCONNECTSELEMENTS('0000000000000000000031',$,'GrayWaterOverflow',$,$,#10,#30);
#32=IFCPROPERTYSET('0000000000000000000032',$,'Pset_PipeSegmentTypeCommon',$,(#33));
#33=IFCPROPERTYSINGLEVALUE('NominalDiameter',$,IFCLENGTHMEASURE(0.05),#5);
#34=IFCRELDEFINESBYPROPERTIES('0000000000000000000034',$,$,$,(#30),#32);
#40=IFCPIPESEGMENT('0000000000000000000040',$,'Drain',$,$,$,$,$,.RIGIDSEGMENT.);
#41=IFCRELCONNECTSELEMENTS('0000000000000000000041',$,'Drain',$,$,#10,#40);
#42=IFCPROPERTYSET('0000000000000000000042',$,'OregonNotes',$,(#43));
#43=IFCPROPERTYSINGLEVALUE('Material',$,IFCLABEL('ABS'),$);
#44=IFCRELDEFINESBYPROPERTIES('0000000000000000000044',$,$,$,(#20),#42);
ENDSEC;
END-ISO-10303-21;
"""

TANK_LINE = (
    "#10=IFCTANK('0000000000000000000010',$,'Tank','Gray water',"
    "'GrayWaterHoldingTank',$,$,$,.USERDEFINED.);"
)
INLET_SIZE = (
    "#23=IFCPROPERTYSINGLEVALUE('NominalDiameter',$,IFCPOSITIVELENGTHMEASURE(50.),#4);"
)
INLET_LINK = (
    "#21=IFCRELCONNECTSELEMENTS('0000000000000000000021',$,'GrayWaterInlet',"
    "$,$,#10,#20);"
)


@unittest.skipUnless(
    importlib.util.find_spec("ifcopenshell"), "optional IFC dependency"
)
class GrayWater(unittest.TestCase):
    def setUp(self):
        self.load(STEP)
        self.entry = {
            "edition": "2023 OPSC",
            "recordRef": "PRIVATE-TANK",
            "source": "PRIVATE-PROJECT",
            "scopeConfirmed": True,
            "exceptionsCleared": True,
            "recordConfirmed": True,
            "inventoryConfirmed": True,
            "inlet": INLET,
            "overflow": OVERFLOW,
            "sizesConfirmed": True,
            "errorUm": 0,
        }

    def load(self, text):
        import ifcopenshell

        self.model = ifcopenshell.file.from_string(text)

    def measure(self):
        self.trace = {}
        return gray_water(self.model.by_guid(TANK), self.entry, self.trace)

    def rejected(self):
        with self.assertRaises(ValueError):
            self.measure()

    def test_reading(self):
        # A whole millimetre is the designation itself. The metre decimal 0.05
        # is not exact in binary, so its bound grows by one micrometre.
        self.assertEqual(
            self.measure(),
            {
                "inletUm": {"value": 50000, "error": 0},
                "overflowUm": {"value": 50000, "error": 1},
            },
        )
        self.assertEqual(self.trace["errorUm"], 0)
        self.assertEqual(
            {
                role: {k: v for k, v in pipe.items() if k != "micrometres"}
                for role, pipe in self.trace["pipes"].items()
            },
            {
                "inlet": {
                    "id": INLET,
                    "connection": "0000000000000000000021",
                    "sizeDefinition": "0000000000000000000022",
                    "stepId": 23,
                    "unitStepId": 4,
                    "roundingUm": 0,
                },
                "overflow": {
                    "id": OVERFLOW,
                    "connection": "0000000000000000000031",
                    "sizeDefinition": "0000000000000000000032",
                    "stepId": 33,
                    "unitStepId": 5,
                    "roundingUm": 1,
                },
            },
        )
        self.assertEqual(self.trace["pipes"]["inlet"]["micrometres"], "50000")
        self.entry["errorUm"] = 250
        self.assertEqual(
            self.measure(),
            {
                "inletUm": {"value": 50000, "error": 250},
                "overflowUm": {"value": 50000, "error": 251},
            },
        )
        # Context flags are the parent's to judge.
        self.entry["inventoryConfirmed"] = False
        del self.entry["edition"]
        self.assertEqual(self.measure()["inletUm"]["value"], 50000)

    def test_rounding(self):
        for step, raw, reading in (
            (23, 100.0, {"value": 100000, "error": 0}),
            (23, 1.0, {"value": 1000, "error": 0}),
            (23, 31.75, {"value": 31750, "error": 1}),
            (23, 50.0000004, {"value": 50000, "error": 1}),
            (23, 50.0006, {"value": 50001, "error": 1}),
            (23, 0.0004, {"value": 0, "error": 1}),
            (23, 1.0e20, {"value": 10**23, "error": 0}),
            (33, 2.0, {"value": 2000000, "error": 0}),
            (33, 0.5, {"value": 500000, "error": 0}),
            (33, 0.1, {"value": 100000, "error": 1}),
            (33, 0.0381, {"value": 38100, "error": 1}),
        ):
            self.load(STEP)
            self.model[step].NominalValue.wrappedValue = raw
            key = "inletUm" if step == 23 else "overflowUm"
            self.assertEqual(self.measure()[key], reading)

    def test_entry(self):
        for key in ("inlet", "overflow", "sizesConfirmed", "errorUm"):
            original = self.entry.pop(key)
            self.rejected()
            self.entry[key] = original
        for key, values in {
            "sizesConfirmed": (False, 1, "yes", None),
            "errorUm": (-1, True, 0.5, "0", None),
            "inlet": (OVERFLOW, TANK, "0000000000000000000040", "", None, 20),
            "overflow": (INLET, TANK, "0000000000000000000040", "", None, [OVERFLOW]),
            "scopeConfirmed": ("yes",),
            "inletUm": ({"value": 50000, "error": 0},),
            "overflowUm": (50000,),
            "tank": (TANK,),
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
        self.entry["inlet"], self.entry["overflow"] = OVERFLOW, INLET
        self.rejected()
        for entry in (None, [], INLET):
            self.entry = entry
            self.rejected()

    def test_values_and_units(self):
        for old, new in (
            (INLET_SIZE, INLET_SIZE.replace(",#4)", ",$)")),
            (INLET_SIZE, INLET_SIZE.replace("IFCPOSITIVELENGTHMEASURE", "IFCREAL")),
            (
                INLET_SIZE,
                INLET_SIZE.replace("IFCPOSITIVELENGTHMEASURE(50.)", "IFCLABEL('DN50')"),
            ),
            (INLET_SIZE, INLET_SIZE.replace("IFCPOSITIVELENGTHMEASURE(50.)", "$")),
            (INLET_SIZE, INLET_SIZE.replace("50.", "0.")),
            (INLET_SIZE, INLET_SIZE.replace("50.", "-50.")),
            (INLET_SIZE, INLET_SIZE.replace("'NominalDiameter'", "'nominaldiameter'")),
            (INLET_SIZE, INLET_SIZE.replace("'NominalDiameter'", "'Nominal Size'")),
            (INLET_SIZE, INLET_SIZE.replace("'NominalDiameter'", "'InnerDiameter'")),
            (
                INLET_SIZE,
                (
                    "#23=IFCPROPERTYBOUNDEDVALUE('NominalDiameter',$,"
                    "IFCPOSITIVELENGTHMEASURE(50.),IFCPOSITIVELENGTHMEASURE(40.),#4,$);"
                ),
            ),
            (
                INLET_SIZE,
                (
                    "#23=IFCCOMPLEXPROPERTY('NominalDiameter',$,'Size',(#26));\n"
                    "#26=IFCPROPERTYSINGLEVALUE('NominalDiameter',$,"
                    "IFCPOSITIVELENGTHMEASURE(50.),#4);"
                ),
            ),
            (
                "#4=IFCSIUNIT(*,.LENGTHUNIT.,.MILLI.,.METRE.);",
                "#4=IFCSIUNIT(*,.LENGTHUNIT.,.CENTI.,.METRE.);",
            ),
            (
                "#4=IFCSIUNIT(*,.LENGTHUNIT.,.MILLI.,.METRE.);",
                "#4=IFCSIUNIT(*,.AREAUNIT.,$,.SQUARE_METRE.);",
            ),
            (
                "#4=IFCSIUNIT(*,.LENGTHUNIT.,.MILLI.,.METRE.);",
                (
                    "#4=IFCCONVERSIONBASEDUNIT(#6,.LENGTHUNIT.,'inch',#7);\n"
                    "#6=IFCDIMENSIONALEXPONENTS(1,0,0,0,0,0,0);\n"
                    "#7=IFCMEASUREWITHUNIT(IFCLENGTHMEASURE(25.4),#3);"
                ),
            ),
            ("FILE_SCHEMA(('IFC4'))", "FILE_SCHEMA(('IFC4X3_ADD2'))"),
        ):
            self.assertIn(old, STEP)
            self.load(STEP.replace(old, new))
            self.rejected()
        # Either length measure reads alike in either explicit unit.
        self.load(STEP.replace("IFCLENGTHMEASURE(0.05),#5", "IFCLENGTHMEASURE(40.),#4"))
        self.assertEqual(self.measure()["overflowUm"], {"value": 40000, "error": 0})

    def test_shared_property(self):
        self.model[42].HasProperties = (self.model[43], self.model[33])
        self.rejected()
        self.load(STEP)
        self.model[32].HasProperties = (self.model[23],)
        self.rejected()

    def test_tank(self):
        for old, new in (
            (TANK_LINE, TANK_LINE.replace(".USERDEFINED.", ".STORAGE.")),
            (TANK_LINE, TANK_LINE.replace(".USERDEFINED.", ".NOTDEFINED.")),
            (TANK_LINE, TANK_LINE.replace(".USERDEFINED.", "$")),
            (TANK_LINE, TANK_LINE.replace("'GrayWaterHoldingTank'", "$")),
            (
                TANK_LINE,
                TANK_LINE.replace("'GrayWaterHoldingTank'", "'graywaterholdingtank'"),
            ),
            (
                TANK_LINE,
                TANK_LINE.replace("'GrayWaterHoldingTank'", "'RainWaterHoldingTank'"),
            ),
            (
                TANK_LINE,
                (
                    "#10=IFCFLOWSTORAGEDEVICE('0000000000000000000010',$,'Tank',$,"
                    "'GrayWaterHoldingTank',$,$,$);"
                ),
            ),
            # Identity shared with another root or malformed.
            ("'0000000000000000000022',$,'Pset", "'0000000000000000000044',$,'Pset"),
            ("'0000000000000000000022',$,'Pset", "'sizes',$,'Pset"),
            ("'0000000000000000000021',$,'Gray", "'0000000000000000000041',$,'Gray"),
            ("'0000000000000000000031',$,'Gray", "'overflow',$,'Gray"),
        ):
            self.assertIn(old, STEP)
            self.load(STEP.replace(old, new))
            self.rejected()
        self.load(STEP)
        self.model[10].GlobalId = "tank"
        with self.assertRaises(ValueError):
            gray_water(self.model[10], self.entry, {})
        self.load(STEP)
        self.model[40].GlobalId = INLET
        with self.assertRaises(ValueError):
            gray_water(self.model[10], self.entry, {})
        self.load(STEP)
        self.model.create_entity(
            "IfcRelDefinesByType",
            GlobalId="0000000000000000000050",
            RelatedObjects=(self.model[10],),
            RelatingType=self.model.create_entity(
                "IfcTankType",
                GlobalId="0000000000000000000051",
                PredefinedType="STORAGE",
            ),
        )
        self.rejected()

    def test_connections(self):
        for old, new in (
            (INLET_LINK, INLET_LINK.replace("'GrayWaterInlet'", "'graywaterinlet'")),
            (INLET_LINK, INLET_LINK.replace("'GrayWaterInlet'", "'Inlet'")),
            (INLET_LINK, INLET_LINK.replace("'GrayWaterInlet'", "'GrayWaterOverflow'")),
            (INLET_LINK, INLET_LINK.replace("'GrayWaterInlet'", "'Supply'")),
            (INLET_LINK, INLET_LINK.replace("'GrayWaterInlet'", "$")),
            # Reversed, so the tank is no longer the relating element.
            (INLET_LINK, INLET_LINK.replace("#10,#20", "#20,#10")),
            # Joined to another pipe or to something other than a pipe segment.
            (INLET_LINK, INLET_LINK.replace("#10,#20", "#10,#40")),
            (INLET_LINK, INLET_LINK.replace("#10,#20", "#10,#30")),
            (
                (
                    "#20=IFCPIPESEGMENT('0000000000000000000020',$,'Inlet',$,$,$,$,$,"
                    ".RIGIDSEGMENT.);"
                ),
                (
                    "#20=IFCPIPEFITTING('0000000000000000000020',$,'Inlet',$,$,$,$,$,"
                    ".BEND.);"
                ),
            ),
            (
                INLET_LINK,
                (
                    "#21=IFCRELCONNECTSWITHREALIZINGELEMENTS('0000000000000000000021',"
                    "$,'GrayWaterInlet',$,$,#10,#20,(#40),$);"
                ),
            ),
            # Rival connections under a similar name.
            ("$,'Drain',$,$,#10,#40);", "$,'GrayWaterInlet',$,$,#10,#40);"),
            ("$,'Drain',$,$,#10,#40);", "$,'Gray water overflow 2',$,$,#10,#40);"),
            ("$,'Drain',$,$,#10,#40);", "$,'INLET',$,$,#40,#10);"),
            ("$,'Drain',$,$,#10,#40);", "$,'Drain',$,$,#10,#20);"),
            ("$,'Drain',$,$,#10,#40);", "$,'Drain',$,$,#30,#10);"),
            ("$,'Drain',$,$,#10,#40);", "$,'GrayWaterInlet',$,$,#40,#20);"),
            ("$,'Drain',$,$,#10,#40);", "$,'Overflow',$,$,#30,#40);"),
        ):
            self.assertIn(old, STEP)
            self.load(STEP.replace(old, new))
            self.rejected()
        # Other tank connections and onward pipe runs are not this review's.
        self.load(STEP.replace("$,'Drain',$,$,#10,#40);", "$,$,$,$,#30,#40);"))
        self.assertEqual(self.measure()["inletUm"], {"value": 50000, "error": 0})

    def test_assignment(self):
        cases = (
            # Size set shared with a second pipe.
            lambda m: setattr(m[24], "RelatedObjects", (m[20], m[40])),
            # Size set assigned twice.
            lambda m: m.create_entity(
                "IfcRelDefinesByProperties",
                GlobalId="0000000000000000000050",
                RelatedObjects=(m[20],),
                RelatingPropertyDefinition=m[22],
            ),
            # Second size set, however its name is cased.
            lambda m: setattr(m[42], "Name", "Pset_PipeSegmentTypeCommon"),
            lambda m: setattr(m[42], "Name", " pset_pipesegmenttypecommon"),
            # Missing size set or size.
            lambda m: m.remove(m[24]),
            lambda m: setattr(m[22], "HasProperties", (m[25],)),
            lambda m: setattr(m[22], "Name", "Pset_PipeSegmentCommon"),
            # Size set also used as a type default.
            lambda m: m.create_entity(
                "IfcPipeSegmentType",
                GlobalId="0000000000000000000051",
                HasPropertySets=(m[22],),
                PredefinedType="RIGIDSEGMENT",
            ),
            # Typed pipe, whose type may carry a competing size.
            lambda m: m.create_entity(
                "IfcRelDefinesByType",
                GlobalId="0000000000000000000052",
                RelatedObjects=(m[30],),
                RelatingType=m.create_entity(
                    "IfcPipeSegmentType",
                    GlobalId="0000000000000000000051",
                    PredefinedType="RIGIDSEGMENT",
                ),
            ),
            # Competing sizes in the same set, another set, nested or a quantity.
            lambda m: setattr(m[25], "Name", "Nominal_Diameter"),
            lambda m: setattr(m[43], "Name", "NominalDiameter"),
            lambda m: setattr(m[43], "Name", " nominal size mm "),
            lambda m: setattr(
                m[42],
                "HasProperties",
                (
                    m.create_entity(
                        "IfcComplexProperty",
                        Name="Design",
                        UsageName="Design",
                        HasProperties=(
                            m.create_entity(
                                "IfcPropertySingleValue", Name="NominalDiameterUm"
                            ),
                        ),
                    ),
                ),
            ),
            lambda m: m.create_entity(
                "IfcRelDefinesByProperties",
                GlobalId="0000000000000000000053",
                RelatedObjects=(m[30],),
                RelatingPropertyDefinition=m.create_entity(
                    "IfcElementQuantity",
                    GlobalId="0000000000000000000054",
                    Name="Qto_Custom",
                    Quantities=(
                        m.create_entity(
                            "IfcQuantityLength", Name="NominalSize", LengthValue=40.0
                        ),
                    ),
                ),
            ),
        )
        for change in cases:
            self.load(STEP)
            self.measure()
            change(self.model)
            self.rejected()

    def test_grouped_set(self):
        self.load(
            STEP.replace(
                "$,(#20),#22);", "$,(#20),IFCPROPERTYSETDEFINITIONSET((#22)));"
            )
        )
        self.assertEqual(self.measure()["inletUm"], {"value": 50000, "error": 0})
        self.load(
            STEP.replace(
                "$,(#20),#42);", "$,(#20),IFCPROPERTYSETDEFINITIONSET((#42,#22)));"
            )
        )
        self.rejected()


if __name__ == "__main__":
    unittest.main()
