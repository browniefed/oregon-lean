"""Direct and IFC regression cases for 2025 OMSC dryerLouver."""

import importlib.util
import json
import unittest
from pathlib import Path

from building_ifc import extract, review
from law import query

MODEL = Path(__file__).parent / "fixtures/building/dryer-louver.ifc"
MET, FAIL = "conditionMet", "conditionFailed"
MISSING, REVIEW, OUT = "missingEvidence", "requiresReview", "inapplicable"


def reading(value, error=0):
    return {"value": value, "error": error}


def fact(kind, **changes):
    return {
        "rule": "dryerLouver" + kind,
        "edition": "2025 OMSC",
        "subject": "PRIVATE-SPACE",
        "unit": "determination",
        "evidenceRef": "PRIVATE-SURVEY",
        "coverageConfirmed": True,
        "scopeConfirmed": True,
        "exceptionsCleared": True,
        "dryerLouverReview": {
            "recordConfirmed": True,
            "recordRef": "PRIVATE-RECORD",
            "inventoryConfirmed": True,
            "portlandConfirmed": True,
            "determinationConfirmed": True,
            "clothesDryer": True,
            "louverAlternative": True,
            "appealOrAlternate": False,
            "exteriorFaceAligned": True,
            **changes,
        },
    }


class DryerLouver(unittest.TestCase):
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
        for row in packet["dryerLouverReviews"].values():
            del row["errorUm"]
        facts, _ = extract(MODEL, packet)
        self.assertTrue(facts)
        self.compare([(f, MISSING) for f in facts])

    expected = (MET,) * 6 + (FAIL,) * 6

    def test_local_scope(self):
        cases = [
            (fact("Placement", portlandConfirmed=False), OUT),
            (fact("Placement", portlandConfirmed=None), MISSING),
            (fact("Placement", determinationConfirmed=False), REVIEW),
            (fact("Placement", clothesDryer=False), OUT),
            (fact("Placement", appealOrAlternate=True), REVIEW),
            (fact("Placement", louverAlternative=False), OUT),
            (
                fact("Placement", exteriorFaceAligned=False, recessUm=reading(200000)),
                FAIL,
            ),
            (fact("Damper", backdraftDamper=True), MET),
            (fact("Damper"), MISSING),
            (fact("Separation", adjacentVents=False), OUT),
            (
                fact("Separation", adjacentVents=True, separationContinuous=True),
                MISSING,
            ),
            (
                fact("Cleaning", cleaningAccessible=True, cleanoutLocationShown=True),
                MISSING,
            ),
            (fact("Screening", otherScreening=True), FAIL),
        ]
        for depth, error, status in [
            (152399, 0, FAIL),
            (152400, 0, MET),
            (457200, 0, MET),
            (457201, 0, FAIL),
            (152400, 1, REVIEW),
            (457200, 1, REVIEW),
        ]:
            cases.append((fact("Placement", recessUm=reading(depth, error)), status))
        for gap, angle, error, status in [
            (38100, 45000, 0, MET),
            (38099, 45000, 0, FAIL),
            (38100, 45001, 0, FAIL),
            (38100, 45000, 1, REVIEW),
            (40000, 90001, 0, MISSING),
        ]:
            cases.append(
                (
                    fact(
                        "Fins",
                        finSpacingUm=reading(gap, error),
                        finAngleMilliDeg=reading(angle, error),
                    ),
                    status,
                )
            )
        self.compare(cases)

    @unittest.skipUnless(
        importlib.util.find_spec("ifcopenshell"), "optional IFC dependency"
    )
    def test_recess_datums(self):
        packet = json.loads(MODEL.with_suffix(".json").read_text())
        facts, _ = extract(MODEL, packet)
        self.assertEqual(facts[0]["dryerLouverReview"]["recessUm"], reading(200000, 21))
        rows = packet["dryerLouverReviews"]
        key = min(rows)
        base = rows[key]
        for patch in (
            {"datumsConfirmed": False},
            {"ductEnd": rows[max(rows)]["ductEnd"]},
            {"recessUm": 1},
            {"errorUm": True},
        ):
            rows[key] = {**base, **patch}
            facts, _ = extract(MODEL, packet)
            self.assertFalse(facts[0]["coverageConfirmed"])
            self.assertTrue(facts[6]["coverageConfirmed"])

    def test_source_inventory(self):
        rows = query(
            {
                "action": "buildingInventory",
                "discipline": "mechanical",
                "prefix": "BOD 19-08",
            }
        )["locators"]
        self.assertEqual([r["scope"] for r in rows], ["partial"] * 6 + ["review"])
        self.assertEqual(
            {r["sha256"] for r in rows},
            {"619e224942dfb0da9154814f6bd7b3213bcade0ac1c5299f94dda7bef72067d0"},
        )
