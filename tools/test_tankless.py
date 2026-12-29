"""BCD 14-01. Isolated and potable combination heating circuits use different evidence."""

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


class Tankless(unittest.TestCase):
    def test_permit_scope(self):
        base = {
            "recordRef": "PRIVATE-SCHEDULE",
            "recordConfirmed": True,
            "inventoryConfirmed": True,
            "instantaneous": True,
            "heatedStorage": False,
            "domesticPotable": True,
            "spaceHeating": True,
            "fuel": "gas",
            "loop": "nonpotable",
            "plumbingCoverage": True,
            "mechanicalCoverage": True,
            "loopMechanicalCoverage": False,
            "isolationApproved": True,
        }
        facts, expected = [], []
        for edit, statuses in [
            ({}, [MET, MET, OUT, FAIL, MET]),
            ({"isolationApproved": False}, [MET, MET, OUT, REVIEW, FAIL]),
            ({"isolationApproved": None}, [MET, MET, OUT, MISSING, MISSING]),
            (
                {"loop": "potable", "loopPlumbingCoverage": False},
                [MET, MET, FAIL, OUT, OUT],
            ),
            ({"loop": "PRIVATE"}, [MET, MET, REVIEW, REVIEW, REVIEW]),
            ({"fuel": "electric"}, [MET, OUT, OUT, REVIEW, MET]),
            ({"spaceHeating": False}, [MET, MET, OUT, OUT, OUT]),
            ({"spaceHeating": False, "fuel": "electric"}, [MET, OUT, OUT, OUT, OUT]),
            ({"domesticPotable": False}, [OUT] * 5),
            ({"instantaneous": False}, [OUT] * 5),
            ({"heatedStorage": True}, [REVIEW] * 5),
            ({"heatedStorage": None}, [MISSING] * 5),
            ({"inventoryConfirmed": False}, [MISSING] * 5),
        ]:
            for check in (
                "Domestic",
                "Combustion",
                "PotableLoop",
                "IsolatedLoop",
                "Backflow",
            ):
                facts.append(
                    {
                        "rule": "tankless" + check,
                        "subject": "PRIVATE-UNIT",
                        "edition": "2026 OPSC",
                        "scopeConfirmed": True,
                        "exceptionsCleared": True,
                        "unit": "determination",
                        "coverageConfirmed": True,
                        "measured": 1,
                        "evidenceRef": "PRIVATE-WORK",
                        "tanklessReview": {**base, **edit},
                    }
                )
            expected.extend(statuses)
        for action in ("buildingReport", "buildingNotice"):
            rows = query({"action": action, "facts": facts})["findings"]
            self.assertNotIn("PRIVATE", json.dumps(rows))
            self.assertEqual([r["status"] for r in rows], expected)
            self.assertTrue(all("14-01" in r["citation"] for r in rows))
