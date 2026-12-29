"""Direct and IFC regression cases for 2026 OPSC homeAAV."""

import importlib.util
import json
import unittest
from pathlib import Path

from building_ifc import extract, review
from law import query

MODEL = Path(__file__).parent / "fixtures/building/home-aav.ifc"
MET, FAIL = "conditionMet", "conditionFailed"
MISSING, REVIEW, OUT = "missingEvidence", "requiresReview", "inapplicable"


def reading(value, error=0):
    return {"value": value, "error": error}


def fact(kind, **changes):
    return {
        "rule": "homeAAV" + kind,
        "edition": "2026 OPSC",
        "subject": "PRIVATE-SPACE",
        "unit": "determination",
        "evidenceRef": "PRIVATE-SURVEY",
        "coverageConfirmed": True,
        "scopeConfirmed": True,
        "exceptionsCleared": True,
        "homeAAVReview": {
            "recordConfirmed": True,
            "recordRef": "PRIVATE-RECORD",
            "inventoryConfirmed": True,
            "samChosen": True,
            "samConfirmed": True,
            "appealOrAlternate": False,
            "dwellingType": "townhouse",
            "workScope": "construction",
            "atMostThreeStoriesAboveGrade": True,
            "separateEgress": True,
            **changes,
        },
    }


class HomeAAV(unittest.TestCase):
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
        for row in packet["homeAAVReviews"].values():
            del row["errorUm"]
        facts, _ = extract(MODEL, packet)
        self.assertTrue(facts)
        self.compare([(f, MISSING) for f in facts])

    expected = (MET,) * 9 + (FAIL,) * 9

    def test_scope_and_group(self):
        def group(**kw):
            return fact("Grouping", **kw)

        self.compare(
            [
                (group(fixtureCount=1), MET),
                (
                    group(fixtureCount=3, fixtureGroupConfirmed=True, sameLevel=True),
                    MET,
                ),
                (group(fixtureCount=3, fixtureGroupConfirmed=True), MISSING),
                (
                    group(fixtureCount=2, fixtureGroupConfirmed=True, sameLevel=False),
                    FAIL,
                ),
                (group(fixtureCount=4), FAIL),
                (group(fixtureCount=1, samChosen=False), OUT),
                (group(fixtureCount=1, samConfirmed=False), REVIEW),
                (group(fixtureCount=1, dwellingType="commercial"), OUT),
                (group(fixtureCount=1, dwellingType="accessory"), REVIEW),
                (group(fixtureCount=1, appealOrAlternate=True), REVIEW),
                (group(fixtureCount=1, inventoryConfirmed=False), MISSING),
                (dict(group(fixtureCount=1), edition="2023 OPSC"), REVIEW),
            ]
        )

    def test_rise(self):
        self.compare(
            [
                (fact("Elevation", minimumRiseUm=reading(v, e)), status)
                for v, e, status in [
                    (101599, 0, FAIL),
                    (101599, 1, REVIEW),
                    (101600, 0, REVIEW),
                    (101999, 0, REVIEW),
                    (102000, 0, MET),
                    (102000, 1, REVIEW),
                    (102010, 10, MET),
                ]
            ]
        )

    def test_standards(self):
        def listed(**kw):
            inputs = {
                "standardsEditionConfirmed": True,
                "listedForApplication": True,
                "nsf14Met": True,
            }
            inputs.update(kw)
            return fact("Standards", **inputs)

        self.compare(
            [
                (listed(asse1050Met=True), MET),
                (listed(asse1051Met=True), MET),
                (listed(asse1050Met=False), MISSING),
                (listed(asse1050Met=False, asse1051Met=False), FAIL),
                (listed(nsf14Met=False, asse1050Met=True), FAIL),
                (listed(standardsEditionConfirmed=False), REVIEW),
            ]
        )

    def test_duplicate_method_number(self):
        result = query(
            {
                "action": "buildingInventory",
                "discipline": "plumbing",
                "prefix": "SAM 07-01 ",
            }
        )
        self.assertEqual(len(result["locators"]), 9)
        for row in result["locators"]:
            self.assertIn("(record 13)", row["source"])
            self.assertTrue(
                result["sources"][row["source"]].endswith(
                    "/sam-07-01-airadmittancevalves.pdf"
                )
            )
