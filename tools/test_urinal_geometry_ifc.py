"""IFC geometry feeding the Lean AccessibleUrinal checks. Needs requirements-ifc.txt."""

import copy
import hashlib
import importlib.util
import json
import tempfile
import unittest
from pathlib import Path

from building_ifc import extract, review
from law import query
from urinal_geometry_ifc import RULES, measure

DATA = Path(__file__).parent / "fixtures" / "building"
MODEL = DATA / "urinal-geometry.ifc"
MET, FAIL, MISSING, REVIEW, OUTSIDE = (
    "conditionMet",
    "conditionFailed",
    "missingEvidence",
    "requiresReview",
    "inapplicable",
)
A, B = (str(n).zfill(22) for n in (20, 30))
DROP = object()
KINDS = {
    "wall": ("IFCWALL", "$", "STANDARD"),
    "flooring": ("IFCCOVERING", "$", "FLOORING"),
    "rim": ("IFCBUILDINGELEMENTPROXY", "'UrinalRim'", "USERDEFINED"),
    "proxy": ("IFCBUILDINGELEMENTPROXY", "'Step'", "USERDEFINED"),
}
END = "ENDSEC;\nEND-ISO"


@unittest.skipUnless(
    importlib.util.find_spec("ifcopenshell"), "optional IFC dependency"
)
class UrinalGeometry(unittest.TestCase):
    def setUp(self):
        self.source = MODEL.read_text()
        self.base = json.loads(MODEL.with_suffix(".json").read_text())
        folder = tempfile.TemporaryDirectory()
        self.addCleanup(folder.cleanup)
        self.path = Path(folder.name) / "example.ifc"
        self.cases = []

    def changed(self, text=None, subject=A, top=None, **fields):
        """Facts and private trace for one fixture after public input changes."""
        manifest = copy.deepcopy(self.base)
        manifest.update(top or {})
        entry = manifest["urinalGeometry"][subject]
        for key, value in fields.items():
            if value is DROP:
                del entry[key]
            else:
                entry[key] = value
        self.path.write_text(self.source if text is None else text)
        manifest["sha256"] = hashlib.sha256(self.path.read_bytes()).hexdigest()
        facts, evidence = extract(self.path, manifest)
        mine = [f for f in facts if f["subject"] == subject]
        self.assertEqual([f["rule"] for f in mine], list(RULES))
        return mine, evidence["urinalGeometry"][subject]

    def move(self, old, new, count=1, text=None):
        text = self.source if text is None else text
        self.assertEqual(text.count(old), count, old)
        return text.replace(old, new)

    def extra_solid(self, center_base, size, kind="wall"):
        entity, label, subtype = KINDS[kind]
        x, y, z = map(float, center_base)
        w, d, h = map(float, size)
        return self.move(
            END,
            f"#900={entity}('0000000000000000000900',$,'Extra',$,{label},#905,#901,$,.{subtype}.);\n"
            "#901=IFCPRODUCTDEFINITIONSHAPE($,$,(#902));\n"
            "#902=IFCSHAPEREPRESENTATION(#2,'Body','SweptSolid',(#903));\n"
            f"#903=IFCEXTRUDEDAREASOLID(#904,#4,#7,{h});\n"
            f"#904=IFCRECTANGLEPROFILEDEF(.AREA.,$,$,{w},{d});\n"
            "#905=IFCLOCALPLACEMENT(#8,#906);\n"
            "#906=IFCAXIS2PLACEMENT3D(#907,$,$);\n"
            f"#907=IFCCARTESIANPOINT(({x},{y},{z}));\n" + END,
        )

    def rim(self, depth, height=None):
        """Room A lip resized from the fixture front, optionally raised."""
        text = self.move("360.,60.", f"360.,{float(depth)}")
        z = 380.0 if height is None else float(height)
        return self.move("(0.,180.,380.)", f"(0.,{150 + depth / 2},{z})", text=text)

    def expect(self, expected, problem=None, **changes):
        facts, trace = self.changed(**changes)
        if problem is None:
            self.assertNotIn("problem", trace)
        else:
            self.assertIn(problem, trace.get("problem", ""))
        if isinstance(expected, str):
            expected = [expected] * 2
        self.cases.extend(zip(facts, expected, strict=True))
        return facts[0]["accessibleUrinalReview"]

    def finish(self):
        found = query({"action": "building", "facts": [f for f, _ in self.cases]})
        self.assertEqual(
            [f["status"] for f in found["findings"]], [s for _, s in self.cases]
        )

    def test_fixture(self):
        record = self.expect(MET)
        self.assertEqual(
            {k: v["value"] for k, v in record.items() if isinstance(v, dict)},
            {"rimHeightUm": 430000, "fixtureDepthUm": 360000},
        )
        self.assertIs(record["rimToBackConfirmed"], True)
        # The second room is turned a quarter turn and fronts on local -Y.
        record = self.expect(FAIL, subject=B)
        self.assertEqual(
            {k: v["value"] for k, v in record.items() if isinstance(v, dict)},
            {"rimHeightUm": 450000, "fixtureDepthUm": 330000},
        )
        self.finish()
        for options in ({"findings_only": True}, {"qualitative": True}):
            public = json.dumps(review(MODEL, self.base, **options))
            self.assertNotIn("PRIVATE", public)
            for n in range(20, 34):
                self.assertNotIn(str(n).zfill(22), public)
        rows = review(MODEL, self.base, findings_only=True)["findings"]
        self.assertEqual([r["rule"] for r in rows], list(RULES) * 2)
        self.assertEqual([r["status"] for r in rows], [MET] * 2 + [FAIL] * 2)

    def test_measured_limits(self):
        for text, expected in [
            (self.rim(60, 381.5), [REVIEW, MET]),
            (self.rim(60, 383), [FAIL, MET]),
            (self.rim(44), [MET, MET]),
            (self.rim(43.5), [MET, REVIEW]),
            (self.rim(40), [MET, FAIL]),
        ]:
            self.expect(expected, text=text)
        # Published SI limits apply to the turned room.
        lower = self.move("(5835.,0.,400.)", "(5835.,0.,379.)")
        self.expect([MET, FAIL], subject=B, text=lower)
        self.expect(
            [REVIEW, FAIL],
            subject=B,
            text=self.move("(5835.,0.,400.)", "(5835.,0.,379.001)"),
        )
        deeper = self.move("60.,360.", "76.,360.").replace(
            "(5835.,0.,400.)", "(5827.,0.,400.)"
        )
        self.expect([FAIL, MET], subject=B, text=deeper)
        self.expect(
            [FAIL, REVIEW],
            subject=B,
            text=deeper.replace("76.,360.", "75.998,360.").replace(
                "(5827.,", "(5827.001,"
            ),
        )
        record = self.expect(MET, text=self.rim(60, 380.0005))
        self.assertEqual(record["rimHeightUm"], {"value": 430000, "error": 1001})
        self.assertEqual(record["fixtureDepthUm"], {"value": 360000, "error": 1000})
        self.expect(MET, errorUm=0)
        self.expect([REVIEW, MET], errorUm=1801)
        self.finish()

    def test_competing_geometry(self):
        for subject, position, size, kind, problem in [
            # A finish layer and a plinth under the fixture, then a wall lining.
            (A, (0, 0, 0), (400, 300, 10), "flooring", "competing geometry"),
            (A, (0, -100, 0), (100, 100, 200), "proxy", "competing geometry"),
            (A, (0, 175, 430), (100, 50, 100), "proxy", "competing geometry"),
            (A, (190, 180, 0), (40, 20, 100), "wall", "competing geometry"),
            # A raised layer where the user stands, forward of the rim.
            (A, (0, 600, 0), (400, 400, 30), "flooring", "competing floor layers"),
            (A, (-180, 1600, 0), (100, 100, 5), "flooring", "competing floor layers"),
            # Unnominated lips beside and above the body.
            (A, (250, 0, 400), (100, 100, 50), "rim", "classify every rim"),
            (A, (0, 0, 900), (100, 100, 50), "rim", "classify every rim"),
            # Room B fronts on world -X.
            (B, (6000, 0, 0), (270, 400, 10), "flooring", "competing geometry"),
            (B, (5000, 0, 0), (400, 400, 30), "flooring", "competing floor layers"),
            (B, (6000, 250, 400), (100, 100, 50), "rim", "classify every rim"),
        ]:
            with self.subTest(subject=subject, position=position):
                text = self.extra_solid(position, size, kind)
                record = self.expect(MISSING, problem, subject=subject, text=text)
                self.assertNotIn("rimHeightUm", record)
                self.assertNotIn("fixtureDepthUm", record)
                self.assertNotIn("rimToBackConfirmed", record)
                if subject == A:
                    self.expect(FAIL, subject=B, text=text)
                else:
                    self.expect(MET, subject=A, text=text)
        self.finish()

    def test_measurement_boundaries(self):
        # Layers may end flush with the floor datum. Even a fractional
        # micrometre inside the survey spans changes the reference face.
        for offset, expected, problems in [
            (0, MET, (None, None)),
            (0.0005, MISSING, ("competing geometry", "competing floor layers")),
        ]:
            for center, problem in zip(((0, 0), (0, 600)), problems, strict=True):
                self.expect(
                    expected,
                    problem,
                    text=self.extra_solid(
                        (*center, -10 + offset), (400, 300, 10), "flooring"
                    ),
                )
        # A partition just touches the side of the fixture outline.
        self.expect(MET, text=self.extra_solid((225, 0, 0), (50, 100, 2400)))
        self.expect(
            MISSING,
            "competing geometry",
            text=self.extra_solid((224.9995, 0, 0), (50, 100, 2400)),
        )
        # A floor layer beside the approach strip, and one above the rim.
        self.expect(MET, text=self.extra_solid((250, 600, 0), (100, 400, 30), "flooring"))
        self.expect(MET, text=self.extra_solid((0, 600, 430), (400, 400, 30), "flooring"))
        # An opposite wall across the room is not a floor layer.
        self.expect(MET, text=self.extra_solid((0, 1000, 0), (100, 100, 2400)))
        # A neighbouring fixture's lip clear of this outline.
        self.expect(MET, text=self.extra_solid((500, 180, 380), (360, 60, 50), "rim"))
        self.finish()

    def test_inspection_context(self):
        self.expect(REVIEW, exceptionOrAlternate=True)
        self.expect(MISSING, exceptionOrAlternate=DROP)
        self.expect(OUTSIDE, accessibleUrinal=False)
        self.expect(MISSING, accessibleUrinal=DROP)
        self.expect(REVIEW, unitBasis="metric")
        self.expect(MISSING, unitBasis=DROP)
        self.expect(REVIEW, edition="2022 OSSC")
        self.expect(MISSING, edition=DROP)
        self.expect(MISSING, scopeConfirmed=DROP)
        self.expect(REVIEW, exceptionsCleared=False)
        # The model cannot classify the fixture or read a stall's depth datums.
        for kind in ("stall", "other", "wallhung", DROP):
            self.expect(MISSING, "stall and other urinal types", urinalType=kind)
        self.finish()

    def test_rejections(self):
        entry = self.base["urinalGeometry"][A]
        other = self.base["urinalGeometry"][B]
        opening = self.move(
            END,
            "#300=IFCOPENINGELEMENT('0000000000000000000099',$,'Void',$,$,#35,#31,$,.OPENING.);\n"
            "#301=IFCRELVOIDSELEMENT('0000000000000000000098',$,$,$,#30,#300);\n"
            + END,
        )
        typed = self.move(
            END,
            "#300=IFCSANITARYTERMINALTYPE('0000000000000000000099',$,'T',$,$,$,$,$,$,.URINAL.);\n"
            "#301=IFCRELDEFINESBYTYPE('0000000000000000000098',$,$,$,(#20),#300);\n"
            + END,
        )
        tilted = self.move(
            "#26=IFCAXIS2PLACEMENT3D(#27,$,$);", "#26=IFCAXIS2PLACEMENT3D(#27,#9,$);"
        )
        for problem, changes in [
            ("complete survey", {"text": opening}),
            ("complete survey", {"text": tilted}),
            ("complete survey", {"top": {"disciplines": ["architecture", "plumbing"]}}),
            ("complete survey", {"top": {"coverageConfirmed": False}}),
            ("type overrides", {"text": typed}),
            ("measurable reference", {"wall": "0000000000000000000099"}),
            ("measurable reference", {"finishedFloor": DROP}),
            ("measurable reference", {"rim": None}),
            ("measurable reference", {"rim": 23}),
            ("distinct solid", {"finishedFloor": entry["wall"]}),
            ("distinct solid", {"wall": A}),
            ("one fixture", {"rim": other["rim"]}),
            ("one fixture", {"rim": A}),
            ("one fixture", {"rim": B}),
            ("role wall", {"wall": other["finishedFloor"]}),
            ("role rim", {"rim": other["wall"]}),
            ("role finishedFloor", {"finishedFloor": other["wall"]}),
            ("role rim", {"text": self.source.replace("'UrinalRim'", "'Lip'", 1)}),
            ("role fixture", {"text": self.source.replace(".URINAL.", ".TOILETPAN.", 1)}),
            ("role finishedFloor", {"text": self.source.replace(".FLOOR.", ".ROOF.", 1)}),
            ("flush on the wall face", {"face": "-Y"}),
            ("fixture front", {"face": "+X"}),
            ("fixture front", {"face": DROP}),
            # A gap or lining behind the body leaves the back datum unproved.
            ("flush on the wall face", {"text": self.move("(0.,-250.,0.)", "(0.,-250.0005,0.)")}),
            ("flush on the wall face", {"text": self.move("(0.,-250.,0.)", "(0.,-300.,0.)")}),
            ("flush on the wall face", {"text": self.move("(0.,-250.,0.)", "(900.,-250.,0.)")}),
            ("interpenetrating", {"text": self.move("(0.,-250.,0.)", "(0.,-240.,0.)")}),
            ("interpenetrating", {"text": self.move("(0.,180.,380.)", "(0.,170.,380.)")}),
            ("interpenetrating", {"text": self.move("(0.,650.,-150.)", "(0.,650.,200.)")}),
            ("rim on the fixture front", {"text": self.move("(0.,180.,380.)", "(0.,180.0005,380.)")}),
            ("rim on the fixture front", {"text": self.move("(0.,180.,380.)", "(30.,180.,380.)")}),
            ("rim on the fixture front", {"text": self.move("(0.,180.,380.)", "(0.,180.,280.)")}),
            ("rim on the fixture front", {"text": self.move("(0.,180.,380.)", "(0.,180.,860.)")}),
            ("finished floor below", {"text": self.move("(0.,650.,-150.)", "(0.,1650.,-150.)")}),
            ("finished floor below", {"text": self.move("(0.,650.,-150.)", "(900.,650.,-150.)")}),
            ("finished floor below", {"text": self.move("2000.,2000.", "2000.,400.", 2)}),
            ("wall-hung classification", {"text": self.move("(0.,0.,300.)", "(0.,0.,0.)")}),
            ("top of the fixture", {"text": self.move("#4,#7,2400.);", "#4,#7,800.);", 2)}),
            ("top of the fixture", {"text": self.move("(0.,-250.,0.)", "(0.,-250.,10.)")}),
            ("unsupported manifest fields", {"rimHeightUm": {"value": 430000, "error": 0}}),
            ("unsupported manifest fields", {"fixtureDepthUm": 360000}),
            ("unsupported manifest fields", {"rimToBackConfirmed": True}),
            ("unsupported manifest fields", {"uncertainty": 1000}),
            ("absolute error", {"errorUm": DROP}),
            ("absolute error", {"errorUm": True}),
            ("absolute error", {"errorUm": -1}),
            ("absolute error", {"errorUm": 1000.0}),
            ("field types", {"accessibleUrinal": "yes"}),
            ("field types", {"exceptionOrAlternate": 0}),
            ("field types", {"rimConfirmed": 1}),
            ("field types", {"urinalType": 1}),
            ("field types", {"unitBasis": ["US"]}),
            ("survey record", {"recordRef": "   "}),
            ("survey record", {"recordRef": DROP}),
            ("survey record", {"source": DROP}),
            ("confirm the survey record", {"recordConfirmed": False}),
            ("confirm the survey record", {"inventoryConfirmed": DROP}),
            ("outer rim face", {"rimConfirmed": DROP}),
            ("back of the fixture", {"backConfirmed": False}),
            ("where the user stands", {"floorDatumConfirmed": DROP}),
        ]:
            with self.subTest(problem=problem, changes=sorted(changes)):
                record = self.expect(MISSING, problem, **changes)
                self.assertNotIn("rimHeightUm", record)
                self.assertNotIn("fixtureDepthUm", record)
        # Mistyped context never reaches Lean's strict record decoder.
        record = self.expect(MISSING, "field types", accessibleUrinal=1)
        self.assertIsNone(record["accessibleUrinal"])
        # One rejected fixture leaves the other room's survey intact.
        self.expect(FAIL, subject=B)
        self.finish()

    def test_interface(self):
        with self.assertRaisesRegex(ValueError, "one source"):
            self.changed(top={"accessibleUrinalReviews": {A: {}}})
        self.base["urinalGeometry"]["0000000000000000000099"] = {}
        with self.assertRaisesRegex(ValueError, "unknown urinal"):
            self.changed()
        with self.assertRaisesRegex(ValueError, "geometry record"):
            measure({A: []}, {A: None}, {}, True)
        self.assertEqual(measure({}, {}, {}, True), ([], {}))


if __name__ == "__main__":
    unittest.main()
