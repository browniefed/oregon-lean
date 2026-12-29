"""Park lighting operation and photometry under OMD&P 10-3.4."""

import importlib.util
import json
import unittest
from pathlib import Path

from building_ifc import extract, review
from law import query

MODEL = Path(__file__).parent / "fixtures/building/park-lighting.ifc"
MISSING, REVIEW, OUT = "missingEvidence", "requiresReview", "inapplicable"
MET, FAIL = "conditionMet", "conditionFailed"


def fact(k, avg=4000, low=1000, error=0, **details):
    return {
        "rule": "parkLight" + k,
        "edition": "2002 OMD&P",
        "subject": "PRIVATE-ZONE",
        "scopeConfirmed": True,
        "coverageConfirmed": True,
        "exceptionsCleared": True,
        "evidenceRef": "PRIVATE-PARK",
        "unit": "determination",
        "parkLightingReview": {
            "recordRef": "PRIVATE-CONTROL",
            "recordConfirmed": True,
            "inventoryConfirmed": True,
            "parkScope": True,
            "newWork": True,
            "amendmentsConfirmed": True,
            "area": "street",
            "alternateOrException": False,
            "maintainedSurvey": True,
            "averageMlx": {"value": avg, "error": error},
            "minimumMlx": {"value": low, "error": error},
            **details,
        },
    }


class Lighting(unittest.TestCase):
    def test_screen(self):
        cases = [
            (fact("Average"), MET),
            (fact("Average", 3999), FAIL),
            (fact("Average", 4000, error=1), REVIEW),
            (fact("Average", 6000, area="connector"), MET),
            (fact("Average", 5999, area="connector"), FAIL),
            (fact("Average", area="PRIVATE"), REVIEW),
            (fact("Average", maintainedSurvey=False), MISSING),
            (fact("Average", amendmentsConfirmed=False), REVIEW),
            (fact("Uniformity", 6000), MET),
            (fact("Uniformity", 6001), FAIL),
            (fact("Uniformity", 6000, error=1), REVIEW),
            (fact("Uniformity", 6000, 1500, area="connector"), MET),
            (fact("Uniformity", 6000, 1499, area="connector"), FAIL),
            (fact("Uniformity", 4000, 0), FAIL),
            (fact("Uniformity", 0, 0), REVIEW),
            (fact("Uniformity", 1000, 1200), REVIEW),
            (fact("Automatic", photocell=True, dawnOff=True), MISSING),
            (fact("Automatic", photocell=True, dawnOff=True, duskOn=False), FAIL),
            (fact("Resident", residentControl=True), FAIL),
            (fact("Maintenance", manualOverride=False), OUT),
            (
                fact(
                    "Maintenance",
                    manualOverride=True,
                    maintenanceOnly=True,
                    authorizedOperatorsOnly=False,
                ),
                FAIL,
            ),
        ]
        for action in ("buildingNotice", "buildingReport"):
            rows = query({"action": action, "facts": [f for f, _ in cases]})["findings"]
            self.assertEqual([r["status"] for r in rows], [s for _, s in cases])
            self.assertTrue(all(r["source"].endswith("#page=286") for r in rows))
            self.assertNotIn("PRIVATE", json.dumps(rows))

    @unittest.skipUnless(
        importlib.util.find_spec("ifcopenshell"), "optional IFC dependency"
    )
    def test_lighting(self):
        packet = json.loads(MODEL.with_suffix(".json").read_text())
        expected = [MET] * 5 + [FAIL] * 5 + [MET] * 5 + [REVIEW] + [MET] * 4
        for mode in ("qualitative", "findings_only"):
            result = review(MODEL, packet, **{mode: True})
            self.assertNotIn("PRIVATE", json.dumps(result))
            self.assertEqual([r["status"] for r in result["findings"]], expected)
        first = next(iter(packet["parkLightingReviews"].values()))
        first["lightingErrorMlx"] = False
        facts, _ = extract(MODEL, packet)
        rows = query({"action": "buildingReport", "facts": facts})["findings"]
        self.assertEqual([r["status"] for r in rows], [MISSING, MISSING] + expected[2:])
