"""IFC geometry feeding the Lean §608.2.2 roll-in shower checks. Needs requirements-ifc.txt."""

import copy
import hashlib
import importlib.util
import json
import tempfile
import unittest
from decimal import Decimal
from pathlib import Path

from building_ifc import extract, review
from law import query
from rollin_geometry_ifc import RULES, measure

DATA = Path(__file__).parent / "fixtures" / "building"
MODEL = DATA / "rollin-geometry.ifc"
MET, FAIL, MISSING, REVIEW, OUTSIDE = (
    "conditionMet",
    "conditionFailed",
    "missingEvidence",
    "requiresReview",
    "inapplicable",
)
A, B = (str(n).zfill(22) for n in (60, 70))
EXTRA = "0000000000000000000900"
DROP = object()
READINGS = (
    "acrossUm",
    "inwardUm",
    "entryUm",
    "clearanceAcrossUm",
    "clearanceInwardUm",
)
ESTABLISHED = {
    "centerpointsConfirmed": True,
    "entryOnFace": True,
    "clearanceAdjacent": True,
    "lavatoryOverlap": False,
}
KINDS = {
    "wall": ("IFCWALL", "$", "STANDARD"),
    "flooring": ("IFCCOVERING", "$", "FLOORING"),
    "shower": ("IFCSANITARYTERMINAL", "$", "SHOWER"),
    "basin": ("IFCSANITARYTERMINAL", "$", "WASHHANDBASIN"),
    "seat": ("IFCBUILDINGELEMENTPROXY", "'ShowerSeat'", "USERDEFINED"),
    "bar": ("IFCRAILING", "'GrabBar'", "USERDEFINED"),
}
END = "ENDSEC;\nEND-ISO"
# Shower A as modelled, in millimetres. It opens toward world +Y.
RECEPTOR, REAR, NEAR, FAR = (
    "(1000.,500.,0.)",
    "(1000.,15.,0.)",
    "(135.,500.,0.)",
    "(1865.,500.,0.)",
)
FLOOR, MARKER = "(1000.,900.,-150.)", "(1000.,1275.,0.)"
TRAY, SIDES, ZONE = "1530.,770.", "200.,770.", "1540.,780."


def real(value):
    """A STEP real, which needs a decimal point."""
    text = format(value, "f")
    return text if "." in text else text + "."


def survey(path, manifest):
    facts, evidence = extract(path, manifest)
    return facts, evidence["rollinGeometry"]


