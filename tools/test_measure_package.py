"""New-dwelling additional measures under the 2026 Oregon prescriptive path."""

import importlib.util
import json
import unittest
from pathlib import Path

from building_ifc import extract
from building_inventory import inventory
from law import query

MODEL = Path(__file__).parent / "fixtures" / "building" / "dwelling-measures.ifc"
MET, FAIL = "conditionMet", "conditionFailed"
MISSING, REVIEW, OUT = "missingEvidence", "requiresReview", "inapplicable"


def reading(value, error=0):
    return {"value": value, "error": error}


def case(check, selected=(), **data):
    return {
        "rule": "dwellingMeasure" + check,
        "subject": "PRIVATE-ID",
        "evidenceRef": "PRIVATE-FILE",
        "edition": "2026 ORSC",
        "unit": "determination",
        "coverageConfirmed": True,
        "scopeConfirmed": True,
        "exceptionsCleared": True,
        "measurePackageReview": {
            "recordRef": "PRIVATE-REVIEW",
            "recordConfirmed": True,
            "inventoryConfirmed": True,
            "newDwelling": True,
            "prescriptive": True,
            "routeVerified": True,
            "basis": "US",
            "dwellingMm2": reading(139354560),
            "exteriorDuctException": False,
            "coolingOptOut": False,
            "earlierClaimsVerified": True,
            **{f"claim{i}": i in selected for i in range(1, 9)},
            **data,
        },
    }


