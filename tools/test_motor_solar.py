"""Oregon motor output protections and building PV initiation devices."""

import hashlib
import importlib.util
import json
import tempfile
import unittest
from pathlib import Path

from building_ifc import extract
from building_inventory import inventory
from law import query
from test_electrical_paths import FAIL, FIXTURES, MET, MISSING, OUT, REVIEW, fact


def solar(name, **changes):
    device = {
        "role": "switch",
        "listed": True,
        "readilyAccessible": True,
        "specified": True,
        "outdoor": True,
    }
    fields = {
        "buildingCircuits": True,
        "work": "new",
        "functionProvided": True,
        "initiationRequired": True,
        "dwelling": True,
        "devices": [device],
    }
    return fact("solarShutdown", name, **{**fields, **changes})


def motor(name, **changes):
    fields = {
        "supplyKind": "converter",
        "devices": [],
        "poolMotor": True,
        "variableSpeed": True,
        "adjustableSpeedDrive": True,
        "driveRoleConfirmed": True,
        "outletConfirmed": True,
        "outletProtected": True,
        "exceptionClaimed": False,
    }
    return fact("motorProtection", name, **{**fields, **changes})


class Direct(unittest.TestCase):
    def check(self, cases):
        for action in ("buildingReport", "buildingNotice"):
            rows = query({"action": action, "facts": [case for case, _ in cases]})[
                "findings"
            ]
            self.assertEqual([r["status"] for r in rows], [state for _, state in cases])
            self.assertNotIn("PRIVATE", json.dumps(rows))

    def test_solar(self):
        existing = {"work": "existing", "additionConfirmed": True}
        self.check(
            [
                (solar("Function"), MET),
                (solar("Existing"), OUT),
                (solar("Function", work="addition"), MISSING),
                (solar("Existing", **existing), MET),
                (solar("Existing", work="existing", additionConfirmed=False), REVIEW),
                (solar("Presence", **existing), MISSING),
                (solar("Presence", **existing, existingScopeConfirmed=False), REVIEW),
                (solar("Presence", devices=[]), FAIL),
                (solar("Presence", devices=None), MISSING),
                (solar("Kind", devices=[]), REVIEW),
                (solar("Kind", devices=[{"role": "service"}, {"role": "pv"}]), MET),
                (solar("Kind", devices=[{"role": "switch"}]), MISSING),
                (solar("Kind", devices=[{"role": "PRIVATE"}]), MISSING),
                (solar("Kind", devices=[{"role": "other"}]), FAIL),
                (solar("Outdoor", dwelling=False), OUT),
                (solar("Outdoor", devices=[{"outdoor": True}, {}]), MISSING),
                (
                    solar(
                        "Instructions",
                        devices=[{"specified": True}, {"specified": False}],
                    ),
                    FAIL,
                ),
                (solar("Access", initiationRequired=False), OUT),
                (solar("Access", initiationRequired=None), MISSING),
                (solar("Function", buildingCircuits=False), OUT),
                ({**solar("Function"), "edition": "2023 OESC"}, REVIEW),
            ]
        )

    def test_motors(self):
        claim = {
            "supplyKind": "transformer",
            "exceptionClaimed": True,
            "adjustableSpeedDrive": False,
            "variableSpeed": False,
            "outletProtected": False,
            "motorListed": True,
            "lowVoltageMotor": True,
            "withinContactLimit": True,
            "groundingRequired": False,
            "supplyListed": True,
            "supplyCompliant": True,
        }
        cases = [
            (motor("Converter", devices=None), MISSING),
            (motor("Converter", devices=["PRIVATE"]), MISSING),
            (motor("Converter", poolMotor=None), MET),
            (motor("Converter", devices=["otherGroundFault"]), MET),
            (motor("Converter", devices=["SPGFCI"], poolMotor=False), FAIL),
            (motor("PoolDrive", devices=["otherGroundFault"]), FAIL),
            (motor("PoolDrive", driveRoleConfirmed=False), REVIEW),
            (motor("PoolDrive", supplyKind="board"), REVIEW),
            (motor("PoolOutlet", outletConfirmed=None), REVIEW),
            (motor("PoolOutlet", **claim), REVIEW),
            (motor("LowVoltage", **claim), MET),
            (motor("LowVoltage", **{**claim, "supplyKind": "board"}), REVIEW),
        ]
        for k in (
            "motorListed",
            "lowVoltageMotor",
            "withinContactLimit",
            "groundingRequired",
            "supplyListed",
            "supplyCompliant",
        ):
            cases.append((motor("LowVoltage", **{**claim, k: None}), MISSING))
            cases.append((motor("LowVoltage", **{**claim, k: not claim[k]}), FAIL))
        self.check(cases)

    def test_sources(self):
        for prefix, count in [("690.12", 7), ("430.132", 1), ("680.21", 3)]:
            rows = inventory({"discipline": "electrical", "prefix": prefix})["locators"]
            self.assertEqual(len({r for row in rows for r in row["rules"]}), count)
            for row in rows:
                if "TIA" in row["source"]:
                    self.assertTrue(row["adoptionSource"].endswith("#page=1"))
                    self.assertNotEqual(row["sha256"], row["adoptionSha256"])


