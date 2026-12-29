"""Occurrence and precision tests for the IFC4 whole-door glazing fraction."""

import importlib.util
import json
import unittest
from fractions import Fraction

if __package__:
    from .door_glazing_ifc import glazing_share
else:
    from door_glazing_ifc import glazing_share


STEP = """ISO-10303-21;
HEADER;
FILE_DESCRIPTION(('ViewDefinition [DesignTransferView]'),'2;1');
FILE_NAME('door.ifc','2026-12-28T00:00:00',('Oregon Lean'),('Oregon Lean'),'Oregon Lean','Oregon Lean','');
FILE_SCHEMA(('IFC4'));
ENDSEC;
DATA;
#1=IFCDOOR('0000000000000000000001',$,$,$,$,$,$,$,$,$,.DOOR.,$,$);
#2=IFCPROPERTYSET('0000000000000000000002',$,'Pset_DoorCommon',$,(#3));
#3=IFCPROPERTYSINGLEVALUE('GlazingAreaFraction',$,IFCPOSITIVERATIOMEASURE(0.625),$);
#4=IFCRELDEFINESBYPROPERTIES('0000000000000000000004',$,$,$,(#1),#2);
#5=IFCDOORPANELPROPERTIES('0000000000000000000005',$,$,$,$,.SWINGING.,$,.MIDDLE.,$);
#6=IFCPROPERTYSET('0000000000000000000006',$,'Other',$,(#7));
#7=IFCPROPERTYSINGLEVALUE('Reference',$,IFCLABEL('D1'),$);
#8=IFCSIUNIT(*,.AREAUNIT.,$,.SQUARE_METRE.);
ENDSEC;
END-ISO-10303-21;
"""


