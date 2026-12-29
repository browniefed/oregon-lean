"""Direct and IFC regression cases for 2025 OEESC roomLighting."""

import importlib.util
import json
import unittest
from pathlib import Path

from building_ifc import extract, review
from law import query

MODEL = Path(__file__).parent / "fixtures/building/room-lighting.ifc"
MET, FAIL = "conditionMet", "conditionFailed"
MISSING, REVIEW, OUT = "missingEvidence", "requiresReview", "inapplicable"


def reading(value, error=0):
    return {"value": value, "error": error}


def fact(kind, **changes):
    return {
        "rule": "roomLight" + kind,
        "edition": "2025 OEESC",
        "subject": "PRIVATE-SPACE",
        "unit": "determination",
        "evidenceRef": "PRIVATE-SURVEY",
        "coverageConfirmed": True,
        "scopeConfirmed": True,
        "exceptionsCleared": True,
        "roomLightingReview": {
            "recordConfirmed": True,
            "recordRef": "PRIVATE-RECORD",
            "inventoryConfirmed": True,
            "newBuilding": True,
            "methodConfirmed": True,
            "alternateOrException": False,
            "areaConfirmed": True,
            "useClass": next(
                use
                for use in ("office", "retail", "school")
                if kind.lower().startswith(use)
            ),
            "room": "office",
            "areaMm2": reading(13935456),
            "inputMilliW": reading(3000),
            "fixtureCount": 1,
            **changes,
        },
    }


