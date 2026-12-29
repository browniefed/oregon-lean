"""A local decision cannot substitute for an unrelated project or edition."""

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


class Alternative(unittest.TestCase):
    def test_decision(self):
        record = {
            "recordRef": "PRIVATE-DECISION",
            "recordConfirmed": True,
            "inventoryConfirmed": True,
            "decision": "approved",
            "alternative": True,
            "rulingUnresolved": False,
            "prohibited": False,
            "authorityConfirmed": True,
            "sameUse": True,
            "codeIntent": True,
            "satisfactory": True,
            "quality": True,
            "strength": True,
            "effectiveness": True,
            "fireResistance": True,
            "durability": True,
            "safety": True,
        }
        expected, facts = [], []
        for rule, edition in [
            ("altMechanical", "2025 OMSC"),
            ("altResidential", "2023 ORSC"),
            ("altStructural", "2025 OSSC"),
        ]:
            for changes, status in [
                ({}, MET),
                ({"decision": "denied"}, FAIL),
                ({"prohibited": True}, FAIL),
                ({"prohibited": None}, MISSING),
                ({"alternative": False}, OUT),
                ({"rulingUnresolved": True}, REVIEW),
                ({"sameUse": False}, MISSING),
                ({"codeEdition": "2026 ORSC"}, REVIEW),
                ({"decision": "PRIVATE-PENDING"}, REVIEW),
                ({"authorityConfirmed": False}, MISSING),
                ({"safety": None}, MISSING),
                ({"fireResistance": False}, REVIEW),
            ]:
                expected.append(status)
                facts.append(
                    {
                        "subject": "PRIVATE-PROJECT",
                        "evidenceRef": "PRIVATE-DOCUMENT",
                        "edition": edition,
                        "scopeConfirmed": True,
                        "exceptionsCleared": True,
                        "coverageConfirmed": True,
                        "measured": 1,
                        "unit": "determination",
                        "rule": rule,
                        "alternativeApprovalReview": {
                            **record,
                            "codeEdition": edition,
                            **changes,
                        },
                    }
                )
        for action in ["buildingReport", "buildingNotice"]:
            rows = query({"action": action, "facts": facts})["findings"]
            self.assertEqual([r["status"] for r in rows], expected)
            self.assertNotIn("PRIVATE", json.dumps(rows))
            self.assertTrue(all("94-05" in r["citation"] for r in rows))

    def test_discipline_links(self):
        for area in ("structural", "mechanical", "residential"):
            inventory = query(
                {
                    "action": "buildingInventory",
                    "discipline": area,
                    "prefix": "BCD interpretation 94-05 ",
                }
            )
            self.assertEqual(
                [r["rules"] for r in inventory["locators"]], [["alt" + area.title()]]
            )