@unittest.skipUnless(
    importlib.util.find_spec("ifcopenshell"), "optional IFC dependency"
)
class DoorGlazing(unittest.TestCase):
    def model(self, old="", new=""):
        import ifcopenshell

        self.assertIn(old, STEP)
        return ifcopenshell.file.from_string(STEP.replace(old, new, 1))

    def rejected(self, door):
        trace = {}
        with self.assertRaises(ValueError):
            glazing_share(door, {"glazingErrorPpm": 0}, trace)
        self.assertEqual(trace, {})

    def test_occurrence_and_trace(self):
        model = self.model("(#1),#2", "(#1),IFCPROPERTYSETDEFINITIONSET((#2,#6))")
        trace = {"definition": "inspection"}
        for operation in (None, "SINGLE_SWING_LEFT", "SLIDING_TO_RIGHT"):
            model[1].OperationType = operation
            self.assertEqual(
                glazing_share(model[1], {"glazingErrorPpm": 12}, trace),
                {"value": 625000, "error": 13},
            )
        self.assertEqual(trace["definition"], "inspection")
        self.assertEqual(trace["glazingDefinition"], model[2].GlobalId)
        self.assertEqual(trace["glazingPropertyStepId"], 3)
        self.assertEqual(trace["glazingAreaFraction"], 0.625)
        self.assertEqual(trace["glazingErrorPpm"], 12)
        self.assertEqual(trace["glazingRoundingPpm"], 1)
        json.dumps(trace)

    def test_ppm_encloses_step_decimal_and_declared_error(self):
        for decimal, value in (
            ("1.", 1000000),
            ("0.0000001", 0),
            ("0.4321008", 432101),
            ("0.624999999999999999", 625000),
            ("0.625000000000000001", 625000),
        ):
            with self.subTest(decimal=decimal):
                model = self.model("0.625", decimal)
                for error in (0, 17):
                    reading = glazing_share(model[1], {"glazingErrorPpm": error}, {})
                    self.assertEqual(reading, {"value": value, "error": error + 1})
                    self.assertLessEqual(
                        abs(Fraction(decimal) * 1_000_000 - reading["value"]) + error,
                        reading["error"],
                    )

    def test_error_required_and_integral(self):
        model = self.model()
        for entry in (
            None,
            {},
            [],
            *({"glazingErrorPpm": e} for e in (True, False, -1, 0.0, "0", None)),
        ):
            with self.subTest(entry=entry), self.assertRaises(ValueError):
                glazing_share(model[1], entry, {})

    def test_occurrence_only(self):
        model = self.model()
        for obj in (None, model[2], model.create_entity("IfcWindow")):
            self.rejected(obj)
        for kind in (None, "GATE", "TRAPDOOR", "NOTDEFINED", "USERDEFINED"):
            model[1].PredefinedType = kind
            self.rejected(model[1])
        model[1].PredefinedType = "DOOR"
        kind = model.create_entity("IfcDoorType", HasPropertySets=[model[2]])
        model.create_entity(
            "IfcRelDefinesByType", RelatedObjects=[model[1]], RelatingType=kind
        )
        self.rejected(model[1])
        model.remove(model[4])
        self.rejected(model[1])

    def test_panel_ambiguity(self):
        for operation in ("DOUBLE_DOOR_SINGLE_SWING", "REVOLVING", "SWING_FIXED_RIGHT"):
            self.rejected(self.model(".DOOR.,$", f".DOOR.,.{operation}.")[1])
        for relation in ("IfcRelAggregates", "IfcRelNests"):
            model = self.model()
            panel = model.create_entity("IfcPlate")
            link = model.create_entity(
                relation, RelatingObject=model[1], RelatedObjects=[panel]
            )
            self.rejected(model[1])
            link.RelatingObject = panel
            link.RelatedObjects = [model[1]]
            self.rejected(model[1])
        for other in ("#5", "#2"):
            self.rejected(
                self.model(
                    "(#1),#2", f"(#1),IFCPROPERTYSETDEFINITIONSET((#2,{other}))"
                )[1]
            )

    def test_competing_sources(self):
        model = self.model()
        model.create_entity(
            "IfcRelDefinesByProperties",
            RelatedObjects=[model[1]],
            RelatingPropertyDefinition=model[6],
        )
        for name in ("Pset_DoorCommon", "pset_doorcommon ", "Pset_DoorPanelCommon"):
            model[6].Name = name
            self.rejected(model[1])
        model[6].Name = "Other"
        for name in (
            "GlazingAreaFraction",
            "glazingareafraction ",
            "GlazingArea",
            "PanelGlazingArea",
        ):
            model[7].Name = name
            self.rejected(model[1])

    def test_missing_or_duplicate_property(self):
        for props in ("(#7)", "(#3,#3)", "(#3,#7)"):
            model = self.model("(#3)", props)
            if props == "(#3,#7)":
                model[7].Name = "glazingareafraction"
            self.rejected(model[1])
        self.rejected(self.model("Pset_DoorCommon", "Other")[1])
        self.rejected(self.model("0.625),$", "0.625),#8")[1])

    def test_nested_panel_sources(self):
        model = self.model()
        panel = model.create_entity(
            "IfcComplexProperty",
            Name="Panel",
            UsageName="Leaf",
            HasProperties=[model[7]],
        )
        model[2].HasProperties = [model[3], panel]
        self.assertEqual(
            glazing_share(model[1], {"glazingErrorPpm": 0}, {})["value"], 625000
        )
        model[7].Name = "GlazingAreaFraction"
        self.rejected(model[1])
        model[7].Name = "Reference"
        area = model.create_entity("IfcQuantityArea", Name="GlazingArea", AreaValue=1.0)
        quantities = model.create_entity(
            "IfcPhysicalComplexQuantity", Name="Leaf", HasQuantities=[area]
        )
        schedule = model.create_entity("IfcElementQuantity", Quantities=[quantities])
        model.create_entity(
            "IfcRelDefinesByProperties",
            RelatedObjects=[model[1]],
            RelatingPropertyDefinition=schedule,
        )
        self.rejected(model[1])

    def test_invalid_nominal_value(self):
        for literal in (
            "$",
            "0.625",
            "IFCREAL(0.625)",
            "IFCRATIOMEASURE(0.625)",
            "IFCNORMALISEDRATIOMEASURE(0.625)",
            "IFCBOOLEAN(.T.)",
            "IFCLABEL('0.625')",
            "IFCPOSITIVERATIOMEASURE('0.625')",
            "IFCPOSITIVERATIOMEASURE(.T.)",
            "IFCPOSITIVERATIOMEASURE(0.)",
            "IFCPOSITIVERATIOMEASURE(-0.1)",
            "IFCPOSITIVERATIOMEASURE(1.00001)",
        ):
            with self.subTest(literal=literal):
                self.rejected(self.model("IFCPOSITIVERATIOMEASURE(0.625)", literal)[1])


if __name__ == "__main__":
    unittest.main()
