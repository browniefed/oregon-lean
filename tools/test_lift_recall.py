"""Direct and IFC regression cases for 2024 Oregon Elevator Specialty Code liftRecall."""

import importlib.util
import json
import unittest
from pathlib import Path

from building_ifc import extract, review
from law import query

MODEL = Path(__file__).parent / "fixtures/building/lift-recall.ifc"
MET, FAIL = "conditionMet", "conditionFailed"
MISSING, REVIEW, OUT = "missingEvidence", "requiresReview", "inapplicable"


def fact(kind, **changes):
    return {
        "rule": "liftRecall" + kind,
        "edition": "2024 Oregon Elevator Specialty Code",
        "subject": "PRIVATE-SPACE",
        "unit": "determination",
        "evidenceRef": "PRIVATE-SURVEY",
        "coverageConfirmed": True,
        "scopeConfirmed": True,
        "exceptionsCleared": True,
        "liftRecallReview": {
            "recordConfirmed": True,
            "recordRef": "PRIVATE-RECORD",
            "inventoryConfirmed": True,
            "spaceKind": "lobby",
            "associated": True,
            "nonNbcc": True,
            "appealOrAlternate": False,
            **changes,
        },
    }


class LiftRecall(unittest.TestCase):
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
        for row in packet["liftRecallReviews"].values():
            del row["devicesConfirmed"]
        facts, _ = extract(MODEL, packet)
        self.assertTrue(facts)
        self.compare([(f, MISSING) for f in facts])

    expected = (
        MET,
        MET,
        MET,
        OUT,
        FAIL,
        OUT,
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
        FAIL,
        OUT,
        OUT,
        OUT,
        MET,
        MET,
        MET,
        OUT,
    )

    def test_location_evidence(self):
        def where(**more):
            return fact(
                "Location",
                **dict({"smokePresent": False, "otherAutomaticPresent": False}, **more)
            )

        self.compare(
            [
                (where(), MISSING),
                (where(directlyOutside=False), FAIL),
                (where(directlyOutside=True), OUT),
                (where(nonNbcc=False), OUT),
                (where(nonNbcc=None), MISSING),
                (where(associated=None), MISSING),
                (where(associated=False), OUT),
                (where(appealOrAlternate=True), REVIEW),
                (where(spaceKind="PRIVATE-UNKNOWN"), REVIEW),
                (where(spaceKind="machinerySpace"), MISSING),
                (
                    where(spaceKind="machinerySpace", drivingMachineOrController=False),
                    OUT,
                ),
                (
                    where(spaceKind="machinerySpace", drivingMachineOrController=True),
                    FAIL,
                ),
                (where(spaceKind="hoistway", sprinklersPresent=False), OUT),
                (where(spaceKind="hoistway", sprinklersPresent=True), FAIL),
                (where(spaceKind="hoistway"), MISSING),
                (where(spaceKind="machineRoom", smokePresent=True), MET),
                (where(spaceKind="controlRoom", otherAutomaticPresent=None), MISSING),
                (where(spaceKind="controlSpace", inventoryConfirmed=False), MISSING),
            ]
        )

    def test_recall_selection_and_operation(self):
        def device(check="Detector", **more):
            return fact(
                check,
                **dict(
                    {
                        "smokePresent": False,
                        "otherAutomaticPresent": True,
                        "directlyOutside": True,
                    },
                    **more
                )
            )

        self.compare(
            [
                (device(), MISSING),
                (device(smokeUnsuitable=True), MET),
                (device(smokeUnsuitable=False), FAIL),
                (device(smokeUnsuitable=True, smokePresent=True), REVIEW),
                (device(smokeUnsuitable=True, smokePresent=None), MISSING),
                (
                    device(
                        smokePresent=True,
                        otherAutomaticPresent=False,
                        smokeUnsuitable=True,
                    ),
                    REVIEW,
                ),
                (device("Installation"), MISSING),
                (device("Installation", nfpa72Verified=False), FAIL),
                (device("OutdoorOperation"), MISSING),
                (device("OutdoorOperation", outdoorOperationVerified=True), MET),
                (device("OutdoorOperation", outdoorOperationVerified=False), FAIL),
                (device("OutdoorOperation", directlyOutside=False), OUT),
                (device("OutdoorOperation", otherAutomaticPresent=False), OUT),
                (device("OutdoorOperation", otherAutomaticPresent=None), MISSING),
            ]
        )
