"""Claim-specific ORS 480.525 boundaries with public exports."""

import hashlib
import importlib.util
import json
import tempfile
import unittest
from pathlib import Path

from building_ifc import extract
from law import query

MODEL = Path(__file__).parent / "fixtures/building/vessel.ifc"


def reading(value, error=0):
    return {"value": value, "error": error}


MET, FAIL, MISSING, REVIEW, OUT = (
    "conditionMet",
    "conditionFailed",
    "missingEvidence",
    "requiresReview",
    "inapplicable",
)


class Exemptions(unittest.TestCase):
    def test_limits(self):
        facts, expected = [], []

        def check(rule, equipment, status, **data):
            record = {
                "recordRef": "PRIVATE-RATING",
                "recordConfirmed": True,
                "inventoryConfirmed": True,
                "claimConfirmed": True,
                "equipment": equipment,
                **data,
            }
            facts.append(
                {
                    "subject": "PRIVATE-VESSEL",
                    "evidenceRef": "PRIVATE-REPORT",
                    "coverageConfirmed": True,
                    "scopeConfirmed": True,
                    "exceptionsCleared": True,
                    "edition": "2025 ORS",
                    "unit": "determination",
                    "measured": 1,
                    "rule": "vessel" + rule,
                    "vesselReview": record,
                }
            )
            expected.append(status)

        low = {
            "operatingMilliPsig": reading(14999),
            "reliefSetMilliPsig": reading(15000),
            "workingLimitMilliPsig": reading(15000),
            "reliefDevice": True,
            "singleDevice": True,
        }
        for data, status in [
            ({}, MET),
            ({"operatingMilliPsig": reading(15000)}, FAIL),
            ({"operatingMilliPsig": reading(14999, 1)}, REVIEW),
            ({"workingLimitMilliPsig": reading(14999)}, FAIL),
            ({"workingLimitMilliPsig": reading(15000, 1)}, REVIEW),
            ({"reliefSetMilliPsig": reading(15001)}, FAIL),
            (
                {
                    "operatingMilliPsig": reading(5000),
                    "reliefSetMilliPsig": reading(50000),
                    "workingLimitMilliPsig": reading(100000),
                },
                FAIL,
            ),
            ({"reliefSetMilliPsig": None}, MISSING),
            ({"reliefDevice": False}, FAIL),
            ({"reliefValve": False}, MET),
            ({"reliefDevice": False, "reliefValve": True}, REVIEW),
            ({"publicAssembly": True, "boardAction": True}, REVIEW),
            ({"singleDevice": False}, REVIEW),
            ({"claimConfirmed": None}, MISSING),
            ({"claimConfirmed": False}, OUT),
        ]:
            check("LowPressure", "pressureVessel", status, **{**low, **data})
        heater = {
            "potableDesign": True,
            "waterOnly": True,
            "reliefApproved": True,
            "capacityMilliGal": reading(120000),
            "maxTempMilliF": reading(210000),
            "maxPressureMilliPsig": reading(150000),
            "inputBtuH": reading(200000),
        }
        check("Storage", "domesticHeater", MET, **heater)
        check("Storage", "domesticHeater", REVIEW, reliefDevice=False, **heater)
        for key in (
            "capacityMilliGal",
            "maxTempMilliF",
            "maxPressureMilliPsig",
            "inputBtuH",
        ):
            check(
                "Storage",
                "domesticHeater",
                FAIL,
                **{**heater, key: reading(heater[key]["value"] + 1)},
            )
            check("Storage", "domesticHeater", MISSING, **{**heater, key: None})
        check("Storage", "PRIVATE-CLASS", REVIEW, **heater)
        check("Instantaneous", "domesticHeater", FAIL, onDemand=True, noStorage=False)
        check("Instantaneous", "domesticHeater", MISSING, onDemand=True)
        small = {
            "volumeMilliFt3": reading(1501),
            "operatingMilliPsig": reading(150000),
            "maximumSettingMilliPsig": reading(150000),
            "reliefValve": True,
            "asmeApproved": True,
        }
        check("Small", "pressureVessel", MET, **small)
        check(
            "Assembly",
            "pressureVessel",
            FAIL,
            publicAssembly=True,
            boardAction=False,
            **small,
        )
        assembly = {
            **small,
            "volumeMilliFt3": reading(1500),
            "publicAssembly": True,
            "boardAction": False,
        }
        for rule in ("Small", "Assembly"):
            for change, status in [
                ({}, MET),
                ({"boardAction": True}, REVIEW),
                ({"reliefDevice": True, "reliefValve": None}, MISSING),
                ({"reliefDevice": True, "reliefValve": False}, FAIL),
                ({"reliefDevice": False}, REVIEW),
            ]:
                check(rule, "pressureVessel", status, **{**assembly, **change})
        check(
            "Assembly", "pressureVessel", MISSING, **{**assembly, "boardAction": None}
        )
        for volume, error, small_status, large_status in (
            (4999, 1, MET, FAIL),
            (5000, 0, MET, FAIL),
            (5000, 1, REVIEW, REVIEW),
            (5001, 0, FAIL, MET),
            (0, 0, REVIEW, REVIEW),
        ):
            for rule, expected_status in (
                ("BeverageSmall", small_status),
                ("BeverageLarge", large_status),
            ):
                check(
                    rule,
                    "pressureVessel",
                    expected_status,
                    beverageServiceTank=True,
                    portableBeverageTank=False,
                    productVolumeMilliFt3=reading(volume, error),
                )
        for rule in ("BeverageSmall", "BeverageLarge"):
            check(
                rule,
                "pressureVessel",
                MISSING,
                beverageServiceTank=True,
                portableBeverageTank=False,
                volumeMilliFt3=reading(5001),
            )
            check(rule, "pressureVessel", FAIL, beverageServiceTank=False)
        check(
            "BeverageLarge",
            "pressureVessel",
            FAIL,
            beverageServiceTank=True,
            portableBeverageTank=True,
            productVolumeMilliFt3=reading(5001),
        )
        check(
            "BeverageLarge",
            "pressureVessel",
            MISSING,
            beverageServiceTank=True,
            productVolumeMilliFt3=reading(5001),
        )
        check("BeveragePortable", "pressureVessel", MET, portableBeverageTank=True)
        check("BeveragePortable", "pressureVessel", FAIL, portableBeverageTank=False)
        check("BeveragePortable", "pressureVessel", MISSING, beverageServiceTank=True)
        check(
            "BeveragePortable",
            "pressureVessel",
            REVIEW,
            portableBeverageTank=True,
            boardAction=True,
        )
        farm = {"farm": True, "solelyAgricultural": True}
        check("FarmTank", "airTank", MET, **farm)
        check(
            "FarmBoiler",
            "boiler",
            MET,
            greenhouse=False,
            operatingMilliPsig=reading(15000),
            **farm,
        )
        check("FarmBoiler", "boiler", FAIL, greenhouse=True, **farm)
        for action in ("buildingNotice", "buildingReport"):
            rows = query({"action": action, "facts": facts})["findings"]
            self.assertNotIn("PRIVATE", json.dumps(rows))
            self.assertEqual([r["status"] for r in rows], expected)
            self.assertIn("480.525", rows[0]["citation"])

    def test_authority(self):
        result = query(
            {
                "action": "buildingInventory",
                "discipline": "boiler",
                "prefix": "ORS 480.525",
            }
        )
        self.assertEqual(len(result["locators"]), 10)
        for row in result["locators"]:
            self.assertEqual(row["scope"], "partial")
            self.assertIn("ors480.html", result["sources"][row["source"]])


