"""Exercise the public IFC adapter and the Lean rooftop selectors together."""

import hashlib
import importlib.util
import json
import tempfile
import unittest
from pathlib import Path

if __package__:
    from .building_ifc import extract, review
    from .law import query
else:
    from building_ifc import extract, review
    from law import query

MODEL = Path(__file__).parent / "fixtures" / "building" / "rooftop-geometry.ifc"
OLD, NEW, OTHER = (str(n).zfill(22) for n in (100, 200, 400))
MET, FAIL, MISSING, REVIEW = (
    "conditionMet",
    "conditionFailed",
    "missingEvidence",
    "requiresReview",
)


def manifest():
    return json.loads(MODEL.with_suffix(".json").read_text())


def rooftop(rows):
    return [row for row in rows if row["rule"].startswith("rtu")]


def statuses(facts):
    rows = query({"action": "building", "facts": facts})["findings"]
    return [r["status"] for r in rows]


@unittest.skipUnless(importlib.util.find_spec("ifcopenshell"), "optional IFC adapter")
class RooftopGeometry(unittest.TestCase):
    def changed(self, changes, assertions=None):
        source = MODEL.read_text()
        for before, after in changes:
            self.assertIn(before, source)
            source = source.replace(before, after, 1)
        if assertions is None:
            assertions = manifest()
        with tempfile.TemporaryDirectory() as directory:
            path = Path(directory) / MODEL.name
            path.write_text(source)
            assertions["sha256"] = hashlib.sha256(path.read_bytes()).hexdigest()
            facts, trace = extract(path, assertions)
        return rooftop(facts), trace["rooftopGeometry"]

    def test_paired_boxes_and_private_evidence(self):
        assertions = manifest()
        facts, trace = extract(MODEL, assertions)
        facts = rooftop(facts)
        self.assertEqual(
            [(r["subject"], r["rule"]) for r in facts],
            [
                (g, rule)
                for g in (NEW, OTHER)
                for rule in ("rtuDimensions", "rtuWeight")
            ],
        )
        record = facts[0]["rooftopReplacementReview"]
        self.assertNotIn("sameLocation", record)
        self.assertNotIn("existingSpecsProvided", record)
        for key, readings in (
            ("existing", (8000, 5000, 4000, 5000)),
            ("replacement", (8400, 5200, 4200, 5900)),
        ):
            for field, value in zip(
                ("LengthCentiIn", "WidthCentiIn", "HeightCentiIn", "WeightDeciLb"),
                readings,
            ):
                self.assertEqual(record[key + field], {"value": value, "error": 1})
        detail = trace["rooftopGeometry"][NEW]["replacement"]
        self.assertEqual(detail["dimensionsUm"], ["2133600", "1320800", "1066800"])
        self.assertEqual(detail["weightStepId"], 211)
        report = review(MODEL, assertions, findings_only=True)
        rows = rooftop(report["findings"])
        self.assertEqual([r["status"] for r in rows], [MET, MET, FAIL, FAIL])
        self.assertEqual(rows[2]["length"], "exceeds")
        self.assertEqual(rows[2]["width"], "within")
        self.assertEqual(
            rows[3]["replacementWeightDeciLb"], {"value": 13500, "error": 0}
        )
        for private in ("PRIVATE", OLD, NEW, OTHER, detail["definition"]):
            self.assertNotIn(private, json.dumps(report))

    def test_lean_boundaries_and_outward_rounding(self):
        exact = manifest()
        exact["rooftopGeometry"][NEW].update(dimensionErrorUm=0, weightErrorGrams=0)
        boundary = [("2133.6", "2235.2"), ("267619.4983", "272155.422")]
        at_limit, _ = self.changed(boundary, exact)
        uncertain, _ = self.changed(boundary)
        fractional, _ = self.changed(
            [("2133.6", "2235.2001"), ("267619.4983", "272155.4221")], exact
        )
        record = fractional[0]["rooftopReplacementReview"]
        self.assertEqual(
            record["replacementLengthCentiIn"], {"value": 8800, "error": 1}
        )
        self.assertEqual(record["replacementWeightDeciLb"], {"value": 6000, "error": 1})
        rotated, _ = self.changed([("#207,#7,#8", "#207,#7,#15")])
        tall, _ = self.changed([("1066.8", "1300.")])
        heavy, _ = self.changed([("267619.4983", "272609.01437")])
        self.assertEqual(
            statuses(
                [
                    f
                    for pair in (at_limit, uncertain, fractional, rotated, tall, heavy)
                    for f in pair[:2]
                ]
            ),
            [MET, MET, REVIEW, REVIEW, REVIEW, REVIEW, FAIL, MET, FAIL, MET, MET, FAIL],
        )

    def test_reject_bad_occurrences_geometry_and_units(self):
        cases = []
        for before, after in (
            (".ROOFTOPUNIT.", ".AIRHANDLER."),
            ("IFCLABEL('EXISTING')", "IFCLABEL('NEW')"),
            ("IFCLABEL('NEW')", "IFCLABEL('NEW'),IFCLABEL('EXISTING')"),
            ("'Status'", "'Phase'"),
            ("'SweptSolid',(#103)", "'SweptSolid',(#103,#203)"),
            (".AREA.", ".CURVE."),
            ("(#204,#4,#7", "(#204,#4,#8"),
            ("1320.8,2133.6", "0.,2133.6"),
            ("'Qto_UnitaryEquipmentBaseQuantities'", "'Other'"),
            ("'GrossWeight'", "'NetWeight'"),
            ("IFCQUANTITYWEIGHT", "IFCQUANTITYLENGTH"),
            ("(#211));", "(#211,#111));"),
            ("(#211));", "(#111));"),
            ("(#200),#212", "(#100,#200),#212"),
            ("'BaseQuantities'", "'ShippingWeight'"),
            (
                "ENDSEC;\nEND-ISO",
                "#500=IFCRELDEFINESBYPROPERTIES('0000000000000000000500',$,$,$,(#200),#212);\nENDSEC;\nEND-ISO",
            ),
            ("#14,267619.4983", "#5,267619.4983"),
            ("267619.4983", "0."),
            ("226.796185", "-1."),
        ):
            with self.subTest(mutation=after):
                facts, details = self.changed([(before, after)])
                self.assertIn("problem", details[NEW])
                self.assertNotIn("problem", details[OTHER])
                self.assertFalse(any(f["coverageConfirmed"] for f in facts[:2]))
                cases.extend(facts[:2])
        # A duplicate GlobalId is rejected during IFC parsing.
        with self.assertRaises(ValueError):
            self.changed([(str(212).zfill(22), str(112).zfill(22))])
        # Corruption of a project unit or sharing a quantity affects both pairs.
        for before, after in (
            ("(#5,#13)", "(#5)"),
            ("(#5,#13)", "(#5,#13,#14)"),
            (".KILO.,.GRAM.", ".MILLI.,.GRAM."),
            ("(#411));", "(#211));"),
        ):
            with self.subTest(mutation=after):
                facts, details = self.changed([(before, after)])
                self.assertTrue(all("problem" in d for d in details.values()))
                cases.extend(facts)
        self.assertEqual(statuses(cases), [MISSING] * len(cases))

    def test_manifest_is_review_only(self):
        assertions = manifest()
        entry = assertions["rooftopGeometry"][NEW]
        entry.update(
            uncertainty=5000,
            replacementWeightDeciLb=1,
            replacementLengthCentiIn=1,
            sameLocation=True,
        )
        facts = rooftop(extract(MODEL, assertions)[0])
        self.assertEqual(facts, rooftop(extract(MODEL, manifest())[0]))
        cases = []
        for field, value in (
            ("rolesConfirmed", 1),
            ("comparableSpecsConfirmed", False),
            ("inventoryConfirmed", False),
            ("axesConfirmed", None),
            ("existing", NEW),
            ("existing", "unknown"),
            ("existing", OTHER),
            ("dimensionErrorUm", True),
            ("dimensionErrorUm", -1),
            ("weightErrorGrams", 0.1),
            ("weightErrorGrams", None),
            ("weightErrorGrams", 300000),
        ):
            a = manifest()
            a["rooftopGeometry"][NEW][field] = value
            cases.extend(rooftop(extract(MODEL, a)[0])[:2])
        a = manifest()
        a["rooftopGeometry"][OTHER]["existing"] = OLD
        cases.extend(rooftop(extract(MODEL, a)[0]))
        a = manifest()
        a["coverageConfirmed"] = False
        cases.extend(rooftop(extract(MODEL, a)[0]))
        self.assertEqual(statuses(cases), [MISSING] * len(cases))
        assertions["rooftopReplacementReviews"] = {NEW: {}}
        with self.assertRaises(ValueError):
            extract(MODEL, assertions)


if __name__ == "__main__":
    unittest.main()
