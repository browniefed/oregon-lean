"""Direct and IFC regression cases for 2026 OPSC grayWater."""

import importlib.util
import json
import unittest
from pathlib import Path

from building_ifc import extract, review
from law import query

MODEL = Path(__file__).parent / "fixtures/building/gray-water.ifc"
MET, FAIL = "conditionMet", "conditionFailed"
MISSING, REVIEW, OUT = "missingEvidence", "requiresReview", "inapplicable"


def reading(value, error=0):
    return {"value": value, "error": error}


def fact(kind, **changes):
    return {
        "rule": "grayWater" + kind,
        "edition": "2026 OPSC",
        "subject": "PRIVATE-SPACE",
        "unit": "determination",
        "evidenceRef": "PRIVATE-SURVEY",
        "coverageConfirmed": True,
        "scopeConfirmed": True,
        "exceptionsCleared": True,
        "grayWaterReview": {
            "recordConfirmed": True,
            "recordRef": "PRIVATE-RECORD",
            "inventoryConfirmed": True,
            "samChosen": True,
            "samConfirmed": True,
            "appealOrAlternate": False,
            "occupancy": "commercial",
            "apartmentBuilding": False,
            "childcareOrSchool": False,
            "waterUse": "toiletFlushing",
            "otherCollectionOrDistribution": False,
            **changes,
        },
    }


class GrayWater(unittest.TestCase):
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
        for row in packet["grayWaterReviews"].values():
            del row["errorUm"]
        facts, _ = extract(MODEL, packet)
        self.assertTrue(facts)
        self.compare([(f, MISSING) for f in facts])

    expected = (MET,) * 13 + (FAIL,) * 13

    def test_scope_and_alternatives(self):
        self.compare(
            [
                (fact("Valves", apartmentBuilding=True), OUT),
                (fact("Valves", childcareOrSchool=True), OUT),
                (
                    fact("Valves", occupancy="residential", childcareOrSchool=True),
                    REVIEW,
                ),
                (fact("Valves", waterUse="irrigation"), OUT),
                (fact("Valves", otherCollectionOrDistribution=True), REVIEW),
                (fact("Valves", samChosen=False), OUT),
                (fact("Valves", samConfirmed=False), REVIEW),
                (
                    fact("Valves", allValvesAccessible=True, inventoryConfirmed=False),
                    MISSING,
                ),
                (fact("Material", alternateTankMaterial=True), REVIEW),
                (fact("Discharge", dischargesOutsideStructure=True), MISSING),
                (
                    fact(
                        "Discharge", dischargesOutsideStructure=True, deqApproved=True
                    ),
                    MET,
                ),
                (
                    fact(
                        "Access",
                        tankVentedPerChapter9=True,
                        lockingGasketedAccess=False,
                        approvedEquivalentAccess=True,
                        accessAllowsInspectionAndCleaning=True,
                    ),
                    MET,
                ),
            ]
        )

    def test_nominal_sizes(self):
        self.compare(
            [
                (
                    fact("Size", inletUm=reading(50000, ie), overflowUm=reading(v, oe)),
                    status,
                )
                for ie, v, oe, status in [
                    (0, 50000, 0, MET),
                    (1, 50000, 0, REVIEW),
                    (0, 49999, 0, FAIL),
                    (1, 49999, 0, REVIEW),
                    (1, 50002, 1, MET),
                    (1, 49997, 1, FAIL),
                    (0, 0, 0, MISSING),
                ]
            ]
        )

    def test_public_listing(self):
        result = query(
            {
                "action": "buildingSupplements",
                "discipline": "plumbing",
                "search": "08-02",
            }
        )
        self.assertEqual(
            [r["id"] for r in result["records"] if r["type"] == "Alternate method"],
            [15],
        )
        self.assertEqual(
            len(
                next(r for r in result["records"] if r["id"] == 15)[
                    "experimentalChecks"
                ]
            ),
            16,
        )
