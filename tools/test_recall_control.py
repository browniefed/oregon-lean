"""Direct and IFC regression cases for 2024 Oregon Elevator Specialty Code recallControl."""

import importlib.util
import json
import unittest
from pathlib import Path

from building_ifc import extract, review
from law import query

MODEL = Path(__file__).parent / "fixtures/building/recall-control.ifc"
MET, FAIL = "conditionMet", "conditionFailed"
MISSING, REVIEW, OUT = "missingEvidence", "requiresReview", "inapplicable"


def fact(kind, **changes):
    return {
        "rule": "recallControl" + kind,
        "edition": "2024 Oregon Elevator Specialty Code",
        "subject": "PRIVATE-SPACE",
        "unit": "determination",
        "evidenceRef": "PRIVATE-SURVEY",
        "coverageConfirmed": True,
        "scopeConfirmed": True,
        "exceptionsCleared": True,
        "recallControlReview": {
            "recordConfirmed": True,
            "recordRef": "PRIVATE-RECORD",
            "inventoryConfirmed": True,
            "phaseOneRecall": True,
            "appealOrAlternate": False,
            **changes,
        },
    }


class RecallControl(unittest.TestCase):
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
        for row in packet["recallControlReviews"].values():
            del row["componentsConfirmed"]
        facts, _ = extract(MODEL, packet)
        self.assertTrue(facts)
        self.compare([(f, MISSING) for f in facts])

    expected = (
        MET,
        MET,
        OUT,
        OUT,
        FAIL,
        FAIL,
        OUT,
        OUT,
        OUT,
        MET,
        MET,
        MET,
        OUT,
        FAIL,
        FAIL,
        FAIL,
    )

    def test_claims(self):
        def omit(**changes):
            return fact(
                "Omission",
                **dict(
                    {
                        "omissionClaimed": True,
                        "controlUnitPresent": False,
                        "buildingAlarmPanel": False,
                        "devicesConfined": True,
                        "defaultsOnDeviceFault": True,
                        "defaultsOnCircuitFault": True,
                    },
                    **changes
                )
            )

        def separate(**changes):
            return fact(
                "Separate",
                **dict(
                    {
                        "separateClaimed": True,
                        "separateUnitPresent": True,
                        "controlUnitPresent": True,
                        "existingBuilding": True,
                        "existingAlarmSystem": True,
                        "supervisionUnavailable": True,
                        "recallOnlyDevices": True,
                    },
                    **changes
                )
            )

        self.compare(
            [
                (omit(), MET),
                (omit(defaultsOnDeviceFault=False), FAIL),
                (omit(devicesConfined=False), FAIL),
                (omit(buildingAlarmPanel=True), FAIL),
                (omit(devicesConfined=None), MISSING),
                (omit(defaultsOnCircuitFault=None), MISSING),
                (omit(omissionClaimed=False), OUT),
                (omit(phaseOneRecall=False), OUT),
                (omit(appealOrAlternate=True), REVIEW),
                (omit(separateClaimed=True), REVIEW),
                (omit(controlUnitPresent=True), REVIEW),
                (omit(inventoryConfirmed=False), MISSING),
                (separate(), MET),
                (separate(existingBuilding=False), FAIL),
                (separate(existingAlarmSystem=False), FAIL),
                (separate(supervisionUnavailable=False), FAIL),
                (separate(recallOnlyDevices=False), FAIL),
                (separate(recallOnlyDevices=None), MISSING),
                (separate(controlUnitPresent=False), REVIEW),
                (separate(separateUnitPresent=False), REVIEW),
                (separate(separateClaimed=False), OUT),
            ]
        )

    def test_locations(self):
        self.compare(
            [
                (fact("Placement", restrictedEquipment=True, bcdApproval=True), REVIEW),
                (fact("Placement", restrictedEquipment=True, bcdApproval=False), FAIL),
                (fact("Placement", restrictedEquipment=True), MISSING),
                (fact("Placement", restrictedEquipment=False), MISSING),
                (
                    fact(
                        "Placement",
                        restrictedEquipment=False,
                        restrictedSpacesSurveyed=True,
                    ),
                    MET,
                ),
                (fact("Annunciator", annunciatorPresent=False), OUT),
                (
                    fact("Annunciator", annunciatorPresent=True, readilyVisible=True),
                    MISSING,
                ),
                (
                    fact(
                        "Annunciator",
                        annunciatorPresent=True,
                        readilyVisible=False,
                        readilyAudible=True,
                    ),
                    FAIL,
                ),
            ]
        )
