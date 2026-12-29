"""Direct and IFC regression cases for 2026 OESC serviceBarrier."""

import importlib.util
import json
import unittest
from pathlib import Path

from building_ifc import extract, review
from law import query

MODEL = Path(__file__).parent / "fixtures/building/service-barrier.ifc"
MET, FAIL = "conditionMet", "conditionFailed"
MISSING, REVIEW, OUT = "missingEvidence", "requiresReview", "inapplicable"


def reading(value, error=0):
    return {"value": value, "error": error}


def fact(kind, **changes):
    return {
        "rule": "serviceBarrier" + kind,
        "edition": "2026 OESC",
        "subject": "PRIVATE-SPACE",
        "unit": "determination",
        "evidenceRef": "PRIVATE-SURVEY",
        "coverageConfirmed": True,
        "scopeConfirmed": True,
        "exceptionsCleared": True,
        "serviceBarrierReview": {
            "recordConfirmed": True,
            "recordRef": "PRIVATE-RECORD",
            "inventoryConfirmed": True,
            "portlandConfirmed": True,
            "determinationConfirmed": True,
            "multipleServices": True,
            "fireWallRequired": True,
            "separation": "barrier",
            "otherApproval": False,
            "osscEditionConfirmed": True,
            "ratingConfirmed": True,
            "fireBarrierDetailsVerified": True,
            "baseKind": "foundation",
            "interfacesConfirmed": True,
            "uninterrupted": True,
            **changes,
        },
    }


class ServiceBarrier(unittest.TestCase):
    def compare(self, cases):
        for action in ("buildingReport", "buildingNotice"):
            result = query({"action": action, "facts": [f for f, _ in cases]})
            self.assertEqual(
                [row["status"] for row in result["findings"]], [v for _, v in cases]
            )
            self.assertNotIn("PRIVATE", json.dumps(result))

    @unittest.skipUnless(
        importlib.util.find_spec("ifcopenshell"), "optional IFC dependency"
    )
    def test_fixture(self):
        packet = json.loads(MODEL.with_suffix(".json").read_text())
        for mode in ("qualitative", "findings_only"):
            result = review(MODEL, packet, **{mode: True})
            self.assertEqual(
                [r["status"] for r in result["findings"]], list(self.expected)
            )
            self.assertNotIn("PRIVATE", json.dumps(result))
        for row in packet["serviceBarrierReviews"].values():
            del row["errorUm"]
        facts, _ = extract(MODEL, packet)
        self.assertTrue(facts)
        self.compare([(f, MISSING) for f in facts])

    expected = MET, MET, FAIL, FAIL

    def test_inputs(self):
        def extent(b=100, t=1000, e=0, **kw):
            return fact(
                "Continuity",
                wallBottomUm=reading(b, e),
                wallTopUm=reading(t, e),
                baseTopUm=reading(100),
                sheathingBottomUm=reading(1000),
                **kw
            )

        self.compare(
            [
                (fact("Rating", ratingMinutes=120), MET),
                (fact("Rating", ratingMinutes=119), FAIL),
                (fact("Rating", ratingMinutes=120, ratingConfirmed=False), MISSING),
                (
                    fact("Rating", ratingMinutes=120, fireBarrierDetailsVerified=False),
                    REVIEW,
                ),
                (fact("Rating", portlandConfirmed=False), OUT),
                (fact("Rating", separation="fireWall"), OUT),
                (fact("Rating", otherApproval=True), REVIEW),
                (fact("Rating", determinationConfirmed=False), REVIEW),
                (fact("Rating", osscEditionConfirmed=False), MISSING),
                (extent(), MET),
                (extent(101), FAIL),
                (extent(t=999), FAIL),
                (extent(e=1), REVIEW),
                (extent(99, 1001, 1), MET),
                (extent(102, 1002, 1), FAIL),
                (extent(uninterrupted=False), FAIL),
                (extent(baseKind="upperFloor"), REVIEW),
                (extent(interfacesConfirmed=False), MISSING),
            ]
        )

    @unittest.skipUnless(
        importlib.util.find_spec("ifcopenshell"), "optional IFC dependency"
    )
    def test_geometry(self):
        import hashlib
        import tempfile

        packet = json.loads(MODEL.with_suffix(".json").read_text())
        rows = packet["serviceBarrierReviews"]
        key = min(rows)
        original = rows[key]
        facts, _ = extract(MODEL, packet)
        self.assertEqual(
            [r["serviceBarrierReview"]["ratingMinutes"] for r in facts[::2]], [120, 90]
        )
        for patch in (
            {"ratingMinutes": 120},
            {"errorUm": -1},
            {"sheathing": original["base"]},
            {"base": rows[max(rows)]["base"]},
        ):
            rows[key] = {**original, **patch}
            facts, _ = extract(MODEL, packet)
            self.assertFalse(facts[0]["coverageConfirmed"])
            self.assertTrue(facts[2]["coverageConfirmed"])
        rows[key] = original
        with tempfile.TemporaryDirectory() as tmp:
            path = Path(tmp) / "case.ifc"
            for value in ("120", "2.0 h", "two hours", "1h 30m"):
                data = MODEL.read_bytes().replace(b"2 h", value.encode())
                path.write_bytes(data)
                packet["sha256"] = hashlib.sha256(data).hexdigest()
                facts, _ = extract(path, packet)
                self.assertFalse(facts[0]["coverageConfirmed"])
                self.assertTrue(facts[2]["coverageConfirmed"])
