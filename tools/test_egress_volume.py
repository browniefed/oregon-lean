"""The area, clearance and barrier findings are independent."""

import importlib.util
import json
import unittest
from pathlib import Path

from building_ifc import extract, review
from building_inventory import inventory
from law import query

MODEL = Path(__file__).parent / "fixtures/building/egress-volume.ifc"
MET, FAIL = "conditionMet", "conditionFailed"
MISSING, REVIEW, OUT = "missingEvidence", "requiresReview", "inapplicable"


def reading(value, error=0):
    return {"value": value, "error": error}


def fact(kind, **changes):
    return {
        "rule": "ofcPath" + kind,
        "edition": "2025 OFC",
        "subject": "PRIVATE-SPACE",
        "unit": "determination",
        "evidenceRef": "PRIVATE-SURVEY",
        "coverageConfirmed": True,
        "scopeConfirmed": True,
        "exceptionsCleared": True,
        "egressVolumeReview": {
            "recordConfirmed": True,
            "recordRef": "PRIVATE-RECORD",
            "inventoryConfirmed": True,
            "ordinaryFlatPath": True,
            "authorityConfirmed": True,
            "basisConfirmed": True,
            "newConstruction": True,
            "residentialException": False,
            "alternateOrException": False,
            "hasProjections": True,
            "barriersConfirmed": True,
            "ceilingUm": reading(2286000),
            "ceilingMm2": reading(20000000),
            **changes,
        },
    }


class Volume(unittest.TestCase):
    def test_limits(self):
        cases = [
            (
                fact(
                    "Accessible",
                    hasProjections=False,
                    accessibleRoute=True,
                    accessibleWidthPreserved=False,
                ),
                FAIL,
            ),
            (
                fact(
                    "Barrier",
                    headroomUm=reading(1900000),
                    barrierProvided=True,
                    barriersConfirmed=False,
                ),
                MISSING,
            ),
            (
                fact(
                    "BarrierEdge",
                    headroomUm=reading(1900000),
                    barrierProvided=True,
                    barrierEdgeUm=reading(0),
                    basis="SI",
                ),
                REVIEW,
            ),
            (fact("Ceiling", authorityConfirmed=False), MISSING),
            (fact("Ceiling", newConstruction=False), REVIEW),
            (fact("Ceiling", newConstruction=None), MISSING),
            (fact("Ceiling", residentialException=True), OUT),
            (fact("Ceiling", residentialException=None), MISSING),
            (fact("Ceiling", ordinaryFlatPath=False), REVIEW),
            (fact("Ceiling", alternateOrException=True), REVIEW),
            (fact("Accessible", accessibleRoute=False), OUT),
            (fact("Accessible", accessibleRoute=True), MISSING),
            (fact("Headroom", hasProjections=False), OUT),
            (fact("Headroom", hasProjections=False, headroomUm=reading(100)), REVIEW),
            (fact("Reduced", reducedMm2=reading(20000001)), REVIEW),
            (
                fact(
                    "Reduced",
                    reducedMm2=reading(10000000),
                    ceilingMm2=reading(20000000, 1),
                ),
                REVIEW,
            ),
            (
                fact("Barrier", headroomUm=reading(2032000, 1), barrierProvided=True),
                REVIEW,
            ),
            (fact("Barrier", headroomUm=reading(2032000)), OUT),
            (fact("Barrier", headroomUm=reading(2031999)), MISSING),
            (
                fact("BarrierEdge", headroomUm=reading(1800000), barrierProvided=False),
                OUT,
            ),
        ]
        for kind, key, limit, direction in [
            ("Ceiling", "ceilingUm", 2286000, 1),
            ("Headroom", "headroomUm", 2032000, 1),
            ("Reduced", "reducedMm2", 10000000, -1),
            ("BarrierEdge", "barrierEdgeUm", 685800, -1),
            ("BarrierEdge", "barrierEdgeUm", 686000, -1),
        ]:
            for x, e, status in [
                (0, 0, MET),
                (0, 1, REVIEW),
                (-1, 0, FAIL),
                (-1, 1, REVIEW),
                (1, 1, MET),
            ]:
                fields = {key: reading(limit + x * direction, e)}
                if kind == "BarrierEdge":
                    fields.update(
                        headroomUm=reading(1900000),
                        barrierProvided=True,
                        basis="SI" if limit == 686000 else "US",
                    )
                cases.append((fact(kind, **fields), status))
        for action in ("buildingReport", "buildingNotice"):
            result = query({"action": action, "facts": [f for f, _ in cases]})
            self.assertEqual(
                [row["status"] for row in result["findings"]], [v for _, v in cases]
            )
            self.assertNotIn("PRIVATE", json.dumps(result))

    def test_links(self):
        rows = inventory({"discipline": "fire", "prefix": "1003."})["locators"]
        linked = [r for r in rows if r["source"] == "ICC 2025 Oregon Fire Code sample"]
        rules = [rule for row in linked for rule in row["rules"]]
        self.assertEqual(sum(rule.startswith("ofcPath") for rule in rules), 11)
        self.assertEqual(sum(rule.startswith("ofcProjection") for rule in rules), 4)
        self.assertEqual({r["page"] for r in linked}, {3, 4})

    @unittest.skipUnless(
        importlib.util.find_spec("ifcopenshell"), "optional IFC dependency"
    )
    def test_fixture(self):
        packet = json.loads(MODEL.with_suffix(".json").read_text())
        expected = [MET] * 3 + [OUT, OUT] + [MET] * 6
        for barrier, edge in [(FAIL, OUT), (MET, MET), (MET, FAIL)]:
            expected.extend([FAIL] * 3 + [barrier, edge] + [FAIL] * 6)
        for mode in ("qualitative", "findings_only"):
            result = review(MODEL, packet, **{mode: True})
            self.assertEqual([r["status"] for r in result["findings"]], expected)
            self.assertNotIn("PRIVATE", json.dumps(result))
        a, b, c, d = packet["egressVolumeReviews"].values()
        c["barrierReviews"].popitem()
        facts, _ = extract(MODEL, packet)
        incomplete = [f for f in facts if f["rule"] == "ofcPathBarrier"][2]
        self.assertFalse(incomplete["egressVolumeReview"]["barriersConfirmed"])
        a["projections"].pop()
        b["projectionsConfirmed"] = False
        c["headroomUm"] = 3000000
        del d["errorUm"]
        facts, _ = extract(MODEL, packet)
        rows = query({"action": "buildingReport", "facts": facts})["findings"]
        self.assertEqual([r["status"] for r in rows], [MISSING] * 44)
