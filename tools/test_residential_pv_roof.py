"""2023 ORSC PV roof exceptions, corrected spacing and inspection evidence."""

import importlib.util
import json
import unittest

from building_ifc import extract
from law import query
from test_electrical_paths import FAIL, FIXTURES, MET, MISSING, OUT, REVIEW, fact
from test_residential_exhaust import reading


def roof(suffix, **changes):
    base = {
        "rooftopPv": True,
        "otherException": False,
        "prescriptiveExisting": True,
        "manufacturedDwelling": False,
        "basis": "US",
        "method": "direct",
        "exposureCategory": "B",
        "groundSnowMilliPsf": reading(36000),
        "windMilliMph": reading(120000),
        "edgeDistanceUm": reading(914401),
        "attachmentUm": reading(1219200),
        "framingUm": reading(609600),
    }
    return dict(fact("pvRoof", suffix, **{**base, **changes}), edition="2023 ORSC")


def seam(suffix, **changes):
    return roof(
        suffix,
        **{
            "method": "seam",
            "uniformBay": True,
            "alongUm": reading(1219200),
            "acrossUm": reading(762000),
            "upliftMilliLb": reading(115000),
            **changes,
        },
    )


class Roof(unittest.TestCase):
    def cases(self, cases):
        for action in ("buildingReport", "buildingNotice"):
            rows = query({"action": action, "facts": [r for r, _ in cases]})["findings"]
            self.assertEqual(len(rows), len(cases))
            self.assertNotIn("PRIVATE", json.dumps(rows))
            for row, (request, expected) in zip(rows, cases):
                self.assertEqual(row["status"], expected, request)
                if expected == FAIL:
                    self.assertTrue(row["why"] and row["nextStep"])
                if action == "buildingNotice":
                    self.assertTrue(
                        {
                            "alongUm",
                            "framingUm",
                            "attachmentUm",
                            "maximumUm",
                            "upliftMilliLb",
                            "acrossUm",
                        }.isdisjoint(row)
                    )
                elif row["rule"] == "pvRoofFraming" and expected in (FAIL, MET):
                    self.assertTrue(
                        row["relatedSource"].endswith("23orsc-errata.pdf#page=1")
                    )
                    self.assertEqual(row["maximumUm"], 609600)

    def test_framing(self):
        self.cases(
            [
                (roof("Framing"), MET),
                (roof("Framing", framingUm=reading(609601)), FAIL),
                (roof("Framing", framingUm=reading(609601, 1)), REVIEW),
                (roof("Framing", framingUm=reading(0)), MISSING),
                (roof("Framing", prescriptiveExisting=False), OUT),
                (roof("Framing", manufacturedDwelling=True), OUT),
                (roof("Framing", manufacturedDwelling=None), MISSING),
                (roof("Framing", basis="SI"), REVIEW),
                (dict(roof("Framing"), edition="2026 ORSC"), REVIEW),
                (roof("Exposure", exposureCategory="D"), FAIL),
                (roof("Exposure", exposureCategory="other"), MISSING),
                (roof("Snow", groundSnowMilliPsf=reading(70000)), MET),
                (roof("Snow", groundSnowMilliPsf=reading(70001)), FAIL),
                (roof("Load", weightMilliPsf=reading(4500, 1)), REVIEW),
                (roof("Height", heightUm=reading(457200)), MET),
                (roof("Height", heightUm=reading(457201)), FAIL),
            ]
        )

    def test_attachment(self):
        self.cases(
            [
                (roof("Spacing"), MET),
                (roof("Spacing", attachmentUm=reading(1219201)), FAIL),
                (roof("Spacing", windMilliMph=reading(120001)), FAIL),
                (
                    roof("Spacing", exposureCategory="C", windMilliMph=reading(110000)),
                    MET,
                ),
                (
                    roof("Spacing", exposureCategory="C", windMilliMph=reading(110001)),
                    FAIL,
                ),
                (roof("Spacing", exposureCategory="D"), REVIEW),
                (roof("Spacing", windMilliMph=None), MISSING),
                (roof("Spacing", windMilliMph=reading(120000, 1)), REVIEW),
                (roof("Spacing", groundSnowMilliPsf=reading(36001)), FAIL),
                (roof("Spacing", edgeDistanceUm=reading(914400)), REVIEW),
                (roof("Spacing", edgeDistanceUm=reading(914399)), FAIL),
                (
                    roof("Spacing", edgeDistanceUm=None, attachmentUm=reading(609600)),
                    MET,
                ),
                (
                    roof(
                        "Spacing",
                        edgeDistanceUm=reading(914399),
                        attachmentUm=reading(609600, 1),
                    ),
                    REVIEW,
                ),
                (seam("Spacing"), OUT),
                (roof("ClampRange"), OUT),
            ]
        )

    def test_seam(self):
        self.cases(
            [
                (seam("ClampRange", alongUm=reading(609599)), FAIL),
                (seam("ClampRange", alongUm=reading(609600)), MET),
                (seam("ClampRange", alongUm=reading(1524000)), MET),
                (seam("ClampRange", alongUm=reading(1524001)), FAIL),
                (seam("ClampArea"), MET),
                (seam("ClampArea", acrossUm=reading(762001)), FAIL),
                (seam("ClampArea", acrossUm=reading(762001, 1)), REVIEW),
                (seam("ClampArea", uniformBay=False), MISSING),
                (seam("Uplift"), MET),
                (seam("Uplift", upliftMilliLb=reading(114999)), FAIL),
                (
                    seam(
                        "Uplift", upliftMilliLb=reading(75000), alongUm=reading(1219199)
                    ),
                    MET,
                ),
                (
                    seam(
                        "Uplift", upliftMilliLb=reading(74999), alongUm=reading(1219199)
                    ),
                    FAIL,
                ),
                (
                    seam(
                        "Uplift",
                        upliftMilliLb=reading(75000),
                        alongUm=reading(1219200, 1),
                    ),
                    REVIEW,
                ),
                (
                    seam(
                        "Uplift",
                        upliftMilliLb=reading(115000),
                        alongUm=reading(1219200, 1),
                    ),
                    MET,
                ),
                (seam("PanelWidth", panelWidthUm=reading(457200)), MET),
            ]
        )

    def test_review_routes(self):
        self.cases(
            [
                (roof("ModuleListing", module1703=True), MET),
                (
                    roof("ModuleListing", module61730Part1=True, module61730Part2=True),
                    MET,
                ),
                (
                    roof("ModuleListing", module1703=False, module61730Part1=True),
                    MISSING,
                ),
                (roof("ModuleListing", module1703=False, module61730Part1=False), FAIL),
                (roof("Rack", professionalDesign=True), MET),
                (roof("Rack", officialApproval=True), MET),
                (roof("Rack", rackCertified=True), MISSING),
                (roof("Rack", rackCertified=True, instructionsFollowed=True), MET),
                (roof("Corrosion", exposed=False), OUT),
                (roof("Penetrations", roofPenetrations=False), OUT),
                (roof("LoadCases", coveredLoadsVerified=True), MISSING),
                (
                    roof("Wind", prescriptiveExisting=False, windDesignVerified=False),
                    FAIL,
                ),
            ]
        )

    @unittest.skipUnless(importlib.util.find_spec("ifcopenshell"), "optional IFC")
    def test_group(self):
        path = FIXTURES / "pv-roof.ifc"
        manifest = json.loads(path.with_suffix(".json").read_text())
        block = extract(path, manifest)[0]
        self.assertEqual(len(block), 156)
        self.assertTrue(all(f["coverageConfirmed"] for f in block))
        self.assertEqual(block[0]["pvRoofReview"]["framingUm"], reading(609000))
        gid, entry = next(iter(manifest["pvRoofReviews"].items()))
        entry["inventoryConfirmed"] = False
        invalid = [f for f in extract(path, manifest)[0] if f["subject"] == gid]
        entry["inventoryConfirmed"] = True
        entry["rafters"].pop()
        invalid.extend(f for f in extract(path, manifest)[0] if f["subject"] == gid)
        self.assertEqual(len(invalid), 52)
        rows = query({"action": "buildingReport", "facts": block + invalid})["findings"]
        self.assertNotIn(gid, json.dumps(rows))
        self.assertNotIn("PRIVATE", json.dumps(rows))
        self.assertTrue(all(r["status"] == MISSING for r in rows[156:]))
        for rule in {f["rule"] for f in block}:
            statuses = {r["status"] for r in rows[:156] if r["rule"] == rule}
            self.assertTrue({MET, FAIL} <= statuses, rule)
            if rule in ("pvRoofFraming", "pvRoofSpacing"):
                self.assertIn(REVIEW, statuses)
