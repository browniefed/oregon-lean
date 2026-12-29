"""Reviewed Oregon electrical hazard evidence, including actual IFC axis measurements."""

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


def seal(name="Distance", value=3050000, error=0, **changes):
    fields = {
        "divisionTwoExit": True,
        "exceptionClaimed": False,
        "sealPresent": True,
        "basis": "SI",
        "separationUm": {"value": value, "error": error},
        "method": "RMC",
        "methodPermitted": True,
        "threaded": True,
    }
    return fact("conduitSeal", name, **{**fields, **changes})


def bond(methods, **changes):
    fields = {
        "zoneScope": True,
        "metalRaceway": True,
        "exceptionClaimed": False,
        "methods": methods,
    }
    return fact("hazardBond", "Method", **{**fields, **changes})


class Direct(unittest.TestCase):
    def check(self, cases):
        for action in ("buildingReport", "buildingNotice"):
            rows = query({"action": action, "facts": [f for f, _ in cases]})["findings"]
            self.assertEqual([r["status"] for r in rows], [s for _, s in cases])
            self.assertNotIn("PRIVATE", json.dumps(rows))
            for row in rows:
                if row["status"] == FAIL:
                    self.assertTrue(row["why"] and row["nextStep"])
                if action == "buildingNotice":
                    self.assertTrue(
                        {"surveyUm", "maximumUm", "methodCount"}.isdisjoint(row)
                    )

    def test_limits(self):
        cases = []
        for basis, limit in (("US", 3048000), ("SI", 3050000)):
            for delta, error, expected in (
                (0, 0, MET),
                (1, 0, FAIL),
                (0, 1, REVIEW),
                (-1, 1, MET),
                (1, 1, REVIEW),
                (2, 1, FAIL),
            ):
                cases.append(
                    (seal(value=limit + delta, error=error, basis=basis), expected)
                )
        self.check(
            cases
            + [
                (seal(basis=None), MISSING),
                (seal(basis="other"), MISSING),
                (seal(divisionTwoExit=False), OUT),
                (seal(exceptionClaimed=True), REVIEW),
                (seal(sealPresent=False), REVIEW),
                (seal("Presence", sealPresent=False), FAIL),
                (seal("Thread", method="PVC80"), MET),
                (seal("Thread", method="PVC"), REVIEW),
                (seal("Thread", methodPermitted=False), REVIEW),
                (
                    seal("Fittings", reducerClaimed=True, prohibitedFitting=False),
                    REVIEW,
                ),
                (seal("Fittings", reducerClaimed=False), MISSING),
            ]
        )

    def test_partial_inventory(self):
        valid = {"kind": "threadedEntry", "wrenchTight": True}
        unknown = {"kind": "threadedHub", "listed": True}
        self.check(
            [
                (bond([]), FAIL),
                (bond(None), MISSING),
                (bond([unknown]), MISSING),
                (bond([{"kind": "other"}]), FAIL),
                (bond([unknown, valid]), MET),
                (bond([valid, {"kind": "unknown"}]), MISSING),
                (bond([valid], zoneScope=False), OUT),
                (bond([valid], exceptionClaimed=True), REVIEW),
                (bond([valid], metalRaceway=None), MISSING),
            ]
        )

    def test_sources(self):
        for prefix, count in [("501.15(B)(2)", 8), ("506.30(A)", 2)]:
            (row,) = inventory({"discipline": "electrical", "prefix": prefix})[
                "locators"
            ]
            self.assertEqual(len(row["rules"]), count)
            self.assertEqual(row["scope"], "partial")
            self.assertTrue(row["adoptionSource"].endswith("#page=1"))
            self.assertNotEqual(row["sha256"], row["adoptionSha256"])


@unittest.skipUnless(importlib.util.find_spec("ifcopenshell"), "optional IFC")
class Models(unittest.TestCase):
    def read(self, name="conduit-seal", edit=None, change=None):
        path = FIXTURES / (name + ".ifc")
        manifest = json.loads(path.with_suffix(".json").read_text())
        if edit:
            edit(next(iter(manifest["conduitSealReviews"].values())))
        with tempfile.TemporaryDirectory() as tmp:
            if change:
                source = path.read_text()
                self.assertIn(change[0], source)
                path = Path(tmp) / path.name
                path.write_text(source.replace(*change, 1))
                manifest["sha256"] = hashlib.sha256(path.read_bytes()).hexdigest()
            return extract(path, manifest)[0]

    def test_decisions(self):
        facts = self.read() + self.read("hazard-bond")
        self.assertEqual(len(facts), 50)
        rows = query({"action": "buildingReport", "facts": facts})["findings"]
        self.assertNotIn("PRIVATE", json.dumps(rows))
        for key in {r["rule"] for r in rows}:
            self.assertTrue(
                {MET, FAIL} <= {r["status"] for r in rows if r["rule"] == key}, key
            )
        distance = [r for r in rows if r["rule"] == "conduitSealDistance"]
        self.assertEqual(
            [d["status"] for d in distance], [MET, FAIL, REVIEW, REVIEW, FAIL]
        )
        self.assertEqual(distance[0]["surveyUm"], {"value": 3049000, "error": 21})
        self.assertEqual(distance[1]["surveyUm"]["value"], 3051000)
        self.assertEqual(distance[4]["maximumUm"], 3048000)
        self.assertEqual(
            [r["status"] for r in rows if r["rule"] == "hazardBondMethod"],
            [MET, FAIL, FAIL, MET, MISSING],
        )

    def test_bad_surveys(self):
        for edit in [
            lambda e: e.update(stationErrorUm=True),
            lambda e: e.update(stationErrorUm=-1),
            lambda e: e.update(separationUm=1),
            lambda e: e.update(runConfirmed=False),
            lambda e: e.update(seals=[]),
            lambda e: e["seals"].append(e["boundary"]),
        ]:
            self.assertEqual(
                [r["coverageConfirmed"] for r in self.read(edit=edit)[:9]],
                [False] * 8 + [True],
            )
        for change in [
            ("7049.,0.,0.", "7049.,1.,0."),
            ("7049.,0.,0.", "8049.,0.,0."),
            ("'Axis'", "'Body'"),
            ("DivisionTwoBoundary", "Unknown"),
            ("BoundarySeal", "Other"),
            ("OregonSealFitting", "Foreign"),
            ("CONDUITSEGMENT", "NOTDEFINED"),
            ("'Threaded'", "'SeparationUm'"),
            ("#29,#44,#48", "#29,#44,#44"),
            ("(#44,#48),$,#29", "(#44,#44),$,#29"),
        ]:
            with self.subTest(change=change):
                self.assertFalse(self.read(change=change)[0]["coverageConfirmed"])
