"""Published unit pairs and distinct wiring support constraints."""

import importlib.util
import json
import unittest
from pathlib import Path

from building_ifc import extract, review
from building_inventory import inventory
from law import query

MODEL = Path(__file__).parent / "fixtures/building/wiring-support.ifc"
MET, FAIL = "conditionMet", "conditionFailed"
MISSING, REVIEW, OUT = "missingEvidence", "requiresReview", "inapplicable"


def fact(method, kind, basis="SI", value=100000, error=0, **changes):
    field = "longestGapUm" if kind == "Gap" else "furthestEndUm"
    return {
        "rule": "wiring" + method.title() + kind,
        "edition": "2026 OESC",
        "subject": "PRIVATE-CABLE",
        "unit": "determination",
        "evidenceRef": "PRIVATE-SURVEY",
        "coverageConfirmed": True,
        "scopeConfirmed": True,
        "exceptionsCleared": True,
        "wiringSupportReview": {
            "recordConfirmed": True,
            "recordRef": "PRIVATE-RECORD",
            "inventoryConfirmed": True,
            "method": method,
            "basis": basis,
            "straightRunConfirmed": True,
            "endpointsConfirmed": True,
            "mvLocationConfirmed": True,
            "protectiveRaceway": False,
            "alternateOrException": False,
            field: {"value": value, "error": error},
            **changes,
        },
    }


class Wiring(unittest.TestCase):
    def test_boundaries(self):
        cases = [
            (fact("NM", "Gap", value=0), REVIEW),
            (fact("NM", "Edge", flatCable=False), OUT),
            (fact("NM", "Edge", flatCable=True), MISSING),
            (fact("NM", "Gap", protectiveRaceway=True), REVIEW),
            (fact("NM", "Gap", basis="other"), REVIEW),
            (fact("MI", "Gap", endpointsConfirmed=False), MISSING),
            (fact("MV", "End", mvLocationConfirmed=False), REVIEW),
            (fact("ENT", "End", alternateOrException=True), REVIEW),
            (fact("NM", "Entry", value=350000), FAIL),
            (fact("NM", "Length", value=350000), MET),
            (fact("NM", "Gap", "US", 1380000), FAIL),
            (fact("NM", "Gap", "SI", 1380000), MET),
        ]
        for method, kind, mm, inches in [
            ("NM", "Gap", 1400, 54),
            ("NM", "Entry", 300, 12),
            ("NM", "Length", 450, 18),
            ("MI", "Gap", 1800, 72),
            ("MV", "Gap", 1800, 72),
            ("MV", "End", 1500, 60),
            ("FMC", "Gap", 1400, 54),
            ("FMC", "End", 300, 12),
            ("LFMC", "Gap", 1400, 54),
            ("LFMC", "End", 300, 12),
            ("ENT", "Gap", 900, 36),
            ("ENT", "End", 900, 36),
        ]:
            for basis, limit in [("SI", mm * 1000), ("US", inches * 25400)]:
                for diff, error, status in [
                    (0, 0, MET),
                    (0, 1, REVIEW),
                    (-1, 1, MET),
                    (1, 1, REVIEW),
                    (1, 0, FAIL),
                ]:
                    cases.append(
                        (fact(method, kind, basis, limit + diff, error), status)
                    )
        for action in ("buildingReport", "buildingNotice"):
            result = query({"action": action, "facts": [f for f, _ in cases]})
            self.assertEqual(
                [row["status"] for row in result["findings"]], [v for _, v in cases]
            )
            self.assertNotIn("PRIVATE", json.dumps(result))

    def test_links(self):
        rows = inventory({"discipline": "electrical", "prefix": "3"})["locators"]
        linked = {
            r["identifier"]: (r["page"], len(r["rules"]))
            for r in rows
            if any(k.startswith("wiring") for k in r.get("rules", []))
        }
        self.assertEqual(
            linked,
            {
                "315.40": (11, 2),
                "332.30": (11, 1),
                "334.30": (12, 4),
                "348.30(A)": (12, 2),
                "350.30(A)": (12, 2),
                "362.30(A)": (13, 2),
            },
        )

    @unittest.skipUnless(
        importlib.util.find_spec("ifcopenshell"), "optional IFC dependency"
    )
    def test_fixture(self):
        packet = json.loads(MODEL.with_suffix(".json").read_text())
        expected = [
            v for n in (2, 1, 4, 2, 2, 2) for v in (MET, FAIL) for _ in range(n)
        ]
        for mode in ("qualitative", "findings_only"):
            result = review(MODEL, packet, **{mode: True})
            self.assertEqual([r["status"] for r in result["findings"]], expected)
            self.assertNotIn("PRIVATE", json.dumps(result))
        a, b, c, d, *_ = packet["wiringSupportReviews"].values()
        a["supports"].pop()
        b["supports"][0] = a["supports"][0]
        c["supportsConfirmed"] = False
        d["longestGapUm"] = 0
        facts, _ = extract(MODEL, packet)
        rows = query({"action": "buildingReport", "facts": facts})["findings"]
        self.assertEqual([r["status"] for r in rows[:6]], [MISSING] * 6)
