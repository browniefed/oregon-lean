"""Fuel gas interference and individual exhaust checks through the public API."""

import importlib.util
import json
import unittest

from building_ifc import extract
from law import query
from test_electrical_paths import FAIL, FIXTURES, MET, MISSING, OUT, REVIEW, fact
from test_residential_exhaust import reading


def survey(key, **changes):
    fields = {
        "gasApplies": True,
        "otherException": False,
        "interferes": True,
        "makeupProvided": True,
        "qualifyingCombustion": True,
        "individualVerified": True,
        "basis": "US",
        "servesArea": True,
        "roundDuct": True,
        "exhaustFlow": reading(400000),
        "supplyFlow": reading(400000),
        "diameterUm": reading(152400),
    }
    return dict(fact("gasMakeup", key, **{**fields, **changes}), edition="2023 ORSC")


class GasMakeupReview(unittest.TestCase):
    def check(self, cases):
        for action in ("buildingReport", "buildingNotice"):
            rows = query({"action": action, "facts": [entry for entry, _ in cases]})[
                "findings"
            ]
            self.assertNotIn("PRIVATE", json.dumps(rows))
            self.assertEqual(len(rows), len(cases))
            for row, (entry, status) in zip(rows, cases):
                self.assertEqual(row["status"], status, entry)
                if status == FAIL:
                    self.assertTrue(row["why"] and row["nextStep"])
                if action == "buildingNotice":
                    self.assertTrue(
                        {
                            "diameterUm",
                            "minimumUm",
                            "supplyFlow",
                            "triggerFlow",
                            "exhaustFlow",
                        }.isdisjoint(row)
                    )
                elif status in (MET, FAIL) and entry["rule"] in (
                    "gasMakeupDuct",
                    "gasMakeupQuantity",
                ):
                    record = entry["gasMakeupReview"]
                    self.assertEqual(row["exhaustFlow"], record["exhaustFlow"])
                    self.assertEqual(
                        row["triggerFlow"],
                        350000 if record["basis"] == "US" else 165200,
                    )
                    if entry["rule"] == "gasMakeupDuct":
                        self.assertEqual(
                            row["minimumUm"],
                            152400 if record["basis"] == "US" else 152000,
                        )
                        self.assertEqual(row["diameterUm"], record["diameterUm"])

    def test_trigger_and_minimum(self):
        cases = []
        for basis, x, d in (("US", 350000, 152400), ("SI", 165200, 152000)):
            for delta, err, status in (
                (0, 0, OUT),
                (-1, 1, OUT),
                (0, 1, REVIEW),
                (1, 1, REVIEW),
                (1, 0, MET),
            ):
                for k in ("Destination", "Duct", "Quantity"):
                    cases.append(
                        (
                            survey(k, basis=basis, exhaustFlow=reading(x + delta, err)),
                            status,
                        )
                    )
            for delta, err, status in (
                (0, 0, MET),
                (-1, 0, FAIL),
                (0, 1, REVIEW),
                (-1, 1, REVIEW),
                (1, 1, MET),
            ):
                cases.append(
                    (
                        survey("Duct", basis=basis, diameterUm=reading(d + delta, err)),
                        status,
                    )
                )
            for delta, status in (
                (2, MET),
                (1, REVIEW),
                (0, REVIEW),
                (-2, REVIEW),
                (-3, FAIL),
            ):
                cases.append(
                    (
                        survey(
                            "Quantity",
                            basis=basis,
                            exhaustFlow=reading(x + 100, 1),
                            supplyFlow=reading(x + 100 + delta, 1),
                        ),
                        status,
                    )
                )
        self.check(cases)

    def test_scope(self):
        self.check(
            [
                (
                    survey(
                        "Interference",
                        exhaustFlow=reading(100000),
                        qualifyingCombustion=False,
                        makeupProvided=False,
                        servesArea=False,
                        supplyFlow=None,
                    ),
                    FAIL,
                ),
                (
                    survey("Interference", exhaustFlow=None, qualifyingCombustion=None),
                    MET,
                ),
                (survey("Interference", interferes=False), OUT),
                (survey("Interference", interferes=None), MISSING),
                (survey("Destination", interferes=False, servesArea=False), FAIL),
                (survey("Destination", makeupProvided=False), REVIEW),
                (survey("Quantity", servesArea=False), REVIEW),
                (survey("Quantity", individualVerified=False), MISSING),
                (survey("Quantity", supplyFlow=None), MISSING),
                (survey("Quantity", supplyFlow=reading(400000)), MET),
                (survey("Duct", qualifyingCombustion=False), OUT),
                (survey("Duct", qualifyingCombustion=None), MISSING),
                (survey("Duct", roundDuct=False), REVIEW),
                (survey("Duct", diameterUm=None), MISSING),
                (survey("Duct", gasApplies=False), OUT),
                (survey("Duct", basis="other"), MISSING),
                (survey("Duct", otherException=True), REVIEW),
                (dict(survey("Duct"), edition="2026 ORSC"), REVIEW),
            ]
        )

    @unittest.skipUnless(
        importlib.util.find_spec("ifcopenshell"), "optional IFC dependency"
    )
    def test_fixture_and_missing_survey(self):
        path = FIXTURES / "gas-makeup.ifc"
        manifest = json.loads(path.with_suffix(".json").read_text())
        facts = extract(path, manifest)[0]
        self.assertEqual(len(facts), 20)
        self.assertEqual(facts[0]["gasMakeupReview"]["diameterUm"], reading(160000, 11))
        gid, entry = next(iter(manifest["gasMakeupReviews"].items()))
        entry["surveyConfirmed"] = False
        bad = [f for f in extract(path, manifest)[0] if f["subject"] == gid]
        self.assertEqual(len(bad), 4)
        self.assertTrue(all(not f["coverageConfirmed"] for f in bad))
        rows = query({"action": "buildingReport", "facts": facts + bad})["findings"]
        for private in ("PRIVATE", gid, entry["group"], entry["duct"]):
            self.assertNotIn(private, json.dumps(rows))
        self.assertTrue(all(r["status"] == MISSING for r in rows[20:]))
        for suffix, expected in {
            "Duct": [MET, FAIL, REVIEW, OUT, REVIEW],
            "Quantity": [MET, FAIL, REVIEW, OUT, REVIEW],
            "Destination": [MET, MET, MET, OUT, FAIL],
            "Interference": [MET, MET, MET, OUT, FAIL],
        }.items():
            self.assertEqual(
                [r["status"] for r in rows[:20] if r["rule"] == "gasMakeup" + suffix],
                expected,
            )
