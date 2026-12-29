"""PV access decisions, threshold inclusivity, scope and public evidence boundaries."""

import importlib.util
import json
import unittest

from building_ifc import extract
from law import query
from test_electrical_paths import FAIL, FIXTURES, MET, MISSING, OUT, REVIEW, fact
from test_residential_exhaust import reading


def path(check="Traverse", **changes):
    values = {
        "solarRoofPlane": True,
        "otherException": False,
        "townhouseGrouping": False,
        "nonhabitableAccessory": False,
        "basis": "US",
        "dimensionsVerified": True,
        "arrayXUm": reading(5000000),
        "arrayYUm": reading(4000000),
        "roofXUm": reading(8000000),
        "roofYUm": reading(10000000),
        "arrayAreaMm2": reading(22500000),
        "longestUm": reading(5000000),
        "steep": True,
        "intersectingClearPlane": True,
        "reducedClaimed": True,
        "horizontalRidge": True,
        "commonAtticVerified": True,
        "traverseUm": reading(914400),
    }
    return dict(fact("pvPath", check, **{**values, **changes}), edition="2023 ORSC")


class PvPath(unittest.TestCase):
    def cases(self, cases):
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
                        {"limitUm", "limitMm2", "distanceUm", "blockMm2"}.isdisjoint(
                            row
                        )
                    )

    def test_routes(self):
        self.cases(
            [
                (path(), OUT),
                (path(arrayXUm=reading(5000000, 1)), REVIEW),
                (path(roofYUm=reading(9999999)), MET),
                (path(roofYUm=reading(9999999), traverseUm=reading(914399)), FAIL),
                (path(roofYUm=reading(9999999), traverseUm=reading(914399, 1)), REVIEW),
                (
                    path(
                        roofYUm=reading(9999999), traverseUm=reading(914000), basis="SI"
                    ),
                    MET,
                ),
                (path(roofYUm=reading(3000000)), REVIEW),
                (path(commonAtticVerified=False), MISSING),
                (path(intersectingClearPlane=False), REVIEW),
                (path(longestUm=reading(45720001)), REVIEW),
                (path(steep=False), REVIEW),
                (path(arrayAreaMm2=reading(92903040)), OUT),
                (path(arrayAreaMm2=reading(92903041)), REVIEW),
                (path(arrayAreaMm2=reading(92903040), basis="SI"), REVIEW),
                (path(arrayAreaMm2=reading(19999999)), REVIEW),
                (path("Ridge", ridgeMinimumUm=reading(304800)), MET),
                (path("Ridge", ridgeMinimumUm=reading(304800), basis="SI"), FAIL),
                (
                    path(
                        "Sides",
                        reducedClaimed=False,
                        bottomUsed=False,
                        thirdSideUm=reading(914400),
                    ),
                    MET,
                ),
                (
                    path(
                        "Sides",
                        reducedClaimed=False,
                        bottomUsed=True,
                        thirdSideUm=reading(914400),
                    ),
                    REVIEW,
                ),
                (path("Bottom", bottomUsed=True), FAIL),
                (path("Bottom", bottomUsed=True, steep=False), OUT),
                (path("Bottom", bottomUsed=False, townhouseGrouping=True), REVIEW),
                (path("Support", supported=True, otherException=True), REVIEW),
                (dict(path(), edition="2026 ORSC"), REVIEW),
            ]
        )

    def test_intermediate(self):
        def interior(check="Intermediate", **values):
            base = {
                "longestUm": reading(45720001),
                "reducedClaimed": False,
                "intermediateWidthUm": reading(914400),
            }
            return path(check, **{**base, **values})

        self.cases(
            [
                (interior(), MET),
                (interior(longestUm=reading(45720000)), OUT),
                (interior(longestUm=reading(45720000, 1)), REVIEW),
                (
                    interior(
                        longestUm=reading(45720000), arrayAreaMm2=reading(2090318401)
                    ),
                    MET,
                ),
                (interior("Spacing", longestBlockUm=reading(45720001)), FAIL),
                (interior("Spacing", longestBlockUm=reading(45720000)), MET),
                (
                    interior(
                        "Blocks",
                        arrayAreaMm2=reading(2100000000),
                        largestBlockMm2=reading(2090318400),
                    ),
                    MET,
                ),
                (
                    interior(
                        "Blocks",
                        arrayAreaMm2=reading(2100000000),
                        largestBlockMm2=reading(2090318401),
                    ),
                    FAIL,
                ),
                (
                    interior(
                        "Blocks",
                        arrayAreaMm2=reading(2100000000),
                        largestBlockMm2=reading(2090318401),
                        basis="SI",
                    ),
                    MET,
                ),
                (interior("Cutouts", cutoutsAdjacent=False), FAIL),
                (interior("Reach", cutoutsAdjacent=False), MISSING),
                (
                    interior(
                        "Reach", cutoutsAdjacent=True, farthestCutoutUm=reading(7620000)
                    ),
                    MET,
                ),
                (
                    interior(
                        "Reach", cutoutsAdjacent=True, farthestCutoutUm=reading(7620001)
                    ),
                    FAIL,
                ),
            ]
        )

    def test_exceptions_and_obstructions(self):
        def accessory(**values):
            return path(
                "Support", nonhabitableAccessory=True, supported=False, **values
            )

        self.cases(
            [
                (accessory(twoHourSeparation=True), OUT),
                (accessory(separationUm=reading(1524000)), OUT),
                (accessory(separationUm=reading(1524000, 1)), REVIEW),
                (accessory(separationUm=reading(1523999)), MISSING),
                (
                    accessory(separationUm=reading(1523999), twoHourSeparation=False),
                    FAIL,
                ),
                (
                    path(
                        "Valley", valleyPresent=True, valleyDistanceUm=reading(304800)
                    ),
                    REVIEW,
                ),
                (
                    path(
                        "Raceways", racewayCrossing=True, flatRoof=False, bridged=True
                    ),
                    FAIL,
                ),
                (path("Raceways", racewayCrossing=True, flatRoof=True), REVIEW),
                (
                    path("Raceways", racewayCrossing=True, steep=False, flatRoof=False),
                    REVIEW,
                ),
                (
                    path(
                        "Raceways",
                        racewayCrossing=True,
                        steep=False,
                        flatRoof=True,
                        bridged=True,
                    ),
                    MET,
                ),
            ]
        )

    @unittest.skipUnless(importlib.util.find_spec("ifcopenshell"), "optional IFC")
    def test_model(self):
        model = FIXTURES / "pv-path.ifc"
        manifest = json.loads(model.with_suffix(".json").read_text())
        block = extract(model, manifest)[0]
        self.assertEqual(len(block), 128)
        self.assertTrue(all(f["coverageConfirmed"] for f in block))
        gid, entry = next(iter(manifest["pvPathReviews"].items()))
        entry["roofPlan"] = entry["arrayPlan"]
        invalid = [f for f in extract(model, manifest)[0] if f["subject"] == gid]
        self.assertEqual(len(invalid), 16)
        self.assertTrue(all(not r["coverageConfirmed"] for r in invalid))
        rows = query({"action": "buildingReport", "facts": block + invalid})["findings"]
        self.assertNotIn(gid, json.dumps(rows))
        self.assertNotIn("PRIVATE", json.dumps(rows))
        self.assertTrue(all(r["status"] == MISSING for r in rows[128:]))
        for rule in {f["rule"] for f in block}:
            statuses = {r["status"] for r in rows[:128] if r["rule"] == rule}
            self.assertTrue({MET, FAIL} <= statuses, rule)
            if rule == "pvPathTraverse":
                self.assertEqual(statuses, {MET, FAIL, REVIEW, OUT})
