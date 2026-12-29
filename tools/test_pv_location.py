"""PV system siting, service gaps and the valley boundary."""

import importlib.util
import json
import unittest

from building_ifc import extract
from law import query
from test_electrical_paths import FAIL, FIXTURES, MET, MISSING, OUT, REVIEW, fact
from test_residential_exhaust import reading


def location(check="Equipment", **changes):
    fields = {
        "rooftopPv": True,
        "otherException": False,
        "basis": "US",
        "hasEquipment": True,
        "planDistanceVerified": True,
        "valleyPresent": True,
        "supportsOrPenetrations": True,
        "valleyExtension": True,
        "extensionLimitVerified": True,
    }
    return dict(fact("pvLocation", check, **{**fields, **changes}), edition="2023 ORSC")


class Location(unittest.TestCase):
    def test_limits(self):
        cases = [
            (location(), MISSING),
            (location(clearanceUm=reading(762000)), MET),
            (location(clearanceUm=reading(761999)), FAIL),
            (location(clearanceUm=reading(762000, 1)), REVIEW),
            (location(clearanceUm=reading(762001, 1)), MET),
            (
                location(clearanceUm=reading(762001), planDistanceVerified=False),
                MISSING,
            ),
            (location(hasEquipment=False), OUT),
            (location(hasEquipment=False, clearanceUm=reading(0)), REVIEW),
            (location("Flood", floodHazard=False), OUT),
            (location("Flood", floodHazard=True), MISSING),
            (location("Zoning", rooftopPv=False), OUT),
            (location("Escape", otherException=True), REVIEW),
            (location("ValleyHeight", valleyPresent=False), REVIEW),
            (location("ValleyHeight", valleyExtension=False), OUT),
            (
                location(
                    "ValleyHeight",
                    extensionLimitVerified=False,
                    verticalGapUm=reading(90000),
                ),
                MISSING,
            ),
            (dict(location("Light", lightPreserved=True), edition="2026 ORSC"), REVIEW),
        ]
        for basis, side, height in [("US", 304800, 76200), ("SI", 305000, 76000)]:
            for delta, error, status in [
                (1, 0, MET),
                (0, 0, REVIEW),
                (-1, 0, FAIL),
                (1, 1, REVIEW),
            ]:
                cases.append(
                    (
                        location(
                            "ValleySupports",
                            basis=basis,
                            nearestSupportUm=reading(side + delta, error),
                        ),
                        status,
                    )
                )
            for delta, error, status in [(0, 0, MET), (-1, 0, FAIL), (0, 1, REVIEW)]:
                cases.append(
                    (
                        location(
                            "ValleyHeight",
                            basis=basis,
                            verticalGapUm=reading(height + delta, error),
                        ),
                        status,
                    )
                )
        for action in ("buildingReport", "buildingNotice"):
            rows = query({"action": action, "facts": [r for r, _ in cases]})["findings"]
            self.assertEqual(len(rows), len(cases))
            self.assertNotIn("PRIVATE", json.dumps(rows))
            for row, (request, expected) in zip(rows, cases):
                self.assertEqual(row["status"], expected, request)
                if expected == FAIL:
                    self.assertTrue(row["why"] and row["nextStep"])
                if action == "buildingNotice":
                    self.assertTrue({"clearanceUm", "limitUm"}.isdisjoint(row))
                elif row["rule"] == "pvLocationEquipment" and expected in (FAIL, MET):
                    self.assertEqual(row["limitUm"], 762000)

    @unittest.skipUnless(importlib.util.find_spec("ifcopenshell"), "optional IFC")
    def test_model(self):
        path = FIXTURES / "pv-location.ifc"
        manifest = json.loads(path.with_suffix(".json").read_text())

        def run():
            return [
                f
                for f in extract(path, manifest)[0]
                if f["rule"].startswith("pvLocation")
            ]

        block = run()
        self.assertEqual(len(block), 48)
        self.assertTrue(all(f["coverageConfirmed"] for f in block))
        self.assertEqual(block[0]["pvLocationReview"]["clearanceUm"], reading(762000))
        gid, entry = next(iter(manifest["pvLocationReviews"].items()))
        entry["equipment"].pop()
        invalid = [f for f in run() if f["subject"] == gid]
        self.assertEqual(len(invalid), 12)
        self.assertTrue(all(not r["coverageConfirmed"] for r in invalid))
        rows = query({"action": "buildingReport", "facts": block + invalid})["findings"]
        self.assertNotIn(gid, json.dumps(rows))
        self.assertNotIn("PRIVATE", json.dumps(rows))
        self.assertTrue(all(r["status"] == MISSING for r in rows[48:]))
        for rule in {f["rule"] for f in block}:
            statuses = {r["status"] for r in rows[:48] if r["rule"] == rule}
            self.assertTrue({MET, FAIL} <= statuses, rule)
            if rule == "pvLocationEquipment":
                self.assertEqual(statuses, {MET, FAIL, REVIEW, OUT})
