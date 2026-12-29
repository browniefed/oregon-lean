"""Verify lot coverage interval decisions and independent IFC inventories."""

import importlib.util
import json
import unittest
from pathlib import Path

from building_ifc import extract, review
from law import query

MODEL = Path(__file__).parent / "fixtures/building/park-lot.ifc"
MISSING, REVIEW, OUT = "missingEvidence", "requiresReview", "inapplicable"
MET, FAIL = "conditionMet", "conditionFailed"


def fact(value=750, error=0, **changes):
    return {
        "rule": "parkLotCoverage",
        "edition": "2002 OMD&P",
        "subject": "PRIVATE-SITE",
        "scopeConfirmed": True,
        "coverageConfirmed": True,
        "exceptionsCleared": True,
        "evidenceRef": "PRIVATE-PARK",
        "unit": "determination",
        "parkLotReview": {
            "recordRef": "PRIVATE-LOT",
            "recordConfirmed": True,
            "inventoryConfirmed": True,
            "parkScope": True,
            "newWork": True,
            "amendmentsConfirmed": True,
            "areaBasisConfirmed": True,
            "alternateOrException": False,
            "lotMm2": {"value": 1000, "error": 0},
            "occupiedMm2": {"value": value, "error": error},
            **changes,
        },
    }


class Coverage(unittest.TestCase):
    def test_decisions(self):
        cases = [
            (fact(), MET),
            (fact(751), FAIL),
            (fact(750, 1), REVIEW),
            (fact(749, 1), MET),
            (fact(752, 1), FAIL),
            (fact(1001), REVIEW),
            (fact(lotMm2={"value": 1000, "error": 1}), REVIEW),
            (fact(parkScope=False), OUT),
            (fact(amendmentsConfirmed=False), REVIEW),
            (fact(areaBasisConfirmed=False), MISSING),
            (fact(inventoryConfirmed=False), MISSING),
            (fact(occupiedMm2=None), MISSING),
        ]
        for action in ("buildingNotice", "buildingReport"):
            rows = query({"action": action, "facts": [f for f, _ in cases]})["findings"]
            self.assertEqual([r["status"] for r in rows], [s for _, s in cases])
            self.assertNotIn("PRIVATE", json.dumps(rows))
            self.assertTrue(
                all(
                    "10-3.5" in r["citation"] and r["source"].endswith("#page=286")
                    for r in rows
                )
            )

    @unittest.skipUnless(
        importlib.util.find_spec("ifcopenshell"), "optional IFC dependency"
    )
    def test_model(self):
        packet = json.loads(MODEL.with_suffix(".json").read_text())
        facts, _ = extract(MODEL, packet)
        # Dwelling and accessory areas sum to 162 m² with 18 m² of overlap.
        self.assertEqual(facts[0]["parkLotReview"]["occupiedMm2"]["value"], 144000000)
        for mode in ("qualitative", "findings_only"):
            result = review(MODEL, packet, **{mode: True})
            self.assertNotIn("PRIVATE", json.dumps(result))
            self.assertEqual(
                [r["status"] for r in result["findings"]], [MET, FAIL, REVIEW]
            )
        first, second, third = packet["parkLotReviews"].values()
        first["accessoryFootprints"] = []
        second["lotBoundary"] = third["lotBoundary"]
        third["lotAndFootprintsConfirmed"] = False
        facts, _ = extract(MODEL, packet)
        rows = query({"action": "buildingReport", "facts": facts})["findings"]
        self.assertEqual([r["status"] for r in rows], [MISSING] * 3)
