"""Direct tests for the experimental washer survey, independent of Lean dispatch."""

import hashlib
import importlib.util
import json
import unittest
from fractions import Fraction
from pathlib import Path

from building_ifc import DISCIPLINES, box
from standpipe_geometry_ifc import CONFIRMATIONS, measure

MODEL = Path(__file__).parent / "fixtures" / "building" / "standpipe-geometry.ifc"
A, TRAP_A, B, TRAP_B, FLOOR = (f"{n:022}" for n in range(20, 61, 10))


@unittest.skipUnless(
    importlib.util.find_spec("ifcopenshell"), "optional IFC dependency"
)
class StandpipeGeometry(unittest.TestCase):
    def setUp(self):
        import ifcopenshell

        manifest = json.loads(MODEL.with_suffix(".json").read_text())
        self.assertEqual(
            manifest["sha256"], hashlib.sha256(MODEL.read_bytes()).hexdigest()
        )
        self.assertIs(manifest["coverageConfirmed"], True)
        self.assertEqual(set(manifest["disciplines"]), DISCIPLINES)
        self.entries = manifest["standpipeGeometry"]
        ifcopenshell.get_log()
        self.model = ifcopenshell.open(str(MODEL))
        self.assertFalse(ifcopenshell.get_log())
        self.assertEqual(self.model.schema, "IFC4")
        (project,) = self.model.by_type("IfcProject")
        (unit,) = project.UnitsInContext.Units
        self.assertEqual((unit.Name, unit.Prefix), ("METRE", "MILLI"))
        (context,) = project.RepresentationContexts
        self.products = {p.GlobalId: p for p in self.model.by_type("IfcProduct")}
        self.boxes = {
            p.GlobalId: box(p, 1000, context) for p in self.model.by_type("IfcElement")
        }

    @unittest.skipUnless(importlib.util.find_spec("pytest"), "EXPRESS needs pytest")
    def test_express(self):
        import ifcopenshell.validate

        logger = ifcopenshell.validate.json_logger()
        ifcopenshell.validate.validate(self.model, logger, express_rules=True)
        self.assertEqual(logger.statements, [])

    def test_fixture(self):
        facts, details = measure(self.entries, self.products, self.boxes, True)
        self.assertEqual(len(facts), 4)
        self.assertEqual(set(details), {A, B})
        # A lies inside both US ranges. B is too tall with a low rough-in in SI.
        for guid, pair, basis, height, trap in (
            (A, facts[:2], "US", 600000, 300000),
            (B, facts[2:], "SI", 800000, 100000),
        ):
            self.assertEqual(
                [f["rule"] for f in pair], ["standpipeHeight", "standpipeTrap"]
            )
            entry = self.entries[guid]
            for fact in pair:
                self.assertEqual(fact["subject"], guid)
                self.assertEqual(fact["unit"], "determination")
                self.assertEqual(fact["edition"], "2026 OPSC")
                self.assertEqual(fact["evidenceRef"], entry["source"])
                self.assertIs(fact["coverageConfirmed"], True)
                self.assertIs(fact["scopeConfirmed"], True)
                self.assertIs(fact["exceptionsCleared"], True)
                self.assertEqual(
                    fact["plumbingSafetyReview"],
                    {
                        "recordRef": entry["recordRef"],
                        "recordConfirmed": True,
                        "inventoryConfirmed": True,
                        "service": "washerStandpipe",
                        "unitBasis": basis,
                        "trapAboveFloor": True,
                        "standpipeHeightUm": {"value": height, "error": 1000},
                        "trapHeightUm": {"value": trap, "error": 500},
                    },
                )
            trace = details[guid]
            self.assertEqual(trace["standpipeTopUm"], "975000")
            self.assertEqual(trace["finishedFloorUm"], "100000")
            self.assertEqual(trace["trapWeirUm"], str(975000 - height))
            self.assertEqual(trace["trapRoughInUm"], str(100000 + trap))
            self.assertEqual(trace["references"]["trap"], entry["trap"])
        json.dumps([facts, details])

    def test_uncertainty(self):
        # Change only the weir. Keep the rough-in fixed at the pipe base.
        x, y, z, t, w, d, h = self.boxes[TRAP_A]
        half = Fraction(1, 2)
        self.boxes[TRAP_A] = (x, y, z - half, t, w, d, h + half)
        facts, details = measure(self.entries, self.products, self.boxes, True)
        record = facts[0]["plumbingSafetyReview"]
        self.assertEqual(record["standpipeHeightUm"], {"value": 600000, "error": 1001})
        self.assertEqual(record["trapHeightUm"], {"value": 300000, "error": 500})
        self.assertEqual(details[A]["standpipeHeightUm"], "1200001/2")

        # A fractional floor placement widens only the trap interval.
        self.entries[A]["errors"] = {"standpipeHeightUm": 0, "trapHeightUm": 0}
        x, y, z, *rest = self.boxes[FLOOR]
        self.boxes[FLOOR] = (x, y, z + half, *rest)
        self.boxes[A] = (*self.boxes[A][:6], 432200 - half)
        facts, details = measure(self.entries, self.products, self.boxes, True)
        record = facts[0]["plumbingSafetyReview"]
        self.assertEqual(record["standpipeHeightUm"], {"value": 457200, "error": 0})
        self.assertEqual(record["trapHeightUm"], {"value": 299999, "error": 1})

    def rejected(self, problem, *, entry=None, boxes=None, surveyed=True):
        facts, details = measure(
            {A: self.entries[A] if entry is None else entry},
            self.products,
            self.boxes if boxes is None else boxes,
            surveyed,
        )
        self.assertIn(problem, details[A]["problem"])
        self.assertEqual(len(facts), 2)
        for fact in facts:
            self.assertIs(fact["coverageConfirmed"], False)
            self.assertEqual(fact["plumbingSafetyReview"], {})
            self.assertIsNone(fact["uncertainty"])
        return facts

    def test_review_evidence(self):
        self.rejected("complete model", surveyed=False)
        self.rejected("complete model", surveyed=1)
        entry = self.entries[A]
        for key in entry:
            with self.subTest(missing=key):
                self.rejected("", entry={k: v for k, v in entry.items() if k != key})
        for key in CONFIRMATIONS:
            for value in (False, 1, "true"):
                with self.subTest(key=key, value=value):
                    self.rejected(key, entry={**entry, key: value})
        for key, value in (
            ("recordRef", " "),
            ("source", []),
            ("service", "other"),
            ("unitBasis", "mm"),
            ("edition", "2023 OPSC"),
        ):
            with self.subTest(key=key):
                self.rejected("washer survey", entry={**entry, key: value})
        for key in ("standpipeHeightUm", "trapHeightUm", "uncertainty", "weirOffset"):
            with self.subTest(key=key):
                self.rejected("unsupported", entry={**entry, key: 123})
        for errors in (
            [],
            {},
            {"standpipeHeightUm": 1000},
            {**entry["errors"], "floor": 0},
            {**entry["errors"], "trapHeightUm": -1},
            {**entry["errors"], "standpipeHeightUm": True},
            {**entry["errors"], "standpipeHeightUm": 0.5},
        ):
            with self.subTest(errors=errors):
                self.rejected("absolute errors", entry=dict(entry, errors=errors))
        facts = self.rejected("scopeConfirmed", entry=dict(entry, scopeConfirmed=[]))
        self.assertIsNone(facts[0]["scopeConfirmed"])

    def test_reference_roles(self):
        for key, value, problem in (
            ("trap", A, "distinct"),
            ("trap", FLOOR, "distinct"),
            ("trap", [], "distinct"),
            ("trap", B, "IfcPipeFitting"),
            ("trap", TRAP_B, "centered"),
            ("finishedFloor", B, "IfcSlab"),
            ("finishedFloor", "unknown", "measurable"),
        ):
            with self.subTest(key=key, value=value):
                self.rejected(problem, entry={**self.entries[A], key: value})
        for key in (A, TRAP_A, FLOOR):
            self.rejected(
                "measurable", boxes={k: v for k, v in self.boxes.items() if k != key}
            )
        self.products[TRAP_A].ObjectType = "Cleanout"
        self.rejected("washer trap datum")
        facts, details = measure(self.entries, self.products, self.boxes, True)
        self.assertNotIn("problem", details[B])
        self.assertEqual(
            [f["coverageConfirmed"] for f in facts], [False, False, True, True]
        )
        self.products[TRAP_A].ObjectType = "WasherTrapDatum"
        self.products[FLOOR].PredefinedType = "ROOF"
        self.rejected("IfcSlab")
        self.products[A].PredefinedType = "FLEXIBLESEGMENT"
        self.rejected("IfcPipeSegment")

    def test_cut_proxy(self):
        # The outer box is unchanged, but an opening invalidates the datum.
        opening = self.model.create_entity("IfcOpeningElement", GlobalId=f"{80:022}")
        self.model.create_entity(
            "IfcRelVoidsElement",
            GlobalId=f"{81:022}",
            RelatingBuildingElement=self.products[TRAP_A],
            RelatedOpeningElement=opening,
        )
        self.rejected("uncut")

    def test_ambiguous_geometry(self):
        for key, index, value, problem in (
            (A, 2, 400001, "centered"),
            (A, 2, 399999, "centered"),
            (A, 0, 501000, "centered"),
            (A, 6, 50000, "vertical"),
            (A, 3, 0.5, "exact upright"),
            (TRAP_A, 4, 49000, "centered"),
            (TRAP_A, 5, 0, "exact upright"),
            (FLOOR, 2, 250000, "finished floor"),
            (FLOOR, 0, 1500000, "finished floor"),
        ):
            with self.subTest(key=key, index=index, value=value):
                changed = list(self.boxes[key])
                changed[index] = value
                self.rejected(problem, boxes={**self.boxes, key: changed})
        self.rejected("competing", boxes={**self.boxes, TRAP_B: self.boxes[TRAP_A]})
        self.rejected("competing", boxes={**self.boxes, B: self.boxes[A]})
        self.entries[B]["trap"] = TRAP_A
        facts, details = measure(self.entries, self.products, self.boxes, True)
        self.assertTrue(all("one standpipe" in d["problem"] for d in details.values()))
        self.assertFalse(any(f["coverageConfirmed"] for f in facts))

    def test_interface(self):
        self.assertEqual(measure({}, {}, {}, True), ([], {}))
        with self.assertRaisesRegex(ValueError, "unknown standpipe"):
            measure({"unknown": {}}, self.products, self.boxes, True)
        with self.assertRaisesRegex(ValueError, "standpipe records"):
            measure({A: []}, self.products, self.boxes, True)


if __name__ == "__main__":
    unittest.main()
