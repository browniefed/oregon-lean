"""2023 ORSC combustion, vent protection and permanent equipment checks."""

import hashlib
import importlib.util
import json
import tempfile
import unittest
from pathlib import Path

from building_ifc import extract
from law import query
from test_electrical_paths import FAIL, FIXTURES, MET, MISSING, OUT, REVIEW, fact


def reviewed(key, suffix, **changes):
    defaults = {
        "combustionAir": {
            "combustionOpening": True,
            "floodHazard": True,
            "requiredElevationVerified": True,
            "elevationSource": "R322.2.1",
            "datumZUm": -1000,
            "openingZUm": -1000,
            "verticalErrorUm": 0,
        },
        "oilVent": {
            "residentialFurnace": True,
            "oilFired": True,
            "devicePresent": True,
        },
        "ventEnclosure": {
            "ventSystem": True,
            "intersectedRooms": 1,
            "uncertainRooms": 0,
        },
        "stationaryGenerator": {
            "stationaryEngineGenerator": True,
            "drive": "internalCombustion",
        },
        "poweredEquipment": {"permanent": True, "drive": "internalCombustion"},
    }
    record = {"otherException": False, **defaults[key], **changes}
    return dict(fact(key, suffix, **record), edition="2023 ORSC")


class ResidentialVents(unittest.TestCase):
    def test_boundaries(self):
        def height(**changes):
            return reviewed("combustionAir", "Elevation", **changes)

        def vent(**changes):
            return reviewed("ventEnclosure", "Enclosed", **changes)

        def oil(**changes):
            return reviewed("oilVent", "Device", **changes)

        def generator(**changes):
            return reviewed("poweredEquipment", "Listed", **changes)

        def stationary(**changes):
            return reviewed("stationaryGenerator", "Electrical", **changes)

        missing = height()
        missing["combustionAirReview"]["recordRef"] = " "
        cases = [
            (height(), MET),
            (height(openingZUm=-999, verticalErrorUm=1), MET),
            (height(openingZUm=-1001, verticalErrorUm=1), REVIEW),
            (height(openingZUm=-1002, verticalErrorUm=1), FAIL),
            (height(elevationSource="R322.3.2", verticalErrorUm=1), REVIEW),
            (height(elevationSource="R322.1.6"), MISSING),
            (height(requiredElevationVerified=False), MISSING),
            (height(floodHazard=False), OUT),
            (height(datumZUm=None), MISSING),
            (dict(height(), edition="2026 ORSC"), REVIEW),
            (missing, MISSING),
            (vent(uncertainRooms=1, enclosedThroughout=True), REVIEW),
            (vent(intersectedRooms=0), OUT),
            (vent(enclosedThroughout=False), FAIL),
            (vent(ventSystem=False), OUT),
            (vent(otherException=True), REVIEW),
            (oil(residentialFurnace=None), MISSING),
            (oil(residentialFurnace=False), REVIEW),
            (oil(oilFired=False), OUT),
            (oil(otherException=True, devicePresent=False), REVIEW),
            (oil(devicePresent=False), FAIL),
            (
                reviewed("oilVent", "Cutoff", stopsBurner=True, devicePresent=False),
                REVIEW,
            ),
            (reviewed("oilVent", "Reset"), MISSING),
            (generator(permanent=False), OUT),
            (generator(drive="electric", equipmentListed=True), MISSING),
            (generator(drive="turbine", equipmentListed=True), MET),
            (generator(equipmentListed=False), FAIL),
            (stationary(), MISSING),
            (stationary(electricalVerified=False), FAIL),
            (stationary(electricalVerified=True), MET),
            (stationary(otherException=True, electricalVerified=True), REVIEW),
            (stationary(stationaryEngineGenerator=False), OUT),
            (stationary(drive="turbine", electricalVerified=True), REVIEW),
            (stationary(drive=None, electricalVerified=True), MISSING),
        ]
        for action in ("buildingReport", "buildingNotice"):
            rows = query({"action": action, "facts": [f for f, _ in cases]})["findings"]
            self.assertEqual([r["status"] for r in rows], [s for _, s in cases])
            self.assertNotIn("PRIVATE", json.dumps(rows))
            for row in rows:
                if row["status"] == FAIL:
                    self.assertTrue(row["why"] and row["nextStep"])
                if action == "buildingNotice":
                    self.assertTrue(
                        {
                            "elevationMarginUm",
                            "verticalErrorUm",
                            "intersectedRooms",
                            "uncertainRooms",
                        }.isdisjoint(row)
                    )
            if action == "buildingReport":
                self.assertEqual(rows[3]["elevationMarginUm"], -2)
                self.assertIn("0.003 mm", rows[3]["change"])


