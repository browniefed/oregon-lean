"""Independent ignition and appliance heights in reviewed garage surveys."""

import importlib.util
import json
import unittest

from building_ifc import extract
from law import query
from test_electrical_paths import FAIL, FIXTURES, MET, MISSING, OUT, REVIEW, fact
from test_residential_exhaust import reading


def survey(suffix="GasIgnition", **changes):
    fields = {
        "mechanicalApplies": True,
        "gasApplies": True,
        "heatingAppliance": True,
        "stateBoilerJurisdiction": False,
        "otherException": False,
        "location": "privateGarage",
        "hasIgnition": True,
        "vaporCapable": True,
        "gasException": False,
        "mechanicalException": False,
        "basis": "US",
        "impactProtected": False,
    }
    return dict(
        fact("garageAppliance", suffix, **{**fields, **changes}), edition="2023 ORSC"
    )


class GarageAppliance(unittest.TestCase):
    def compare(self, cases):
        for action in ("buildingReport", "buildingNotice"):
            rows = query({"action": action, "facts": [x for x, _ in cases]})["findings"]
            self.assertEqual(len(rows), len(cases))
            self.assertNotIn("PRIVATE", json.dumps(rows))
            for row, (request, status) in zip(rows, cases):
                self.assertEqual(row["status"], status, request)
                if status == FAIL:
                    self.assertTrue(row["why"] and row["nextStep"])
                if action == "buildingNotice":
                    self.assertTrue(
                        {
                            "heightUm",
                            "minimumUm",
                            "ignitionUm",
                            "applianceUm",
                        }.isdisjoint(row)
                    )
                elif status in (MET, FAIL):
                    r = request["garageApplianceReview"]
                    if row["rule"].endswith("Ignition"):
                        self.assertEqual(row["heightUm"], r["ignitionUm"])
                    if row["rule"].endswith("Clearance"):
                        self.assertEqual(row["heightUm"], r["applianceUm"])
                    if row["rule"].endswith("Anchorage"):
                        self.assertIn("interp-25-02", row["relatedSource"])

    def test_height_intervals(self):
        cases = []
        for basis, source, appliance in [
            ("US", 457200, 1828800),
            ("SI", 457000, 1829000),
        ]:
            for d, e, status in [
                (0, 0, MET),
                (-1, 0, FAIL),
                (0, 1, REVIEW),
                (1, 1, MET),
                (-1, 1, REVIEW),
            ]:
                for k in ["GasIgnition", "MechanicalIgnition"]:
                    cases.append(
                        (
                            survey(
                                k,
                                basis=basis,
                                ignitionUm=reading(source + d, e),
                                applianceUm=reading(200000),
                            ),
                            status,
                        )
                    )
                cases.append(
                    (
                        survey(
                            "Clearance",
                            basis=basis,
                            applianceUm=reading(appliance + d, e),
                            ignitionUm=reading(2000000),
                        ),
                        status,
                    )
                )
        self.compare(cases)

    def test_scope_and_protection(self):
        cases = [
            (survey(), MISSING),
            (survey(stateBoilerJurisdiction=None, ignitionUm=reading(500000)), MISSING),
            (survey(stateBoilerJurisdiction=True, ignitionUm=reading(500000)), REVIEW),
            (survey(ignitionUm=reading(500000), gasApplies=False), OUT),
            (
                survey(
                    "MechanicalIgnition", ignitionUm=reading(500000), gasApplies=False
                ),
                MET,
            ),
            (
                survey(location="communicatingNonliving", ignitionUm=reading(400000)),
                OUT,
            ),
            (
                survey(
                    "MechanicalIgnition",
                    location="communicatingNonliving",
                    ignitionUm=reading(400000),
                ),
                FAIL,
            ),
            (survey("Clearance", location="garage", applianceUm=reading(500000)), OUT),
            (
                survey("Clearance", impactProtected=True, applianceUm=reading(500000)),
                OUT,
            ),
            (
                survey(
                    "Clearance",
                    impactProtected=True,
                    subjectToDamage=True,
                    approvedBarrier=False,
                ),
                REVIEW,
            ),
            (survey("Clearance", impactProtected=False, approvedBarrier=True), REVIEW),
            (
                survey("Clearance", impactProtected=None, applianceUm=reading(400000)),
                MISSING,
            ),
            (survey(impactProtected=True, ignitionUm=reading(400000)), FAIL),
            (survey(ignitionUm=reading(400000), vaporCapable=False), OUT),
            (survey(ignitionUm=reading(400000), gasException=True), REVIEW),
            (survey(ignitionUm=reading(400000), mechanicalException=True), FAIL),
            (survey(ignitionUm=reading(400000), applianceUm=reading(500000)), REVIEW),
            (survey(ignitionUm=reading(500000), hasIgnition=False), REVIEW),
            (dict(survey(ignitionUm=reading(500000)), edition="2026 ORSC"), REVIEW),
        ]
        self.compare(cases)

    def test_alternatives(self):
        self.compare(
            [
                (
                    survey("Listing", listedForUse=False, alternativeApproved=True),
                    MISSING,
                ),
                (
                    survey(
                        "Listing",
                        listedForUse=False,
                        alternativeApproved=True,
                        evaluationApproved=False,
                    ),
                    REVIEW,
                ),
                (
                    survey(
                        "Listing",
                        listedForUse=False,
                        alternativeApproved=True,
                        evaluationApproved=True,
                    ),
                    MET,
                ),
                (
                    survey(
                        "Listing",
                        listedForUse=True,
                        labeledForUse=False,
                        alternativeApproved=False,
                    ),
                    FAIL,
                ),
                (
                    survey("Anchorage", fixedDesign=True, anchorageApproved=True),
                    MISSING,
                ),
                (survey("Anchorage", fixedDesign=True, insideOrMounted=False), OUT),
                (
                    survey(
                        "Anchorage",
                        fixedDesign=True,
                        insideOrMounted=True,
                        anchorageApproved=True,
                    ),
                    MET,
                ),
                (survey("Wood", woodCut=True, manufacturerAllows=False), MISSING),
                (survey("Wood", woodCut=True, manufacturerAllows=True), MET),
                (
                    survey(
                        "TrussCapacity",
                        addedLoad=True,
                        trussAltered=False,
                        capacityVerified=False,
                    ),
                    FAIL,
                ),
                (survey("Barrier", subjectToDamage=False), OUT),
            ]
        )

    @unittest.skipUnless(
        importlib.util.find_spec("ifcopenshell"), "optional IFC dependency"
    )
    def test_fixture(self):
        path = FIXTURES / "garage-appliance.ifc"
        manifest = json.loads(path.with_suffix(".json").read_text())

        def run():
            return [
                f
                for f in extract(path, manifest)[0]
                if f["rule"].startswith("garageAppliance")
            ]

        block = run()
        self.assertEqual(len(block), 55)
        self.assertTrue(all(f["coverageConfirmed"] for f in block))
        self.assertEqual(
            block[0]["garageApplianceReview"]["applianceUm"]["value"], 1900000
        )
        self.assertEqual(
            block[0]["garageApplianceReview"]["ignitionUm"]["value"], 2200000
        )
        gid, entry = next(iter(manifest["garageApplianceReviews"].items()))
        entry["surveyConfirmed"] = False
        bad = [f for f in run() if f["subject"] == gid]
        self.assertEqual(len(bad), 11)
        self.assertTrue(all(not f["coverageConfirmed"] for f in bad))
        rows = query({"action": "buildingReport", "facts": block + bad})["findings"]
        for private in ("PRIVATE", gid, entry["floor"], entry["ignition"]):
            self.assertNotIn(private, json.dumps(rows))
        self.assertTrue(all(row["status"] == MISSING for row in rows[55:]))
        for key in {r["rule"] for r in block}:
            statuses = {r["status"] for r in rows[:55] if r["rule"] == key}
            self.assertTrue({MET, FAIL} <= statuses, key)
            if key.endswith(("Ignition", "Clearance")):
                self.assertIn(REVIEW, statuses)
