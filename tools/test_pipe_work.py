"""Oregon pressure piping event and owner welding screens."""

import hashlib
import importlib.util
import json
import tempfile
import unittest
from pathlib import Path

from building_ifc import extract, review
from law import query

MODEL = Path(__file__).parent / "fixtures/building/pipe-work.ifc"
MET, FAIL, OUT = "conditionMet", "conditionFailed", "inapplicable"
MISSING, REVIEW = "missingEvidence", "requiresReview"


def fact(kind="Timing", **changes):
    return {
        "rule": "pipeWork" + kind,
        "edition": "2024 OBPVSC",
        "unit": "determination",
        "subject": "PRIVATE-PIPE",
        "evidenceRef": "PRIVATE-LOG",
        "coverageConfirmed": True,
        "scopeConfirmed": True,
        "exceptionsCleared": True,
        "measured": 1,
        "pipeWorkReview": {
            "recordRef": "PRIVATE-REF",
            "recordConfirmed": True,
            "inventoryConfirmed": True,
            "service": "steam",
            "work": "installation",
            "pressurePiping": True,
            "pipingCode": "B31.1",
            "nonboilerExternal": False,
            "specialPermission": False,
            "inspectedDuringWork": True,
            "qualifiedInspector": True,
            "welded": True,
            "brazed": False,
            "ownerEmployees": False,
            **changes,
        },
    }