@unittest.skipUnless(importlib.util.find_spec("ifcopenshell"), "optional IFC")
class VentModels(unittest.TestCase):
    def read(self, stem, patch=None, change=None):
        path = FIXTURES / (stem + ".ifc")
        manifest = json.loads(path.with_suffix(".json").read_text())
        (key,) = [name for name in manifest if name.endswith("Reviews")]
        if patch:
            next(iter(manifest[key].values())).update(patch)
        with tempfile.TemporaryDirectory() as folder:
            if change:
                data = path.read_text()
                self.assertIn(change[0], data)
                path = Path(folder) / path.name
                path.write_text(data.replace(*change, 1))
                manifest["sha256"] = hashlib.sha256(path.read_bytes()).hexdigest()
            facts = extract(path, manifest)[0]
        # Unitary equipment also generates a separate service clearance request.
        return [f for f in facts if f["rule"].startswith(key[:-7])]

    def test_models(self):
        facts = []
        for name in (
            "combustion-air",
            "vent-enclosure",
            "oil-vent",
            "powered-equipment",
        ):
            facts.extend(self.read(name))
        self.assertEqual(len(facts), 36)
        self.assertTrue(all(f["coverageConfirmed"] for f in facts))
        rows = query({"action": "buildingReport", "facts": facts})["findings"]
        self.assertNotIn("PRIVATE", json.dumps(rows))
        self.assertNotIn("0000000000000000000029", json.dumps(rows))
        expected = {
            "combustionAirElevation": [MET, FAIL, REVIEW],
            "ventEnclosureEnclosed": [MET, MET, FAIL, OUT, REVIEW],
            "ventEnclosureContact": [MET, FAIL, REVIEW, OUT, REVIEW],
            "ventEnclosureDamage": [MET, FAIL, REVIEW, OUT, REVIEW],
            "oilVentDevice": [MET, MET, FAIL],
            "oilVentCutoff": [MET, FAIL, REVIEW],
            "oilVentReset": [MET, FAIL, REVIEW],
            "oilVentInstallation": [MET, FAIL, REVIEW],
            "poweredEquipmentListed": [MET, FAIL],
            "poweredEquipmentLabeled": [MET, FAIL],
            "poweredEquipmentInstallation": [MET, FAIL],
        }
        for key, states in expected.items():
            self.assertEqual(
                [r["status"] for r in rows if r["rule"] == key], states, key
            )

    def test_stationary_survey(self):
        facts = self.read("stationary-generator")
        self.assertEqual(len(facts), 12)
        rows = query({"action": "buildingReport", "facts": facts})["findings"]
        self.assertNotIn("PRIVATE", json.dumps(rows))
        for suffix in ("Location", "Listing", "Instructions", "Electrical"):
            matches = [r for r in rows if r["rule"] == "stationaryGenerator" + suffix]
            self.assertEqual([r["status"] for r in matches], [MET, FAIL, REVIEW])
            self.assertTrue(matches[1]["why"] and matches[1]["nextStep"])

    def test_invalid_evidence(self):
        invalid = []
        for stem, patch, change in [
            ("combustion-air", {"openingZUm": 999999}, None),
            ("vent-enclosure", {"spaces": []}, None),
            ("powered-equipment", {"drive": "internalCombustion"}, None),
            ("powered-equipment", {"engine": None}, None),
            ("stationary-generator", {"electricalVerified": True}, None),
            ("stationary-generator", {"engine": None}, None),
            (
                "stationary-generator",
                None,
                ("OregonStationaryGenerator", "OregonPoweredEquipment"),
            ),
            ("oil-vent", {"device": None}, None),
            ("oil-vent", {"device": "0000000000000000000067"}, None),
            ("oil-vent", {"manualReset": True}, None),
            ("oil-vent", None, ("BlockedVentSwitch", "OtherSwitch")),
            ("oil-vent", None, ("PRIVATE-OIL-0", "PRIVATE-OIL-1")),
        ]:
            facts = self.read(stem, patch, change)
            self.assertFalse(facts[0]["coverageConfirmed"], (stem, patch, change))
            self.assertTrue(facts[-1]["coverageConfirmed"])
            invalid.append(facts[0])
        rows = query({"action": "buildingReport", "facts": invalid})["findings"]
        self.assertTrue(all(r["status"] not in (MET, FAIL) for r in rows))
