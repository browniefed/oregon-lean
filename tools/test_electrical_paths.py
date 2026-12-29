"""OESC amendment dates, exception boundaries and reviewed IFC feeds."""

import hashlib
import importlib.util
import json
import tempfile
import unittest
from pathlib import Path

from building_ifc import extract
from building_inventory import inventory
from law import query

FIXTURES = Path(__file__).parent / "fixtures/building"
MET, FAIL, OUT = "conditionMet", "conditionFailed", "inapplicable"
MISSING, REVIEW = "missingEvidence", "requiresReview"


def fact(prefix, suffix, **record):
    return dict(
        rule=prefix + suffix,
        subject="PRIVATE-SUBJECT",
        evidenceRef="PRIVATE-DESIGN",
        edition="2026 OESC",
        unit="determination",
        measured=1,
        coverageConfirmed=True,
        scopeConfirmed=True,
        exceptionsCleared=True,
        **{
            prefix
            + "Review": dict(
                recordRef="PRIVATE-SHEET",
                inventoryConfirmed=True,
                recordConfirmed=True,
                **record
            )
        }
    )


def split(**changes):
    fields = {
        "zonalDuctless": True,
        "exceptionClaimed": True,
        "designConfirmed": True,
        "powerFromOutdoor": True,
        "controlFromOutdoor": True,
        "lockable": True,
        "atOutdoor": True,
        "outdoorComplianceVerified": True,
    }
    return fact("ductlessDisconnect", "Eligibility", **{**fields, **changes})


def dual(suffix="DualRating", **changes):
    main = {
        "kind": "breaker",
        "ratingMilliA": {"value": 100000, "error": 0},
        "poles": 3,
    }
    fields = {
        "applicableDate": "2026-10-01",
        "applicableDateConfirmed": True,
        "panelboard": True,
        "route": "dual",
        "supplySideProtection": True,
        "mains": [main, main],
        "serviceEquipment": True,
        "branches": [main] * 12,
        "mainLocation": "inside",
        "panelRatingMilliA": {"value": 200000, "error": 0},
    }
    return fact("panelProtection", suffix, **{**fields, **changes})


