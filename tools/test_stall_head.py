"""Direct and IFC regression cases for 2025 OSSC stallHead."""

import importlib.util
import json
import unittest
from pathlib import Path

from building_ifc import extract, review
from law import query

MODEL = Path(__file__).parent / "fixtures/building/stall-head.ifc"
MET, FAIL = "conditionMet", "conditionFailed"
MISSING, REVIEW, OUT = "missingEvidence", "requiresReview", "inapplicable"


def reading(value, error=0):
    return {"value": value, "error": error}


def fact(kind, **changes):
    return {
        "rule": "stallHead" + kind,
        "edition": "2025 OSSC",
        "subject": "PRIVATE-SPACE",
        "unit": "determination",
        "evidenceRef": "PRIVATE-SURVEY",
        "coverageConfirmed": True,
        "scopeConfirmed": True,
        "exceptionsCleared": True,
        "stallHeadReview": {
            "recordConfirmed": True,
            "recordRef": "PRIVATE-RECORD",
            "inventoryConfirmed": True,
            "portlandConfirmed": True,
            "determinationConfirmed": True,
            "garageStall": True,
            "atHead": True,
            "appealOrAlternate": False,
            "obstructionKind": "duct",
            "projectionUm": reading(500000),
            "clearanceUm": reading(1400000),
            **changes,
        },
    }


class StallHead(unittest.TestCase):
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
        for row in packet["stallHeadReviews"].values():
            del row["errorUm"]
        facts, _ = extract(MODEL, packet)
        self.assertTrue(facts)
        self.compare([(f, MISSING) for f in facts])

    expected = (MET,) * 6 + (FAIL,) * 6

    def test_stall_limits(self):
        cases = []
        for n, e, status in [
            (609600, 0, MET),
            (609601, 0, FAIL),
            (609600, 1, REVIEW),
            (0, 0, OUT),
            (1, 1, REVIEW),
        ]:
            cases.append((fact("Projection", projectionUm=reading(n, e)), status))
        for n, e, status in [
            (1219200, 0, MET),
            (1219199, 0, FAIL),
            (1219200, 1, REVIEW),
            (2133600, 0, OUT),
            (2133600, 1, REVIEW),
        ]:
            cases.append((fact("Clearance", clearanceUm=reading(n, e)), status))
        self.compare(
            cases
            + [
                (fact("Material", typeOneOrTwo=False), OUT),
                (fact("Material", typeOneOrTwo=True, noncombustible=True), MET),
                (
                    fact(
                        "Material", typeOneOrTwo=True, sprinklerProtectionConfirmed=True
                    ),
                    MET,
                ),
                (fact("Material", typeOneOrTwo=True, noncombustible=False), MISSING),
                (
                    fact(
                        "Material",
                        typeOneOrTwo=True,
                        noncombustible=False,
                        sprinklerProtectionConfirmed=False,
                    ),
                    FAIL,
                ),
                (fact("Van", vanSpaceOrAisle=True), FAIL),
                (fact("Van", vanSpaceOrAisle=False), MET),
                (
                    fact(
                        "Circulation", pedestrianConflict=False, driveLaneConflict=False
                    ),
                    MISSING,
                ),
                (fact("Circulation", pedestrianConflict=True), FAIL),
                (fact("Circulation", driveLaneConflict=True), FAIL),
                (
                    fact(
                        "Impact", obstructionKind="pipe", impactProtectionApproved=True
                    ),
                    MET,
                ),
                (fact("Impact", obstructionKind="shelf", wallMounted=True), OUT),
                (fact("Impact", obstructionKind="shelf", wallMounted=False), REVIEW),
                (fact("Impact", obstructionKind="other"), REVIEW),
                (
                    fact(
                        "Impact", obstructionKind="duct", impactProtectionApproved=False
                    ),
                    FAIL,
                ),
                (fact("Projection", portlandConfirmed=False), OUT),
                (fact("Projection", determinationConfirmed=False), REVIEW),
                (fact("Projection", appealOrAlternate=True), REVIEW),
                (fact("Projection", atHead=False), REVIEW),
                (fact("Projection", inventoryConfirmed=False), MISSING),
            ]
        )

    def test_register(self):
        rows = query(
            {
                "action": "buildingInventory",
                "discipline": "structural",
                "prefix": "BOD 06-01",
            }
        )["locators"]
        self.assertEqual(len(rows), 6)
        self.assertTrue(all(x["scope"] == "partial" for x in rows))
