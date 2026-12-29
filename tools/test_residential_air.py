"""Check residential cavity and return paths through public reports and IFC."""

import importlib.util
import json
import unittest

from building_ifc import extract
from law import query
from test_electrical_paths import FAIL, FIXTURES, MET, MISSING, OUT, REVIEW, fact
from test_residential_exhaust import reading


def cavity(suffix, **changes):
    data = {
        "role": "stud",
        "work": "remodel",
        "service": "returnDuct",
        "otherException": False,
    }
    f = fact("cavityAir", suffix, **{**data, **changes})
    f["edition"] = "2023 ORSC"
    return f


def grille(suffix="Dwelling", **changes):
    data = {"applicableOpening": True, "otherException": False, "returnPath": True}
    f = fact("returnAir", suffix, **{**data, **changes})
    f["edition"] = "2023 ORSC"
    return f


class ResidentialAir(unittest.TestCase):
    def check(self, cases):
        for action in ("buildingReport", "buildingNotice"):
            results = query({"action": action, "facts": [f for f, _ in cases]})[
                "findings"
            ]
            self.assertEqual([r["status"] for r in results], [s for _, s in cases])
            self.assertNotIn("PRIVATE", json.dumps(results))
            for row in results:
                if row["status"] == FAIL:
                    self.assertTrue(row["why"] and row["nextStep"])
                if action == "buildingNotice":
                    self.assertTrue(
                        {
                            "dwellingCount",
                            "sourceLevels",
                            "airTemperatureMilliC",
                            "airTemperatureMilliF",
                        }.isdisjoint(row)
                    )

    def test_openings(self):
        unit = ["PRIVATE-A"]
        self.check(
            [
                (grille(sourceUnits=unit, destinationUnits=unit), MET),
                (grille(sourceUnits=unit, destinationUnits=unit + ["PRIVATE-B"]), FAIL),
                (grille(sourceUnits=unit + ["PRIVATE-B"], destinationUnits=unit), FAIL),
                (grille(sourceUnits=unit, destinationUnits=["  "]), MISSING),
                (grille(sourceUnits=[], destinationUnits=unit), MISSING),
                (grille(sourceUnits=unit), MISSING),
                (grille(returnPath=False), OUT),
                (grille("Sizing", manufacturerSizing=True), MET),
                (grille("Sizing", manualD=True), MET),
                (grille("Sizing", approvedDesign=True), MET),
                (grille("Sizing", manufacturerSizing=False, manualD=False), MISSING),
                (
                    grille(
                        "Sizing",
                        manufacturerSizing=False,
                        manualD=False,
                        approvedDesign=False,
                    ),
                    FAIL,
                ),
                (grille("Sizing", otherException=True), REVIEW),
                (grille("Sizing", applicableOpening=False), OUT),
            ]
        )

    def test_cavities(self):
        wrong = cavity("NewUse", work="new", service="none")
        wrong["edition"] = "2026 ORSC"
        cases = [
            (wrong, REVIEW),
            (cavity("NewUse", work="addition"), FAIL),
            (cavity("NewUse", work="new", service="none"), MET),
            (cavity("NewUse", work="addition", otherException=True), REVIEW),
            (cavity("NewUse", work="alteration"), OUT),
            (cavity("Levels", sourceLevels=1), MET),
            (cavity("Levels", sourceLevels=2), FAIL),
            (cavity("Levels", sourceLevels=0), MISSING),
            (cavity("Levels", role="joist", sourceLevels=2), OUT),
            (cavity("Supply", role="joist", service="supplyDuct"), FAIL),
            (cavity("Rated", ratedAssembly=True), FAIL),
            (cavity("Condensation", gypsum=False), OUT),
            (cavity("Crawl", role="crawl", service="returnPlenum"), FAIL),
            (cavity("Crawl", role="crawl", service="supplyPlenum", work="new"), FAIL),
            (cavity("Crawl", role="crawl", service="none"), MET),
        ]
        for basis, n in [("US", 125000), ("SI", 52000)]:
            for offset, err, want in [
                (0, 0, MET),
                (0, 1, REVIEW),
                (1, 0, FAIL),
                (-1, 1, MET),
            ]:
                cases.append(
                    (
                        cavity(
                            "GypsumHeat",
                            basis=basis,
                            gypsum=True,
                            airTemperature=reading(n + offset, err),
                        ),
                        want,
                    )
                )
        self.check(cases)


@unittest.skipUnless(importlib.util.find_spec("ifcopenshell"), "optional IFC")
class AirModels(unittest.TestCase):
    def read(self, stem, patch=None):
        model = FIXTURES / (stem + ".ifc")
        manifest = json.loads(model.with_suffix(".json").read_text())
        if patch:
            key = "returnAirReviews" if stem == "return-air" else "cavityAirReviews"
            next(iter(manifest[key].values())).update(patch)
        return extract(model, manifest)[0]

    def test_paths_and_levels(self):
        facts = self.read("cavity-air") + self.read("return-air")
        self.assertEqual(len(facts), 88)
        self.assertTrue(all(f["coverageConfirmed"] for f in facts))
        rows = query({"action": "buildingReport", "facts": facts})["findings"]
        self.assertNotIn("PRIVATE", json.dumps(rows))
        self.assertNotIn("0000000000000000000029", json.dumps(rows))
        for key in {r["rule"] for r in rows}:
            self.assertTrue(
                {MET, FAIL} <= {r["status"] for r in rows if r["rule"] == key}, key
            )
        self.assertEqual(
            [r["dwellingCount"] for r in rows if r.get("dwellingCount")], [1, 2, 1, 2]
        )
        self.assertEqual(
            [r["sourceLevels"] for r in rows if r.get("sourceLevels")], [1, 1, 2]
        )

    def test_incomplete(self):
        invalid = []
        for stem, patch in [
            ("cavity-air", {"sources": []}),
            ("cavity-air", {"sourcesConfirmed": False}),
            ("cavity-air", {"sourceLevels": 1}),
            ("return-air", {"sources": []}),
            ("return-air", {"destinationUnits": ["PRIVATE-A"]}),
            ("return-air", {"pathsConfirmed": False}),
        ]:
            facts = self.read(stem, patch)
            self.assertFalse(facts[0]["coverageConfirmed"])
            self.assertTrue(facts[-1]["coverageConfirmed"])
            invalid.append(facts[0])
        rows = query({"action": "buildingReport", "facts": invalid})["findings"]
        self.assertTrue(all(r["status"] not in (MET, FAIL) for r in rows))
