"""The reviewed width axis and street parking policy control the comparison."""

import importlib.util
import json
import unittest
from pathlib import Path

from building_ifc import extract, review
from law import query

MODEL = Path(__file__).parent / "fixtures/building/park-extent.ifc"
MISSING, REVIEW, OUT = "missingEvidence", "requiresReview", "inapplicable"
MET, FAIL = "conditionMet", "conditionFailed"


def fact(rule, **changes):
    return {
        "rule": "parkExtent" + rule,
        "edition": "2025 ORS",
        "subject": "PRIVATE-SEGMENT",
        "evidenceRef": "PRIVATE-RECORD",
        "scopeConfirmed": True,
        "coverageConfirmed": True,
        "exceptionsCleared": True,
        "unit": "determination",
        "parkExtentReview": {
            "recordRef": "PRIVATE-SURVEY",
            "recordConfirmed": True,
            "inventoryConfirmed": True,
            "parkScope": True,
            "alternateOrException": False,
            "constructionCovered": True,
            "kind": "space" if rule.startswith("Space") else "street",
            **changes,
        },
    }


class Extent(unittest.TestCase):
    def test_thresholds(self):
        cases = [
            (fact("StreetWidth", widthUm={"value": 10000000, "error": 0}), MISSING),
            (fact("Surface", hardSurface=True), MISSING),
            (fact("Traffic", openToTraffic=False, unobstructed=True), FAIL),
            (fact("SpaceWidth", kind="street"), OUT),
            (fact("SpaceLength", kind="PRIVATE"), REVIEW),
            (fact("SpaceLength", alternateOrException=True), REVIEW),
            (fact("SpaceLength", constructionCovered=False), OUT),
        ]
        for rule, limit, parking in [
            ("StreetWidth", 6096000, False),
            ("StreetWidth", 9144000, True),
            ("SpaceWidth", 9144000, None),
            ("SpaceLength", 12192000, None),
        ]:
            field = "lengthUm" if rule == "SpaceLength" else "widthUm"
            for delta, error, status in [
                (-1, 0, FAIL),
                (-1, 1, REVIEW),
                (0, 1, REVIEW),
                (0, 0, MET),
                (1, 1, MET),
            ]:
                cases.append(
                    (
                        fact(
                            rule,
                            parkingPermitted=parking,
                            **{field: {"value": limit + delta, "error": error}}
                        ),
                        status,
                    )
                )
        for action in ("buildingReport", "buildingNotice"):
            response = query({"action": action, "facts": [f for f, _ in cases]})
            self.assertEqual(
                [r["status"] for r in response["findings"]], [s for _, s in cases]
            )
            self.assertNotIn("PRIVATE", json.dumps(response))

    def test_links(self):
        rows = query({"action": "buildingInventory", "prefix": "ORS 446.100"})[
            "locators"
        ]
        self.assertEqual(
            set(rows[0]["rules"]), {"parkExtentSpaceWidth", "parkExtentSpaceLength"}
        )

    @unittest.skipUnless(
        importlib.util.find_spec("ifcopenshell"), "optional IFC dependency"
    )
    def test_model(self):
        packet = json.loads(MODEL.with_suffix(".json").read_text())
        expected = (
            [MET] * 3
            + [OUT] * 2
            + [FAIL] * 3
            + [OUT] * 5
            + [MET] * 2
            + [OUT] * 3
            + [FAIL] * 2
            + [OUT] * 3
            + [REVIEW] * 2
        )
        for mode in ("qualitative", "findings_only"):
            result = review(MODEL, packet, **{mode: True})
            self.assertEqual([row["status"] for row in result["findings"]], expected)
            self.assertNotIn("PRIVATE", json.dumps(result))
        first, second, third, fourth, last = packet["parkExtentReviews"].values()
        first.pop("widthAxis")
        second["boundary"] = first["boundary"]
        third["lengthUm"] = 100000000
        fourth["boundaryConfirmed"] = False
        last["distanceErrorUm"] = True
        facts, _ = extract(MODEL, packet)
        rows = query({"action": "buildingReport", "facts": facts})["findings"]
        self.assertEqual([r["status"] for r in rows], [MISSING] * 25)
