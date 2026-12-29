"""Occurrence surveys and public findings for the three ADA shower layouts."""

import hashlib
import importlib.util
import json
import unittest
from pathlib import Path

from building_ifc import extract, occurrence_set, review

MODEL = Path(__file__).parent / "fixtures" / "building" / "ada-shower.ifc"
LAYOUT_RULES = {
    "transfer": {
        "adaTransferSize",
        "adaTransferControls",
        "adaTransferEntry",
        "adaTransferClearance",
    },
    "standardRollIn": {
        "adaRollInSize",
        "adaRollInControls",
        "adaRollInEntry",
        "adaRollInClearance",
    },
    "alternateRollIn": {
        "adaAlternateSize",
        "adaAlternateControls",
        "adaAlternateEntry",
    },
}
LAYOUT_RULES["transfer"].add("adaSeatRectangle")
LAYOUT_RULES["standardRollIn"].add("adaSeatLShape")
LAYOUT_RULES["alternateRollIn"].add("adaSeatRectangle")
COMMON = {
    "adaSeatPosition",
    "adaSeatHeight",
    "adaSeatStrength",
    "adaShowerBars",
    "adaShowerSeat",
    "adaShowerOperation",
    "adaShowerSpray",
    "adaShowerWater",
    "adaShowerThreshold",
    "adaShowerEnclosure",
}
RULES = COMMON.union(*LAYOUT_RULES.values())
CASES = {
    f"{number:022}": (layout, outcome)
    for number, layout, outcome in (
        (20, "transfer", "conditionMet"),
        (30, "transfer", "conditionFailed"),
        (40, "standardRollIn", "conditionMet"),
        (50, "standardRollIn", "conditionFailed"),
        (60, "alternateRollIn", "conditionMet"),
        (70, "alternateRollIn", "conditionFailed"),
    )
}


@unittest.skipUnless(
    importlib.util.find_spec("ifcopenshell"), "optional IFC dependency"
)
class ShowerRecords(unittest.TestCase):
    def setUp(self):
        self.manifest = json.loads(MODEL.with_suffix(".json").read_text())
        self.entries = self.manifest["accessibleShowerReviews"]

    @unittest.skipUnless(importlib.util.find_spec("pytest"), "IFC EXPRESS validation")
    def test_schema(self):
        import ifcopenshell.validate

        self.assertEqual(
            self.manifest["sha256"], hashlib.sha256(MODEL.read_bytes()).hexdigest()
        )
        ifcopenshell.get_log()
        model = ifcopenshell.open(str(MODEL))
        self.assertFalse(ifcopenshell.get_log())
        self.assertEqual(model.schema, "IFC4")
        logger = ifcopenshell.validate.json_logger()
        ifcopenshell.validate.validate(model, logger, express_rules=True)
        self.assertEqual(logger.statements, [])
        showers = model.by_type("IfcSanitaryTerminal")
        self.assertCountEqual([p.GlobalId for p in showers], CASES)
        self.assertEqual(self.entries.keys(), CASES.keys())
        for product in showers:
            self.assertEqual(product.PredefinedType, "SHOWER")
            pset = occurrence_set(product, "OregonAccessibleShower", "IfcPropertySet")
            fields = {p.Name: p.NominalValue for p in pset.HasProperties}
            self.assertEqual(
                fields["RecordRef"].wrappedValue,
                self.entries[product.GlobalId]["recordRef"],
            )
            self.assertEqual(
                fields["ShowerType"].wrappedValue, CASES[product.GlobalId][0]
            )
            self.assertEqual(fields["UnitBasis"].wrappedValue, "SI")
            for name in (
                "AcrossUm",
                "InwardUm",
                "EntryUm",
                "ClearanceAcrossUm",
                "ClearanceInwardUm",
                "HoseUm",
                "WaterMilliDegrees",
                "ThresholdUm",
                "ControlLowestUm",
                "ControlHighestUm",
                "ControlOffsetUm",
            ):
                self.assertTrue(fields[name].is_a("IfcInteger"))
                self.assertTrue(fields[name + "Error"].is_a("IfcInteger"))
                self.assertEqual(fields[name + "Error"].wrappedValue, 0)

    def test_outcomes_and_privacy(self):
        facts, evidence = extract(MODEL, self.manifest)
        self.assertCountEqual(
            [(f["subject"], f["rule"]) for f in facts],
            [(guid, rule) for guid in CASES for rule in RULES],
        )
        expected = []
        for fact in facts:
            guid, rule = fact["subject"], fact["rule"]
            layout, outcome = CASES[guid]
            self.assertNotIn("problem", evidence["accessibleShowerReviews"][guid])
            self.assertEqual(fact["accessibleShowerReview"]["showerType"], layout)
            self.assertEqual(fact["edition"], "2010 ADA")
            applicable = rule in COMMON or rule in LAYOUT_RULES[layout]
            expected.append((rule, outcome if applicable else "inapplicable"))
        for options in ({"findings_only": True}, {"qualitative": True}):
            with self.subTest(**options):
                report = review(MODEL, self.manifest, **options)
                public = json.dumps(report)
                self.assertNotIn("PRIVATE", public)
                self.assertNotIn(self.manifest["sha256"], public)
                for guid, trace in evidence["accessibleShowerReviews"].items():
                    self.assertNotIn(guid, public)
                    self.assertNotIn(trace["definition"], public)
                self.assertEqual(
                    [(r["rule"], r["status"]) for r in report["findings"]], expected
                )
