"""Direct and IFC regression cases for 2024 Oregon Elevator Specialty Code dumbwaiter."""

import importlib.util
import json
import unittest
from pathlib import Path

from building_ifc import extract, review
from law import query

MODEL = Path(__file__).parent / "fixtures/building/dumbwaiter.ifc"
MET, FAIL = "conditionMet", "conditionFailed"
MISSING, REVIEW, OUT = "missingEvidence", "requiresReview", "inapplicable"


def fact(kind, **changes):
    return {
        "rule": "dumbwaiter" + kind,
        "edition": "2024 Oregon Elevator Specialty Code",
        "subject": "PRIVATE-SPACE",
        "unit": "determination",
        "evidenceRef": "PRIVATE-SURVEY",
        "coverageConfirmed": True,
        "scopeConfirmed": True,
        "exceptionsCleared": True,
        "dumbwaiterReview": {
            "recordConfirmed": True,
            "recordRef": "PRIVATE-RECORD",
            "inventoryConfirmed": True,
            "dumbwaiterMachinery": True,
            "appealOrAlternate": False,
            **changes,
        },
    }


class Dumbwaiter(unittest.TestCase):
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
        for row in packet["dumbwaiterReviews"].values():
            del row["errorUm"]
        facts, _ = extract(MODEL, packet)
        self.assertTrue(facts)
        self.compare([(f, MISSING) for f in facts])

    expected = (MET,) * 4 + (FAIL, FAIL, OUT, OUT, FAIL, MET, FAIL, FAIL)

    def test_cutoff(self):
        def high(v, error=0, **extra):
            return fact(
                "Ascent",
                **dict(
                    {
                        "unitBasis": "si",
                        "machineryInHoistway": True,
                        "panelTopUm": {"value": v, "error": error},
                        "stairPresent": False,
                        "ladderPresent": False,
                    },
                    **extra
                )
            )

        self.compare(
            [
                (high(2440000), FAIL),
                (high(2440001, 1), FAIL),
                (high(2440000, 1), REVIEW),
                (high(2439999, 1), REVIEW),
                (high(2439999), OUT),
                (high(2438400, unitBasis="customary"), FAIL),
                (high(2438399, unitBasis="customary"), OUT),
                (high(2438400, unitBasis="PRIVATE-INVALID"), REVIEW),
                (high(2440000, unitBasis=None), MISSING),
                (high(2440000, ladderPresent=True), MISSING),
                (high(2440000, ladderPresent=True, ladderPermanent=False), FAIL),
                (high(2440000, ladderPresent=True, ladderPermanent=True), MET),
                (high(2440000, stairPresent=True, stairPermanent=True), MET),
                (high(2440000, appealOrAlternate=True), REVIEW),
                (high(2440000, machineryInHoistway=False), OUT),
                (high(2440000, recordConfirmed=False), MISSING),
            ]
        )

    def test_routes(self):
        self.compare(
            [
                (fact("Access", machineRoomOrOverheadSpace=False), OUT),
                (fact("Access", machineRoomOrOverheadSpace=True), MISSING),
                (fact("Ladder", ladderPresent=True, ladderFixed=False), OUT),
                (
                    fact(
                        "Ladder",
                        ladderPresent=True,
                        ladderFixed=True,
                        ladderPermanent=True,
                    ),
                    MISSING,
                ),
                (
                    fact(
                        "Ladder",
                        ladderPresent=True,
                        ladderFixed=True,
                        oregonOshaDesignVerified=True,
                        oregonOshaInstallationVerified=False,
                    ),
                    FAIL,
                ),
                (
                    fact(
                        "Stairs",
                        stairPresent=True,
                        stairsConform=True,
                        inventoryConfirmed=False,
                    ),
                    MISSING,
                ),
                (fact("Stairs", stairPresent=True, stairsConform=True), MET),
            ]
        )

    @unittest.skipUnless(
        importlib.util.find_spec("ifcopenshell"), "optional IFC dependency"
    )
    def test_contradictory_permanence(self):
        import hashlib
        import tempfile

        packet = json.loads(MODEL.with_suffix(".json").read_text())
        guid = list(packet["dumbwaiterReviews"])[1]
        # Insert a claim of a permanent stair on the confirmed empty route.
        data = MODEL.read_text()
        station = data.index("PRIVATE-PANEL-" + str(int(guid)))
        field = data.index("'ExternalPersonnelAccess'", station)
        data = data[:field] + data[field:].replace(
            "'ExternalPersonnelAccess',$,IFCBOOLEAN(.F.)",
            "'StairPermanent',$,IFCBOOLEAN(.T.)",
            1,
        )
        packet["sha256"] = hashlib.sha256(data.encode()).hexdigest()
        with tempfile.TemporaryDirectory() as folder:
            path = Path(folder) / MODEL.name
            path.write_text(data)
            facts, _ = extract(path, packet)
        affected = [f for f in facts if f["subject"] == guid]
        self.assertEqual(len(affected), 4)
        self.compare([(f, MISSING) for f in affected])

    @unittest.skipUnless(
        importlib.util.find_spec("ifcopenshell"), "optional IFC dependency"
    )
    def test_route_survey(self):
        import ifcopenshell
        from dumbwaiter_ifc import dumbwaiter

        model = ifcopenshell.open(str(MODEL))
        entries = json.loads(MODEL.with_suffix(".json").read_text())[
            "dumbwaiterReviews"
        ]
        first, second, _ = list(entries)
        panel = model.by_guid(first)
        data = entries[first]

        def measure(**more):
            return dumbwaiter(panel, dict(data, **more), {})

        self.assertEqual(measure()["panelTopUm"], {"value": 2550000, "error": 11})
        for change in (
            {"group": entries[second]["group"]},
            {"landing": entries[second]["landing"]},
            {"stairs": []},
            {"ladders": data["ladders"] * 2},
            {"errorUm": True},
            {"surveyConfirmed": False},
            {"panelTopUm": 2500000},
            {"stairs": data["ladders"], "ladders": data["stairs"]},
        ):
            with self.subTest(change=change), self.assertRaises(ValueError):
                measure(**change)
        landing = model.by_guid(data["landing"])
        landing.PredefinedType = "FLOOR"
        with self.assertRaises(ValueError):
            measure()
        landing.PredefinedType = "LANDING"
        # Shifting the landing solid alone changes the measured gap.
        landing.Representation.Representations[0].Items[0].Depth = 260.0
        self.assertEqual(measure()["panelTopUm"]["value"], 2440000)
        model.by_type("IfcProject")[0].UnitsInContext.Units[0].Prefix = None
        self.assertEqual(measure()["panelTopUm"]["value"], 2440000000)
        panel.ObjectPlacement.PlacementRelTo = panel.ObjectPlacement
        with self.assertRaises(ValueError):
            measure()
