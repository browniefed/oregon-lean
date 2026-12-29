"""R109.1.7 posting, content and document-reference checks."""

import hashlib
import importlib.util
import json
import tempfile
import unittest
from pathlib import Path

from building_ifc import extract, review
from law import query

MODEL = Path(__file__).parent / "fixtures" / "building" / "energy-summary.ifc"
MET, FAIL = "conditionMet", "conditionFailed"
MISSING, REVIEW, OUT = "missingEvidence", "requiresReview", "inapplicable"


def fact(rule, **changes):
    return {
        "rule": "summary" + rule,
        "subject": "PRIVATE-DWELLING",
        "edition": "2026 ORSC",
        "unit": "determination",
        "coverageConfirmed": True,
        "scopeConfirmed": True,
        "exceptionsCleared": True,
        "evidenceRef": "PRIVATE-DOCUMENT",
        "energySummaryReview": {
            "recordConfirmed": True,
            "recordRef": "PRIVATE-SITE",
            "inventoryConfirmed": True,
            "newDwelling": True,
            "chapter11Selected": True,
            "posted": True,
            "exceptionOrAlternate": False,
            **changes,
        },
    }


class Summary(unittest.TestCase):
    def test_conditions(self):
        cases = [
            (fact("Posting", newDwelling=False), OUT),
            (fact("Posting", chapter11Selected=False), OUT),
            (fact("Posting", chapter11Selected=None), MISSING),
            (fact("Posting", exceptionOrAlternate=True), REVIEW),
            (fact("Posting", inventoryConfirmed=False), MISSING),
            (fact("Posting", posted=False), FAIL),
            (fact("Permit", posted=False), REVIEW),
            (
                fact(
                    "Posting",
                    builderPrepared=False,
                    preparerApproved=True,
                    durable=True,
                ),
                MET,
            ),
            (fact("Posting", builderPrepared=False, durable=True), MISSING),
            (
                fact(
                    "Posting",
                    builderPrepared=False,
                    preparerApproved=False,
                    durable=True,
                ),
                FAIL,
            ),
            (
                fact("Insulation", ductsOutsideConditioned=False, envelopeRValues=True),
                MET,
            ),
            (
                fact("Insulation", ductsOutsideConditioned=True, envelopeRValues=True),
                MISSING,
            ),
            (
                fact(
                    "Glazing",
                    glazingPresent=False,
                    multipleValues=True,
                    largestAreaShown=True,
                    weightedAvailable=False,
                ),
                MET,
            ),
            (
                fact(
                    "Equipment",
                    ordinaryEquipment=False,
                    specialHeaters=True,
                    typesAndSizes=True,
                    heaterCountsShown=True,
                    heaterLocationsShown=True,
                ),
                MET,
            ),
            (
                fact(
                    "Equipment",
                    ordinaryEquipment=True,
                    specialHeaters=True,
                    typesAndSizes=True,
                    heaterCountsShown=True,
                    heaterLocationsShown=True,
                ),
                MISSING,
            ),
            (fact("Leakage", ductTestRequired=False, envelopeTestRequired=False), OUT),
            (
                fact(
                    "Leakage",
                    ductTestRequired=False,
                    envelopeTestRequired=True,
                    envelopeFinalShown=True,
                ),
                MET,
            ),
            (fact("Solar", solarInstalled=False), OUT),
            (fact("Ready", readyZoneProvided=False), OUT),
            (
                fact(
                    "Rating",
                    path="prescriptive",
                    eriDetermined=True,
                    eriWithGeneration=True,
                    eriWithoutGeneration=False,
                ),
                FAIL,
            ),
            (fact("Rating", path="eri", eriDetermined=False), REVIEW),
            (fact("Simulated", path="eri"), OUT),
            (fact("Simulated", path="PRIVATE-UNKNOWN"), REVIEW),
            (
                fact("Simulated", path="simulated", simulationPermitDetails=True),
                MISSING,
            ),
        ]
        for resolved, reported, status in [
            (None, True, REVIEW),
            (False, True, REVIEW),
            (True, False, FAIL),
            (True, True, MET),
        ]:
            cases.append(
                (
                    fact(
                        "Permit",
                        permitEditionShown=True,
                        pathShown=True,
                        measuresApply=True,
                        tableReferenceResolved=resolved,
                        selectionsShown=reported,
                    ),
                    status,
                )
            )
        for action in ("buildingReport", "buildingNotice"):
            rows = query({"action": action, "facts": [f for f, _ in cases]})["findings"]
            self.assertNotIn("PRIVATE", json.dumps(rows))
            self.assertTrue(
                all(
                    r["source"].endswith("#page=13") and "R109.1.7" in r["citation"]
                    for r in rows
                )
            )
            self.assertEqual([r["status"] for r in rows], [s for _, s in cases])

    @unittest.skipUnless(
        importlib.util.find_spec("ifcopenshell"), "optional IFC dependency"
    )
    def test_summaries(self):
        packet = json.loads(MODEL.with_suffix(".json").read_text())
        expected = []
        for route in ("eri", "simulated"):
            for status in (MET, FAIL):
                expected.extend(
                    [status] * 9 + ([status, OUT] if route == "eri" else [OUT, status])
                )
        for options in ({"findings_only": True}, {"qualitative": True}):
            report = review(MODEL, packet, **options)
            self.assertEqual([r["status"] for r in report["findings"]], expected)
            self.assertNotIn("PRIVATE", json.dumps(report))
            self.assertNotIn(packet["sha256"], json.dumps(report))
        entries = packet["energySummaryReviews"]
        first, second, *_ = entries
        entries[first]["summaryRef"] = entries[second]["summaryRef"]
        facts, trace = extract(MODEL, packet)
        self.assertIn("problem", trace["energySummaryReviews"][first])
        rows = query({"action": "buildingReport", "facts": facts})["findings"]
        self.assertEqual([r["status"] for r in rows], [MISSING] * 11 + expected[11:])

        # A duplicate identification on an unselected dwelling is still ambiguous.
        packet = json.loads(MODEL.with_suffix(".json").read_text())
        entries = packet["energySummaryReviews"]
        original = entries[first]["summaryRef"]
        other = entries.pop(second)["summaryRef"]
        with tempfile.TemporaryDirectory() as folder:
            path = Path(folder) / "shared.ifc"
            path.write_bytes(
                MODEL.read_bytes().replace(other.encode(), original.encode())
            )
            packet["sha256"] = hashlib.sha256(path.read_bytes()).hexdigest()
            facts, trace = extract(path, packet)
            self.assertIn("problem", trace["energySummaryReviews"][first])
            rows = query({"action": "buildingReport", "facts": facts})["findings"]
            self.assertEqual(
                [r["status"] for r in rows], [MISSING] * 11 + expected[22:]
            )
