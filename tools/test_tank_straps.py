"""Storage heater hardware checks depend on the reviewed method and exceptions."""

import json
import unittest

from law import query

MET, FAIL, MISSING, REVIEW, OUT = (
    "conditionMet",
    "conditionFailed",
    "missingEvidence",
    "requiresReview",
    "inapplicable",
)


class Connectors(unittest.TestCase):
    def test_detail(self):
        base = {
            "recordRef": "PRIVATE-TANK",
            "recordConfirmed": True,
            "inventoryConfirmed": True,
            "dwelling": "townhouse",
            "seismicCategory": "C",
            "service": "storageHeater",
            "restraint": "straps",
            "bcdStrapMethod": True,
            "metalOrEquivalent": True,
            "washersVerified": True,
            "connector": "woodScrew12",
            "minPenetrationUm": {"value": 38100, "error": 0},
            "minAnchorLengthUm": {"value": 38099, "error": 0},
        }
        facts, expected = [], []
        for change, statuses in [
            ({}, [MET, MET, MET, OUT]),
            ({"connector": "concreteAnchorQuarter"}, [MET, MET, OUT, FAIL]),
            ({"connector": "other"}, [MET, MET, REVIEW, REVIEW]),
            (
                {"minPenetrationUm": {"value": 38100, "error": 1}},
                [MET, MET, REVIEW, OUT],
            ),
            ({"minPenetrationUm": {"value": 38098, "error": 1}}, [MET, MET, FAIL, OUT]),
            (
                {"washersVerified": None, "metalOrEquivalent": False},
                [FAIL, MISSING, MET, OUT],
            ),
            ({"bcdStrapMethod": None}, [MISSING] * 4),
            ({"bcdStrapMethod": False}, [OUT] * 4),
            ({"restraint": "anchor"}, [OUT] * 4),
            ({"restraint": "none"}, [REVIEW] * 4),
            ({"service": "instantaneous"}, [OUT] * 4),
            ({"dwelling": "oneOrTwoFamily"}, [OUT] * 4),
            ({"seismicCategory": "B"}, [OUT] * 4),
            ({"seismicCategory": "PRIVATE"}, [MISSING] * 4),
        ]:
            for check in (
                "StrapMaterial",
                "Washers",
                "WoodPenetration",
                "AnchorLength",
            ):
                facts.append(
                    {
                        "rule": "tank" + check,
                        "subject": "PRIVATE-TANK",
                        "edition": "2026 OPSC",
                        "scopeConfirmed": True,
                        "exceptionsCleared": True,
                        "coverageConfirmed": True,
                        "evidenceRef": "PRIVATE-RECORD",
                        "unit": "determination",
                        "measured": 1,
                        "plumbingSafetyReview": {**base, **change},
                    }
                )
            expected.extend(statuses)
        for action in ("buildingReport", "buildingNotice"):
            rows = query({"action": action, "facts": facts})["findings"]
            self.assertNotIn("PRIVATE", json.dumps(rows))
            self.assertEqual([r["status"] for r in rows], expected)
            self.assertTrue(all("15-03 (index 15-02)" in r["citation"] for r in rows))
            if action == "buildingReport":
                self.assertIn("adjustments", rows[7])

    def test_number_discrepancy(self):
        result = query(
            {"action": "buildingInventory", "prefix": "BCD interpretation 15-03 "}
        )
        (row,) = result["locators"]
        self.assertIn("record 58", row["source"])
        self.assertEqual(len(row["rules"]), 4)
        self.assertIn("15-02", result["sources"][row["source"]])
