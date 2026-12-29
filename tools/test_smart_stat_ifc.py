"""Verify the rated modes and whole-watt capacity readings of one unitary equipment."""

import importlib.util
import unittest

from smart_stat_ifc import smart_stat

UNIT = "0000000000000000000010"
RATING = "0000000000000000000020"

STEP = """ISO-10303-21;
HEADER;
FILE_DESCRIPTION(('ViewDefinition [DesignTransferView]'),'2;1');
FILE_NAME('smart-stat.ifc','2026-12-28T00:00:00',('Test'),('Test'),'Test','Test','');
FILE_SCHEMA(('IFC4'));
ENDSEC;
DATA;
#1=IFCPROJECT('0000000000000000000001',$,'Synthetic ratings',$,$,$,$,$,#2);
#2=IFCUNITASSIGNMENT((#3,#4));
#3=IFCSIUNIT(*,.LENGTHUNIT.,.MILLI.,.METRE.);
#4=IFCSIUNIT(*,.POWERUNIT.,$,.WATT.);
#5=IFCSIUNIT(*,.POWERUNIT.,.KILO.,.WATT.);
#6=IFCSIUNIT(*,.POWERUNIT.,$,.WATT.);
#10=IFCUNITARYEQUIPMENT('0000000000000000000010',$,'Heat pump',$,$,$,$,$,.SPLITSYSTEM.);
#20=IFCPROPERTYSET('0000000000000000000020',$,'OregonRatedCapacity',$,(#21,#22));
#21=IFCPROPERTYSINGLEVALUE('Heating',$,IFCPOWERMEASURE(10.5506),#5);
#22=IFCPROPERTYSINGLEVALUE('Cooling',$,IFCPOWERMEASURE(7034.),#6);
#23=IFCRELDEFINESBYPROPERTIES('0000000000000000000023',$,$,$,(#10),#20);
#30=IFCPROPERTYSET('0000000000000000000030',$,'OregonSmartStat',$,(#31));
#31=IFCPROPERTYSINGLEVALUE('Installed',$,IFCBOOLEAN(.T.),$);
#32=IFCRELDEFINESBYPROPERTIES('0000000000000000000032',$,$,$,(#10),#30);
ENDSEC;
END-ISO-10303-21;
"""

HEATING = "#21=IFCPROPERTYSINGLEVALUE('Heating',$,IFCPOWERMEASURE(10.5506),#5);"
COOLING = "#22=IFCPROPERTYSINGLEVALUE('Cooling',$,IFCPOWERMEASURE(7034.),#6);"


