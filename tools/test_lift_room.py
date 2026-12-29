"""Direct and IFC regression cases for 2024 Oregon Elevator Specialty Code liftRoom."""

import importlib.util
import json
import unittest
from pathlib import Path

from building_ifc import extract, review
from law import query

MODEL = Path(__file__).parent / "fixtures/building/lift-room.ifc"
MET, FAIL = "conditionMet", "conditionFailed"
MISSING, REVIEW, OUT = "missingEvidence", "requiresReview", "inapplicable"


def reading(value, error=0):
    return {"value": value, "error": error}


def fact(kind, **changes):
    return {
        "rule": "liftRoom" + kind,
        "edition": "2024 Oregon Elevator Specialty Code",
        "subject": "PRIVATE-SPACE",
        "unit": "determination",
        "evidenceRef": "PRIVATE-SURVEY",
        "coverageConfirmed": True,
        "scopeConfirmed": True,
        "exceptionsCleared": True,
        "liftRoomReview": {
            "recordConfirmed": True,
            "recordRef": "PRIVATE-RECORD",
            "inventoryConfirmed": True,
            "roomKind": "machineRoom",
            "appealOrAlternate": False,
            **changes,
        },
    }


class LiftRoom(unittest.TestCase):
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
        for row in packet["liftRoomReviews"].values():
            del row["signsConfirmed"]
        facts, _ = extract(MODEL, packet)
        self.assertTrue(facts)
        self.compare([(f, MISSING) for f in facts])

    expected = (MET,) * 5 + (FAIL,) * 5

    def test_sign_scope(self):
        self.compare(
            [
                (fact("Sign", allDoorsSigned=False), FAIL),
                (fact("Sign", roomKind="controlSpace", withinMachineRoom=True), OUT),
                (fact("Sign", roomKind="controlSpace", allDoorsSigned=True), MISSING),
                (fact("Sign", roomKind="PRIVATE-UNKNOWN"), REVIEW),
                (
                    fact("Sign", allDoorsSigned=True, requiredLegendVerified=True),
                    MISSING,
                ),
                (
                    fact(
                        "Sign",
                        allDoorsSigned=True,
                        requiredLegendVerified=True,
                        outsideFaceVerified=True,
                    ),
                    MET,
                ),
                (fact("Materials", allDoorsSigned=False), REVIEW),
                (
                    fact(
                        "Materials",
                        allDoorsSigned=True,
                        assembliesDurable=True,
                        assembliesBreakResistant=False,
                    ),
                    FAIL,
                ),
                (
                    fact(
                        "Lighting",
                        accessFloorLightingDistributed=True,
                        inventoryConfirmed=False,
                    ),
                    MISSING,
                ),
            ]
        )

    def test_equipment_approval(self):
        self.compare(
            [
                (fact("Equipment", unrelatedPresent=False), MET),
                (fact("Equipment", unrelatedPresent=True), MISSING),
                (fact("Equipment", unrelatedPresent=True, bcdApproval=False), FAIL),
                (fact("Equipment", unrelatedPresent=True, bcdApproval=True), REVIEW),
                (
                    fact("Security", prohibitedSecurityPresent=True, bcdApproval=True),
                    FAIL,
                ),
                (
                    fact(
                        "Security",
                        prohibitedSecurityPresent=True,
                        appealOrAlternate=True,
                    ),
                    REVIEW,
                ),
                (fact("Security", prohibitedSecurityPresent=False), MET),
            ]
        )
