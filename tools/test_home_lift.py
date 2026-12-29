"""Direct and IFC regression cases for 2024 Oregon Elevator Specialty Code homeLift."""

import importlib.util
import json
import unittest
from pathlib import Path

from building_ifc import extract, review
from law import query

MODEL = Path(__file__).parent / "fixtures/building/home-lift.ifc"
MET, FAIL = "conditionMet", "conditionFailed"
MISSING, REVIEW, OUT = "missingEvidence", "requiresReview", "inapplicable"


def fact(kind, **changes):
    return {
        "rule": "homeLift" + kind,
        "edition": "2024 Oregon Elevator Specialty Code",
        "subject": "PRIVATE-SPACE",
        "unit": "determination",
        "evidenceRef": "PRIVATE-SURVEY",
        "coverageConfirmed": True,
        "scopeConfirmed": True,
        "exceptionsCleared": True,
        "homeLiftReview": {
            "recordConfirmed": True,
            "recordRef": "PRIVATE-RECORD",
            "inventoryConfirmed": True,
            "roomKind": "machineRoom",
            "liftKind": "privateResidence",
            "appealOrAlternate": False,
            **changes,
        },
    }


class HomeLift(unittest.TestCase):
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
        for row in packet["homeLiftReviews"].values():
            del row["accessConfirmed"]
        facts, _ = extract(MODEL, packet)
        self.assertTrue(facts)
        self.compare([(f, MISSING) for f in facts])

    expected = (
        (MET,) * 3
        + (OUT,) * 4
        + (FAIL,) * 3
        + (OUT,) * 4
        + (OUT,) * 3
        + (MET,) * 4
        + (OUT,) * 3
        + (FAIL,) * 4
    )

    def test_machine_room(self):
        def lock(**more):
            return fact(
                "Lock", **dict({"hasDoor": True, "doorsLockable": True}, **more)
            )

        self.compare(
            [
                (lock(), MET),
                (lock(hasDoor=False), FAIL),
                (lock(doorsLockable=None), MISSING),
                (lock(doorsLockable=False, bcdApproval=True), FAIL),
                (lock(appealOrAlternate=True), REVIEW),
                (lock(recordRef=" "), MISSING),
                (lock(liftKind="inclinedResidence"), REVIEW),
                (
                    lock(
                        liftKind="inclinedResidence", inclinedApplicationVerified=True
                    ),
                    MET,
                ),
                (lock(liftKind="PRIVATE-X"), REVIEW),
                (lock(roomKind="PRIVATE-Y"), REVIEW),
                (lock(inventoryConfirmed=False), MISSING),
                (fact("Lighting", allEquipmentLit=True), MISSING),
                (
                    fact(
                        "Lighting", permanentElectricLight=False, allEquipmentLit=True
                    ),
                    FAIL,
                ),
                (fact("Clearance", electricalClearanceVerified=True), MISSING),
                (
                    fact(
                        "Clearance",
                        electricalClearanceVerified=True,
                        workingSpaceVerified=False,
                    ),
                    FAIL,
                ),
            ]
        )

    def test_hoistway(self):
        def shaft(check="Interlock", **more):
            return fact(
                check,
                **dict(
                    {
                        "roomKind": "hoistway",
                        "machineOrControllerInstalled": True,
                        "bcdApproval": False,
                        "panelsPresent": True,
                        "electricalContact": True,
                        "preventsOperationIfOpen": True,
                        "preventsOperationIfUnlocked": True,
                    },
                    **more
                )
            )

        self.compare(
            [
                (shaft(), MET),
                (shaft(machineOrControllerInstalled=False), OUT),
                (
                    shaft(
                        liftKind="inclinedResidence", inclinedApplicationVerified=True
                    ),
                    REVIEW,
                ),
                (shaft(panelsPresent=False), REVIEW),
                (shaft(electricalContact=False), FAIL),
                (shaft(preventsOperationIfOpen=False), FAIL),
                (shaft(preventsOperationIfUnlocked=False), FAIL),
                (shaft(preventsOperationIfUnlocked=None), MISSING),
                (shaft(bcdApproval=None), MISSING),
                (shaft("Ceiling", ceilingPanel=True, bcdApproval=True), REVIEW),
                (shaft("Ceiling", ceilingPanel=True), FAIL),
                (shaft("Reach", serviceWithoutFullEntry=False), FAIL),
                (
                    shaft(
                        "OutsideAccess", outsideServiceAccess=False, panelsPresent=False
                    ),
                    FAIL,
                ),
                (shaft("Lock"), OUT),
            ]
        )