class RoomLighting(unittest.TestCase):
    def compare(self, cases):
        for action in ("buildingReport", "buildingNotice"):
            result = query({"action": action, "facts": [f for f, _ in cases]})
            self.assertEqual(
                [row["status"] for row in result["findings"]], [v for _, v in cases]
            )
            self.assertNotIn("PRIVATE", json.dumps(result))

    @unittest.skipUnless(
        importlib.util.find_spec("ifcopenshell"), "optional IFC dependency"
    )
    def test_fixture(self):
        packet = json.loads(MODEL.with_suffix(".json").read_text())
        for mode in ("qualitative", "findings_only"):
            result = review(MODEL, packet, **{mode: True})
            self.assertEqual(
                [r["status"] for r in result["findings"]], list(self.expected)
            )
            self.assertNotIn("PRIVATE", json.dumps(result))
        for row in packet["roomLightingReviews"].values():
            del row["errorUm"]
        facts, _ = extract(MODEL, packet)
        self.assertTrue(facts)
        self.compare([(f, MISSING) for f in facts])

    expected = tuple(
        status if ch == "x" else OUT
        for group in (
            "xxx--",
            "x--x-",
            "----x",
            "x-xx--",
            "x---x-",
            "-----x",
            "xx-x--",
            "xx--",
            "x-x-",
            "---x",
        )
        for status in (MET, FAIL)
        for ch in group
    )

    def test_control_sequences(self):
        cases = []
        for use in ("Office", "Retail", "School"):

            def check(kind, status, use=use, **options):
                cases.append((fact(use + kind, **options), status))

            check("Shutoff", MET, automaticSpaceOff=False)
            check("Shutoff", MET, automaticSpaceOff=True, inputMilliW=reading(3000, 1))
            check(
                "Shutoff", REVIEW, automaticSpaceOff=False, inputMilliW=reading(3000, 1)
            )
            check("Shutoff", FAIL, automaticSpaceOff=False, inputMilliW=reading(3001))
            check("Shutoff", MISSING, inputMilliW=reading(3001))
            check("Shutoff", MISSING, inventoryConfirmed=False)
            check("Shutoff", MISSING, fixtureCount=0)
            check("Shutoff", MISSING, areaConfirmed=False)
            check("Shutoff", REVIEW, alternateOrException=True)
            check("Shutoff", REVIEW, newBuilding=False)
            check("Shutoff", REVIEW, room="uncoveredGarage")
            check("Shutoff", OUT, room="coveredGarage")
            check("Sensor", FAIL, sensorMode="auto")
            check("Sensor", FAIL, sensorMode="none", inputMilliW=reading(1))
            check("Sensor", MET, sensorMode="manual")
            check("Sensor", MET, sensorMode="auto", room="restroom")
            check("Sensor", REVIEW, sensorMode="mixed")
            check("Sensor", MISSING)
            timed = {
                "sensorMode": "manual",
                "reductionBps": reading(5000),
                "delaySeconds": reading(900),
            }
            for area, error, status in [
                (334450944, 0, MET),
                (334450945, 0, FAIL),
                (334450944, 1, REVIEW),
            ]:
                check(
                    "Garage",
                    status,
                    room="coveredGarage",
                    singleDeviceConfirmed=True,
                    areaMm2=reading(area, error),
                    **timed
                )
            check("Garage", MISSING, room="coveredGarage", **timed)
            for delay, error, status in [
                (900, 0, MET),
                (901, 0, FAIL),
                (900, 1, REVIEW),
            ]:
                check(
                    "Travel",
                    status,
                    room="stair",
                    buildingVacancyOff=True,
                    **{**timed, "delaySeconds": reading(delay, error)}
                )
            check("Travel", FAIL, room="corridor", buildingVacancyOff=False, **timed)
            check(
                "Travel",
                MISSING,
                room="corridor",
                buildingVacancyOff=True,
                **{**timed, "reductionBps": reading(10001)}
            )
        for area, error, status in [
            (13935456, 0, FAIL),
            (13935457, 0, MET),
            (13935456, 1, REVIEW),
        ]:
            cases.append(
                (
                    fact(
                        "OfficeSensor", sensorMode="auto", areaMm2=reading(area, error)
                    ),
                    status,
                )
            )
        for rule, limit, options in [
            ("OfficeManual", 5000, {"manualOff": True}),
            (
                "RetailSales",
                7500,
                {"room": "sales", "salesAutomatic": True, "otherLightingOff": True},
            ),
        ]:
            for delta, error, status in [(0, 0, MET), (-1, 0, FAIL), (0, 1, REVIEW)]:
                cases.append(
                    (
                        fact(
                            rule, reductionBps=reading(limit + delta, error), **options
                        ),
                        status,
                    )
                )
        self.compare(
            cases
            + [
                (fact("RetailDaylight", toplighting=False), OUT),
                (
                    fact(
                        "RetailDaylight",
                        room="dressing",
                        toplighting=True,
                        continuousDimming=False,
                    ),
                    FAIL,
                ),
                (fact("RetailDaylight", toplighting=True, continuousDimming=True), MET),
                (fact("OfficeManual", manualOff=False), FAIL),
                (fact("OfficeSensor", useClass="retail"), REVIEW),
                (fact("RetailSensor", room="stock", sensorMode="auto"), MET),
                (fact("RetailSensor", room="storage", sensorMode="auto"), FAIL),
                (fact("SchoolSensor", room="gym", sensorMode="auto"), MET),
                (fact("SchoolSensor", room="library", sensorMode="auto"), FAIL),
            ]
        )

    @unittest.skipUnless(
        importlib.util.find_spec("ifcopenshell"), "optional IFC dependency"
    )
    def test_survey_integrity(self):
        packet = json.loads(MODEL.with_suffix(".json").read_text())
        entries = packet["roomLightingReviews"]
        first, second = list(entries)[:2]
        base = entries[first]
        facts, _ = extract(MODEL, packet)
        room = facts[0]["roomLightingReview"]
        self.assertEqual(room["areaMm2"]["value"], 12250000)
        self.assertEqual(room["inputMilliW"], reading(50000, 2))
        for amendment in (
            {"fixtures": []},
            {"fixtures": entries[second]["fixtures"]},
            {"fixtures": base["fixtures"] * 2},
            {"inputErrorMilliW": True},
            {"areaConfirmed": False},
            {"errorUm": -1},
            {"areaMm2": reading(1)},
            {"inputMilliW": reading(1)},
            {"fixturesConfirmed": False},
        ):
            entries[first] = {**base, **amendment}
            facts, _ = extract(MODEL, packet)
            for fact_row in facts[:5]:
                self.assertEqual(fact_row["subject"], first)
                self.assertFalse(fact_row["coverageConfirmed"])
                self.assertNotIn("inputMilliW", fact_row["roomLightingReview"])
            self.assertEqual(facts[5]["subject"], second)
            self.assertTrue(facts[5]["coverageConfirmed"])
            self.assertIn("roomLightingReview", facts[5])
