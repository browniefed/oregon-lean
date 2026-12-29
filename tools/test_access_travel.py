"""Alteration screens assess cost evidence separately from project approval."""

import importlib.util
import json
import unittest
from pathlib import Path

from building_ifc import extract, review
from law import query

MODEL = Path(__file__).parent / "fixtures/building/access-travel.ifc"
MISSING, OUT, REVIEW = "missingEvidence", "inapplicable", "requiresReview"
MET, FAIL = "conditionMet", "conditionFailed"


def fact(kind="Claim", **values):
    return {
        "rule": "travel" + kind,
        "edition": "2025 ORS",
        "subject": "PRIVATE-BUILDING",
        "scopeConfirmed": True,
        "coverageConfirmed": True,
        "exceptionsCleared": True,
        "evidenceRef": "PRIVATE-PROJECT",
        "unit": "determination",
        "accessTravelReview": dict(
            {
                "recordRef": "PRIVATE-SCHEDULE",
                "recordConfirmed": True,
                "inventoryConfirmed": True,
                "affectedBuilding": True,
                "alteration": True,
                "primaryFunctionAffected": True,
                "alternateOrException": False,
                "planRoute": False,
                "disproportionClaimed": True,
                "costBasisConfirmed": True,
                "historyConfirmed": True,
                "aggregationRequired": False,
                "currentCents": 2000000,
                "claimedBasisCents": 2000000,
                "pathCents": 500001,
            },
            **values
        ),
    }


class Travel(unittest.TestCase):
    def private(self, result):
        for token in (
            "PRIVATE",
            "2000000",
            "500001",
            "currentCents",
            "pathCents",
            "costItems",
            "2400000",
        ):
            self.assertNotIn(token, json.dumps(result))

    def test_basis_claim_and_exclusions(self):
        cases = [
            (fact(), MET),
            (fact(pathCents=500000), FAIL),
            (fact(pathCents=499999), FAIL),
            (fact(aggregationRequired=True), MISSING),
            (
                fact(
                    aggregationRequired=True,
                    priorCents=400000,
                    claimedBasisCents=2400000,
                ),
                FAIL,
            ),
            (fact(aggregationRequired=True, priorCents=400000), REVIEW),
            (fact("Basis", aggregationRequired=True, priorCents=400000), FAIL),
            (fact("Basis", priorCents=400000), REVIEW),
            (fact("Basis", currentCents=0), REVIEW),
            (fact(historyConfirmed=False), MISSING),
            (fact(costBasisConfirmed=None), MISSING),
            (fact(disproportionClaimed=False), OUT),
            (fact(affectedBuilding=False), OUT),
            (fact(primaryFunctionAffected=False), OUT),
            (fact(alternateOrException=True), REVIEW),
            (
                fact(
                    "Priority",
                    choicesRequired=True,
                    greatestAccess=True,
                    firstDue="route",
                    firstChosen="entrance",
                ),
                REVIEW,
            ),
            (
                fact(
                    "Priority",
                    choicesRequired=True,
                    greatestAccess=True,
                    firstDue="route",
                    firstChosen="PRIVATE",
                ),
                REVIEW,
            ),
            (fact("Review", planRoute=True, acceptanceConfirmed=False), REVIEW),
            (
                fact(
                    "Review",
                    planRoute=True,
                    acceptanceConfirmed=True,
                    completionOrPeriodicReviewDue=False,
                ),
                OUT,
            ),
            (
                fact(
                    "Documents",
                    planRoute=True,
                    barrierSurvey=True,
                    ownerLetter=True,
                    implementationAgreement=True,
                ),
                MISSING,
            ),
            (fact("Equivalent", planRoute=True, equivalentRemoval=False), FAIL),
        ]
        for action in ("buildingReport", "buildingNotice"):
            result = query({"action": action, "facts": [f for f, _ in cases]})
            self.assertEqual(
                [r["status"] for r in result["findings"]], [s for _, s in cases]
            )
            self.private(result)
            self.assertTrue(all("447.241" in r["citation"] for r in result["findings"]))

    def test_inventory(self):
        rows = query({"action": "buildingInventory", "prefix": "ORS 447.241"})[
            "locators"
        ]
        self.assertEqual(
            set(rows[0]["rules"]),
            {
                "travel" + s
                for s in (
                    "Basis",
                    "Claim",
                    "Priority",
                    "Documents",
                    "Equivalent",
                    "Review",
                )
            },
        )

    @unittest.skipUnless(
        importlib.util.find_spec("ifcopenshell"), "optional IFC dependency"
    )
    def test_model(self):
        packet = json.loads(MODEL.with_suffix(".json").read_text())
        expected = (
            [MET] * 3
            + [OUT] * 3
            + [MET, FAIL, FAIL]
            + [OUT] * 3
            + [FAIL, REVIEW, MET]
            + [OUT] * 6
            + [MET] * 3
            + [OUT] * 3
            + [FAIL] * 3
        )
        for mode in ("qualitative", "findings_only"):
            result = review(MODEL, packet, **{mode: True})
            self.assertEqual([r["status"] for r in result["findings"]], expected)
            self.private(result)
        first, second, *_ = packet["accessTravelReviews"].values()
        first["costScheduleConfirmed"] = False
        second["costItems"]["pathCents"] = first["costItems"]["pathCents"]
        facts, _ = extract(MODEL, packet)
        rows = query({"action": "buildingReport", "facts": facts})["findings"]
        self.assertEqual([rows[i]["status"] for i in (0, 1, 6, 7)], [MISSING] * 4)
        self.assertEqual(rows[2]["status"], MET)
