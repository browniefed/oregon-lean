"""2023 ORSC scope of BCD 25-02 answer 1, including instruction-dependent fastening."""

import importlib.util
import json
import unittest
from pathlib import Path

from building_ifc import extract, review
from law import query

MODEL = Path(__file__).parent / "fixtures/building/outdoor-support.ifc"
MET, FAIL, MISSING, REVIEW, OUT = (
    "conditionMet",
    "conditionFailed",
    "missingEvidence",
    "requiresReview",
    "inapplicable",
)


class Support(unittest.TestCase):
    def test_boundaries(self):
        scope = {
            "recordRef": "PRIVATE-SITE",
            "recordConfirmed": True,
            "inventoryConfirmed": True,
            "outdoors": True,
            "groundSupported": True,
            "independentOfStructure": True,
            "supportProvided": True,
            "instructionsConfirmed": True,
            "attachmentRequired": True,
            "attachmentMatches": True,
        }
        base = {
            "edition": "2023 ORSC",
            "scopeConfirmed": True,
            "exceptionsCleared": True,
            "unit": "determination",
            "coverageConfirmed": True,
            "evidenceRef": "PRIVATE-WORK",
            "subject": "PRIVATE-UNIT",
            "measured": 1,
        }
        facts, expected = [], []
        for changes, pad, attachment in [
            ({}, MET, MET),
            ({"supportProvided": False}, FAIL, FAIL),
            ({"attachmentMatches": False}, MET, FAIL),
            ({"attachmentRequired": False, "attachmentMatches": None}, MET, OUT),
            ({"attachmentRequired": None}, MET, MISSING),
            ({"instructionsConfirmed": False}, MET, MISSING),
            ({"outdoors": False}, OUT, OUT),
            ({"groundSupported": False}, OUT, OUT),
            ({"independentOfStructure": False}, OUT, OUT),
            ({"independentOfStructure": None}, MISSING, MISSING),
            ({"supportProvided": None}, MISSING, MISSING),
            ({"recordRef": " "}, MISSING, MISSING),
            ({"inventoryConfirmed": False}, MISSING, MISSING),
        ]:
            for suffix, status in [("Support", pad), ("Attachment", attachment)]:
                facts.append(
                    {
                        **base,
                        "rule": "homeOutdoor" + suffix,
                        "outdoorSupportReview": {**scope, **changes},
                    }
                )
                expected.append(status)
        facts.append({**facts[0], "edition": "2026 ORSC"})
        expected.append(REVIEW)
        for action in ("buildingReport", "buildingNotice"):
            report = query({"action": action, "facts": facts})
            self.assertNotIn("PRIVATE", json.dumps(report))
            rows = report["findings"]
            self.assertEqual([r["status"] for r in rows], expected)
            self.assertIn("25-02", rows[0]["citation"])
            self.assertIn("instructions", rows[5]["nextStep"])

    @unittest.skipUnless(
        importlib.util.find_spec("ifcopenshell"), "optional IFC dependency"
    )
    def test_condenser_survey(self):
        meta = json.loads(MODEL.with_suffix(".json").read_text())
        rows = review(MODEL, meta, findings_only=True)["findings"]
        self.assertEqual([r["status"] for r in rows], [MET, MET, MET, FAIL, FAIL, OUT])
        self.assertNotIn("PRIVATE", json.dumps(rows))
        entries = meta["outdoorSupportReviews"]
        guid = next(iter(entries))
        entries[guid]["recordRef"] = "PRIVATE-WRONG"
        facts, trace = extract(MODEL, meta)
        self.assertIn("problem", trace["outdoorSupportReviews"][guid])
        findings = query({"action": "building", "facts": facts})["findings"]
        self.assertEqual(
            [r["status"] for r in findings], [MISSING, MISSING, MET, FAIL, FAIL, OUT]
        )

    @unittest.skipUnless(
        importlib.util.find_spec("ifcopenshell") and importlib.util.find_spec("pytest"),
        "IFC schema dependencies",
    )
    def test_schema(self):
        import ifcopenshell.validate

        logger = ifcopenshell.validate.json_logger()
        ifcopenshell.validate.validate(
            ifcopenshell.open(str(MODEL)), logger, express_rules=True
        )
        self.assertEqual(logger.statements, [])
