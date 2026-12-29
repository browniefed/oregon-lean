"""Verify the served fixture inventory, levels and least datum rise of a home AAV."""

import importlib.util
import unittest

from home_aav_ifc import home_aav

VALVE = "0000000000000000000040"
HOST = "0000000000000000000030"
BASIN = "0000000000000000000050"
PAN = "0000000000000000000051"

STEP = """ISO-10303-21;
HEADER;
FILE_DESCRIPTION(('ViewDefinition [DesignTransferView]'),'2;1');
FILE_NAME('home-aav.ifc','2026-12-28T00:00:00',('Test'),('Test'),'Test','Test','');
FILE_SCHEMA(('IFC4'));
ENDSEC;
DATA;
#1=IFCPROJECT('0000000000000000000001',$,'Synthetic survey',$,$,$,$,(#2),#3);
#2=IFCGEOMETRICREPRESENTATIONCONTEXT($,'Model',3,1.E-6,#4,$);
#3=IFCUNITASSIGNMENT((#5));
#4=IFCAXIS2PLACEMENT3D(#6,$,$);
#5=IFCSIUNIT(*,.LENGTHUNIT.,.MILLI.,.METRE.);
#6=IFCCARTESIANPOINT((0.,0.,0.));
#7=IFCDIRECTION((0.,0.,1.));
#8=IFCDIRECTION((0.,1.,0.));
#9=IFCLOCALPLACEMENT($,#4);
#10=IFCCARTESIANPOINT((0.,0.,3000.));
#11=IFCAXIS2PLACEMENT3D(#10,$,$);
#12=IFCLOCALPLACEMENT(#9,#11);
#13=IFCCARTESIANPOINT((500.,250.,1200.5));
#14=IFCAXIS2PLACEMENT3D(#13,#7,#8);
#15=IFCLOCALPLACEMENT(#12,#14);
#16=IFCCARTESIANPOINT((100.,0.,800.));
#17=IFCAXIS2PLACEMENT3D(#16,$,$);
#18=IFCLOCALPLACEMENT(#12,#17);
#19=IFCCARTESIANPOINT((0.,900.,3350.25));
#20=IFCAXIS2PLACEMENT3D(#19,$,$);
#21=IFCLOCALPLACEMENT(#9,#20);
#22=IFCBUILDING('0000000000000000000022',$,'Home',$,$,#9,$,$,.ELEMENT.,$,$,$);
#23=IFCBUILDINGSTOREY('0000000000000000000023',$,'Lower',$,$,#9,$,$,.ELEMENT.,0.);
#24=IFCBUILDINGSTOREY('0000000000000000000024',$,'Upper',$,$,#12,$,$,.ELEMENT.,3000.);
#25=IFCRELAGGREGATES('0000000000000000000025',$,$,$,#22,(#23,#24));
#30=IFCSPACE('0000000000000000000030',$,'Host',$,'ReviewedNonPlenum',#12,$,$,.ELEMENT.,.USERDEFINED.,$);
#31=IFCSPACE('0000000000000000000031',$,'Bath',$,$,#12,$,$,.ELEMENT.,.INTERNAL.,$);
#32=IFCRELAGGREGATES('0000000000000000000032',$,$,$,#24,(#30,#31));
#33=IFCRELAGGREGATES('0000000000000000000033',$,$,$,#23,());
#40=IFCVALVE('0000000000000000000040',$,'Vent valve',$,'AirAdmittanceValve',#15,$,$,.USERDEFINED.);
#41=IFCRELCONTAINEDINSPATIALSTRUCTURE('0000000000000000000041',$,$,$,(#40),#30);
#50=IFCSANITARYTERMINAL('0000000000000000000050',$,'Basin',$,$,#18,$,$,.WASHHANDBASIN.);
#51=IFCSANITARYTERMINAL('0000000000000000000051',$,'Pan',$,$,#21,$,$,.TOILETPAN.);
#52=IFCRELCONTAINEDINSPATIALSTRUCTURE('0000000000000000000052',$,$,$,(#50,#51),#31);
#53=IFCRELCONNECTSELEMENTS('0000000000000000000053',$,'AAVServes',$,$,#40,#50);
#54=IFCRELCONNECTSELEMENTS('0000000000000000000054',$,'AAVServes',$,$,#40,#51);
ENDSEC;
END-ISO-10303-21;
"""


