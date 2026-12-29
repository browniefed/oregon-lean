"""Direct and IFC regression cases for 2026 OPSC grayMark."""

import importlib.util
import json
import unittest
from pathlib import Path

from building_ifc import extract, review
from law import query

MODEL = Path(__file__).parent / "fixtures/building/gray-mark.ifc"
MET, FAIL = "conditionMet", "conditionFailed"
MISSING, REVIEW, OUT = "missingEvidence", "requiresReview", "inapplicable"


def reading(value, error=0):
    return {"value": value, "error": error}


def fact(kind, **changes):
    return {
        "rule": "grayMark" + kind,
        "edition": "2026 OPSC",
        "subject": "PRIVATE-SPACE",
        "unit": "determination",
        "evidenceRef": "PRIVATE-SURVEY",
        "coverageConfirmed": True,
        "scopeConfirmed": True,
        "exceptionsCleared": True,
        "grayMarkReview": {
            "recordConfirmed": True,
            "recordRef": "PRIVATE-RECORD",
            "inventoryConfirmed": True,
            "samChosen": True,
            "samConfirmed": True,
            "appealOrAlternate": False,
            **changes,
        },
    }


class GrayMark(unittest.TestCase):
    def compare(self, cases):
        for action in ("buildingReport", "buildingNotice"):
            result = query({"action": action, "facts": [f for f, _ in cases]})
            self.assertEqual(
                [row["status"] for row in result["findings"]], [v for _, v in cases]
            )
            self.assertNotIn("PRIVATE", json.dumps(result))

    @unittest.skipUnless(
        importlib.util.find_spec("ifcopenshell"), "optional IFC dependency"
    )
    def test_fixture(self):
        packet = json.loads(MODEL.with_suffix(".json").read_text())
        for mode in ("qualitative", "findings_only"):
            result = review(MODEL, packet, **{mode: True})
            self.assertEqual(
                [r["status"] for r in result["findings"]], list(self.expected)
            )
            self.assertNotIn("PRIVATE", json.dumps(result))
        for row in packet["grayMarkReviews"].values():
            del row["errorUm"]
        facts, _ = extract(MODEL, packet)
        self.assertTrue(facts)
        self.compare([(f, MISSING) for f in facts])

    expected = (MET,) * 3 + (FAIL,) * 3

    def test_scope_and_routes(self):
        self.compare(
            [
                (fact("Durability", commercialOrIndustrial=False), OUT),
                (
                    fact(
                        "Durability",
                        commercialOrIndustrial=True,
                        permanent=True,
                        distinct=True,
                    ),
                    MISSING,
                ),
                (fact("Identification", purplePaint=True), MET),
                (fact("Identification", equivalentSymbol=True), MET),
                (
                    fact("Identification", purplePipe=False, nonpotableLegend=False),
                    MISSING,
                ),
                (fact("Identification", purplePipe=True, samConfirmed=False), REVIEW),
                (fact("Identification", purplePipe=True, samChosen=False), OUT),
                (
                    fact("Identification", purplePipe=True, inventoryConfirmed=False),
                    MISSING,
                ),
                (
                    fact("Identification", purplePipe=True, appealOrAlternate=True),
                    REVIEW,
                ),
                (fact("Interval", repeatedMarks=False), REVIEW),
            ]
        )

    def test_spacing(self):
        self.compare(
            [
                (fact("Interval", repeatedMarks=True, maxGapUm=reading(v, e)), outcome)
                for v, e, outcome in [
                    (1524000, 0, MET),
                    (1524001, 0, FAIL),
                    (1524000, 1, REVIEW),
                    (1524001, 1, REVIEW),
                    (1523999, 1, MET),
                ]
            ]
        )

    def test_method_identity(self):
        result = query(
            {
                "action": "buildingInventory",
                "discipline": "plumbing",
                "prefix": "SAM 08-02 ",
            }
        )
        self.assertTrue(result["locators"])
        for row in result["locators"]:
            self.assertIn("(record 15)", row["source"])
            self.assertTrue(
                result["sources"][row["source"]].endswith(
                    "/sam-08-02-08-04-greywaterreusesystems.pdf"
                )
            )
