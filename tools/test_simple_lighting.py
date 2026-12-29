"""Interior worksheet density with independent floor and power intervals."""

import importlib.util
import json
import unittest
from pathlib import Path

from building_ifc import extract, review
from law import query

MET, FAIL = "conditionMet", "conditionFailed"
MISSING, REVIEW = "missingEvidence", "requiresReview"
MODELS = Path(__file__).parent / "fixtures/building"


def reading(value, error=0):
    return {"value": value, "error": error}


def fact(**changes):
    return {
        "rule": "worksheetLightInterior",
        "edition": "2025 OEESC",
        "subject": "PRIVATE-BUILDING",
        "unit": "determination",
        "evidenceRef": "PRIVATE-SURVEY",
        "coverageConfirmed": True,
        "scopeConfirmed": True,
        "exceptionsCleared": True,
        "simpleLightingReview": {
            "recordConfirmed": True,
            "recordRef": "PRIVATE-RECORD",
            "inventoryConfirmed": True,
            "newBuilding": True,
            "methodConfirmed": True,
            "alternateOrException": False,
            "areaBasisConfirmed": True,
            "singleInteriorUseConfirmed": True,
            "noGarageOrExteriorConfirmed": True,
            "useClass": "office",
            "inputMilliW": reading(550000),
            "grossMilliFt2": reading(1000000),
            "fixtureCount": 2,
            **changes,
        },
    }


class Lighting(unittest.TestCase):
    def test_strict_limits(self):
        cases = [
            (fact(newBuilding=False), REVIEW),
            (fact(newBuilding=None), MISSING),
            (fact(inventoryConfirmed=False), MISSING),
            (fact(noGarageOrExteriorConfirmed=False), MISSING),
            (fact(areaBasisConfirmed=False), MISSING),
            (fact(fixtureCount=0), MISSING),
            (fact(inputMilliW=reading(0)), MISSING),
            (fact(singleInteriorUseConfirmed=False), MISSING),
            (fact(useClass="mixed"), REVIEW),
            (fact(grossMilliFt2=reading(24999999, 1)), REVIEW),
            (fact(alternateOrException=True), REVIEW),
        ]
        for use, threshold in [
            ("office", 560000),
            ("school", 630000),
            ("retail", 700000),
        ]:
            for delta, error, area_error, status in [
                (-1, 0, 0, MET),
                (0, 0, 0, FAIL),
                (1, 1, 0, FAIL),
                (0, 0, 1, REVIEW),
                (-1, 1, 0, REVIEW),
                (0, 1, 0, REVIEW),
            ]:
                cases.append(
                    (
                        fact(
                            useClass=use,
                            inputMilliW=reading(threshold + delta, error),
                            grossMilliFt2=reading(1000000, area_error),
                        ),
                        status,
                    )
                )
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
        for name, expected, wattage in [
            ("simple-lighting", MET, 550000),
            ("simple-lighting-over", FAIL, 570000),
        ]:
            path = MODELS / (name + ".ifc")
            packet = json.loads(path.with_suffix(".json").read_text())
            facts, _ = extract(path, packet)
            row = facts[0]["simpleLightingReview"]
            self.assertEqual(row["fixtureCount"], 2)
            self.assertEqual(row["grossMilliFt2"]["value"], 1000000)
            self.assertEqual(row["inputMilliW"]["value"], wattage)
            for mode in ("qualitative", "findings_only"):
                result = review(path, packet, **{mode: True})
                self.assertEqual([r["status"] for r in result["findings"]], [expected])
                self.assertNotIn("PRIVATE", json.dumps(result))
            next(iter(packet["simpleLightingReviews"].values()))["fixtures"].pop()
            incomplete = review(path, packet, qualitative=True)
            self.assertEqual([r["status"] for r in incomplete["findings"]], [MISSING])
