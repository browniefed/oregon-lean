"""Direct and IFC regression cases for 2025 OFC egressProjection."""

import importlib.util
import json
import unittest
from pathlib import Path

from building_ifc import extract, review
from law import query

MODEL = Path(__file__).parent / "fixtures/building/egress-projection.ifc"
MET, FAIL = "conditionMet", "conditionFailed"
MISSING, REVIEW, OUT = "missingEvidence", "requiresReview", "inapplicable"


def reading(value, error=0):
    return {"value": value, "error": error}


def fact(kind, **changes):
    return {
        "rule": "ofcProjection" + kind,
        "edition": "2025 OFC",
        "subject": "PRIVATE-SPACE",
        "unit": "determination",
        "evidenceRef": "PRIVATE-SURVEY",
        "coverageConfirmed": True,
        "scopeConfirmed": True,
        "exceptionsCleared": True,
        "egressProjectionReview": {
            "recordConfirmed": True,
            "recordRef": "PRIVATE-RECORD",
            "inventoryConfirmed": True,
            "authorityConfirmed": True,
            "basisConfirmed": True,
            "newConstruction": True,
            "residentialException": False,
            **changes,
        },
    }


class EgressProjection(unittest.TestCase):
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
        for row in packet["egressProjectionReviews"].values():
            del row["errorUm"]
        facts, _ = extract(MODEL, packet)
        self.assertTrue(facts)
        self.compare([(f, MISSING) for f in facts])

    expected = tuple(
        outcome if i == j else OUT
        for i in range(4)
        for outcome in (MET, FAIL)
        for j in range(4)
    )

    def test_bands(self):
        def check(config, h, w=120000, err=0, spanerr=0, basis="SI", **kw):
            return fact(
                config.title(),
                configuration=config,
                edgeUm=reading(h, err),
                spanUm=reading(w, spanerr),
                basis=basis,
                alternateOrException=False,
                **kw
            )

        cases = [
            (check("post", 686000), OUT),
            (check("horizontal", 686000), FAIL),
            (check("horizontal", 685000), OUT),
            (check("horizontal", 685000, err=1), REVIEW),
            (check("horizontal", 2030000), FAIL),
            (check("horizontal", 2030001), OUT),
            (check("post", 2032000), OUT),
            (check("post", 2031999), FAIL),
            (check("post", 2032000, err=1), REVIEW),
            (check("between", 900000, 305000), OUT),
            (check("between", 900000, 305000, spanerr=1), REVIEW),
            (check("between", 900000, 305001), FAIL),
            (check("between", 686000, 305001), MET),
            (check("between", 2032000, 305001), MET),
            (check("between", 2032000, 305001, err=1), REVIEW),
            (check("horizontal", 2032000, basis="US"), FAIL),
            (check("horizontal", 2032001, basis="US"), OUT),
            (check("rail", 1500000, 114300, basis="US"), MET),
            (check("rail", 1500000, 114300), FAIL),
            (check("post", 1500000, 102000), MET),
            (check("post", 1500000, 102000, basis="US"), FAIL),
            (check("post", 1500000, 102000, spanerr=1), REVIEW),
            (check("post", 1500000, basis=""), REVIEW),
            (check("horizontal", 1500000, authorityConfirmed=False), MISSING),
            (check("horizontal", 1500000, newConstruction=False), REVIEW),
            (check("horizontal", 1500000, newConstruction=None), MISSING),
            (check("horizontal", 1500000, residentialException=True), OUT),
            (check("horizontal", 1500000, residentialException=None), MISSING),
        ]
        self.compare(cases)
