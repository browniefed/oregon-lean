"""Oregon signs use independent scope, evidence and panel geometry."""

import hashlib
import importlib.util
import json
import tempfile
import unittest
from pathlib import Path

from building_ifc import extract, review
from law import query

MODEL = Path(__file__).parent / "fixtures/building/parking-sign.ifc"
MET, FAIL = "conditionMet", "conditionFailed"
MISSING, REVIEW, OUT = "missingEvidence", "requiresReview", "inapplicable"


def fact(kind, **changes):
    return {
        "rule": "stallSign" + kind,
        "subject": "PRIVATE-BAY",
        "evidenceRef": "PRIVATE-RECORD",
        "edition": "2025 ORS",
        "scopeConfirmed": True,
        "exceptionsCleared": True,
        "coverageConfirmed": True,
        "unit": "determination",
        "parkingSignReview": {
            "recordRef": "PRIVATE-SIGNS",
            "recordConfirmed": True,
            "inventoryConfirmed": True,
            "affectedBuilding": True,
            "pdxLongTerm": False,
            "newOrRestriped": True,
            "alternateOrException": False,
            "designation": "wheelchair",
            "basePanel": True,
            "vanPanel": True,
            **changes,
        },
    }


class ParkingSign(unittest.TestCase):
    def test_decisions(self):
        cases = [
            (fact("Main", pdxLongTerm=True), OUT),
            (fact("Main", newOrRestriped=False), REVIEW),
            (fact("Main", designation="PRIVATE"), REVIEW),
            (fact("Main", affectedBuilding=None), MISSING),
            (fact("Main", basePanel=False), FAIL),
            (fact("Main", basePanel=False, inventoryConfirmed=False), MISSING),
            (fact("Main", accessSymbol=True), MISSING),
            (fact("Main", accessSymbol=True, permitReservation=False), FAIL),
            (fact("Van", vanPanel=False), FAIL),
            (fact("Van", designation="accessible"), OUT),
            (fact("Chair", designation="van"), OUT),
            (fact("Chair", chairPanel=False), FAIL),
            (fact("Post", postMounted=False), OUT),
            (fact("Post", postMounted=True), MISSING),
            (fact("Below", basePanel=False), MISSING),
            (fact("Below", baseBottomUm=2000000, vanTopUm=1800000), MISSING),
        ]
        for diff, error, status in [
            (0, 0, MET),
            (0, 1, REVIEW),
            (1, 1, REVIEW),
            (2, 1, MET),
            (-2, 1, REVIEW),
            (-3, 1, FAIL),
            (-1, 0, FAIL),
        ]:
            cases.append(
                (
                    fact(
                        "Below",
                        vanTopUm=2000000,
                        baseBottomUm=2000000 + diff,
                        signErrorUm=error,
                    ),
                    status,
                )
            )
        for action in ("buildingReport", "buildingNotice"):
            result = query({"action": action, "facts": [f for f, _ in cases]})
            self.assertEqual(
                [r["status"] for r in result["findings"]], [s for _, s in cases]
            )
            self.assertNotIn("PRIVATE", json.dumps(result))
            self.assertTrue(all("447.233" in r["citation"] for r in result["findings"]))

    @unittest.skipUnless(
        importlib.util.find_spec("ifcopenshell"), "optional IFC dependency"
    )
    def test_model(self):
        packet = json.loads(MODEL.with_suffix(".json").read_text())
        expected = (
            [MET] * 7
            + [FAIL] * 7
            + [MET, MET, MET, REVIEW, OUT, MET, MET]
            + [MET, MET, OUT, OUT, OUT, MET, OUT]
        )
        for mode in ("qualitative", "findings_only"):
            result = review(MODEL, packet, **{mode: True})
            self.assertEqual([r["status"] for r in result["findings"]], expected)
            self.assertNotIn("PRIVATE", json.dumps(result))
        with tempfile.TemporaryDirectory() as tmp:
            path = Path(tmp) / "mismatch.ifc"
            raw = MODEL.read_bytes().replace(
                b"'Survey',$,$,#9", b"'Survey',$,'Standard',#9"
            )
            self.assertNotEqual(raw, MODEL.read_bytes())
            path.write_bytes(raw)
            facts, _ = extract(
                path, dict(packet, sha256=hashlib.sha256(raw).hexdigest())
            )
            result = query({"action": "buildingReport", "facts": facts})
            self.assertEqual([r["status"] for r in result["findings"]], [MISSING] * 28)
        a, b, c, d = packet["parkingSignReviews"].values()
        a["signPanels"].pop("R7-8P")
        b["signPanels"]["R7-8"] = a["signPanels"]["R7-8"]
        c["signErrorUm"] = False
        d["signPanelsConfirmed"] = False
        facts, _ = extract(MODEL, packet)
        rows = query({"action": "buildingReport", "facts": facts})["findings"]
        self.assertEqual([r["status"] for r in rows], [MISSING] * 28)