class Work(unittest.TestCase):
    def compare(self, cases):
        for action in ("buildingNotice", "buildingReport"):
            rows = query({"action": action, "facts": [f for f, _ in cases]})["findings"]
            self.assertEqual(
                [row["status"] for row in rows], [status for _, status in cases]
            )
            self.assertNotIn("PRIVATE", json.dumps(rows))

    def test_inspection(self):
        cases = [(fact(), MET)]
        for key in (
            "recordRef",
            "recordConfirmed",
            "inventoryConfirmed",
            "service",
            "work",
            "pressurePiping",
            "pipingCode",
            "nonboilerExternal",
            "specialPermission",
            "inspectedDuringWork",
            "qualifiedInspector",
        ):
            cases.append((fact(**{key: None}), MISSING))
        cases.extend(
            [
                (fact(pressurePiping=False), OUT),
                (fact(specialPermission=True), REVIEW),
                (fact(qualifiedInspector=False), MISSING),
                (fact(nonboilerExternal=True), MET),
                (fact(nonboilerExternal=True, work="alteration"), REVIEW),
                (fact(work="repair"), MISSING),
                (fact(work="repair", ownerRepairException=True), REVIEW),
                (fact(ownerRepairException=True), REVIEW),
                (
                    fact(work="repair", ownerRepairException=True, ownerEmployees=True),
                    OUT,
                ),
                (fact(work="repair", ownerRepairException=False), MET),
                (fact(inspectedDuringWork=False), FAIL),
                (
                    fact("Support", supportVerified=True, inspectedDuringWork=False),
                    REVIEW,
                ),
                (fact("Welding", welded=False), OUT),
                (fact("Brazing"), OUT),
                (fact("Tests", weldTestsOrdered=False), OUT),
                (fact("Tests", weldTestsOrdered=True), MISSING),
                (fact("Tests", weldTestsOrdered=True, weldTestsVerified=False), FAIL),
                (fact("Material", materialVerified=True), MET),
                (fact("Material", materialVerified=False), FAIL),
                (fact("Support"), MISSING),
                (fact(pipingCode="other"), REVIEW),
                (fact(pipingCode="B31.3"), MISSING),
                (
                    fact(
                        pipingCode="B31.3",
                        categoryMConfirmed=True,
                        processBoundaryConfirmed=True,
                        scopeResolutionConfirmed=False,
                    ),
                    REVIEW,
                ),
                (
                    fact(
                        pipingCode="B31.3",
                        categoryMConfirmed=True,
                        processBoundaryConfirmed=True,
                        scopeResolutionConfirmed=True,
                        processInspectionScopeConfirmed=True,
                    ),
                    MET,
                ),
            ]
        )
        self.compare(cases)

    def test_refrigeration(self):
        def cooling(**change):
            values = {
                "service": "refrigerant",
                "pipingCode": "B31.5",
                "oneOrTwoFamily": False,
                "comfortOnly": False,
                "refrigerantOtherThanA1B1": True,
                "scopeResolutionConfirmed": True,
                "nominalMilliInch": {"value": 3000, "error": 0},
            }
            return fact(**{**values, **change})

        cases = [
            (cooling(), MET),
            (cooling(pipingCode="B31.1"), REVIEW),
            (cooling(oneOrTwoFamily=True), REVIEW),
            (cooling(comfortOnly=True), REVIEW),
            (cooling(refrigerantOtherThanA1B1=False), REVIEW),
            (cooling(welded=False, mechanicalJoint=True), MET),
            (cooling(welded=False, mechanicalJoint=False), REVIEW),
            (cooling(welded=False, brazed=True), MET),
            (cooling(scopeResolutionConfirmed=False), REVIEW),
            (cooling(scopeResolutionConfirmed=None), MISSING),
            (cooling(nominalMilliInch=None), MISSING),
        ]
        for v, e, s in [
            (0, 0, MISSING),
            (2000, 0, REVIEW),
            (2001, 1, REVIEW),
            (2001, 0, MET),
        ]:
            cases.append((cooling(nominalMilliInch={"value": v, "error": e}), s))
        self.compare(cases)

    def test_process_scope(self):
        process = {
            "pipingCode": "B31.3",
            "categoryMConfirmed": True,
            "processBoundaryConfirmed": True,
            "scopeResolutionConfirmed": True,
        }
        owner = {
            "ownerEmployees": True,
            "ownerWelding": {
                "codeMaterials": True,
                "noticeGiven": True,
                "recipientProcessPipingInspector": True,
                "noticeBeforeWelding": True,
            },
        }
        self.compare(
            [
                (fact("Notice", **owner), REVIEW),
                (fact("Notice", **owner, **process), MET),
                (fact(**process), MISSING),
                (fact(**process, processInspectionScopeConfirmed=False), REVIEW),
                (fact(pipingCode="B31.3", categoryMConfirmed=False), REVIEW),
                (
                    fact(
                        pipingCode="B31.3",
                        categoryMConfirmed=True,
                        processBoundaryConfirmed=False,
                    ),
                    REVIEW,
                ),
                (
                    fact(
                        "Support",
                        **process,
                        processInspectionScopeConfirmed=True,
                        supportVerified=True,
                        supportScopeConfirmed=False,
                    ),
                    REVIEW,
                ),
                (
                    fact(
                        "Support",
                        **process,
                        processInspectionScopeConfirmed=True,
                        supportVerified=True,
                        supportScopeConfirmed=True,
                    ),
                    MET,
                ),
                (
                    fact(
                        work="repair", ownerEmployees=True, ownerRepairException=False
                    ),
                    REVIEW,
                ),
                (
                    fact(
                        work="repair",
                        welded=False,
                        ownerEmployees=None,
                        ownerRepairException=False,
                    ),
                    MET,
                ),
            ]
        )

    def test_owner(self):
        def claim(rule, **notes):
            return fact(
                rule,
                work="repair",
                ownerEmployees=True,
                ownerRepairException=True,
                ownerWelding={
                    "codeMaterials": True,
                    "noticeGiven": True,
                    "recipientDeputyInspector": True,
                    **notes,
                },
            )

        self.compare(
            [
                (fact("Program"), OUT),
                (fact("Program", ownerEmployees=True), MISSING),
                (claim("Notice", noticeBeforeWelding=True), MET),
                (claim("Notice", noticeBeforeWelding=False), FAIL),
                (claim("Notice", codeMaterials=False), OUT),
                (
                    claim(
                        "Notice",
                        recipientDeputyInspector=False,
                        noticeBeforeWelding=True,
                    ),
                    MISSING,
                ),
                (
                    claim(
                        "ProposedReview",
                        proposedWorkReviewed=True,
                        reviewerIsRecipient=False,
                    ),
                    FAIL,
                ),
                (
                    claim(
                        "CompletedInspection",
                        workCompleted=True,
                        completedWorkInspected=True,
                        inspectorIsRecipient=False,
                    ),
                    FAIL,
                ),
                (
                    claim(
                        "RepairMaterials", codeRepair=True, properRepairMaterials=False
                    ),
                    FAIL,
                ),
            ]
        )

    @unittest.skipUnless(
        importlib.util.find_spec("ifcopenshell"), "optional IFC dependency"
    )
    def test_fixture(self):
        m = json.loads(MODEL.with_suffix(".json").read_text())
        expected = (
            [MET] * 6
            + [OUT] * 6
            + [MET]
            + [FAIL] * 5
            + [OUT] * 6
            + [FAIL]
            + [REVIEW] * 5
            + [OUT] * 12
            + [MET] * 6
            + [OUT] * 6
            + [FAIL] * 6
        )
        for option in ("findings_only", "qualitative"):
            rows = review(MODEL, m, **{option: True})["findings"]
            self.assertEqual([r["status"] for r in rows], expected)
            self.assertNotIn("PRIVATE", json.dumps(rows))
            self.assertNotIn("2026-11-03", json.dumps(rows))
            self.assertIn("0570(12)", rows[0]["citation"])
            self.assertIn("0720(4)", rows[-1]["citation"])
        for entry in m["pipeWorkReviews"].values():
            entry.pop("eventsConfirmed")
        facts, _ = extract(MODEL, m)
        self.assertEqual(len(facts), 60)
        self.compare([(f, MISSING) for f in facts])

    @unittest.skipUnless(
        importlib.util.find_spec("ifcopenshell"), "optional IFC dependency"
    )
    def test_foreign_completion_task(self):
        m = json.loads(MODEL.with_suffix(".json").read_text())
        entries = list(m["pipeWorkReviews"].values())
        with tempfile.TemporaryDirectory() as tmp:
            path = Path(tmp) / MODEL.name
            original = MODEL.read_text()
            old = entries[3]["inspections"][0]
            new = entries[2]["inspections"][0]
            changed = original.replace(
                f"IFCIDENTIFIER('{old}')", f"IFCIDENTIFIER('{new}')"
            )
            self.assertNotEqual(changed, original)
            path.write_text(changed)
            m["sha256"] = hashlib.sha256(path.read_bytes()).hexdigest()
            facts, _ = extract(path, m)
        self.compare([(f, MISSING) for f in facts[36:48]])
