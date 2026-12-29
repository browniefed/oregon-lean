"""IFC geometry feeding the Lean §604.8.1.1 compartment checks. Needs requirements-ifc.txt."""

import copy
import hashlib
import importlib.util
import json
import tempfile
import unittest
from decimal import Decimal
from pathlib import Path

from building_ifc import extract, review
from compartment_geometry_ifc import RULES, measure
from law import query

DATA = Path(__file__).parent / "fixtures" / "building"
MODEL = DATA / "compartment-geometry.ifc"
MET, FAIL, MISSING, REVIEW = (
    "conditionMet",
    "conditionFailed",
    "missingEvidence",
    "requiresReview",
)
A, B = (str(n).zfill(22) for n in (40, 50))
EXTRA = "0000000000000000000900"
DROP = object()
KINDS = {
    "wall": ("IFCWALL", "$", "STANDARD"),
    "flooring": ("IFCCOVERING", "$", "FLOORING"),
    "pan": ("IFCSANITARYTERMINAL", "$", "TOILETPAN"),
    "seat": ("IFCBUILDINGELEMENTPROXY", "'ToiletSeat'", "USERDEFINED"),
    "bar": ("IFCRAILING", "'GrabBar'", "USERDEFINED"),
}
END = "ENDSEC;\nEND-ISO"
# Room A as modelled, in millimetres.
SIDE, REAR, PARTITION, PANEL = (
    "(-530.,450.,0.)",
    "(335.,-450.,0.)",
    "(1115.,365.,230.)",
    "(-125.,1095.,230.)",
)
DOOR, FLOOR, PAN = "(640.,1095.,230.)", "(335.,365.,-150.)", "(0.,0.,100.)"


def real(value):
    """A STEP real, which needs a decimal point."""
    text = format(value, "f")
    return text if "." in text else text + "."


