"""Statutory play area tests separate private occupancy from lot counts."""

import importlib.util
import json
import unittest
from pathlib import Path

from building_ifc import extract, review
from law import query

MODEL = Path(__file__).parent / "fixtures/building/park-play.ifc"
MISSING, REVIEW, OUT = "missingEvidence", "requiresReview", "inapplicable"
MET, FAIL = "conditionMet", "conditionFailed"
FLOOR = 232257600


def fact(kind, **changes):
    return {
        "rule": "parkPlay" + kind,
        "edition": "2025 ORS",
        "subject": "PRIVATE-PARK",
        "evidenceRef": "PRIVATE-RECORD",
        "scopeConfirmed": True,
        "coverageConfirmed": True,
        "exceptionsCleared": True,
        "unit": "determination",
        "parkPlayReview": {
            "recordRef": "PRIVATE-COUNT",
            "recordConfirmed": True,
            "inventoryConfirmed": True,
            "parkScope": True,
            "exempt": False,
            "alternateOrException": False,
            "historyConfirmed": True,
            "accommodatesUnder14": True,
            "separateArea": True,
            "exclusiveUse": True,
            "countConfirmed": True,
            "occupiedDwellings": 25,
            "smallestMm2": {"value": FLOOR, "error": 0},
            "totalMm2": {"value": FLOOR, "error": 0},
            **changes,
        },
    }


class Play(unittest.TestCase):
    def test_decisions(self):
        cases = [
            (fact("Dedicated", historyConfirmed=False), REVIEW),
            (fact("Dedicated", alternateOrException=True, exempt=True), REVIEW),
            (fact("Dedicated", accommodatesUnder14=None), MISSING),
            (fact("Dedicated", accommodatesUnder14=False), OUT),
            (fact("Dedicated", exempt=True), OUT),
            (fact("Dedicated", separateArea=False), FAIL),
            (fact("Dedicated", exclusiveUse=None), MISSING),
            (fact("Smallest", separateArea=False), REVIEW),
            (fact("Smallest", occupiedDwellings=None), MET),
            (fact("Aggregate", occupiedDwellings=None), MISSING),
            (fact("Aggregate", occupiedDwellings=0), REVIEW),
            (fact("Aggregate", occupiedDwellings=26), FAIL),
            (
                fact("Aggregate", occupiedDwellings=123456, countConfirmed=False),
                MISSING,
            ),
            (fact("Aggregate", occupiedDwellings=25), MET),
            (fact("Aggregate", occupiedDwellings=1, exclusiveUse=False), REVIEW),
        ]
        # Extra space elsewhere cannot cure an undersized separate area.
        pair = {
            "smallestMm2": {"value": FLOOR - 1, "error": 0},
            "totalMm2": {"value": 2 * FLOOR, "error": 0},
            "occupiedDwellings": 50,
        }
        cases.extend(
            [(fact("Smallest", **pair), FAIL), (fact("Aggregate", **pair), MET)]
        )
        for delta, error, expected in [
            (-1, 0, FAIL),
            (-1, 1, REVIEW),
            (0, 0, MET),
            (0, 1, REVIEW),
            (1, 1, MET),
        ]:
            cases.append(
                (
                    fact(
                        "Smallest",
                        smallestMm2={"value": FLOOR + delta, "error": error},
                        totalMm2={"value": 2 * FLOOR, "error": error},
                    ),
                    expected,
                )
            )
            cases.append(
                (
                    fact(
                        "Aggregate",
                        occupiedDwellings=50,
                        totalMm2={"value": 2 * FLOOR + delta, "error": error},
                    ),
                    expected,
                )
            )
        for action in ("buildingReport", "buildingNotice"):
            result = query({"action": action, "facts": [f for f, _ in cases]})
            self.assertEqual(
                [r["status"] for r in result["findings"]], [s for _, s in cases]
            )
            for token in (
                "PRIVATE",
                "occupiedDwellings",
                "123456",
                "accommodatesUnder14",
            ):
                self.assertNotIn(token, json.dumps(result))

    def test_statute(self):
        result = query(
            {
                "action": "buildingInventory",
                "discipline": "manufactured",
                "prefix": "ORS 446.095",
            }
        )
        self.assertEqual(
            set(result["locators"][0]["rules"]),
            {
                "parkPlayDedicated",
                "parkPlaySmallest",
                "parkPlayAggregate",
                "parkExtentStreetWidth",
                "parkExtentSurface",
                "parkExtentTraffic",
            },
        )

    @unittest.skipUnless(
        importlib.util.find_spec("ifcopenshell"), "optional IFC dependency"
    )
    def test_model(self):
        packet = json.loads(MODEL.with_suffix(".json").read_text())
        expected = [MET] * 4 + [FAIL, FAIL, FAIL, REVIEW, REVIEW, MET, REVIEW, REVIEW]
        for mode in ("qualitative", "findings_only"):
            result = review(MODEL, packet, **{mode: True})
            self.assertEqual([row["status"] for row in result["findings"]], expected)
            self.assertNotIn("PRIVATE", json.dumps(result))
            self.assertNotIn("occupiedDwellings", json.dumps(result))
        a, b, c, d = packet["parkPlayReviews"].values()
        a["playAreas"].pop()
        b["playAreas"][0] = a["playAreas"][0]
        c["totalMm2"] = 9
        d["playAreasConfirmed"] = False
        facts, _ = extract(MODEL, packet)
        rows = query({"action": "buildingReport", "facts": facts})["findings"]
        self.assertEqual([r["status"] for r in rows], [MISSING] * 12)
