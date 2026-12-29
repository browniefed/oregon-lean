"""2023 ORSC heater records, pressure intervals and fuel oil inventory."""

import importlib.util
import json
import unittest

from building_ifc import extract
from law import query
from test_electrical_paths import FAIL, FIXTURES, MET, MISSING, OUT, REVIEW, fact
from test_residential_exhaust import reading


def survey(key, suffix, **values):
    record = {"otherException": False, **values}
    return dict(fact(key, suffix, **record), edition="2023 ORSC")


def oil(value, error=0, **fields):
    base = {"tankCount": 2, "basis": "US", "spaceOrWaterHeatingOnly": False}
    return survey(
        "oilStorage", "Quantity", storedMl=reading(value, error), **{**base, **fields}
    )


def floor(suffix="Pour", **fields):
    base = {
        "service": "floor",
        "embeddedInConcrete": True,
        "fullPourLog": True,
        "operatingPa": reading(100000),
        "minimumPa": reading(100000),
        "maximumPa": reading(100000),
    }
    return survey("hydronic", suffix, **{**base, **fields})


def heater(suffix, **fields):
    base = {"kind": "water", "fuel": "gas", "stateBoilerJurisdiction": False}
    return survey("residentialHeater", suffix, **{**base, **fields})


class Heating(unittest.TestCase):
    def check(self, cases):
        for action in ("buildingReport", "buildingNotice"):
            rows = query({"action": action, "facts": [f for f, _ in cases]})["findings"]
            self.assertEqual(len(rows), len(cases))
            self.assertNotIn("PRIVATE", json.dumps(rows))
            for row, (request, expected) in zip(rows, cases):
                self.assertEqual(row["status"], expected, request)
                if expected == FAIL:
                    self.assertTrue(row["why"] and row["nextStep"])
                if action == "buildingNotice":
                    self.assertTrue(
                        {
                            "tankCount",
                            "storedMl",
                            "operatingPa",
                            "minimumPa",
                            "maximumPa",
                        }.isdisjoint(row)
                    )

    def test_storage(self):
        self.check(
            [
                (oil(2498371), MET),
                (oil(2498372), FAIL),
                (oil(2498372, 1), REVIEW),
                (oil(2498000, basis="SI"), MET),
                (oil(2498001, basis="SI"), FAIL),
                (oil(2498000, 1, basis="SI"), REVIEW),
                (oil(2500000, spaceOrWaterHeatingOnly=True), MISSING),
                (oil(2500000, spaceOrWaterHeatingOnly=True, nfpa31Conforming=True), MET),
                (oil(2500000, spaceOrWaterHeatingOnly=True, nfpa31Conforming=False), FAIL),
                (oil(1, tankCount=0), MISSING),
                (oil(1, basis=None), MISSING),
                (dict(oil(1), edition="2026 ORSC"), REVIEW),
                (survey("oilTank", "Listing", regulatedTank=False), OUT),
                (
                    survey(
                        "oilTank", "Indoor", regulatedTank=True, location="underground"
                    ),
                    OUT,
                ),
                (
                    survey(
                        "oilTank",
                        "Supports",
                        regulatedTank=True,
                        location="indoor",
                        rigid=True,
                    ),
                    MISSING,
                ),
            ]
        )

    def test_pour(self):
        self.check(
            [
                (floor(), MET),
                (floor(minimumPa=reading(99999)), FAIL),
                (floor(maximumPa=reading(100001)), FAIL),
                (floor(minimumPa=reading(99999, 1)), REVIEW),
                (floor(maximumPa=reading(100001, 1)), REVIEW),
                (floor(operatingPa=reading(100000, 1)), REVIEW),
                (floor(minimumPa=reading(100001)), REVIEW),
                (floor(fullPourLog=False), MISSING),
                (floor(embeddedInConcrete=False), OUT),
                (floor("PriorTest", testBeforePour=False), FAIL),
                (floor("PriorTest", testBeforePour=True), MISSING),
                (
                    floor(
                        "StaticLoad", administratorHazard=True, staticResistance=True
                    ),
                    MISSING,
                ),
                (floor("LoopDynamic"), OUT),
                (floor(service="ground"), OUT),
            ]
        )

    def test_heater(self):
        pump = {"kind": "spa", "fuel": "heatPump", "portableResidentialSpa": False}
        self.check(
            [
                (heater("Gas", chapter24Compliant=True), MET),
                (heater("Gas", chapter24Compliant=False), FAIL),
                (heater("Gas", stateBoilerJurisdiction=True), REVIEW),
                (
                    heater(
                        "Gas", stateBoilerJurisdiction=None, chapter24Compliant=True
                    ),
                    MISSING,
                ),
                (heater("Gas", ul174=True, chapter24Compliant=True), REVIEW),
                (heater("Attic", inAttic=False, atticCompliant=True), REVIEW),
                (heater("Attic", inAttic=True), MISSING),
                (heater("HeatPump", **pump, ul1995=False), MISSING),
                (heater("HeatPump", **pump, ul1995=False, csa236=True), MET),
                (heater("HeatPump", **pump, ul1995=False, csa236=False), FAIL),
                (heater("PoolElectric", **pump), REVIEW),
                (
                    heater("PoolInstructions", kind="spa", portableResidentialSpa=True),
                    REVIEW,
                ),
            ]
        )

    @unittest.skipUnless(importlib.util.find_spec("ifcopenshell"), "optional IFC")
    def test_surveys(self):
        facts = []
        invalid = []
        for name, key, field in [
            ("hydronic", "hydronic", "system"),
            ("oil-storage", "oilStorage", "tanks"),
            ("oil-storage-over", "oilStorage", "storedMl"),
            ("oil-storage-uncertain", "oilStorage", "tanksConfirmed"),
            ("oil-tank", "oilTank", "location"),
            ("residential-heater", "residentialHeater", "room"),
        ]:
            path = FIXTURES / (name + ".ifc")
            manifest = json.loads(path.with_suffix(".json").read_text())
            entries = manifest[key + "Reviews"]
            gid, entry = next(iter(entries.items()))
            block = [f for f in extract(path, manifest)[0] if f["rule"].startswith(key)]
            self.assertTrue(block and all(f["coverageConfirmed"] for f in block), name)
            facts.extend(block)
            if field == "tanks":
                entry[field].pop()
            elif field == "tanksConfirmed":
                entry[field] = False
            else:
                entry[field] = gid
            changed = [
                f
                for f in extract(path, manifest)[0]
                if f["rule"].startswith(key) and f["subject"] == gid
            ]
            self.assertTrue(
                changed and all(not f["coverageConfirmed"] for f in changed), name
            )
            invalid.extend(changed)
        rows = query({"action": "buildingReport", "facts": facts + invalid})["findings"]
        self.assertEqual(len(rows), len(facts) + len(invalid))
        self.assertNotIn("PRIVATE", json.dumps(rows))
        self.assertTrue(all(r["status"] == MISSING for r in rows[len(facts) :]))
        rules = {f["rule"] for f in facts}
        self.assertEqual(len(rules), 28)
        for rule in rules:
            statuses = {r["status"] for r in rows[: len(facts)] if r["rule"] == rule}
            self.assertTrue({MET, FAIL} <= statuses, rule)
            if rule in ("hydronicPour", "oilStorageQuantity"):
                self.assertIn(REVIEW, statuses)
