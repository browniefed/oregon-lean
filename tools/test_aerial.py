"""D105.1 authority gates, trigger, hatch discrepancies and route isolation."""

import importlib.util
import json
import unittest
from pathlib import Path

from building_ifc import extract, review
from law import query

MODEL = Path(__file__).parent / "fixtures" / "building" / "aerial.ifc"
MISSING, REVIEW, OUT = "missingEvidence", "requiresReview", "inapplicable"
MET, FAIL = "conditionMet", "conditionFailed"


def reading(v, e=0):
    return {"value": v, "error": e}


def case(check="Exception", **changes):
    return {
        "rule": "pdxAerial" + check,
        "edition": "2026 PFC",
        "subject": "PRIVATE-BUILDING",
        "scopeConfirmed": True,
        "coverageConfirmed": True,
        "exceptionsCleared": True,
        "evidenceRef": "PRIVATE-SITE",
        "unit": "determination",
        "aerialReview": {
            "recordRef": "PRIVATE-SURVEY",
            "recordConfirmed": True,
            "inventoryConfirmed": True,
            "city": "Portland, OR",
            "adoptionConfirmed": True,
            "modification": "none",
            "rulingOrException": False,
            "gradePlaneConfirmed": True,
            "roofReferenceConfirmed": True,
            "heightUm": reading(9144001),
            "route": "exception",
            "sprinklerApproved": True,
            "combustibleConcealedAttic": False,
            "stairEnclosuresTwoHour": True,
            "slopeBasisConfirmed": True,
            "roofSlopeBp": reading(3300),
            "roofAccessFromAllStairs": True,
            "occupiedRoof": False,
            "topStoryDevice": True,
            "hatchMeasureConfirmed": True,
            "handrailClearUm": reading(762000),
            "hatchWidthUm": reading(914400),
            "hatchLengthUm": reading(2438400),
            "stairSignageConfirmed": True,
            "standpipesRequired": True,
            "roofStandpipe": True,
            **changes,
        },
    }


class Aerial(unittest.TestCase):
    def test_conditions(self):
        cases = [
            (case(), MET),
            (case(hatchWidthUm=reading(2600000)), REVIEW),
            (case(heightUm=reading(9144000)), OUT),
            (case(heightUm=reading(9144001, 1)), REVIEW),
            (case(heightUm=reading(9143999, 1)), OUT),
            (case(city="PRIVATE-CITY"), OUT),
            (case(adoptionConfirmed=False), REVIEW),
            (case(modification="PRIVATE-MOD"), REVIEW),
            (case(rulingOrException=True), REVIEW),
            (case(route="PRIVATE-ROUTE"), REVIEW),
            (case(route="aerial"), OUT),
            (case("Access"), OUT),
            (case("Access", route="aerial"), MISSING),
            (
                case(
                    "Access",
                    route="aerial",
                    aerialAccessApproved=True,
                    sprinklerApproved=False,
                ),
                MET,
            ),
            (case("Access", route="aerial", aerialAccessApproved=False), FAIL),
            (case("Slope", roofSlopeBp=reading(3301)), FAIL),
            (case(roofSlopeBp=reading(3300, 1)), REVIEW),
            (case(occupiedRoof=True), REVIEW),
            (case(topStoryDevice=False, occupiedRoof=None, hatchWidthUm=None), MET),
            (case(standpipesRequired=False, roofStandpipe=None), MET),
            (case(sprinklerApproved=False, roofStandpipe=None), FAIL),
            (case(roofStandpipe=None), MISSING),
            (case(handrailClearUm=reading(761999)), FAIL),
        ]
        for field in (
            "recordConfirmed",
            "inventoryConfirmed",
            "gradePlaneConfirmed",
            "roofReferenceConfirmed",
            "heightUm",
            "stairSignageConfirmed",
            "standpipesRequired",
            "sprinklerApproved",
            "topStoryDevice",
            "roofAccessFromAllStairs",
            "stairEnclosuresTwoHour",
            "combustibleConcealedAttic",
        ):
            cases.append((case(**{field: None}), MISSING))
        for name, a, b in (
            ("hatchWidthUm", 762000, 914400),
            ("hatchLengthUm", 2438000, 2438400),
        ):
            for size, status in ((a - 1, FAIL), (a, REVIEW), (b - 1, REVIEW), (b, MET)):
                for check in ("Hatch", "Exception"):
                    cases.append((case(check, **{name: reading(size)}), status))
            cases.append((case(**{name: reading(b, 1)}), REVIEW))
        for action in ("buildingReport", "buildingNotice"):
            rows = query({"action": action, "facts": [f for f, _ in cases]})["findings"]
            self.assertEqual([r["status"] for r in rows], [s for _, s in cases])
            self.assertNotIn("PRIVATE", json.dumps(rows))
            self.assertTrue(
                all(
                    "D105.1" in r["citation"] and r["source"].endswith("#page=31")
                    for r in rows
                )
            )

    @unittest.skipUnless(
        importlib.util.find_spec("ifcopenshell"), "optional IFC dependency"
    )
    def test_model(self):
        packet = json.loads(MODEL.with_suffix(".json").read_text())
        expected = (
            [MET]
            + [OUT] * 9
            + [FAIL]
            + [OUT] * 10
            + [MET] * 9
            + [OUT]
            + [FAIL] * 9
            + [REVIEW] * 10
            + [OUT] * 10
        )
        for mode in ("qualitative", "findings_only"):
            result = review(MODEL, packet, **{mode: True})
            self.assertEqual([r["status"] for r in result["findings"]], expected)
            self.assertNotIn("PRIVATE", json.dumps(result))
            self.assertNotIn(packet["sha256"], json.dumps(result))
        first = next(iter(packet["aerialReviews"]))
        packet["aerialReviews"][first]["heightSurveys"].pop()
        facts, trace = extract(MODEL, packet)
        self.assertIn("problem", trace["aerialReviews"][first])
        rows = query({"action": "buildingReport", "facts": facts})["findings"]
        self.assertEqual([r["status"] for r in rows], [MISSING] * 10 + expected[10:])
