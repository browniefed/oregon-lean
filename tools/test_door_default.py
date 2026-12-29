"""2026 ORSC glazed-door table selection and adjustment checks."""

import importlib.util
import json
import unittest
from pathlib import Path

from building_ifc import extract, review
from building_inventory import inventory
from law import query

MODEL = Path(__file__).parent / "fixtures" / "building" / "door-default.ifc"
MISSING, REVIEW, OUT = "missingEvidence", "requiresReview", "inapplicable"
MET, FAIL = "conditionMet", "conditionFailed"


def reading(value, error=0):
    return {"value": value, "error": error}


def fact(k, **overrides):
    return {
        "rule": "doorDefault" + k,
        "edition": "2026 ORSC",
        "subject": "PRIVATE-DOOR",
        "scopeConfirmed": True,
        "coverageConfirmed": True,
        "exceptionsCleared": True,
        "evidenceRef": "PRIVATE-SCHEDULE",
        "unit": "determination",
        "doorDefaultReview": {
            "recordRef": "PRIVATE-ROW",
            "recordConfirmed": True,
            "inventoryConfirmed": True,
            "productionBasisConfirmed": True,
            "defaultSelected": True,
            "alternateOrException": False,
            "installedCount": reading(500),
            "fractionBasisConfirmed": True,
            "glazingPpm": reading(350000),
            "selectedLite": "half",
            "gapUm": reading(9525),
            "gas": "argon",
            "selectedGas": "argon",
            "selectedGapUm": reading(9525),
            "coating": "lowE2",
            "emissivityPpm": reading(200000),
            "material": "foamCore",
            "thermalBreak": True,
            "conductivityMilli": reading(3600),
            "thicknessUm": reading(5334),
            "divider": "between",
            "dividerClearanceUm": reading(3175),
            "insulatedSpacer": True,
            "rowVerified": True,
            "baseMilliU": reading(250),
            "assignedMilliU": reading(230),
            **overrides,
        },
    }


class Default(unittest.TestCase):
    def test_selection(self):
        cases = [
            (fact("Lite"), MET),
            (fact("Lite", defaultSelected=False), OUT),
            (fact("Lite", alternateOrException=True), REVIEW),
            (fact("Lite", installedCount=reading(501)), REVIEW),
            (fact("Lite", installedCount=reading(500, 1)), REVIEW),
            (fact("Lite", fractionBasisConfirmed=False), MISSING),
            (fact("Lite", glazingPpm=reading(350000, 1)), REVIEW),
            (fact("Lite", glazingPpm=reading(350001)), FAIL),
            (fact("Lite", glazingPpm=reading(350001), selectedLite="full"), MET),
            (fact("Gap", gapUm=reading(9524), selectedGapUm=reading(6350)), MET),
            (fact("Gap", gapUm=reading(9525, 1)), REVIEW),
            (fact("Gap", gapUm=reading(6349)), REVIEW),
            (
                fact(
                    "Gap",
                    gas="krypton",
                    gapUm=reading(6350),
                    selectedGapUm=reading(12700),
                ),
                MET,
            ),
            (fact("Gap", gas="air"), FAIL),
            (fact("Gap", gas="PRIVATE"), REVIEW),
            (fact("Coating", coating="clear"), OUT),
            (fact("Coating", emissivityPpm=reading(200001)), FAIL),
            (fact("Coating", emissivityPpm=reading(200000, 1)), REVIEW),
            (fact("BreakMaterial", material="wood"), OUT),
            (fact("BreakMaterial", thicknessUm=reading(5333)), FAIL),
            (fact("BreakMaterial", conductivityMilli=reading(3600, 1)), REVIEW),
            (fact("Rating"), MET),
            (fact("Rating", rowVerified=False), MISSING),
            (fact("Rating", dividerClearanceUm=reading(3174)), REVIEW),
            (fact("Rating", assignedMilliU=reading(250)), FAIL),
            (fact("Rating", coating="lowE1"), REVIEW),
            (fact("Rating", selectedLite="full"), REVIEW),
            (fact("Rating", thermalBreak=False), REVIEW),
            (
                fact(
                    "Rating",
                    thermalBreak=False,
                    noBreakRouteConfirmed=True,
                    assignedMilliU=reading(290),
                ),
                MET,
            ),
            (
                fact(
                    "Rating",
                    thermalBreak=False,
                    noBreakRouteConfirmed=True,
                    assignedMilliU=reading(280),
                ),
                FAIL,
            ),
            (
                fact(
                    "Rating",
                    material="wood",
                    thermalBreak=None,
                    divider="trueDivided",
                    assignedMilliU=reading(260),
                ),
                MET,
            ),
            (
                fact(
                    "Rating",
                    glazingPpm=reading(350001),
                    selectedLite="full",
                    thermalBreak=False,
                    noBreakRouteConfirmed=True,
                    assignedMilliU=reading(280),
                ),
                MET,
            ),
        ]
        for action in ("buildingReport", "buildingNotice"):
            rows = query({"action": action, "facts": [f for f, _ in cases]})["findings"]
            self.assertEqual([r["status"] for r in rows], [s for _, s in cases])
            self.assertTrue(all(r["source"].endswith("#page=28") for r in rows))
            for field in ("PRIVATE", "baseMilliU", "assignedMilliU", "rowVerified"):
                self.assertNotIn(field, json.dumps(rows))

    def test_links(self):
        rows = inventory({"discipline": "residential", "prefix": "N1114.3(2)"})[
            "locators"
        ]
        self.assertEqual(
            [(r["marker"], len(r["rules"])) for r in rows],
            [("cross-reference", 0), ("heading", 5)],
        )

    @unittest.skipUnless(
        importlib.util.find_spec("ifcopenshell"), "optional IFC dependency"
    )
    def test_model(self):
        packet = json.loads(MODEL.with_suffix(".json").read_text())
        expected = (
            [MET] * 5
            + [FAIL] * 4
            + [MISSING]
            + [MET] * 4
            + [FAIL]
            + [REVIEW]
            + [MET] * 3
            + [REVIEW]
        )
        for mode in ("qualitative", "findings_only"):
            result = review(MODEL, packet, **{mode: True})
            self.assertEqual([r["status"] for r in result["findings"]], expected)
            self.assertNotIn("PRIVATE", json.dumps(result))
            self.assertNotIn("baseMilliU", json.dumps(result))
        first = next(iter(packet["doorDefaultReviews"]))
        packet["doorDefaultReviews"][first].pop("glazingErrorPpm")
        facts, trace = extract(MODEL, packet)
        self.assertIn("glazingProblem", trace["doorDefaultReviews"][first])
        rows = query({"action": "buildingReport", "facts": facts})["findings"]
        self.assertEqual(
            [r["status"] for r in rows[:5]], [MISSING, MET, MET, MET, MISSING]
        )
