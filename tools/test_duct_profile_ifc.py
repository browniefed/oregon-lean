"""IFC4 duct prisms: synthetic cases plus real exporter files when present."""

import importlib.util
import json
import os
import unittest
from pathlib import Path

if __package__:
    from .duct_profile_ifc import duct_profile
else:
    from duct_profile_ifc import duct_profile


def guid(number):
    return f"{number:022d}"


def mesh(origin, *edges):
    """Twelve outward triangles over the eight corners of a parallelepiped."""
    points = [
        tuple(
            o + sum(e[i] for k, e in enumerate(edges) if code >> k & 1)
            for i, o in enumerate(origin)
        )
        for code in range(8)
    ]
    triangles = []
    for a in range(3):
        b, c = 1 << (a + 1) % 3, 1 << (a + 2) % 3
        for side in (0, 1 << a):
            quad = [side, side | b, side | b | c, side | c]
            if not side:
                quad.reverse()
            triangles += [(quad[0], quad[1], quad[2]), (quad[0], quad[2], quad[3])]
    return points, triangles


def step_list(rows, shift=0):
    return ",".join("(" + ",".join(repr(v + shift) for v in row) + ")" for row in rows)


# A 600 x 200 x 1500 box turned on a 3-4-5 triangle, so no side is axis-aligned.
BOX = mesh(
    (10.0, 20.0, 30.0), (360.0, 480.0, 0.0), (-160.0, 120.0, 0.0), (0.0, 0.0, 1500.0)
)
STEP = f"""ISO-10303-21;
HEADER;
FILE_DESCRIPTION(('ViewDefinition [ReferenceView_V1.2]'),'2;1');
FILE_NAME('duct.ifc','2026-12-28T00:00:00',('Oregon Lean'),('Oregon Lean'),'Oregon Lean','Oregon Lean','');
FILE_SCHEMA(('IFC4'));
ENDSEC;
DATA;
#1=IFCPROJECT('{guid(1)}',$,'Ducts',$,$,$,$,(#2),#3);
#2=IFCGEOMETRICREPRESENTATIONCONTEXT($,'Model',3,0.01,#4,$);
#3=IFCUNITASSIGNMENT((#5));
#4=IFCAXIS2PLACEMENT3D(#6,$,$);
#5=IFCSIUNIT(*,.LENGTHUNIT.,.MILLI.,.METRE.);
#6=IFCCARTESIANPOINT((0.,0.,0.));
#7=IFCGEOMETRICREPRESENTATIONSUBCONTEXT('Body','Model',*,*,*,*,#2,$,.MODEL_VIEW.,$);
#8=IFCDIRECTION((0.,0.,1.));
#9=IFCDIRECTION((0.,1.,0.));
#10=IFCLOCALPLACEMENT($,#4);
#20=IFCDISTRIBUTIONSYSTEM('{guid(20)}',$,'Supply secret',$,$,$,.SUPPLYAIR.);
#21=IFCRELASSIGNSTOGROUP('{guid(21)}',$,$,$,(#30,#50),$,#20);
#22=IFCSYSTEM('{guid(22)}',$,'Zone secret',$,$);
#23=IFCRELASSIGNSTOGROUP('{guid(23)}',$,$,$,(#30),$,#22);
#24=IFCGROUP('{guid(24)}',$,'Loose secret',$,$);
#25=IFCRELASSIGNSTOGROUP('{guid(25)}',$,$,$,(#30),$,#24);
#30=IFCDUCTSEGMENT('{guid(30)}',$,'Duct secret',$,'Type secret',#31,#34,'Tag secret',.RIGIDSEGMENT.);
#31=IFCLOCALPLACEMENT(#10,#32);
#32=IFCAXIS2PLACEMENT3D(#33,#9,#8);
#33=IFCCARTESIANPOINT((5000.,0.,2700.));
#34=IFCPRODUCTDEFINITIONSHAPE($,$,(#35));
#35=IFCSHAPEREPRESENTATION(#7,'Body','SweptSolid',(#36));
#36=IFCEXTRUDEDAREASOLID(#37,#40,#8,250.);
#37=IFCRECTANGLEPROFILEDEF(.AREA.,'Profile secret',#38,400.,300.);
#38=IFCAXIS2PLACEMENT2D(#39,$);
#39=IFCCARTESIANPOINT((0.,0.));
#40=IFCAXIS2PLACEMENT3D(#41,#9,#8);
#41=IFCCARTESIANPOINT((200.,150.,0.));
#42=IFCDISTRIBUTIONPORT('{guid(42)}',$,$,$,$,#43,$,.SINK.,$,$);
#43=IFCLOCALPLACEMENT(#31,#44);
#44=IFCAXIS2PLACEMENT3D(#45,$,$);
#45=IFCCARTESIANPOINT((200.,150.,0.));
#46=IFCDISTRIBUTIONPORT('{guid(46)}',$,$,$,$,#47,$,.SOURCE.,$,$);
#47=IFCLOCALPLACEMENT(#31,#48);
#48=IFCAXIS2PLACEMENT3D(#49,$,$);
#49=IFCCARTESIANPOINT((200.,400.,0.));
#50=IFCDUCTSEGMENT('{guid(50)}',$,$,$,$,#51,#52,$,$);
#51=IFCLOCALPLACEMENT(#10,#4);
#52=IFCPRODUCTDEFINITIONSHAPE($,$,(#53));
#53=IFCSHAPEREPRESENTATION(#7,'Body','Tessellation',(#54));
#54=IFCTRIANGULATEDFACESET(#55,$,.T.,({step_list(BOX[1], 1)}),$);
#55=IFCCARTESIANPOINTLIST3D(({step_list(BOX[0])}));
#60=IFCRELNESTS('{guid(60)}',$,$,$,#30,(#42,#46));
#70=IFCBUILDINGELEMENTPROXY('{guid(70)}',$,'Test proxy',$,$,#51,#52,$,$);
ENDSEC;
END-ISO-10303-21;
"""
REFERENCE = [
    Path(__file__).parent / "fixtures/ifc-reference/Building-Hvac.ifc",
    Path("/tmp/ifcres/bs/Building-Hvac.ifc"),
]
SECRETS = ("secret", "Body", "SweptSolid", "Tessellation", guid(30), guid(20))


