"""ORSC local exhaust ratings and applicability independent of whole-house air."""

import importlib.util
import json
import unittest
from pathlib import Path

from building_ifc import extract, review
from law import query

MODEL = Path(__file__).parent / "fixtures/building/exhaust-fan.ifc"
MET, FAIL = "conditionMet", "conditionFailed"
MISSING, REVIEW, OUT = "missingEvidence", "requiresReview", "inapplicable"


def reading(value, error=0):
    return {"value": value, "error": error}


def fact(kind, **changes):
    return {
        "rule": "homeExhaust" + kind,
        "edition": "2023 ORSC",
        "subject": "PRIVATE-FAN",
        "unit": "determination",
        "evidenceRef": "PRIVATE-SURVEY",
        "coverageConfirmed": True,
        "scopeConfirmed": True,
        "exceptionsCleared": True,
        "exhaustFanReview": {
            "recordConfirmed": True,
            "recordRef": "PRIVATE-RATING",
            "inventoryConfirmed": True,
            "residentialScope": True,
            "newConstruction": True,
            "alternateOrException": False,
            "service": "bathSpa",
            "mode": "intermittent",
            "localFan": True,
            "ratingBasisConfirmed": True,
            "staticPressureVerified": True,
            "capacityMilliCfm": reading(80000),
            "naturalVentilation": False,
            **changes,
        },
    }


class Exhaust(unittest.TestCase):
    def test_boundaries(self):
        cases = [
            (fact("Capacity", staticPressureVerified=False), MISSING),
            (fact("Capacity", localFan=False), REVIEW),
            (fact("Capacity", service="kitchen", mode="continuous"), REVIEW),
            (fact("Capacity", service="toilet", naturalVentilation=True), OUT),
            (fact("Capacity", service="toilet", naturalVentilation=None), MISSING),
            (fact("Capacity", alternateOrException=True), REVIEW),
            (fact("Sound", mode="continuous", soundMilliSone=reading(1000)), MET),
            (fact("Sound", mode="continuous", soundMilliSone=reading(1001)), FAIL),
            (fact("Sound", mode="continuous", soundMilliSone=reading(1000, 1)), REVIEW),
            (fact("Sound", maxMilliCfm=reading(400001)), OUT),
            (fact("Sound", maxMilliCfm=reading(400000, 1)), REVIEW),
            (
                fact(
                    "Sound", maxMilliCfm=reading(400000), soundMilliSone=reading(3001)
                ),
                FAIL,
            ),
            (
                fact(
                    "Sound", maxMilliCfm=reading(400000), soundMilliSone=reading(3000)
                ),
                MET,
            ),
            (fact("Automatic", timer=False), MISSING),
            (fact("Automatic", approvedAutomatic=True), MET),
            (fact("Automatic", service="kitchen"), OUT),
            (fact("Outdoors", directOutdoors=False), FAIL),
            (fact("Circulation", noTransfer=True), MISSING),
        ]
        for service, mode, n in (
            ("bathSpa", "continuous", 20000),
            ("bathSpa", "intermittent", 80000),
            ("toilet", "continuous", 50000),
            ("kitchen", "intermittent", 150000),
        ):
            for diff, err, status in [
                (-1, 0, FAIL),
                (-1, 1, REVIEW),
                (0, 0, MET),
                (0, 1, REVIEW),
                (1, 1, MET),
            ]:
                cases.append(
                    (
                        fact(
                            "Capacity",
                            service=service,
                            mode=mode,
                            capacityMilliCfm=reading(n + diff, err),
                        ),
                        status,
                    )
                )
        for action in ("buildingReport", "buildingNotice"):
            result = query({"action": action, "facts": [f for f, _ in cases]})
            self.assertEqual(
                [row["status"] for row in result["findings"]], [v for _, v in cases]
            )
            self.assertNotIn("PRIVATE", json.dumps(result))
        wrong = dict(fact("Capacity"), edition="2026 ORSC")
        self.assertNotIn(
            query({"action": "buildingReport", "facts": [wrong]})["findings"][0][
                "status"
            ],
            [MET, FAIL],
        )

    def test_links(self):
        rows = query({"action": "buildingInventory", "prefix": "M1505.5"})["locators"]
        by_kind = {r["kind"]: r for r in rows if r["identifier"] == "M1505.5"}
        self.assertEqual(
            set(by_kind["table"]["rules"]),
            {"homeExhaustCapacity", "homeExhaustPressure"},
        )
        self.assertEqual(by_kind["subsection"]["rules"], ["homeExhaustRating"])
        self.assertIn("exhaust", by_kind["table"]["gap"])
        self.assertEqual(by_kind["table"]["page"], 171)

    @unittest.skipUnless(
        importlib.util.find_spec("ifcopenshell"), "optional IFC dependency"
    )
    def test_fixture(self):
        packet = json.loads(MODEL.with_suffix(".json").read_text())
        expected = (
            [MET] * 7
            + [FAIL, FAIL, MET, FAIL, FAIL, FAIL, FAIL]
            + [MISSING, MET, FAIL]
            + [MET] * 4
            + [REVIEW, MET, OUT]
            + [MET] * 4
        )
        for mode in ("qualitative", "findings_only"):
            result = review(MODEL, packet, **{mode: True})
            self.assertEqual([r["status"] for r in result["findings"]], expected)
            self.assertNotIn("PRIVATE", json.dumps(result))
        a, b, c, d = packet["exhaustFanReviews"].values()
        a["servedSpace"] = b["servedSpace"]
        b["serviceConfirmed"] = False
        c["capacityMilliCfm"] = 999999
        d["flowErrorMilliCfm"] = True
        facts, _ = extract(MODEL, packet)
        rows = query({"action": "buildingReport", "facts": facts})["findings"]
        self.assertEqual([r["status"] for r in rows], [MISSING] * 28)
