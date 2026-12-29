"""Public checks of 2023 ORSC M1601 and M1603.1 survey evidence."""

import importlib.util
import json
import unittest

from building_ifc import extract
from law import query
from test_electrical_paths import FAIL, FIXTURES, MET, MISSING, OUT, REVIEW, fact
from test_residential_exhaust import reading


def run_fact(key, **changes):
    defaults = {
        "aboveGround": True,
        "otherException": False,
        "metal": True,
        "supportKind": "strap",
        "alternateSupports": False,
        "specialSupportRule": False,
        "approvedCoverBetween": False,
        "basis": "US",
    }
    data = fact("ductInstallation", key, **{**defaults, **changes})
    data["edition"] = "2023 ORSC"
    return data


def buried(key, **changes):
    defaults = {
        "underground": True,
        "otherException": False,
        "material": "metal",
        "basis": "US",
    }
    data = fact("buriedDuct", key, **{**defaults, **changes})
    data["edition"] = "2023 ORSC"
    return data


class DuctChecks(unittest.TestCase):
    def check(self, cases):
        for action in ("buildingReport", "buildingNotice"):
            rows = query({"action": action, "facts": [x for x, _ in cases]})["findings"]
            self.assertEqual([r["status"] for r in rows], [s for _, s in cases])
            self.assertNotIn("PRIVATE", json.dumps(rows))
            for row in rows:
                if row["status"] == FAIL:
                    self.assertTrue(row["why"] and row["nextStep"])
                if action == "buildingNotice":
                    self.assertTrue(
                        {
                            "minimumUm",
                            "maximumUm",
                            "strapWidthUm",
                            "supportSpacingUm",
                            "concreteThicknessUm",
                            "designTemperatureMilliF",
                            "designTemperatureMilliC",
                        }.isdisjoint(row)
                    )

    def test_limits(self):
        cases = []
        for basis, width, gap, temp, depth in [
            ("US", 12700, 101600, 150000, 50800),
            ("SI", 13000, 102000, 66000, 51000),
        ]:
            for offset, error, status in [
                (0, 0, MET),
                (0, 1, REVIEW),
                (1, 1, MET),
                (-1, 0, FAIL),
            ]:
                cases.extend(
                    [
                        (
                            run_fact(
                                "Strap",
                                basis=basis,
                                strapWidthUm=reading(width + offset, error),
                            ),
                            status,
                        ),
                        (
                            run_fact(
                                "Earth",
                                basis=basis,
                                earthGapUm=reading(gap + offset, error),
                            ),
                            status,
                        ),
                        (
                            run_fact(
                                "Earth",
                                basis=basis,
                                approvedCoverBetween=True,
                                earthGapUm=reading(25400 + offset, error),
                            ),
                            status,
                        ),
                        (
                            run_fact(
                                "Spacing",
                                basis=basis,
                                supportSpacingUm=reading(3048000 - offset, error),
                            ),
                            status,
                        ),
                        (
                            buried(
                                "PlasticHeat",
                                basis=basis,
                                material="plastic",
                                designTemperature=reading(temp - offset, error),
                            ),
                            status,
                        ),
                        (
                            buried(
                                "Corrosion",
                                basis=basis,
                                corrosionProtectionApproved=False,
                                fullyEncased=True,
                                concreteThicknessUm=reading(depth + offset, error),
                            ),
                            status,
                        ),
                    ]
                )
        self.check(cases)

    def test_partial_surveys(self):
        wrong = run_fact("Earth", earthGapUm=reading(110000))
        wrong["edition"] = "2026 ORSC"
        self.check(
            [
                (wrong, REVIEW),
                (
                    run_fact(
                        "Earth", earthGapUm=reading(90000), approvedCoverBetween=None
                    ),
                    MISSING,
                ),
                (run_fact("Earth", aboveGround=False), OUT),
                (run_fact("Gauge", supportKind="wire"), OUT),
                (
                    run_fact("Wire", supportKind="wire", galvanizedTwelveGauge=False),
                    FAIL,
                ),
                (run_fact("Spacing", alternateSupports=True), REVIEW),
                (
                    run_fact(
                        "Spacing",
                        specialSupportRule=True,
                        supportSpacingUm=reading(2000000),
                    ),
                    REVIEW,
                ),
                (
                    run_fact(
                        "Spacing",
                        listedFactoryDuct=True,
                        supportSpacingUm=reading(2000000),
                    ),
                    REVIEW,
                ),
                (run_fact("Spacing", metal=False), OUT),
                (run_fact("Spacing", supportKind="none"), REVIEW),
                (
                    run_fact(
                        "Tape",
                        metalTapeUsed=True,
                        onlyReplacementConnections=True,
                        tapeOnlyTransition=True,
                    ),
                    FAIL,
                ),
                (
                    run_fact(
                        "Tape",
                        metalTapeUsed=True,
                        onlyReplacementConnections=True,
                        tapeOnlyTransition=False,
                    ),
                    MET,
                ),
                (
                    run_fact("Tape", metalTapeUsed=True, tapeOnlyTransition=False),
                    MISSING,
                ),
                (run_fact("Tape", metalTapeUsed=False, tapeOnlyTransition=False), MET),
                (run_fact("Protection", beyondResidentialScope=False), OUT),
                (run_fact("Protection", beyondResidentialScope=True), MISSING),
                (buried("Corrosion", corrosionProtectionApproved=True), MET),
                (
                    buried(
                        "Corrosion",
                        fullyEncased=True,
                        concreteThicknessUm=reading(51000),
                    ),
                    MET,
                ),
                (buried("Corrosion", fullyEncased=False), MISSING),
                (
                    buried(
                        "Corrosion",
                        fullyEncased=False,
                        corrosionProtectionApproved=False,
                    ),
                    FAIL,
                ),
                (
                    buried(
                        "PlasticClass", plasticFittings=True, cellClassVerified=False
                    ),
                    FAIL,
                ),
                (buried("PlasticHeat", plasticFittings=False), OUT),
                (buried("Material", material="unknown"), MISSING),
                (
                    buried("Tested", testedBeforeCover=False, otherException=True),
                    REVIEW,
                ),
                (buried("Secured", underground=False), OUT),
            ]
        )

    @unittest.skipUnless(importlib.util.find_spec("ifcopenshell"), "optional IFC")
    def test_models(self):
        for name, key, count in [
            ("duct-installation", "ductInstallation", 120),
            ("buried-duct", "buriedDuct", 55),
        ]:
            model = FIXTURES / (name + ".ifc")
            manifest = json.loads(model.with_suffix(".json").read_text())
            facts, _ = extract(model, manifest)
            self.assertEqual(len(facts), count)
            rows = query({"action": "buildingReport", "facts": facts})["findings"]
            self.assertNotIn("PRIVATE", json.dumps(rows))
            for k in {r["rule"] for r in rows}:
                self.assertTrue(
                    {MET, FAIL} <= {r["status"] for r in rows if r["rule"] == k}, k
                )
            if key == "ductInstallation":
                self.assertEqual(
                    [
                        r["supportSpacingUm"]["value"]
                        for r in rows
                        if r.get("supportSpacingUm")
                    ],
                    [3000000, 3100000] * 2,
                )
            first = next(iter(manifest[key + "Reviews"].values()))
            first["measured"] = 999
            bad, _ = extract(model, manifest)
            self.assertFalse(bad[0]["coverageConfirmed"])
            self.assertTrue(bad[-1]["coverageConfirmed"])
