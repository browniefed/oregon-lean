"""Check 2023 ORSC M1804 decisions, joint interval bounds and IFC privacy."""

import importlib.util
import json
import unittest

from building_ifc import extract
from law import query
from test_electrical_paths import FAIL, FIXTURES, MET, MISSING, OUT, REVIEW, fact
from test_residential_exhaust import reading


def vent(suffix, **overrides):
    base = {
        "otherException": False,
        "commonNaturalDraft": True,
        "allListedLabeled": True,
        "applianceCount": 2,
        "storeyCount": 1,
        "gasLiquidChimney": True,
        "openings": "separate",
        "gasMinUm": reading(501),
        "liquidMaxUm": reading(500),
    }
    return dict(
        fact("commonVent", suffix, **{**base, **overrides}), edition="2023 ORSC"
    )


def masonry(suffix, **overrides):
    base = {
        "otherException": False,
        "existingMasonry": True,
        "commonOilGas": True,
        "draftHoods": True,
        "initiallyUnlined": True,
        "multipleExposedSides": True,
        "alternateLiningApproved": False,
        "basis": "US",
        "entryHeightUm": reading(152400),
        "chimneyCleanout": True,
        "passageMm2": reading(15000),
        "connectorsMm2": [reading(10000), reading(10000)],
    }
    return dict(fact("chimney", suffix, **{**base, **overrides}), edition="2023 ORSC")


