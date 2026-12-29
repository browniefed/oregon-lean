"""Exact publisher citations and gaps, independent of the optional book files."""

import unittest

from building_sections import cited_sections
from law import query


def report(sku, **kwargs):
    response = query({"action": "buildingInventory", "sectionBook": sku, **kwargs})
    assert response["complete"] is False
    return response["sectionReview"]


class SectionReview(unittest.TestCase):
    def test_book_totals(self):
        for sku, counts in {
            "5102L25": (436, 7, 18),
            "5110L23": (274, 42, 318),
            "5130L25": (241, 10, 100),
            "5141L25": (506, 5, 27),
            "5145F26": (507, 3, 19),
            "9033S17": (87, 0, 0),
            "9033S175thptg": (87, 0, 0),
        }.items():
            with self.subTest(sku=sku):
                result = report(sku)
                self.assertEqual(result["status"], "reviewOnly")
                self.assertEqual(
                    (
                        result["indexedSections"],
                        result["withCitation"],
                        result["linkedRules"],
                    ),
                    counts,
                )
                self.assertEqual(result["withoutCitation"], counts[0] - counts[1])
                rows = result["sections"]
                self.assertEqual(len({r["identifier"] for r in rows}), counts[0])
                self.assertEqual(
                    len({rule for r in rows for rule in r["rules"]}), counts[2]
                )
                for r in rows:
                    self.assertLessEqual(set(r["ifcBothOutcomes"]), set(r["rules"]))

    def test_partial_evidence_and_amendments(self):
        structural = report("5102L25")
        self.assertIn(
            "gravityLoad", structural["separatelyDatedRules"]["2025 OSSC (April 2026)"]
        )
        rows = {r["identifier"]: r for r in structural["sections"]}
        self.assertNotIn("1107", rows)
        self.assertFalse(rows["3407"]["rules"])
        self.assertIn("osscAssemblyPrimary", rows["1604"]["rules"])
        self.assertNotIn("osscAssemblyPrimary", rows["1604"]["ifcBothOutcomes"])
        residential = report("5110L23")
        self.assertEqual(set(residential["outsideIndex"]), {"R332"})
        self.assertEqual(len(residential["outsideIndex"]["R332"]), 11)
        self.assertIn("loftFloorArea", residential["outsideIndex"]["R332"])
        rows = {r["identifier"]: r for r in residential["sections"]}
        for section, rule in (
            ("R322", "floodServiceTank"),
            ("G2404", "floodServiceGasElevation"),
            ("G2401", "gasHoldActivation"),
            ("M1307", "garageApplianceMechanicalIgnition"),
            ("G2407", "gasMakeupDuct"),
            ("G2408", "garageApplianceGasIgnition"),
            ("G2415", "gasPipeFootprint"),
            ("G2417", "gasHoldDuration"),
            ("G2421", "gasRegulatorOpening"),
        ):
            self.assertIn(rule, rows[section]["ifcBothOutcomes"])

    def test_filter_and_mixed_references(self):
        mechanical = report("5130L25", prefix="306.1", discipline="mechanical")
        rows = {r["identifier"]: r for r in mechanical["sections"]}
        self.assertIn("applianceDepth", rows["306"]["ifcBothOutcomes"])
        for key in ("301", "305"):
            self.assertEqual(rows[key]["rules"].count("pipeSeismic"), 1)
        self.assertIn("dryerLouverScreening", mechanical["withoutLeadingCitation"])
        self.assertEqual(rows["504"]["rules"], [])
        self.assertEqual(len(rows["C406"]["rules"]), 3)
        self.assertEqual(rows["C406"]["printedPage"], "222")

    def test_reject_invalid(self):
        for sku in ("bad", None, ["5102L25"]):
            with self.assertRaises(ValueError):
                report(sku)
        for kwargs in ({"discipline": "fire"}, {"rule": "applianceDepth"}):
            with self.assertRaises(ValueError):
                report("5130L25", **kwargs)

    def test_parse(self):
        self.assertEqual(
            cited_sections("301.18 and Table 305.4 note a"), {"301", "305"}
        )
        self.assertEqual(
            cited_sections("3405.3.3 / 3407.6.2 / 3408.5.2"), {"3405", "3407", "3408"}
        )
        self.assertEqual(cited_sections("Table N1101.1(2), measure 1"), {"N1101"})
        self.assertEqual(cited_sections("C-A101.1–C-A105.4"), {"C-A101", "C-A105"})
        for label in (
            "BCD interpretation 94-05 104.2.3",
            "SAM 17-01 ADA 404",
            "303X",
            "303.1a",
            "12345",
        ):
            self.assertFalse(cited_sections(label))
