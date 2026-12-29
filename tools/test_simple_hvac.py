"""Direct and IFC regression cases for 2025 OEESC simpleHvac."""

import importlib.util
import json
import unittest
from pathlib import Path

from building_ifc import extract, review
from law import query

MODEL = Path(__file__).parent / "fixtures/building/simple-hvac.ifc"
MET, FAIL = "conditionMet", "conditionFailed"
MISSING, REVIEW, OUT = "missingEvidence", "requiresReview", "inapplicable"


def reading(value, error=0):
    return {"value": value, "error": error}


def fact(kind, **changes):
    return {
        "rule": "simpleSystem" + kind,
        "edition": "2025 OEESC",
        "subject": "PRIVATE-SPACE",
        "unit": "determination",
        "evidenceRef": "PRIVATE-SURVEY",
        "coverageConfirmed": True,
        "scopeConfirmed": True,
        "exceptionsCleared": True,
        "simpleHvacReview": {
            "recordConfirmed": True,
            "recordRef": "PRIVATE-RECORD",
            "inventoryConfirmed": True,
            "authorityConfirmed": True,
            **changes,
        },
    }


class SimpleHvac(unittest.TestCase):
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
        for row in packet["simpleHvacReviews"].values():
            del row["flowErrorMilliCfm"]
        facts, _ = extract(MODEL, packet)
        self.assertTrue(facts)
        self.compare([(f, MISSING) for f in facts])

    expected = (MISSING, MISSING) + (MET,) * 9 + (FAIL,) * 9

    def test_system_conditions(self):
        def check(kind, **changes):
            return fact(
                kind,
                **{"methodConfirmed": True, "alternateOrException": False, **changes}
            )

        def pump(value, exclusive, error=0):
            return check(
                "Outdoor",
                internalResistancePump=True,
                pumpControl="multistage",
                lastStageOnly=True,
                outdoorCutoffMilliF=reading(value, error),
                exclusiveCutoff=exclusive,
            )

        cases = [
            (check("Zone", zoneCount=0), MISSING),
            (check("Zone", zoneCount=1, methodConfirmed=False), MISSING),
            (check("Zone", zoneCount=1, alternateOrException=True), REVIEW),
            (check("Thermostat", manualChangeover=True), MET),
            (check("Thermostat", dualSetpoint=False), MISSING),
            (check("Humidity", humidityReheat=True, entirelyRecoveredOnSite=True), MET),
            (check("Humidity", humidityReheat=True, hotGasOnly=False), MISSING),
            (check("Balance", ducted=False), OUT),
            (check("Interlock", separateHeatCool=False), OUT),
            (check("Setback", intermittentNonresidential=False), OUT),
            (check("Supplemental", internalResistancePump=False), OUT),
            (check("Outdoor", internalResistancePump=True, pumpControl="digital"), OUT),
            (
                check(
                    "Outdoor",
                    internalResistancePump=True,
                    pumpControl="multistage",
                    lastStageOnly=False,
                ),
                FAIL,
            ),
            (pump(40000, True), MET),
            (pump(40000, False), FAIL),
            (pump(39999, False), MET),
            (pump(40000, False, 1), REVIEW),
            (pump(40000, True, 1), REVIEW),
        ]
        for d, e, status in [
            (0, 0, OUT),
            (0, 1, REVIEW),
            (1, 0, FAIL),
            (1, 1, REVIEW),
            (2, 1, FAIL),
        ]:
            cases.append(
                (
                    check(
                        "Setback",
                        intermittentNonresidential=True,
                        peakCapacityBtuH=reading(7000 + d, e),
                        offHoursVerified=False,
                    ),
                    status,
                )
            )
            cases.append(
                (
                    check(
                        "Optimum",
                        designMilliCfm=reading(10000000 + d, e),
                        optimumStart=False,
                    ),
                    status,
                )
            )
        self.compare(cases)