class Paths(unittest.TestCase):
    def compare(self, cases):
        for action in ("buildingReport", "buildingNotice"):
            rows = query({"action": action, "facts": [f for f, _ in cases]})["findings"]
            self.assertEqual([row["status"] for row in rows], [s for _, s in cases])
            self.assertNotIn("PRIVATE", json.dumps(rows))
            self.assertNotIn("2026-10-01", json.dumps(rows))

    def test_exceptions(self):
        cases = [
            (split(), MET),
            (split(exceptionClaimed=False), OUT),
            (split(zonalDuctless=False), OUT),
            (split(outdoorComplianceVerified=False), REVIEW),
        ]
        for key in split()["ductlessDisconnectReview"]:
            f = split()
            del f["ductlessDisconnectReview"][key]
            cases.append((f, MISSING))
        for key in ("atOutdoor", "lockable", "powerFromOutdoor", "controlFromOutdoor"):
            cases.append((split(**{key: False}), FAIL))
        cases.extend(
            [
                (dual(), MET),
                (dual(applicableDate="2026-09-30"), OUT),
                (dual(applicableDate="2028-09-30"), MET),
                (dual(applicableDate="2028-10-01"), OUT),
                (dual(applicableDate="2027-02-29"), MISSING),
                (dual(applicableDateConfirmed=False), MISSING),
                (dual(panelRatingMilliA={"value": 199999, "error": 0}), FAIL),
                (dual(panelRatingMilliA={"value": 199999, "error": 1}), REVIEW),
                (dual("DeviceCount"), MET),
                (dual("DeviceCount", branches=None), MISSING),
                (dual("DeviceCount", mainLocation=None), MISSING),
                (
                    dual(
                        "DeviceCount",
                        branches=dual()["panelProtectionReview"]["branches"]
                        + [
                            {
                                "kind": "breaker",
                                "ratingMilliA": {"value": 15000, "error": 0},
                                "poles": 1,
                            }
                        ],
                    ),
                    FAIL,
                ),
            ]
        )
        self.compare(cases)

    def test_products(self):
        def rated(x, error=0):
            return {"value": x, "error": error}

        def outlet(check="Wet", **changes):
            record = {
                "applicableDate": "2027-09-30",
                "applicableDateConfirmed": True,
                "nonlocking": True,
                "occupancy": "museum",
                "publicAccess": False,
                "commonArea": True,
                "occupancyApproved": True,
                "commonAreaScopeConfirmed": True,
                "tamperExceptionsCleared": True,
                "certifiedTamperResistant": True,
                "weatherScope": "wet",
                "certifiedWeatherResistant": True,
                "ratedVolts": rated(125),
                "ratedAmps": rated(20),
            }
            return fact("outletProduct", check, **{**record, **changes})

        def pump(check="Appliance", **changes):
            record = {
                "pump": "sewage",
                "connection": "receptacle",
                "exceptionClaimed": True,
                "classAProtected": False,
                "phase": "three",
                "singleReceptacle": True,
                "labelVerified": True,
                "milliVoltsToGround": rated(150000),
                "milliAmps": rated(60000),
            }
            return fact("pumpProtection", check, **{**record, **changes})

        self.compare(
            [
                (outlet(), MET),
                (outlet("Identification"), MISSING),
                (outlet(applicableDate="2027-10-01"), OUT),
                (outlet(applicableDate="2026-09-30"), OUT),
                (outlet(applicableDate="2027-02-29"), MISSING),
                (outlet(applicableDateConfirmed=False), MISSING),
                (outlet(ratedVolts=rated(250)), OUT),
                (outlet(nonlocking=False), OUT),
                (outlet(ratedVolts=rated(125, 1)), REVIEW),
                (outlet(ratedAmps=rated(16)), OUT),
                (
                    outlet(
                        "Tamper", ratedVolts=rated(250), applicableDate="2027-10-01"
                    ),
                    MET,
                ),
                (outlet("Tamper", commonArea=False), OUT),
                (outlet("Tamper", occupancyApproved=None), MISSING),
                (outlet("Tamper", occupancyApproved=False), REVIEW),
                (outlet("Tamper", commonAreaScopeConfirmed=False), REVIEW),
                (outlet("Tamper", publicAccess=True, commonAreaScopeConfirmed=None), MET),
                (outlet("Tamper", publicAccess=None), MISSING),
                (outlet("Tamper", tamperExceptionsCleared=False), REVIEW),
                (pump(), REVIEW),
                (pump(exceptionClaimed=False), FAIL),
                (pump(classAProtected=True), MET),
                (pump("Receptacle"), MET),
                (pump("Receptacle", singleReceptacle=False), FAIL),
                (pump("Receptacle", connection="hardwired"), FAIL),
                (pump("Receptacle", labelVerified=None), MISSING),
                (pump(milliAmps=rated(60001)), OUT),
                (pump(milliVoltsToGround=rated(150001)), OUT),
                (pump(milliVoltsToGround=rated(150000, 1)), REVIEW),
                (pump(milliAmps=rated(60000, 1)), REVIEW),
                (pump(phase="two"), MISSING),
            ]
        )

    def test_locators(self):
        for provision, count in (
            ("440.14", 5),
            ("408.36", 8),
            ("406.26", 1),
            ("422.5(A)", 2),
            ("406.9(A)", 1),
            ("406.9(B)", 2),
        ):
            data = inventory({"discipline": "electrical", "prefix": provision})
            (row,) = data["locators"]
            self.assertEqual(row["page"], 13 if provision.startswith("406.9") else 14)
            self.assertEqual(len(row["rules"]), count)


