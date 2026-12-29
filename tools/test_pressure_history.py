"""Direct and IFC regression cases for 2024 OBPVSC pressureHistory."""

import importlib.util
import json
import unittest
from pathlib import Path

from building_ifc import extract, review
from law import query

MODEL = Path(__file__).parent / "fixtures/building/pressure-history.ifc"
MET, FAIL = "conditionMet", "conditionFailed"
MISSING, REVIEW, OUT = "missingEvidence", "requiresReview", "inapplicable"


def fact(kind, **changes):
    return {
        "rule": "pressureHistory" + kind,
        "edition": "2024 OBPVSC",
        "subject": "PRIVATE-SPACE",
        "unit": "determination",
        "evidenceRef": "PRIVATE-SURVEY",
        "coverageConfirmed": True,
        "scopeConfirmed": True,
        "exceptionsCleared": True,
        "pressureHistoryReview": {
            "recordConfirmed": True,
            "recordRef": "PRIVATE-RECORD",
            "inventoryConfirmed": True,
            "equipmentKind": "vessel",
            "appealOrAlternate": False,
            **changes,
        },
    }


class PressureHistory(unittest.TestCase):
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
        for row in packet["pressureHistoryReviews"].values():
            del row["ratingsConfirmed"]
        facts, _ = extract(MODEL, packet)
        self.assertTrue(facts)
        self.compare([(f, MISSING) for f in facts])

    expected = (
        MET,
        OUT,
        OUT,
        MISSING,
        MISSING,
        FAIL,
        OUT,
        OUT,
        MISSING,
        MISSING,
        OUT,
        MET,
        MET,
        MISSING,
        MISSING,
        OUT,
        FAIL,
        FAIL,
        MISSING,
        MISSING,
        OUT,
        OUT,
        OUT,
        MET,
        MET,
        OUT,
        OUT,
        OUT,
        FAIL,
        FAIL,
    )

    def test_pressure_bases(self):
        def cycle(p, error=0, **more):
            return fact(
                "Cycles",
                **dict(
                    {
                        "inspectionPressureMilliPsi": {"value": p, "error": error},
                        "inspectionPressureBasisConfirmed": True,
                        "fixedCycleDesign": True,
                        "cycleRecordsKept": True,
                        "inspectorVerifiedCycleRecords": True,
                    },
                    **more
                )
            )

        self.compare(
            [
                (cycle(10000000), MET),
                (cycle(9999999), OUT),
                (cycle(9999999, 1), REVIEW),
                (cycle(10000000, 1), REVIEW),
                (cycle(10000001, 1), MET),
                (cycle(10000000, inspectionPressureBasisConfirmed=False), MISSING),
                (cycle(10000000, cycleRecordsKept=False), FAIL),
                (cycle(10000000, inspectorVerifiedCycleRecords=None), MISSING),
                (
                    cycle(
                        10000000,
                        inspectionPressureMilliPsi=None,
                        previousMawpMilliPsi={"value": 12000000, "error": 0},
                    ),
                    MISSING,
                ),
                (cycle(10000000, equipmentKind="boiler"), OUT),
                (cycle(10000000, fixedCycleDesign=False), OUT),
                (cycle(10000000, equipmentKind="PRIVATE-UNCLASSIFIED"), REVIEW),
                (cycle(0), MISSING),
            ]
        )

    def test_derating(self):
        def change(new, error=0, kind="Alteration", **more):
            return fact(
                kind,
                **dict(
                    {
                        "previousMawpMilliPsi": {"value": 200000, "error": 0},
                        "revisedMawpMilliPsi": {"value": new, "error": error},
                        "treatedAsAlteration": True,
                    },
                    **more
                )
            )

        self.compare(
            [
                (change(200000), OUT),
                (change(200001, 1), OUT),
                (change(199999, 1), REVIEW),
                (change(200000, 1), REVIEW),
                (change(199999), MET),
                (
                    change(199999, previousMawpMilliPsi={"value": 200000, "error": 1}),
                    REVIEW,
                ),
                (change(199999, treatedAsAlteration=False), FAIL),
                (change(199999, kind="Rerating"), MISSING),
                (
                    change(199999, kind="Rerating", nbicPart3Section34Verified=False),
                    FAIL,
                ),
                (change(199999, kind="Rerating", nbicPart3Section34Verified=True), MET),
                (change(0), MISSING),
                (change(1, 1), MISSING),
            ]
        )

    def test_remote_and_scrap(self):
        def remote(**more):
            return fact(
                "Remote",
                **dict(
                    {
                        "remoteVisualUsed": True,
                        "ownerAgreed": True,
                        "inspectorAcceptedProcess": True,
                        "jurisdictionAcceptanceRequired": False,
                        "inspectorAcceptedEquipmentResults": True,
                    },
                    **more
                )
            )

        self.compare(
            [
                (remote(), MET),
                (remote(ownerAgreed=False), REVIEW),
                (remote(inspectorAcceptedProcess=False), REVIEW),
                (remote(jurisdictionAcceptanceRequired=True), MISSING),
                (
                    remote(
                        jurisdictionAcceptanceRequired=True,
                        jurisdictionAcceptedProcess=False,
                    ),
                    REVIEW,
                ),
                (remote(inspectorAcceptedEquipmentResults=False), FAIL),
                (remote(appealOrAlternate=True), REVIEW),
                (remote(recordConfirmed=False), MISSING),
                (
                    fact(
                        "Scrap",
                        scrapped=True,
                        codeMarkDefaced=True,
                        codeMarkRetained=True,
                    ),
                    MET,
                ),
                (
                    fact(
                        "Scrap",
                        scrapped=True,
                        codeMarkClearlyMarked=True,
                        codeMarkRetained=False,
                    ),
                    FAIL,
                ),
                (
                    fact(
                        "Scrap",
                        scrapped=True,
                        codeMarkClearlyMarked=False,
                        codeMarkRetained=True,
                    ),
                    MISSING,
                ),
                (
                    fact(
                        "Scrap",
                        scrapped=True,
                        codeMarkClearlyMarked=False,
                        codeMarkRetained=True,
                        codeMarkDefaced=False,
                    ),
                    FAIL,
                ),
            ]
        )
