"""Keep the federal floor independent of equivalence and infeasibility decisions."""

import hashlib
import importlib.util
import json
import tempfile
import unittest
from pathlib import Path

from building_ifc import extract, review
from building_inventory import inventory
from law import query

MODEL = Path(__file__).parent / "fixtures/building/access-alternate.ifc"
MET, FAIL = "conditionMet", "conditionFailed"
MISSING, REVIEW, OUT = "missingEvidence", "requiresReview", "inapplicable"
EDITION = "2025 OSSC chapter 11"


def fact(kind, **changes):
    return {
        "rule": "accessAlt" + kind,
        "subject": "PRIVATE-SITE",
        "evidenceRef": "PRIVATE-REVIEW",
        "edition": EDITION,
        "scopeConfirmed": True,
        "exceptionsCleared": True,
        "coverageConfirmed": True,
        "unit": "determination",
        "accessAlternateReview": {
            "recordRef": "PRIVATE-REFERENCE",
            "recordConfirmed": True,
            "inventoryConfirmed": True,
            "chapterEleven": True,
            "alternateRequested": True,
            "technicalQuestion": True,
            "specialRuling": False,
            "alteration": True,
            "infeasibilityClaimed": True,
            "limitedProspect": True,
            "officialDecisionConfirmed": True,
            "equivalentFacilitation": True,
            "federalComparisonConfirmed": True,
            "adaBaselineMet": False,
            **changes,
        },
    }


class Alternate(unittest.TestCase):
    def test_scope(self):
        cases = [
            (fact("Equivalent"), MET),
            (fact("Floor"), FAIL),
            (fact("Floor", adaBaselineMet=None), MISSING),
            (
                fact("Floor", adaBaselineMet=True, federalComparisonConfirmed=False),
                MISSING,
            ),
            (fact("Equivalent", officialDecisionConfirmed=False), REVIEW),
            (fact("Equivalent", alternateRequested=False), OUT),
            (fact("Floor", technicalQuestion=False), OUT),
            (fact("Floor", chapterEleven=False), OUT),
            (fact("Floor", specialRuling=True), REVIEW),
            (fact("Grounds", alteration=False), OUT),
            (fact("Grounds", essentialFrameChange=True), MET),
            (fact("Grounds", essentialFrameChange=False), MISSING),
            (fact("Grounds", prohibitiveSiteConstraint=True), MET),
            (fact("Grounds", limitedProspect=False, essentialFrameChange=True), FAIL),
            (
                fact(
                    "Grounds",
                    essentialFrameChange=False,
                    prohibitiveSiteConstraint=False,
                ),
                FAIL,
            ),
            (
                fact("Feasible", infeasibilityConfirmed=False, maximumAccess=True),
                REVIEW,
            ),
            (
                fact("Feasible", infeasibilityConfirmed=True, maximumAccess=True),
                MISSING,
            ),
            (
                fact(
                    "Feasible",
                    infeasibilityConfirmed=True,
                    maximumAccess=True,
                    essentialFrameChange=False,
                    prohibitiveSiteConstraint=False,
                ),
                REVIEW,
            ),
            (
                fact("Statutes", statutesReviewed=True, stateDutiesPreserved=True),
                MISSING,
            ),
            (
                fact(
                    "Statutes",
                    statutesReviewed=True,
                    stateDutiesPreserved=False,
                    federalDutiesPreserved=True,
                ),
                FAIL,
            ),
        ]
        for action in ("buildingReport", "buildingNotice"):
            result = query({"action": action, "facts": [f for f, _ in cases]})
            self.assertEqual(
                [r["status"] for r in result["findings"]], [s for _, s in cases]
            )
            self.assertNotIn("PRIVATE", json.dumps(result))
            self.assertTrue(
                all("SAM 17-01" in r["citation"] for r in result["findings"])
            )

    def test_agency_record(self):
        result = inventory({"discipline": "accessibility", "prefix": "SAM 17-01"})
        counts = result["coverageByEdition"]["accessibility"][EDITION]
        self.assertEqual(
            counts["checksBySource"][
                "https://www.oregon.gov/bcd/codes-stand/Documents/sam-17-01-adastandards.pdf"
            ],
            5,
        )
        rows = result["locators"]
        self.assertEqual(len(rows), 5)
        for r in rows:
            self.assertIn("(record 19)", r["source"])
            self.assertTrue(
                result["sources"][r["source"]].endswith("/sam-17-01-adastandards.pdf")
            )
            self.assertEqual(r["scope"], "partial")
            self.assertIn(r["page"], [1, 2])
            self.assertEqual(len(r["rules"]), 1)

    @unittest.skipUnless(
        importlib.util.find_spec("ifcopenshell"), "optional IFC dependency"
    )
    def test_model(self):
        packet = json.loads(MODEL.with_suffix(".json").read_text())
        expected = [MET] * 5 + [FAIL] * 3 + [MET, FAIL] + [MET] * 3 + [FAIL, REVIEW]
        for mode in ("qualitative", "findings_only"):
            result = review(MODEL, packet, **{mode: True})
            self.assertEqual([r["status"] for r in result["findings"]], expected)
            self.assertNotIn("PRIVATE", json.dumps(result))
        facts = []
        with tempfile.TemporaryDirectory() as directory:
            path = Path(directory) / "review.ifc"
            for old, new in [
                ("'OregonAccessReview'", "'Other'"),
                ("(#21),#43", "(#21,#45),#43"),
                (
                    "'PRIVATE-BUILDING-45','OregonAccessReview'",
                    "'PRIVATE-BUILDING-21','OregonAccessReview'",
                ),
            ]:
                raw = MODEL.read_text().replace(old, new, 1).encode()
                self.assertNotEqual(raw, MODEL.read_bytes())
                path.write_bytes(raw)
                packet["sha256"] = hashlib.sha256(raw).hexdigest()
                facts.extend(extract(path, packet)[0][:5])
        rows = query({"action": "buildingReport", "facts": facts})["findings"]
        self.assertEqual([r["status"] for r in rows], [MISSING] * 15)
