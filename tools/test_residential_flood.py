"""2023 ORSC flood equipment checks through both public report formats."""

import importlib.util
import json
import unittest

from building_ifc import extract
from law import query
from test_electrical_paths import FAIL, FIXTURES, MET, MISSING, OUT, REVIEW, fact


def survey(key="Elevation", **changes):
    fields = {
        "asset": "furnace",
        "workCovered": True,
        "floodHazard": True,
        "otherException": False,
        "elevationSource": "R322.2.1",
        "requiredElevationVerified": True,
        "bottomZUm": -100001,
        "datumZUm": -100000,
        "verticalErrorUm": 0,
        "protectedAlternative": False,
        "gasApplies": True,
        "gasException": False,
    }
    if key in ("Tank", "CoastalTank", "Platform"):
        fields.update(asset="tank", regulatedTank=True, aboveGround=True)
    result = dict(fact("floodService", key, **fields), edition="2023 ORSC")
    result["floodServiceReview"].update(changes)
    return result


class FloodReview(unittest.TestCase):
    def check(self, cases):
        for action in ("buildingReport", "buildingNotice"):
            rows = query({"action": action, "facts": [r for r, _ in cases]})["findings"]
            self.assertEqual(len(rows), len(cases))
            self.assertNotIn("PRIVATE", json.dumps(rows))
            for row, (entry, status) in zip(rows, cases):
                self.assertEqual(row["status"], status, entry)
                self.assertTrue({"bottomZUm", "datumZUm"}.isdisjoint(row))
                if status == FAIL:
                    self.assertTrue(row["why"] and row["nextStep"])
                if action == "buildingNotice":
                    self.assertTrue(
                        {"elevationMarginUm", "verticalErrorUm"}.isdisjoint(row)
                    )
                elif status in (MET, FAIL) and row["rule"].endswith(
                    ("Elevation", "Tank")
                ):
                    r = entry["floodServiceReview"]
                    self.assertEqual(
                        row["elevationMarginUm"], r["bottomZUm"] - r["datumZUm"]
                    )

    def test_interval(self):
        cases = []
        for key in ("Elevation", "GasElevation", "Tank"):
            for gap, error, verdict in (
                (0, 0, MET),
                (-1, 0, FAIL),
                (-1, 1, REVIEW),
                (1, 1, MET),
                (0, 1, REVIEW),
            ):
                cases.append(
                    (
                        survey(
                            key,
                            bottomZUm=-100000 + gap,
                            verticalErrorUm=error,
                            floatAnchorage=False,
                        ),
                        verdict,
                    )
                )
            cases.extend(
                (survey(key, **fields), MISSING)
                for fields in (
                    {"bottomZUm": None},
                    {"datumZUm": None},
                    {"verticalErrorUm": None},
                    {"requiredElevationVerified": False},
                    {"elevationSource": "other"},
                    {"inventoryConfirmed": False},
                )
            )
        self.check(cases)

    def test_tank(self):
        anchor = {
            "floatAnchorage": True,
            "collapseAnchorage": True,
            "lateralAnchorage": True,
        }
        cases = [
            (survey("Tank"), MISSING),
            (survey("Tank", **anchor), MET),
            (survey("Tank", **anchor, verticalErrorUm=5), MET),
            (survey("Tank", bottomZUm=0), MET),
            (survey("Tank", aboveGround=False), OUT),
            (survey("Tank", regulatedTank=False), OUT),
            (survey("Tank", elevationSource="R322.3.2"), OUT),
            (survey("Tank", asset="electrical"), OUT),
            (survey(asset="tank"), REVIEW),
            (survey(asset="boiler"), REVIEW),
            (survey("GasElevation", asset="boiler"), REVIEW),
            (survey("CoastalTank", elevationSource="R322.3.2", **anchor), FAIL),
            (survey("CoastalTank", elevationSource="R322.3.2", bottomZUm=-100000), MET),
            (
                survey("CoastalTank", elevationSource="R322.3.2", verticalErrorUm=2),
                REVIEW,
            ),
            (survey("CoastalTank"), OUT),
            (
                survey(
                    "Platform",
                    elevationSource="R322.3.2",
                    onPlatform=True,
                    cantilevered=True,
                ),
                MET,
            ),
            (
                survey(
                    "Platform",
                    elevationSource="R322.3.2",
                    onPlatform=True,
                    compliantFoundation=True,
                ),
                MET,
            ),
            (
                survey(
                    "Platform",
                    elevationSource="R322.3.2",
                    onPlatform=True,
                    compliantFoundation=False,
                ),
                MISSING,
            ),
            (survey("Platform", elevationSource="R322.3.2", onPlatform=False), OUT),
        ]
        for name in anchor:
            cases.append((survey("Tank", **{**anchor, name: False}), FAIL))
            cases.append((survey("Tank", **{**anchor, name: None}), MISSING))
        self.check(cases)

    def test_alternatives(self):
        protected = {
            "protectedAlternative": True,
            "waterEntryPrevented": True,
            "waterAccumulationPrevented": True,
            "hydrostaticResistance": True,
            "hydrodynamicResistance": True,
            "buoyancyResistance": True,
        }
        self.check(
            [
                (survey(**protected), REVIEW),
                (survey("GasElevation", **protected), REVIEW),
                (survey("GasElevation", gasException=True), REVIEW),
                (survey("GasElevation", gasApplies=False), OUT),
                (survey("GasElevation", asset="duct"), OUT),
                (survey("Water", **protected), MET),
                (survey("Loads", **protected), MET),
                (survey("Loads", **{**protected, "buoyancyResistance": False}), FAIL),
                (survey("Water", **{**protected, "waterEntryPrevented": False}), FAIL),
                (survey("Loads", **protected, bottomZUm=100), OUT),
                (survey("Mount", mountedOnBreakaway=True, datumZUm=None), FAIL),
                (survey("Penetration", penetratesBreakaway=False), MET),
                (survey(protectedAlternative=None), MISSING),
                (survey(workCovered=False), OUT),
                (survey(floodHazard=False), OUT),
                (survey(otherException=True), REVIEW),
                (dict(survey(), edition="2026 ORSC"), REVIEW),
            ]
        )

    @unittest.skipUnless(
        importlib.util.find_spec("ifcopenshell"), "optional IFC dependency"
    )
    def test_fixture(self):
        path = FIXTURES / "flood-service.ifc"
        manifest = json.loads(path.with_suffix(".json").read_text())

        def run():
            return [
                r
                for r in extract(path, manifest)[0]
                if r["rule"].startswith("floodService")
            ]

        facts = run()
        self.assertEqual(len(facts), 108)
        self.assertTrue(all(f["coverageConfirmed"] for f in facts))
        self.assertEqual(
            {f["floodServiceReview"]["asset"] for f in facts},
            {"furnace", "boiler", "duct", "tank", "electrical", "plumbing"},
        )
        gid, entry = next(iter(manifest["floodServiceReviews"].items()))
        entry["datumConfirmed"] = False
        bad = [f for f in run() if f["subject"] == gid]
        self.assertEqual(len(bad), 9)
        self.assertTrue(all(not f["coverageConfirmed"] for f in bad))
        rows = query({"action": "buildingReport", "facts": facts + bad})["findings"]
        self.assertTrue(all(row["status"] == MISSING for row in rows[108:]))
        for private in ("PRIVATE", gid, entry["datum"]):
            self.assertNotIn(private, json.dumps(rows))
        for key in {r["rule"] for r in facts}:
            statuses = [r["status"] for r in rows[:108] if r["rule"] == key]
            self.assertTrue({MET, FAIL} <= set(statuses), key)
            if key == "floodServiceTank":
                self.assertEqual(statuses[6:9], [MET, FAIL, MET])