@unittest.skipUnless(importlib.util.find_spec("ifcopenshell"), "optional IFC")
class Models(unittest.TestCase):
    def read(self, name="solar-shutdown", change=None, edit=None):
        path = FIXTURES / (name + ".ifc")
        manifest = json.loads(path.with_suffix(".json").read_text())
        if edit:
            edit(next(iter(manifest["solarShutdownReviews"].values())))
        with tempfile.TemporaryDirectory() as tmp:
            if change:
                text = path.read_text()
                self.assertIn(change[0], text)
                path = Path(tmp) / path.name
                path.write_text(text.replace(*change, 1))
                manifest["sha256"] = hashlib.sha256(path.read_bytes()).hexdigest()
            return extract(path, manifest)[0]

    def test_decisions(self):
        facts = self.read() + self.read("motor-protection")
        self.assertEqual(len(facts), 53)
        rows = query({"action": "buildingReport", "facts": facts})["findings"]
        self.assertNotIn("PRIVATE", json.dumps(rows))
        self.assertEqual(
            [r["status"] for r in rows if r["rule"] == "panelDepth"], [MISSING]
        )
        for rule in {f["rule"] for f in facts} - {"panelDepth"}:
            self.assertTrue(
                {MET, FAIL} <= {r["status"] for r in rows if r["rule"] == rule}, rule
            )
        self.assertEqual(
            [
                r["deficientInitiators"]
                for r in rows
                if r["rule"] == "solarShutdownOutdoor" and r["status"] == FAIL
            ],
            [1],
        )
        self.assertTrue(
            any(r.get("gfciCount") == r.get("spgfciCount") == 1 for r in rows)
        )

    def test_device_scope(self):
        for edit in [
            lambda e: e["initiators"].pop(),
            lambda e: e["initiators"].append(e["panels"][0]),
            lambda e: e.pop("groupConfirmed"),
            lambda e: e.update(devices=[]),
        ]:
            rows = self.read(edit=edit)
            self.assertEqual(
                [r["coverageConfirmed"] for r in rows[:8]], [False] * 7 + [True]
            )
        for change in [
            (".SWITCHDISCONNECTOR.", ".TOGGLESWITCH."),
            ("'RapidShutdown'", "'Other'"),
            ("'OregonInitiator'", "'Unrelated'"),
            ("#22,#35,#45", "#22,#35"),
        ]:
            self.assertFalse(self.read(change=change)[0]["coverageConfirmed"])
        facts = self.read(change=(".EXTERNAL.", ".NOTDEFINED."))[:7]
        rows = query({"action": "buildingReport", "facts": facts})["findings"]
        self.assertEqual(
            [r["status"] for r in rows], [MET, OUT, MET, MET, MET, MET, MISSING]
        )
