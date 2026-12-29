"""System associations and temperature zoning for 2026 ORSC."""

import importlib.util
import json
import unittest
from pathlib import Path

from building_ifc import extract
from law import query

MODEL = Path(__file__).parent / "fixtures" / "building" / "zone-control.ifc"
MET, FAIL = "conditionMet", "conditionFailed"
MISSING, REVIEW, OUT = "missingEvidence", "requiresReview", "inapplicable"


class ZoneControl(unittest.TestCase):
    def test_inputs(self):
        facts = []
        cases = [
            ({}, MET),
            ({"boundaryConfirmed": False}, MISSING),
            ({"inventoryConfirmed": False}, MISSING),
            ({"exceptionOrAlternate": True}, REVIEW),
            ({"prescriptive": False}, REVIEW),
            ({"heatMode": "absent"}, FAIL),
            ({"heatMode": "private-unsupported"}, MISSING),
            ({"heatMode": "automatic"}, MET),
            ({"coolMode": "both"}, MET),
            ({"coolRestricted": False}, FAIL),
            ({"heatRestricted": None}, MISSING),
            ({"heatAccessible": False}, FAIL),
            ({"coolAccessible": None}, MISSING),
            ({"heated": False, "heatMode": None}, MET),
            ({"heated": False}, REVIEW),
            ({"location": "garage", "cooled": False, "coolMode": None}, REVIEW),
            (
                {
                    "location": "basement",
                    "cooled": False,
                    "heated": False,
                    "coolMode": None,
                    "heatMode": None,
                },
                OUT,
            ),
        ]
        for changes, _ in cases:
            facts.append(
                {
                    "rule": "zoneControlInput",
                    "edition": "2026 ORSC",
                    "evidenceRef": "private-reference",
                    "subject": "private-floor",
                    "unit": "determination",
                    "coverageConfirmed": True,
                    "scopeConfirmed": True,
                    "exceptionsCleared": True,
                    "zoneControlReview": {
                        "recordRef": "private-record",
                        "recordConfirmed": True,
                        "inventoryConfirmed": True,
                        "boundaryConfirmed": True,
                        "prescriptive": True,
                        "exceptionOrAlternate": False,
                        "location": "ordinary",
                        "heated": True,
                        "cooled": True,
                        "heatMode": "manual",
                        "coolMode": "automatic",
                        "heatRestricted": True,
                        "coolRestricted": True,
                        "heatAccessible": True,
                        "coolAccessible": True,
                        **changes,
                    },
                }
            )
        for action in ("buildingReport", "buildingNotice"):
            rows = query({"action": action, "facts": facts})["findings"]
            self.assertEqual([r["status"] for r in rows], [s for _, s in cases])
            self.assertNotIn("private-", json.dumps(rows))

    @unittest.skipUnless(
        importlib.util.find_spec("ifcopenshell"), "optional IFC dependency"
    )
    def test_system_inventory(self):
        packet = json.loads(MODEL.with_suffix(".json").read_text())
        floor, space = packet["zoneControlReviews"]
        facts, trace = extract(MODEL, packet)
        self.assertEqual([f["subject"] for f in facts], [floor, space])
        for key in [floor, space]:
            self.assertEqual(
                trace["zoneControlReviews"][key]["systems"],
                packet["zoneControlReviews"][key]["systems"],
            )
        packet["zoneControlReviews"][floor]["systems"] = packet["zoneControlReviews"][
            space
        ]["systems"]
        changed, trace = extract(MODEL, packet)
        self.assertIn("problem", trace["zoneControlReviews"][floor])
        rows = query({"action": "buildingReport", "facts": facts + changed})["findings"]
        self.assertEqual([r["status"] for r in rows], [MET, FAIL, MISSING, FAIL])
