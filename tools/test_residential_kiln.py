"""ORSC small kiln scope, ventilation intervals and reviewed IFC evidence."""

import importlib.util
import json
import unittest

from building_ifc import extract
from law import query
from test_electrical_paths import FAIL, FIXTURES, MET, MISSING, OUT, REVIEW, fact
from test_residential_exhaust import reading


def kiln(suffix, **changes):
    record = {
        "ceramic": True,
        "listed": False,
        "indoor": True,
        "basis": "US",
        "otherException": False,
        "blowerExceptionClaimed": False,
        "interiorVolumeCm3": reading(500000),
        "hoodGapUm": reading(400000),
        "kilnAreaMm2": reading(150000),
        "hoodAreaMm2": reading(150000),
        "ductAreaMm2": reading(10000),
        "makeupFlowMlS": reading(10000),
        "exhaustFlowMlS": reading(10000),
    }
    return dict(fact("kiln", suffix, **{**record, **changes}), edition="2023 ORSC")


class SmallKilns(unittest.TestCase):
    def test_intervals(self):
        cases = [
            (kiln("Height", listed=True), OUT),
            (kiln("Height", ceramic=False), OUT),
            (kiln("Height", otherException=True), REVIEW),
            (kiln("Height", blowerExceptionClaimed=True), REVIEW),
            (kiln("Height", listed=None), MISSING),
            (kiln("Height", interiorVolumeCm3=reading(566336)), MET),
            (kiln("Height", interiorVolumeCm3=reading(566337)), OUT),
            (kiln("Height", interiorVolumeCm3=reading(566336, 1)), REVIEW),
            (kiln("Height", basis="SI", interiorVolumeCm3=reading(570000)), MET),
            (kiln("Height", basis="SI", interiorVolumeCm3=reading(570001)), OUT),
            (kiln("Height", hoodGapUm=reading(304800)), MET),
            (kiln("Height", basis="SI", hoodGapUm=reading(304800)), FAIL),
            (kiln("Height", hoodGapUm=reading(762000)), MET),
            (kiln("Height", hoodGapUm=reading(762000, 1)), REVIEW),
            (kiln("Height", hoodGapUm=reading(762002, 1)), FAIL),
            (kiln("Area"), MET),
            (kiln("Area", kilnAreaMm2=reading(150001)), FAIL),
            (kiln("Area", kilnAreaMm2=reading(150001, 1)), REVIEW),
            (kiln("DuctArea"), MET),
            (kiln("DuctArea", hoodAreaMm2=reading(150001)), FAIL),
            (kiln("DuctArea", ductAreaMm2=reading(10000, 1)), REVIEW),
            (kiln("Makeup"), MET),
            (kiln("Makeup", makeupFlowMlS=reading(9998, 1)), FAIL),
            (kiln("Makeup", exhaustFlowMlS=reading(10001, 1)), REVIEW),
            (kiln("Makeup", exhaustFlowMlS=None), MISSING),
        ]
        for suffix, field, flags, us, si in [
            ("Material", "sheetThicknessNm", {"galvanizedSteel": True}, 609600, 610000),
            ("Outlet", "outletSeparationUm", {}, 1219200, 1219000),
            ("Rise", "outletRiseUm", {"nearbyBuildingPart": True}, 304800, 305000),
            ("Separation", "combustibleGapUm", {"fuelBurning": True}, 457200, 457000),
        ]:
            for basis, required in (("US", us), ("SI", si)):
                for delta, error, want in (
                    (0, 0, MET),
                    (0, 1, REVIEW),
                    (-1, 0, FAIL),
                    (1, 1, MET),
                ):
                    entry = {**flags, field: reading(required + delta, error)}
                    cases.append((kiln(suffix, basis=basis, **entry), want))
        cases.extend(
            [
                (kiln("Material", galvanizedSteel=False), REVIEW),
                (kiln("Rise", nearbyBuildingPart=False), OUT),
                (kiln("Separation", fuelBurning=False), OUT),
                (kiln("Separation", fuelBurning=True), MISSING),
            ]
        )
        for action in ("buildingReport", "buildingNotice"):
            rows = query({"action": action, "facts": [f for f, _ in cases]})["findings"]
            self.assertNotIn("PRIVATE", json.dumps(rows))
            self.assertEqual(len(rows), len(cases))
            for row, (source, expected) in zip(rows, cases):
                self.assertEqual(row["status"], expected, source)
                if expected == FAIL:
                    self.assertTrue(row["why"] and row["nextStep"])
                if action == "buildingReport" and expected == FAIL:
                    self.assertTrue(row["adjustments"])
                    if row["rule"] == "kilnDuctArea":
                        self.assertEqual(
                            row["adjustments"]["ductAreaMm2"]["target"], "10001 mm²"
                        )
                if action == "buildingNotice":
                    self.assertNotIn("adjustments", row)
                    self.assertTrue(set(source["kilnReview"]).isdisjoint(row))

    @unittest.skipUnless(importlib.util.find_spec("ifcopenshell"), "optional IFC")
    def test_survey(self):
        path = FIXTURES / "kiln.ifc"
        manifest = json.loads(path.with_suffix(".json").read_text())
        facts = extract(path, manifest)[0]
        self.assertEqual(len(facts), 42)
        self.assertTrue(all(f["coverageConfirmed"] for f in facts))
        first = facts[0]["kilnReview"]
        self.assertEqual(first["hoodAreaMm2"]["value"], 1000000)
        self.assertEqual(first["kilnAreaMm2"]["value"], 640000)
        self.assertEqual(first["hoodGapUm"]["value"], 400000)
        rows = query({"action": "buildingReport", "facts": facts})["findings"]
        self.assertNotIn("PRIVATE", json.dumps(rows))
        self.assertNotIn("0000000000000000000029", json.dumps(rows))
        for key in {r["rule"] for r in rows}:
            states = [r["status"] for r in rows if r["rule"] == key]
            self.assertEqual(states[:2], [MET, FAIL], key)
            if key in ("kilnArea", "kilnHeight", "kilnMakeup", "kilnDuctArea"):
                self.assertEqual(states[-1], REVIEW, key)
        next(iter(manifest["kilnReviews"].values()))["hoodGapUm"] = 500000
        blocked = extract(path, manifest)[0]
        self.assertFalse(blocked[0]["coverageConfirmed"])
        self.assertTrue(blocked[-1]["coverageConfirmed"])
