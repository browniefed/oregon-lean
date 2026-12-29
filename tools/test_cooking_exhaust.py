"""2023 ORSC cooking checks via public reports, measurement and citation APIs."""

import importlib.util
import json
import unittest

from building_ifc import extract
from building_inventory import inventory
from law import query
from test_electrical_paths import FAIL, FIXTURES, MET, MISSING, OUT, REVIEW, fact
from test_residential_exhaust import reading


def kitchen(name, **changes):
    defaults = {
        "domesticCooking": True,
        "otherException": False,
        "openTopBroiler": True,
        "equipment": "hood",
        "basis": "US",
        "metalHood": True,
        "overheadPresent": True,
    }
    row = fact("cookingExhaust", name, **{**defaults, **changes})
    row["edition"] = "2023 ORSC"
    return row


class Cooking(unittest.TestCase):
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
                        {"gapUm", "flow", "cookerWidthUm", "minimumNm"}.isdisjoint(row)
                    )

    def test_ductless(self):
        fields = {
            "equipment": "ductless",
            "openTopBroiler": False,
            "installedPerInstructions": True,
            "hoodListed": True,
            "hoodLabeled": True,
            "naturalWithoutException": True,
            "continuousMechanical": True,
            "continuousFlow": reading(20000),
        }

        def claim(**changes):
            return kitchen("Ductless", **{**fields, **changes})

        cases = [
            (claim(), MET),
            (claim(continuousFlow=reading(19999)), FAIL),
            (claim(continuousFlow=reading(20000, 1)), REVIEW),
            (claim(basis="SI", continuousFlow=reading(9400)), MET),
            (claim(basis="SI", continuousFlow=reading(9399)), FAIL),
            (claim(equipment="hood"), OUT),
            (claim(otherException=True), REVIEW),
        ]
        for key in (
            "installedPerInstructions",
            "hoodListed",
            "hoodLabeled",
            "naturalWithoutException",
            "continuousMechanical",
        ):
            cases.extend(
                [(claim(**{key: False}), FAIL), (claim(**{key: None}), MISSING)]
            )
        self.check(cases)

    def test_limits(self):
        cases = []
        for basis, threshold, minimum, gap in (
            ("SI", 190000, 395000, 6400),
            ("US", 400000, 398780, 6350),
        ):
            for offset, error, result in [(0, 0, OUT), (0, 1, REVIEW), (1, 0, FAIL)]:
                cases.append(
                    (
                        kitchen(
                            "Makeup",
                            basis=basis,
                            exhaustCapacity=reading(threshold + offset, error),
                            makeupProvided=False,
                        ),
                        result,
                    )
                )
            for key, field, value in [
                ("Thickness", "thicknessNm", minimum),
                ("Clearance", "overheadGapUm", gap),
            ]:
                for offset, error, result in [
                    (0, 0, MET),
                    (0, 1, REVIEW),
                    (-1, 0, FAIL),
                ]:
                    cases.append(
                        (
                            kitchen(
                                key,
                                basis=basis,
                                **{field: reading(value + offset, error)}
                            ),
                            result,
                        )
                    )
        self.check(
            cases
            + [
                (
                    kitchen("BroilerHood", equipment="integral", integralListed=True),
                    MISSING,
                ),
                (
                    kitchen(
                        "BroilerHood",
                        equipment="integral",
                        integralListed=True,
                        integralLabeled=True,
                    ),
                    MET,
                ),
                (kitchen("BroilerHood", equipment="downdraft"), FAIL),
                (
                    kitchen(
                        "Width",
                        hoodWidthUm=reading(600000, 1),
                        cookerWidthUm=reading(600000),
                    ),
                    REVIEW,
                ),
                (kitchen("Clearance", overheadPresent=False), OUT),
                (kitchen("Clearance", overheadGapUm=reading(0)), FAIL),
                (kitchen("Provided", equipment=None), MISSING),
                (kitchen("Provided", equipment="none"), FAIL),
                (kitchen("Provided", domesticCooking=False), OUT),
                (kitchen("Makeup", equipment="ductless"), OUT),
                (
                    kitchen(
                        "MakeupDamper",
                        makeupProvided=False,
                        exhaustCapacity=reading(401000),
                    ),
                    REVIEW,
                ),
            ]
        )

    def test_locators(self):
        rows = inventory({"discipline": "residential", "prefix": "M1503"})["locators"]
        rules = [
            rule
            for r in rows
            if r["source"] == "ORSC 2023 amendment summary"
            for rule in r["rules"]
        ]
        self.assertEqual(len(set(rules)), 16)
        self.assertTrue(all(r.startswith("cookingExhaust") for r in rules))

    @unittest.skipUnless(importlib.util.find_spec("ifcopenshell"), "optional IFC")
    def test_fixture(self):
        model = FIXTURES / "cooking-exhaust.ifc"
        manifest = json.loads(model.with_suffix(".json").read_text())
        facts, _ = extract(model, manifest)
        self.assertEqual(len(facts), 144)
        rows = query({"action": "buildingReport", "facts": facts})["findings"]
        self.assertNotIn("PRIVATE", json.dumps(rows))
        for key in {r["rule"] for r in rows}:
            self.assertTrue(
                {MET, FAIL} <= {r["status"] for r in rows if r["rule"] == key}, key
            )
        self.assertEqual(
            [r["gapUm"]["value"] for r in rows if r.get("gapUm")], [10000, 5000, 5000]
        )
        self.assertEqual(
            [
                r["status"]
                for r in rows
                if r["rule"] == "cookingExhaustDuctless" and r["status"] != OUT
            ],
            [MET, FAIL],
        )
        self.assertEqual(
            [r["status"] for r in rows if r["rule"] == "cookingExhaustProvided"].count(
                FAIL
            ),
            1,
        )