class Venting(unittest.TestCase):
    def check(self, cases):
        for action in ("buildingReport", "buildingNotice"):
            rows = query({"action": action, "facts": [f for f, _ in cases]})["findings"]
            self.assertEqual(len(rows), len(cases))
            self.assertNotIn("PRIVATE", json.dumps(rows))
            for row, (request, expected) in zip(rows, cases):
                self.assertEqual(row["status"], expected, request)
                if expected == FAIL:
                    self.assertTrue(row["why"] and row["nextStep"])
                if row["rule"] in (
                    "commonVentEntry",
                    "commonVentPilot",
                ) and expected in (MET, FAIL):
                    self.assertTrue(row["relatedSource"].endswith("#page=175"))
                    self.assertEqual(row["relatedCitation"], "M1804.3.2.1, item 4")
                if action == "buildingNotice":
                    self.assertTrue(
                        {
                            "connectorAreasMm2",
                            "entryHeightUm",
                            "storeyCount",
                            "gasMinUm",
                        }.isdisjoint(row)
                    )

    def test_scope_and_entry(self):
        self.check(
            [
                (vent("Floor", engineered=True, storeyCount=2), OUT),
                (vent("Floor", engineered=False, storeyCount=2), FAIL),
                (vent("Floor", engineered=False, storeyCount=3), MISSING),
                (vent("Floor", applianceCount=1), OUT),
                (vent("Floor", allListedLabeled=False), REVIEW),
                (vent("Floor", engineered=False), MET),
                (vent("Pressure", engineered=True, naturalToPositive=True), FAIL),
                (vent("Mixed", solidWithOtherFuel=True, listedForMix=True), MISSING),
                (vent("Smaller", connectorOrder="equal"), OUT),
                (vent("Pilot", automaticGas=False), OUT),
                (vent("Pilot", automaticGas=True), MISSING),
                (vent("Entry", commonNaturalDraft=False), REVIEW),
                (vent("Entry", gasLiquidChimney=False), OUT),
                (
                    vent(
                        "Entry",
                        openings="single",
                        fittingSuitable=True,
                        fittingAtChimney=False,
                    ),
                    FAIL,
                ),
                (
                    vent(
                        "Entry",
                        openings="single",
                        fittingSuitable=True,
                        fittingAtChimney=True,
                    ),
                    MET,
                ),
                (vent("Entry", openings="single", fittingSuitable=True), MISSING),
                (vent("Entry", gasMinUm=reading(500)), FAIL),
                (vent("Entry", gasMinUm=reading(501, 1)), REVIEW),
                (vent("Entry"), MET),
                (dict(vent("Entry"), edition="2026 ORSC"), REVIEW),
            ]
        )

    def test_area_bounds(self):
        self.check(
            [
                (masonry("Upper", passageMm2=reading(80000)), MET),
                (masonry("Upper", passageMm2=reading(80001)), FAIL),
                (masonry("Upper", passageMm2=reading(80001, 1)), REVIEW),
                (masonry("Upper", connectorsMm2=[]), MISSING),
                (masonry("Upper", draftHoods=False), REVIEW),
                (masonry("Upper", otherException=True), REVIEW),
                (masonry("Lower"), MET),
                (
                    masonry(
                        "Lower",
                        connectorsMm2=[reading(10000), reading(9999)],
                        passageMm2=reading(14999),
                    ),
                    FAIL,
                ),
                (masonry("Lower", connectorsMm2=[reading(9999), reading(10000)]), MET),
                (
                    masonry(
                        "Lower", connectorsMm2=[reading(10000, 1), reading(10000, 2)]
                    ),
                    REVIEW,
                ),
                (masonry("Lower", connectorsMm2=[reading(1, 1)]), MISSING),
                (masonry("Lower", connectorsMm2=[reading(15000)]), MET),
                (masonry("Lower", commonOilGas=False), OUT),
            ]
        )

    def test_liner_and_cleanout(self):
        self.check(
            [
                (masonry("Safety", safeForUse=False), FAIL),
                (masonry("Exposure", initiallyUnlined=False), OUT),
                (masonry("Exposure", multipleExposedSides=False), OUT),
                (masonry("Exposure", alternateLiningApproved=True), REVIEW),
                (
                    masonry(
                        "Exposure",
                        alternateLiningApproved=None,
                        approvedLinerInstalled=False,
                    ),
                    MISSING,
                ),
                (masonry("Condensate", linerRequiredByOfficial=False), OUT),
                (
                    masonry(
                        "Condensate",
                        multipleExposedSides=False,
                        linerRequiredByOfficial=True,
                        approvedLinerInstalled=False,
                    ),
                    FAIL,
                ),
                (masonry("Cleanout"), MET),
                (masonry("Cleanout", chimneyCleanout=False), FAIL),
                (masonry("Cleanout", basis="SI", cappedTeeAdjacent=True), MISSING),
                (
                    masonry(
                        "Cleanout",
                        basis="SI",
                        normalHeightAvailable=False,
                        cappedTeeAdjacent=True,
                    ),
                    MET,
                ),
                (
                    masonry(
                        "Cleanout",
                        basis="SI",
                        normalHeightAvailable=True,
                        cappedTeeAdjacent=True,
                    ),
                    FAIL,
                ),
                (masonry("Cleanout", entryHeightUm=reading(152399, 1)), REVIEW),
                (masonry("Cleanout", normalHeightAvailable=False), REVIEW),
            ]
        )

    @unittest.skipUnless(importlib.util.find_spec("ifcopenshell"), "optional IFC")
    def test_both_models(self):
        facts = []
        invalid = []
        for name, key, member in [
            ("common-vent", "commonVent", "appliances"),
            ("chimney", "chimney", "connectors"),
        ]:
            path = FIXTURES / (name + ".ifc")
            manifest = json.loads(path.with_suffix(".json").read_text())

            def selected(path=path, manifest=manifest, key=key):
                return [
                    f for f in extract(path, manifest)[0] if f["rule"].startswith(key)
                ]

            block = selected()
            self.assertEqual(len(block), 35)
            self.assertTrue(all(f["coverageConfirmed"] for f in block))
            facts += block
            next(iter(manifest[key + "Reviews"].values()))[member].pop()
            changed = selected()
            self.assertFalse(changed[0]["coverageConfirmed"])
            self.assertTrue(changed[-1]["coverageConfirmed"])
            invalid.append(changed[0])
        rows = query({"action": "buildingReport", "facts": facts + invalid})["findings"]
        self.assertNotIn("PRIVATE", json.dumps(rows))
        self.assertNotIn("0000000000000000000029", json.dumps(rows))
        self.assertTrue(all(r["status"] == MISSING for r in rows[-2:]))
        for rule in {f["rule"] for f in facts}:
            choices = [r for r in rows[:-2] if r["rule"] == rule]
            self.assertEqual(len(choices), 5)
            self.assertTrue({MET, FAIL} <= {r["status"] for r in choices}, rule)
            if rule in ("chimneyLower", "chimneyUpper", "commonVentEntry"):
                self.assertIn(REVIEW, [r["status"] for r in choices])