def reading(value, error):
    return {"value": value, "error": error}


@unittest.skipUnless(
    importlib.util.find_spec("ifcopenshell"), "optional IFC dependency"
)
class DuctProfile(unittest.TestCase):
    def model(self, *swaps, text=STEP):
        import ifcopenshell

        for old, new in swaps:
            self.assertIn(old, text)
            text = text.replace(old, new)
        # Entities do not keep their file alive.
        self.kept = ifcopenshell.file.from_string(text)
        return self.kept

    def rejected(self, *swaps, step=30):
        with self.assertRaises(ValueError):
            duct_profile(self.model(*swaps)[step], 3)

    def test_schema(self):
        import ifcopenshell.validate

        logger = ifcopenshell.validate.json_logger()
        ifcopenshell.validate.validate(
            self.model(), logger, express_rules=bool(importlib.util.find_spec("pytest"))
        )
        self.assertEqual(logger.statements, [])

    def test_extrusion_length_follows_ports_not_size(self):
        result = duct_profile(self.model()[30], 3)
        self.assertEqual(
            result,
            {
                "systemIds": [20, 22],
                "representation": "extrusion",
                "dimensionsUm": [
                    reading(250_000, 23),
                    reading(300_000, 23),
                    reading(400_000, 23),
                ],
                "lengthUm": reading(250_000, 23),
            },
        )
        text = json.dumps(result)
        self.assertEqual(json.loads(text), result)
        for secret in SECRETS:
            self.assertNotIn(secret, text)

    def test_ports_on_a_profile_side_name_that_side(self):
        result = duct_profile(
            self.model(
                (
                    "#45=IFCCARTESIANPOINT((200.,150.,0.))",
                    "#45=IFCCARTESIANPOINT((200.,275.,200.))",
                ),
                (
                    "#49=IFCCARTESIANPOINT((200.,400.,0.))",
                    "#49=IFCCARTESIANPOINT((200.,275.,-200.))",
                ),
            )[30],
            0,
        )
        self.assertEqual(result["lengthUm"], reading(400_000, 20))

    def test_tessellated_box_has_no_assumed_length(self):
        self.assertEqual(
            duct_profile(self.model()[50], 0),
            {
                "systemIds": [20],
                "representation": "tessellation",
                "dimensionsUm": [
                    reading(200_000, 20),
                    reading(600_000, 20),
                    reading(1_500_000, 20),
                ],
            },
        )

    def test_length_needs_unambiguous_port_evidence(self):
        centre = "#45=IFCCARTESIANPOINT((200.,150.,0.))"
        cases = {
            "no ports": [(f"#60=IFCRELNESTS('{guid(60)}',$,$,$,#30,(#42,#46));", "")],
            "one end": [(centre, "#45=IFCCARTESIANPOINT((200.,275.,0.))")],
            "off centre": [(centre, "#45=IFCCARTESIANPOINT((200.1,150.,0.))")],
            "other frame": [
                ("#43=IFCLOCALPLACEMENT(#31,#44)", "#43=IFCLOCALPLACEMENT(#10,#44)")
            ],
            "unplaced": [("$,#43,$,.SINK.", "$,$,$,.SINK.")],
            "two runs": [
                ("(#42,#46));", "(#42,#46,#80,#84));"),
                (
                    "#70=",
                    (
                        f"#80=IFCDISTRIBUTIONPORT('{guid(80)}',$,$,$,$,#81,$,$,$,$);"
                        "#81=IFCLOCALPLACEMENT(#31,#82);#82=IFCAXIS2PLACEMENT3D(#83,$,$);"
                        "#83=IFCCARTESIANPOINT((200.,275.,200.));"
                        f"#84=IFCDISTRIBUTIONPORT('{guid(84)}',$,$,$,$,#85,$,$,$,$);"
                        "#85=IFCLOCALPLACEMENT(#31,#86);#86=IFCAXIS2PLACEMENT3D(#87,$,$);"
                        "#87=IFCCARTESIANPOINT((200.,275.,-200.));#70="
                    ),
                ),
            ],
        }
        for name, swaps in cases.items():
            with self.subTest(name):
                result = duct_profile(self.model(*swaps)[30], 0)
                self.assertNotIn("lengthUm", result)
                self.assertEqual(len(result["dimensionsUm"]), 3)

    def test_units_and_precision_scale_the_error(self):
        metres = [
            (
                "#5=IFCSIUNIT(*,.LENGTHUNIT.,.MILLI.,.METRE.)",
                "#5=IFCSIUNIT(*,.LENGTHUNIT.,$,.METRE.)",
            ),
            ("'Model',3,0.01,", "'Model',3,1.E-5,"),
            ("#37,#40,#8,250.)", "#37,#40,#8,0.25)"),
            ("#38,400.,300.)", "#38,0.4,0.30000004)"),
        ]
        result = duct_profile(self.model(*metres)[30], 5)
        self.assertEqual(
            result["dimensionsUm"],
            [reading(250_000, 25), reading(300_000, 26), reading(400_000, 26)],
        )
        coarse = duct_profile(self.model(("'Model',3,0.01,", "'Model',3,2.5,"))[30], 5)
        self.assertEqual(coarse["dimensionsUm"][0], reading(250_000, 5_005))

    def test_error_must_be_a_non_negative_integer(self):
        duct = self.model()[30]
        for bad in (-1, 1.0, True, "3", None):
            with self.subTest(bad=bad), self.assertRaises(ValueError):
                duct_profile(duct, bad)

    def test_ambiguous_units_and_context_fail_closed(self):
        unit = "#5=IFCSIUNIT(*,.LENGTHUNIT.,.MILLI.,.METRE.);"
        foot = (
            "#5=IFCCONVERSIONBASEDUNIT(#90,.LENGTHUNIT.,'FOOT',#91);"
            "#90=IFCDIMENSIONALEXPONENTS(1,0,0,0,0,0,0);"
            "#91=IFCMEASUREWITHUNIT(IFCLENGTHMEASURE(0.3048),#92);"
            "#92=IFCSIUNIT(*,.LENGTHUNIT.,$,.METRE.);"
        )
        for name, swaps in {
            "imperial": [(unit, foot)],
            "prefix": [(".MILLI.,.METRE.", ".KILO.,.METRE.")],
            "two units": [
                ("((#5))", "((#5,#93))"),
                (unit, unit + "#93=IFCSIUNIT(*,.LENGTHUNIT.,$,.METRE.);"),
            ],
            "no unit": [(unit, "#5=IFCSIUNIT(*,.AREAUNIT.,$,.SQUARE_METRE.);")],
            "no precision": [("'Model',3,0.01,", "'Model',3,$,")],
            "zero precision": [("'Model',3,0.01,", "'Model',3,0.,")],
            "plan context": [("'Model',3,0.01,", "'Plan',2,0.01,")],
            "foreign context": [("$,$,$,$,(#2),#3)", "$,$,$,$,$,#3)")],
            "below precision": [("'Model',3,0.01,", "'Model',3,40.,")],
        }.items():
            with self.subTest(name):
                self.rejected(*swaps)
                self.rejected(*swaps, step=50)

    def test_unsupported_bodies_fail_closed(self):
        profile = "#37=IFCRECTANGLEPROFILEDEF(.AREA.,'Profile secret',#38,400.,300.)"
        body = "#35=IFCSHAPEREPRESENTATION(#7,'Body','SweptSolid',(#36))"
        for name, swaps in {
            "round": [(profile, "#37=IFCCIRCLEPROFILEDEF(.AREA.,$,#38,200.)")],
            "hollow": [
                (
                    profile,
                    "#37=IFCRECTANGLEHOLLOWPROFILEDEF(.AREA.,$,#38,400.,300.,2.,$,$)",
                )
            ],
            "filleted": [
                (
                    profile,
                    "#37=IFCROUNDEDRECTANGLEPROFILEDEF(.AREA.,$,#38,400.,300.,20.)",
                )
            ],
            "curve": [(profile, profile.replace(".AREA.", ".CURVE."))],
            "flat": [("#37,#40,#8,250.)", "#37,#40,#8,0.05)")],
            "slanted": [
                (
                    "#37,#40,#8,250.)",
                    "#37,#40,#94,250.);#94=IFCDIRECTION((0.,0.001,1.))",
                )
            ],
            "sideways": [("#37,#40,#8,250.)", "#37,#40,#9,250.)")],
            "two items": [(body, body.replace("(#36)", "(#36,#54)"))],
            "two bodies": [("$,$,(#35))", "$,$,(#35,#53))")],
            "no body": [(body, body.replace("'Body'", "'Box'"))],
            "no shape": [("#31,#34,'Tag secret'", "#31,$,'Tag secret'")],
            "mapped": [
                (body, body.replace("(#36)", "(#95)")),
                (
                    "#70=",
                    (
                        "#95=IFCMAPPEDITEM(#96,#97);#96=IFCREPRESENTATIONMAP(#4,#53);"
                        "#97=IFCCARTESIANTRANSFORMATIONOPERATOR3D($,$,#6,2.,$);#70="
                    ),
                ),
            ],
            "opening": [
                (
                    "#70=",
                    (
                        f"#98=IFCOPENINGELEMENT('{guid(98)}',$,$,$,$,$,$,$,$);"
                        f"#99=IFCRELVOIDSELEMENT('{guid(99)}',$,$,$,#30,#98);#70="
                    ),
                )
            ],
        }.items():
            with self.subTest(name):
                self.rejected(*swaps)
        with self.assertRaises(ValueError):
            duct_profile(self.model()[70], 0)
        with self.assertRaises(ValueError):
            duct_profile(self.model()[20], 0)

    def test_non_box_meshes_fail_closed(self):
        faces = "#54=IFCTRIANGULATEDFACESET(#55,$,.T.,(" + step_list(BOX[1], 1) + "),$)"
        points = "#55=IFCCARTESIANPOINTLIST3D((" + step_list(BOX[0]) + "))"

        def swap(points_, triangles):
            return [
                (
                    faces,
                    "#54=IFCTRIANGULATEDFACESET(#55,$,$,("
                    + step_list(triangles, 1)
                    + "),$)",
                ),
                (points, "#55=IFCCARTESIANPOINTLIST3D((" + step_list(points_) + "))"),
            ]

        origin, tall = (10.0, 20.0, 30.0), (0.0, 0.0, 1500.0)
        sheared = mesh(origin, (360.0, 480.0, 0.0), (-160.0, 120.5, 0.0), tall)
        leaning = mesh(
            origin, (360.0, 480.0, 0.0), (-160.0, 120.0, 0.0), (0.0, 0.06, 1500.0)
        )
        thin = mesh(origin, (360.0, 480.0, 0.0), (-160.0, 120.0, 0.0), (0.0, 0.0, 0.05))
        apex = BOX[0] + [(110.0, 320.0, 1900.0)]
        roof = [t for t in BOX[1] if not all(c & 4 for c in t)] + [
            (4, 5, 8),
            (5, 7, 8),
            (7, 6, 8),
            (6, 4, 8),
        ]
        for name, swaps in {
            "sheared": swap(*sheared),
            "leaning": swap(*leaning),
            "thin": swap(*thin),
            "open": swap(BOX[0], BOX[1][:-1]),
            "doubled": swap(BOX[0], BOX[1] + BOX[1][:1]),
            "flipped": swap(BOX[0], [BOX[1][0][::-1]] + BOX[1][1:]),
            "inside out twice": swap(BOX[0], BOX[1] + [t[::-1] for t in BOX[1]]),
            "roofed": swap(apex, roof),
            "sliver": swap(BOX[0], [(0, 1, 1)] + BOX[1][1:]),
            "diagonal": swap(BOX[0], [(0, 3, 5)] + BOX[1][1:]),
            "bad index": swap(BOX[0], [(0, 1, 9)] + BOX[1][1:]),
            "infinite": swap([(float("1e999"), 0.0, 0.0)] + BOX[0][1:], BOX[1]),
        }.items():
            with self.subTest(name):
                self.rejected(*swaps, step=50)
        welded = duct_profile(
            self.model(
                *swap(BOX[0] + [(10.004, 20.0, 1530.0)], [(8, 6, 2)] + BOX[1][1:])
            )[50],
            0,
        )
        # A corner welded within tolerance widens the readings to cover both.
        for found, true in zip(welded["dimensionsUm"], (200_000, 600_000, 1_500_000)):
            self.assertLessEqual(abs(found["value"] - true), found["error"] - 20)

    def test_reference_export(self):
        path = next((p for p in REFERENCE if p.exists()), None)
        if path is None:
            self.skipTest("reference HVAC export is absent")
        text = path.read_text()
        (duct,) = self.model(text=text).by_type("IfcDuctSegment")
        # The exported duct is a hollow twelve-sided tube, so it is left unread.
        with self.assertRaises(ValueError):
            duct_profile(duct, 0)
        # The same exporter's cube mesh on that duct exercises real tessellation.
        (duct,) = self.model(("#84,#96,", "#84,#133,"), text=text).by_type(
            "IfcDuctSegment"
        )
        result = duct_profile(duct, 4)
        self.assertEqual(
            result,
            {
                "systemIds": [59],
                "representation": "tessellation",
                "dimensionsUm": [reading(1_000_000, 6)] * 3,
            },
        )
        self.assertNotIn("chimney", json.dumps(result))

    @unittest.skipUnless(os.environ.get("IFC_DUCT_SAMPLE"), "set IFC_DUCT_SAMPLE")
    def test_optional_revit_sample(self):
        import ifcopenshell

        model = ifcopenshell.open(os.environ["IFC_DUCT_SAMPLE"])
        read, runs, unread = {}, 0, 0
        for duct in model.by_type("IfcDuctSegment"):
            try:
                read[duct.GlobalId] = result = duct_profile(duct, 0)
            except ValueError:
                unread += 1
                continue
            json.dumps(result)
            self.assertEqual(result["representation"], "extrusion")
            self.assertEqual(len(result["systemIds"]), 1)
            runs += "lengthUm" in result
            if "lengthUm" in result:
                self.assertIn(result["lengthUm"], result["dimensionsUm"])
        self.assertEqual((len(read), unread), (434, 160))
        self.assertGreater(runs, 400)
        # Swept 68 mm along the run: the run is the shortest side.
        short = read["2jfPwJ7fP3WfBkHCTOooRN"]
        self.assertEqual(
            [r["value"] for r in short["dimensionsUm"]], [68_000, 850_000, 850_000]
        )
        self.assertEqual(short["lengthUm"]["value"], 68_000)
        # Swept 250 mm across the run: the run is a profile side.
        across = read["1dYj5uD219LwenrqEveN7m"]
        self.assertEqual(
            [r["value"] for r in across["dimensionsUm"]], [250_000, 250_000, 3_080_000]
        )
        self.assertEqual(across["lengthUm"]["value"], 3_080_000)


if __name__ == "__main__":
    unittest.main()
