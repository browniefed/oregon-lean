"""Retrospective 2023 ORSC records, unit gates and timing uncertainty."""

import importlib.util
import json
import unittest

from building_ifc import extract
from law import query
from test_electrical_paths import FAIL, FIXTURES, MET, MISSING, OUT, REVIEW, fact
from test_residential_exhaust import reading


def hold(suffix="Duration", **changes):
    fields = {
        "chapterApplies": True,
        "permanent": True,
        "lpGas": False,
        "nfpa58": False,
        "otherException": False,
        "homogeneous": True,
        "welded": False,
        "basis": "US",
        "serviceMilliInWC": reading(13999),
    }
    return dict(fact("gasHold", suffix, **{**fields, **changes}), edition="2023 ORSC")


class GasHold(unittest.TestCase):
    def compare(self, cases):
        for action in ("buildingReport", "buildingNotice"):
            rows = query({"action": action, "facts": [f for f, _ in cases]})["findings"]
            self.assertEqual(len(rows), len(cases))
            self.assertNotIn("PRIVATE", json.dumps(rows))
            for row, (request, status) in zip(rows, cases):
                self.assertEqual(row["status"], status, request)
                if status == FAIL:
                    self.assertTrue(row["why"] and row["nextStep"])
                if action == "buildingNotice":
                    self.assertTrue(
                        {
                            "minimumMilliPsi",
                            "requiredMilliPsi",
                            "requiredSeconds",
                            "heldSeconds",
                        }.isdisjoint(row)
                    )
                elif status in (MET, FAIL) and request["rule"] == "gasHoldDuration":
                    r = request["gasHoldReview"]
                    self.assertEqual(row["heldSeconds"], r["heldSeconds"])
                    self.assertEqual(
                        row["requiredSeconds"],
                        1800
                        if r["welded"] or r["serviceMilliInWC"]["value"] > 14000
                        else 900,
                    )

    def test_band(self):
        cases = [
            (hold(), MISSING),
            (hold(heldSeconds=reading(2000), basis="SI"), REVIEW),
            (hold(heldSeconds=reading(2000), homogeneous=False), REVIEW),
            (hold(heldSeconds=reading(2000), permanent=False), REVIEW),
            (hold(heldSeconds=reading(2000), lpGas=True), MISSING),
            (
                hold(
                    heldSeconds=reading(2000),
                    lpGas=True,
                    firstStageConfirmed=True,
                    lpSegment="upstream",
                ),
                OUT,
            ),
            (hold(heldSeconds=reading(2000), nfpa58=True), REVIEW),
            (
                hold(
                    heldSeconds=reading(2000),
                    lpGas=True,
                    firstStageConfirmed=True,
                    lpSegment="downstream",
                    nfpa58=True,
                ),
                OUT,
            ),
            (dict(hold(heldSeconds=reading(2000)), edition="2025 OMSC"), REVIEW),
        ]
        for p, e in [(14000, 0), (13999, 1), (14001, 1)]:
            cases.append(
                (
                    hold(serviceMilliInWC=reading(p, e), heldSeconds=reading(2000)),
                    REVIEW,
                )
            )
        for welded, service, pressure, duration in [
            (False, 13999, 10000, 900),
            (False, 14001, 60000, 1800),
            (True, 13999, 60000, 1800),
        ]:
            common = {"welded": welded, "serviceMilliInWC": reading(service)}
            for d, e, status in [
                (0, 0, MET),
                (-1, 0, FAIL),
                (0, 1, REVIEW),
                (1, 1, MET),
                (-1, 1, REVIEW),
            ]:
                cases.append(
                    (
                        hold(
                            "Pressure",
                            minimumMilliPsi=reading(pressure + d, e),
                            **common,
                        ),
                        status,
                    )
                )
                cases.append(
                    (hold(heldSeconds=reading(duration + d, e), **common), status)
                )
        self.compare(cases)

    def test_incomplete_and_conflicting_records(self):
        cases = []
        for key in (
            "inventoryConfirmed",
            "recordConfirmed",
            "recordRef",
            "chapterApplies",
            "permanent",
            "lpGas",
            "nfpa58",
            "otherException",
            "homogeneous",
            "basis",
            "welded",
            "serviceMilliInWC",
            "heldSeconds",
        ):
            f = hold(heldSeconds=reading(7200))
            del f["gasHoldReview"][key]
            cases.append((f, MISSING))
        cases.extend(
            [
                (hold(lpSegment="downstream", heldSeconds=reading(7200)), REVIEW),
                (
                    hold(
                        lpGas=True,
                        firstStageConfirmed=True,
                        lpSegment="mixed",
                        heldSeconds=reading(7200),
                    ),
                    REVIEW,
                ),
                (hold(otherException=True, heldSeconds=reading(7200)), REVIEW),
                (hold(serviceMilliInWC=reading(0), heldSeconds=reading(7200)), MISSING),
                (hold(chapterApplies=False, heldSeconds=reading(7200)), OUT),
            ]
        )
        self.compare(cases)

    def test_inspection(self):
        self.compare(
            [
                (hold("Activation", meterActivated=False), OUT),
                (hold("Activation", meterActivated=True), MISSING),
                (
                    hold(
                        "Rough",
                        roughSequence=True,
                        sizeVerified=True,
                        materialVerified=True,
                    ),
                    MISSING,
                ),
                (
                    hold("Instrument", deviceVerified=True, calibrationVerified=False),
                    FAIL,
                ),
                (
                    hold(
                        "Gauge", mechanicalGauge=False, serviceMilliInWC=reading(14001)
                    ),
                    OUT,
                ),
                (hold("Gauge", mechanicalGauge=True, scalePsi="100"), REVIEW),
                (
                    hold(
                        "Gauge",
                        mechanicalGauge=True,
                        scalePsi="unknown",
                        serviceMilliInWC=reading(14001),
                    ),
                    MISSING,
                ),
                (hold("Drop", welded=True, perceptibleDrop=False), REVIEW),
                (
                    hold(
                        "Drop", serviceMilliInWC=reading(14001), perceptibleDrop=False
                    ),
                    REVIEW,
                ),
                (hold("Drop", perceptibleDrop=True), FAIL),
            ]
        )

    @unittest.skipUnless(
        importlib.util.find_spec("ifcopenshell"), "optional IFC dependency"
    )
    def test_completed_tasks(self):
        path = FIXTURES / "gas-hold.ifc"
        manifest = json.loads(path.with_suffix(".json").read_text())

        def run():
            return [
                f for f in extract(path, manifest)[0] if f["rule"].startswith("gasHold")
            ]

        block = run()
        self.assertEqual(len(block), 55)
        self.assertTrue(all(f["coverageConfirmed"] for f in block))
        self.assertEqual(block[0]["gasHoldReview"]["heldSeconds"], reading(1800))
        gid, entry = next(iter(manifest["gasHoldReviews"].items()))
        entry["holdConfirmed"] = False
        bad = [r for r in run() if r["subject"] == gid]
        self.assertEqual(len(bad), 11)
        self.assertTrue(all(not r["coverageConfirmed"] for r in bad))
        rows = query({"action": "buildingReport", "facts": block + bad})["findings"]
        for private in ("PRIVATE", gid, entry["task"], "T23:52:00Z"):
            self.assertNotIn(private, json.dumps(rows))
        self.assertTrue(all(r["status"] == MISSING for r in rows[55:]))
        for f, row in zip(block, rows):
            if row["status"] in (MET, FAIL):
                self.assertEqual(
                    "ORSC G2403" in row.get("scopeCitation", ""),
                    f["gasHoldReview"]["lpGas"],
                )
        for key in {f["rule"] for f in block}:
            statuses = {r["status"] for r in rows[:55] if r["rule"] == key}
            self.assertTrue({MET, FAIL} <= statuses, key)
            if key == "gasHoldDuration":
                self.assertIn(REVIEW, statuses)