@unittest.skipUnless(
    importlib.util.find_spec("ifcopenshell"), "optional IFC dependency"
)
class RollInGeometry(unittest.TestCase):
    def setUp(self):
        self.source = MODEL.read_text()
        self.base = json.loads(MODEL.with_suffix(".json").read_text())
        folder = tempfile.TemporaryDirectory()
        self.addCleanup(folder.cleanup)
        self.path = Path(folder.name) / "example.ifc"
        self.cases = []

    def changed(self, text=None, subject=A, top=None, **fields):
        """Facts and private trace for one shower after public input changes."""
        manifest = copy.deepcopy(self.base)
        manifest.update(top or {})
        entry = manifest["rollinGeometry"][subject]
        for key, value in fields.items():
            if value is DROP:
                del entry[key]
            else:
                entry[key] = value
        self.path.write_text(self.source if text is None else text)
        manifest["sha256"] = hashlib.sha256(self.path.read_bytes()).hexdigest()
        facts, trace = survey(self.path, manifest)
        mine = [f for f in facts if f["subject"] == subject]
        self.assertEqual([f["rule"] for f in mine], list(RULES))
        return mine, trace[subject]

    def move(self, old, new, count=1, text=None):
        text = self.source if text is None else text
        self.assertEqual(text.count(old), count, old)
        return text.replace(old, new)

    def room(self, across, inward, clear_across=None, clear_inward=None, shift=0):
        """Shower A rebuilt around the same receptor center."""
        text = self.source
        # Decimal arithmetic keeps every face on its exact coordinate.
        w, d = Decimal(str(across)), Decimal(str(inward))
        cw = w + 10 if clear_across is None else Decimal(str(clear_across))
        cd = d + 10 if clear_inward is None else Decimal(str(clear_inward))
        x, y = 1000 + Decimal(str(shift)), 500 + d / 2 + cd / 2
        for old, new, count in [
            (ZONE, f"{real(cw)},{real(cd)}", 1),
            (MARKER, f"({real(x)},{real(y)},0.)", 1),
            (TRAY, f"{real(w)},{real(d)}", 1),
            (SIDES, f"200.,{real(d)}", 2),
            (NEAR, f"({real(900 - w / 2)},500.,0.)", 1),
            (FAR, f"({real(1100 + w / 2)},500.,0.)", 1),
            (REAR, f"(1000.,{real(400 - d / 2)},0.)", 1),
        ]:
            text = self.move(old, new, count, text=text)
        return text

    def extra_solid(self, center_base, size, kind="wall", text=None):
        entity, label, subtype = KINDS[kind]
        x, y, z = map(float, center_base)
        w, d, h = map(float, size)
        return self.move(
            END,
            f"#900={entity}('{EXTRA}',$,'Extra',$,{label},#905,#901,$,.{subtype}.);\n"
            "#901=IFCPRODUCTDEFINITIONSHAPE($,$,(#902));\n"
            "#902=IFCSHAPEREPRESENTATION(#2,'Body','SweptSolid',(#903));\n"
            f"#903=IFCEXTRUDEDAREASOLID(#904,#4,#7,{h});\n"
            f"#904=IFCRECTANGLEPROFILEDEF(.AREA.,$,$,{w},{d});\n"
            "#905=IFCLOCALPLACEMENT(#8,#906);\n"
            "#906=IFCAXIS2PLACEMENT3D(#907,$,$);\n"
            f"#907=IFCCARTESIANPOINT(({x},{y},{z}));\n" + END,
            text=text,
        )

    def expect(self, expected, problem=None, **changes):
        facts, trace = self.changed(**changes)
        record = facts[0]["accessibleShowerReview"]
        if problem is None:
            self.assertNotIn("problem", trace)
            self.assertEqual(
                {k: record[k] for k in ESTABLISHED}, ESTABLISHED, "established"
            )
        else:
            self.assertIn(problem, trace.get("problem", ""))
            for name in (*READINGS, *ESTABLISHED):
                self.assertNotIn(name, record)
        for fact in facts:
            self.assertEqual(fact["coverageConfirmed"], problem is None)
            self.assertEqual(fact["unit"], "determination")
            self.assertIs(fact["accessibleShowerReview"], record)
        if isinstance(expected, str):
            expected = [expected] * 3
        self.cases.extend(zip(facts, expected, strict=True))
        return record

    def finish(self):
        found = query({"action": "building", "facts": [f for f, _ in self.cases]})
        for finding, (fact, expected) in zip(
            found["findings"], self.cases, strict=True
        ):
            self.assertEqual(finding["status"], expected, (fact, finding))

    @unittest.skipUnless(importlib.util.find_spec("pytest"), "EXPRESS needs pytest")
    def test_express(self):
        import ifcopenshell
        import ifcopenshell.validate

        self.assertEqual(
            self.base["sha256"], hashlib.sha256(MODEL.read_bytes()).hexdigest()
        )
        ifcopenshell.get_log()
        model = ifcopenshell.open(str(MODEL))
        self.assertFalse(ifcopenshell.get_log())
        self.assertEqual(model.schema, "IFC4")
        ids = [o.GlobalId for o in model.by_type("IfcRoot")]
        self.assertEqual(len(ids), len(set(ids)))
        logger = ifcopenshell.validate.json_logger()
        ifcopenshell.validate.validate(model, logger, express_rules=True)
        self.assertEqual(logger.statements, [])
        self.assertCountEqual(
            [
                p.GlobalId
                for p in model.by_type("IfcSanitaryTerminal")
                if p.PredefinedType == "SHOWER"
            ],
            self.base["rollinGeometry"],
        )

    def test_fixture(self):
        record = self.expect(MET)
        self.assertEqual(
            record,
            {
                "recordRef": "PRIVATE-ROLLIN-60",
                "recordConfirmed": True,
                "inventoryConfirmed": True,
                "accessibleRequired": True,
                "exceptionOrAlternate": False,
                "showerType": "standardRollIn",
                "unitBasis": "US",
                "centerpointsConfirmed": True,
                "entryOnFace": True,
                "clearanceAdjacent": True,
                "lavatoryOverlap": False,
                "acrossUm": {"value": 1530000, "error": 1000},
                "inwardUm": {"value": 770000, "error": 1000},
                "entryUm": {"value": 1530000, "error": 1000},
                "clearanceAcrossUm": {"value": 1540000, "error": 1000},
                "clearanceInwardUm": {"value": 780000, "error": 1000},
            },
        )
        # The second shower is turned a quarter turn and opens toward world +X.
        record = self.expect(FAIL, subject=B)
        self.assertEqual(
            {k: v for k, v in record.items() if k not in READINGS},
            {
                "recordRef": "PRIVATE-ROLLIN-70",
                "recordConfirmed": True,
                "inventoryConfirmed": True,
                "accessibleRequired": True,
                "exceptionOrAlternate": False,
                "showerType": "standardRollIn",
                "unitBasis": "SI",
                **ESTABLISHED,
            },
        )
        self.assertEqual(
            {k: record[k]["value"] for k in READINGS},
            {
                "acrossUm": 1475000,
                "inwardUm": 710000,
                "entryUm": 1475000,
                "clearanceAcrossUm": 1475000,
                "clearanceInwardUm": 710000,
            },
        )
        self.assertTrue(all(record[k]["error"] == 1000 for k in READINGS))
        self.finish()
        facts, details = survey(MODEL, self.base)
        self.assertEqual(
            [(f["rule"], f["subject"], f["unit"]) for f in facts],
            [(rule, guid, "determination") for guid in (A, B) for rule in RULES],
        )
        for fact in facts:
            self.assertEqual(fact["edition"], "2010 ADA")
            self.assertEqual(fact["evidenceRef"], "PRIVATE-SYNTHETIC-SURVEY")
            self.assertIs(fact["scopeConfirmed"], True)
            self.assertIs(fact["exceptionsCleared"], True)
        entry = self.base["rollinGeometry"][B]
        self.assertEqual(
            details[B],
            {
                "openFace": "-Y",
                "references": {
                    k: entry[k]
                    for k in ("rearWall", "finishedFloor", "clearance", "sideWalls")
                },
                "acrossUm": "1475000",
                "inwardUm": "710000",
                "entryUm": "1475000",
                "clearanceAcrossUm": "1475000",
                "clearanceInwardUm": "710000",
            },
        )
        for options in ({"findings_only": True}, {"qualitative": True}):
            public = json.dumps(review(MODEL, self.base, **options))
            self.assertNotIn("PRIVATE", public)
            for n in range(60, 76):
                self.assertNotIn(str(n).zfill(22), public)
        rows = review(MODEL, self.base, findings_only=True)["findings"]
        self.assertEqual([r["rule"] for r in rows], list(RULES) * 2)
        self.assertEqual([r["status"] for r in rows], [MET] * 3 + [FAIL] * 3)

    def test_measured_limits(self):
        for across, inward, expected in [
            (1525, 763, MET),
            (1524.5, 770, [REVIEW, REVIEW, MET]),
            (1520, 770, [FAIL, FAIL, MET]),
            (1530, 762.5, [REVIEW, MET, MET]),
            (1530, 755, [FAIL, MET, MET]),
            (1520, 762.5, [FAIL, FAIL, MET]),
            (1800, 1000, MET),
        ]:
            record = self.expect(expected, text=self.room(across, inward))
            self.assertEqual(record["acrossUm"]["value"], int(across * 1000))
            self.assertEqual(record["inwardUm"]["value"], int(inward * 1000))
            # The whole face stands open between the side walls.
            self.assertEqual(record["entryUm"], record["acrossUm"])
        # The published SI set applies when selected.
        self.expect(MET, unitBasis="SI")
        self.expect([REVIEW, REVIEW, MET], unitBasis="SI", text=self.room(1525, 770))
        self.expect([REVIEW, MET, MET], unitBasis="SI", text=self.room(1530, 760.5))
        self.expect(FAIL, subject=B, unitBasis="US")
        record = self.expect(MET, text=self.room(1530.0005, 770))
        for name, reading in [
            ("acrossUm", {"value": 1530000, "error": 1001}),
            ("entryUm", {"value": 1530000, "error": 1001}),
            ("clearanceAcrossUm", {"value": 1540000, "error": 1001}),
            ("inwardUm", {"value": 770000, "error": 1000}),
            ("clearanceInwardUm", {"value": 780000, "error": 1000}),
        ]:
            self.assertEqual(record[name], reading)
        exact = self.room(1524, 762, 1524, 762)
        self.expect(MET, errorUm=0, text=exact)
        self.expect(REVIEW, errorUm=1, text=exact)
        self.finish()

    def test_clearance(self):
        for clear_across, clear_inward, shift, expected in [
            # A clearance may run past the open face or lie wholly along it.
            (1800, 780, 0, MET),
            (1540, 780, 5, MET),
            (1526, 780, -2, MET),
            (1500, 780, 0, [MET, MET, FAIL]),
            (1524.5, 780, 0, [MET, MET, REVIEW]),
            (1540, 750, 0, [MET, MET, FAIL]),
            (1540, 762.5, 0, [MET, MET, REVIEW]),
            (1000, 780, -200, [MET, MET, FAIL]),
        ]:
            text = self.room(1530, 770, clear_across, clear_inward, shift)
            record = self.expect(expected, text=text)
            self.assertEqual(
                record["clearanceAcrossUm"]["value"], int(clear_across * 1000)
            )
            self.assertEqual(
                record["clearanceInwardUm"]["value"], int(clear_inward * 1000)
            )
            self.assertEqual(record["entryUm"]["value"], 1530000)
        # A marker that only partly follows the open face is not adjacent to it.
        for clear_across, shift in [(1540, 20), (1500, 30), (1500, -16)]:
            self.expect(
                MISSING,
                "marked clearance with the open face",
                text=self.room(1530, 770, clear_across, 780, shift),
            )
        # The open face beside a short clearance must still stand clear.
        short = self.room(1530, 770, 1000, 780, -200)
        self.expect(
            MISSING,
            "competing geometry in the clearance",
            text=self.extra_solid((1600, 1000, 0), (50, 50, 1000), text=short),
        )
        self.expect(
            [MET, MET, FAIL],
            text=self.extra_solid((1900, 1000, 0), (50, 50, 1000), text=short),
        )
        self.finish()

    def test_competing_geometry(self):
        for subject, kind, position, size, problem in [
            (A, "wall", (1000, 500, 100), (50, 50, 500), "in the compartment"),
            (A, "flooring", (1000, 500, 13), (1530, 770, 10), "in the compartment"),
            (A, "bar", (1000, 135, 850), (1000, 40, 40), "in the compartment"),
            (A, "seat", (500, 500, 430), (400, 400, 50), "in the compartment"),
            (A, "shower", (600, 400, 13), (300, 300, 13), "more than one shower"),
            (A, "wall", (1764.9995, 500, 2000), (0.001, 100, 30), "in the compartment"),
            (A, "wall", (1000, 1300, 0), (50, 50, 1000), "in the clearance"),
            (A, "wall", (1000, 1664.9995, 2300), (100, 0.001, 30), "in the clearance"),
            (A, "basin", (400, 1200, 700), (400, 400, 150), "lavatory within"),
            (A, "shower", (1000, 1300, 0), (300, 300, 13), "in the clearance"),
            # Shower B opens toward world +X.
            (B, "wall", (6000, 0, 100), (50, 50, 500), "in the compartment"),
            (B, "shower", (6000, 300, 20), (300, 300, 13), "more than one shower"),
            (B, "wall", (6700, 0, 0), (50, 50, 1000), "in the clearance"),
            (B, "basin", (6800, -500, 700), (400, 400, 150), "lavatory within"),
        ]:
            with self.subTest(subject=subject, kind=kind, position=position):
                text = self.extra_solid(position, size, kind)
                self.expect(MISSING, problem, subject=subject, text=text)
                if subject == A:
                    self.expect(FAIL, subject=B, text=text)
                else:
                    self.expect(MET, subject=A, text=text)
        # Solids outside both extents may touch their faces.
        for kind, position, size in [
            ("wall", (2015, 500, 0), (100, 770, 2400)),
            ("wall", (1000, 500, 2400), (1530, 770, 100)),
            ("wall", (1000, 1715, 0), (1540, 100, 2400)),
            ("wall", (1000, 1275, 2400), (1540, 780, 50)),
            ("wall", (1820, 1275, 0), (100, 780, 2400)),
            ("basin", (2000, 1275, 700), (400, 400, 150)),
        ]:
            self.expect(MET, text=self.extra_solid(position, size, kind))
        self.finish()

    def test_fittings(self):
        bar = self.extra_solid((1000, 135, 850), (1000, 40, 40), "bar")
        self.expect(MET, text=bar, fittings=[EXTRA], fittingsConfirmed=True)
        self.expect(MISSING, "confirm the fittings", text=bar, fittings=[EXTRA])
        self.expect(
            MISSING,
            "confirm the fittings",
            text=bar,
            fittings=[EXTRA],
            fittingsConfirmed=False,
        )
        self.expect(MET, fittings=[], fittingsConfirmed=False)
        seat = self.extra_solid((500, 500, 430), (400, 400, 50), "seat")
        record = self.expect(MET, text=seat, fittings=[EXTRA], fittingsConfirmed=True)
        self.assertEqual(record["acrossUm"], {"value": 1530000, "error": 1000})
        for problem, kind, position, size in [
            (
                "fittings inside the compartment",
                "bar",
                (1000, 135, 2390),
                (1000, 40, 40),
            ),
            (
                "fittings inside the compartment",
                "bar",
                (1000, 500, 2500),
                (1000, 40, 40),
            ),
            ("interpenetrating", "bar", (1000, 110, 850), (1000, 40, 40)),
            ("interpenetrating", "bar", (1000, 880, 850), (1000, 40, 40)),
            ("interpenetrating", "seat", (500, 500, 0), (400, 400, 50)),
            ("role fittings", "wall", (1000, 500, 100), (50, 50, 500)),
            ("role fittings", "basin", (1000, 500, 700), (400, 400, 150)),
        ]:
            with self.subTest(problem=problem, kind=kind, position=position):
                self.expect(
                    MISSING,
                    problem,
                    text=self.extra_solid(position, size, kind),
                    fittings=[EXTRA],
                    fittingsConfirmed=True,
                )
        self.finish()

    def test_inspection_context(self):
        # Reviewed context passes through unchanged for Lean to decide.
        for expected, changes in [
            (OUTSIDE, {"accessibleRequired": False}),
            (MISSING, {"accessibleRequired": DROP}),
            (REVIEW, {"exceptionOrAlternate": True}),
            (MISSING, {"exceptionOrAlternate": DROP}),
            (OUTSIDE, {"showerType": "transfer"}),
            (OUTSIDE, {"showerType": "alternateRollIn"}),
            (REVIEW, {"showerType": "custom"}),
            (MISSING, {"showerType": DROP}),
            (REVIEW, {"unitBasis": "metric"}),
            (MISSING, {"unitBasis": DROP}),
            (REVIEW, {"edition": "2022 OSSC"}),
            (MISSING, {"edition": DROP}),
            (MISSING, {"scopeConfirmed": DROP}),
        ]:
            with self.subTest(changes=sorted(changes)):
                facts, _ = self.changed(**changes)
                record = self.expect(expected, **changes)
                for key, value in changes.items():
                    if key in ("edition", "scopeConfirmed"):
                        self.assertEqual(
                            facts[0][key], None if value is DROP else value
                        )
                    else:
                        self.assertEqual(record[key], None if value is DROP else value)
                self.assertEqual(record["acrossUm"]["value"], 1530000)
        self.finish()

    def test_rejections(self):
        entry = self.base["rollinGeometry"][A]
        other = self.base["rollinGeometry"][B]
        near, far = entry["sideWalls"]
        opening = self.move(
            END,
            "#300=IFCOPENINGELEMENT('0000000000000000000099',$,'Void',$,$,#35,#31,$,.OPENING.);\n"
            "#301=IFCRELVOIDSELEMENT('0000000000000000000098',$,$,$,#30,#300);\n" + END,
        )
        marker = "'RollInShowerClearance'"
        faces, heights = "nominated wall faces", "three walls from"
        for problem, changes in [
            ("complete survey", {"text": opening}),
            ("complete survey", {"top": {"disciplines": ["architecture", "plumbing"]}}),
            ("complete survey", {"top": {"coverageConfirmed": False}}),
            ("geometry for rearWall", {"rearWall": "0000000000000000000099"}),
            ("geometry for finishedFloor", {"finishedFloor": DROP}),
            ("geometry for clearance", {"clearance": None}),
            ("geometry for sideWalls", {"sideWalls": DROP}),
            ("geometry for sideWalls", {"sideWalls": []}),
            ("geometry for sideWalls", {"sideWalls": [near]}),
            ("geometry for sideWalls", {"sideWalls": [near, far, other["rearWall"]]}),
            ("geometry for sideWalls", {"sideWalls": [near, "0000000000000000000099"]}),
            ("distinct solid", {"sideWalls": [near, near]}),
            ("distinct solid", {"rearWall": near}),
            ("distinct solid", {"rearWall": A}),
            ("distinct solid", {"sideWalls": [near, entry["clearance"]]}),
            ("one compartment", {"clearance": other["clearance"]}),
            ("one compartment", {"clearance": B}),
            ("one compartment", {"fittings": [other["clearance"]]}),
            ("role rearWall", {"rearWall": other["finishedFloor"]}),
            ("role sideWalls", {"sideWalls": [near, other["finishedFloor"]]}),
            ("role finishedFloor", {"finishedFloor": other["rearWall"]}),
            ("role clearance", {"clearance": other["rearWall"]}),
            ("role clearance", {"text": self.source.replace(marker, "'Zone'", 1)}),
            ("role fixture", {"text": self.source.replace(".SHOWER.", ".BATH.", 1)}),
            (
                "role finishedFloor",
                {"text": self.source.replace(".FLOOR.", ".ROOF.", 1)},
            ),
            ("open face in the solid frame", {"face": "+X"}),
            ("open face in the solid frame", {"face": DROP}),
            (faces, {"face": "-Y"}),
            (faces, {"text": self.move(REAR, "(1000.,5.,0.)")}),
            (faces, {"text": self.move(NEAR, "(125.,500.,0.)")}),
            (faces, {"text": self.move(FAR, "(1875.,500.,0.)")}),
            (faces, {"text": self.move(TRAY, "1520.,770.")}),
            (faces, {"text": self.move(TRAY, "1530.,760.")}),
            (faces, {"sideWalls": [near, other["sideWalls"][0]]}),
            (faces, {"rearWall": far, "sideWalls": [near, entry["rearWall"]]}),
            ("rear wall face across", {"text": self.move(REAR, "(2300.,15.,0.)")}),
            ("both side wall faces", {"text": self.move(SIDES, "200.,700.", 2)}),
            (heights, {"text": self.move("(#34,#4,#7,2400.)", "(#34,#4,#7,10.)")}),
            (heights, {"text": self.move("(#44,#4,#7,2400.)", "(#44,#4,#7,13.)")}),
            (heights, {"text": self.move(REAR, "(1000.,15.,10.)")}),
            (heights, {"text": self.move(FAR, "(1865.,500.,1.)")}),
            (
                "marked clearance with the open face",
                {"text": self.move(MARKER, "(1000.,1285.,0.)")},
            ),
            (
                "marked clearance with the open face",
                {"text": self.move(MARKER, "(1020.,1275.,0.)")},
            ),
            (
                "clearance from the finished floor",
                {"text": self.move(MARKER, "(1000.,1275.,10.)")},
            ),
            (
                "clearance from the finished floor",
                {"text": self.move("(#74,#4,#7,2400.)", "(#74,#4,#7,2000.)")},
            ),
            (
                "clearance from the finished floor",
                {"text": self.move(RECEPTOR, "(1000.,500.,5.)")},
            ),
            ("finished floor below", {"text": self.move(FLOOR, "(1000.,900.,-160.)")}),
            ("finished floor below", {"text": self.move(FLOOR, "(3500.,900.,-150.)")}),
            ("finished floor below", {"text": self.move(FLOOR, "(1000.,-400.,-150.)")}),
            ("finished floor below", {"text": self.move("4000.,4000.", "1500.,4000.")}),
            ("interpenetrating", {"text": self.move(RECEPTOR, "(1000.,500.,-5.)")}),
            ("interpenetrating", {"text": self.move(NEAR, "(145.,500.,0.)")}),
            ("interpenetrating", {"text": self.move(REAR, "(1000.,25.,0.)")}),
            ("interpenetrating", {"text": self.move(MARKER, "(1000.,1265.,0.)")}),
            ("interpenetrating", {"text": self.move(SIDES, "200.,900.", 2)}),
            (
                "unsupported manifest fields",
                {"acrossUm": {"value": 1530000, "error": 0}},
            ),
            ("unsupported manifest fields", {"entryUm": 1530000}),
            ("unsupported manifest fields", {"centerpointsConfirmed": True}),
            ("unsupported manifest fields", {"entryOnFace": True}),
            ("unsupported manifest fields", {"clearanceAdjacent": True}),
            ("unsupported manifest fields", {"lavatoryOverlap": False}),
            ("unsupported manifest fields", {"uncertainty": 1000}),
            ("absolute error", {"errorUm": DROP}),
            ("absolute error", {"errorUm": True}),
            ("absolute error", {"errorUm": -1}),
            ("absolute error", {"errorUm": 1000.0}),
            ("field types", {"accessibleRequired": "yes"}),
            ("field types", {"clearanceConfirmed": 1}),
            ("field types", {"sideWalls": near}),
            ("field types", {"fittings": [7]}),
            ("field types", {"showerType": 1}),
            ("survey record", {"recordRef": "   "}),
            ("survey record", {"recordRef": DROP}),
            ("survey record", {"source": DROP}),
            ("confirm the survey record", {"recordConfirmed": False}),
            ("confirm the survey record", {"inventoryConfirmed": DROP}),
            ("center points of opposing sides", {"boundariesConfirmed": DROP}),
            ("center points of opposing sides", {"boundariesConfirmed": False}),
            ("open entry", {"frontOpenConfirmed": DROP}),
            ("open entry", {"frontOpenConfirmed": False}),
            ("every obstruction", {"clearanceConfirmed": DROP}),
            ("every obstruction", {"clearanceConfirmed": False}),
        ]:
            with self.subTest(problem=problem, changes=sorted(changes)):
                self.expect(MISSING, problem, **changes)
        # Mistyped context is withheld from the record that Lean decodes.
        record = self.expect(MISSING, "field types", accessibleRequired="yes")
        self.assertIsNone(record["accessibleRequired"])
        record = self.expect(MISSING, "field types", showerType=1)
        self.assertIsNone(record["showerType"])
        # One rejected shower leaves the other survey intact.
        self.expect(FAIL, subject=B)
        self.expect(FAIL, subject=B, text=self.move(MARKER, "(1020.,1275.,0.)"))
        self.finish()

    def test_interface(self):
        self.base["rollinGeometry"]["0000000000000000000099"] = {}
        with self.assertRaisesRegex(ValueError, "unknown roll-in shower receptor"):
            self.changed()
        with self.assertRaisesRegex(ValueError, "geometry record"):
            measure({A: []}, {A: None}, {}, True)
        self.assertEqual(measure({}, {}, {}, True), ([], {}))
        self.assertEqual(
            RULES, ("adaRollInSize", "adaRollInEntry", "adaRollInClearance")
        )


if __name__ == "__main__":
    unittest.main()
