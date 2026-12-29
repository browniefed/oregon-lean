"""Exercise 2023 residential exhaust surveys through both public reports."""

import hashlib
import importlib.util
import json
import tempfile
import unittest
from pathlib import Path

from building_ifc import extract
from building_inventory import inventory
from law import query
from test_electrical_paths import FAIL, FIXTURES, MET, MISSING, OUT, REVIEW, fact


def reading(value, error=0):
    return {"value": value, "error": error}


def residential(key, suffix, **record):
    row = fact(key, suffix, basis="US", exceptionClaimed=False, **record)
    row["edition"] = "2023 ORSC"
    return row


def opening(items, kind="Mechanical"):
    return residential("exhaustOpening", kind, applicableOutlet=True, openings=items)


def intake(distance=2000000, above=0, error=0, **extra):
    return {
        "kind": "mechanical",
        "distanceUm": reading(distance, error),
        "aboveUm": reading(above, error),
        **extra,
    }


class Direct(unittest.TestCase):
    def check(self, cases):
        for action in ("buildingReport", "buildingNotice"):
            rows = query({"action": action, "facts": [f for f, _ in cases]})["findings"]
            self.assertEqual([r["status"] for r in rows], [s for _, s in cases])
            self.assertNotIn("PRIVATE", json.dumps(rows))
            for row in rows:
                if row["status"] == FAIL:
                    self.assertTrue(row["nextStep"] and row["why"])
                if action == "buildingNotice":
                    self.assertTrue(
                        {
                            "openingCount",
                            "transitionLengthUm",
                            "deficientOpenings",
                            "maximumUm",
                        }.isdisjoint(row)
                    )

    def test_opening_paths(self):
        clear = intake(3048000)
        short = intake(3047999, 914399, combination=False)
        window = {"kind": "window", "distanceUm": reading(914400)}
        wrong = opening([clear])
        wrong["edition"] = "2026 ORSC"
        self.check(
            [
                (opening([clear]), MET),
                (opening([short]), FAIL),
                (opening([clear, short]), FAIL),
                (opening([intake(), short]), FAIL),
                (opening([short, intake()]), FAIL),
                (opening([intake(combination=True, instructions=False)]), FAIL),
                (
                    opening(
                        [
                            dict(
                                intake(
                                    combination=True,
                                    instructions=True,
                                    livingSpace=True,
                                ),
                                aboveUm=None,
                            )
                        ]
                    ),
                    MET,
                ),
                (opening([intake(above=914400)]), MET),
                (opening([intake(above=914400, distanceUm=None)]), MET),
                (
                    opening(
                        [
                            {
                                "kind": "mechanical",
                                "combination": True,
                                "instructions": True,
                                "livingSpace": True,
                            }
                        ]
                    ),
                    MET,
                ),
                (opening([intake(instructions=False)]), FAIL),
                (opening([intake(distanceUm=None, combination=False)]), MISSING),
                (opening([intake(3048000, 0, 1, combination=False)]), REVIEW),
                (opening([intake(500000, 914400)]), REVIEW),
                (opening([intake()]), MISSING),
                (opening([intake(combination=True)]), MISSING),
                (
                    opening(
                        [intake(combination=True, instructions=True, livingSpace=True)]
                    ),
                    MET,
                ),
                (
                    opening(
                        [intake(combination=True, instructions=True, livingSpace=False)]
                    ),
                    FAIL,
                ),
                (opening([window], "Window"), MET),
                (opening([window]), OUT),
                (opening([]), OUT),
                (opening(None), MISSING),
                (opening([clear, {"kind": "unknown"}]), MISSING),
                (wrong, REVIEW),
            ]
        )

    def test_dryer(self):
        def dryer(name, **kw):
            return residential("dryerExhaust", name, conventionalDryer=True, **kw)

        self.check(
            [
                (dryer("Outlet", fullOpeningOutlet=True), MET),
                (dryer("Outlet", followsInstructions=True), MET),
                (dryer("Outlet", followsInstructions=False), MISSING),
                (
                    dryer("Outlet", followsInstructions=False, fullOpeningOutlet=False),
                    FAIL,
                ),
                (
                    dryer(
                        "Length",
                        transitionPresent=True,
                        transitionLengthUm=reading(2438400, 1),
                    ),
                    REVIEW,
                ),
                (dryer("Spacing", supportSpacingUm=reading(1219200)), MET),
                (dryer("Spacing", supportSpacingUm=reading(1219201)), FAIL),
                (dryer("Makeup", exhaustCfm=reading(200)), OUT),
                (dryer("Makeup", exhaustCfm=reading(200, 1)), REVIEW),
                (
                    dryer("Makeup", exhaustCfm=reading(201), makeupAirProvided=False),
                    FAIL,
                ),
                (
                    dryer(
                        "Closet", dryerCloset=True, closetOpeningSqIn=reading(100, 1)
                    ),
                    REVIEW,
                ),
            ]
        )

    def test_citations(self):
        for prefix, count, page in [("M1502", 16, 168), ("M1504.3", 4, 169)]:
            rows = inventory({"discipline": "residential", "prefix": prefix})[
                "locators"
            ]
            active = [
                r
                for r in rows
                if r["source"] == "ORSC 2023 amendment summary" and r["rules"]
            ]
            self.assertEqual({r["page"] for r in active}, {page})
            self.assertEqual(len({rule for r in active for rule in r["rules"]}), count)


