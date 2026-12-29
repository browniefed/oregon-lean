"""Cross-check source and IFC accounting without requiring IfcOpenShell."""

import json
import unittest
from unittest.mock import patch

from building_inventory import ROOT, coverage_summary, ifc_examples, inventory, rows


class Coverage(unittest.TestCase):
    def test_rule_lookup(self):
        data = inventory({"rule": "adaBasinHeight"})
        self.assertFalse(data["complete"])
        self.assertEqual(set(data["coverageByDiscipline"]), {"accessibility"})
        self.assertGreater(
            data["coverageByDiscipline"]["accessibility"]["experimentalRules"], 1
        )
        self.assertEqual({r["rule"] for r in data["checks"]}, {"adaBasinHeight"})
        examples = {e["manifest"]: e for e in data["ifcExamples"]}
        self.assertEqual(set(examples), {"ada-basin.json", "basin-geometry.json"})
        self.assertEqual(
            examples["basin-geometry.json"]["outcomes"],
            ["conditionMet", "conditionFailed"],
        )
        self.assertIn("inapplicable", examples["ada-basin.json"]["outcomes"])
        panel = inventory({"rule": "panelDepth", "prefix": "110.26"})
        self.assertTrue(panel["locators"])
        self.assertEqual(len(panel["checks"]), 3)
        self.assertTrue(any(e["generated"] for e in panel["ifcExamples"]))
        for bad in (
            {"discipline": "plumbing", "rule": "panelDepth"},
            {"rule": ""},
            {"rule": []},
            {"rule": None},
            {"rule": "noSuchRule"},
        ):
            with self.assertRaisesRegex(ValueError, "experimental rule"):
                inventory(bad)

    def test_subject_profiles(self):
        result = inventory({"rule": "adaRollInSize"})
        examples = {e["manifest"]: e for e in result["ifcExamples"]}
        for name, group, sets in (
            ("rollin-geometry.json", "rollinGeometry", []),
            ("ada-shower.json", "accessibleShowerReviews", ["OregonAccessibleShower"]),
        ):
            self.assertEqual(examples[name]["manifestGroups"], [group])
            self.assertEqual(
                examples[name]["subjectProfiles"],
                [
                    {
                        "ifcClass": "IfcSanitaryTerminal",
                        "predefinedType": "SHOWER",
                        "propertySets": sets,
                        "quantitySets": [],
                    }
                ],
            )
        self.assertNotIn("PRIVATE", json.dumps(examples))
        roof = inventory({"rule": "roofLayerWeight"})["ifcExamples"]
        generated = next(e for e in roof if e["generated"])
        self.assertEqual(
            generated["subjectProfiles"][0]["quantitySets"], ["OregonRoofLayer"]
        )
        service = inventory({"rule": "applianceDepth"})["ifcExamples"]
        item = next(e for e in service if e["manifest"] == "service.json")
        self.assertEqual(
            [p["ifcClass"] for p in item["subjectProfiles"]], ["IfcUnitaryEquipment"]
        )

    def test_profile_join_requires_consistent_examples(self):
        evidence = rows("building-ifc.csv")
        sample = next(
            r
            for r in rows("building-ifc-subjects.csv")
            if "adaShowerWater" in r["rules"].split()
        )
        other = {**sample, "manifest": "unknown.json"}
        conflict = {**sample, "manifestGroups": "different"}
        for profiles in ([], [other], [sample, conflict], [sample, sample]):
            mocked = patch("building_inventory.rows", return_value=profiles)
            with mocked, self.assertRaises(ValueError):
                ifc_examples(evidence, "accessibility", "adaShowerWater")

    def test_all_example_paths(self):
        fixtures = ROOT / "tools/fixtures/building"
        evidence = rows("building-ifc.csv")
        for row in evidence:
            result = ifc_examples(evidence, row["discipline"], row["rule"])
            self.assertTrue(result, row["rule"])
            for item in result:
                self.assertTrue(item["outcomes"])
                if item["generated"]:
                    self.assertEqual(item["manifest"][:-5] + ".ifc", item["model"])
                else:
                    self.assertTrue((fixtures / item["manifest"]).is_file())
                    self.assertTrue((fixtures / item["model"]).is_file())

    def test_counts(self):
        data = inventory({})
        summary = data["coverageByDiscipline"]
        self.assertEqual(set(summary), {r["discipline"] for r in data["editions"]})
        self.assertEqual(
            sum(v["locatorRows"] for v in summary.values()),
            sum(data["locatorCounts"].values()),
        )
        self.assertEqual(
            sum(v["experimentalRules"] for v in summary.values()),
            sum(c["status"] == "experimental" for c in data["checks"]),
        )
        for group, counts in summary.items():
            self.assertEqual(counts["ifcDecisive"], counts["experimentalRules"], group)
            self.assertFalse(counts["withoutDecisiveExample"], group)
            self.assertFalse(counts["unregisteredExamples"], group)
        filtered = inventory({"discipline": "boiler", "prefix": "3.3.4"})[
            "coverageByDiscipline"
        ]
        self.assertEqual(filtered, {"boiler": summary["boiler"]})

    def test_contrary_examples(self):
        # These scope checks cannot report a violation. See gravity_never_failed,
        # opening_never_failed, AccessScope.failed_presence and assembly_never_failed.
        triggers = {
            "gravityLoad",
            "liftPowerOpening",
            "accessAffected",
            "accessElevatorRequired",
            "osscAssemblyPrimary",
        }
        evidence = {r["rule"]: r for r in rows("building-ifc.csv")}
        self.assertTrue(triggers <= evidence.keys())
        for rule, r in evidence.items():
            with self.subTest(rule=rule):
                self.assertTrue(r["conditionMet"])
                if rule in triggers:
                    self.assertFalse(r["conditionFailed"])
                    self.assertTrue(r["requiresReview"])
                else:
                    self.assertTrue(r["conditionFailed"])

    def test_incomplete(self):
        checks = [
            {"rule": k, "discipline": "a", "status": "experimental"}
            for k in ("both", "only", "missing", "review")
        ]

        def row(rule, met, failed):
            return {
                "discipline": "a",
                "rule": rule,
                "conditionMet": met,
                "conditionFailed": failed,
            }

        evidence = [
            row("both", "a b", "a"),
            row("only", "", "c"),
            row("review", "", ""),
            row("old", "x", ""),
        ]
        counts = coverage_summary({"a"}, [], checks, [], evidence)["a"]
        self.assertEqual(counts["ifcDecisive"], 2)
        self.assertEqual(counts["ifcBothOutcomes"], 1)
        self.assertEqual(counts["withoutDecisiveExample"], ["missing", "review"])
        self.assertEqual(counts["unregisteredExamples"], ["old"])
        with self.assertRaises(ValueError):
            coverage_summary({"a"}, [], checks, [], evidence + evidence)
