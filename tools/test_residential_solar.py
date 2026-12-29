"""Exercise the ORSC solar thermal decisions from records and IFC assignments."""

import importlib.util
import json
import unittest

from building_ifc import extract
from law import query
from test_electrical_paths import FAIL, FIXTURES, MET, MISSING, OUT, REVIEW, fact
from test_residential_exhaust import reading


def solar(suffix="Pressure", **changes):
    base = {
        "nonpotableThermal": True,
        "fluidBearing": True,
        "otherException": False,
        "ratingPa": reading(400000),
        "settingPa": reading(400000),
    }
    return dict(fact("solarLoop", suffix, **{**base, **changes}), edition="2023 ORSC")


class Solar(unittest.TestCase):
    def test_boundary_and_evidence(self):
        cases = [
            (solar(), MET),
            (solar(ratingPa=reading(400010, 5), settingPa=reading(400000, 5)), MET),
            (solar(ratingPa=reading(399989, 5), settingPa=reading(400000, 5)), FAIL),
            (solar(ratingPa=reading(399990, 5), settingPa=reading(400000, 5)), REVIEW),
            (solar(settingPa=reading(400000, 1)), REVIEW),
            (solar(settingPa=reading(0)), MISSING),
            (solar(ratingPa=None), MISSING),
            (solar(nonpotableThermal=False), OUT),
            (solar(fluidBearing=False), OUT),
            (solar(otherException=True), REVIEW),
            (dict(solar(), edition="2026 ORSC"), REVIEW),
            (solar("IndirectValve", indirect=False), OUT),
            (solar("IndirectValve", indirect=True), MISSING),
            (solar("Relief"), MISSING),
            (solar("Isolation", reliefProtected=True), MISSING),
            (solar("Winter", freezeProtected=True), MISSING),
            (solar("Winter", winterDesignVerified=True, freezeProtected=False), FAIL),
            (solar("FreezeStandard", freezeProtected=True), MISSING),
            (solar("DrainBack", drainBack=True), MISSING),
            (solar("FreezeValve", freezeValve=False), OUT),
        ]
        for action in ("buildingReport", "buildingNotice"):
            rows = query({"action": action, "facts": [f for f, _ in cases]})["findings"]
            self.assertEqual(len(rows), len(cases))
            self.assertNotIn("PRIVATE", json.dumps(rows))
            for row, (request, expected) in zip(rows, cases):
                self.assertEqual(row["status"], expected, request)
                if expected == FAIL:
                    self.assertTrue(row["why"] and row["nextStep"])
                if action == "buildingNotice":
                    self.assertTrue({"ratingPa", "settingPa"}.isdisjoint(row))
            if action == "buildingReport":
                self.assertEqual(rows[1]["ratingPa"], reading(400010, 5))
                self.assertEqual(rows[1]["settingPa"], reading(400000, 5))

    @unittest.skipUnless(importlib.util.find_spec("ifcopenshell"), "optional IFC")
    def test_model(self):
        path = FIXTURES / "solar-loop.ifc"
        manifest = json.loads(path.with_suffix(".json").read_text())
        entries = manifest["solarLoopReviews"]
        facts, _ = extract(path, manifest)
        self.assertEqual(len(facts), 40)
        self.assertTrue(all(f["coverageConfirmed"] for f in facts))
        first, second = list(entries)[:2]
        entries[first]["valve"] = entries[second]["valve"]
        changed, _ = extract(path, manifest)
        invalid = [f for f in changed if f["subject"] == first]
        self.assertEqual(len(invalid), 8)
        self.assertTrue(
            all(f["coverageConfirmed"] == (f["subject"] != first) for f in changed)
        )
        rows = query({"action": "buildingReport", "facts": facts + invalid})["findings"]
        self.assertNotIn(first, json.dumps(rows))
        self.assertNotIn("PRIVATE", json.dumps(rows))
        self.assertTrue(all(r["status"] == MISSING for r in rows[40:]))
        for rule in {f["rule"] for f in facts}:
            statuses = {r["status"] for r in rows[:40] if r["rule"] == rule}
            self.assertTrue({MET, FAIL} <= statuses, rule)
            if rule == "solarLoopPressure":
                self.assertIn(REVIEW, statuses)