@unittest.skipUnless(
    importlib.util.find_spec("ifcopenshell"), "optional IFC dependency"
)
class SmartStat(unittest.TestCase):
    def setUp(self):
        self.load(STEP)
        self.entry = {
            "edition": "2026 OEESC",
            "recordRef": "PRIVATE-UNIT",
            "source": "PRIVATE-PROJECT",
            "scopeConfirmed": True,
            "exceptionsCleared": True,
            "recordConfirmed": True,
            "inventoryConfirmed": True,
            "ratingsConfirmed": True,
            "errorW": 50,
            "modesConfirmed": "both",
        }

    def load(self, text):
        import ifcopenshell

        self.model = ifcopenshell.file.from_string(text)

    def measure(self):
        self.trace = {}
        return smart_stat(self.model.by_guid(UNIT), self.entry, self.trace)

    def rejected(self):
        with self.assertRaises(ValueError):
            self.measure()

    def test_reading(self):
        # 10.5506 kW rounds to 10551 W; the bound grows to cover the true value.
        self.assertEqual(
            self.measure(),
            {
                "mode": "both",
                "heatingW": {"value": 10551, "error": 51},
                "coolingW": {"value": 7034, "error": 51},
            },
        )
        self.assertEqual(self.trace["ratingDefinition"], RATING)
        self.assertEqual(self.trace["errorW"], 50)
        self.assertEqual(
            {
                k: (v["stepId"], v["unitStepId"])
                for k, v in self.trace["ratings"].items()
            },
            {"Heating": (21, 5), "Cooling": (22, 6)},
        )
        self.entry["errorW"] = 0
        self.model[20].HasProperties = (self.model[22], self.model[21])
        result = self.measure()
        self.assertEqual(result["heatingW"], {"value": 10551, "error": 1})
        self.assertEqual(result["coolingW"], {"value": 7034, "error": 1})
        # Context flags are the parent's to judge.
        self.entry["inventoryConfirmed"] = False
        del self.entry["edition"]
        self.assertEqual(self.measure()["mode"], "both")

    def test_single_modes(self):
        for mode, kept, dropped, reading in (
            ("heating", 21, "coolingW", {"value": 10551, "error": 51}),
            ("cooling", 22, "heatingW", {"value": 7034, "error": 51}),
        ):
            self.load(STEP)
            self.model[20].HasProperties = (self.model[kept],)
            # A rating lost from the model must not narrow a confirmed "both".
            self.rejected()
            self.entry["modesConfirmed"] = mode
            result = self.measure()
            self.assertEqual(result, {"mode": mode, mode + "W": reading})
            self.assertNotIn(dropped, result)
            self.assertEqual(len(self.trace["ratings"]), 1)
        # Nor may an unconfirmed rating widen a single confirmed mode.
        self.load(STEP)
        for mode in ("heating", "cooling"):
            self.entry["modesConfirmed"] = mode
            self.rejected()

    def test_rounding(self):
        for raw, reading in (
            (0.4, {"value": 0, "error": 51}),
            (7033.5, {"value": 7034, "error": 51}),
            (7034.25, {"value": 7034, "error": 51}),
            (1.0e20, {"value": 10**20, "error": 50 + 16384}),
        ):
            self.model[22].NominalValue.wrappedValue = raw
            self.assertEqual(self.measure()["coolingW"], reading)

    def test_entry(self):
        for key in ("ratingsConfirmed", "errorW", "modesConfirmed"):
            original = self.entry.pop(key)
            self.rejected()
            self.entry[key] = original
        for key, values in {
            "ratingsConfirmed": (False, 1, "yes", None),
            "errorW": (-1, True, 0.5, "50", None),
            "modesConfirmed": ("Both", "heat", "", None, ["heating"], 1),
            "scopeConfirmed": ("yes",),
            "mode": ("both",),
            "heatingW": ({"value": 1, "error": 0},),
            "coolingW": (7034,),
            "smartStat": (True,),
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
        for entry in (None, [], "both"):
            self.entry = entry
            self.rejected()

    def test_values_and_units(self):
        for old, new in (
            (HEATING, HEATING.replace(",#5)", ",$)")),
            (HEATING, HEATING.replace(",#5)", ",#3)")),
            (HEATING, HEATING.replace("IFCPOWERMEASURE", "IFCREAL")),
            (HEATING, HEATING.replace("IFCPOWERMEASURE(10.5506)", "IFCLABEL('10 kW')")),
            (HEATING, HEATING.replace("IFCPOWERMEASURE(10.5506)", "$")),
            (HEATING, HEATING.replace("10.5506", "0.")),
            (HEATING, HEATING.replace("10.5506", "-10.5506")),
            (COOLING, COOLING.replace("'Cooling'", "'cooling'")),
            (COOLING, COOLING.replace("'Cooling'", "'Heating'")),
            (COOLING, COOLING.replace("'Cooling'", "'Total'")),
            (
                COOLING,
                (
                    "#22=IFCPROPERTYBOUNDEDVALUE('Cooling',$,IFCPOWERMEASURE(7034.),"
                    "IFCPOWERMEASURE(7000.),#6,$);"
                ),
            ),
            (
                COOLING,
                (
                    "#22=IFCCOMPLEXPROPERTY('Cooling',$,'Rating',(#24));\n"
                    "#24=IFCPROPERTYSINGLEVALUE('Cooling',$,IFCPOWERMEASURE(7034.),#6);"
                ),
            ),
            (
                "#6=IFCSIUNIT(*,.POWERUNIT.,$,.WATT.);",
                "#6=IFCSIUNIT(*,.POWERUNIT.,.MEGA.,.WATT.);",
            ),
            (
                "#6=IFCSIUNIT(*,.POWERUNIT.,$,.WATT.);",
                "#6=IFCSIUNIT(*,.ENERGYUNIT.,$,.JOULE.);",
            ),
            (
                "#6=IFCSIUNIT(*,.POWERUNIT.,$,.WATT.);",
                (
                    "#6=IFCCONVERSIONBASEDUNIT(#7,.POWERUNIT.,'BTU/h',#8);\n"
                    "#7=IFCDIMENSIONALEXPONENTS(2,1,-3,0,0,0,0);\n"
                    "#8=IFCMEASUREWITHUNIT(IFCPOWERMEASURE(0.29307107),#4);"
                ),
            ),
            (
                "#6=IFCSIUNIT(*,.POWERUNIT.,$,.WATT.);",
                (
                    "#6=IFCDERIVEDUNIT((#7),.USERDEFINED.,'W');\n"
                    "#7=IFCDERIVEDUNITELEMENT(#4,1);"
                ),
            ),
            ("FILE_SCHEMA(('IFC4'))", "FILE_SCHEMA(('IFC4X3_ADD2'))"),
        ):
            self.assertIn(old, STEP)
            self.load(STEP.replace(old, new))
            self.rejected()

    def test_shared_property(self):
        self.model[30].HasProperties = (self.model[31], self.model[22])
        self.rejected()

    def test_equipment(self):
        for old, new in (
            (
                (
                    "#10=IFCUNITARYEQUIPMENT('0000000000000000000010',$,'Heat pump',"
                    "$,$,$,$,$,.SPLITSYSTEM.);"
                ),
                "#10=IFCBOILER('0000000000000000000010',$,'Heat pump',$,$,$,$,$,.WATER.);",
            ),
            (
                "'0000000000000000000020',$,'Oregon",
                "'0000000000000000000032',$,'Oregon",
            ),
            ("'0000000000000000000020',$,'Oregon", "'rating',$,'Oregon"),
            ("'OregonRatedCapacity'", "'oregonratedcapacity'"),
            ("'OregonRatedCapacity'", "' OregonRatedCapacity'"),
            ("'OregonRatedCapacity'", "'OregonCapacity'"),
            ("(#21,#22));", "());"),
            ("$,(#10),#20);", "$,(#10),#30);"),
        ):
            self.assertIn(old, STEP)
            self.load(STEP.replace(old, new))
            self.rejected()
        self.load(STEP)
        self.measure()
        self.model[10].PredefinedType = "AIRHANDLER"
        self.measure()
        self.model[10].GlobalId = "unit"
        with self.assertRaises(ValueError):
            smart_stat(self.model[10], self.entry, {})

    def test_assignment(self):
        cases = (
            # Rating shared with a second unit.
            lambda m: setattr(
                m[23],
                "RelatedObjects",
                (
                    m[10],
                    m.create_entity(
                        "IfcUnitaryEquipment", GlobalId="0000000000000000000040"
                    ),
                ),
            ),
            # Rating assigned twice.
            lambda m: m.create_entity(
                "IfcRelDefinesByProperties",
                GlobalId="0000000000000000000041",
                RelatedObjects=(m[10],),
                RelatingPropertyDefinition=m[20],
            ),
            # Second rating set.
            lambda m: m.create_entity(
                "IfcRelDefinesByProperties",
                GlobalId="0000000000000000000041",
                RelatedObjects=(m[10],),
                RelatingPropertyDefinition=m.create_entity(
                    "IfcPropertySet",
                    GlobalId="0000000000000000000042",
                    Name="OregonRatedCapacity",
                    HasProperties=(m[31],),
                ),
            ),
            # Rating also used as a type default.
            lambda m: m.create_entity(
                "IfcUnitaryEquipmentType",
                GlobalId="0000000000000000000043",
                HasPropertySets=(m[20],),
                PredefinedType="SPLITSYSTEM",
            ),
            # Typed occurrence, whose type may carry competing defaults.
            lambda m: m.create_entity(
                "IfcRelDefinesByType",
                GlobalId="0000000000000000000044",
                RelatedObjects=(m[10],),
                RelatingType=m.create_entity(
                    "IfcUnitaryEquipmentType",
                    GlobalId="0000000000000000000043",
                    PredefinedType="SPLITSYSTEM",
                ),
            ),
            # Competing readings in another set, nested or as a quantity.
            lambda m: setattr(m[31], "Name", "HeatingCapacity"),
            lambda m: setattr(m[31], "Name", " coolingW "),
            lambda m: setattr(
                m[30],
                "HasProperties",
                (
                    m.create_entity(
                        "IfcComplexProperty",
                        Name="Design",
                        UsageName="Design",
                        HasProperties=(
                            m.create_entity(
                                "IfcPropertySingleValue", Name="TotalCapacityKW"
                            ),
                        ),
                    ),
                ),
            ),
            lambda m: m.create_entity(
                "IfcRelDefinesByProperties",
                GlobalId="0000000000000000000045",
                RelatedObjects=(m[10],),
                RelatingPropertyDefinition=m.create_entity(
                    "IfcElementQuantity",
                    GlobalId="0000000000000000000046",
                    Name="Qto_Custom",
                    Quantities=(
                        m.create_entity(
                            "IfcQuantityCount", Name="RatedCapacity", CountValue=1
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
                "$,(#10),#20);", "$,(#10),IFCPROPERTYSETDEFINITIONSET((#20)));"
            )
        )
        self.assertEqual(self.measure()["mode"], "both")
        self.load(
            STEP.replace(
                "$,(#10),#30);", "$,(#10),IFCPROPERTYSETDEFINITIONSET((#30,#20)));"
            )
        )
        self.rejected()


if __name__ == "__main__":
    unittest.main()
