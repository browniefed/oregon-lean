"""Direct and IFC regression cases for 2026 OPSC commercialAAV."""

import importlib.util
import json
import unittest
from pathlib import Path

from building_ifc import extract, review
from law import query

MODEL = Path(__file__).parent / "fixtures/building/commercial-aav.ifc"
MET, FAIL = "conditionMet", "conditionFailed"
MISSING, REVIEW, OUT = "missingEvidence", "requiresReview", "inapplicable"


def reading(value, error=0):
    return {"value": value, "error": error}


def fact(kind, **changes):
    return {
        "rule": "commercialAAV" + kind,
        "edition": "2026 OPSC",
        "subject": "PRIVATE-SPACE",
        "unit": "determination",
        "evidenceRef": "PRIVATE-SURVEY",
        "coverageConfirmed": True,
        "scopeConfirmed": True,
        "exceptionsCleared": True,
        "commercialAAVReview": {
            "recordConfirmed": True,
            "recordRef": "PRIVATE-RECORD",
            "inventoryConfirmed": True,
            "portlandConfirmed": True,
            "determinationConfirmed": True,
            "existingBuilding": True,
            "buildingClass": "commercial",
            "workScope": "remodel",
            "newFixtures": True,
            "aavAlternative": True,
            "appealOrAlternate": False,
            **changes,
        },
    }


class CommercialAAV(unittest.TestCase):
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
        for row in packet["commercialAAVReviews"].values():
            del row["hostConfirmed"]
        facts, _ = extract(MODEL, packet)
        self.assertTrue(facts)
        self.compare([(f, MISSING) for f in facts])

    expected = (MET,) * 4 + (FAIL,) * 4

    def test_scope_and_listing(self):
        self.compare(
            [
                (fact("Justification", structuralPreclusion=True), MET),
                (fact("Justification", isolatedLocationPreclusion=True), MET),
                (fact("Justification", structuralPreclusion=False), MISSING),
                (
                    fact(
                        "Justification",
                        structuralPreclusion=False,
                        isolatedLocationPreclusion=False,
                    ),
                    FAIL,
                ),
                (fact("Justification", buildingClass="townhouse"), OUT),
                (
                    fact(
                        "Justification",
                        buildingClass="industrial",
                        workScope="addition",
                        structuralPreclusion=True,
                    ),
                    MET,
                ),
                (fact("Justification", workScope="newConstruction"), REVIEW),
                (fact("Listing", existingBuilding=False), OUT),
                (fact("Listing", portlandConfirmed=False), OUT),
                (fact("Listing", determinationConfirmed=False), REVIEW),
                (fact("Listing", appealOrAlternate=True), REVIEW),
                (
                    fact(
                        "Listing",
                        aavListed=True,
                        listingAgency="PRIVATE-LAB",
                        listingAgencyApproved=True,
                    ),
                    MET,
                ),
                (fact("Listing", aavListed=True, listingAgency=" "), MISSING),
                (fact("Listing", aavListed=False), FAIL),
            ]
        )

    def test_application(self):
        defaults = {
            "valveApplication": "dual",
            "nsf14Met": True,
            "asse1050Met": True,
            "asse1051Met": True,
            "standardsEditionConfirmed": True,
            "enduranceTested": True,
            "airTightnessTested": True,
            "pressureContainmentTested": True,
            "frostClosureTested": True,
        }

        def evidence(**changes):
            return fact("Standards", **{**defaults, **changes})

        cases = [
            (evidence(), MET),
            (evidence(standardsEditionConfirmed=False), REVIEW),
            (evidence(valveApplication="stack", asse1051Met=False), REVIEW),
            (
                evidence(valveApplication="individualOrBranch", asse1050Met=False),
                REVIEW,
            ),
            (evidence(valveApplication="PRIVATE-UNKNOWN"), REVIEW),
            (evidence(frostClosureTested=None), MISSING),
            (evidence(airTightnessTested=False), FAIL),
        ]
        exclusions = {
            "servesSump": False,
            "servesChemicalWaste": False,
            "servesInterceptor": False,
            "inAirPlenum": False,
        }
        cases.append((fact("Installation", **exclusions), MET))
        for k in exclusions:
            cases.append((fact("Installation", **{**exclusions, k: True}), FAIL))
        self.compare(cases)

    @unittest.skipUnless(
        importlib.util.find_spec("ifcopenshell"), "optional IFC dependency"
    )
    def test_containment(self):
        packet = json.loads(MODEL.with_suffix(".json").read_text())
        entries = packet["commercialAAVReviews"]
        first = min(entries)
        base = entries[first]
        facts, _ = extract(MODEL, packet)
        self.assertEqual(
            [f["commercialAAVReview"]["inAirPlenum"] for f in facts[::4]], [False, True]
        )
        for patch in (
            {"host": entries[max(entries)]["host"]},
            {"hostConfirmed": False},
            {"inAirPlenum": False},
        ):
            entries[first] = {**base, **patch}
            facts, _ = extract(MODEL, packet)
            self.assertFalse(facts[0]["coverageConfirmed"])
            self.assertTrue(facts[4]["coverageConfirmed"])
