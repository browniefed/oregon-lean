"""IFC4 faceted duct tubes: the real exporter sample plus malformed meshes."""

import importlib.util
import json
import unittest
from math import cos, pi, sin
from pathlib import Path

if __package__:
    from .round_duct_ifc import faceted_duct_profile
else:
    from round_duct_ifc import faceted_duct_profile


def guid(number):
    return f"{number:022d}"


def place(x, y, z):
    """A frame whose long axis is not a coordinate axis."""
    return (
        10.0 + 0.6 * x + 0.8 * z,
        20.0 + 0.8 * x - 0.6 * z,
        30.0 + y,
    )


def at(end, ring, corner, facets=12):
    return (2 * end + ring) * facets + corner % facets


def tube(
    facets=12,
    radii=(90.0, 100.0),
    length=3800.0,
    twist=0.0,
    taper=1.0,
    lean=0.0,
    squash=1.0,
    bore_shift=0.0,
    bore_turn=0.0,
    slash=True,
):
    """Outward triangles over two regular rings at each end of a straight run."""
    points = []
    for end in (0, 1):
        for ring, radius in enumerate(radii):
            for corner in range(facets):
                angle = 2 * pi * corner / facets + end * twist
                angle += bore_turn * (1 - ring)
                reach = radius * (taper if end else 1.0)
                points.append(
                    place(
                        reach * cos(angle) + bore_shift * (1 - ring) + end * lean,
                        reach * sin(angle) * squash,
                        end * length,
                    )
                )
    triangles = []

    def panel(a, b, c, d):
        triangles.extend([(a, b, c), (a, c, d)] if slash else [(a, b, d), (b, c, d)])

    for k in range(facets):
        j = k + 1
        panel(
            at(0, 1, k, facets),
            at(0, 1, j, facets),
            at(1, 1, j, facets),
            at(1, 1, k, facets),
        )
        panel(
            at(0, 0, j, facets),
            at(0, 0, k, facets),
            at(1, 0, k, facets),
            at(1, 0, j, facets),
        )
        panel(
            at(1, 0, k, facets),
            at(1, 1, k, facets),
            at(1, 1, j, facets),
            at(1, 0, j, facets),
        )
        panel(
            at(0, 0, j, facets),
            at(0, 1, j, facets),
            at(0, 1, k, facets),
            at(0, 0, k, facets),
        )
    return points, triangles


def step_list(rows, shift=0):
    return ",".join("(" + ",".join(repr(v + shift) for v in row) + ")" for row in rows)


def body(points, triangles, closed="$"):
    return (
        f"#54=IFCTRIANGULATEDFACESET(#55,$,{closed},({step_list(triangles, 1)}),$);\n"
        f"#55=IFCCARTESIANPOINTLIST3D(({step_list(points)}));"
    )


