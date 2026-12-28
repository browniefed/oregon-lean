"""Public JSON checks run without IFC. Install requirements-ifc.txt for the adapter tests."""

import csv
import hashlib
import importlib.util
import json
import tempfile
import unittest
from pathlib import Path

from building_ifc import extract, review
from law import query

DATA = Path(__file__).parent / "fixtures" / "building"
MODEL = DATA / "service.ifc"
PANEL, HVAC, DUCT = (str(n).zfill(22) for n in (10, 20, 30))
MET, FAIL, MISSING, REVIEW = (
    "conditionMet",
    "conditionFailed",
    "missingEvidence",
    "requiresReview",
)


def statuses(facts):
    return [
        f["status"] for f in query({"action": "building", "facts": facts})["findings"]
    ]


class Building(unittest.TestCase):
    def test_structlean_sources(self):
        root = DATA.parents[2] / "vendor" / "structlean"
        files = (root / "SHA256SUMS").read_text().splitlines()
        self.assertEqual(sum(line.endswith(".lean") for line in files), 134)
        for line in files:
            digest, filename = line.split("  ", 1)
            self.assertEqual(
                hashlib.sha256((root / filename).read_bytes()).hexdigest(),
                digest,
                filename,
            )

    def test_structlean(self):
        result = query({"action": "structLean"})
        self.assertEqual(result["relatedTheorem"], "Lineage.no_cycle")
        self.assertEqual(len(set(result["codes"])), 72)
        self.assertIn(
            {"from": "NEHRP", "to": "ASCE7", "relation": "derives"}, result["edges"]
        )
        for edge in result["edges"]:
            self.assertTrue({edge["from"], edge["to"]} <= set(result["codes"]))

    def test_thresholds(self):
        cases, expected = [], []
        for rule, edition, unit, limit in [
            ("panelDepth", "2026 OESC", "um", 914400),
            ("applianceDepth", "2025 OMSC", "um", 762000),
            ("cleanoutWidth", "2026 OPSC", "um", 762000),
            ("parkingWidth", "2025 ORS", "um", 2743200),
            ("fireRoadWidth", "2025 OFC", "um", 6096000),
            ("officeCredits", "2025 OEESC", "credits", 43),
            ("roofLayerWeight", "2025 OSSC (April 2026)", "milli-lb/ft2", 3000),
        ]:
            sign = -1 if rule == "roofLayerWeight" else 1
            for delta, error, result in [
                (-1, 0, FAIL),
                (0, 0, MET),
                (1, 1, MET),
                (0, 1, REVIEW),
                (-1, 1, REVIEW),
                (0, None, MISSING),
            ]:
                cases.append(
                    {
                        "rule": rule,
                        "subject": rule,
                        "evidenceRef": "fixture",
                        "unit": unit,
                        "edition": edition,
                        "scopeConfirmed": True,
                        "exceptionsCleared": True,
                        "coverageConfirmed": True,
                        "voltsToGround": 150,
                        "probeUm": 2000000,
                        "measured": limit + sign * delta,
                        "uncertainty": error,
                    }
                )
                expected.append(result)
        self.assertEqual(statuses(cases), expected)

    def test_register(self):
        with (DATA.parents[2] / "audit/building-checks.csv").open() as f:
            registry = [
                row for row in csv.DictReader(f) if row["status"] == "experimental"
            ]
        self.assertEqual(len(registry), 7)
        examples = [{"rule": row["rule"], "subject": "inventory"} for row in registry]
        result = query({"action": "building", "facts": examples})
        for row, finding in zip(registry, result["findings"]):
            self.assertEqual(finding["spec"]["edition"], row["edition"])
            self.assertEqual(finding["status"], MISSING)
            self.assertEqual(len(bytes.fromhex(row["sha256"])), 32)

    def test_scope(self):
        panel, hvac = json.loads((DATA / "facts.json").read_text())["facts"]
        self.assertEqual(statuses([panel, hvac]), [FAIL, MET])
        cases = [
            dict(hvac, **{key: None})
            for key in hvac
            if key not in ("rule", "subject", "voltsToGround")
        ]
        self.assertEqual(statuses(cases), [MISSING] * len(cases))
        self.assertEqual(
            statuses(
                [
                    dict(panel, edition="2023 OESC"),
                    dict(hvac, edition="2022 OMSC"),
                    dict(panel, voltsToGround=None),
                    dict(panel, voltsToGround=151),
                    dict(hvac, scopeConfirmed=False),
                    dict(panel, exceptionsCleared=False),
                    dict(hvac, probeUm=761999),
                    dict(hvac, measured=2000001),
                    dict(hvac, unit="mm"),
                ]
            ),
            [
                REVIEW,
                REVIEW,
                MISSING,
                REVIEW,
                "inapplicable",
                REVIEW,
                MISSING,
                REVIEW,
                REVIEW,
            ],
        )


