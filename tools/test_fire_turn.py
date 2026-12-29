"""Portland D103.3 review gates, interval boundaries and IFC evidence."""

import importlib.util
import json
import unittest
from pathlib import Path

from building_ifc import extract, review
from law import query

MODEL = Path(__file__).parent / "fixtures/building/fire-turn.ifc"
MISSING, REVIEW, OUT = "missingEvidence", "requiresReview", "inapplicable"
MET, FAIL = "conditionMet", "conditionFailed"


def fact(edge, value, error, **changes):
    record = {
        "recordRef": "PRIVATE-ROAD",
        "recordConfirmed": True,
        "inventoryConfirmed": True,
        "city": "Portland, OR",
        "adoptionConfirmed": True,
        "minimumInterpretationConfirmed": True,
        "modification": "none",
        "roadStandardsCleared": True,
        "apparatusAccessRoad": True,
        "turnPresent": True,
        "rulingOrException": False,
        "centerConfirmed": True,
        "edgesConfirmed": True,
        "insideRadiusUm": {"value": 7620000, "error": 0},
        "outsideRadiusUm": {"value": 13716000, "error": 0},
    }
    record[edge + "RadiusUm"] = {"value": value, "error": error}
    record.update(changes)
    return {
        "rule": "pdxTurn" + edge.capitalize(),
        "edition": "2026 PFC",
        "subject": "PRIVATE-TURN",
        "evidenceRef": "PRIVATE-REFERENCE",
        "scopeConfirmed": True,
        "exceptionsCleared": True,
        "unit": "determination",
        "coverageConfirmed": True,
        "fireTurnReview": record,
    }


class Turn(unittest.TestCase):
    def test_boundaries(self):
        facts = []
        expected = []
        for edge, limit in [("inside", 7620000), ("outside", 13716000)]:
            for delta, error, status in [
                (-1, 0, FAIL),
                (-1, 1, REVIEW),
                (0, 1, REVIEW),
                (0, 0, MET),
                (1, 1, MET),
            ]:
                facts.append(fact(edge, limit + delta, error))
                expected.append(status)
            for key, negative, status in [
                ("city", "PRIVATE-CITY", OUT),
                ("turnPresent", False, OUT),
                ("apparatusAccessRoad", False, OUT),
                ("minimumInterpretationConfirmed", False, REVIEW),
                ("modification", "PRIVATE-EXCEPTION", REVIEW),
                ("adoptionConfirmed", False, REVIEW),
                ("rulingOrException", True, REVIEW),
                ("roadStandardsCleared", False, REVIEW),
                ("edgesConfirmed", False, REVIEW),
                ("centerConfirmed", False, REVIEW),
                ("recordConfirmed", False, MISSING),
                ("inventoryConfirmed", False, MISSING),
            ]:
                facts.append(fact(edge, limit - 1, 0, **{key: negative}))
                facts.append(fact(edge, limit, 0, **{key: None}))
                expected.extend([status, MISSING])
            facts.append(
                fact(edge, limit, 0, insideRadiusUm={"value": 15000000, "error": 0})
            )
            expected.append(REVIEW)
        for action in ("buildingReport", "buildingNotice"):
            rows = query({"action": action, "facts": facts})["findings"]
            self.assertEqual([r["status"] for r in rows], expected)
            self.assertNotIn("PRIVATE", json.dumps(rows))
            self.assertTrue(
                all(
                    "D103.3" in row["citation"] and row["source"].endswith("#page=29")
                    for row in rows
                )
            )
            if action == "buildingNotice":
                self.assertNotIn("7620000", json.dumps(rows))

    @unittest.skipUnless(
        importlib.util.find_spec("ifcopenshell"), "optional IFC dependency"
    )
    def test_turns(self):
        packet = json.loads(MODEL.with_suffix(".json").read_text())
        for kind in ("findings_only", "qualitative"):
            result = review(MODEL, packet, **{kind: True})
            self.assertNotIn("PRIVATE", json.dumps(result))
            self.assertNotIn(packet["sha256"], json.dumps(result))
            self.assertEqual(
                [r["status"] for r in result["findings"]],
                [MET, MET, FAIL, FAIL] + [REVIEW] * 4,
            )
        facts, trace = extract(MODEL, packet)
        self.assertEqual(
            facts[0]["fireTurnReview"]["insideRadiusUm"],
            {"value": 8500000, "error": 501},
        )
        self.assertFalse(facts[4]["fireTurnReview"]["centerConfirmed"])
        entries = packet["fireTurnReviews"]
        a, b, c, d = entries.values()
        a.pop("surveyErrorUm")
        b["site"] = "PRIVATE-OTHER"
        c["surveyErrorUm"] = True
        d["surveyErrorUm"] = -1
        facts, trace = extract(MODEL, packet)
        self.assertTrue(
            all("problem" in entry for entry in trace["fireTurnReviews"].values())
        )
        rows = query({"action": "buildingReport", "facts": facts})["findings"]
        self.assertEqual([r["status"] for r in rows], [MISSING] * 8)
