"""The park service rules use a separate edition from dwelling installation."""

import importlib.util
import json
import unittest
from pathlib import Path

from building_ifc import extract, review
from building_inventory import inventory
from law import query

MODEL = Path(__file__).parent / "fixtures" / "building" / "park-service.ifc"
MISSING, REVIEW, OUT = "missingEvidence", "requiresReview", "inapplicable"
MET, FAIL = "conditionMet", "conditionFailed"


def fact(kind, **values):
    return {
        "rule": "parkService" + kind,
        "edition": "2002 OMD&P",
        "subject": "PRIVATE-BREAKER",
        "scopeConfirmed": True,
        "coverageConfirmed": True,
        "exceptionsCleared": True,
        "evidenceRef": "PRIVATE-LOT",
        "unit": "determination",
        "parkServiceReview": {
            "recordRef": "PRIVATE-SURVEY",
            "recordConfirmed": True,
            "inventoryConfirmed": True,
            "parkScope": True,
            "work": "newPortion",
            "amendmentsConfirmed": True,
            "alternateOrException": False,
            **values,
        },
    }


class Service(unittest.TestCase):
    def test_conditions(self):
        cases = [
            (fact("Capacity"), MISSING),
            (fact("Capacity", serviceAmps=100), MET),
            (fact("Capacity", serviceAmps=99), FAIL),
            (fact("Capacity", serviceAmps=0), MISSING),
            (fact("Capacity", serviceAmps=99, work="existingPark"), REVIEW),
            (fact("Capacity", serviceAmps=100, work="PRIVATE"), REVIEW),
            (fact("Capacity", serviceAmps=100, amendmentsConfirmed=False), REVIEW),
            (fact("Capacity", serviceAmps=100, parkScope=False), OUT),
            (fact("Capacity", serviceAmps=100, alternateOrException=True), REVIEW),
            (fact("Accessory", accessoryConnection=True), MET),
            (fact("Accessory", accessoryConnection=False), FAIL),
            (fact("Accessory"), MISSING),
            (fact("Flood", floodHazard=False), OUT),
            (fact("Flood", floodHazard=True, datumConfirmed=False), REVIEW),
            (fact("Upgrade", work="newPark"), OUT),
            (fact("Upgrade", newerDwellingInOlderPark=False), OUT),
            (
                fact(
                    "Upgrade",
                    newerDwellingInOlderPark=True,
                    exceedsOriginalService=False,
                ),
                OUT,
            ),
        ]
        for value, error, state in [
            (0, 0, FAIL),
            (299999, 0, FAIL),
            (299999, 1, REVIEW),
            (300000, 0, REVIEW),
            (304799, 0, REVIEW),
            (304800, 1, REVIEW),
            (304800, 0, MET),
            (304801, 1, MET),
        ]:
            cases.append(
                (
                    fact(
                        "Flood",
                        floodHazard=True,
                        datumConfirmed=True,
                        minimumRiseUm={"value": value, "error": error},
                    ),
                    state,
                )
            )
        for switched, prior, state in [
            (False, False, REVIEW),
            (True, None, MISSING),
            (True, False, FAIL),
            (True, True, MET),
        ]:
            cases.append(
                (
                    fact(
                        "Upgrade",
                        work="existingPark",
                        newerDwellingInOlderPark=True,
                        exceedsOriginalService=True,
                        energized=switched,
                        upgradedBeforeEnergizing=prior,
                    ),
                    state,
                )
            )
        for action in ("buildingReport", "buildingNotice"):
            rows = query({"action": action, "facts": [f for f, _ in cases]})["findings"]
            self.assertEqual([r["status"] for r in rows], [s for _, s in cases])
            self.assertNotIn("PRIVATE", json.dumps(rows))
            self.assertTrue(
                all(
                    "10-4.2" in r["citation"] and r["source"].endswith("#page=287")
                    for r in rows
                )
            )

    def test_edition(self):
        result = inventory({"discipline": "manufactured", "prefix": "10-4.2"})
        linked = [row for row in result["locators"] if row["rules"]]
        self.assertEqual(
            [(r["source"], r["page"], len(r["rules"])) for r in linked],
            [("2002 OMD&P", 287, 4)],
        )
        wrong = fact("Capacity", serviceAmps=100)
        wrong["edition"] = "2010 OMDISC"
        result = query({"action": "buildingReport", "facts": [wrong]})
        self.assertNotIn(result["findings"][0]["status"], [MET, FAIL])

    @unittest.skipUnless(
        importlib.util.find_spec("ifcopenshell"), "optional IFC dependency"
    )
    def test_model(self):
        packet = json.loads(MODEL.with_suffix(".json").read_text())
        expected = (
            [MET] * 3
            + [OUT]
            + [FAIL] * 3
            + [OUT]
            + [REVIEW] * 3
            + [MET]
            + [REVIEW] * 3
            + [FAIL]
        )
        for mode in ("qualitative", "findings_only"):
            result = review(MODEL, packet, **{mode: True})
            self.assertEqual([r["status"] for r in result["findings"]], expected)
            self.assertNotIn("PRIVATE", json.dumps(result))
        first, second, *_ = packet["parkServiceReviews"].values()
        first["fixedServiceRatingConfirmed"] = False
        second["lot"] = first["lot"]
        facts, _ = extract(MODEL, packet)
        rows = query({"action": "buildingReport", "facts": facts})["findings"]
        self.assertEqual(
            [r["status"] for r in rows[:8]], [MISSING, MET, MET, OUT] + [MISSING] * 4
        )
