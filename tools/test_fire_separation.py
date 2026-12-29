"""Portland D104.3. The adopted text and access scope need independent confirmation."""

import copy
import hashlib
import importlib.util
import json
import tempfile
import unittest
from fractions import Fraction
from pathlib import Path

from building_ifc import extract, review
from fire_separation_ifc import distance
from law import query

MODEL = Path(__file__).parent / "fixtures/building/fire-separation.ifc"
META = json.loads(MODEL.with_suffix(".json").read_text())
SITE = str(10).zfill(22)
MET, FAIL, MISSING, REVIEW = (
    "conditionMet",
    "conditionFailed",
    "missingEvidence",
    "requiresReview",
)


class Separation(unittest.TestCase):
    def test_limits(self):
        entry = META["fireSeparation"][SITE]
        access = {
            k: entry[k]
            for k in (
                "city",
                "adoptionConfirmed",
                "modification",
                "commercialIndustrial",
                "twoRoadsRequired",
                "exceptionClaimed",
                "accessPointsConfirmed",
                "diagonalErrorUm",
                "separationErrorUm",
            )
        }
        access.update(diagonalUm=10000000, separationUm=5000000)
        base = {
            "rule": "pdxAccessSeparation",
            "subject": "PRIVATE-AREA",
            "edition": "2026 PFC",
            "unitBasis": "US",
            "unit": "um",
            "coverageConfirmed": True,
            "evidenceRef": "PRIVATE-SOURCE",
            "scopeConfirmed": True,
            "exceptionsCleared": True,
            "footprintConfirmed": True,
            "measured": 1,
            "uncertainty": 9999999,
        }
        cases = [
            ({}, MET),
            ({"diagonalUm": 10000001}, FAIL),
            ({"diagonalUm": 10000001, "separationUm": 5000001}, MET),
            ({"diagonalErrorUm": 1}, REVIEW),
            ({"separationErrorUm": 1}, REVIEW),
            ({"diagonalErrorUm": 2, "separationUm": 4999999}, REVIEW),
            ({"diagonalErrorUm": 2, "separationUm": 4999998}, FAIL),
            (
                {"diagonalErrorUm": 2, "separationUm": 5000002, "separationErrorUm": 1},
                MET,
            ),
            ({"diagonalUm": 0}, REVIEW),
            ({"diagonalUm": 4900000}, REVIEW),
            ({"separationUm": None}, MISSING),
            ({"accessPointsConfirmed": False}, MISSING),
            ({"twoRoadsRequired": None}, MISSING),
            ({"commercialIndustrial": False}, "inapplicable"),
            ({"twoRoadsRequired": False}, "inapplicable"),
            ({"exceptionClaimed": True}, REVIEW),
            ({"exceptionClaimed": None}, MISSING),
            ({"adoptionConfirmed": False}, REVIEW),
            ({"modification": "pending"}, REVIEW),
        ]
        facts = [{**base, "fireAccess": {**access, **edits}} for edits, _ in cases]
        results = query({"action": "building", "facts": facts})["findings"]
        self.assertEqual([r["status"] for r in results], [s for _, s in cases])
        self.assertEqual(results[0]["measured"], 5000000)
        self.assertEqual(results[1]["spec"]["limit"], 5000001)
        self.assertIsNone(results[3]["spec"]["limit"])

    def test_rounding(self):
        self.assertEqual(distance(3, 4, 2), (5, 2))
        self.assertEqual(distance(1, 1, 0), (1, 1))
        self.assertEqual(distance(Fraction(1, 2), 0, 2), (0, 3))


@unittest.skipUnless(
    importlib.util.find_spec("ifcopenshell"), "optional IFC dependency"
)
class Model(unittest.TestCase):
    def test_measurements(self):
        facts, detail = extract(MODEL, META)
        self.assertEqual(len(facts), 2)
        self.assertEqual(detail["fireSeparation"][SITE]["diagonalUm"], 50000000)
        report = review(MODEL, META, findings_only=True)["findings"]
        self.assertEqual([r["status"] for r in report], [MET, FAIL])
        self.assertEqual(report[1]["change"], "Increase by 501.5 mm")
        self.assertEqual(report[1]["citation"], "D104.3")
        notices = review(MODEL, META, qualitative=True)["findings"]
        self.assertNotIn("change", notices[1])
        for private in (SITE, "PRIVATE", META["sha256"]):
            self.assertNotIn(private, json.dumps([notices, report]))

    def test_incomplete_or_inconsistent_survey(self):
        cases = []
        for edits in [
            {"accessPoints": [str(20).zfill(22)] * 2},
            {"separationUm": 5},
            {"diagonalErrorUm": True},
            {"footprintConfirmed": False},
            {"accessPointsConfirmed": False},
            {"separationErrorUm": None},
            {"accessPoints": [str(20).zfill(22), str(60).zfill(22)]},
        ]:
            m = copy.deepcopy(META)
            m["fireSeparation"][SITE].update(edits)
            facts, detail = extract(MODEL, m)
            self.assertIn("problem", detail["fireSeparation"][SITE])
            cases.append(facts[0])
        with tempfile.TemporaryDirectory() as d:
            path = Path(d) / MODEL.name
            path.write_text(
                MODEL.read_text().replace("(10000.,-15000.,0.)", "(10000.,-14000.,0.)")
            )
            digest = hashlib.sha256(path.read_bytes()).hexdigest()
            self.assertNotEqual(digest, META["sha256"])
            facts, _ = extract(path, {**META, "sha256": digest})
            cases.append(facts[0])
        results = query({"action": "building", "facts": cases})["findings"]
        self.assertEqual([r["status"] for r in results], [MISSING] * len(cases))

    @unittest.skipUnless(importlib.util.find_spec("pytest"), "EXPRESS needs pytest")
    def test_schema(self):
        import ifcopenshell.validate

        logger = ifcopenshell.validate.json_logger()
        ifcopenshell.validate.validate(
            ifcopenshell.open(str(MODEL)), logger, express_rules=True
        )
        self.assertEqual(logger.statements, [])
