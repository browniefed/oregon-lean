"""2023 ORSC piping routes, material evidence and service pressure."""

import importlib.util
import json
import unittest

from building_ifc import extract
from law import query
from test_electrical_paths import FAIL, FIXTURES, MET, MISSING, OUT, REVIEW, fact
from test_residential_exhaust import reading


def segment(kind="Pressure", **changes):
    record = {
        "chapterApplies": True,
        "otherException": False,
        "fuel": "natural",
        "pipeMaterial": "plastic",
        "plasticException": False,
        "basis": "US",
    }
    return dict(fact("gasPipe", kind, **{**record, **changes}), edition="2023 ORSC")


class GasPipe(unittest.TestCase):
    def compare(self, cases):
        for action in ("buildingReport", "buildingNotice"):
            result = query({"action": action, "facts": [x for x, _ in cases]})[
                "findings"
            ]
            self.assertEqual(len(result), len(cases))
            self.assertNotIn("PRIVATE", json.dumps(result))
            for row, (request, status) in zip(result, cases):
                self.assertEqual(row["status"], status, request)
                if status == FAIL:
                    self.assertTrue(row["why"] and row["nextStep"])
                if action == "buildingNotice":
                    self.assertTrue(
                        {
                            "operatingPa",
                            "maximumPa",
                            "operatingMilliPsi",
                            "maximumMilliPsi",
                        }.isdisjoint(row)
                    )
                elif status in (MET, FAIL) and request["rule"] == "gasPipePressure":
                    r = request["gasPipeReview"]
                    lp = r["fuel"] == "lp"
                    self.assertEqual(lp, "ORSC G2403" in row.get("scopeCitation", ""))
                    if r["basis"] == "US":
                        self.assertEqual(
                            row["maximumMilliPsi"], 30000 if lp else 100000
                        )
                        self.assertEqual(
                            row["operatingMilliPsi"], r["operatingMilliPsi"]
                        )
                    else:
                        self.assertEqual(row["maximumPa"], 207000 if lp else 689000)
                        self.assertEqual(row["operatingPa"], r["operatingPa"])

    def test_pressure_intervals(self):
        cases = [
            (segment(), MISSING),
            (segment(operatingMilliPsi=reading(0)), MISSING),
            (segment(pipeMaterial="steel"), OUT),
            (segment(operatingMilliPsi=reading(1000), fuel="lp"), MISSING),
            (
                segment(
                    operatingMilliPsi=reading(1000),
                    fuel="lp",
                    firstStageConfirmed=True,
                    lpSegment="regulator",
                ),
                OUT,
            ),
            (segment(operatingMilliPsi=reading(1000), lpSegment="downstream"), REVIEW),
            (
                segment(operatingPa=reading(10000), operatingMilliPsi=reading(1000)),
                REVIEW,
            ),
            (segment(operatingMilliPsi=reading(1000), plasticException=True), REVIEW),
            (
                dict(segment(operatingMilliPsi=reading(1000)), edition="2026 ORSC"),
                REVIEW,
            ),
        ]
        for fuel, basis, n in [
            ("natural", "US", 100000),
            ("natural", "SI", 689000),
            ("lp", "US", 30000),
            ("lp", "SI", 207000),
        ]:
            fields = {"fuel": fuel, "basis": basis}
            if fuel == "lp":
                fields.update(firstStageConfirmed=True, lpSegment="downstream")
            for delta, error, status in [
                (0, 0, MET),
                (1, 0, FAIL),
                (0, 1, REVIEW),
                (1, 1, REVIEW),
                (-1, 1, MET),
            ]:
                value = "operatingPa" if basis == "SI" else "operatingMilliPsi"
                cases.append(
                    (segment(**fields, **{value: reading(n + delta, error)}), status)
                )
        self.compare(cases)

    def test_fittings_and_sizing(self):
        def fitting(**kw):
            return segment("Concealed", concealedFitting=True, **kw)

        cases = [
            (fitting(jointMethod="brazed"), MET),
            (fitting(jointMethod="welded"), MET),
            (fitting(jointMethod="welded", threaded=True), REVIEW),
            (fitting(jointMethod="other", listedLC1=True), MET),
            (fitting(jointMethod="other", listedLC4=True), MET),
            (fitting(jointMethod="other", listedLC1=False), MISSING),
            (
                fitting(
                    jointMethod="threaded",
                    fittingKind="unknown",
                    listedLC1=False,
                    listedLC4=False,
                ),
                MISSING,
            ),
            (
                fitting(
                    jointMethod="threaded",
                    fittingKind="other",
                    listedLC1=False,
                    listedLC4=False,
                ),
                FAIL,
            ),
            (
                segment("Marking", markingException=True, manufacturerMarked=False),
                REVIEW,
            ),
            (segment("Sizing", codeSizing=True), MET),
            (segment("Sizing", approvedSizing=True), MET),
            (segment("Sizing", listedSystem=True, sizingInstructions=True), MET),
            (
                segment(
                    "Sizing", codeSizing=False, approvedSizing=False, listedSystem=True
                ),
                MISSING,
            ),
            (
                segment(
                    "Sizing", codeSizing=False, approvedSizing=False, listedSystem=False
                ),
                FAIL,
            ),
            (segment("SealProperties", threaded=True, sealantUsed=False), OUT),
            (segment("Sealant", threaded=False), OUT),
        ]
        for name in ["cap", "plug", "tee", "coupling", "elbow"]:
            cases.append((fitting(jointMethod="threaded", fittingKind=name), MET))
        self.compare(cases)

    def test_corrosion(self):
        def steel(**kw):
            values = {
                "pipeMaterial": "steel",
                "corrosive": True,
                "underground": True,
                "zincOnly": False,
            }
            return segment("Corrosion", **{**values, **kw})

        self.compare(
            [
                (steel(), MISSING),
                (steel(corrosive=False), OUT),
                (steel(zincOnly=True), FAIL),
                (steel(zincOnly=True, resistantMaterial=True), REVIEW),
                (steel(resistantMaterial=True), MET),
                (steel(factoryInsulation=True, jointCoating=True), MET),
                (
                    steel(
                        factoryInsulation=True, cathodic=False, resistantMaterial=False
                    ),
                    MISSING,
                ),
                (
                    steel(
                        cathodic=True,
                        approvedProgram=True,
                        monitored=True,
                        maintained=True,
                    ),
                    MET,
                ),
                (
                    steel(
                        cathodic=True,
                        approvedProgram=True,
                        monitored=True,
                        maintained=False,
                        resistantMaterial=False,
                        factoryInsulation=False,
                    ),
                    FAIL,
                ),
            ]
        )

    @unittest.skipUnless(
        importlib.util.find_spec("ifcopenshell"), "optional IFC dependency"
    )
    def test_fixture(self):
        path = FIXTURES / "gas-pipe.ifc"
        manifest = json.loads(path.with_suffix(".json").read_text())

        def run():
            return [
                r for r in extract(path, manifest)[0] if r["rule"].startswith("gasPipe")
            ]

        block = run()
        self.assertEqual(len(block), 98)
        self.assertTrue(all(f["coverageConfirmed"] for f in block))
        self.assertIs(block[0]["gasPipeReview"]["underFootprint"], False)
        self.assertIs(block[14]["gasPipeReview"]["underFootprint"], True)
        gid, entry = next(iter(manifest["gasPipeReviews"].items()))
        entry["materialClass"] = "steel"
        bad = [r for r in run() if r["subject"] == gid]
        self.assertEqual(len(bad), 14)
        self.assertTrue(all(not r["coverageConfirmed"] for r in bad))
        rows = query({"action": "buildingReport", "facts": block + bad})["findings"]
        for private in ["PRIVATE", gid, entry["group"], entry["footprints"][0]]:
            self.assertNotIn(private, json.dumps(rows))
        self.assertTrue(all(r["status"] == MISSING for r in rows[98:]))
        for key in {f["rule"] for f in block}:
            self.assertTrue(
                {MET, FAIL} <= {r["status"] for r in rows[:98] if r["rule"] == key}, key
            )
