"""A minimal IFC4 turn survey and adversarial variants, independent of Lean."""

import importlib.util
import json
import unittest

from fire_turn_ifc import measure

GUID = "0000000000000000000020"
STEP = """ISO-10303-21;
HEADER;
FILE_DESCRIPTION(('ViewDefinition [DesignTransferView]'),'2;1');
FILE_NAME('fire-turn.ifc','2026-12-28T00:00:00',('Oregon Lean'),('Oregon Lean'),'Oregon Lean','Oregon Lean','');
FILE_SCHEMA(('IFC4'));
ENDSEC;
DATA;
#1=IFCPROJECT('0000000000000000000001',$,'Turn survey',$,$,$,$,(#2),#3);
#2=IFCGEOMETRICREPRESENTATIONCONTEXT($,'Model',3,1.E-6,#4,$);
#3=IFCUNITASSIGNMENT((#5,#7));
#4=IFCAXIS2PLACEMENT3D(#6,$,$);
#5=IFCSIUNIT(*,.LENGTHUNIT.,.MILLI.,.METRE.);
#6=IFCCARTESIANPOINT((0.,0.,0.));
#7=IFCSIUNIT(*,.PLANEANGLEUNIT.,$,.RADIAN.);
#8=IFCLOCALPLACEMENT($,#4);
#10=IFCSITE('0000000000000000000010',$,'Survey site',$,$,#8,$,$,.ELEMENT.,$,$,$,$,$);
#11=IFCRELAGGREGATES('0000000000000000000011',$,$,$,#1,(#10));
#12=IFCRELCONTAINEDINSPATIALSTRUCTURE('0000000000000000000012',$,$,$,(#20),#10);
#20=IFCANNOTATION('0000000000000000000020',$,'Reviewed turn',$,'FireAccessTurn',#23,#21);
#21=IFCPRODUCTDEFINITIONSHAPE($,$,(#22));
#22=IFCSHAPEREPRESENTATION(#2,'Axis','Curve2D',(#30,#40));
#23=IFCLOCALPLACEMENT(#8,#24);
#24=IFCAXIS2PLACEMENT3D(#25,#26,#27);
#25=IFCCARTESIANPOINT((1000.,2000.,300.));
#26=IFCDIRECTION((0.,0.,1.));
#27=IFCDIRECTION((0.,1.,0.));
#30=IFCTRIMMEDCURVE(#31,(IFCPARAMETERVALUE(0.)),(IFCPARAMETERVALUE(1.5)),.T.,.PARAMETER.);
#31=IFCCIRCLE(#32,8500.);
#32=IFCAXIS2PLACEMENT2D(#33,$);
#33=IFCCARTESIANPOINT((100.,-200.));
#40=IFCTRIMMEDCURVE(#41,(IFCPARAMETERVALUE(0.)),(IFCPARAMETERVALUE(1.5)),.T.,.PARAMETER.);
#41=IFCCIRCLE(#42,15000.);
#42=IFCAXIS2PLACEMENT2D(#43,$);
#43=IFCCARTESIANPOINT((100.,-200.));
ENDSEC;
END-ISO-10303-21;
"""


