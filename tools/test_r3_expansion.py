"""Individual SAM 26-02 conditions and IFC4 evidence boundaries."""

import importlib.util
import json
import unittest
from pathlib import Path

from building_ifc import extract
from law import query

MODEL = Path(__file__).parent / "fixtures/building/r3-expansion.ifc"
MET, FAIL, MISSING, REVIEW, OUT = (
    "conditionMet",
    "conditionFailed",
    "missingEvidence",
    "requiresReview",
    "inapplicable",
)


def fact(rule, **changes):
    return {
        "edition": "2025 OSSC",
        "rule": rule,
        "subject": "PRIVATE-SUBJECT",
        "scopeConfirmed": True,
        "coverageConfirmed": True,
        "exceptionsCleared": True,
        "evidenceRef": "PRIVATE-EVIDENCE",
        "measured": 1,
        "uncertainty": 0,
        "unit": "determination",
        "r3ExpansionReview": dict(
            {
                "recordRef": "PRIVATE-SURVEY",
                "recordConfirmed": True,
                "inventoryConfirmed": True,
                "elected": True,
            },
            **changes
        ),
    }


def reading(value, error=0):
    return {"value": value, "error": error}


def dwelling(choice, system, **kwargs):
    return {
        "selection": choice,
        "equipment": dict(
            recordRef="PRIVATE-RATING",
            recordConfirmed=True,
            inventoryConfirmed=True,
            prescriptive=True,
            selected=True,
            system=system,
            **kwargs
        ),
    }