@unittest.skipUnless(
    importlib.util.find_spec("ifcopenshell"), "optional IFC dependency"
)
class IFC(unittest.TestCase):
    def setUp(self):
        self.manifest = json.loads((DATA / "service.json").read_text())
        folder = tempfile.TemporaryDirectory()
        self.addCleanup(folder.cleanup)
        self.path = Path(folder.name) / "example.ifc"

    def changed(self, text):
        self.path.write_text(text)
        self.manifest["sha256"] = hashlib.sha256(self.path.read_bytes()).hexdigest()
        return extract(self.path, self.manifest)

    def test_end_to_end(self):
        result = review(MODEL, self.manifest)
        self.assertEqual(result["ifc"]["equipment"][PANEL]["obstruction"], DUCT)
        self.assertEqual(
            result["assumptions"]["facts"],
            json.loads((DATA / "facts.json").read_text())["facts"],
        )
        self.assertEqual([f["status"] for f in result["findings"]], [FAIL, MET])

    def test_rotated_appliance_and_units(self):
        import ifcopenshell

        # AHU local +Y points west. The duct's east edge is 700 mm from its control side.
        text = MODEL.read_text().replace("0.,1100.,900.", "2500.,0.,900.")
        facts, evidence = self.changed(text)
        self.assertEqual(evidence["equipment"][HVAC]["obstruction"], DUCT)
        self.assertEqual(facts[1]["measured"], 700000)
        self.assertEqual(statuses(facts), [MET, FAIL])
        model = ifcopenshell.open(str(self.path))
        model.by_type("IfcSIUnit")[0].Prefix = None
        for p in model.by_type("IfcCartesianPoint"):
            p.Coordinates = [n / 1000 for n in p.Coordinates]
        for p in model.by_type("IfcRectangleProfileDef"):
            p.XDim, p.YDim = p.XDim / 1000, p.YDim / 1000
        for s in model.by_type("IfcExtrudedAreaSolid"):
            s.Depth /= 1000
        self.assertEqual(self.changed(model.to_string())[0], facts)

    def test_unverified(self):
        self.manifest["disciplines"] = ["electrical"]
        facts, _ = extract(MODEL, self.manifest)
        self.assertEqual(statuses(facts), [MISSING, MISSING])
        self.manifest["sha256"] = "stale"
        with self.assertRaises(ValueError):
            extract(MODEL, self.manifest)

    def test_probe_boundary(self):
        text = MODEL.read_text().replace("0.,1100.,900.", "0.,1214.4,900.")
        self.manifest["equipment"][PANEL]["uncertainty"] = 0
        facts, _ = self.changed(text)
        self.assertEqual(facts[0]["measured"], 914400)
        self.assertEqual(statuses(facts), [MET, MET])
        facts, ev = self.changed(text.replace("1214.4,", "1214.3999,"))
        self.assertEqual(ev["equipment"][PANEL]["roundingUm"], 1)
        self.assertEqual(statuses(facts), [REVIEW, MET])

    def test_empty_and_single_equipment(self):
        text = MODEL.read_text().split("#20=")[0] + "ENDSEC;\nEND-ISO-10303-21;\n"
        del self.manifest["equipment"][HVAC]
        self.assertEqual(statuses(self.changed(text)[0]), [MISSING])
        with self.assertRaises(ValueError):
            self.changed(text.split("#10=")[0] + "ENDSEC;\nEND-ISO-10303-21;\n")

    def test_geometry_gaps(self):
        facts, ev = self.changed(MODEL.read_text().replace("#35,#31", "#35,$"))
        self.assertIn(DUCT, ev["problems"])
        self.assertEqual(statuses(facts), [MISSING, MISSING])
        del self.manifest["equipment"][HVAC]["face"]
        del self.manifest["equipment"][PANEL]
        self.assertEqual(
            statuses(self.changed(MODEL.read_text())[0]), [MISSING, MISSING]
        )

    def test_space_widths(self):
        # Preserve the duct. Its projection at y=1100 occupies the central 1000 mm.
        source = MODEL.read_text()
        base = (
            source.split("#10=")[0]
            + "#30="
            + source.split("#30=")[1].split("ENDSEC;")[0]
        )
        self.manifest["equipment"] = {}
        g = str(40).zfill(22)
        cases = [
            ("parkingWidth", "2025 ORS", "PARKING", "", 2743.2, 2743200),
            (
                "cleanoutWidth",
                "2026 OPSC",
                "USERDEFINED",
                "CleanoutAccess",
                2524,
                762000,
            ),
            (
                "fireRoadWidth",
                "2025 OFC",
                "USERDEFINED",
                "FireApparatusAccess",
                13192,
                6096000,
            ),
        ]
        examples = []
        for rule, edition, kind, label, width, expected in cases:
            a = {
                "rule": rule,
                "edition": edition,
                "source": "fixture",
                "widthAxis": "X",
                "straightSurveyConfirmed": True,
                "scopeConfirmed": True,
                "exceptionsCleared": True,
                "uncertainty": 0,
            }
            self.manifest["spaces"] = {g: a}
            for delta in (0, -1):
                text = (
                    base
                    + f"""#40=IFCSPACE('{g}',$,'Survey',$,'{label}',#9,#41,$,.ELEMENT.,.{kind}.,$);
#41=IFCPRODUCTDEFINITIONSHAPE($,$,(#42));
#42=IFCSHAPEREPRESENTATION(#2,'Body','SweptSolid',(#43));
#43=IFCEXTRUDEDAREASOLID(#44,#4,#7,4500.);
#44=IFCRECTANGLEPROFILEDEF(.AREA.,$,$,{float(width+delta)},6000.);
ENDSEC;
END-ISO-10303-21;
"""
                )
                facts, ev = self.changed(text)
                examples.extend(facts)
                if delta == 0:
                    self.assertEqual(facts[0]["measured"], expected)
                if label:
                    self.assertEqual(ev["spaces"][g]["obstructions"], [DUCT])
            del a["widthAxis"]
            examples.extend(self.changed(text)[0])
        self.assertEqual(statuses(examples), [MET, FAIL, MISSING] * 3)

    def test_roof_layer(self):
        # 3 lb on exactly one square foot, with project SI units.
        source = (
            MODEL.read_text().split("#10=")[0].replace("((#5))", "((#5,#15,#16))")
            + """
#10=IFCCOVERING('0000000000000000000010',$,'Added layer',$,$,#9,$,$,.ROOFING.);
#11=IFCRELDEFINESBYPROPERTIES('0000000000000000000011',$,$,$,(#10),#12);
#12=IFCELEMENTQUANTITY('0000000000000000000012',$,'OregonRoofLayer',$,$,(#13,#14));
#13=IFCQUANTITYWEIGHT('NetWeight',$,$,1.36077711,$);
#14=IFCQUANTITYAREA('NetArea',$,$,0.09290304,$);
#15=IFCSIUNIT(*,.MASSUNIT.,.KILO.,.GRAM.);
#16=IFCSIUNIT(*,.AREAUNIT.,$,.SQUARE_METRE.);
ENDSEC;
END-ISO-10303-21;
"""
        )
        self.manifest["equipment"] = {}
        a = {
            "rule": "roofLayerWeight",
            "source": "synthetic quantity survey",
            "scopeConfirmed": True,
            "edition": "2025 OSSC (April 2026)",
            "exceptionsCleared": True,
            "layerBasisConfirmed": True,
            "uncertainty": 0,
        }
        self.manifest["quantities"] = {PANEL: a}
        facts, ev = self.changed(source)
        self.assertEqual(facts[0]["measured"], 3000)
        self.assertEqual(ev["quantities"][PANEL]["weightStepId"], 13)
        for before, after in [
            ("1.36077711", "1.4"),
            ("1.36077711", "1.36077712"),
            ("$,$,1.36077711", "$,#16,1.36077711"),
            ("0.09290304", "0."),
            ("NetWeight", "NetArea"),
            ("ROOFING", "CEILING"),
            (".KILO.", "$"),
            ("$,.SQUARE_METRE.", ".MILLI.,.SQUARE_METRE."),
        ]:
            facts.extend(self.changed(source.replace(before, after))[0])
        del a["layerBasisConfirmed"]
        facts.extend(self.changed(source)[0])
        self.assertEqual(
            statuses(facts),
            [MET, FAIL, REVIEW, MISSING, MISSING, MISSING, MISSING, MET, FAIL, MISSING],
        )
