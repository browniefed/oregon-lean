"""ORS 447 scope triggers are distinct from a documented elevator deficiency."""

import importlib.util
import json
import unittest
from pathlib import Path

from building_ifc import extract
from law import query

MODEL = Path(__file__).parent / "fixtures/building/access-scope.ifc"
MET, FAIL, MISSING, REVIEW, OUT = (
    "conditionMet",
    "conditionFailed",
    "missingEvidence",
    "requiresReview",
    "inapplicable",
)


class Scope(unittest.TestCase):
    def test_statute_links(self):
        inventory = query({"action": "buildingInventory", "prefix": "ORS 447.2"})
        links = {r["identifier"]: r.get("rules", []) for r in inventory["locators"]}
        self.assertEqual(links["ORS 447.210"], ["accessAffected"])
        self.assertEqual(
            set(links["ORS 447.247"]),
            {"accessElevatorRequired", "accessElevatorProvided"},
        )
        self.assertIn("parkingWidth", links["ORS 447.233"])

    def test_elevator_evidence(self):
        base = {
            "subject": "PRIVATE-SITE",
            "evidenceRef": "PRIVATE-PLAN",
            "edition": "2025 ORS",
            "unit": "determination",
            "scopeConfirmed": True,
            "exceptionsCleared": True,
            "coverageConfirmed": True,
            "measured": 1,
        }
        record = {
            "recordRef": "PRIVATE-RECORD",
            "recordConfirmed": True,
            "inventoryConfirmed": True,
            "multipleLevels": True,
            "useClass": "privateEntity",
            "titleIII": True,
            "groundAreaMm2": {"value": 278709121, "error": 0},
            "heightBasisConfirmed": True,
            "interiorHeightUm": {"value": 6096000, "error": 0},
            "elevatorProvided": False,
            "elevatorException": False,
        }
        facts, statuses = [], []
        for changes, expected in [
            ({}, [OUT, MET, FAIL]),
            ({"elevatorException": True}, [OUT, REVIEW, REVIEW]),
            ({"elevatorException": None}, [OUT, MISSING, MISSING]),
            ({"elevatorProvided": None}, [OUT, MET, MISSING]),
            ({"groundAreaMm2": {"value": 278709120, "error": 0}}, [OUT, OUT, OUT]),
            (
                {"groundAreaMm2": {"value": 278709120, "error": 1}},
                [OUT, REVIEW, REVIEW],
            ),
            ({"useClass": "PRIVATE"}, [REVIEW] * 3),
            ({"inventoryConfirmed": False}, [MISSING] * 3),
        ]:
            for name in ("Affected", "ElevatorRequired", "ElevatorProvided"):
                facts.append(
                    {
                        **base,
                        "rule": "access" + name,
                        "accessScopeReview": {**record, **changes},
                    }
                )
            statuses.extend(expected)
        for action in ("buildingReport", "buildingNotice"):
            rows = query({"action": action, "facts": facts})["findings"]
            self.assertNotIn("PRIVATE", json.dumps(rows))
            self.assertEqual([r["status"] for r in rows], statuses)
            self.assertIn("447.247", rows[2]["citation"])

    @unittest.skipUnless(
        importlib.util.find_spec("ifcopenshell"), "optional IFC dependency"
    )
    def test_reviewed_buildings(self):
        manifest = json.loads(MODEL.with_suffix(".json").read_text())
        facts, _ = extract(MODEL, manifest)
        rows = query({"action": "buildingReport", "facts": facts})["findings"]
        self.assertEqual(
            [r["status"] for r in rows],
            [MET] * 5 + [FAIL] + [OUT] * 3 + [REVIEW] * 3 + [OUT, MET, MET],
        )
        self.assertNotIn("PRIVATE", json.dumps(rows))
        guid, entry = next(iter(manifest["accessScopeReviews"].items()))
        entry["elevators"] = ["PRIVATE-WRONG"]
        facts, trace = extract(MODEL, manifest)
        self.assertIn("elevatorProblem", trace["accessScopeReviews"][guid])
        rows = query({"action": "buildingReport", "facts": facts[:3]})["findings"]
        self.assertEqual([r["status"] for r in rows], [MET, MET, MISSING])
        self.assertNotIn("PRIVATE", json.dumps(rows))
