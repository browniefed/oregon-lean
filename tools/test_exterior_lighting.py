"""Direct and IFC regression cases for 2025 OEESC exteriorLighting."""

import importlib.util
import json
import unittest
from pathlib import Path

from building_ifc import extract, review
from law import query

MODEL = Path(__file__).parent / "fixtures/building/exterior-lighting.ifc"
MET, FAIL = "conditionMet", "conditionFailed"
MISSING, REVIEW, OUT = "missingEvidence", "requiresReview", "inapplicable"


def reading(value, error=0):
    return {"value": value, "error": error}


def fact(kind, **changes):
    return {
        "rule": "exteriorLight" + kind,
        "edition": "2025 OEESC",
        "subject": "PRIVATE-SPACE",
        "unit": "determination",
        "evidenceRef": "PRIVATE-SURVEY",
        "coverageConfirmed": True,
        "scopeConfirmed": True,
        "exceptionsCleared": True,
        "exteriorLightingReview": {
            "recordConfirmed": True,
            "recordRef": "PRIVATE-RECORD",
            "inventoryConfirmed": True,
            "newBuilding": True,
            "methodConfirmed": True,
            "alternateOrException": False,
            "entireZoneConfirmed": True,
            "singleExteriorUseConfirmed": True,
            "separateFromInteriorConfirmed": True,
            "areaBasisConfirmed": True,
            "areaType": "plaza",
            "fixtureCount": 1,
            "areaMm2": reading(92903040),
            "baseAllowanceClaimed": False,
            "inputMilliW": reading(30000),
            **changes,
        },
    }


class ExteriorLighting(unittest.TestCase):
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
        for row in packet["exteriorLightingReviews"].values():
            del row["errorUm"]
        facts, _ = extract(MODEL, packet)
        self.assertTrue(facts)
        self.compare([(f, MISSING) for f in facts])

    expected = (
        MET,
        MET,
        MET,
        OUT,
        FAIL,
        FAIL,
        FAIL,
        OUT,
        MET,
        MET,
        OUT,
        MET,
        FAIL,
        FAIL,
        OUT,
        FAIL,
        MET,
        MET,
        MET,
        OUT,
        FAIL,
        FAIL,
        FAIL,
        OUT,
    )

    def test_derived_quantities(self):
        if not importlib.util.find_spec("ifcopenshell"):
            self.skipTest("optional IFC dependency")
        packet = json.loads(MODEL.with_suffix(".json").read_text())
        facts, _ = extract(MODEL, packet)
        parking = facts[8]["exteriorLightingReview"]
        self.assertEqual(parking["mountingHeightUm"], reading(6000000, 1))
        self.assertEqual(parking["areaMm2"]["value"], 100000000)
        self.assertEqual(
            facts[16]["exteriorLightingReview"]["areaMm2"]["value"], 90000000
        )
        entry = packet["exteriorLightingReviews"][facts[8]["subject"]]
        for change in (
            {"mountPointsConfirmed": False},
            {"mountingHeightUm": 123},
            {"inputMilliW": 4},
            {"fixtures": []},
        ):
            altered = {**entry, **change}
            packet["exteriorLightingReviews"][facts[8]["subject"]] = altered
            rows, _ = extract(MODEL, packet)
            self.assertTrue(all(not row["coverageConfirmed"] for row in rows[8:12]))
            self.assertTrue(rows[12]["coverageConfirmed"])

    def test_limits_and_exceptions(self):
        cases = [
            (fact("Power", baseAllowanceClaimed=True), REVIEW),
            (fact("Power", areaType="stairs"), OUT),
            (fact("Power", areaType="entryDoors"), REVIEW),
            (fact("Daylight", daylightShutoff=True), MET),
            (fact("Daylight", daylightShutoff=False), FAIL),
            (fact("Daylight", newBuilding=False), REVIEW),
            (fact("Daylight", separateFromInteriorConfirmed=False), MISSING),
        ]
        for area, limit in [
            ("facade", 100000),
            ("walkway", 70000),
            ("landscape", 36000),
            ("drive", 37000),
            ("unlisted", 200000),
        ]:
            for delta, error, status in [
                (-1, 0, MET),
                (0, 0, REVIEW),
                (1, 0, FAIL),
                (1, 1, REVIEW),
            ]:
                cases.append(
                    (
                        fact(
                            "Power",
                            areaType=area,
                            inputMilliW=reading(limit + delta, error),
                        ),
                        status,
                    )
                )
        for height, error, status in [
            (7620000, 0, MET),
            (7620000, 1, REVIEW),
            (7620001, 0, OUT),
            (0, 0, MISSING),
        ]:
            cases.append(
                (
                    fact(
                        "ParkingMotion",
                        areaType="parkingLot",
                        occupancyControl=True,
                        mountingHeightUm=reading(height, error),
                        inactiveInputMilliW=reading(15000),
                        timeoutSeconds=reading(900),
                    ),
                    status,
                )
            )
        for n, error, status in [
            (7500, 0, MET),
            (7500, 1, REVIEW),
            (7501, 0, FAIL),
            (30001, 0, REVIEW),
        ]:
            cases.append(
                (
                    fact(
                        "Nonoperating",
                        nonoperatingShutoff=False,
                        nonoperatingReductionControl=True,
                        nonoperatingInputMilliW=reading(n, error),
                    ),
                    status,
                )
            )
        cases.append(
            (fact("Nonoperating", fixtureCount=2, nonoperatingShutoff=True), MISSING)
        )
        self.compare(cases)
