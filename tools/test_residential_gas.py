"""2023 ORSC LP regulator scope, vent comparisons and public reporting."""

import importlib.util
import json
import unittest

from building_ifc import extract
from law import query
from test_electrical_paths import FAIL, FIXTURES, MET, MISSING, OUT, REVIEW, fact
from test_residential_exhaust import reading


def regulator(check="Opening", **changes):
    fields = {
        "chapterApplies": True,
        "firstStageConfirmed": True,
        "lpSegment": "downstream",
        "lpClass": "secondStage",
        "otherException": False,
        "basis": "US",
        "hasBelow": True,
        "hasHazard": True,
        "ventKind": "combination",
    }
    return dict(
        fact("gasRegulator", check, **{**fields, **changes}), edition="2023 ORSC"
    )


class Regulator(unittest.TestCase):
    def compare(self, cases):
        for action in ("buildingReport", "buildingNotice"):
            rows = query({"action": action, "facts": [x for x, _ in cases]})["findings"]
            self.assertEqual(len(rows), len(cases))
            self.assertNotIn("PRIVATE", json.dumps(rows))
            for row, (request, expected) in zip(rows, cases):
                self.assertEqual(row["status"], expected, request)
                if expected == FAIL:
                    self.assertTrue(row["why"] and row["nextStep"])
                if action == "buildingNotice":
                    self.assertTrue(
                        {
                            "clearanceUm",
                            "minimumUm",
                            "ventSizeUm",
                            "connectionSizeUm",
                            "runUm",
                            "listedMaximumUm",
                        }.isdisjoint(row)
                    )
                elif request["rule"] == "gasRegulatorOpening" and expected in (
                    MET,
                    FAIL,
                ):
                    self.assertIn("ORSC G2403", row["scopeCitation"])
                    r = request["gasRegulatorReview"]
                    self.assertEqual(row["clearanceUm"], r["belowUm"])
                    self.assertEqual(
                        row["minimumUm"], 914000 if r["basis"] == "SI" else 914400
                    )

    def test_discharge(self):
        cases = [
            (regulator(), MISSING),
            (regulator(basis="unknown", belowUm=reading(1000000)), MISSING),
            (regulator(hasBelow=False), OUT),
            (regulator(hasBelow=False, belowUm=reading(0)), REVIEW),
            (regulator(chapterApplies=False), OUT),
            (regulator(lpClass="other"), OUT),
            (regulator(firstStageConfirmed=False, belowUm=reading(1000000)), MISSING),
            (regulator(lpSegment="regulator", belowUm=reading(1000000)), OUT),
            (regulator(lpSegment="upstream", belowUm=reading(1000000)), OUT),
            (regulator(lpSegment="mixed", belowUm=reading(1000000)), REVIEW),
            (regulator(lpClass="unclassified", belowUm=reading(1000000)), MISSING),
            (regulator(otherException=True), REVIEW),
            (regulator("Impact", outdoors=False), OUT),
            (regulator("Impact", outdoors=True), MISSING),
            (dict(regulator(belowUm=reading(990000)), edition="2026 ORSC"), REVIEW),
        ]
        for basis, limit in [("US", 914400), ("SI", 914000)]:
            for d, e, status in [
                (0, 0, MET),
                (-1, 0, FAIL),
                (0, 1, REVIEW),
                (1, 1, MET),
                (-1, 1, REVIEW),
            ]:
                cases.append(
                    (regulator(basis=basis, belowUm=reading(limit + d, e)), status)
                )
                cases.append(
                    (
                        regulator(
                            "Hazard",
                            lpClass="twoPsi",
                            basis=basis,
                            hazardUm=reading(1524000 + d, e),
                        ),
                        status,
                    )
                )
        self.compare(cases)

    def test_lines(self):
        cases = [
            (regulator("Size", ventKind="breatherOnly"), OUT),
            (regulator("Length", ventKind="noLine"), OUT),
            (regulator("Length", ventKind="unknown"), MISSING),
            (
                regulator("Length", runUm=reading(10), listedMaximumUm=reading(11)),
                MISSING,
            ),
            (
                regulator(
                    "Size",
                    sizeBasisConfirmed=True,
                    ventSizeUm=reading(20),
                    connectionSizeUm=reading(0),
                ),
                MISSING,
            ),
            (regulator("Independent", singleDevice=True), MISSING),
            (regulator("Independent", independentRoute=True, singleDevice=False), FAIL),
        ]
        for d, status in [(2, MET), (1, REVIEW), (-2, REVIEW), (-3, FAIL)]:
            cases.append(
                (
                    regulator(
                        "Size",
                        sizeBasisConfirmed=True,
                        ventSizeUm=reading(25000 + d, 1),
                        connectionSizeUm=reading(25000, 1),
                    ),
                    status,
                )
            )
            cases.append(
                (
                    regulator(
                        "Length",
                        instructionsConfirmed=True,
                        listedMaximumUm=reading(1000000, 1),
                        runUm=reading(1000000 - d, 1),
                    ),
                    status,
                )
            )
        self.compare(cases)

    @unittest.skipUnless(
        importlib.util.find_spec("ifcopenshell"), "optional IFC dependency"
    )
    def test_regulator_fixture(self):
        path = FIXTURES / "gas-regulator.ifc"
        manifest = json.loads(path.with_suffix(".json").read_text())

        def run():
            return [
                f
                for f in extract(path, manifest)[0]
                if f["rule"].startswith("gasRegulator")
            ]

        block = run()
        self.assertEqual(len(block), 36)
        self.assertTrue(all(f["coverageConfirmed"] for f in block))
        first = block[0]["gasRegulatorReview"]
        self.assertEqual(first["belowUm"]["value"], 915000)
        self.assertEqual(first["hazardUm"]["value"], 1525000)
        gid, entry = next(iter(manifest["gasRegulatorReviews"].items()))
        entry["hazards"].clear()
        bad = [f for f in run() if f["subject"] == gid]
        self.assertEqual(len(bad), 9)
        self.assertTrue(all(not f["coverageConfirmed"] for f in bad))
        rows = query({"action": "buildingReport", "facts": block + bad})["findings"]
        self.assertNotIn("PRIVATE", json.dumps(rows))
        self.assertNotIn(gid, json.dumps(rows))
        self.assertTrue(all(r["status"] == MISSING for r in rows[36:]))
        for key in {f["rule"] for f in block}:
            statuses = {r["status"] for r in rows[:36] if r["rule"] == key}
            self.assertTrue({MET, FAIL} <= statuses, key)
            if key in ("gasRegulatorOpening", "gasRegulatorHazard"):
                self.assertEqual(statuses, {MET, FAIL, REVIEW, OUT})
