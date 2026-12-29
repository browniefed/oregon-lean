"""Fixed basin survey through the IFC reader and Lean AccessibleBasin checks."""

import copy
import hashlib
import importlib.util
import json
import tempfile
import unittest
from pathlib import Path

from basin_geometry_ifc import CONFIRMATIONS, measure
from building_ifc import extract, review
from law import query

MODEL = Path(__file__).parent / "fixtures" / "building" / "basin-geometry.ifc"
A, COUNTER, FLOOR, B, OTHER_COUNTER, OTHER_FLOOR = (
    str(n).zfill(22) for n in (20, 21, 22, 30, 31, 32)
)
MET, FAIL = "conditionMet", "conditionFailed"
MISSING, REVIEW = "missingEvidence", "requiresReview"


@unittest.skipUnless(
    importlib.util.find_spec("ifcopenshell"), "optional IFC dependency"
)
class BasinGeometry(unittest.TestCase):
    def setUp(self):
        self.source = MODEL.read_text()
        self.base = json.loads(MODEL.with_suffix(".json").read_text())
        folder = tempfile.TemporaryDirectory()
        self.addCleanup(folder.cleanup)
        self.path = Path(folder.name) / "example.ifc"
        self.cases = []

    def change(self, old, new):
        self.assertEqual(self.source.count(old), 1, old)
        return self.source.replace(old, new)

    def check(
        self, expected, *, text=None, top=None, subject=A, problem=None, **fields
    ):
        """Exercise both rooms together so one bad assertion cannot poison the batch."""
        manifest = copy.deepcopy(self.base)
        manifest["basinGeometry"][subject].update(fields)
        manifest.update(top or {})
        self.path.write_text(self.source if text is None else text)
        manifest["sha256"] = hashlib.sha256(self.path.read_bytes()).hexdigest()
        facts, details = extract(self.path, manifest)
        self.assertEqual([f["subject"] for f in facts], [A, B])
        self.assertEqual([f["rule"] for f in facts], ["adaBasinHeight"] * 2)
        mine, other = facts if subject == A else reversed(facts)
        trace = details["basinGeometry"][subject]
        if problem is None:
            self.assertNotIn("problem", trace)
        else:
            self.assertIn(problem, trace["problem"])
            self.assertFalse(mine["coverageConfirmed"])
            self.assertEqual(mine["accessibleBasinReview"], {})
        if isinstance(expected, str):
            expected = (expected, FAIL if subject == A else MET)
        self.cases.extend(zip((mine, other), expected, strict=True))
        return mine["accessibleBasinReview"].get("rimHeightUm")

    def finish(self):
        results = query({"action": "building", "facts": [f for f, _ in self.cases]})
        for finding, (fact, expected) in zip(
            results["findings"], self.cases, strict=True
        ):
            self.assertEqual(finding["status"], expected, (fact, finding))

    @unittest.skipUnless(importlib.util.find_spec("pytest"), "EXPRESS needs pytest")
    def test_express(self):
        import ifcopenshell.validate

        model = ifcopenshell.open(str(MODEL))
        ids = [o.GlobalId for o in model.by_type("IfcRoot")]
        self.assertEqual(len(ids), len(set(ids)))
        logger = ifcopenshell.validate.json_logger()
        ifcopenshell.validate.validate(model, logger, express_rules=True)
        self.assertEqual(logger.statements, [])

    def test_fixture(self):
        facts, details = extract(MODEL, self.base)
        for fact, (guid, face, rim, top, floor, height) in zip(
            facts,
            [
                (A, "+Y", 950000, 930000, 100000, 850000),
                (B, "-Y", 1040000, 1090000, 200000, 890000),
            ],
            strict=True,
        ):
            self.assertEqual(fact["subject"], guid)
            trace = details["basinGeometry"][guid]
            self.assertEqual(trace["serviceFace"], face)
            self.assertEqual(trace["frontRimUm"], str(rim))
            self.assertEqual(trace["counterTopUm"], str(top))
            self.assertEqual(trace["finishedFloorUm"], str(floor))
            self.assertEqual(trace["rimHeightUm"], str(height))
            entry = self.base["basinGeometry"][guid]
            self.assertEqual(
                trace["references"], {k: entry[k] for k in ("counter", "finishedFloor")}
            )
            self.assertEqual(
                fact["accessibleBasinReview"]["rimHeightUm"],
                {"value": height, "error": 1000},
            )
        for options in ({"findings_only": True}, {"qualitative": True}):
            output = review(MODEL, self.base, **options)
            public = json.dumps(output)
            self.assertNotIn("PRIVATE", public)
            for guid in (A, B, COUNTER, OTHER_COUNTER, FLOOR, OTHER_FLOOR):
                self.assertNotIn(guid, public)
            if options.get("findings_only"):
                self.assertEqual([f["status"] for f in output["findings"]], [MET, FAIL])
                self.assertEqual(
                    [f["rule"] for f in output["findings"]], ["adaBasinHeight"] * 2
                )

    def test_changes_and_uncertainty(self):
        # The controlling face can switch when the strip, terminal or floor moves.
        for old, new, subject, height, expected in [
            ("#24,#4,#7,200.", "#24,#4,#7,213.6", A, 863600, REVIEW),
            ("#24,#4,#7,200.", "#24,#4,#7,230.", A, 880000, FAIL),
            ("#24,#4,#7,200.", "#24,#4,#7,160.", A, 830000, MET),
            ("#34,#4,#7,60.", "#34,#4,#7,110.", A, 880000, FAIL),
            ("(0.,500.,-50.)", "(0.,500.,-100.)", A, 900000, FAIL),
            ("#134,#4,#7,80.", "#134,#4,#7,55.", B, 865000, REVIEW),
            ("#134,#4,#7,80.", "#134,#4,#7,20.", B, 840000, MET),
            ("(4600.,0.,180.)", "(4600.,0.,230.)", B, 840000, MET),
        ]:
            with self.subTest(new=new):
                reading = self.check(
                    expected, text=self.change(old, new), subject=subject
                )
                self.assertEqual(reading, {"value": height, "error": 1000})
        self.check(
            MET, text=self.change("#24,#4,#7,200.", "#24,#4,#7,213.6"), errorUm=0
        )
        fractional = self.change("(0.,500.,-50.)", "(0.,500.,-50.0005)")
        self.assertEqual(
            self.check(MET, text=fractional), {"value": 850000, "error": 1001}
        )
        self.check(REVIEW, errorUm=20000)
        self.check(FAIL, subject=B, fixtureKind="kitchenSink")
        self.check(FAIL, subject=B, fixtureKind="wetBar")
        self.finish()

    def test_role_and_placement(self):
        for old, new, problem in [
            (".WASHHANDBASIN.", ".BIDET.", "role for fixture"),
            (
                "'Front counter A',$,'BasinCounter'",
                "'Front counter A',$,'Shelf'",
                "role for counter",
            ),
            (".FLOOR.", ".ROOF.", "role for finishedFloor"),
            ("(0.,250.,870.)", "(0.,-250.,870.)", "front rim"),
            ("(0.,250.,870.)", "(0.,250.0005,870.)", "front rim"),
            ("(0.,250.,870.)", "(0.,249.,870.)", "front rim"),
            ("(0.,250.,870.)", "(101.,250.,870.)", "front rim"),
            ("(0.,250.,870.)", "(0.,250.,950.)", "front rim"),
            ("(0.,250.,870.)", "(0.,250.,600.)", "front rim"),
            ("(0.,500.,-50.)", "(401.,500.,-50.)", "finished floor"),
            ("(0.,500.,-50.)", "(0.,900.,-50.)", "finished floor"),
            ("(0.,500.,-50.)", "(0.,-700.,-50.)", "finished floor"),
            ("(0.,500.,-50.)", "(0.,500.,650.)", "finished floor"),
            (
                "#24=IFCRECTANGLEPROFILEDEF(.AREA.",
                "#24=IFCRECTANGLEPROFILEDEF(.CURVE.",
                "uncut",
            ),
        ]:
            with self.subTest(new=new):
                self.check(MISSING, text=self.change(old, new), problem=problem)
        self.check(MISSING, face="-Y", problem="front rim")
        self.check(MISSING, subject=B, face="+Y", problem="front rim")
        # Rotate every placement through the shared parent, preserving all readings.
        turned = self.change(
            "#8=IFCLOCALPLACEMENT($,#4);",
            "#8=IFCLOCALPLACEMENT($,#10);\n#10=IFCAXIS2PLACEMENT3D(#6,#7,#9);",
        )
        self.check(MET, text=turned)
        self.finish()

    def test_competing_geometry(self):
        floor = ("IFCCOVERING", "$", "FLOORING")
        strip = ("IFCBUILDINGELEMENTPROXY", "'BasinCounter'", "USERDEFINED")
        other = ("IFCBUILDINGELEMENTPROXY", "$", "NOTDEFINED")
        for subject, point, role in [
            (A, (0, 0, 100), floor),  # Raised finish underneath
            (A, (0, 500, 110), floor),  # Raised finish in front
            (A, (0, 250, 930), strip),  # Stacked counter
            (A, (0, 0, 950), other),  # Top of rim
            (A, (360, 250, 900), other),  # Beyond the terminal width
            (A, (0, 330, 920), other),  # Flush against the leading edge
            (A, (0, 0, 60.0005), other),  # Slightly above the floor
            (B, (4300, 0, 1100), strip),  # Above the turned counter
            (B, (4400, 0, 200), floor),  # World +X in front of B
        ]:
            with self.subTest(subject=subject, point=point):
                kind, label, subtype = role
                coords = ",".join(str(float(x)) for x in point)
                text = self.change(
                    "ENDSEC;\nEND-ISO",
                    f"#900={kind}('0000000000000000000900',$,'Extra',$,{label},#905,#901,$,.{subtype}.);\n"
                    "#901=IFCPRODUCTDEFINITIONSHAPE($,$,(#902));\n"
                    "#902=IFCSHAPEREPRESENTATION(#2,'Body','SweptSolid',(#903));\n"
                    "#903=IFCEXTRUDEDAREASOLID(#904,#4,#7,40.);\n"
                    "#904=IFCRECTANGLEPROFILEDEF(.AREA.,$,$,60.,60.);\n"
                    "#905=IFCLOCALPLACEMENT(#8,#906);\n"
                    "#906=IFCAXIS2PLACEMENT3D(#907,$,$);\n"
                    f"#907=IFCCARTESIANPOINT(({coords}));\n"
                    "ENDSEC;\nEND-ISO",
                )
                self.check(MISSING, subject=subject, text=text, problem="competing")
        self.finish()

    def test_missing_or_malformed_proof(self):
        entries = self.base["basinGeometry"]
        for name in entries[A]:
            with self.subTest(missing=name):
                changed = {k: v for k, v in entries[A].items() if k != name}
                self.check(
                    MISSING,
                    top={"basinGeometry": {A: changed, B: entries[B]}},
                    problem="",
                )
        for name in CONFIRMATIONS:
            with self.subTest(mistyped=name):
                self.check(MISSING, problem=name, **{name: 1})
        for name, value in [
            ("source", "  "),
            ("recordRef", []),
            ("edition", {}),
            ("scopeConfirmed", []),
            ("exceptionsCleared", "yes"),
            ("userGroup", "children5under"),
            ("fixtureKind", "sink"),
            ("privateOfficeOnly", True),
            ("adjustable", True),
            ("adjustable", 0),
            ("unitBasis", "mm"),
            ("face", "+X"),
            ("face", {}),
            ("errorUm", True),
            ("errorUm", -1),
            ("errorUm", 1.25),
            ("counter", A),
            ("counter", FLOOR),
            ("counter", []),
            ("finishedFloor", OTHER_FLOOR),
            ("finishedFloor", "unknown"),
            ("rimHeightUm", {"value": 1, "error": 0}),
            ("uncertainty", 0),
        ]:
            with self.subTest(name=name, value=value):
                self.check(MISSING, problem="", **{name: value})
        self.check((MISSING, MISSING), counter=OTHER_COUNTER, problem="one basin")
        self.check(
            MISSING,
            top={"basinGeometry": {A: [], B: entries[B]}},
            problem="geometry record",
        )
        self.finish()

    def test_survey_and_interface(self):
        for top in ({"coverageConfirmed": False}, {"disciplines": ["plumbing"]}):
            self.check((MISSING, MISSING), top=top, problem="complete survey")
        wrong = self.change(
            "#22=IFCSHAPEREPRESENTATION(#2,'Body'",
            "#22=IFCSHAPEREPRESENTATION(#2,'Axis'",
        )
        self.check((MISSING, MISSING), text=wrong, problem="complete survey")
        with self.assertRaisesRegex(ValueError, "one source"):
            extract(MODEL, dict(self.base, accessibleBasinReviews={A: {}}))
        with self.assertRaisesRegex(ValueError, "unknown basin"):
            measure({"unknown": {}}, {}, {}, True)
        self.assertEqual(measure({}, {}, {}, True), ([], {}))
        self.finish()


if __name__ == "__main__":
    unittest.main()
