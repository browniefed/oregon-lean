"""Claim-specific ORS 480.525 boundaries with public exports."""

import json
import unittest

from law import query


def reading(value, error=0):
    return {"value": value, "error": error}


MET, FAIL, MISSING, REVIEW, OUT = (
    "conditionMet",
    "conditionFailed",
    "missingEvidence",
    "requiresReview",
    "inapplicable",
)


class Exemptions(unittest.TestCase):
    def test_limits(self):
        facts, expected = [], []

        def check(rule, equipment, status, **data):
            record = {
                "recordRef": "PRIVATE-RATING",
                "recordConfirmed": True,
                "inventoryConfirmed": True,
                "claimConfirmed": True,
                "equipment": equipment,
                **data,
            }
            facts.append(
                {
                    "subject": "PRIVATE-VESSEL",
                    "evidenceRef": "PRIVATE-REPORT",
                    "coverageConfirmed": True,
                    "scopeConfirmed": True,
                    "exceptionsCleared": True,
                    "edition": "2025 ORS",
                    "unit": "determination",
                    "measured": 1,
                    "rule": "vessel" + rule,
                    "vesselReview": record,
                }
            )
            expected.append(status)

        low = {
            "operatingMilliPsig": reading(14999),
            "reliefSetMilliPsig": reading(15000),
            "workingLimitMilliPsig": reading(15000),
            "reliefDevice": True,
            "singleDevice": True,
        }
        for data, status in [
            ({}, MET),
            ({"operatingMilliPsig": reading(15000)}, FAIL),
            ({"operatingMilliPsig": reading(14999, 1)}, REVIEW),
            ({"workingLimitMilliPsig": reading(14999)}, FAIL),
            ({"workingLimitMilliPsig": reading(15000, 1)}, REVIEW),
            ({"reliefSetMilliPsig": reading(15001)}, FAIL),
            (
                {
                    "operatingMilliPsig": reading(5000),
                    "reliefSetMilliPsig": reading(50000),
                    "workingLimitMilliPsig": reading(100000),
                },
                FAIL,
            ),
            ({"reliefSetMilliPsig": None}, MISSING),
            ({"reliefDevice": False}, FAIL),
            ({"singleDevice": False}, REVIEW),
            ({"claimConfirmed": None}, MISSING),
            ({"claimConfirmed": False}, OUT),
        ]:
            check("LowPressure", "pressureVessel", status, **{**low, **data})
        heater = {
            "potableDesign": True,
            "waterOnly": True,
            "reliefApproved": True,
            "capacityMilliGal": reading(120000),
            "maxTempMilliF": reading(210000),
            "maxPressureMilliPsig": reading(150000),
            "inputBtuH": reading(200000),
        }
        check("Storage", "domesticHeater", MET, **heater)
        for key in (
            "capacityMilliGal",
            "maxTempMilliF",
            "maxPressureMilliPsig",
            "inputBtuH",
        ):
            check(
                "Storage",
                "domesticHeater",
                FAIL,
                **{**heater, key: reading(heater[key]["value"] + 1)}
            )
            check("Storage", "domesticHeater", MISSING, **{**heater, key: None})
        check("Storage", "PRIVATE-CLASS", REVIEW, **heater)
        check("Instantaneous", "domesticHeater", FAIL, onDemand=True, noStorage=False)
        check("Instantaneous", "domesticHeater", MISSING, onDemand=True)
        small = {
            "volumeMilliFt3": reading(1501),
            "operatingMilliPsig": reading(150000),
            "maximumSettingMilliPsig": reading(150000),
            "reliefDevice": True,
            "asmeApproved": True,
        }
        check("Small", "pressureVessel", MET, **small)
        check(
            "Assembly",
            "pressureVessel",
            FAIL,
            publicAssembly=True,
            boardAction=False,
            **small
        )
        check(
            "Assembly",
            "pressureVessel",
            REVIEW,
            publicAssembly=True,
            boardAction=True,
            **small
        )
        farm = {"farm": True, "solelyAgricultural": True}
        check("FarmTank", "airTank", MET, **farm)
        check(
            "FarmBoiler",
            "boiler",
            MET,
            greenhouse=False,
            operatingMilliPsig=reading(15000),
            **farm
        )
        check("FarmBoiler", "boiler", FAIL, greenhouse=True, **farm)
        for action in ("buildingNotice", "buildingReport"):
            rows = query({"action": action, "facts": facts})["findings"]
            self.assertNotIn("PRIVATE", json.dumps(rows))
            self.assertEqual([r["status"] for r in rows], expected)
            self.assertIn("480.525", rows[0]["citation"])

    def test_authority(self):
        result = query(
            {
                "action": "buildingInventory",
                "discipline": "boiler",
                "prefix": "ORS 480.525",
            }
        )
        self.assertEqual(len(result["locators"]), 7)
        for row in result["locators"]:
            self.assertEqual(row["scope"], "partial")
            self.assertIn("ors480.html", result["sources"][row["source"]])