@unittest.skipUnless(
    importlib.util.find_spec("ifcopenshell"), "optional IFC dependency"
)
class VesselRecords(unittest.TestCase):
    def setUp(self):
        self.manifest = json.loads(MODEL.with_suffix(".json").read_text())

    def modified(self, replacements):
        lines = MODEL.read_text().splitlines(keepends=True)
        for number, changes in replacements.items():
            index = next(
                i for i, line in enumerate(lines) if line.startswith(f"#{number}=")
            )
            for old, new in changes:
                self.assertIn(old, lines[index])
                lines[index] = lines[index].replace(old, new)
        with tempfile.TemporaryDirectory() as directory:
            path = Path(directory) / MODEL.name
            path.write_text("".join(lines))
            digest = hashlib.sha256(path.read_bytes()).hexdigest()
            return extract(path, {**self.manifest, "sha256": digest})

    def test_claims(self):
        facts, _ = extract(MODEL, self.manifest)
        rows = query({"action": "buildingReport", "facts": facts})["findings"]
        self.assertEqual([r["status"] for r in rows], [MET] * 7 + [FAIL] * 7)
        self.assertNotIn("PRIVATE", json.dumps(rows))

    def test_overlapping_claims(self):
        for changes, status in [
            ({53: [(".F.", ".T.")]}, REVIEW),
            ({51: [("ReliefValve", "ReliefDevice")]}, MISSING),
        ]:
            facts, _ = self.modified(changes)
            claims = [f for f in facts if f["subject"] == f"{47:022}"]
            rows = query({"action": "buildingReport", "facts": claims})["findings"]
            self.assertEqual([r["status"] for r in rows], [status, status])

    def test_storage_classification(self):
        storage = [(".NOTDEFINED.", ".STORAGE.")]
        facts, trace = self.modified(
            {
                22: storage,
                39: [("IFCBOILER", "IFCTANK"), (".WATER.", ".STORAGE.")],
                47: storage,
                82: storage,
            }
        )
        for number in (39, 47, 82):
            self.assertIn("problem", trace["vesselReviews"][f"{number:022}"])
        rows = query({"action": "buildingReport", "facts": facts})["findings"]
        self.assertEqual(
            [r["status"] for r in rows],
            [MET, MISSING, MISSING, MISSING, MET, MET, MISSING] + [FAIL] * 7,
        )

    def test_beverage_tanks(self):
        path = MODEL.with_name("beverage-tank.ifc")
        manifest = json.loads(path.with_suffix(".json").read_text())
        facts, _ = extract(path, manifest)
        for action in ("buildingReport", "buildingNotice"):
            rows = query({"action": action, "facts": facts})["findings"]
            self.assertNotIn("PRIVATE", json.dumps(rows))
            self.assertEqual(
                [row["status"] for row in rows],
                [
                    MET,
                    FAIL,
                    FAIL,
                    FAIL,
                    MET,
                    FAIL,
                    FAIL,
                    FAIL,
                    MET,
                ],
            )
            self.assertIn("installation", rows[4]["outsideCheck"].lower())
            self.assertTrue(all("480.525(4)" in row["citation"] for row in rows))
        self.assertEqual(
            facts[0]["vesselReview"]["productVolumeMilliFt3"], reading(5000)
        )
        self.assertEqual(facts[0]["vesselReview"]["volumeMilliFt3"], reading(8000))

    def test_contradictory_claim_and_inspection(self):
        path = MODEL.with_name("inspection-cycle.ifc")
        manifest = json.loads(path.with_suffix(".json").read_text())
        subject = next(
            guid
            for guid, entry in manifest["inspectionCycleReviews"].items()
            if "determinationRef" in entry
        )
        manifest["inspectionCycleReviews"] = {
            subject: manifest["inspectionCycleReviews"][subject]
        }
        manifest["vesselReviews"] = {
            subject: {
                **self.manifest["vesselReviews"][f"{47:022}"],
                "recordRef": "PRIVATE-OTHER",
                "checks": ["vesselBeveragePortable"],
            }
        }
        extra = f"""#2001=IFCPROPERTYSINGLEVALUE('PortableBeverageTank',$,IFCBOOLEAN(.T.),$);
#2002=IFCPROPERTYSINGLEVALUE('RecordRef',$,IFCIDENTIFIER('PRIVATE-OTHER'),$);
#2003=IFCPROPERTYSINGLEVALUE('ClaimConfirmed',$,IFCBOOLEAN(.T.),$);
#2004=IFCPROPERTYSINGLEVALUE('Equipment',$,IFCLABEL('pressureVessel'),$);
#2005=IFCPROPERTYSET('0000000000000000002005',$,'OregonVessel',$,(#2001,#2002,#2003,#2004));
#2006=IFCRELDEFINESBYPROPERTIES('0000000000000000002006',$,$,$,(#{int(subject)}),#2005);
"""
        with tempfile.TemporaryDirectory() as directory:
            changed = Path(directory) / path.name
            changed.write_text(
                path.read_text().replace("ENDSEC;\nEND-ISO", extra + "ENDSEC;\nEND-ISO")
            )
            manifest["sha256"] = hashlib.sha256(changed.read_bytes()).hexdigest()
            facts, trace = extract(changed, manifest)
        for key in ("inspectionCycleReviews", "vesselReviews"):
            self.assertIn("reconcile beverage", trace[key][subject]["problem"])
        rows = query({"action": "buildingReport", "facts": facts})["findings"]
        self.assertEqual([r["status"] for r in rows], [MISSING] * 13)
