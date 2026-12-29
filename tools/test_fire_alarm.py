"""OESC circuit review through Lean and IFC membership checks."""

import hashlib
import importlib.util
import json
import tempfile
import unittest
from pathlib import Path

from building_ifc import extract, review
from building_inventory import inventory
from law import query

MODEL = Path(__file__).parent / "fixtures" / "building" / "alarm-circuit.ifc"
MET, FAIL = "conditionMet", "conditionFailed"
MISSING, REVIEW, OUT = "missingEvidence", "requiresReview", "inapplicable"
FIELDS = {
    "alarmCircuitDedicated": ("noOtherLoads",),
    "alarmCircuitLocation": ("ocpdLocationAtControlUnit", "ocpdLocationPermanent"),
    "alarmCircuitMarking": ("disconnectRed", "disconnectWordingVerified"),
    "alarmCircuitLegibility": ("deviceUndamaged", "markingsUnobscured"),
    "alarmCircuitProtection": ("noGfciSupply", "noAfciSupply"),
}


class FireAlarm(unittest.TestCase):
    def test_api(self):
        facts, expected = [], []
        for rule, fields in FIELDS.items():
            base = {
                "recordRef": "PRIVATE-RECORD",
                "recordConfirmed": True,
                "inventoryConfirmed": True,
                "scope76041Confirmed": True,
                "exceptionOrAlternate": False,
                "disconnectRed": True,
                **dict.fromkeys(fields, True),
            }
            cases = [
                ({}, MET),
                ({"scope76041Confirmed": None}, MISSING),
                ({"scope76041Confirmed": False}, OUT),
                ({"exceptionOrAlternate": True}, REVIEW),
                ({"recordConfirmed": False}, MISSING),
                ({"inventoryConfirmed": False}, MISSING),
            ]
            if rule == "alarmCircuitLegibility":
                cases.extend(
                    [
                        ({"disconnectRed": False}, REVIEW),
                        ({"disconnectRed": None}, MISSING),
                    ]
                )
            for field in fields:
                cases.extend([({field: False}, FAIL), ({field: None}, MISSING)])
            for update, status in cases:
                facts.append(
                    {
                        "rule": rule,
                        "subject": "PRIVATE-DEVICE",
                        "evidenceRef": "PRIVATE-PLAN",
                        "unit": "determination",
                        "edition": "2026 OESC",
                        "scopeConfirmed": True,
                        "exceptionsCleared": True,
                        "coverageConfirmed": True,
                        "fireAlarmReview": {**base, **update},
                    }
                )
                expected.append(status)
        for action in ("buildingReport", "buildingNotice"):
            rows = query({"action": action, "facts": facts})["findings"]
            self.assertEqual([r["status"] for r in rows], expected)
            self.assertNotIn("PRIVATE", json.dumps(rows))
            self.assertIn("760.41(B)", rows[0]["citation"])

    def test_locator(self):
        rows = inventory({"discipline": "electrical", "prefix": "760.41"})["locators"]
        self.assertEqual(len(rows), 1)
        self.assertEqual((rows[0]["scope"], rows[0]["page"]), ("partial", 22))
        self.assertCountEqual(rows[0]["rules"], FIELDS)


@unittest.skipUnless(
    importlib.util.find_spec("ifcopenshell"), "optional IFC dependency"
)
class FireAlarmCircuit(unittest.TestCase):
    def setUp(self):
        self.manifest = json.loads(MODEL.with_suffix(".json").read_text())
        self.good, self.bad = self.manifest["fireAlarmReviews"]

    def test_members(self):
        facts, trace = extract(MODEL, self.manifest)
        self.assertEqual(len(facts), 10)
        for guid, expected in ((self.good, True), (self.bad, False)):
            record = trace["fireAlarmReviews"][guid]
            self.assertEqual(len(record["members"]), 2 if expected else 3)
            self.assertEqual(
                next(
                    f["fireAlarmReview"]["noOtherLoads"]
                    for f in facts
                    if f["subject"] == guid
                ),
                expected,
            )
        for mode in ({"findings_only": True}, {"qualitative": True}):
            report = review(MODEL, self.manifest, **mode)
            self.assertEqual(
                [r["status"] for r in report["findings"]], [MET] * 5 + [FAIL] * 5
            )
            for item in [
                "PRIVATE",
                self.good,
                self.bad,
                self.manifest["sha256"],
                *record["members"],
            ]:
                self.assertNotIn(item, json.dumps(report))

    def test_conflicting_loads(self):
        self.manifest["fireAlarmReviews"][self.bad]["otherLoads"] = []
        facts, trace = extract(MODEL, self.manifest)
        self.assertIn("problem", trace["fireAlarmReviews"][self.bad])
        rows = query({"action": "building", "facts": facts})["findings"]
        self.assertEqual([r["status"] for r in rows], [MET] * 5 + [MISSING] * 5)

    def test_unverified_circuit(self):
        with tempfile.TemporaryDirectory() as d:
            path = Path(d) / MODEL.name
            for old, new in [
                (".CIRCUITBREAKER.", ".RESIDUALCURRENTCIRCUITBREAKER."),
                (".ALARMPANEL.", ".THERMOSTAT."),
                (
                    "ENDSEC;\nEND-ISO",
                    "#100=IFCRELAGGREGATES('0000000000000000000100',$,$,$,#24,(#43));\nENDSEC;\nEND-ISO",
                ),
                (
                    "ENDSEC;\nEND-ISO",
                    "#100=IFCRELNESTS('0000000000000000000100',$,$,$,#24,(#43));\nENDSEC;\nEND-ISO",
                ),
                (".ELECTRICAL.", ".DATA."),
                ("(#22,#23),$,#24", "(#22),$,#24"),
                ("(#40,#41,#42),$,#43", "(#22,#40,#41,#42),$,#43"),
            ]:
                with self.subTest(new=new):
                    source = MODEL.read_text()
                    self.assertIn(old, source)
                    path.write_text(source.replace(old, new, 1))
                    digest = hashlib.sha256(path.read_bytes()).hexdigest()
                    facts, trace = extract(path, {**self.manifest, "sha256": digest})
                    self.assertIn("problem", trace["fireAlarmReviews"][self.good])
                    self.assertFalse(
                        any(
                            f["coverageConfirmed"]
                            for f in facts
                            if f["subject"] == self.good
                        )
                    )
