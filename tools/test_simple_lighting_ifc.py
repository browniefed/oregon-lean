"""Independent IFC4 example for gross area and a complete fixture inventory."""

import importlib.util
import unittest
from copy import deepcopy
from fractions import Fraction

if __package__:
    from .simple_lighting_ifc import simple_lighting
else:
    from simple_lighting_ifc import simple_lighting


def guid(number):
    return f"{number:022d}"


ENTRY = {
    "areaBasisConfirmed": True,
    "areaErrorMilliFt2": 4,
    "singleInteriorUseConfirmed": True,
    "noGarageOrExteriorConfirmed": True,
    "fixturesConfirmed": True,
    "fixtures": [guid(40), guid(30)],
    "inputErrorMilliW": 7,
}
STEP = f"""ISO-10303-21;
HEADER;
FILE_DESCRIPTION(('ViewDefinition [DesignTransferView]'),'2;1');
FILE_NAME('lighting.ifc','2026-12-28T00:00:00',('Oregon Lean'),('Oregon Lean'),'Oregon Lean','Oregon Lean','');
FILE_SCHEMA(('IFC4'));
ENDSEC;
DATA;
#1=IFCPROJECT('{guid(1)}',$,'Lighting',$,$,$,$,(#2),#3);
#2=IFCGEOMETRICREPRESENTATIONCONTEXT($,'Model',3,1.E-6,#4,$);
#3=IFCUNITASSIGNMENT((#5,#7,#8));
#4=IFCAXIS2PLACEMENT3D(#6,$,$);
#5=IFCSIUNIT(*,.LENGTHUNIT.,$,.METRE.);
#6=IFCCARTESIANPOINT((0.,0.,0.));
#7=IFCSIUNIT(*,.AREAUNIT.,$,.SQUARE_METRE.);
#8=IFCSIUNIT(*,.POWERUNIT.,$,.WATT.);
#10=IFCBUILDING('{guid(10)}',$,'Office',$,$,$,$,$,.ELEMENT.,$,$,$);
#11=IFCRELAGGREGATES('{guid(11)}',$,$,$,#1,(#10));
#12=IFCBUILDINGSTOREY('{guid(12)}',$,'Lower',$,$,$,$,$,.ELEMENT.,0.);
#13=IFCBUILDINGSTOREY('{guid(13)}',$,'Upper',$,$,$,$,$,.ELEMENT.,3.);
#14=IFCRELAGGREGATES('{guid(14)}',$,$,$,#10,(#12,#13));
#15=IFCSPACE('{guid(15)}',$,'Office A',$,$,$,$,$,.ELEMENT.,.INTERNAL.,$);
#16=IFCRELAGGREGATES('{guid(16)}',$,$,$,#12,(#15));
#17=IFCSPACE('{guid(17)}',$,'Office B',$,$,$,$,$,.ELEMENT.,.INTERNAL.,$);
#18=IFCRELAGGREGATES('{guid(18)}',$,$,$,#13,(#17));
#20=IFCELEMENTQUANTITY('{guid(20)}',$,'Qto_BuildingBaseQuantities',$,'BaseQuantities',(#21));
#21=IFCQUANTITYAREA('GrossFloorArea',$,$,185.80608,$);
#23=IFCRELDEFINESBYPROPERTIES('{guid(23)}',$,$,$,(#10),#20);
#30=IFCLIGHTFIXTURE('{guid(30)}',$,'A',$,$,$,$,$,.POINTSOURCE.);
#31=IFCRELCONTAINEDINSPATIALSTRUCTURE('{guid(31)}',$,$,$,(#30),#15);
#32=IFCPROPERTYSET('{guid(32)}',$,'OregonLightingInput',$,(#33));
#33=IFCPROPERTYSINGLEVALUE('InputPower',$,IFCPOWERMEASURE(100.25),$);
#34=IFCRELDEFINESBYPROPERTIES('{guid(34)}',$,$,$,(#30),#32);
#40=IFCLIGHTFIXTURE('{guid(40)}',$,'B',$,$,$,$,$,.DIRECTIONSOURCE.);
#41=IFCRELCONTAINEDINSPATIALSTRUCTURE('{guid(41)}',$,$,$,(#40),#17);
#42=IFCPROPERTYSET('{guid(42)}',$,'OregonLightingInput',$,(#43));
#43=IFCPROPERTYSINGLEVALUE('InputPower',$,IFCPOWERMEASURE(55.125),$);
#44=IFCRELDEFINESBYPROPERTIES('{guid(44)}',$,$,$,(#40),#42);
#50=IFCPROPERTYSET('{guid(50)}',$,'Other',$,(#51));
#51=IFCPROPERTYSINGLEVALUE('RecordRef',$,IFCIDENTIFIER('A'),$);
#52=IFCRELDEFINESBYPROPERTIES('{guid(52)}',$,$,$,(#30),#50);
ENDSEC;
END-ISO-10303-21;
"""