@unittest.skipUnless(importlib.util.find_spec("ifcopenshell"), "optional IFC")
class Models(unittest.TestCase):
    def read(self, name="dryer-exhaust", edit=None, change=None):
        path = FIXTURES / (name + ".ifc")
        manifest = json.loads(path.with_suffix(".json").read_text())
        if edit:
            edit(next(iter(manifest["dryerExhaustReviews"].values())))
        with tempfile.TemporaryDirectory() as tmp:
            if change:
                source = path.read_text()
                self.assertIn(change[0], source)
                path = Path(tmp) / path.name
                path.write_text(source.replace(*change, 1))
                manifest["sha256"] = hashlib.sha256(path.read_bytes()).hexdigest()
            return extract(path, manifest)[0]

    def test_both_fixtures(self):
        facts = self.read() + self.read("exhaust-opening")
        self.assertEqual(len(facts), 64)
        rows = query({"action": "buildingReport", "facts": facts})["findings"]
        self.assertNotIn("PRIVATE", json.dumps(rows))
        for key in {r["rule"] for r in rows}:
            self.assertTrue(
                {MET, FAIL} <= {r["status"] for r in rows if r["rule"] == key}, key
            )
        lengths = [r for r in rows if r["rule"] == "dryerExhaustLength"]
        self.assertEqual([r["status"] for r in lengths], [MET, FAIL, OUT])
        self.assertEqual(lengths[0]["transitionLengthUm"], reading(2400000, 42))
        self.assertEqual(lengths[1]["transitionLengthUm"]["value"], 2500000)
        self.assertEqual(
            [r["status"] for r in rows if r["rule"] == "exhaustOpeningMechanical"],
            [MET, FAIL, MET, MET],
        )

    def test_neighboring_surveys(self):
        # Move the second survey's gravity intake beside the first exhaust.
        facts = self.read(
            "exhaust-opening", change=("11000.,0.,1500.", "800.,0.,1500.")
        )
        self.assertLess(facts[0]["exhaustOpeningReview"]["nearestOtherUm"], 914400)
        rows = query({"action": "buildingReport", "facts": facts[:4]})["findings"]
        self.assertEqual([r["status"] for r in rows], [REVIEW] * 4)

    def test_bad_path(self):
        for edit in [
            lambda e: e.update(positionErrorUm=True),
            lambda e: e.update(transition=None),
            lambda e: e.update(transitionLengthUm=100),
            lambda e: e.pop("pathConfirmed"),
        ]:
            facts = self.read(edit=edit)
            self.assertEqual(
                [r["coverageConfirmed"] for r in facts[:17]], [False] * 16 + [True]
            )
        for change in [
            ("FLEXIBLESEGMENT", "RIGIDSEGMENT"),
            ("TUMBLEDRYER", "DISHWASHER"),
            ("SupportSpacingUm", "TransitionLengthUm"),
        ]:
            self.assertFalse(self.read(change=change)[0]["coverageConfirmed"])
        for change in [("1200.,1200.,0.", "1200.,0.,0."), ("'Curve3D'", "'Other'")]:
            facts = self.read(change=change)[:16]
            self.assertNotIn("transitionLengthUm", facts[0]["dryerExhaustReview"])
            rows = query({"action": "buildingReport", "facts": facts})["findings"]
            self.assertEqual(
                [r["rule"] for r in rows if r["status"] != MET], ["dryerExhaustLength"]
            )
