"""Direct and IFC regression cases for 2024 Oregon Elevator Specialty Code liftRoof."""

import importlib.util
import json
import unittest
from pathlib import Path

from building_ifc import extract, review
from law import query

MODEL = Path(__file__).parent / "fixtures/building/lift-roof.ifc"
MET, FAIL = "conditionMet", "conditionFailed"
MISSING, REVIEW, OUT = "missingEvidence", "requiresReview", "inapplicable"


def reading(value, error=0):
    return {"value": value, "error": error}


def fact(kind, **changes):
    return {
        "rule": "liftRoof" + kind,
        "edition": "2024 Oregon Elevator Specialty Code",
        "subject": "PRIVATE-SPACE",
        "unit": "determination",
        "evidenceRef": "PRIVATE-SURVEY",
        "coverageConfirmed": True,
        "scopeConfirmed": True,
        "exceptionsCleared": True,
        "liftRoofReview": {
            "recordConfirmed": True,
            "recordRef": "PRIVATE-RECORD",
            "inventoryConfirmed": True,
            "roofPassage": True,
            "unitBasis": "si",
            "appealOrAlternate": False,
            **changes,
        },
    }


class LiftRoof(unittest.TestCase):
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
        for row in packet["liftRoofReviews"].values():
            del row["widthErrorUm"]
        facts, _ = extract(MODEL, packet)
        self.assertTrue(facts)
        self.compare([(f, MISSING) for f in facts])

    expected = (MET,) * 4 + (FAIL,) * 4

    def test_slope_and_barrier(self):
        def width(**kw):
            fields = {
                "slopeMilliDegrees": reading(15000),
                "perimeterBarrier": True,
                "perimeterHeightUm": reading(1070000),
                "clearWidthUm": reading(600000),
            }
            fields.update(kw)
            return fact("Width", **fields)

        self.compare(
            [
                (width(), OUT),
                (width(slopeMilliDegrees=reading(0, 2)), OUT),
                (width(slopeMilliDegrees=reading(15001)), MET),
                (width(slopeMilliDegrees=reading(15000, 1)), REVIEW),
                (
                    width(
                        perimeterHeightUm=reading(1069999), clearWidthUm=reading(599999)
                    ),
                    FAIL,
                ),
                (width(perimeterHeightUm=reading(1069999, 1)), REVIEW),
                (width(perimeterBarrier=False, perimeterHeightUm=None), MET),
                (
                    width(
                        slopeMilliDegrees=reading(21000),
                        perimeterBarrier=None,
                        perimeterHeightUm=None,
                    ),
                    MET,
                ),
                (width(roofPassage=False), OUT),
                (width(appealOrAlternate=True), REVIEW),
                (width(inventoryConfirmed=False), MISSING),
            ]
        )

    def test_units_and_illumination(self):
        def gap(v, e=0):
            return fact(
                "Width",
                unitBasis="customary",
                perimeterBarrier=False,
                clearWidthUm=reading(v, e),
            )

        self.compare(
            [
                (gap(609600), MET),
                (gap(609599), FAIL),
                (gap(609599, 1), REVIEW),
                (fact("Illumination", adequatelyIlluminated=False), FAIL),
                (fact("Illumination", adequatelyIlluminated=True), MET),
                (fact("Illumination"), MISSING),
            ]
        )