@unittest.skipUnless(
    importlib.util.find_spec("ifcopenshell"), "optional IFC dependency"
)
class CompartmentGeometry(unittest.TestCase):
    def setUp(self):
        self.source = MODEL.read_text()
        self.base = json.loads(MODEL.with_suffix(".json").read_text())
        folder = tempfile.TemporaryDirectory()
        self.addCleanup(folder.cleanup)
        self.path = Path(folder.name) / "example.ifc"
        self.cases = []

    def changed(self, text=None, subject=A, top=None, **fields):
        """Facts and private trace for one compartment after public input changes."""
        manifest = copy.deepcopy(self.base)
        manifest.update(top or {})
        entry = manifest["compartmentGeometry"][subject]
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
        return mine, evidence["compartmentGeometry"][subject]

    def move(self, old, new, count=1, text=None):
        text = self.source if text is None else text
        self.assertEqual(text.count(old), count, old)
        return text.replace(old, new)

    def room(self, width, depth):
        """Room A rebuilt around the same fixture, rear wall and side wall."""
        text = self.source
        # Decimal arithmetic keeps every face on its exact coordinate.
        w, d = Decimal(str(width)), Decimal(str(depth))
        x, y, far, leaf = w / 2 - 430, d / 2 - 350, d - 335, w - 610
        for old, new in [
            (PARTITION, f"({real(w - 415)},{real(y)},230.)"),
            ("$,30.,1430.", f"$,30.,{real(d)}"),
            (PANEL, f"(-125.,{real(far)},230.)"),
            (DOOR, f"({real((w - 250) / 2)},{real(far)},230.)"),
            ("#75,#71,$,1800.,920.,", f"#75,#71,$,1800.,{real(leaf)},"),
            ("$,920.,30.", f"$,{real(leaf)},30."),
            ("(335.,365.,0.)", f"({real(x)},{real(y)},0.)"),
            ("1530.,1430.", f"{real(w)},{real(d)}"),
        ]:
            text = self.move(old, new, text=text)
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
        if problem is None:
            self.assertNotIn("problem", trace)
        else:
            self.assertIn(problem, trace.get("problem", ""))
        if isinstance(expected, str):
            expected = [expected] * 2
        self.cases.extend(zip(facts, expected, strict=True))
        return facts[0]["accessibleToiletReview"]

    def finish(self):
        found = query({"action": "building", "facts": [f for f, _ in self.cases]})
        for finding, (fact, expected) in zip(
            found["findings"], self.cases, strict=True
        ):
            self.assertEqual(finding["status"], expected, (fact, finding))

    @unittest.skipUnless(importlib.util.find_spec("pytest"), "EXPRESS needs pytest")
    def test_express(self):
        import ifcopenshell.validate

        model = ifcopenshell.open(str(MODEL))
        self.assertEqual(model.schema, "IFC4")
        ids = [o.GlobalId for o in model.by_type("IfcRoot")]
        self.assertEqual(len(ids), len(set(ids)))
        logger = ifcopenshell.validate.json_logger()
        ifcopenshell.validate.validate(model, logger, express_rules=True)
        self.assertEqual(logger.statements, [])

    def test_fixture(self):
        record = self.expect(MET)
        self.assertEqual(
            record,
            {
                "recordRef": "PRIVATE-COMPARTMENT-40",
                "recordConfirmed": True,
                "inventoryConfirmed": True,
                "adultWheelchair": True,
                "exceptionOrAlternate": False,
                "unitBasis": "US",
                "wheelchairCompartment": True,
                "mounting": "wallHung",
                "compartmentWidthUm": {"value": 1530000, "error": 1000},
                "compartmentDepthUm": {"value": 1430000, "error": 1000},
            },
        )
        # The second room is turned a quarter turn with its wall on the other side.
        record = self.expect(FAIL, subject=B)
        self.assertEqual(
            {k: v for k, v in record.items() if k in ("unitBasis", "mounting")},
            {"unitBasis": "SI", "mounting": "floorMounted"},
        )
        self.assertEqual(
            record["compartmentWidthUm"], {"value": 1500000, "error": 1000}
        )
        self.assertEqual(
            record["compartmentDepthUm"], {"value": 1450000, "error": 1000}
        )
        self.finish()
        facts, details = extract(MODEL, self.base)
        self.assertEqual(
            [(f["rule"], f["subject"], f["unit"]) for f in facts],
            [(rule, guid, "determination") for guid in (A, B) for rule in RULES],
        )
        self.assertEqual(
            details["compartmentGeometry"][B]["references"]["front"],
            self.base["compartmentGeometry"][B]["front"],
        )
        for options in ({"findings_only": True}, {"qualitative": True}):
            public = json.dumps(review(MODEL, self.base, **options))
            self.assertNotIn("PRIVATE", public)
            for n in range(40, 58):
                self.assertNotIn(str(n).zfill(22), public)
        rows = review(MODEL, self.base, findings_only=True)["findings"]
        self.assertEqual([r["rule"] for r in rows], list(RULES) * 2)
        self.assertEqual([r["status"] for r in rows], [MET] * 2 + [FAIL] * 2)
        self.assertEqual(
            rows[0]["comparisons"]["compartmentWidthUm"]["reading"],
            {"value": 1530000, "error": 1000},
        )

    def test_measured_limits(self):
        for width, depth, expected in [
            (1525, 1423.4, MET),
            (1524.5, 1430, [REVIEW, MET]),
            (1520, 1430, [FAIL, MET]),
            (1530, 1423, [MET, REVIEW]),
            (1530, 1420, [MET, FAIL]),
            (1700, 1600, MET),
        ]:
            record = self.expect(expected, text=self.room(width, depth))
            self.assertEqual(record["compartmentWidthUm"]["value"], int(width * 1000))
        # The published SI set and the floor-mounted depth apply when selected.
        self.expect(MET, unitBasis="SI")
        self.expect([REVIEW, MET], unitBasis="SI", text=self.room(1525, 1430))
        self.expect([MET, REVIEW], unitBasis="SI", text=self.room(1530, 1420))
        self.expect(FAIL, subject=B, unitBasis="US")
        grounded = self.move(PAN, "(0.,0.,0.)", text=self.room(1530, 1500))
        self.expect(MET, mounting="floorMounted", text=grounded)
        self.expect(
            [MET, FAIL],
            mounting="floorMounted",
            text=self.move(PAN, "(0.,0.,0.)"),
        )
        # A floor-mounted fixture may stand clear of the rear wall.
        self.expect(
            MET,
            mounting="floorMounted",
            text=self.move(PAN, "(0.,40.,0.)", text=self.room(1530, 1500)),
        )
        record = self.expect(MET, text=self.room(1530.0005, 1430))
        self.assertEqual(
            record["compartmentWidthUm"], {"value": 1530000, "error": 1001}
        )
        self.assertEqual(
            record["compartmentDepthUm"], {"value": 1430000, "error": 1000}
        )
        self.expect(MET, errorUm=0, text=self.room(1524, 1422.4))
        self.expect([REVIEW, REVIEW], errorUm=1, text=self.room(1524, 1422.4))
        self.finish()

    def test_competing_geometry(self):
        for subject, kind, position, size, problem in [
            (A, "wall", (300, 400, 0), (50, 50, 1000), "competing"),
            (A, "flooring", (335, 365, 0), (1530, 1430, 10), "competing"),
            (A, "bar", (-371.9, 490, 840), (40, 1100, 40), "competing"),
            (A, "pan", (700, 300, 0), (300, 300, 300), "more than one water closet"),
            (A, "wall", (1099.9995, 365, 2000), (0.001, 100, 30), "competing"),
            # Room B faces world -X with the side wall toward world +Y.
            (B, "wall", (5600, -300, 0), (50, 50, 1000), "competing"),
            (B, "pan", (5200, -700, 0), (300, 300, 300), "more than one water closet"),
        ]:
            with self.subTest(subject=subject, kind=kind, position=position):
                text = self.extra_solid(position, size, kind)
                record = self.expect(MISSING, problem, subject=subject, text=text)
                self.assertNotIn("compartmentWidthUm", record)
                self.assertNotIn("compartmentDepthUm", record)
                if subject == A:
                    self.expect(FAIL, subject=B, text=text)
                else:
                    self.expect(MET, subject=A, text=text)
        # Solids outside the extent may touch its faces.
        for position, size in [
            ((1155, 365, 0), (50, 1430, 2400)),
            ((335, 1160, 0), (1530, 100, 2400)),
            ((335, 365, 2030), (1530, 1430, 100)),
        ]:
            self.expect(MET, text=self.extra_solid(position, size))
        self.finish()

    def test_combined_toilet_survey(self):
        self.path.write_text(self.extra_solid((0, 100, 400), (380, 450, 50), "seat"))
        self.base["sha256"] = hashlib.sha256(self.path.read_bytes()).hexdigest()
        room = self.base["compartmentGeometry"][A]
        room.update(fittings=[EXTRA], fittingsConfirmed=True)
        pan = json.loads((DATA / "toilet-geometry.json").read_text())["toiletGeometry"][
            str(20).zfill(22)
        ]
        for key in ("rearWall", "sideWall", "finishedFloor"):
            pan[key] = room[key]
        pan.update(
            seat=EXTRA,
            sideBar=None,
            rearBar=None,
            sideBarAbsent=True,
            rearBarAbsent=True,
        )
        self.base["toiletGeometry"] = {A: pan}
        facts, trace = extract(self.path, self.base)
        self.assertEqual(
            trace["toiletGeometry"][A]["compartmentMarker"], room["clearSpace"]
        )
        self.assertEqual(
            {
                f["rule"]: f["status"]
                for f in query(
                    {
                        "action": "building",
                        "facts": [f for f in facts if f["subject"] == A],
                    }
                )["findings"]
            },
            {
                "adaCompartmentWidth": MET,
                "adaCompartmentDepth": MET,
                "adaToiletLocation": MET,
                "adaToiletSeat": MET,
                "adaToiletSideBar": FAIL,
                "adaToiletRearBar": FAIL,
            },
        )
        # Neither a conflicting survey nor a proxy label alone grants exclusion.
        pan["unitBasis"] = "SI"
        facts, _ = extract(self.path, self.base)
        self.assertTrue(
            all(f["coverageConfirmed"] == (f["subject"] != A) for f in facts)
        )
        pan["unitBasis"] = "US"
        room["clearSpaceConfirmed"] = False
        _, trace = extract(self.path, self.base)
        self.assertIn("competing", trace["toiletGeometry"][A]["problem"])
        del self.base["compartmentGeometry"]
        _, trace = extract(self.path, self.base)
        self.assertIn("competing", trace["toiletGeometry"][A]["problem"])

    def test_fittings(self):
        bar = self.extra_solid((-371.9, 490, 840), (40, 1100, 40), "bar")
        self.expect(MET, text=bar, fittings=[EXTRA], fittingsConfirmed=True)
        self.expect(MISSING, "grab bars and seat", text=bar, fittings=[EXTRA])
        self.expect(
            MISSING,
            "grab bars and seat",
            text=bar,
            fittings=[EXTRA],
            fittingsConfirmed=False,
        )
        self.expect(MET, fittings=[], fittingsConfirmed=False)
        high = self.extra_solid((-371.9, 490, 2000), (40, 1100, 40), "bar")
        self.expect(
            MISSING,
            "inside the clear extent",
            text=high,
            fittings=[EXTRA],
            fittingsConfirmed=True,
        )
        through = self.extra_solid((-430, 490, 840), (40, 1100, 40), "bar")
        self.expect(
            MISSING,
            "interpenetrating",
            text=through,
            fittings=[EXTRA],
            fittingsConfirmed=True,
        )
        post = self.extra_solid((300, 400, 0), (50, 50, 1000))
        self.expect(
            MISSING,
            "role fittings",
            text=post,
            fittings=[EXTRA],
            fittingsConfirmed=True,
        )
        self.finish()

    def test_inspection_context(self):
        self.expect(REVIEW, wheelchairCompartment=False)
        self.expect(MISSING, wheelchairCompartment=DROP)
        self.expect(REVIEW, exceptionOrAlternate=True)
        self.expect(REVIEW, adultWheelchair=False)
        self.expect(MISSING, adultWheelchair=DROP)
        self.expect(REVIEW, unitBasis="metric")
        self.expect(MISSING, unitBasis=DROP)
        self.expect(REVIEW, edition="2022 OSSC")
        self.expect(MISSING, edition=DROP)
        self.expect(MISSING, scopeConfirmed=DROP)
        # An unrecognised mounting leaves the width decidable.
        self.expect([MET, REVIEW], mounting="carrier")
        self.finish()

    def test_rejections(self):
        entry = self.base["compartmentGeometry"][A]
        other = self.base["compartmentGeometry"][B]
        opening = self.move(
            END,
            "#300=IFCOPENINGELEMENT('0000000000000000000099',$,'Void',$,$,#35,#31,$,.OPENING.);\n"
            "#301=IFCRELVOIDSELEMENT('0000000000000000000098',$,$,$,#30,#300);\n" + END,
        )
        marker = "'WheelchairCompartmentClearSpace'"
        for problem, changes in [
            ("complete survey", {"text": opening}),
            ("complete survey", {"top": {"disciplines": ["architecture", "plumbing"]}}),
            ("complete survey", {"top": {"coverageConfirmed": False}}),
            ("geometry for rearWall", {"rearWall": "0000000000000000000099"}),
            ("geometry for finishedFloor", {"finishedFloor": DROP}),
            ("geometry for clearSpace", {"clearSpace": None}),
            ("geometry for front", {"front": DROP}),
            ("geometry for front", {"front": []}),
            ("geometry for front", {"front": ["0000000000000000000099"]}),
            ("distinct solid", {"sideWall": entry["rearWall"]}),
            ("distinct solid", {"front": [entry["front"][0]] * 2}),
            ("distinct solid", {"front": [entry["openSide"]]}),
            ("distinct solid", {"rearWall": A}),
            ("one compartment", {"clearSpace": other["clearSpace"]}),
            ("one compartment", {"front": other["front"]}),
            ("one compartment", {"clearSpace": B}),
            ("role rearWall", {"rearWall": other["finishedFloor"]}),
            ("role openSide", {"openSide": other["finishedFloor"]}),
            ("role front", {"front": [other["finishedFloor"]]}),
            ("role finishedFloor", {"finishedFloor": other["rearWall"]}),
            ("role clearSpace", {"clearSpace": other["rearWall"]}),
            ("role clearSpace", {"text": self.source.replace(marker, "'Zone'", 1)}),
            (
                "role fixture",
                {"text": self.source.replace(".TOILETPAN.", ".BIDET.", 1)},
            ),
            (
                "role finishedFloor",
                {"text": self.source.replace(".FLOOR.", ".ROOF.", 1)},
            ),
            ("fixture front", {"face": "+X"}),
            ("fixture front", {"face": DROP}),
            ("side wall direction", {"wallSide": "-Y"}),
            ("side wall direction", {"wallSide": DROP}),
            ("confirmed sides", {"face": "-Y"}),
            ("confirmed sides", {"wallSide": "+X"}),
            (
                "confirmed sides",
                {"rearWall": entry["front"][0], "front": [entry["rearWall"]]},
            ),
            ("one plane", {"text": self.move(DOOR, "(640.,1105.,230.)")}),
            (
                "marked clear extent with",
                {"text": self.move("1530.,1430.", "1520.,1430.")},
            ),
            (
                "marked clear extent with",
                {"text": self.move("1530.,1430.", "1530.,1420.")},
            ),
            (
                "marked clear extent with",
                {"text": self.move(PARTITION, "(1125.,365.,230.)")},
            ),
            ("finished floor below", {"text": self.move(FLOOR, "(335.,365.,-160.)")}),
            ("finished floor below", {"text": self.move(FLOOR, "(1500.,365.,-150.)")}),
            ("rear wall face across", {"text": self.move(REAR, "(-700.,-450.,0.)")}),
            ("whole compartment", {"text": self.move("$,30.,1430.", "$,30.,1400.")}),
            ("whole compartment", {"text": self.move("$,200.,1600.", "$,200.,1400.")}),
            ("closed front across", {"text": self.move("$,920.,30.", "$,900.,30.")}),
            ("closed front across", {"front": entry["front"][:1]}),
            ("closed front across", {"front": entry["front"][1:]}),
            (
                "both walls from",
                {"text": self.move("(#44,#4,#7,2400.)", "(#44,#4,#7,2000.)")},
            ),
            ("both walls from", {"text": self.move(REAR, "(335.,-450.,10.)")}),
            ("partitions beside", {"text": self.move(PARTITION, "(1115.,365.,2030.)")}),
            (
                "inside the clear extent",
                {"text": self.move("#4,#7,300.);", "#4,#7,2100.);")},
            ),
            ("wall-hung classification", {"text": self.move(PAN, "(0.,0.,0.)")}),
            ("wall-hung classification", {"text": self.move(PAN, "(0.,10.,100.)")}),
            ("floor-mounted classification", {"mounting": "floorMounted"}),
            ("interpenetrating", {"text": self.move(SIDE, "(-530.,440.,0.)")}),
            ("interpenetrating", {"text": self.move(PAN, "(0.,-10.,100.)")}),
            (
                "unsupported manifest fields",
                {"compartmentWidthUm": {"value": 1530000, "error": 0}},
            ),
            ("unsupported manifest fields", {"compartmentDepthUm": 1430000}),
            ("unsupported manifest fields", {"uncertainty": 1000}),
            ("absolute error", {"errorUm": DROP}),
            ("absolute error", {"errorUm": True}),
            ("absolute error", {"errorUm": -1}),
            ("absolute error", {"errorUm": 1000.0}),
            ("field types", {"wheelchairCompartment": "yes"}),
            ("field types", {"clearSpaceConfirmed": 1}),
            ("field types", {"front": entry["front"][0]}),
            ("field types", {"fittings": [7]}),
            ("field types", {"mounting": 1}),
            ("survey record", {"recordRef": "   "}),
            ("survey record", {"recordRef": DROP}),
            ("survey record", {"source": DROP}),
            ("confirm the survey record", {"recordConfirmed": False}),
            ("confirm the survey record", {"inventoryConfirmed": DROP}),
            ("wall hung or floor mounted", {"mounting": DROP}),
            ("wall hung or floor mounted", {"mountingConfirmed": DROP}),
            ("wall hung or floor mounted", {"mountingConfirmed": False}),
            ("finished rear wall", {"boundariesConfirmed": DROP}),
            ("whole closed front", {"frontClosedConfirmed": False}),
            ("every obstruction", {"clearSpaceConfirmed": DROP}),
        ]:
            with self.subTest(problem=problem, changes=sorted(changes)):
                record = self.expect(MISSING, problem, **changes)
                self.assertNotIn("compartmentWidthUm", record)
        # One rejected compartment leaves the other room's survey intact.
        self.expect(FAIL, subject=B)
        self.finish()

    def test_interface(self):
        self.base["compartmentGeometry"]["0000000000000000000099"] = {}
        with self.assertRaisesRegex(ValueError, "unknown compartment water closet"):
            self.changed()
        with self.assertRaisesRegex(ValueError, "geometry record"):
            measure({A: []}, {A: None}, {}, True)
        self.assertEqual(measure({}, {}, {}, True), ([], {}))


if __name__ == "__main__":
    unittest.main()
