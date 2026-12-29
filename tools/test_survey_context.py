"""Geometry and the inspection on a single subject must agree on common fields."""

import hashlib
import importlib.util
import json
import tempfile
import unittest
from pathlib import Path

from building_ifc import extract, review
from law import query

MODEL = Path(__file__).parent / "fixtures/building/tank-geometry.ifc"
TANK = str(20).zfill(22)


@unittest.skipUnless(importlib.util.find_spec("ifcopenshell"), "optional IFC adapter")
class SurveyContext(unittest.TestCase):
    def setUp(self):
        tmp = tempfile.TemporaryDirectory()
        self.addCleanup(tmp.cleanup)
        self.path = Path(tmp.name) / "paired.ifc"
        self.manifest = json.loads(MODEL.with_suffix(".json").read_text())
        self.survey = self.manifest["tankGeometry"][TANK]
        self.inspection = {
            "source": "PRIVATE-INSPECTION",
            "edition": "2026 OPSC",
            "recordRef": "PRIVATE-STRAPS",
            "scopeConfirmed": True,
            "exceptionsCleared": True,
            "recordConfirmed": True,
            "inventoryConfirmed": True,
            "checks": ["tankRestraint"],
        }
        self.manifest["plumbingSafetyReviews"] = {TANK: self.inspection}

    def pair(self, **changes):
        fields = {
            "Service": "storageHeater",
            "UnitBasis": "US",
            "Dwelling": "oneOrTwoFamily",
            "SeismicCategory": "D1",
            "Restraint": "straps",
        }
        fields.update(changes)
        lines = [
            "#900=IFCPROPERTYSINGLEVALUE('RecordRef',$,IFCIDENTIFIER('PRIVATE-STRAPS'),$);",
            "#901=IFCPROPERTYSINGLEVALUE('ResistanceVerified',$,IFCBOOLEAN(.T.),$);",
        ]
        for key, value in fields.items():
            lines.append(
                f"#{900+len(lines)}=IFCPROPERTYSINGLEVALUE('{key}',$,IFCLABEL('{value}'),$);"
            )
        ids = ",".join(f"#{900+i}" for i in range(len(lines)))
        lines.extend(
            [
                f"#910=IFCPROPERTYSET('0000000000000000000910',$,'OregonPlumbingSafety',$,({ids}));",
                "#911=IFCRELDEFINESBYPROPERTIES('0000000000000000000911',$,$,$,(#20),#910);",
            ]
        )
        end = "ENDSEC;\nEND-ISO"
        self.path.write_text(
            MODEL.read_text().replace(end, "\n".join(lines) + "\n" + end)
        )
        self.manifest["sha256"] = hashlib.sha256(self.path.read_bytes()).hexdigest()
        facts, trace = extract(self.path, self.manifest)
        self.assertTrue(
            all(f["coverageConfirmed"] for f in facts if f["subject"] != TANK)
        )
        return [f for f in facts if f["subject"] == TANK], trace

    def test_compatible(self):
        facts, _ = self.pair()
        self.assertEqual(len(facts), 4)
        self.assertTrue(all(f["coverageConfirmed"] for f in facts))
        for opt in ("findings_only", "qualitative"):
            result = review(self.path, self.manifest, **{opt: True})
            self.assertEqual(
                [f["status"] for f in result["findings"]].count("conditionMet"), 4
            )
            self.assertNotIn("PRIVATE", json.dumps(result))

    def test_conflicts(self):
        cases = []
        for key, bad in [
            ("Service", "instantaneous"),
            ("Dwelling", "other"),
            ("SeismicCategory", "C"),
            ("UnitBasis", "SI"),
            ("Restraint", "none"),
        ]:
            facts, trace = self.pair(**{key: bad})
            self.assertIn("problem", trace["tankGeometry"][TANK])
            self.assertIn("problem", trace["plumbingSafetyReviews"][TANK])
            cases.extend(facts)
        self.survey["seismicCategory"] = "C"
        cases.extend(self.pair(Restraint="none", Dwelling="other")[0])
        self.survey["seismicCategory"] = "D1"
        for key, value in [
            ("scopeConfirmed", False),
            ("edition", "other"),
            ("recordRef", "wrong"),
            ("exceptionsCleared", False),
        ]:
            original = self.inspection[key]
            self.inspection[key] = value
            cases.extend(self.pair()[0])
            self.inspection[key] = original
        self.manifest.pop("plumbingSafetyReviews")
        cases.extend(self.pair(Restraint="none")[0])
        self.assertEqual(len(cases), 43)
        result = query({"action": "building", "facts": cases})
        self.assertEqual({r["status"] for r in result["findings"]}, {"missingEvidence"})
