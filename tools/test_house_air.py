"""Whole-house balance, distribution credit and outdoor rate are separate findings."""

import importlib.util
import json
import unittest
from pathlib import Path

from building_ifc import extract, review
from law import query

MODEL = Path(__file__).parent / "fixtures/building/house-air.ifc"
MET, FAIL = "conditionMet", "conditionFailed"
MISSING, REVIEW, OUT = "missingEvidence", "requiresReview", "inapplicable"


def reading(value, error=0):
    return {"value": value, "error": error}


def fact(kind="Rate", **changes):
    return {
        "rule": "homeAir" + kind,
        "edition": "2023 ORSC",
        "subject": "PRIVATE-HOUSE",
        "unit": "determination",
        "evidenceRef": "PRIVATE-SURVEY",
        "coverageConfirmed": True,
        "scopeConfirmed": True,
        "exceptionsCleared": True,
        "houseAirReview": {
            "recordConfirmed": True,
            "recordRef": "PRIVATE-RATING",
            "inventoryConfirmed": True,
            "residentialScope": True,
            "newConstruction": True,
            "alternateOrException": False,
            "method": "equation",
            "flowBasisConfirmed": True,
            "simultaneous": True,
            "supplyMilliCfm": reading(32500),
            "exhaustMilliCfm": reading(32500),
            "creditClaimed": False,
            "ductedToBedrooms": True,
            "ductedToCommonRoom": False,
            "intermittent": False,
            "areaMilliFt2": reading(1000000),
            "bedroomCount": 2,
            **changes,
        },
    }


class HouseAir(unittest.TestCase):
    def test_boundary(self):
        credit = {
            "creditClaimed": True,
            "ductedToCommonRoom": True,
            "supplyMilliCfm": reading(22750),
            "exhaustMilliCfm": reading(22750),
        }
        timed = {
            "intermittent": True,
            "factorConfirmed": True,
            "factorMilli": 2000,
            "scheduleConfirmed": True,
            "leastSeconds": reading(7200),
            "supplyMilliCfm": reading(65000),
            "exhaustMilliCfm": reading(65000),
        }
        cases = [
            (fact(), MET),
            (fact(supplyMilliCfm=reading(32499), exhaustMilliCfm=reading(35000)), FAIL),
            (fact(areaMilliFt2=reading(1000000, 1)), REVIEW),
            (fact(bedroomCount=None), MISSING),
            (fact(areaMilliFt2=None), MISSING),
            (fact(method="table", tableMilliCfm=32500), MISSING),
            (fact(method="table", tableConfirmed=True, tableMilliCfm=32501), FAIL),
            (fact("Balance", simultaneous=False), FAIL),
            (fact(simultaneous=False), REVIEW),
            (fact("Distribution", creditClaimed=True), FAIL),
            (fact(creditClaimed=True), REVIEW),
            (fact(**credit), MET),
            (fact(**dict(credit, supplyMilliCfm=reading(22749))), FAIL),
            (fact(**timed), MET),
            (fact(**dict(timed, factorConfirmed=False)), MISSING),
            (fact(**dict(timed, leastSeconds=reading(3599))), REVIEW),
            (fact(**dict(timed, factorMilli=0)), REVIEW),
            (fact("Controls", accessibleControls=True, occupantOverride=True), MISSING),
            (fact("Runtime"), OUT),
        ]
        for n, e, state in [
            (3599, 0, FAIL),
            (3599, 1, REVIEW),
            (3600, 0, MET),
            (3600, 1, REVIEW),
            (14401, 0, REVIEW),
        ]:
            cases.append(
                (
                    fact(
                        "Runtime",
                        intermittent=True,
                        scheduleConfirmed=True,
                        leastSeconds=reading(n, e),
                    ),
                    state,
                )
            )
        for s, e, err, state in [
            (11000, 9000, 0, MET),
            (9000, 11000, 0, MET),
            (11001, 9000, 0, FAIL),
            (11000, 9000, 1, REVIEW),
            (9000, 11001, 0, FAIL),
        ]:
            cases.append(
                (
                    fact(
                        "Balance",
                        supplyMilliCfm=reading(s, err),
                        exhaustMilliCfm=reading(e),
                    ),
                    state,
                )
            )
        for action in ("buildingReport", "buildingNotice"):
            result = query({"action": action, "facts": [f for f, _ in cases]})
            self.assertEqual(
                [row["status"] for row in result["findings"]], [v for _, v in cases]
            )
            for token in ("PRIVATE", "bedroomCount", "areaMilliFt2"):
                self.assertNotIn(token, json.dumps(result))

    @unittest.skipUnless(
        importlib.util.find_spec("ifcopenshell"), "optional IFC dependency"
    )
    def test_fixture(self):
        packet = json.loads(MODEL.with_suffix(".json").read_text())
        expected = [MET] * 9 + [FAIL] * 5 + [REVIEW, MET, MET, OUT, OUT, REVIEW]
        for mode in ("qualitative", "findings_only"):
            result = review(MODEL, packet, **{mode: True})
            self.assertEqual([r["status"] for r in result["findings"]], expected)
            self.assertNotIn("PRIVATE", json.dumps(result))
        a, b, c, d = packet["houseAirReviews"].values()
        a["bedrooms"].pop()
        b["bedrooms"][0] = a["bedrooms"][0]
        c["areaBasisConfirmed"] = False
        d["areaMilliFt2"] = 1
        facts, _ = extract(MODEL, packet)
        rows = query({"action": "buildingReport", "facts": facts})["findings"]
        self.assertEqual([r["status"] for r in rows], [MISSING] * 20)
