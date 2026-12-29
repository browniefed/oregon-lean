"""Direct and IFC regression cases for 2024 OBPVSC boilerBank."""

import importlib.util
import json
import unittest
from pathlib import Path

from building_ifc import extract, review
from law import query

MODEL = Path(__file__).parent / "fixtures/building/boiler-bank.ifc"
MET, FAIL = "conditionMet", "conditionFailed"
MISSING, REVIEW, OUT = "missingEvidence", "requiresReview", "inapplicable"


def reading(value, error=0):
    return {"value": value, "error": error}


def fact(kind, **changes):
    return {
        "rule": "boilerBank" + kind,
        "edition": "2024 OBPVSC",
        "subject": "PRIVATE-SPACE",
        "unit": "determination",
        "evidenceRef": "PRIVATE-SURVEY",
        "coverageConfirmed": True,
        "scopeConfirmed": True,
        "exceptionsCleared": True,
        "boilerBankReview": {
            "recordConfirmed": True,
            "recordRef": "PRIVATE-RECORD",
            "inventoryConfirmed": True,
            "obpvscApplies": True,
            "applicabilityConfirmed": True,
            "exceptionsCleared": True,
            "boilerSection": "power",
            "unitBasis": "si",
            "inBattery": True,
            "operatingBtuClass": "above2000000",
            "manufacturerInstructions": False,
            "alternateClearance": False,
            **changes,
        },
    }


class BoilerBank(unittest.TestCase):
    def compare(self, cases):
        for action in ("buildingReport", "buildingNotice"):
            result = query({"action": action, "facts": [f for f, _ in cases]})
            self.assertEqual(
                [row["status"] for row in result["findings"]], [v for _, v in cases]
            )
            self.assertNotIn("PRIVATE", json.dumps(result))

    @unittest.skipUnless(
        importlib.util.find_spec("ifcopenshell"), "optional IFC dependency"
    )
    def test_fixture(self):
        packet = json.loads(MODEL.with_suffix(".json").read_text())
        for mode in ("qualitative", "findings_only"):
            result = review(MODEL, packet, **{mode: True})
            self.assertEqual(
                [r["status"] for r in result["findings"]], list(self.expected)
            )
            self.assertNotIn("PRIVATE", json.dumps(result))
        for row in packet["boilerBankReviews"].values():
            del row["errorUm"]
        facts, _ = extract(MODEL, packet)
        self.assertTrue(facts)
        self.compare([(f, MISSING) for f in facts])

    expected = (
        MET,
        MET,
        OUT,
        OUT,
        FAIL,
        FAIL,
        OUT,
        OUT,
        OUT,
        OUT,
        MET,
        MET,
        OUT,
        OUT,
        FAIL,
        FAIL,
    )

    def test_units(self):
        def side(unit, v, e=0):
            return fact("PowerSide", unitBasis=unit, minimumSideUm=reading(v, e))

        def top(unit, v):
            return fact(
                "Manhole",
                boilerSection="heating",
                unitBasis=unit,
                manholeClearUm=reading(v),
                hasManhole=True,
            )

        self.compare(
            [
                (side("si", 915000), MET),
                (side("si", 914400), FAIL),
                (side("customary", 914400), MET),
                (side("si", 915000, 1), REVIEW),
                (side("si", 0, 100), FAIL),
                (side("PRIVATE", 980000), REVIEW),
                (top("customary", 2133600), MET),
                (top("si", 2133600), FAIL),
                (top("si", 2135000), MET),
            ]
        )

    def test_scope_and_brackets(self):
        def bank(**kw):
            return fact("PowerBank", **kw)

        self.compare(
            [
                (bank(inBattery=False), OUT),
                (bank(nearestBoilerUm=reading(1219200)), MET),
                (bank(nearestBoilerUm=reading(1219199)), FAIL),
                (bank(nearestBoilerUm=reading(1219199, 1)), REVIEW),
                (bank(alternateClearance=True), REVIEW),
                (
                    bank(
                        operatingBtuClass="atOrBelow2000000",
                        manufacturerInstructions=True,
                    ),
                    REVIEW,
                ),
                (bank(operatingBtuClass="PRIVATE-CLASS"), REVIEW),
                (bank(), MISSING),
                (
                    fact(
                        "HeatingBank",
                        boilerSection="heating",
                        operatingBtuClass="atOrBelow2000000",
                    ),
                    OUT,
                ),
                (fact("Manhole", boilerSection="heating", hasManhole=False), OUT),
            ]
        )

    @unittest.skipUnless(
        importlib.util.find_spec("ifcopenshell"), "optional IFC dependency"
    )
    def test_survey(self):
        packet = json.loads(MODEL.with_suffix(".json").read_text())
        facts, _ = extract(MODEL, packet)
        power = facts[0]["boilerBankReview"]
        self.assertEqual(power["minimumSideUm"]["value"], 1000000)
        self.assertEqual(power["nearestBoilerUm"]["value"], 1350000)
        self.assertEqual(
            facts[8]["boilerBankReview"]["manholeClearUm"]["value"], 2300000
        )
        packet["disciplines"].remove("structure")
        facts, _ = extract(MODEL, packet)
        self.compare([(f, MISSING) for f in facts])

    @unittest.skipUnless(
        importlib.util.find_spec("ifcopenshell"), "optional IFC dependency"
    )
    def test_misassigned_battery(self):
        packet = json.loads(MODEL.with_suffix(".json").read_text())
        first, second, *_ = packet["boilerBankReviews"].values()
        first["peers"] = second["peers"]
        facts, _ = extract(MODEL, packet)
        self.compare([(f, MISSING) for f in facts[:4]])

    @unittest.skipUnless(
        importlib.util.find_spec("ifcopenshell"), "optional IFC dependency"
    )
    def test_opening_measurement_requires_a_witness(self):
        import ifcopenshell
        from boiler_bank_ifc import boiler_bank
        from building_ifc import box

        model = ifcopenshell.open(str(MODEL))
        rows = json.loads(MODEL.with_suffix(".json").read_text())["boilerBankReviews"]
        key = list(rows)[2]
        boiler = model.by_guid(key)
        (context,) = model.by_type("IfcProject")[0].RepresentationContexts

        def measure():
            boxes = {
                p.GlobalId: box(p, 1000, context) for p in model.by_type("IfcElement")
            }
            return boiler_bank(
                boiler, rows[key], {}, boxes, {"hasManhole": True, "inBattery": True}
            )

        self.assertEqual(measure()["manholeClearUm"]["value"], 2300000)
        for beam in model.by_type("IfcBeam"):
            point = beam.ObjectPlacement.RelativePlacement.Location
            x, y, z = point.Coordinates
            point.Coordinates = (x + 5000, y, z)
        self.assertNotIn("manholeClearUm", measure())
        mark = model.by_guid(rows[key]["topOpening"])
        mark.ObjectPlacement.RelativePlacement.Location.Coordinates = (
            220.0,
            0.0,
            1800.0,
        )
        with self.assertRaisesRegex(ValueError, "entry footprint"):
            measure()

    @unittest.skipUnless(
        importlib.util.find_spec("ifcopenshell"), "optional IFC dependency"
    )
    def test_no_geometry_overrides(self):
        packet = json.loads(MODEL.with_suffix(".json").read_text())
        first, second, third, fourth = packet["boilerBankReviews"].values()
        first["nearestBoilerUm"] = reading(9999999)
        second["errorUm"] = False
        third["topOpening"] = fourth["topOpening"]
        fourth["geometryConfirmed"] = False
        facts, _ = extract(MODEL, packet)
        self.compare([(f, MISSING) for f in facts])
