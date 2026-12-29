"""ORSC R324.7 eligibility, corrected panel reservation and attic raceway."""

import importlib.util
import json
import unittest

from building_ifc import extract
from law import query
from test_electrical_paths import FAIL, FIXTURES, MET, MISSING, OUT, REVIEW, fact
from test_residential_exhaust import reading


def ready(suffix="Reservation", **changes):
    fields = {
        "qualifyingNewDwelling": True,
        "renewableException": False,
        "lowResourceApproved": False,
        "infeasibilityApproved": False,
        "otherException": False,
        "mainService": True,
        "basis": "US",
        "orientedRoofMm2": reading(55741824),
        "atticRaceway": True,
        "boxMeasurementVerified": True,
        "dualPoleReserved": True,
        "axisVerified": True,
    }
    return dict(
        fact("solarReady", suffix, **{**fields, **changes}), edition="2023 ORSC"
    )


class SolarReady(unittest.TestCase):
    def check(self, cases):
        for action in ("buildingReport", "buildingNotice"):
            rows = query({"action": action, "facts": [r for r, _ in cases]})["findings"]
            self.assertEqual(len(rows), len(cases))
            self.assertNotIn("PRIVATE", json.dumps(rows))
            for row, (request, expected) in zip(rows, cases):
                self.assertEqual(row["status"], expected, request)
                if expected == FAIL:
                    self.assertTrue(row["why"] and row["nextStep"])
                if action == "buildingNotice":
                    self.assertTrue(
                        {"limitUm", "dimensionUm", "secondDimensionUm"}.isdisjoint(row)
                    )
                elif row["rule"] in (
                    "solarReadyLabel",
                    "solarReadyReservation",
                ) and expected in (MET, FAIL):
                    self.assertTrue(
                        row["relatedSource"].endswith("23orsc-errata.pdf#page=1")
                    )

    def test_eligibility(self):
        self.check(
            [
                (ready(), MET),
                (ready(qualifyingNewDwelling=False), OUT),
                (ready(renewableException=True), OUT),
                (ready(lowResourceApproved=True), OUT),
                (ready(infeasibilityApproved=True), OUT),
                (ready(lowResourceApproved=None), MISSING),
                (ready(otherException=True), REVIEW),
                (ready(orientedRoofMm2=reading(55741823)), OUT),
                (ready(orientedRoofMm2=reading(55741824, 1)), REVIEW),
                (ready(orientedRoofMm2=reading(55740000), basis="SI"), MET),
                (ready(orientedRoofMm2=reading(55739999), basis="SI"), OUT),
                (ready(dualPoleReserved=False), FAIL),
                (ready(atticRaceway=False), MET),
                (ready("PanelMetal", atticRaceway=False), REVIEW),
                (
                    ready("Label", dualPoleReserved=False, reservationLabel=True),
                    MISSING,
                ),
                (ready("Label", reservationLabel=False), FAIL),
                (ready("Label", reservationLabel=True), MET),
                (dict(ready(), edition="2026 ORSC"), REVIEW),
            ]
        )

    def test_dimensions(self):
        cases = []
        for suffix, field, us, si in [
            ("Distance", "separationUm", 609600, 610000),
            ("Size", "tradeSizeUm", 19050, 19000),
            ("Clearance", "verticalUm", 914400, 914000),
            ("Insulation", "aboveInsulationUm", 152400, 152000),
        ]:
            for basis, limit in [("US", us), ("SI", si)]:
                for delta, error, status in [(0, 0, MET), (0, 1, REVIEW), (1, 0, FAIL)]:
                    value = limit + (delta if suffix == "Distance" else -delta)
                    cases.append(
                        (
                            ready(
                                suffix, basis=basis, **{field: reading(value, error)}
                            ),
                            status,
                        )
                    )
        self.check(
            cases
            + [
                (
                    ready(
                        "PanelSize", panelXUm=reading(101600), panelYUm=reading(101600)
                    ),
                    MET,
                ),
                (
                    ready(
                        "PanelSize", panelXUm=reading(101600), panelYUm=reading(101599)
                    ),
                    FAIL,
                ),
                (
                    ready(
                        "PanelSize",
                        panelXUm=reading(101600),
                        panelYUm=reading(101599, 1),
                    ),
                    REVIEW,
                ),
                (
                    ready(
                        "PanelSize",
                        panelXUm=reading(101600),
                        panelYUm=reading(101600),
                        boxMeasurementVerified=False,
                    ),
                    MISSING,
                ),
                (
                    ready("Distance", separationUm=reading(0), axisVerified=False),
                    MISSING,
                ),
            ]
        )

    @unittest.skipUnless(importlib.util.find_spec("ifcopenshell"), "optional IFC")
    def test_model(self):
        path = FIXTURES / "solar-ready.ifc"
        manifest = json.loads(path.with_suffix(".json").read_text())

        def run():
            return [
                f
                for f in extract(path, manifest)[0]
                if f["rule"].startswith("solarReady")
            ]

        block = run()
        self.assertEqual(len(block), 52)
        self.assertTrue(all(f["coverageConfirmed"] for f in block))
        self.assertEqual(block[0]["solarReadyReview"]["panelXUm"], reading(102000))
        gid, entry = next(iter(manifest["solarReadyReviews"].items()))
        entry["atticBox"] = entry["panelBox"]
        invalid = [f for f in run() if f["subject"] == gid]
        self.assertEqual(len(invalid), 13)
        self.assertTrue(all(not r["coverageConfirmed"] for r in invalid))
        rows = query({"action": "buildingReport", "facts": block + invalid})["findings"]
        self.assertNotIn(gid, json.dumps(rows))
        self.assertNotIn("PRIVATE", json.dumps(rows))
        self.assertTrue(all(r["status"] == MISSING for r in rows[52:]))
        for rule in {f["rule"] for f in block}:
            statuses = {r["status"] for r in rows[:52] if r["rule"] == rule}
            self.assertTrue({MET, FAIL} <= statuses, rule)