@unittest.skipUnless(
    importlib.util.find_spec("ifcopenshell"), "optional IFC dependency"
)
class HomeAAV(unittest.TestCase):
    def setUp(self):
        self.load(STEP)
        self.entry = {
            "edition": "2026 OPSC",
            "recordRef": "PRIVATE-VALVE",
            "source": "PRIVATE-PROJECT",
            "scopeConfirmed": True,
            "exceptionsCleared": True,
            "recordConfirmed": True,
            "inventoryConfirmed": True,
            "host": HOST,
            "hostConfirmed": True,
            "errorUm": 500,
            "datumsConfirmed": True,
            "fixtures": [
                {"id": BASIN, "type": "WASHHANDBASIN"},
                {"id": PAN, "type": "TOILETPAN"},
            ],
        }

    def load(self, text):
        import ifcopenshell

        self.model = ifcopenshell.file.from_string(text)

    def measure(self):
        self.trace = {}
        return home_aav(self.model.by_guid(VALVE), self.entry, self.trace)

    def rejected(self):
        with self.assertRaises(ValueError):
            self.measure()

    def test_reading(self):
        # Valve 3000 + 1200.5; basin 3000 + 800; pan 3350.25 in the world frame.
        self.assertEqual(
            self.measure(),
            {
                "fixtureCount": 2,
                "sameLevel": True,
                "inAirPlenum": False,
                "minimumRiseUm": {"value": 400500, "error": 1001},
            },
        )
        self.assertEqual(self.trace["host"], HOST)
        self.assertEqual(self.trace["governingFixture"], BASIN)
        self.assertEqual(
            [f["riseMm"] for f in self.trace["fixtures"]], ["801/2", "3401/4"]
        )
        self.entry["fixtures"].reverse()
        self.entry["errorUm"] = 0
        self.assertEqual(self.measure()["minimumRiseUm"], {"value": 400500, "error": 1})
        self.model[5].Prefix = None
        self.assertEqual(
            self.measure()["minimumRiseUm"], {"value": 400500000, "error": 3}
        )

    def test_nested_and_rounded(self):
        self.model[19].Coordinates = (0.0, 900.0, 3350.2504)
        self.model[16].Coordinates = (100.0, 0.0, 1200.5)
        result = self.measure()["minimumRiseUm"]
        self.assertEqual(self.trace["governingFixture"], BASIN)
        self.assertEqual(result, {"value": 0, "error": 1001})
        self.model[13].Coordinates = (500.0, 250.0, 351.0)
        self.assertEqual(self.trace["governingFixture"], BASIN)
        self.rejected()
        self.model[16].Coordinates = (100.0, 0.0, 0.0)
        result = self.measure()
        self.assertEqual(self.trace["governingFixture"], PAN)
        # 749.6 um rounds to 750, and the bound grows to cover the true value.
        self.assertEqual(result["minimumRiseUm"], {"value": 750, "error": 1001})

    def test_negative_rise(self):
        self.model[13].Coordinates = (500.0, 250.0, 350.0)
        self.rejected()

    def test_levels_and_plenum(self):
        self.model[32].RelatedObjects = (self.model[30],)
        self.model[33].RelatedObjects = (self.model[31],)
        result = self.measure()
        self.assertTrue(result["sameLevel"])
        self.assertEqual(result["minimumRiseUm"]["value"], 400500)
        self.assertEqual(
            {f["storey"] for f in self.trace["fixtures"]}, {"0000000000000000000023"}
        )
        self.model[30].ObjectType = "ReturnAirPlenum"
        self.assertTrue(self.measure()["inAirPlenum"])
        self.model[30].ObjectType = "Plenum"
        self.rejected()

    def test_split_group(self):
        self.model[32].RelatedObjects = (self.model[30],)
        self.model[33].RelatedObjects = (self.model[31],)
        self.model[52].RelatedElements = (self.model[50],)
        self.model[41].RelatedElements = (self.model[40], self.model[51])
        self.assertFalse(self.measure()["sameLevel"])

    def test_entry(self):
        for key in ("host", "hostConfirmed", "errorUm", "fixtures", "datumsConfirmed"):
            original = self.entry.pop(key)
            self.rejected()
            self.entry[key] = original
        for key, values in {
            "errorUm": (-1, True, 0.5, None),
            "datumsConfirmed": (False, 1, None),
            "hostConfirmed": (False, 1),
            "host": ("0000000000000000000031", None),
            "scopeConfirmed": ("yes",),
            "minimumRiseUm": ({"value": 1, "error": 0},),
            "sameLevel": (True,),
            "fixtureCount": (2,),
            "inAirPlenum": (False,),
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

    def test_manifest(self):
        basin, pan = self.entry["fixtures"]
        for invalid in (
            [],
            None,
            [basin],
            [basin, pan, pan],
            [basin, pan, {"id": VALVE, "type": "TOILETPAN"}],
            [basin, {"id": HOST, "type": "TOILETPAN"}],
            [basin, {"id": PAN, "type": "URINAL"}],
            [basin, {"id": PAN}],
            [basin, {"id": PAN, "type": "TOILETPAN", "riseUm": 1}],
            [basin, {"id": PAN, "type": None}],
            [BASIN, PAN],
        ):
            self.entry["fixtures"] = invalid
            self.rejected()

    def test_classification(self):
        for item, name, value in (
            (40, "ObjectType", "Valve"),
            (40, "PredefinedType", "CHECK"),
            (51, "PredefinedType", "URINAL"),
            (51, "PredefinedType", None),
            (53, "Name", "Serves"),
            (53, "Name", None),
            (54, "GlobalId", "0000000000000000000053"),
            (51, "GlobalId", "pan"),
            (51, "ObjectPlacement", None),
            (31, "CompositionType", "PARTIAL"),
            (24, "CompositionType", None),
        ):
            original = getattr(self.model[item], name)
            setattr(self.model[item], name, value)
            self.rejected()
            setattr(self.model[item], name, original)
        self.measure()
        self.model[51].PredefinedType = "USERDEFINED"
        self.entry["fixtures"][1]["type"] = "USERDEFINED"
        self.rejected()

    def test_links(self):
        valve, basin, pan = (self.model[i] for i in (40, 50, 51))
        link = self.model[54]
        link.RelatingElement, link.RelatedElement = pan, valve
        self.rejected()
        link.RelatingElement, link.RelatedElement = basin, pan
        self.rejected()
        link.RelatingElement, link.RelatedElement = valve, basin
        self.rejected()
        link.RelatingElement, link.RelatedElement = valve, pan
        self.measure()
        extra = self.model.create_entity(
            "IfcRelConnectsElements",
            GlobalId="0000000000000000000060",
            Name="AAVServes",
            RelatingElement=valve,
            RelatedElement=pan,
        )
        self.rejected()
        other = self.model.create_entity(
            "IfcSanitaryTerminal",
            GlobalId="0000000000000000000061",
            ObjectPlacement=self.model[21],
            PredefinedType="SINK",
        )
        self.model[52].RelatedElements = (basin, pan, other)
        extra.RelatedElement = other
        self.rejected()
        self.entry["fixtures"].append({"id": other.GlobalId, "type": "SINK"})
        self.assertEqual(self.measure()["fixtureCount"], 3)
        extra.RelatingElement, extra.RelatedElement = other, pan
        self.entry["fixtures"].pop()
        self.rejected()
        self.model.remove(extra)
        self.measure()

    def test_subtype_link(self):
        self.load(
            STEP.replace(
                "#54=IFCRELCONNECTSELEMENTS('0000000000000000000054',$,'AAVServes',$,$,#40,#51);",
                "#54=IFCRELCONNECTSWITHREALIZINGELEMENTS('0000000000000000000054',"
                "$,'AAVServes',$,$,#40,#51,(#50),$);",
            )
        )
        self.rejected()

    def test_structure(self):
        cases = (
            # Fixture contained by the storey rather than a space.
            lambda m: setattr(m[52], "RelatingStructure", m[24]),
            # Fixture space left out of every storey.
            lambda m: setattr(m[32], "RelatedObjects", (m[30],)),
            # Host space left out of every storey.
            lambda m: setattr(m[32], "RelatedObjects", (m[31],)),
            # Fixture space aggregated into two storeys.
            lambda m: setattr(m[33], "RelatedObjects", (m[31],)),
            # Space nested under another space instead of a storey.
            lambda m: (
                setattr(m[33], "RelatingObject", m[30])
                or setattr(m[33], "RelatedObjects", (m[31],))
                or setattr(m[32], "RelatedObjects", (m[30],))
            ),
            # Storey outside any building.
            lambda m: setattr(m[25], "RelatedObjects", (m[23],)),
            # Fixture contained twice.
            lambda m: m.create_entity(
                "IfcRelContainedInSpatialStructure",
                GlobalId="0000000000000000000062",
                RelatedElements=(m[51],),
                RelatingStructure=m[30],
            ),
            # Fixture also referenced from another storey.
            lambda m: m.create_entity(
                "IfcRelReferencedInSpatialStructure",
                GlobalId="0000000000000000000063",
                RelatedElements=(m[51],),
                RelatingStructure=m[23],
            ),
        )
        for change in cases:
            self.load(STEP)
            self.measure()
            change(self.model)
            self.rejected()

    def test_two_buildings(self):
        self.load(
            STEP.replace("#22,(#23,#24));", "#22,(#24));")
            .replace(
                "#23,());",
                "#23,(#31));\n#26=IFCBUILDING('0000000000000000000026',$,'Shed',$,$,#9,$,$,"
                ".ELEMENT.,$,$,$);\n"
                "#27=IFCRELAGGREGATES('0000000000000000000027',$,$,$,#26,(#23));",
            )
            .replace("#24,(#30,#31));", "#24,(#30));")
        )
        self.rejected()

    def test_frames_and_units(self):
        for text in (
            STEP.replace("FILE_SCHEMA(('IFC4'))", "FILE_SCHEMA(('IFC4X3_ADD2'))"),
            STEP.replace(".MILLI.,.METRE.", ".CENTI.,.METRE."),
            STEP.replace("#3=IFCUNITASSIGNMENT((#5));", "#3=IFCUNITASSIGNMENT(());"),
            STEP.replace("3,1.E-6,#4", "3,$,#4"),
            STEP.replace("3,1.E-6,#4", "3,0.,#4"),
            STEP.replace("#7=IFCDIRECTION((0.,0.,1.))", "#7=IFCDIRECTION((0.,1.,0.))"),
            STEP.replace("#8=IFCDIRECTION((0.,1.,0.))", "#8=IFCDIRECTION((1.,1.,0.))"),
            STEP.replace(
                "#14=IFCAXIS2PLACEMENT3D(#13,#7,#8)",
                "#14=IFCAXIS2PLACEMENT3D(#13,#7,$)",
            ),
            STEP.replace(
                "#11=IFCAXIS2PLACEMENT3D(#10,$,$)", "#11=IFCAXIS2PLACEMENT3D(#10,#8,#7)"
            ),
            STEP.replace("(0.,900.,3350.25)", "(0.,900.)"),
            STEP.replace(
                "#21=IFCLOCALPLACEMENT(#9,#20)", "#21=IFCLOCALPLACEMENT(#9,$)"
            ),
        ):
            self.load(text)
            self.rejected()
        self.load(STEP)
        self.model[9].PlacementRelTo = self.model[12]
        self.rejected()

    def test_wide_error(self):
        self.model[10].Coordinates = (0.0, 0.0, 3.0e15)
        result = self.measure()["minimumRiseUm"]
        self.assertEqual(result["value"], 400500)
        self.assertGreater(result["error"], 1000 + 2000)


if __name__ == "__main__":
    unittest.main()
