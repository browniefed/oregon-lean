"""Direct and IFC regression cases for 2025 OFC occupantLoad."""

import importlib.util
import json
import unittest
from pathlib import Path

from building_ifc import extract, review
from law import query

MODEL = Path(__file__).parent / "fixtures/building/occupant-load.ifc"
MET, FAIL = "conditionMet", "conditionFailed"
MISSING, REVIEW, OUT = "missingEvidence", "requiresReview", "inapplicable"


def reading(value, error=0):
    return {"value": value, "error": error}


def fact(kind, **changes):
    return {
        "rule": "ofcLoad" + kind,
        "edition": "2025 OFC",
        "subject": "PRIVATE-SPACE",
        "unit": "determination",
        "evidenceRef": "PRIVATE-SURVEY",
        "coverageConfirmed": True,
        "scopeConfirmed": True,
        "exceptionsCleared": True,
        "occupantLoadReview": {
            "recordConfirmed": True,
            "recordRef": "PRIVATE-RECORD",
            "inventoryConfirmed": True,
            "authorityConfirmed": True,
            "basisConfirmed": True,
            "newConstruction": True,
            "residentialException": False,
            **changes,
        },
    }


class OccupantLoad(unittest.TestCase):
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
        for row in packet["occupantLoadReviews"].values():
            del row["errorUm"]
        facts, _ = extract(MODEL, packet)
        self.assertTrue(facts)
        self.compare([(f, MISSING) for f in facts])

    expected = (
        MET,
        OUT,
        OUT,
        MET,
        MET,
        FAIL,
        OUT,
        OUT,
        FAIL,
        FAIL,
        REVIEW,
        MET,
        MET,
        MET,
        MET,
        REVIEW,
        FAIL,
        FAIL,
        FAIL,
        FAIL,
    )

    def test_bounds(self):
        def minimum(**changes):
            base = {
                "areaMm2": reading(9290304),
                "designLoad": 5,
                "factorFt2": 20,
                "areaBasis": "net",
                "areaBasisConfirmed": True,
                "ordinaryListedFunction": True,
                "fixedSeats": False,
                "approvedReduction": False,
                "factorConfirmed": True,
            }
            return fact("Minimum", **{**base, **changes})

        def increase(**changes):
            base = {
                "increaseRequested": True,
                "increaseApproved": True,
                "areaBasis": "occupiable",
                "areaBasisConfirmed": True,
                "basis": "US",
                "areaMm2": reading(16258032),
                "designLoad": 25,
            }
            return fact("Increase", **{**base, **changes})

        self.compare(
            [
                (minimum(), MET),
                (minimum(factorFt2=1000, designLoad=2), REVIEW),
                (minimum(factorFt2=150, designLoad=1), REVIEW),
                (minimum(designLoad=500, increaseRequested=False), REVIEW),
                (
                    fact(
                        "Increase",
                        areaMm2=reading(92903040),
                        factorFt2=150,
                        designLoad=500,
                        increaseRequested=False,
                    ),
                    REVIEW,
                ),
                (minimum(areaMm2=reading(9290305)), FAIL),
                (minimum(areaMm2=reading(9290304, 1)), REVIEW),
                (minimum(authorityConfirmed=False), MISSING),
                (minimum(newConstruction=False), REVIEW),
                (minimum(newConstruction=None), MISSING),
                (minimum(residentialException=True), OUT),
                (minimum(residentialException=None), MISSING),
                (minimum(fixedSeats=True), REVIEW),
                (minimum(approvedReduction=True), REVIEW),
                (minimum(factorConfirmed=False), MISSING),
                (minimum(areaBasis="occupiable"), REVIEW),
                (minimum(factorFt2=0), MISSING),
                (increase(), MET),
                (increase(areaMm2=reading(16258031)), FAIL),
                (increase(areaMm2=reading(16258032, 1)), REVIEW),
                (increase(areaMm2=reading(16250000), basis="SI"), MET),
                (increase(areaMm2=reading(16250000)), FAIL),
                (increase(areaBasis="gross"), REVIEW),
                (increase(increaseApproved=False), REVIEW),
                (
                    fact(
                        "Diagram",
                        increaseRequested=True,
                        submissionRequired=False,
                        postingRequired=True,
                        diagramApproved=True,
                        diagramPosted=True,
                    ),
                    MET,
                ),
                (fact("Posting", assembly=True, loadPosted=False), FAIL),
                (fact("Sign", assembly=True, loadPosted=False), OUT),
            ]
        )