class Expansion(unittest.TestCase):
    def test_scope_and_ratings(self):
        cases = [
            (fact("r3Stories", storiesAboveGrade=3), MET),
            (fact("r3Stories", storiesAboveGrade=4), FAIL),
            (fact("r3Stories", elected=False), OUT),
            (fact("r3Stories", elected=None, storiesAboveGrade=2), MISSING),
            (
                dict(fact("r3Roof", occupiedRoofAboveThird=False), edition="2022 OSSC"),
                REVIEW,
            ),
            (fact("r3Height", heightUm=reading(10668000, 1)), REVIEW),
            (fact("r3Height", heightUm=reading(10667999, 1)), MET),
            (fact("r3Height", heightUm=reading(10668002, 1)), FAIL),
            (fact("r3Exterior", wallReliefClaimed=False), OUT),
            (
                fact(
                    "r3Exterior",
                    wallReliefClaimed=True,
                    minFireDistanceUm=reading(1524000, 1),
                ),
                REVIEW,
            ),
            (fact("r3Multifamily", unitCount=3), OUT),
            (fact("r3Multifamily", unitCount=4), MISSING),
            (fact("r3Conversion", conversion=True, legallyExisting=False), REVIEW),
            (fact("r3EnergyBasis", energyPath="OSSC13"), OUT),
            (fact("r3EnergyMeasure", energyPath="ORSC11", unitCount=1), MISSING),
        ]
        gas = dwelling(
            "1",
            "gasBoiler",
            afue=reading(950),
            combustionInside=True,
            sealed=True,
            directOutdoor=False,
        )
        for units, status in [
            ([gas], FAIL),
            ([gas, gas], MISSING),
            (
                [
                    dwelling(
                        "1", "groundSource", energyStar=True, combustionInside=False
                    )
                ],
                MET,
            ),
            (
                [
                    dwelling(
                        "1",
                        "airSource",
                        hspf2=reading(8500),
                        seer2=reading(15000, 1),
                        combustionInside=False,
                    )
                ],
                REVIEW,
            ),
            ([dwelling("2", "electricPumpWater", uef=reading(3450))], MET),
            (
                [
                    dwelling(
                        "2", "naturalGasWater", uef=reading(899), showerRecovery=False
                    )
                ],
                FAIL,
            ),
            ([dwelling("5", "ductless", hspf2=reading(9500))], MISSING),
            ([dwelling("other", "PRIVATE")], FAIL),
        ]:
            cases.append(
                (
                    fact(
                        "r3EnergyMeasure",
                        energyPath="ORSC11",
                        units=units,
                        unitCount=len(units),
                    ),
                    status,
                )
            )
        for action in ["buildingReport", "buildingNotice"]:
            rows = query({"action": action, "facts": [f for f, _ in cases]})["findings"]
            self.assertNotIn("PRIVATE", json.dumps(rows))
            self.assertEqual([r["status"] for r in rows], [s for _, s in cases])
            if action == "buildingReport":
                self.assertIn("adjustments", rows[7])
                self.assertNotIn("comparison", rows[5])

    def test_contradictory_evidence(self):
        engineered = {"structuralPath": "engineered", "sharedLoadsApply": False}
        area, load = reading(9290304000000), reading(30000)
        cases = [
            (fact("r3SharedLoad", **engineered), OUT),
            (fact("r3SharedLoad", sharedAreaUm2=reading(0), **engineered), OUT),
            (
                fact(
                    "r3SharedLoad",
                    sharedAreaUm2=area,
                    sharedMilliPsf=load,
                    **engineered
                ),
                REVIEW,
            ),
            (fact("r3SharedLoad", sharedAreaUm2=area, **engineered), REVIEW),
            (fact("r3SharedLoad", sharedAreaUm2=reading(0, 1), **engineered), REVIEW),
            (fact("r3SharedLoad", sharedMilliPsf=reading(40000), **engineered), REVIEW),
            (
                fact(
                    "r3SharedLoad",
                    structuralPath="engineered",
                    sharedLoadsApply=True,
                    sharedAreaUm2=area,
                    sharedMilliPsf=load,
                ),
                FAIL,
            ),
            (fact("r3SameLot", otherBuildingOnLot=False), OUT),
            (
                fact("r3SameLot", otherBuildingOnLot=False, sameBuildingAnalysis=True),
                REVIEW,
            ),
            (
                fact(
                    "r3SameLot", otherBuildingOnLot=False, lotSeparationAddressed=True
                ),
                REVIEW,
            ),
            (fact("r3Conversion", conversion=False), OUT),
            (
                fact("r3Conversion", conversion=False, chapter34Prescriptive=True),
                REVIEW,
            ),
        ]
        for changes, status in [
            ({}, FAIL),
            ({"recordConfirmed": False}, MISSING),
            ({"inventoryConfirmed": False}, MISSING),
            ({"recordConfirmed": None, "inventoryConfirmed": None}, MISSING),
            ({"prescriptive": None, "selected": False}, FAIL),
        ]:
            unit = dwelling("none", "PRIVATE")
            unit["equipment"].update(changes)
            cases.append(
                (
                    fact(
                        "r3EnergyMeasure",
                        energyPath="ORSC11",
                        units=[unit],
                        unitCount=1,
                    ),
                    status,
                )
            )
        rows = query({"action": "buildingReport", "facts": [f for f, _ in cases]})
        self.assertNotIn("PRIVATE", json.dumps(rows))
        self.assertEqual([r["status"] for r in rows["findings"]], [s for _, s in cases])

    def test_decision_links(self):
        result = query({"action": "buildingInventory", "prefix": "SAM 26-02 "})
        by_rule = {name: r for r in result["locators"] for name in r["rules"]}
        self.assertEqual(len(by_rule), 21)
        for row in by_rule.values():
            self.assertIn("record 117", row["source"])
            self.assertIn(row["page"], (1, 2, 3))

    @unittest.skipUnless(
        importlib.util.find_spec("ifcopenshell"), "optional IFC dependency"
    )
    def test_bound_inventory(self):
        manifest = json.loads(MODEL.with_suffix(".json").read_text())
        guid, entry = next(iter(manifest["r3ExpansionReviews"].items()))
        first = next(iter(entry["units"]))
        cases = []
        for mode in ("valid", "wrong", "absent"):
            if mode == "wrong":
                entry["units"][first] = "PRIVATE-WRONG"
            if mode == "absent":
                del entry["units"][first]
            facts, trace = extract(MODEL, manifest)
            cases.extend(
                f
                for f in facts
                if f["subject"] == guid
                and f["rule"] in ("r3Dwellings", "r3EnergyMeasure")
            )
            if mode == "wrong":
                self.assertIn("energyProblem", trace["r3ExpansionReviews"][guid])
        rows = query({"action": "buildingReport", "facts": cases})["findings"]
        self.assertEqual(
            [r["status"] for r in rows], [MET, MET, MET, MISSING, MISSING, MISSING]
        )
        self.assertNotIn("PRIVATE", json.dumps(rows))