@unittest.skipUnless(
    importlib.util.find_spec("ifcopenshell"), "optional IFC environment"
)
class Models(unittest.TestCase):
    def read(self, slug, change=None, mutate=None):
        path = FIXTURES / (slug + ".ifc")
        manifest = json.loads(path.with_suffix(".json").read_text())
        if mutate:
            mutate(manifest)
        with tempfile.TemporaryDirectory() as tmp:
            if change:
                data = path.read_text()
                self.assertIn(change[0], data)
                path = Path(tmp) / path.name
                path.write_text(data.replace(*change, 1))
                manifest["sha256"] = hashlib.sha256(path.read_bytes()).hexdigest()
            facts, _ = extract(path, manifest)
        return [
            f
            for f in facts
            if f["rule"].startswith(
                (
                    "panelProtection",
                    "ductlessDisconnect",
                    "outletProduct",
                    "pumpProtection",
                )
            )
        ]

    def test_complete(self):
        facts = self.read("ductless-disconnect") + self.read("panel-protection")
        self.assertEqual(len(facts), 90)
        rows = query({"action": "buildingReport", "facts": facts})["findings"]
        self.assertNotIn("PRIVATE", json.dumps(rows))
        self.assertEqual([r["status"] for r in rows[:10]], [MET] * 5 + [FAIL] * 5)
        self.assertEqual(
            {r["containedOCPDs"] for r in rows if "containedOCPDs" in r}, {42, 43}
        )
        for rule in {f["rule"] for f in facts}:
            self.assertTrue(
                {MET, FAIL} <= {r["status"] for r in rows if r["rule"] == rule}, rule
            )

    def test_incomplete(self):
        facts = []
        link = next(
            line
            for line in (FIXTURES / "ductless-disconnect.ifc").read_text().splitlines()
            if "IFCRELCONNECTSPORTS" in line and "#31,#32" in line
        )
        for change in [
            (link, ""),
            (".SOURCE.,.CABLE.,.CONTROL.", ".SINK.,.CABLE.,.CONTROL."),
            ("'Lockable'", "'ControlFromOutdoor'"),
            (".SWITCHDISCONNECTOR.", ".CONTACTOR."),
            ("#26,#28,#31", "#26,#28,#31,#32"),
        ]:
            facts += self.read("ductless-disconnect", change)[:5]
        for field in ("outdoor", "wiringConfirmed", "disconnect"):
            facts += self.read(
                "ductless-disconnect",
                mutate=lambda m, field=field: next(
                    iter(m["ductlessDisconnectReviews"].values())
                ).pop(field),
            )[:5]
        facts += self.read(
            "panel-protection",
            mutate=lambda m: next(iter(m["panelProtectionReviews"].values()))[
                "mains"
            ].clear(),
        )[:8]
        self.assertTrue(all(f["coverageConfirmed"] is False for f in facts))
        rows = query({"action": "buildingReport", "facts": facts})["findings"]
        self.assertEqual({r["status"] for r in rows}, {MISSING})

    def test_room_and_pump(self):
        facts = self.read("outlet-product") + self.read("pump-protection")
        self.assertEqual(len(facts), 32)
        rows = query({"action": "buildingReport", "facts": facts})["findings"]
        self.assertNotIn("PRIVATE", json.dumps(rows))
        self.assertEqual(
            [r["status"] for r in rows[-8:]],
            [MET, OUT, FAIL, OUT, REVIEW, MET, REVIEW, FAIL],
        )
        for rule in {f["rule"] for f in facts}:
            self.assertTrue(
                {MET, FAIL} <= {r["status"] for r in rows if r["rule"] == rule}, rule
            )
        for slug, group, field, n in [
            ("outlet-product", "outletProductReviews", "space", 4),
            ("pump-protection", "pumpProtectionReviews", "feed", 2),
        ]:

            def mismatch(m, name=group, key=field):
                first, second, *_ = m[name].values()
                first[key] = second[key]

            changed = self.read(slug, mutate=mismatch)
            self.assertEqual(
                [f["coverageConfirmed"] for f in changed[: n + 1]], [False] * n + [True]
            )
