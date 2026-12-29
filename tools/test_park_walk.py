"""Park walking plane measurements and independent inspection findings."""

import hashlib
import importlib.util
import json
import tempfile
import unittest
from pathlib import Path

from building_ifc import extract, review
from building_inventory import inventory
from law import query

MODEL = Path(__file__).parent / "fixtures" / "building" / "park-walk.ifc"
MISSING, REVIEW, OUT = "missingEvidence", "requiresReview", "inapplicable"
MET, FAIL = "conditionMet", "conditionFailed"


def reading(v, e=0):
    return {"value": v, "error": e}


def fact(selector, **values):
    return {
        "rule": "parkWalk" + selector,
        "edition": "2002 OMD&P",
        "subject": "PRIVATE-PATH",
        "scopeConfirmed": True,
        "coverageConfirmed": True,
        "exceptionsCleared": True,
        "evidenceRef": "PRIVATE-PARK",
        "unit": "determination",
        "parkWalkReview": {
            "recordRef": "PRIVATE-SURVEY",
            "recordConfirmed": True,
            "inventoryConfirmed": True,
            "parkScope": True,
            "newWork": True,
            "amendmentsConfirmed": True,
            "kind": "streetWalkway",
            "alternateOrException": False,
            "fullSegmentConfirmed": True,
            "axesConfirmed": True,
            "spanUm": reading(1250000),
            "runUm": reading(10000000),
            "riseUm": reading(500000),
            "crossRiseUm": reading(25000),
            **values,
        },
    }


class Walk(unittest.TestCase):
    def test_conditions(self):
        cases = [
            (fact("Width", amendmentsConfirmed=False), REVIEW),
            (fact("Width", parkScope=False), OUT),
            (fact("Width", newWork=False), REVIEW),
            (fact("Width", axesConfirmed=None), MISSING),
            (fact("Width", fullSegmentConfirmed=False), MISSING),
            (fact("Width", kind="PRIVATE"), REVIEW),
            (fact("Running"), MET),
            (fact("Running", riseUm=reading(500001)), FAIL),
            (fact("Running", runUm=reading(10000000, 1)), REVIEW),
            (fact("Cross"), MET),
            (fact("Cross", crossRiseUm=reading(25001)), FAIL),
            (fact("Cross", crossRiseUm=reading(25000, 1)), REVIEW),
            (fact("Cross", spanUm=reading(0)), MISSING),
            (fact("Obstruction", widthUndiminished=False), FAIL),
            (fact("Surface", slipResistant=None), MISSING),
            (fact("Road", requiredRoadWidthPreserved=False), FAIL),
            (fact("Separation", kind="sidewalk"), OUT),
            (fact("Separation", trafficBarrier=True), MET),
            (fact("Separation", pedestrianMarkings=True), MET),
            (fact("Separation", pedestrianMarkings=False), MISSING),
            (fact("Separation", pedestrianMarkings=False, trafficBarrier=False), FAIL),
        ]
        for value, e, status in [
            (1219199, 0, FAIL),
            (1219200, 0, REVIEW),
            (1220000, 1, REVIEW),
            (1220000, 0, MET),
        ]:
            cases.append((fact("Width", spanUm=reading(value, e)), status))
        for action in ("buildingReport", "buildingNotice"):
            rows = query({"action": action, "facts": [f for f, _ in cases]})["findings"]
            self.assertEqual([r["status"] for r in rows], [s for _, s in cases])
            self.assertNotIn("PRIVATE", json.dumps(rows))
            for row, (item, _) in zip(rows, cases):
                page = (
                    294 if item["rule"] in ("parkWalkRunning", "parkWalkCross") else 293
                )
                self.assertTrue(row["source"].endswith(f"#page={page}"))
        records = inventory({"discipline": "manufactured", "prefix": "10-5.4"})[
            "locators"
        ]
        self.assertEqual(
            [(r["page"], len(r["rules"])) for r in records if r["rules"]], [(293, 7)]
        )

    @unittest.skipUnless(
        importlib.util.find_spec("ifcopenshell"), "optional IFC dependency"
    )
    def test_walking_planes(self):
        packet = json.loads(MODEL.with_suffix(".json").read_text())
        expected = (
            [MET] * 7
            + [FAIL] * 7
            + [REVIEW]
            + [MET] * 4
            + [OUT] * 2
            + [MET, REVIEW, REVIEW]
            + [MET] * 4
        )
        for mode in ("qualitative", "findings_only"):
            result = review(MODEL, packet, **{mode: True})
            self.assertEqual([r["status"] for r in result["findings"]], expected)
            self.assertNotIn("PRIVATE", json.dumps(result))
        first = next(iter(packet["parkWalkReviews"].values()))
        first["travelAxis"] = "guessed"
        facts, _ = extract(MODEL, packet)
        self.assertNotIn("spanUm", facts[0]["parkWalkReview"])
        first["travelAxis"] = "localX"
        with tempfile.TemporaryDirectory() as temp:
            altered = Path(temp) / "warped.ifc"
            original = MODEL.read_bytes()
            altered.write_bytes(original.replace(b"1400.,476.", b"1400.,477.", 1))
            self.assertNotEqual(original, altered.read_bytes())
            packet["sha256"] = hashlib.sha256(altered.read_bytes()).hexdigest()
            facts, trace = extract(altered, packet)
            self.assertIn(
                "surfaceProblem", next(iter(trace["parkWalkReviews"].values()))
            )
            rows = query({"action": "buildingReport", "facts": facts})["findings"]
            self.assertEqual([r["status"] for r in rows], [MISSING] * 3 + expected[3:])