@unittest.skipUnless(
    importlib.util.find_spec("ifcopenshell"), "optional IFC dependency"
)
class SimpleLighting(unittest.TestCase):
    def setUp(self):
        import ifcopenshell

        self.model = ifcopenshell.file.from_string(STEP)
        self.entry = deepcopy(ENTRY)
        self.trace = {"existing": True}

    def read(self, **changes):
        return simple_lighting(self.model[10], dict(self.entry, **changes), self.trace)

    def rejected(self, **changes):
        before = deepcopy(self.trace)
        with self.assertRaises(ValueError):
            self.read(**changes)
        self.assertEqual(self.trace, before)

    def test_schema(self):
        import ifcopenshell.validate

        logger = ifcopenshell.validate.json_logger()
        ifcopenshell.validate.validate(
            self.model, logger, express_rules=bool(importlib.util.find_spec("pytest"))
        )
        self.assertEqual(logger.statements, [])

    def test_area_inputs_and_provenance(self):
        result = self.read(recordRef="Office-1", inventoryConfirmed=True)
        self.assertEqual(
            result,
            {
                "grossMilliFt2": {"value": 2_000_000, "error": 5},
                "inputMilliW": {"value": 155_375, "error": 8},
                "fixtureCount": 2,
            },
        )
        self.assertIs(type(result["fixtureCount"]), int)
        self.assertEqual(self.entry, ENTRY)
        self.assertTrue(self.trace["existing"])
        self.assertEqual(self.trace["areaStep"], 21)
        self.assertEqual(self.trace["areaDefinition"], guid(20))
        self.assertEqual(self.trace["inputUnitStepId"], 8)
        self.assertEqual(self.trace["inputErrorMilliW"], 7)
        self.assertEqual(self.trace["inputRoundingMilliW"], 1)
        self.assertEqual(list(self.trace["fixtures"]), [guid(30), guid(40)])
        self.assertEqual(
            self.trace["fixtures"][guid(40)],
            {
                "space": guid(17),
                "inputDefinition": guid(42),
                "inputPropertyStepId": 43,
                "inputW": 55.125,
            },
        )

    def test_required_review_and_integer_errors(self):
        for key in ENTRY:
            with self.subTest(missing=key):
                self.entry = dict(ENTRY)
                del self.entry[key]
                self.rejected()
        self.entry = dict(ENTRY)
        for key in ENTRY:
            if key.endswith("Confirmed"):
                for value in (False, 1, "true", None):
                    self.rejected(**{key: value})
            elif "Error" in key:
                for value in (True, False, -1, 0.1, None, "0"):
                    self.rejected(**{key: value})
        for key in (
            "grossMilliFt2",
            "GrossFloorArea",
            "inputMilliW",
            "InputPower",
            "fixtureCount",
            "readings",
            "value",
            "error",
            "inputW",
        ):
            with self.subTest(override=key):
                self.rejected(**{key: 1})

    def test_reconcile_whole_model_even_if_review_agrees(self):
        for refs in (
            None,
            (),
            [],
            {},
            guid(30),
            [guid(40)],
            [guid(40), guid(15)],
            [guid(30), None],
            ENTRY["fixtures"] + [guid(30)],
            ENTRY["fixtures"] + [guid(60)],
        ):
            self.rejected(fixtures=refs)
        m = self.model
        m.remove(m[41])
        self.rejected()
        self.rejected(fixtures=[guid(30)])
        m.remove(m[40])
        self.assertEqual(self.read(fixtures=[guid(30)])["fixtureCount"], 1)
        m.remove(m[30])
        self.rejected(fixtures=[])

    def test_additional_unassigned_light_with_valid_power(self):
        m = self.model
        light = m.create_entity("IfcLightFixture", GlobalId=guid(60))
        prop = m.create_entity(
            "IfcPropertySingleValue",
            Name="InputPower",
            NominalValue=m.create_entity("IfcPowerMeasure", 1.0),
        )
        pset = m.create_entity(
            "IfcPropertySet",
            GlobalId=guid(61),
            Name="OregonLightingInput",
            HasProperties=[prop],
        )
        m.create_entity(
            "IfcRelDefinesByProperties",
            GlobalId=guid(62),
            RelatedObjects=[light],
            RelatingPropertyDefinition=pset,
        )
        refs = ENTRY["fixtures"] + [guid(60)]
        self.rejected()
        self.rejected(fixtures=refs)
        m[31].RelatedElements = [m[30], light]
        self.rejected()
        self.assertEqual(self.read(fixtures=refs)["inputMilliW"]["value"], 156_375)

    def test_repeated_or_indirect_containment(self):
        m = self.model
        for host in (10, 12):
            m[31].RelatingStructure = m[host]
            self.rejected()
        m[31].RelatingStructure = m[15]
        for ids in ((30, 30), (30, 40)):
            m[31].RelatedElements = [m[n] for n in ids]
            self.rejected()
        m[31].RelatedElements = [m[30]]
        for kind, fields in (
            (
                "IfcRelReferencedInSpatialStructure",
                {"RelatingStructure": m[17], "RelatedElements": [m[30]]},
            ),
            ("IfcRelNests", {"RelatingObject": m[40], "RelatedObjects": [m[30]]}),
            ("IfcRelAggregates", {"RelatingObject": m[40], "RelatedObjects": [m[30]]}),
        ):
            link = m.create_entity(kind, GlobalId=guid(60), **fields)
            self.rejected()
            m.remove(link)

    def test_spatial_scope(self):
        m = self.model
        for kind in ("IfcBuilding", "IfcBuildingStorey", "IfcSpace"):
            orphan = m.create_entity(kind, GlobalId=guid(60), CompositionType="ELEMENT")
            self.rejected()
            m.remove(orphan)
        for n in (10, 12, 15):
            m[n].CompositionType = "PARTIAL"
            self.rejected()
            m[n].CompositionType = "ELEMENT"
        for kind in ("EXTERNAL", "PARKING", "NOTDEFINED", None):
            m[15].PredefinedType = kind
            self.rejected()
        m[15].PredefinedType = "INTERNAL"
        m[15].ObjectType = " Garage "
        self.rejected()
        m[15].ObjectType = None
        m[16].RelatingObject = m[10]
        self.rejected()
        m[16].RelatingObject = m[12]
        m[14].RelatedObjects = [m[12], m[12], m[13]]
        self.rejected()

    def test_subject_and_identities(self):
        import ifcopenshell

        m = self.model
        other = ifcopenshell.file(schema="IFC4X3").create_entity("IfcBuilding")
        for obj in (None, other, m[12], m[15], m[30]):
            with self.assertRaises(ValueError):
                simple_lighting(obj, ENTRY, self.trace)
        for n in (10, 12, 15, 20, 30, 31, 32, 40):
            m[50].GlobalId = guid(n)
            self.rejected()
        m[50].GlobalId = guid(50)
        m[30].GlobalId = guid(40)
        self.rejected(fixtures=[guid(40)])
        m[30].GlobalId = "invalid"
        self.rejected(fixtures=["invalid", guid(40)])

    def test_explicit_exterior_scope_conflicts(self):
        m = self.model
        for subject, name in ((30, "IsExternal"), (15, "Exterior")):
            m[52].RelatedObjects = [m[subject]]
            m[51].Name = name
            m[51].NominalValue = m.create_entity("IfcBoolean", True)
            self.rejected()
            m[51].NominalValue = m.create_entity("IfcBoolean", False)
            self.assertEqual(self.read()["fixtureCount"], 2)

    def test_project_watts_and_area_only(self):
        m = self.model
        for n, unit in ((21, 7), (33, 8)):
            m[n].Unit = m[unit]
            self.rejected()
            m[n].Unit = None
            m[unit].Prefix = "KILO"
            self.rejected()
            m[unit].Prefix = None
        for ids in ((5, 7), (5, 8), (5, 7, 8, 8)):
            m[3].Units = [m[n] for n in ids]
            self.rejected()
        m[3].Units = [m[5], m[7], m[8]]
        m[8].Name = "JOULE"
        self.rejected()
        m[8].Name = "WATT"
        m[21].AreaValue = 0.0
        self.rejected()

    def test_positive_finite_power_measure(self):
        import ifcopenshell

        for literal in ("0.", "-1.", "'0.25'", ".T.", "1.E999", "1.E-900"):
            with self.subTest(literal=literal):
                self.model = ifcopenshell.file.from_string(
                    STEP.replace("100.25", literal)
                )
                self.rejected()
        m = self.model
        for value in (
            None,
            m.create_entity("IfcReal", 1.0),
            m.create_entity("IfcEnergyMeasure", 1.0),
        ):
            m[33].NominalValue = value
            self.rejected()
        m[32].HasProperties = [
            m.create_entity("IfcPropertyBoundedValue", Name="InputPower")
        ]
        self.rejected()

    def test_missing_shared_or_inherited_power(self):
        m = self.model
        kind = m.create_entity("IfcLightFixtureType", GlobalId=guid(60))
        link = m.create_entity(
            "IfcRelDefinesByType",
            GlobalId=guid(61),
            RelatingType=kind,
            RelatedObjects=[m[30]],
        )
        self.rejected()
        link.RelatedObjects = [m[10]]
        self.rejected()
        m.remove(link)
        kind.HasPropertySets = [m[32]]
        self.rejected()
        m.remove(kind)
        m[32].HasProperties = [m[33], m[51]]
        self.rejected()
        m[32].HasProperties = [m[33]]
        m[34].RelatedObjects = [m[30], m[40]]
        self.rejected()
        m[34].RelatedObjects = [m[30]]
        m[50].HasProperties = [m[33]]
        m.remove(m[52])
        self.rejected()
        m.remove(m[50])
        m.remove(m[34])
        self.rejected()

    def test_competing_sets_properties_and_totals(self):
        m = self.model
        for name in ("OregonLightingInput", " oregonlightinginput "):
            m[50].Name = name
            self.rejected()
        m[50].Name = "Other"
        for name in (
            "InputPower",
            " inputpower ",
            "Input",
            "ActivePower",
            "RatedPower",
            "Wattage",
        ):
            m[51].Name = name
            self.rejected()
        m[51].Name = "OtherReading"
        m[51].NominalValue = m.create_entity("IfcPowerMeasure", 10.0)
        self.rejected()
        m[50].HasProperties = [
            m.create_entity("IfcComplexProperty", Name="Nested", HasProperties=[m[51]])
        ]
        for n in (10, 12, 15, 30):
            m[52].RelatedObjects = [m[n]]
            for name in ("inputPower", "FixtureCount", "InputMilliW", "GrossMilliFt2"):
                m[51].Name = name
                self.rejected()
        m[52].RelatedObjects = [m[10]]
        m[51].Name = "GrossFloorArea"
        self.rejected()

    def test_grouped_sources_and_competing_quantities(self):
        import ifcopenshell

        step = STEP.split("#52=")[0] + "ENDSEC;\nEND-ISO-10303-21;\n"
        step = step.replace("(#30),#32", "(#30),IFCPROPERTYSETDEFINITIONSET((#32,#50))")
        self.model = ifcopenshell.file.from_string(step)
        self.assertEqual(self.read()["fixtureCount"], 2)
        self.model[51].Name = "InputPower"
        self.rejected()
        self.model = ifcopenshell.file.from_string(step.replace("#32,#50", "#32,#32"))
        self.rejected()
        m = ifcopenshell.file.from_string(STEP)
        self.model = m
        quantity = m.create_entity(
            "IfcQuantityCount", Name="InputPower", CountValue=1.0
        )
        m[52].RelatingPropertyDefinition = m.create_entity(
            "IfcElementQuantity", GlobalId=guid(60), Name="Other", Quantities=[quantity]
        )
        self.rejected()

    def test_round_sum_once_and_bound_step_decoding(self):
        import ifcopenshell

        for first, second in (("0.0004", "0.0004"), ("1000000000000000.01", "0.0005")):
            self.model = ifcopenshell.file.from_string(
                STEP.replace("100.25", first).replace("55.125", second)
            )
            exact = (Fraction(first) + Fraction(second)) * 1000
            for error in (0, 21):
                reading = self.read(inputErrorMilliW=error)["inputMilliW"]
                self.assertIs(type(reading["value"]), int)
                self.assertIs(type(reading["error"]), int)
                self.assertGreaterEqual(
                    reading["error"], abs(exact - reading["value"]) + error
                )
                if first == "0.0004":
                    self.assertEqual(reading, {"value": 1, "error": error + 1})


if __name__ == "__main__":
    unittest.main()
