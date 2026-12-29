"""Direct and IFC regression cases for 2023 ORSC smartStat."""

import importlib.util
import json
import unittest
from pathlib import Path

from building_ifc import extract, review
from law import query

MODEL = Path(__file__).parent / "fixtures/building/smart-stat.ifc"
MET, FAIL = "conditionMet", "conditionFailed"
MISSING, REVIEW, OUT = "missingEvidence", "requiresReview", "inapplicable"


def reading(value, error=0):
    return {"value": value, "error": error}


def fact(kind, **changes):
    return {
        "rule": "thermostat23" + kind,
        "edition": "2023 ORSC",
        "subject": "PRIVATE-SPACE",
        "unit": "determination",
        "evidenceRef": "PRIVATE-SURVEY",
        "coverageConfirmed": True,
        "scopeConfirmed": True,
        "exceptionsCleared": True,
        "smartStatReview": {
            "recordConfirmed": True,
            "recordRef": "PRIVATE-RECORD",
            "inventoryConfirmed": True,
            "newConstruction": True,
            "provisionConfirmed": True,
            "appealOrAlternate": False,
            "siBasisConfirmed": True,
            "individualUnit": True,
            "mode": "heating",
            "energyStarCriteria": False,
            "samChosen": False,
            **changes,
        },
    }


class SmartStat(unittest.TestCase):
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
        for row in packet["smartStatReviews"].values():
            del row["errorW"]
        facts, _ = extract(MODEL, packet)
        self.assertTrue(facts)
        self.compare([(f, MISSING) for f in facts])

    # The independent applianceDepth survey is absent on each unit.
    expected = (MISSING,) * 5 + (MET, FAIL, MET, OUT, REVIEW)

    def test_limits(self):
        def control(**kw):
            return fact("Smart", **kw)

        self.compare(
            [
                (control(heatingW=reading(2000)), OUT),
                (control(heatingW=reading(2001)), FAIL),
                (control(heatingW=reading(2001, 1)), REVIEW),
                (control(mode="cooling", coolingW=reading(5299)), OUT),
                (control(mode="cooling", coolingW=reading(5300)), FAIL),
                (control(mode="cooling", coolingW=reading(5300, 1)), REVIEW),
                (
                    control(
                        mode="both", heatingW=reading(5000), coolingW=reading(4500)
                    ),
                    OUT,
                ),
                (control(mode="both", heatingW=reading(2001)), MISSING),
                (control(heatingW=reading(3000), siBasisConfirmed=False), REVIEW),
                (control(heatingW=reading(3000), newConstruction=False), OUT),
                (control(heatingW=reading(3000), provisionConfirmed=False), REVIEW),
                (dict(control(heatingW=reading(3000)), edition="2026 ORSC"), REVIEW),
            ]
        )

    def test_either_control_route(self):
        def alternative(**kw):
            facts = {
                "individualUnit": False,
                "samChosen": True,
                "samConfirmed": True,
                "variableSpeedCompressor": True,
                "instructionsRequireProgrammable": True,
                "officialApproval": True,
                "manufacturerProgrammableInstalled": True,
            }
            facts.update(kw)
            return fact("Smart", **facts)

        self.compare(
            [
                (alternative(), MET),
                (alternative(officialApproval=False), FAIL),
                (alternative(officialApproval=None), MISSING),
                (
                    alternative(
                        officialApproval=False,
                        energyStarCriteria=True,
                        approvedEquivalent=True,
                    ),
                    MET,
                ),
                (alternative(samConfirmed=False), REVIEW),
                (alternative(manufacturerProgrammableInstalled=False), FAIL),
                (alternative(instructionsRequireProgrammable=False), FAIL),
                (alternative(inventoryConfirmed=False), MISSING),
            ]
        )
