"""2025 OSSC errata of June 2, 2026: five reviewed-record checks, without IFC."""

import json
import unittest

from law import query

MET, FAIL, MISSING, REVIEW, OUT = (
    "conditionMet",
    "conditionFailed",
    "missingEvidence",
    "requiresReview",
    "inapplicable",
)
EDITION = "2025 OSSC"
GATE = {
    "recordRef": "PRIVATE-SITE",
    "recordConfirmed": True,
    "inventoryConfirmed": True,
    "edition": EDITION,
}
BASE = {
    "edition": EDITION,
    "scopeConfirmed": True,
    "exceptionsCleared": True,
    "unit": "determination",
    "coverageConfirmed": True,
    "evidenceRef": "PRIVATE-WORK",
    "subject": "PRIVATE-UNIT",
    "measured": 1,
}
# Every check stops the same way on an incomplete or out-of-edition record.
RECORD_GATES = [
    ({"recordRef": " "}, MISSING),
    ({"recordRef": None}, MISSING),
    ({"recordConfirmed": False}, MISSING),
    ({"recordConfirmed": None}, MISSING),
    ({"inventoryConfirmed": False}, MISSING),
    ({"inventoryConfirmed": None}, MISSING),
    ({"edition": None}, MISSING),
    ({"edition": "2022 OSSC"}, OUT),
    ({"edition": "PRIVATE-EDITION"}, OUT),
]


def r(value, error=0):
    return {"value": value, "error": error}