@unittest.skipUnless(
    importlib.util.find_spec("ifcopenshell"), "optional IFC dependency"
)
class FireTurnGeometry(unittest.TestCase):
    def model(self, step=STEP):
        import ifcopenshell

        ifcopenshell.get_log()
        model = ifcopenshell.file.from_string(step)
        self.assertFalse(ifcopenshell.get_log())
        return model

    @unittest.skipUnless(importlib.util.find_spec("pytest"), "EXPRESS needs pytest")
    def test_express(self):
        import ifcopenshell.validate

        logger = ifcopenshell.validate.json_logger()
        ifcopenshell.validate.validate(self.model(), logger, express_rules=True)
        self.assertEqual(logger.statements, [])

    def test_measure(self):
        model = self.model()
        trace = {}
        expected = {
            "insideUm": {"value": 8500000, "error": 1},
            "outsideUm": {"value": 15000000, "error": 1},
            "commonCenter": True,
        }
        self.assertEqual(measure(model.by_guid(GUID), trace), expected)
        self.assertEqual(trace["insideCenterUm"], ["1200000", "2100000", "300000"])
        self.assertEqual(trace["outsideCenterUm"], trace["insideCenterUm"])
        self.assertEqual(trace["referenceDirection"], [0, 1])
        self.assertEqual(trace["trimRadians"], [0, 1.5])
        json.dumps(trace)
        model[22].Items = [model[40], model[30]]
        self.assertEqual(measure(model[20], {}), expected)
        model[5].Prefix = None
        model[31].Radius = 8.5
        model[41].Radius = 15.0
        for edge in ("insideUm", "outsideUm"):
            expected[edge]["error"] = 2
        self.assertEqual(measure(model[20], {}), expected)

    def test_rounding_and_distinct_centers(self):
        model = self.model()
        model[31].Radius = 8500.0009
        model[41].Radius = 15000.0001
        model[43].Coordinates = (100.0, -200.00001)
        trace = {}
        self.assertEqual(
            measure(model[20], trace),
            {
                "insideUm": {"value": 8500000, "error": 1},
                "outsideUm": {"value": 15000000, "error": 1},
                "commonCenter": False,
            },
        )
        self.assertNotEqual(trace["insideCenterUm"], trace["outsideCenterUm"])

    def test_cardinal_placements_and_reverse_sense(self):
        model = self.model()
        model[8].RelativePlacement = model[24]
        axis = model.create_entity("IfcDirection", (0.0, -1.0))
        for step in (32, 42):
            model[step].RefDirection = axis
        for step in (30, 40):
            model[step].SenseAgreement = False
        trace = {}
        self.assertTrue(measure(model[20], trace)["commonCenter"])
        self.assertEqual(trace["insideCenterUm"], ["-1100000", "3200000", "600000"])
        self.assertEqual(trace["referenceDirection"], [0, 1])
        self.assertIs(trace["senseAgreement"], False)

    def rejected(self, *cases):
        for old, new in cases:
            with self.subTest(old=old, new=new):
                self.assertIn(old, STEP)
                model = self.model(STEP.replace(old, new, 1))
                trace = {}
                with self.assertRaises(ValueError):
                    measure(model[20], trace)
                self.assertEqual(trace, {})

    def test_scope_and_representation(self):
        self.rejected(
            ("'FireAccessTurn'", "'Other'"),
            ("#23,#21", "$,#21"),
            ("#23,#21", "#23,$"),
            ("(#22)", "(#22,#22)"),
            ("'Axis'", "'Body'"),
            ("'Curve2D'", "'Curve3D'"),
            ("(#30,#40)", "(#30)"),
            ("(#30,#40)", "(#30,#40,#31)"),
            ("(#30,#40)", "(#40,#40)"),
            ("(#30,#40)", "(#31,#40)"),
            ("#31,(IFC", "#33,(IFC"),
        )
        model = self.model()
        for product in (None, model[10]):
            with self.assertRaises(ValueError):
                measure(product, {})

    def test_units_and_context(self):
        self.rejected(
            ("(#5,#7)", "(#5)"),
            ("(#5,#7)", "(#7)"),
            ("(#5,#7)", "(#5,#5,#7)"),
            ("(#5,#7)", "(#5,#7,#7)"),
            (".MILLI.", ".CENTI."),
            ("$,.RADIAN.", ".MILLI.,.RADIAN."),
            ("'Model',3", "'Model',2"),
            ("#6,$,$", "#25,$,$"),
        )

    def test_placements(self):
        self.rejected(
            ("#8,#24", "#23,#24"),
            ("#8,#24", "#8,$"),
            ("#8,#24", "#8,#32"),
            ("#25,#26,#27", "#25,$,#27"),
            ("#25,#26,#27", "#25,#27,#26"),
            ("(0.,1.,0.)", "(1.,1.,0.)"),
            ("1000.,2000.,300.", "'1000','2000','300'"),
            ("#32,8500.", "#24,8500."),
            ("#33,$", "#25,$"),
            ("#33,$", "#33,#27"),
            ("100.,-200.", "'100','-200'"),
            ("#33,$);", "#33,#34);\n#34=IFCDIRECTION((0.,1.));"),
        )

    def test_precision(self):
        for angle in ("0.00001", "6.28318"):
            model = self.model(STEP.replace("1.E-6", "1.").replace("1.5", angle))
            with self.assertRaisesRegex(ValueError, "endpoints"):
                measure(model[20], {})
        self.rejected(("1.E-6", "$"), ("1.E-6", "0."))
        model = self.model(
            STEP.replace("8500.", "7619.9999999999999").replace(
                "15000.", "13715.9999999999999"
            )
        )
        result = measure(model[20], {})
        for key, limit in (("insideUm", 7620000), ("outsideUm", 13716000)):
            self.assertLess(result[key]["value"] - result[key]["error"], limit)

    def test_trims(self):
        self.rejected(
            ("VALUE(0.)", "VALUE(0.1)"),
            ("VALUE(1.5)", "VALUE(1.4)"),
            ("VALUE(1.5)", "VALUE(0.)"),
            ("VALUE(0.)", "VALUE(-0.1)"),
            ("VALUE(1.5)", "VALUE(6.283185307179586)"),
            (".T.", ".F."),
            (".T.", "$"),
            (".PARAMETER.", ".CARTESIAN."),
            ("IFCPARAMETERVALUE(0.)", "#33"),
            ("IFCPARAMETERVALUE(0.)", "IFCLENGTHMEASURE(0.)"),
            ("IFCPARAMETERVALUE(0.)", "IFCPARAMETERVALUE(0.),#33"),
            ("(IFCPARAMETERVALUE(0.))", "$"),
        )

    def test_radii_and_nesting(self):
        self.rejected(
            ("8500.", "0."),
            ("8500.", "-1."),
            ("8500.", "15000."),
            ("8500.", "$"),
            ("8500.", "'8500'"),
            ("100.,-200.", "6600.,-200."),
            ("100.,-200.", "5100.,-5200."),
            ("100.,-200.", "30000.,-200."),
        )


if __name__ == "__main__":
    unittest.main()
