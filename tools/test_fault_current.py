"""Non-dwelling service equipment evidence for OESC 110.24."""

import importlib.util
import json
import unittest
from pathlib import Path

from building_ifc import extract, review
from building_inventory import inventory
from law import query

MODEL = Path(__file__).parent / "fixtures" / "building" / "service-current.ifc"
MET, FAIL = "conditionMet", "conditionFailed"
MISSING, REVIEW, OUT = "missingEvidence", "requiresReview", "inapplicable"
FIELDS = {
    "serviceCurrentMarking": (
        "faultCurrentMarked",
        "markingLegible",
        "calculationDateMarked",
        "marking11021BAttested",
    ),
    "serviceCurrentDocumentation": ("calculationDocumented", "calculationAvailable"),
    "serviceCurrentModification": (
        "faultCurrentReverified",
        "ratingsSufficientAttested",
        "markingReflectsCurrentValue",
    ),
}


class ServiceCurrent(unittest.TestCase):
    def test_claims(self):
        facts, expected = [], []
        for rule, keys in FIELDS.items():
            record = {
                "recordRef": "PRIVATE-FILE",
                "recordConfirmed": True,
                "inventoryConfirmed": True,
                "scope11024Confirmed": True,
                "temporaryService": False,
                "utilityValueUsed": False,
                "modificationAffectsFaultCurrent": True,
                **dict.fromkeys(keys, True),
            }
            changes = [
                ({}, MET),
                ({"temporaryService": True}, REVIEW),
                ({"temporaryService": None}, MISSING),
                ({"scope11024Confirmed": False}, OUT),
                ({"scope11024Confirmed": None}, MISSING),
                ({"inventoryConfirmed": False}, MISSING),
                ({"recordConfirmed": None}, MISSING),
            ]
            for field in keys:
                changes.extend([({field: False}, FAIL), ({field: None}, MISSING)])
            if rule == "serviceCurrentModification":
                changes.extend(
                    [
                        ({"modificationAffectsFaultCurrent": False}, OUT),
                        ({"modificationAffectsFaultCurrent": None}, MISSING),
                        (
                            {
                                "exception11024BClaimed": True,
                                "ratingsSufficientAttested": False,
                            },
                            FAIL,
                        ),
                        ({"faultCurrentMarked": False}, REVIEW),
                    ]
                )
            else:
                changes.extend(
                    [
                        ({"utilityValueUsed": True}, REVIEW),
                        ({"utilityValueUsed": None}, MISSING),
                    ]
                )
            for update, status in changes:
                facts.append(
                    {
                        "rule": rule,
                        "edition": "2026 OESC",
                        "subject": "PRIVATE-BOARD",
                        "coverageConfirmed": True,
                        "evidenceRef": "PRIVATE-INSPECTION",
                        "scopeConfirmed": True,
                        "exceptionsCleared": True,
                        "unit": "determination",
                        "faultCurrentReview": {**record, **update},
                    }
                )
                expected.append(status)
        for action in ("buildingNotice", "buildingReport"):
            rows = query({"action": action, "facts": facts})["findings"]
            self.assertNotIn("PRIVATE", json.dumps(rows))
            self.assertEqual([r["status"] for r in rows], expected)
            self.assertTrue(all(r["source"].endswith("#page=3") for r in rows))

    def test_locator(self):
        locators = inventory({"discipline": "electrical", "prefix": "110.24"})[
            "locators"
        ]
        self.assertEqual(
            [r["identifier"] for r in locators], ["110.24(A)", "110.24(B)"]
        )
        self.assertCountEqual([k for r in locators for k in r["rules"]], FIELDS)

    @unittest.skipUnless(
        importlib.util.find_spec("ifcopenshell"), "optional IFC dependency"
    )
    def test_distribution_boards(self):
        packet = json.loads(MODEL.with_suffix(".json").read_text())
        facts, trace = extract(MODEL, packet)
        self.assertEqual(len(trace["faultCurrentReviews"]), 2)
        self.assertEqual(sum(f["rule"] in FIELDS for f in facts), 6)
        for mode in ({"qualitative": True}, {"findings_only": True}):
            rows = review(MODEL, packet, **mode)["findings"]
            self.assertEqual(
                [r["status"] for r in rows if r["rule"] in FIELDS],
                [MET] * 3 + [FAIL] * 3,
            )
            self.assertEqual(
                [r["status"] for r in rows if r["rule"] == "panelDepth"], [MISSING] * 2
            )
            public = json.dumps(rows)
            for token in [*packet["faultCurrentReviews"], packet["sha256"], "PRIVATE"]:
                self.assertNotIn(token, public)