TUBE = tube()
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
#10=IFCLOCALPLACEMENT($,#4);
#20=IFCDISTRIBUTIONSYSTEM('{guid(20)}',$,'Supply secret',$,$,$,.SUPPLYAIR.);
#21=IFCRELASSIGNSTOGROUP('{guid(21)}',$,$,$,(#50),$,#20);
#24=IFCGROUP('{guid(24)}',$,'Loose secret',$,$);
#25=IFCRELASSIGNSTOGROUP('{guid(25)}',$,$,$,(#50),$,#24);
#50=IFCDUCTSEGMENT('{guid(50)}',$,'Duct secret',$,'Type secret',#51,#52,'Tag secret',.RIGIDSEGMENT.);
#51=IFCLOCALPLACEMENT(#10,#4);
#52=IFCPRODUCTDEFINITIONSHAPE($,$,(#53));
#53=IFCSHAPEREPRESENTATION(#7,'Body','Tessellation',(#54));
{body(*TUBE)}
#70=IFCBUILDINGELEMENTPROXY('{guid(70)}',$,'Test proxy',$,$,#51,#52,$,$);
ENDSEC;
END-ISO-10303-21;
"""
REFERENCE = [
    Path(__file__).parent / "fixtures/ifc-reference/Building-Hvac.ifc",
    Path("/tmp/ifcres/bs/Building-Hvac.ifc"),
]
SECRETS = ("secret", "Body", "Tessellation", guid(50), guid(20), "iameter", "compl")
KEYS = {
    "systemIds",
    "representation",
    "facets",
    "outsideUm",
    "insideUm",
    "axialSpanUm",
}


def reading(value, error):
    return {"value": value, "error": error}


@unittest.skipUnless(
    importlib.util.find_spec("ifcopenshell"), "optional IFC dependency"
)
class FacetedDuctProfile(unittest.TestCase):
    def model(self, *swaps, text=STEP):
        import ifcopenshell

        for old, new in swaps:
            self.assertIn(old, text)
            text = text.replace(old, new)
        # Entities do not keep their file alive.
        self.kept = ifcopenshell.file.from_string(text)
        return self.kept

    def mesh(self, points, triangles, closed="$"):
        return self.model((body(*TUBE), body(points, triangles, closed)))[50]

    def refused(self, why, duct):
        with self.assertRaisesRegex(ValueError, why):
            faceted_duct_profile(duct, 3)

    def covers(self, found, true_um, slack_um):
        """The truth is inside the reading, which is no looser than expected."""
        self.assertLessEqual(abs(found["value"] - true_um), found["error"])
        self.assertLessEqual(found["error"], slack_um)

    def measures(self, result, facets, inner, outer, length, slack_um):
        flat = cos(pi / facets)
        self.assertEqual(set(result), KEYS)
        self.assertEqual(result["facets"], facets)
        for name, radius in (("insideUm", inner), ("outsideUm", outer)):
            self.assertEqual(set(result[name]), {"acrossFlats", "acrossCorners"})
            self.covers(result[name]["acrossCorners"], 2 * radius, slack_um)
            self.covers(result[name]["acrossFlats"], 2 * radius * flat, slack_um)
        self.covers(result["axialSpanUm"], length, slack_um)

    def test_schema(self):
        import ifcopenshell.validate

        logger = ifcopenshell.validate.json_logger()
        ifcopenshell.validate.validate(
            self.model(), logger, express_rules=bool(importlib.util.find_spec("pytest"))
        )
        self.assertEqual(logger.statements, [])

    def test_tilted_tube_reports_flats_and_corners_apart(self):
        result = faceted_duct_profile(self.model()[50], 3)
        self.assertEqual(result["systemIds"], [20])
        self.assertEqual(result["representation"], "tessellation")
        # 20 um of declared precision, 3 um of survey error, 1 um of rounding.
        self.measures(result, 12, 90_000, 100_000, 3_800_000, 24)
        self.assertGreaterEqual(result["axialSpanUm"]["error"], 23)
        outside = result["outsideUm"]
        self.assertGreater(
            outside["acrossCorners"]["value"] - outside["acrossFlats"]["value"], 6_000
        )
        text = json.dumps(result)
        self.assertEqual(json.loads(text), result)
        for secret in SECRETS:
            self.assertNotIn(secret, text)

    def test_reference_export(self):
        path = next((p for p in REFERENCE if p.exists()), None)
        if path is None:
            self.skipTest("reference HVAC export is absent")
        text = path.read_text()
        (duct,) = self.model(text=text).by_type("IfcDuctSegment")
        result = faceted_duct_profile(duct, 0)
        # Corners at 100 and 90 mm, written to 0.001 mm with 0.001 mm precision.
        self.assertEqual(
            result,
            {
                "systemIds": [59],
                "representation": "tessellation",
                "facets": 12,
                "outsideUm": {
                    "acrossFlats": reading(193_186, 3),
                    "acrossCorners": reading(200_000, 3),
                },
                "insideUm": {
                    "acrossFlats": reading(173_866, 3),
                    "acrossCorners": reading(180_000, 3),
                },
                "axialSpanUm": reading(3_800_000, 2),
            },
        )
        self.measures(result, 12, 90_000, 100_000, 3_800_000, 3)
        self.assertEqual(
            faceted_duct_profile(duct, 40)["axialSpanUm"], reading(3_800_000, 42)
        )
        text_out = json.dumps(result)
        for secret in ("chimney", "rigidsegment", "38WbwIGD90nB", "iameter", "compl"):
            self.assertNotIn(secret, text_out)
        # The same exporter's other bodies, put on that duct, are not tubes.
        for other in ("#78", "#114", "#133", "#152"):
            with self.subTest(other):
                (duct,) = self.model(("#84,#96,", f"#84,{other},"), text=text).by_type(
                    "IfcDuctSegment"
                )
                self.refused("faceted tube: the .* count", duct)

    def test_equivalent_meshes_read_the_same(self):
        points, triangles = TUBE
        want = faceted_duct_profile(self.model()[50], 0)
        turned = [t[1:] + t[:1] for t in triangles]
        # One vertex per triangle corner, as the reference exporter writes them.
        loose = [points[i] for t in triangles for i in t]
        split = [(3 * i, 3 * i + 1, 3 * i + 2) for i in range(len(triangles))]
        for name, mesh in {
            "other diagonals": tube(slash=False),
            "inside out": (points, [t[::-1] for t in triangles]),
            "reordered": (points, turned[::-1]),
            "unwelded": (loose, split),
            "declared closed": (points, triangles, ".T."),
        }.items():
            with self.subTest(name):
                self.assertEqual(faceted_duct_profile(self.mesh(*mesh), 0), want)
        for facets in (6, 8, 32):
            with self.subTest(facets=facets):
                result = faceted_duct_profile(self.mesh(*tube(facets=facets)), 0)
                self.measures(result, facets, 90_000, 100_000, 3_800_000, 21)

    def test_welded_vertex_widens_the_readings(self):
        points, triangles = TUBE
        near = tuple(v + 0.004 for v in points[at(1, 1, 0)])
        first = next(n for n, t in enumerate(triangles) if at(1, 1, 0) in t)
        swapped = [
            tuple(len(points) if i == at(1, 1, 0) and n == first else i for i in t)
            for n, t in enumerate(triangles)
        ]
        self.assertIn(len(points), swapped[first])
        result = faceted_duct_profile(self.mesh(points + [near], swapped), 0)
        self.measures(result, 12, 90_000, 100_000, 3_800_000, 36)
        self.assertGreater(result["axialSpanUm"]["error"], 30)

    def test_units_and_precision_scale_the_error(self):
        metres = [
            (
                "#5=IFCSIUNIT(*,.LENGTHUNIT.,.MILLI.,.METRE.)",
                "#5=IFCSIUNIT(*,.LENGTHUNIT.,$,.METRE.)",
            ),
            ("'Model',3,0.01,", "'Model',3,1.E-5,"),
            (
                body(*TUBE),
                body(*tube(radii=(0.09, 0.1), length=3.8)),
            ),
        ]
        # The tube sits near (10, 20, 30) m, far beyond its own size.
        result = faceted_duct_profile(self.model(*metres)[50], 5)
        self.measures(result, 12, 90_000, 100_000, 3_800_000, 26)
        coarse = faceted_duct_profile(
            self.model(("'Model',3,0.01,", "'Model',3,0.5,"))[50], 5
        )
        self.assertEqual(coarse["axialSpanUm"], reading(3_800_000, 1_005))

    def test_error_must_be_a_non_negative_integer(self):
        duct = self.model()[50]
        for bad in (-1, 1.0, True, "3", None):
            with self.subTest(bad=bad), self.assertRaises(ValueError):
                faceted_duct_profile(duct, bad)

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
            "no unit": [(unit, "#5=IFCSIUNIT(*,.AREAUNIT.,$,.SQUARE_METRE.);")],
            "no precision": [("'Model',3,0.01,", "'Model',3,$,")],
            "zero precision": [("'Model',3,0.01,", "'Model',3,0.,")],
            "plan context": [("'Model',3,0.01,", "'Plan',2,0.01,")],
            "foreign context": [("$,$,$,$,(#2),#3)", "$,$,$,$,$,#3)")],
            # The 10 mm wall is no longer distinct from the bore.
            "below precision": [("'Model',3,0.01,", "'Model',3,0.7,")],
        }.items():
            with self.subTest(name), self.assertRaises(ValueError):
                faceted_duct_profile(self.model(*swaps)[50], 3)

    def test_unsupported_bodies_fail_closed(self):
        shape = "#53=IFCSHAPEREPRESENTATION(#7,'Body','Tessellation',(#54))"
        solid = (
            "#80=IFCEXTRUDEDAREASOLID(#81,#4,#82,3800.);"
            "#81=IFCCIRCLEHOLLOWPROFILEDEF(.AREA.,$,$,100.,10.);"
            "#82=IFCDIRECTION((0.,0.,1.));#70="
        )
        for name, why, swaps in (
            (
                "swept",
                "not a triangle mesh",
                [(shape, shape.replace("#54", "#80")), ("#70=", solid)],
            ),
            (
                "two items",
                "one unvoided body",
                [(shape, shape.replace("(#54)", "(#54,#54)"))],
            ),
            (
                "no body",
                "one unvoided body",
                [(shape, shape.replace("'Body'", "'Box'"))],
            ),
            (
                "no shape",
                "one unvoided body",
                [("#51,#52,'Tag secret'", "#51,$,'Tag secret'")],
            ),
            (
                "mapped",
                "not a triangle mesh",
                [
                    (shape, shape.replace("(#54)", "(#95)")),
                    (
                        "#70=",
                        ("#95=IFCMAPPEDITEM(#96,#97);#96=IFCREPRESENTATIONMAP(#4,#98);"
                        "#97=IFCCARTESIANTRANSFORMATIONOPERATOR3D($,$,#6,2.,$);"
                        "#98=IFCSHAPEREPRESENTATION(#7,'Body','Tessellation',(#54));#70="),
                    ),
                ],
            ),
            (
                "opening",
                "one unvoided body",
                [
                    (
                        "#70=",
                        (f"#98=IFCOPENINGELEMENT('{guid(98)}',$,$,$,$,$,$,$,$);"
                        f"#99=IFCRELVOIDSELEMENT('{guid(99)}',$,$,$,#50,#98);#70="),
                    )
                ],
            ),
        ):
            with self.subTest(name):
                self.refused(why, self.model(*swaps)[50])
        self.refused("select one duct segment", self.model()[70])
        self.refused("select one duct segment", self.model()[20])

    def test_shapes_that_are_not_the_tube_fail_closed(self):
        points, triangles = TUBE
        off = "off the straight concentric regular tube"
        bulged = list(points)
        bulged[at(1, 1, 5)] = place(
            100.1 * cos(5 * pi / 6), 100.1 * sin(5 * pi / 6), 3800.0
        )
        dented = list(points)
        dented[at(0, 0, 2)] = tuple(v + 0.05 for v in points[at(0, 0, 2)])
        # A solid twelve-sided bar: fans on the ends and no bore.
        bar = [p for p in points if points.index(p) % 24 >= 12]
        bar_faces = [
            face
            for k in range(12)
            for j in [(k + 1) % 12]
            for face in ((k, j, 12 + j), (k, 12 + j, 12 + k))
        ] + [
            face for k in range(1, 11) for face in ((12, 12 + k, 13 + k), (0, k + 1, k))
        ]
        for name, why, mesh in (
            ("twisted", off, tube(twist=0.001)),
            ("twisted half a facet", "two vertices claim|" + off, tube(twist=pi / 12)),
            ("tapered", off, tube(taper=1.001)),
            ("leaning", off, tube(lean=5.0)),
            ("oval", off, tube(squash=1.001)),
            ("eccentric bore", off, tube(bore_shift=0.1)),
            ("turned bore", off, tube(bore_turn=0.001)),
            ("bore turned half a facet", off, tube(bore_turn=pi / 12)),
            ("bulged corner", off, (bulged, triangles)),
            ("dented corner", off, (dented, triangles)),
            ("odd", "even count of six or more", tube(facets=7)),
            ("square", "vertex count fits no supported", tube(facets=4)),
            ("too fine", "vertex count fits no supported", tube(facets=130)),
            ("no wall", "no wall between", tube(radii=(99.9, 100.0))),
            ("tiny bore", "bore facets are smaller", tube(radii=(0.2, 100.0))),
            ("flat", "ends are closer|no edge runs", tube(length=0.1)),
            ("solid bar", "triangle count fits no such tube", (bar, bar_faces)),
        ):
            with self.subTest(name):
                self.refused(why, self.mesh(*mesh))
        # A lean too slight to tell from a square end at this precision still reads.
        slight = faceted_duct_profile(self.mesh(*tube(lean=0.2)), 0)
        self.measures(slight, 12, 90_000, 100_000, 3_800_000, 21)

    def test_broken_surfaces_fail_closed(self):
        points, triangles = TUBE
        k0, k1, k2 = at(1, 0, 0), at(1, 0, 1), at(1, 0, 2)
        o0, o1, o2 = at(1, 1, 0), at(1, 1, 1), at(1, 1, 2)
        # The first wall panel is triangles 0 and 1 and the first top panel 4, 5.
        self.assertEqual(triangles[4:6], [(k0, o0, o1), (k0, o1, k1)])

        def swap(start, *faces):
            return (
                points,
                triangles[:start] + list(faces) + triangles[start + len(faces) :],
            )

        stray = points + [place(0.0, 0.0, 1900.0)]
        for name, why, mesh in (
            ("open", "triangle count", (points, triangles[:-1])),
            ("doubled", "triangle count", (points, triangles + triangles[:1])),
            (
                "both ways",
                "triangle count",
                (points, triangles + [t[::-1] for t in triangles]),
            ),
            (
                "uncapped",
                "triangle count",
                (points, [t for n, t in enumerate(triangles) if n % 8 < 4]),
            ),
            ("flipped", "not consistently wound", swap(4, triangles[4][::-1])),
            (
                "overlapped",
                "consistently wound|missing, doubled or overlapped",
                swap(4, (k0, o0, o1), (k0, o0, k1)),
            ),
            (
                "repeated",
                "consistently wound|missing, doubled or overlapped",
                swap(4, triangles[4], triangles[4]),
            ),
            ("across two facets", "does not lie on one facet", swap(4, (k0, o0, o2))),
            (
                "through the wall",
                "cuts through the tube",
                swap(4, (k0, o1, at(0, 1, 0))),
            ),
            (
                "across the bore",
                "does not lie on one facet",
                swap(4, (k0, k2, at(1, 0, 6))),
            ),
            ("sliver", "no area", swap(4, (k0, o0, o0))),
            ("bad index", "missing vertex", swap(4, (k0, o0, len(points)))),
            ("zero index", "missing vertex", swap(4, (k0, o0, -1))),
            ("stray vertex", "belongs to no triangle|four rings", (stray, triangles)),
            (
                "infinite",
                "finite 3D point",
                ([(float("1e999"), 0.0, 0.0)] + points[1:], triangles),
            ),
            ("declared open", "declares itself open", (points, triangles, ".F.")),
        ):
            with self.subTest(name):
                self.refused(why, self.mesh(*mesh))

    def test_near_duplicate_vertices_fail_closed(self):
        points, triangles = TUBE
        spot = points[at(0, 1, 3)]
        for name, why, nudges in (
            ("between two welds", "within tolerance of two", (0.018, 0.009)),
            ("just apart", "four rings", (0.03, 0.06)),
        ):
            extra = [(spot[0] + nudge,) + spot[1:] for nudge in nudges]
            with self.subTest(name):
                self.refused(why, self.mesh(points + extra, triangles))

    def test_bent_run_fails_closed(self):
        # Two straight runs sharing a middle pair of rings, the second kinked.
        lower = tube(length=1900.0)
        upper = [
            (p[0] + 0.8 * 1900.0, p[1] - 0.6 * 1900.0 + 40.0, p[2])
            for p in lower[0][24:]
        ]
        joined = lower[0] + upper
        walls = [t for n, t in enumerate(lower[1]) if n % 8 < 4]
        caps_low = [t for n, t in enumerate(lower[1]) if n % 8 >= 6]
        caps_high = [
            tuple(i + 24 for i in t) for n, t in enumerate(lower[1]) if 4 <= n % 8 < 6
        ]
        second = [tuple(i + 24 for i in t) for t in walls]
        self.refused(
            "no edge runs between two flat ends",
            self.mesh(joined, walls + second + caps_low + caps_high),
        )


if __name__ == "__main__":
    unittest.main()
