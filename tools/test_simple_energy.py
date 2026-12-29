"""Direct and IFC regression cases for 2025 OEESC simpleEnergy."""

import importlib.util
import json
import unittest
from pathlib import Path

from building_ifc import extract, review
from law import query

MODEL = Path(__file__).parent / "fixtures/building/simple-energy.ifc"
MET, FAIL = "conditionMet", "conditionFailed"
MISSING, REVIEW, OUT = "missingEvidence", "requiresReview", "inapplicable"


def reading(value, error=0):
    return {"value": value, "error": error}


def fact(kind, **changes):
    return {
        "rule": "simple" + kind,
        "edition": "2025 OEESC",
        "subject": "PRIVATE-SPACE",
        "unit": "determination",
        "evidenceRef": "PRIVATE-SURVEY",
        "coverageConfirmed": True,
        "scopeConfirmed": True,
        "exceptionsCleared": True,
        "simpleEnergyReview": {
            "recordConfirmed": True,
            "recordRef": "PRIVATE-RECORD",
            "inventoryConfirmed": True,
            "authorityConfirmed": True,
            **changes,
        },
    }


class SimpleEnergy(unittest.TestCase):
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
        for row in packet["simpleEnergyReviews"].values():
            del row["areaErrorMilliFt2"]
        facts, _ = extract(MODEL, packet)
        self.assertTrue(facts)
        self.compare([(f, MISSING) for f in facts])

    expected = (
        (MET,) * 5
        + (FAIL, FAIL, REVIEW, REVIEW, REVIEW, MET, MET, FAIL, FAIL, FAIL)
        + (MET, MET, FAIL, FAIL) * 2
    )

    def test_boundaries(self):
        def item(kind, **changes):
            method = (
                "hvac"
                if kind.startswith("Hvac")
                else "lighting" if kind.startswith("Lighting") else "envelope"
            )
            data = {
                "method": method,
                "checklistConfirmed": True,
                "projectConfirmed": True,
                "alternateOrException": False,
                "tradeOff": False,
                "stories": 2,
                "grossMilliFt2": reading(24999999),
                "areaBasisConfirmed": True,
                "useClass": "office",
                "floorMilliFt2": reading(1000000),
                "useMilliFt2": reading(800000),
                "wallMm2": reading(1000000),
                "verticalMm2": reading(400000),
            }
            return fact(kind, **{**data, **changes})

        cases = [
            (item("EnvelopeWindow"), MET),
            (item("EnvelopeWindow", verticalMm2=reading(400001)), FAIL),
            (item("EnvelopeWindow", wallMm2=reading(1000000, 1)), REVIEW),
            (item("EnvelopeWindow", stories=3), REVIEW),
            (item("EnvelopeWindow", tradeOff=True), OUT),
            (item("EnvelopeSky", roofMm2=reading(0), skylightMm2=reading(0)), REVIEW),
            (item("EnvelopeCurb", curbsPresent=False), OUT),
            (item("LightingUse", stories=4), MET),
            (item("LightingUse", useMilliFt2=reading(799999)), FAIL),
            (item("LightingUse", useMilliFt2=reading(800000, 1)), REVIEW),
            (item("LightingUse", useClass="mixed"), REVIEW),
            (item("LightingUse", useMilliFt2=reading(1000001)), REVIEW),
            (item("HvacStories", stories=3), FAIL),
            (item("HvacStories", stories=0), MISSING),
            (item("HvacGross", checklistConfirmed=False), MISSING),
        ]
        for kind in ("HvacGross", "EnvelopeGross", "LightingGross"):
            for d, e, status in [
                (-1, 0, MET),
                (-1, 1, REVIEW),
                (0, 0, FAIL),
                (0, 1, REVIEW),
                (1, 1, FAIL),
            ]:
                cases.append(
                    (item(kind, grossMilliFt2=reading(25000000 + d, e)), status)
                )
        self.compare(cases)