class NewDwelling(unittest.TestCase):
    def check(self, cases):
        for action in ("buildingReport", "buildingNotice"):
            rows = query({"action": action, "facts": [f for f, _ in cases]})["findings"]
            self.assertEqual(len(rows), len(cases))
            self.assertNotIn("PRIVATE", json.dumps(rows))
            for row, (request, expected) in zip(rows, cases):
                with self.subTest(request=request):
                    self.assertEqual(row["status"], expected)
                    if action == "buildingNotice":
                        self.assertNotIn("comparisons", row)
                        self.assertNotIn("adjustments", row)
            if action == "buildingReport":
                report = rows
        return report

    def test_counts(self):
        cases = [
            (case("Compatibility", [3, 6]), FAIL),
            (case("Compatibility", [4, 6]), FAIL),
            (case("Compatibility", [3, 4]), MET),
            (case("Count", [1, 3, 6]), FAIL),
            (case("Count", [1], claim8=None), MISSING),
            (case("Count", [2], earlierClaimsVerified=False), MISSING),
            (case("Count", [1], routeVerified=False), MISSING),
            (case("Count", [1], newDwelling=False), OUT),
            (case("Count", [1], prescriptive=False), REVIEW),
            (
                case(
                    "Count",
                    [1, 2, 3, 4],
                    coolingOptOut=True,
                    exteriorDuctException=True,
                ),
                FAIL,
            ),
            (case("Count", [5]), MISSING),
            (case("Count", [8], installedOnSite=False), REVIEW),
            (
                case(
                    "Count",
                    [8],
                    installedOnSite=True,
                    conditionedMm2=reading(139354561),
                    dwellingMm2=reading(139354561),
                    renewableMilliW=reading(20000000),
                ),
                FAIL,
            ),
        ]
        for basis, edge in (("SI", 139400000), ("US", 139354560)):
            for offset in (0, 1):
                for extra, duct, cooling in [
                    (0, False, False),
                    (1, True, False),
                    (2, False, True),
                ]:
                    needed = 1 + offset + extra
                    for count, expected in [(needed, MET), (needed - 1, FAIL)]:
                        cases.append(
                            (
                                case(
                                    "Count",
                                    range(1, count + 1),
                                    basis=basis,
                                    dwellingMm2=reading(edge + offset),
                                    exteriorDuctException=duct,
                                    coolingOptOut=cooling,
                                ),
                                expected,
                            )
                        )
            cases.append(
                (case("Count", [1], basis=basis, dwellingMm2=reading(edge, 1)), REVIEW)
            )
        report = self.check(cases)
        self.assertEqual(report[12]["selectedMeasures"], 1)
        self.assertEqual(report[12]["requiredMeasures"], 2)

    def test_technical(self):
        cases = []
        duct = {
            "allElectric": True,
            "bedroomControls": True,
            "primaryZoneReplacement": True,
        }
        fans = {
            "thirdParty": True,
            "wholeHouseRecovery": True,
            "combinedFansConfirmed": True,
            "milliCfmPerWatt": reading(1700),
            "milliSre": reading(660),
            "milliAch50": reading(2750),
        }
        for rule, n, data, field, edge, sign in [
            ("Ductless", 5, duct, "milliHspf2", 9000, -1),
            (
                "Ua",
                6,
                {"referenceMilliUa": reading(100000), "uaBasisConfirmed": True},
                "proposedMilliUa",
                90000,
                1,
            ),
            ("Ventilation", 7, fans, "milliSre", 660, -1),
            ("Ventilation", 7, fans, "milliAch50", 2750, 1),
            ("Ventilation", 7, fans, "milliCfmPerWatt", 1700, -1),
            (
                "Renewable",
                8,
                {"installedOnSite": True, "conditionedMm2": reading(100000000)},
                "renewableMilliW",
                4000000,
                -1,
            ),
            (
                "Renewable",
                8,
                {"installedOnSite": True, "conditionedMm2": reading(371612160)},
                "renewableMilliW",
                6000000,
                -1,
            ),
            (
                "Renewable",
                8,
                {
                    "installedOnSite": True,
                    "basis": "SI",
                    "conditionedMm2": reading(400000001),
                },
                "renewableMilliW",
                4320001,
                -1,
            ),
        ]:
            for delta, error, status in [
                (0, 0, MET),
                (sign, 0, FAIL),
                (0, 1, REVIEW),
                (-sign, 1, MET),
            ]:
                changes = {**data, field: reading(edge + delta, error)}
                cases.append((case(rule, [n], **changes), status))
                cases.append(
                    (case("Count", [n], **changes), MET if status == MET else REVIEW)
                )
            cases.append((case(rule, [n], **{**data, field: None}), MISSING))
            cases.append((case(rule, []), OUT))
        cases.extend(
            [
                (
                    case(
                        "Ua",
                        [6],
                        referenceMilliUa=reading(100000, 1),
                        proposedMilliUa=reading(90000),
                        uaBasisConfirmed=True,
                    ),
                    REVIEW,
                ),
                (
                    case(
                        "Renewable",
                        [8],
                        installedOnSite=True,
                        conditionedMm2=reading(371612160, 1),
                        renewableMilliW=reading(6000000),
                    ),
                    REVIEW,
                ),
                (case("Ventilation", [7], **{**fans, "thirdParty": False}), FAIL),
                (
                    case(
                        "Ventilation", [7], **{**fans, "combinedFansConfirmed": False}
                    ),
                    MISSING,
                ),
                (case("Ductless", [5], **{**duct, "bedroomControls": False}), FAIL),
            ]
        )
        report = self.check(cases)
        self.assertIn("milliHspf2", report[2]["adjustments"])

    def test_inventory(self):
        rows = inventory({"discipline": "residential", "prefix": "N1102.3"})["locators"]
        rules = {
            rule
            for row in rows
            for rule in row.get("rules", [])
            if rule.startswith("dwellingMeasure")
        }
        self.assertEqual(len(rules), 6)

    @unittest.skipUnless(
        importlib.util.find_spec("ifcopenshell"), "optional IFC dependency"
    )
    def test_model(self):
        packet = json.loads(MODEL.with_suffix(".json").read_text())
        facts, _ = extract(MODEL, packet)
        rows = query({"action": "buildingReport", "facts": facts})["findings"]
        self.assertEqual([r["status"] for r in rows], [MET] * 6 + [FAIL] * 6)
        self.assertNotIn("PRIVATE", json.dumps(rows))
