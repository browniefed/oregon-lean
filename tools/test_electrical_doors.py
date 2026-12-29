"""Oregon vault and designated battery room door branches."""

import hashlib
import importlib.util
import json
import tempfile
import unittest
from pathlib import Path

from building_ifc import extract
from building_inventory import inventory
from law import query

VAULT, BATTERY = "450.43(C)", "480.10(E)"
MET, FAIL = "conditionMet", "conditionFailed"
MISSING, REVIEW, OUT = "missingEvidence", "requiresReview", "inapplicable"
MODEL = Path(__file__).parent / "fixtures" / "building" / "electrical.ifc"


def door(section, rule="personnelHardware", device=None, **fields):
    return {
        "rule": rule,
        "doorSection": section,
        "unit": "millidegrees" if rule == "personnelOpening" else "determination",
        "subject": "PRIVATE-DOOR",
        "edition": "2026 OESC",
        "evidenceRef": "PRIVATE-SCHEDULE",
        "scopeConfirmed": True,
        "exceptionsCleared": True,
        "coverageConfirmed": True,
        "transformerVault": section == VAULT,
        "designatedBatteryRoom": section == BATTERY,
        "personnelDoor": True,
        "entranceAndEgress": True,
        "uncertainty": 0,
        "exitDevice": {
            "recordConfirmed": True,
            "singleLeaf": True,
            "kind": "panic",
            "lockInstalled": True,
            "keptLocked": True,
            "qualifiedOnly": True,
            **(device or {}),
        },
        **fields,
    }


class RoomDoors(unittest.TestCase):
    def test_sections(self):
        cases = [
            (door(VAULT), FAIL),
            (door(BATTERY), MET),
            (door(BATTERY, entranceAndEgress=None), MISSING),
            (door(BATTERY, entranceAndEgress=False), OUT),
            (door(VAULT, "electricalLocks", personnelDoor=False), MET),
            (door(VAULT, "electricalLocks", transformerVault=None), MISSING),
            (door(VAULT, "electricalLocks", device={"qualifiedOnly": False}), FAIL),
            (door(VAULT, "electricalLocks", device={"keptLocked": False}), FAIL),
            (door(VAULT, "electricalLocks", device={"lockInstalled": False}), REVIEW),
            (
                door(
                    VAULT, "exitListing", device={"ul305": True, "osscVerified": True}
                ),
                OUT,
            ),
            (door(BATTERY, "exitListing", device={"ul305": True}), MISSING),
        ]
        for sec, key in (
            (BATTERY, "designatedBatteryRoom"),
            (VAULT, "transformerVault"),
        ):
            cases.extend(
                [
                    (door(sec, device={"kind": "fireExit"}), MET),
                    (door(sec, device={"kind": "absent"}), FAIL),
                    (door(sec, personnelDoor=None), MISSING),
                    (door(sec, personnelDoor=False), OUT),
                    (door(sec, **{key: False}), OUT),
                    (door(sec, **{key: None}), MISSING),
                    (door(sec, "personnelOpening", measured=90000), MET),
                    (door(sec, "personnelOpening", measured=89999), FAIL),
                    (
                        door(sec, "personnelOpening", measured=90000, uncertainty=1),
                        REVIEW,
                    ),
                ]
            )
        for action in ("buildingReport", "buildingNotice"):
            rows = query({"action": action, "facts": [f for f, _ in cases]})["findings"]
            self.assertNotIn("PRIVATE", json.dumps(rows))
            self.assertIn("fire exit", rows[0]["nextStep"])
            self.assertNotIn("panic", json.dumps(rows[0]).lower())
            for row, (f, status) in zip(rows, cases):
                with self.subTest(row=row):
                    self.assertEqual(row["status"], status)
                    if f["rule"] != "exitListing":
                        self.assertIn(f["doorSection"], row["citation"])
                        self.assertTrue(row["source"].endswith("#page=15"))

    def test_inventory(self):
        for sec in (VAULT, BATTERY):
            loc = inventory({"discipline": "electrical", "prefix": sec})["locators"][0]
            self.assertEqual((loc["scope"], loc["page"]), ("partial", 15))
            self.assertIn("personnelHardware", loc["rules"])
            self.assertEqual("electricalLocks" in loc["rules"], sec == VAULT)

    @unittest.skipUnless(
        importlib.util.find_spec("ifcopenshell"), "optional IFC dependency"
    )
    def test_occurrences(self):
        for name in ("vault", "battery"):
            m = json.loads(MODEL.with_suffix("." + name + ".json").read_text())
            facts, _ = extract(MODEL, m)
            rows = query({"action": "buildingReport", "facts": facts})["findings"]
            statuses = {row["rule"]: row["status"] for row in rows}
            self.assertEqual(statuses["personnelOpening"], FAIL)
            self.assertEqual(statuses["personnelHardware"], MET)
            self.assertEqual(
                statuses.get("electricalLocks"), MET if name == "vault" else None
            )

    @unittest.skipUnless(
        importlib.util.find_spec("ifcopenshell"), "optional IFC dependency"
    )
    def test_leaf_inventory(self):
        manifest = json.loads(MODEL.with_suffix(".vault.json").read_text())
        original = MODEL.read_text().replace("IFCINTEGER(89000)", "IFCINTEGER(90000)")
        typed = original.replace(
            "ENDSEC;\nEND-ISO",
            (
                "#990=IFCDOORTYPE('0000000000000000000990',$,'Pair',$,$,$,$,$,$,.DOOR.,.DOUBLE_DOOR_SINGLE_SWING.,.F.,$);\n"
                "#901=IFCRELDEFINESBYTYPE('0000000000000000000901',$,$,$,(#50),#990);\nENDSEC;\nEND-ISO"
            ),
        )
        double = original.replace(".SINGLE_SWING_LEFT.", ".DOUBLE_DOOR_SINGLE_SWING.")
        self.assertIn("#901=IFCRELDEFINESBYTYPE", typed)
        pair = double.replace(
            "#71=IFC",
            "#902=IFCPROPERTYSINGLEVALUE('EgressMilliDegrees.D2',$,IFCINTEGER(89000),$);\n#71=IFC",
        ).replace("(#71)", "(#71,#902)")
        cases = [
            (double, MISSING, REVIEW),
            (typed, MISSING, REVIEW),
            (typed.replace(".SINGLE_SWING_LEFT.", "$"), MISSING, REVIEW),
            (pair, FAIL, REVIEW),
            (pair.replace("89000", "90000"), MET, REVIEW),
        ]
        with tempfile.TemporaryDirectory() as d:
            path = Path(d) / MODEL.name
            for src, travel, hardware in cases:
                path.write_text(src)
                facts, _ = extract(
                    path,
                    {
                        **manifest,
                        "sha256": hashlib.sha256(path.read_bytes()).hexdigest(),
                    },
                )
                result = query({"action": "building", "facts": facts})
                rows = {r["rule"]: r["status"] for r in result["findings"]}
                self.assertEqual(rows["personnelOpening"], travel)
                self.assertEqual(rows["personnelHardware"], hardware)
                self.assertEqual(rows["electricalLocks"], MET)
