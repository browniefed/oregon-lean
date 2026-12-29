"""Direct and IFC regression cases for 2025 OSSC occupancy."""

import importlib.util
import json
import unittest
from pathlib import Path

from building_ifc import extract, review
from law import query

MODEL = Path(__file__).parent / "fixtures/building/occupancy.ifc"
MET, FAIL = "conditionMet", "conditionFailed"
MISSING, REVIEW, OUT = "missingEvidence", "requiresReview", "inapplicable"


def reading(value, error=0):
    return {"value": value, "error": error}


def fact(kind, **changes):
    return {
        "rule": "osscClaim" + kind,
        "edition": "2025 OSSC",
        "subject": "PRIVATE-SPACE",
        "unit": "determination",
        "evidenceRef": "PRIVATE-SURVEY",
        "coverageConfirmed": True,
        "scopeConfirmed": True,
        "exceptionsCleared": True,
        "occupancyReview": {
            "recordConfirmed": True,
            "recordRef": "PRIVATE-RECORD",
            "inventoryConfirmed": True,
            "authorityConfirmed": True,
            "basisConfirmed": True,
            **changes,
        },
    }


class Occupancy(unittest.TestCase):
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
        for row in packet["occupancyReviews"].values():
            del row["errorUm"]
        facts, _ = extract(MODEL, packet)
        self.assertTrue(facts)
        self.compare([(f, MISSING) for f in facts])

    expected = (MET, FAIL) * 13

    def test_claims(self):
        def claim(name, **changes):
            return fact(
                name[0].upper() + name[1:],
                **{
                    "claim": name,
                    "useConfirmed": True,
                    "alternateOrException": False,
                    "basis": "US",
                    **changes,
                }
            )

        cases = [
            (claim("tenantLoad", occupantLoad=reading(49, 1)), REVIEW),
            (
                claim("tenantLoad", occupantLoad=reading(49), authorityConfirmed=False),
                MISSING,
            ),
            (claim("tenantLoad", occupantLoad=reading(49), useConfirmed=False), REVIEW),
            (
                claim(
                    "tenantLoad", occupantLoad=reading(49), alternateOrException=True
                ),
                REVIEW,
            ),
            (claim("roomLoad", claim="roomArea"), OUT),
            (claim("roomLoad", claim="other"), REVIEW),
            (claim("roomArea", basis="other", areaMm2=reading(1)), REVIEW),
            (claim("beverageLow", alcoholBp=reading(2000)), MISSING),
            (
                claim(
                    "beverageModerate",
                    alcoholBp=reading(10001),
                    alcoholBasisConfirmed=True,
                ),
                REVIEW,
            ),
            (
                claim(
                    "beverageModerate",
                    alcoholBp=reading(2000, 1),
                    alcoholBasisConfirmed=True,
                ),
                REVIEW,
            ),
        ]
        for basis, room, kitchen in [
            ("US", 69677280, 232257600),
            ("SI", 70000000, 232000000),
        ]:
            for name, threshold, status in [
                ("roomArea", room, FAIL),
                ("kitchenBusiness", kitchen, MET),
                ("kitchenFactory", kitchen, FAIL),
            ]:
                for x, e, expected in [
                    (threshold, 0, status),
                    (threshold, 1, REVIEW),
                    (
                        threshold + 1 if name == "kitchenFactory" else threshold - 1,
                        0,
                        MET,
                    ),
                ]:
                    cases.append(
                        (claim(name, basis=basis, areaMm2=reading(x, e)), expected)
                    )
        self.compare(cases)
