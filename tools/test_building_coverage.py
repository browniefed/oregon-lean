"""Cross-check source and IFC accounting without requiring IfcOpenShell."""

import unittest

from building_inventory import coverage_summary, inventory, rows


class Coverage(unittest.TestCase):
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
        # Lean proves gravity_never_failed and opening_never_failed. Those
        # branches need an escalation example instead of a violation.
        triggers = {"gravityLoad", "liftPowerOpening"}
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
