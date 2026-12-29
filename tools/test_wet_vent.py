"""2026 OPSC horizontal wet vents. Connection order is independent of inlet choice."""

import importlib.util
import json
import unittest
from pathlib import Path

from building_ifc import extract
from law import query

MODEL = Path(__file__).parent / "fixtures/building/wet-vent.ifc"
MET, FAIL, MISSING, REVIEW, OUT = (
    "conditionMet",
    "conditionFailed",
    "missingEvidence",
    "requiresReview",
    "inapplicable",
)


class Order(unittest.TestCase):
    def test_route(self):
        facts, expected = [], []
        for inlet in ("run", "branch"):
            base = {
                "inlet": inlet,
                "recordRef": "PRIVATE-CLOSET",
                "recordConfirmed": True,
                "inventoryConfirmed": True,
                "fitting": "wye",
                "horizontalWetVent": True,
                "boundaryConfirmed": True,
                "fixtureConnectionsConfirmed": True,
                "downstreamConnections": 0,
            }
            for change, status in [
                ({}, MET),
                ({"fitting": "combination"}, MET),
                ({"fitting": "PRIVATE"}, REVIEW),
                ({"inlet": "PRIVATE"}, REVIEW),
                ({"horizontalWetVent": False}, OUT),
                ({"fixtureConnectionsConfirmed": None}, MISSING),
                ({"boundaryConfirmed": False}, MISSING),
                ({"downstreamConnections": None}, MISSING),
                ({"downstreamConnections": 1}, FAIL),
            ]:
                facts.append(
                    {
                        "rule": "wetVentLastConnection",
                        "edition": "2026 OPSC",
                        "scopeConfirmed": True,
                        "exceptionsCleared": True,
                        "coverageConfirmed": True,
                        "evidenceRef": "PRIVATE-INSPECTION",
                        "subject": "PRIVATE-TOILET",
                        "measured": 1,
                        "unit": "determination",
                        "wetVentReview": {**base, **change},
                    }
                )
                expected.append(status)
        for action in ("buildingReport", "buildingNotice"):
            rows = query({"action": action, "facts": facts})["findings"]
            self.assertEqual([r["status"] for r in rows], expected)
            self.assertNotIn("PRIVATE", json.dumps(rows))
            self.assertIn("908.2.4", rows[0]["citation"])

    @unittest.skipUnless(
        importlib.util.find_spec("ifcopenshell"), "optional IFC dependency"
    )
    def test_flow_graph(self):
        manifest = json.loads(MODEL.with_suffix(".json").read_text())
        facts, details = extract(MODEL, manifest)
        first = next(iter(details["wetVentReviews"].values()))
        self.assertIn("RecordRef", first["steps"])
        self.assertTrue(first["drainage"]["steps"])
        self.assertEqual(
            [f["wetVentReview"].get("downstreamConnections") for f in facts], [0, 0, 1]
        )
        guid, entry = list(manifest["wetVentReviews"].items())[-1]
        entry["junctions"].pop()
        damaged, trace = extract(MODEL, manifest)
        self.assertIn("problem", trace["wetVentReviews"][guid])
        rows = query({"action": "buildingReport", "facts": facts + damaged})["findings"]
        self.assertEqual(
            [r["status"] for r in rows], [MET, MET, FAIL, MET, MET, MISSING]
        )
        self.assertNotIn(guid, json.dumps(rows))
        self.assertNotIn("PRIVATE", json.dumps(rows))