class StructuralErrata(unittest.TestCase):
    def run_cases(self, rule, complete, cases):
        """`complete` must itself be conditionMet. Each case overrides part of it."""
        record = {**GATE, **complete}
        cases = [({}, MET), *cases, *RECORD_GATES]
        facts = [
            {**BASE, "rule": rule, "structuralErrataReview": {**record, **changes}}
            for changes, _ in cases
        ]
        expected = [status for _, status in cases]
        # Fact-level gates outside the reviewed record.
        facts.append({**facts[0], "coverageConfirmed": False})
        expected.append(MISSING)
        facts.append({**BASE, "rule": rule})
        expected.append(MISSING)
        facts.append({**facts[0], "edition": "2022 OSSC"})
        expected.append(REVIEW)
        labels = [json.dumps(c, sort_keys=True) for c, _ in cases]
        labels += ["coverage unconfirmed", "no review record", "fact edition 2022 OSSC"]
        for action in ("buildingReport", "buildingNotice"):
            report = query({"action": action, "facts": facts})
            self.assertNotIn("PRIVATE", json.dumps(report))
            rows = report["findings"]
            self.assertEqual(len(rows), len(expected))
            self.assertEqual(
                [(label, row["status"]) for label, row in zip(labels, rows)],
                list(zip(labels, expected)),
                action,
            )
        return rows

    def test_assembly_primary(self):
        """Table 1604.5 footnote c. Exactly 50 percent assigns nothing."""
        rows = self.run_cases(
            "osscAssemblyPrimary",
            {
                "assemblyOccupantLoad": r(301),
                "buildingOccupantLoad": r(600),
                "assemblyFloorAreaMm2": r(400_000_000),
                "buildingAreaMm2": r(1_000_000_000),
            },
            [
                # Either share alone assigns assembly.
                (
                    {
                        "assemblyOccupantLoad": r(300),
                        "assemblyFloorAreaMm2": r(500_000_001),
                    },
                    MET,
                ),
                (
                    {
                        "assemblyOccupantLoad": r(100),
                        "assemblyFloorAreaMm2": r(500_000_001),
                    },
                    MET,
                ),
                ({"assemblyFloorAreaMm2": None, "buildingAreaMm2": None}, MET),
                (
                    {
                        "assemblyOccupantLoad": None,
                        "buildingOccupantLoad": None,
                        "assemblyFloorAreaMm2": r(500_000_001),
                    },
                    MET,
                ),
                # Exactly half of both is not more than half.
                (
                    {
                        "assemblyOccupantLoad": r(300),
                        "assemblyFloorAreaMm2": r(500_000_000),
                    },
                    OUT,
                ),
                ({"assemblyOccupantLoad": r(1), "assemblyFloorAreaMm2": r(1)}, OUT),
                # One share within and the other unknown settles nothing.
                (
                    {
                        "assemblyOccupantLoad": r(300),
                        "assemblyFloorAreaMm2": None,
                        "buildingAreaMm2": None,
                    },
                    MISSING,
                ),
                ({"assemblyOccupantLoad": r(300), "buildingAreaMm2": None}, MISSING),
                ({"assemblyOccupantLoad": None, "buildingOccupantLoad": None}, MISSING),
                (
                    {"assemblyOccupantLoad": r(301, 1), "assemblyFloorAreaMm2": None},
                    MISSING,
                ),
                # Intervals that straddle 50 percent.
                ({"assemblyOccupantLoad": r(301, 1)}, REVIEW),
                (
                    {
                        "assemblyOccupantLoad": r(300, 5),
                        "assemblyFloorAreaMm2": r(1),
                        "buildingAreaMm2": r(10),
                    },
                    REVIEW,
                ),
                (
                    {"assemblyOccupantLoad": r(300), "buildingOccupantLoad": r(600, 1)},
                    REVIEW,
                ),
                (
                    {
                        "assemblyOccupantLoad": r(300),
                        "assemblyFloorAreaMm2": r(500_000_000, 1),
                    },
                    REVIEW,
                ),
                # A straddling load does not hide an area share that exceeds.
                (
                    {
                        "assemblyOccupantLoad": r(300, 5),
                        "assemblyFloorAreaMm2": r(500_000_001),
                    },
                    MET,
                ),
                # Inconsistent totals outrank a share that exceeds.
                ({"assemblyOccupantLoad": r(700)}, REVIEW),
                ({"buildingOccupantLoad": r(0)}, REVIEW),
                ({"assemblyFloorAreaMm2": r(1_000_000_001)}, REVIEW),
                (
                    {
                        "assemblyOccupantLoad": r(0),
                        "buildingOccupantLoad": r(0),
                        "assemblyFloorAreaMm2": None,
                        "buildingAreaMm2": None,
                    },
                    REVIEW,
                ),
            ],
        )
        # The footnote classifies. It never reports a deficiency.
        self.assertNotIn(FAIL, [row["status"] for row in rows])

    def test_sfrm_thickness(self):
        """§1705.15.4.1. US and SI figures differ and are never converted."""
        us = {"unitBasis": "US"}
        self.run_cases(
            "osscSfrmThickness",
            {
                "unitBasis": "US",
                "designThicknessUm": r(38100),
                "individualThicknessUm": r(31750),
                "astmE605Confirmed": True,
                "samplingConfirmed": True,
            },
            [
                # US, 1 inch or more: design less 1/4 inch.
                ({"individualThicknessUm": r(31749)}, FAIL),
                ({"individualThicknessUm": r(50000)}, MET),
                (
                    {"designThicknessUm": r(25400), "individualThicknessUm": r(19050)},
                    MET,
                ),
                (
                    {"designThicknessUm": r(25400), "individualThicknessUm": r(19049)},
                    FAIL,
                ),
                # US, under 1 inch: 75 percent of design.
                (
                    {"designThicknessUm": r(25399), "individualThicknessUm": r(19050)},
                    MET,
                ),
                (
                    {"designThicknessUm": r(25399), "individualThicknessUm": r(19049)},
                    FAIL,
                ),
                (
                    {"designThicknessUm": r(19050), "individualThicknessUm": r(14288)},
                    MET,
                ),
                (
                    {"designThicknessUm": r(19050), "individualThicknessUm": r(14287)},
                    FAIL,
                ),
                # SI, 25 mm or more: design less 6.4 mm.
                (
                    {
                        "unitBasis": "SI",
                        "designThicknessUm": r(25000),
                        "individualThicknessUm": r(18600),
                    },
                    MET,
                ),
                (
                    {
                        "unitBasis": "SI",
                        "designThicknessUm": r(25000),
                        "individualThicknessUm": r(18599),
                    },
                    FAIL,
                ),
                # SI, under 25 mm: 75 percent of design.
                (
                    {
                        "unitBasis": "SI",
                        "designThicknessUm": r(24999),
                        "individualThicknessUm": r(18750),
                    },
                    MET,
                ),
                (
                    {
                        "unitBasis": "SI",
                        "designThicknessUm": r(24999),
                        "individualThicknessUm": r(18749),
                    },
                    FAIL,
                ),
                (
                    {
                        "unitBasis": "SI",
                        "designThicknessUm": r(24000),
                        "individualThicknessUm": r(18000),
                    },
                    MET,
                ),
                (
                    {
                        "unitBasis": "SI",
                        "designThicknessUm": r(24000),
                        "individualThicknessUm": r(17999),
                    },
                    FAIL,
                ),
                # The same figures decide differently under each basis.
                (
                    {
                        "unitBasis": "SI",
                        "designThicknessUm": r(25200),
                        "individualThicknessUm": r(18850),
                    },
                    MET,
                ),
                (
                    {
                        **us,
                        "designThicknessUm": r(25200),
                        "individualThicknessUm": r(18850),
                    },
                    FAIL,
                ),
                # Uncertainty at the minimum and at the threshold.
                ({"individualThicknessUm": r(31750, 1)}, REVIEW),
                ({"designThicknessUm": r(38100, 1)}, REVIEW),
                ({"individualThicknessUm": r(31760, 10)}, MET),
                ({"individualThicknessUm": r(31739, 10)}, FAIL),
                (
                    {
                        "unitBasis": "SI",
                        "designThicknessUm": r(25000),
                        "individualThicknessUm": r(18600, 100),
                    },
                    REVIEW,
                ),
                (
                    {
                        "designThicknessUm": r(19050, 50),
                        "individualThicknessUm": r(14288),
                    },
                    REVIEW,
                ),
                (
                    {
                        "designThicknessUm": r(19050),
                        "individualThicknessUm": r(14288, 1),
                    },
                    REVIEW,
                ),
                (
                    {
                        "designThicknessUm": r(25400, 100),
                        "individualThicknessUm": r(30000),
                    },
                    REVIEW,
                ),
                (
                    {"designThicknessUm": r(25400, 100), "individualThicknessUm": r(1)},
                    REVIEW,
                ),
                ({"designThicknessUm": r(0), "individualThicknessUm": r(0)}, REVIEW),
                (
                    {"designThicknessUm": r(100, 100), "individualThicknessUm": r(200)},
                    REVIEW,
                ),
                # Unconfirmed method or sampling outranks any measurement.
                ({"astmE605Confirmed": False}, REVIEW),
                ({"samplingConfirmed": False}, REVIEW),
                ({"astmE605Confirmed": False, "individualThicknessUm": r(1)}, REVIEW),
                ({"samplingConfirmed": False, "individualThicknessUm": r(1)}, REVIEW),
                # Missing conditions.
                ({"astmE605Confirmed": None}, MISSING),
                ({"samplingConfirmed": None}, MISSING),
                ({"astmE605Confirmed": False, "samplingConfirmed": None}, MISSING),
                ({"unitBasis": None}, MISSING),
                ({"unitBasis": "PRIVATE-mm"}, MISSING),
                ({"unitBasis": "us"}, MISSING),
                ({"designThicknessUm": None}, MISSING),
                ({"individualThicknessUm": None}, MISSING),
            ],
        )

    def test_erces_backbone(self):
        """§918.4 item 3. Two hours at four or more stories, otherwise one."""
        low = {"fourOrMoreStories": False}
        self.run_cases(
            "osscErcesBackbone",
            {
                "ercesInstalled": True,
                "fourOrMoreStories": True,
                "backboneMethod": "enclosure",
                "backboneRatingMinutes": r(120),
            },
            [
                ({"backboneRatingMinutes": r(119)}, FAIL),
                ({"backboneRatingMinutes": r(180)}, MET),
                ({"backboneMethod": "listedCable"}, MET),
                (
                    {"backboneMethod": "listedCable", "backboneRatingMinutes": r(60)},
                    FAIL,
                ),
                ({**low, "backboneRatingMinutes": r(60)}, MET),
                ({**low, "backboneRatingMinutes": r(59)}, FAIL),
                (
                    {
                        **low,
                        "backboneMethod": "listedCable",
                        "backboneRatingMinutes": r(60),
                    },
                    MET,
                ),
                # Uncertainty at the rating.
                ({"backboneRatingMinutes": r(120, 1)}, REVIEW),
                ({"backboneRatingMinutes": r(121, 1)}, MET),
                ({"backboneRatingMinutes": r(118, 1)}, FAIL),
                ({**low, "backboneRatingMinutes": r(60, 1)}, REVIEW),
                # Item 3.3 is approved equivalent alternative protection only.
                (
                    {
                        "backboneMethod": "alternative",
                        "alternativeApproved": True,
                        "backboneRatingMinutes": None,
                    },
                    MET,
                ),
                (
                    {
                        "backboneMethod": "alternative",
                        "alternativeApproved": True,
                        "backboneRatingMinutes": r(0),
                    },
                    MET,
                ),
                (
                    {"backboneMethod": "alternative", "alternativeApproved": False},
                    REVIEW,
                ),
                (
                    {"backboneMethod": "alternative", "alternativeApproved": None},
                    MISSING,
                ),
                # An approval does not stand in for a rated method.
                ({"alternativeApproved": True, "backboneRatingMinutes": r(60)}, FAIL),
                # No system, whatever else is missing.
                ({"ercesInstalled": False}, OUT),
                (
                    {
                        "ercesInstalled": False,
                        "fourOrMoreStories": None,
                        "backboneMethod": None,
                        "backboneRatingMinutes": None,
                    },
                    OUT,
                ),
                # Missing conditions.
                ({"ercesInstalled": None}, MISSING),
                ({"fourOrMoreStories": None}, MISSING),
                ({"backboneMethod": None}, MISSING),
                ({"backboneMethod": "PRIVATE-method"}, MISSING),
                ({"backboneMethod": "Enclosure"}, MISSING),
                ({"backboneRatingMinutes": None}, MISSING),
            ],
        )

    def test_erces_connection(self):
        """§918.4 item 4. An alternative is never accepted without review."""
        low = {"fourOrMoreStories": False}
        self.run_cases(
            "osscErcesConnection",
            {
                "ercesInstalled": True,
                "fourOrMoreStories": True,
                "connectionAlternative": False,
                "connectionRatingMinutes": r(120),
            },
            [
                ({"connectionRatingMinutes": r(119)}, FAIL),
                ({"connectionRatingMinutes": r(90)}, FAIL),
                ({**low, "connectionRatingMinutes": r(60)}, MET),
                ({**low, "connectionRatingMinutes": r(59)}, FAIL),
                # Uncertainty at the rating.
                ({"connectionRatingMinutes": r(120, 1)}, REVIEW),
                ({"connectionRatingMinutes": r(121, 1)}, MET),
                ({"connectionRatingMinutes": r(118, 1)}, FAIL),
                ({**low, "connectionRatingMinutes": r(60, 1)}, REVIEW),
                # Alternative protection, with or without a rating.
                ({"connectionAlternative": True}, REVIEW),
                (
                    {"connectionAlternative": True, "connectionRatingMinutes": None},
                    REVIEW,
                ),
                (
                    {"connectionAlternative": True, "connectionRatingMinutes": r(0)},
                    REVIEW,
                ),
                # The backbone fields do not decide the connection.
                (
                    {
                        "backboneMethod": "alternative",
                        "alternativeApproved": True,
                        "connectionRatingMinutes": r(119),
                    },
                    FAIL,
                ),
                ({"ercesInstalled": False}, OUT),
                (
                    {
                        "ercesInstalled": False,
                        "fourOrMoreStories": None,
                        "connectionAlternative": None,
                        "connectionRatingMinutes": None,
                    },
                    OUT,
                ),
                # Missing conditions.
                ({"ercesInstalled": None}, MISSING),
                ({"fourOrMoreStories": None}, MISSING),
                ({"connectionAlternative": None}, MISSING),
                ({"connectionRatingMinutes": None}, MISSING),
            ],
        )

    def test_weld_inspection(self):
        """Table 1705.2 rows 5 and 6. 5/16 inch is 7,937.5 µm."""
        deck = {"weldType": "deckWeld", "filletSizeUm": None}
        self.run_cases(
            "osscWeldInspection",
            {
                "specialInspectionRequired": True,
                "weldType": "singlePassFillet",
                "filletSizeUm": r(7937),
                "periodicInspection": True,
            },
            [
                ({"periodicInspection": False}, FAIL),
                ({"filletSizeUm": r(6350), "periodicInspection": False}, FAIL),
                ({"filletSizeUm": r(1)}, MET),
                # Larger fillets belong to another table row.
                ({"filletSizeUm": r(7938)}, OUT),
                ({"filletSizeUm": r(7938), "periodicInspection": False}, OUT),
                ({"filletSizeUm": r(9525), "periodicInspection": None}, OUT),
                # Uncertainty at 5/16 inch.
                ({"filletSizeUm": r(7937, 1)}, REVIEW),
                ({"filletSizeUm": r(7938, 1)}, REVIEW),
                ({"filletSizeUm": r(7937, 10), "periodicInspection": False}, REVIEW),
                ({"filletSizeUm": r(7936, 1)}, MET),
                ({"filletSizeUm": r(7936, 1), "periodicInspection": False}, FAIL),
                ({"filletSizeUm": r(7939, 1)}, OUT),
                # Deck welds carry no size limit.
                (deck, MET),
                ({**deck, "periodicInspection": False}, FAIL),
                ({"weldType": "deckWeld", "filletSizeUm": r(9525)}, MET),
                # Special inspection not required, whatever else is missing.
                ({"specialInspectionRequired": False}, OUT),
                (
                    {
                        "specialInspectionRequired": False,
                        "weldType": None,
                        "filletSizeUm": None,
                        "periodicInspection": None,
                    },
                    OUT,
                ),
                # Missing conditions.
                ({"specialInspectionRequired": None}, MISSING),
                ({"weldType": None}, MISSING),
                ({"weldType": "PRIVATE-weld"}, MISSING),
                ({"weldType": "deckweld"}, MISSING),
                ({"filletSizeUm": None}, MISSING),
                ({"periodicInspection": None}, MISSING),
                ({**deck, "periodicInspection": None}, MISSING),
            ],
        )


if __name__ == "__main__":
    unittest.main()


class CorrectedSources(unittest.TestCase):
    def test_corrected_pages(self):
        for identifier, page, rules in [
            ("918", 2, ["osscErcesBackbone", "osscErcesConnection"]),
            ("1604.5", 2, ["osscAssemblyPrimary"]),
            ("1705.2", 3, ["osscWeldInspection"]),
            ("1705.15.4.1", 3, ["osscSfrmThickness"]),
        ]:
            data = query(
                {
                    "action": "buildingInventory",
                    "discipline": "structural",
                    "prefix": identifier,
                }
            )
            (row,) = [
                r
                for r in data["locators"]
                if r["source"] == "BCD 25ossc-errata" and r["identifier"] == identifier
            ]
            self.assertEqual(
                (row["scope"], row["page"], row["rules"]), ("partial", page, rules)
            )
            for rule in rules:
                check = next(c for c in data["checks"] if c["rule"] == rule)
                self.assertEqual(row["sha256"], check["sha256"])
                self.assertEqual(
                    check["source"], data["sources"][row["source"]] + f"#page={page}"
                )
