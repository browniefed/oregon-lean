"""Direct and IFC regression cases for 2025 OFC egressWidth."""

import importlib.util
import json
import unittest
from pathlib import Path

from building_ifc import extract, review
from law import query

MODEL = Path(__file__).parent / "fixtures/building/egress-width.ifc"
MET, FAIL = "conditionMet", "conditionFailed"
MISSING, REVIEW, OUT = "missingEvidence", "requiresReview", "inapplicable"


def reading(value, error=0):
    return {"value": value, "error": error}


def fact(kind, **changes):
    return {
        "rule": "ofcWidth" + kind,
        "edition": "2025 OFC",
        "subject": "PRIVATE-SPACE",
        "unit": "determination",
        "evidenceRef": "PRIVATE-SURVEY",
        "coverageConfirmed": True,
        "scopeConfirmed": True,
        "exceptionsCleared": True,
        "egressWidthReview": {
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


class EgressWidth(unittest.TestCase):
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
        for row in packet["egressWidthReviews"].values():
            del row["errorUm"]
        facts, _ = extract(MODEL, packet)
        self.assertTrue(facts)
        self.compare([(f, MISSING) for f in facts])

    expected = (
        MET,
        MET,
        OUT,
        MET,
        FAIL,
        FAIL,
        OUT,
        FAIL,
        MET,
        OUT,
        MET,
        MET,
        FAIL,
        OUT,
        FAIL,
        FAIL,
    )

    def test_thresholds(self):
        base = {
            "assemblyOrAlternate": False,
            "isStair": True,
            "servedLoad": 100,
            "assignmentConfirmed": True,
            "storyBasisConfirmed": True,
            "groupHOrI2": False,
            "basis": "US",
            "emergencyVoice": True,
            "sprinklerThroughout": True,
            "clearWidthUm": reading(600000),
        }

        def stair(**changes):
            return fact("Stair", **{**base, **changes})

        cases = [
            (stair(basisConfirmed=False), MISSING),
            (
                fact(
                    "Component",
                    assemblyOrAlternate=False,
                    componentMinimumConfirmed=True,
                    componentMinimumUm=1,
                    clearWidthUm=reading(500000),
                ),
                MISSING,
            ),
            (stair(authorityConfirmed=False), MISSING),
            (stair(newConstruction=False), REVIEW),
            (stair(newConstruction=None), MISSING),
            (stair(residentialException=True), OUT),
            (stair(residentialException=None), MISSING),
            (stair(assemblyOrAlternate=True), REVIEW),
            (stair(isStair=False), OUT),
            (stair(servedLoad=0), MISSING),
            (stair(storyBasisConfirmed=False), MISSING),
            (stair(assignmentConfirmed=False), MISSING),
            (stair(basis=""), MISSING),
            (stair(emergencyVoice=False), FAIL),
            (stair(sprinklerThroughout=False), FAIL),
            (stair(groupHOrI2=True), FAIL),
            (stair(), MET),
        ]
        for is_stair, si, us, reduced in [
            (True, 7600, 7620, False),
            (True, 5100, 5080, True),
            (False, 5100, 5080, False),
            (False, 3800, 3810, True),
        ]:
            for basis, rate in [("SI", si), ("US", us)]:
                for d, e, status in [
                    (0, 0, MET),
                    (0, 1, REVIEW),
                    (-1, 0, FAIL),
                    (1, 1, MET),
                ]:
                    data = {
                        **base,
                        "clearWidthUm": reading(rate * 100 + d, e),
                        "basis": basis,
                        "isStair": is_stair,
                        "sprinklerThroughout": reduced,
                    }
                    cases.append(
                        (fact("Stair" if is_stair else "Other", **data), status)
                    )
        self.compare(cases)
