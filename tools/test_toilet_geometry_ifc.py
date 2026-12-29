"""IFC geometry feeding the Lean AccessibleToilet checks. Needs requirements-ifc.txt."""

import copy
import hashlib
import importlib.util
import json
import tempfile
import unittest
from pathlib import Path

from building_ifc import extract, review
from law import query
from toilet_geometry_ifc import RULES, measure

DATA = Path(__file__).parent / "fixtures" / "building"
MODEL = DATA / "toilet-geometry.ifc"
MET, FAIL, MISSING, REVIEW = (
    "conditionMet",
    "conditionFailed",
    "missingEvidence",
    "requiresReview",
)
A, B = (str(n).zfill(22) for n in (20, 30))
DROP = object()


@unittest.skipUnless(
    importlib.util.find_spec("ifcopenshell"), "optional IFC dependency"
)
class ToiletGeometry(unittest.TestCase):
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
        entry = manifest["toiletGeometry"][subject]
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
        return mine, evidence["toiletGeometry"][subject]

    def move(self, old, new, count=1):
        self.assertEqual(self.source.count(old), count, old)
        return self.source.replace(old, new)

    def extra_solid(self, center_base, size, *, flooring=False):
        kind, subtype = (
            ("IFCCOVERING", "FLOORING") if flooring else ("IFCWALL", "STANDARD")
        )
        x, y, z = map(float, center_base)
        w, d, h = map(float, size)
        return self.move(
            "ENDSEC;\nEND-ISO",
            f"#900={kind}('0000000000000000000900',$,'Extra',$,$,#905,#901,$,.{subtype}.);\n"
            "#901=IFCPRODUCTDEFINITIONSHAPE($,$,(#902));\n"
            "#902=IFCSHAPEREPRESENTATION(#2,'Body','SweptSolid',(#903));\n"
            f"#903=IFCEXTRUDEDAREASOLID(#904,#4,#7,{h});\n"
            f"#904=IFCRECTANGLEPROFILEDEF(.AREA.,$,$,{w},{d});\n"
            "#905=IFCLOCALPLACEMENT(#8,#906);\n"
            "#906=IFCAXIS2PLACEMENT3D(#907,$,$);\n"
            f"#907=IFCCARTESIANPOINT(({x},{y},{z}));\n"
            "ENDSEC;\nEND-ISO",
        )

    def expect(self, expected, problem=None, **changes):
        facts, trace = self.changed(**changes)
        if problem is None:
            self.assertNotIn("problem", trace)
        else:
            self.assertIn(problem, trace.get("problem", ""))
        if isinstance(expected, str):
            expected = [expected] * 4
        self.cases.extend(zip(facts, expected, strict=True))
        return facts[0]["accessibleToiletReview"]

    def finish(self):
        found = query({"action": "building", "facts": [f for f, _ in self.cases]})
        self.assertEqual(
            [f["status"] for f in found["findings"]], [s for _, s in self.cases]
        )

    def test_fixture(self):
        record = self.expect(MET)
        self.assertEqual(
            {
                k: v["value"]
                for k, v in record.items()
                if isinstance(v, dict) and k.endswith("Um")
            },
            {
                "centerlineUm": 430000,
                "seatTopUm": 450000,
                "sideBarStartUm": 290000,
                "sideBarLengthUm": 1100000,
                "rearWallSideUm": 320000,
                "rearOpenSideUm": 620000,
            },
        )
        for role in ("sideBar", "rearBar"):
            self.assertEqual(
                record[role + "Mounting"],
                {
                    "topUm": {"value": 880000, "error": 1000},
                    "wallGapUm": {"value": 38100, "error": 1000},
                },
            )
        # The second room is turned a quarter turn with its wall on the other side.
        record = self.expect(FAIL, subject=B)
        self.assertEqual(
            {
                k: v["value"]
                for k, v in record.items()
                if isinstance(v, dict) and k.endswith("Um")
            },
            {
                "centerlineUm": 480000,
                "seatTopUm": 500000,
                "sideBarStartUm": 290000,
                "sideBarLengthUm": 1070000,
                "rearWallSideUm": 320000,
                "rearOpenSideUm": 600000,
            },
        )
        self.finish()
        for options in ({"findings_only": True}, {"qualitative": True}):
            public = json.dumps(review(MODEL, self.base, **options))
            self.assertNotIn("PRIVATE", public)
            for n in range(20, 37):
                self.assertNotIn(str(n).zfill(22), public)
        rows = review(MODEL, self.base, findings_only=True)["findings"]
        self.assertEqual(rows[2]["mountingSurvey"]["requiredGapUm"], 38100)
        self.assertEqual(rows[7]["mountingSurvey"]["requiredGapUm"], 38000)
        self.assertEqual([r["rule"] for r in rows], list(RULES) * 2)
        self.assertEqual([r["status"] for r in rows], [MET] * 4 + [FAIL] * 4)
        self.assertEqual(
            rows[0]["comparisons"]["centerlineUm"]["reading"],
            {"value": 430000, "error": 1000},
        )

    def test_measured_limits(self):
        wall, seat = "(-530.,650.,0.)", "#4,#7,50.);"
        side, rear = "(-371.9,490.,840.)", "(150.,-291.9,840.)"
        for old, new, expected in [
            (wall, "(-506.4,650.,0.)", [REVIEW, MET, REVIEW, MET]),
            (wall, "(-505.,650.,0.)", [FAIL, MET, REVIEW, MET]),
            (wall, "(-560.,650.,0.)", [FAIL, MET, REVIEW, MET]),
            (seat, "#4,#7,83.);", [MET, REVIEW, MET, MET]),
            (seat, "#4,#7,90.);", [MET, FAIL, MET, MET]),
            (side, "(-371.9,505.,840.)", [MET, MET, REVIEW, MET]),
            (side, "(-371.9,510.,840.)", [MET, MET, FAIL, MET]),
            (rear, "(165.,-291.9,840.)", [MET, MET, MET, REVIEW]),
            (rear, "(170.,-291.9,840.)", [MET, MET, MET, FAIL]),
        ]:
            self.expect(expected, text=self.move(old, new))
        # Published SI limits apply to the turned room once its wall moves in.
        self.expect(
            [MET, FAIL, FAIL, FAIL],
            subject=B,
            text=self.move("(5350.,580.,0.)", "(5350.,550.,0.)"),
        )
        self.expect(
            [FAIL, FAIL, FAIL, MET],
            subject=B,
            text=self.move("(6292.,-140.,840.)", "(6292.,-150.,840.)").replace(
                "40.,920.", "40.,940."
            ),
        )
        shifted = self.move(wall, "(-530.0005,650.,0.)")
        self.expect(MISSING, "fractional micrometres", text=shifted)
        record = self.expect(MET, text=shifted.replace("-371.9,", "-371.9005,"))
        self.assertEqual(record["centerlineUm"], {"value": 430000, "error": 1001})
        self.expect(MET, errorUm=0)
        self.expect([MET, MET, REVIEW, REVIEW], errorUm=0, unitBasis="SI")
        for error in (0, 1000):
            self.expect([MET, MET, REVIEW, MET], errorUm=error,
                        text=self.move(side, "(-372.,490.,840.)"))
        self.expect(MISSING, "gripping surfaces", gripEnvelopeConfirmed=DROP)
        self.expect(MISSING, "gripping surfaces", gripEnvelopeConfirmed=False)
        self.finish()

    def test_mounting(self):
        side, rear = "(-371.9,490.,840.)", "(150.,-291.9,840.)"
        for old, new, expected in [
            (side, "(-371.9,490.,200.)", [MET, MET, REVIEW, MET]),
            (side, "(-410.,490.,840.)", [MET, MET, REVIEW, MET]),
            (side, "(-225.,490.,840.)", [MET, MET, REVIEW, MET]),
            (rear, "(150.,-291.9,900.)", [MET, MET, MET, REVIEW]),
            (rear, "(150.,-200.,840.)", [MET, MET, MET, REVIEW]),
            (side, "(-371.9,490.,799.2)", MET),
            (side, "(-371.9,490.,799.199)", [MET, MET, REVIEW, MET]),
            (rear, "(150.,-291.9,873.4)", MET),
            (rear, "(150.,-291.9,873.401)", [MET, MET, MET, REVIEW]),
        ]:
            self.expect(expected, text=self.move(old, new))
        self.expect(
            [MET, MET, MISSING, MET],
            sideBar609=DROP,
            text=self.move(side, "(-371.9,490.,200.)"),
        )
        self.expect(
            [MET, MET, FAIL, MET],
            sideBar609=False,
            text=self.move(side, "(-371.9,490.,200.)"),
        )
        self.expect(MISSING, "unsupported manifest", sideBarMounting={"topUm": 880000})
        self.finish()

    def test_mounting_notices(self):
        self.path.write_text(self.move("(-371.9,490.,840.)", "(-371.9,490.,200.)"))
        self.base["sha256"] = hashlib.sha256(self.path.read_bytes()).hexdigest()
        for options in ({"findings_only": True}, {"qualitative": True}):
            result = review(self.path, self.base, **options)
            side, rear = result["findings"][2:4]
            self.assertEqual(side["status"], REVIEW)
            self.assertEqual(side["relatedCitation"], "609.3–609.4")
            self.assertTrue(side["relatedSource"].endswith("#page=185"))
            self.assertIn("finished floor", side["nextStep"])
            self.assertNotIn("relatedCitation", rear)
            self.assertNotIn("PRIVATE", json.dumps(result))
            self.assertNotIn(A, json.dumps(result))

    def test_competing_geometry(self):
        for subject, position, size, flooring in [
            (A, (-300, 650, 0), (50, 2000, 2400), False),
            (A, (470, 550, 0), (2200, 2200, 80), True),
            # Narrow returns behind each bar, beyond the pan footprint.
            (A, (-410, 900, 0), (20, 100, 1000), False),
            (A, (550, -330, 0), (100, 20, 1000), False),
            # Room B faces world -X with the side wall toward world +Y.
            (B, (5350, 300, 0), (2000, 50, 2400), False),
            (B, (5450, -445, 0), (2200, 2250, 80), True),
        ]:
            with self.subTest(subject=subject, position=position):
                text = self.extra_solid(position, size, flooring=flooring)
                record = self.expect(MISSING, "competing", subject=subject, text=text)
                self.assertNotIn("centerlineUm", record)
                self.assertNotIn("seatTopUm", record)
                if subject == A:
                    self.expect(FAIL, subject=B, text=text)
                else:
                    self.expect(MET, subject=A, text=text)
        self.finish()

    def test_measurement_boundaries(self):
        # The finish and wall may be flush. Even a fractional micrometre
        # inside the survey spans changes the reference face.
        for offset, expected, problem in [
            (0, MET, None),
            (0.0005, MISSING, "competing"),
        ]:
            self.expect(
                expected,
                problem,
                text=self.extra_solid((-455 + offset, 0, 0), (50, 100, 2400)),
            )
            self.expect(
                expected,
                problem,
                text=self.extra_solid(
                    (0, 0, -80 + offset), (400, 700, 80), flooring=True
                ),
            )
        # A wall on the open side just touches the pan footprint.
        self.expect(MET, text=self.extra_solid((225, 0, 0), (50, 100, 2400)))
        # In the same room but forward of the pan and clear of both bars.
        self.expect(MET, text=self.extra_solid((0, 400, 0), (100, 100, 2400)))
        self.finish()

    def test_inspection_context(self):
        self.expect([MET, FAIL, MET, MET], sprungSeat=True)
        self.expect([MET, MET, FAIL, MET], sideBar609=False)
        self.expect([MET, MET, MET, MISSING], rearBar609=DROP)
        self.expect([MISSING, MET, MET, MET], sideApproach=DROP)
        self.expect(REVIEW, exceptionOrAlternate=True)
        self.expect(REVIEW, adultWheelchair=False)
        self.expect(REVIEW, unitBasis="metric")
        self.expect(MISSING, unitBasis=DROP)
        self.expect(REVIEW, edition="2022 OSSC")
        self.expect(MISSING, edition=DROP)
        # A bar outside the fixture corner supports a confirmed absence.
        away = self.move("(-371.9,490.,840.)", "(-3000.,490.,840.)")
        self.expect([MET, MET, FAIL, MET], text=away, sideBar=None, sideBarAbsent=True)
        self.expect(
            MISSING, "classify every grab bar", sideBar=None, sideBarAbsent=True
        )
        self.expect(MISSING, "identify each grab bar", rearBar=None)
        self.expect(MISSING, "reconcile the nominated grab bar", rearBarAbsent=True)
        self.finish()

    def test_rejections(self):
        entry = self.base["toiletGeometry"][A]
        other = self.base["toiletGeometry"][B]
        opening = self.move(
            "ENDSEC;\nEND-ISO",
            "#300=IFCOPENINGELEMENT('0000000000000000000099',$,'Void',$,$,#35,#31,$,.OPENING.);\n"
            "#301=IFCRELVOIDSELEMENT('0000000000000000000098',$,$,$,#30,#300);\n"
            "ENDSEC;\nEND-ISO",
        )
        for problem, changes in [
            ("complete survey", {"text": opening}),
            ("complete survey", {"top": {"disciplines": ["architecture", "plumbing"]}}),
            ("complete survey", {"top": {"coverageConfirmed": False}}),
            ("measurable reference", {"rearWall": "0000000000000000000099"}),
            ("measurable reference", {"finishedFloor": DROP}),
            ("measurable reference", {"seat": None}),
            ("distinct solid", {"sideWall": entry["rearWall"]}),
            ("distinct solid", {"seat": A}),
            ("one fixture", {"seat": other["seat"]}),
            ("one fixture", {"rearBar": other["rearBar"]}),
            ("role rearWall", {"rearWall": other["finishedFloor"]}),
            ("role seat", {"seat": other["rearWall"]}),
            ("role sideBar", {"text": self.source.replace("'GrabBar'", "'Rail'", 1)}),
            ("role seat", {"text": self.source.replace("'ToiletSeat'", "'Lid'", 1)}),
            ("role fixture", {"text": self.source.replace(".TOILETPAN.", ".BIDET.", 1)}),
            ("role finishedFloor", {"text": self.source.replace(".FLOOR.", ".ROOF.", 1)}),
            ("rear wall face", {"rearWall": entry["sideWall"], "sideWall": entry["rearWall"]}),
            ("rear wall face", {"face": "-Y"}),
            ("confirmed side", {"wallSide": "+X"}),
            ("fixture front", {"face": "+X"}),
            ("fixture front", {"face": DROP}),
            ("side wall direction", {"wallSide": "-Y"}),
            ("confirmed side", {"text": self.move("(470.,-450.,0.)", "(470.,-460.,0.)")}),
            ("rear wall face", {"text": self.move("(470.,-450.,0.)", "(1900.,-450.,0.)")}),
            ("meet at the fixture corner", {"text": self.move("(470.,-450.,0.)", "(800.,-450.,0.)")}),
            ("interpenetrating", {"text": self.move("(-530.,650.,0.)", "(-530.,640.,0.)")}),
            ("interpenetrating", {"text": self.move("(-371.9,490.,840.)", "(-190.,490.,380.)")}),
            ("finished floor", {"text": self.move("(470.,550.,-150.)", "(470.,550.,-160.)")}),
            ("finished floor", {"text": self.move("(470.,550.,-150.)", "(1500.,550.,-150.)")}),
            ("seat resting", {"text": self.move("(0.,100.,400.)", "(0.,100.,410.)")}),
            ("seat resting", {"text": self.move("(0.,100.,400.)", "(0.,200.,400.)")}),
            ("above the seat", {"text": self.move("#4,#7,50.);", "#4,#7,2100.);")}),
            ("straight horizontal bar", {"text": self.move("40.,1100.", "40.,30.")}),
            ("wall behind the entire", {"text": self.move("(-371.9,490.,840.)", "(-371.9,1200.,840.)")}),
            ("between the fixture and the side wall", {"text": self.move("(-371.9,490.,840.)", "(-190.,490.,840.)")}),
            ("front of the rear wall", {"text": self.move("(150.,-291.9,840.)", "(150.,400.,840.)")}),
            ("cross the fixture centerline", {"text": self.move("(150.,-291.9,840.)", "(700.,-291.9,840.)")}),
            ("unsupported manifest fields", {"centerlineUm": {"value": 430000, "error": 0}}),
            ("unsupported manifest fields", {"seatTopUm": 450000}),
            ("unsupported manifest fields", {"uncertainty": 1000}),
            ("absolute error", {"errorUm": DROP}),
            ("absolute error", {"errorUm": True}),
            ("absolute error", {"errorUm": -1}),
            ("absolute error", {"errorUm": 1000.0}),
            ("field types", {"sprungSeat": "no"}),
            ("field types", {"sideBarAbsent": 0}),
            ("survey record", {"recordRef": "   "}),
            ("survey record", {"recordRef": DROP}),
            ("survey record", {"source": DROP}),
            ("confirm the survey record", {"recordConfirmed": False}),
            ("confirm the survey record", {"inventoryConfirmed": DROP}),
            ("centered on the fixture centerline", {"centerlineConfirmed": DROP}),
            ("top of the seat", {"seatConfirmed": False}),
        ]:
            with self.subTest(problem=problem, changes=sorted(changes)):
                self.expect(MISSING, problem, **changes)
        # One rejected fixture leaves the other room's survey intact.
        self.expect(FAIL, subject=B)
        self.finish()

    def test_interface(self):
        self.base["toiletGeometry"]["0000000000000000000099"] = {}
        with self.assertRaisesRegex(ValueError, "unknown water closet"):
            self.changed()
        with self.assertRaisesRegex(ValueError, "geometry record"):
            measure({A: []}, {A: None}, {}, True)
        self.assertEqual(measure({}, {}, {}, True), ([], {}))


if __name__ == "__main__":
    unittest.main()
