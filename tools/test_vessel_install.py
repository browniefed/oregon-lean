"""Direct and IFC regression cases for 2024 OBPVSC vesselInstall."""

import importlib.util
import json
import unittest
from pathlib import Path

from building_ifc import extract, review
from law import query

MODEL = Path(__file__).parent / "fixtures/building/vessel-install.ifc"
MET, FAIL = "conditionMet", "conditionFailed"
MISSING, REVIEW, OUT = "missingEvidence", "requiresReview", "inapplicable"


def fact(kind, **changes):
    return {
        "rule": "vesselInstall" + kind,
        "edition": "2024 OBPVSC",
        "subject": "PRIVATE-SPACE",
        "unit": "determination",
        "evidenceRef": "PRIVATE-SURVEY",
        "coverageConfirmed": True,
        "scopeConfirmed": True,
        "exceptionsCleared": True,
        "vesselInstallReview": {
            "recordConfirmed": True,
            "recordRef": "PRIVATE-RECORD",
            "inventoryConfirmed": True,
            "pressureVessel": True,
            "appealOrAlternate": False,
            **changes,
        },
    }


class VesselInstall(unittest.TestCase):
    def compare(self, cases):
        for action in ("buildingReport", "buildingNotice"):
            result = query({"action": action, "facts": [f for f, _ in cases]})
            self.assertEqual(
                [row["status"] for row in result["findings"]], [v for _, v in cases]
            )
            self.assertNotIn("PRIVATE", json.dumps(result))

    @unittest.skipUnless(
        importlib.util.find_spec("ifcopenshell"), "optional IFC dependency"
    )
    def test_fixture(self):
        packet = json.loads(MODEL.with_suffix(".json").read_text())
        for mode in ("qualitative", "findings_only"):
            result = review(MODEL, packet, **{mode: True})
            self.assertEqual(
                [r["status"] for r in result["findings"]], list(self.expected)
            )
            self.assertNotIn("PRIVATE", json.dumps(result))
        for row in packet["vesselInstallReviews"].values():
            del row["connectionsConfirmed"]
        facts, _ = extract(MODEL, packet)
        self.assertTrue(facts)
        self.compare([(f, MISSING) for f in facts])

    expected = (MET,) * 6 + (FAIL,) * 6

    def test_work_trigger_and_inspection(self):
        def plate(**more):
            return fact(
                "Plates",
                **dict(
                    {
                        "installationWork": False,
                        "insulationAdded": True,
                        "reliefPresent": True,
                        "nameplateAvailable": True,
                        "reliefPlatesAvailable": True,
                    },
                    **more
                )
            )

        self.compare(
            [
                (plate(), MET),
                (plate(insulationAdded=False), OUT),
                (plate(installationWork=None), MET),
                (plate(insulationAdded=None), MISSING),
                (plate(installationWork=True, insulationAdded=None), MET),
                (plate(reliefPresent=False), REVIEW),
                (plate(reliefPresent=None), MISSING),
                (plate(pressureVessel=False), OUT),
                (plate(appealOrAlternate=True), REVIEW),
                (plate(nameplateAvailable=False), FAIL),
                (plate(reliefPlatesAvailable=False), FAIL),
                (plate(reliefPlatesAvailable=None), MISSING),
                (plate(inventoryConfirmed=False), MISSING),
                (
                    fact(
                        "Clearance",
                        operationClearance=True,
                        maintenanceClearance=True,
                        internalInspectionClearance=True,
                    ),
                    MISSING,
                ),
                (
                    fact(
                        "Clearance",
                        operationClearance=True,
                        maintenanceClearance=True,
                        internalInspectionClearance=True,
                        externalInspectionClearance=False,
                    ),
                    FAIL,
                ),
            ]
        )

    def test_nozzle_review(self):
        cases = []
        for kind, fields in [
            ("Weights", ["pipeWeightConsidered", "contentsWeightConsidered"]),
            (
                "Expansion",
                [
                    "pressureExpansionConsidered",
                    "temperatureExpansionConsidered",
                    "windConsidered",
                    "seismicConsidered",
                ],
            ),
            ("Vibration", ["vibrationConsidered"]),
            ("Installation", ["obpvscInstallationConforms"]),
        ]:
            good = dict.fromkeys(fields, True)
            cases.append((fact(kind, **good), MISSING))
            cases.append((fact(kind, nozzlePipingPresent=False), OUT))
            cases.append((fact(kind, nozzlePipingPresent=True, **good), MET))
            for field in fields:
                for v, status in ((False, FAIL), (None, MISSING)):
                    cases.append(
                        (
                            fact(kind, nozzlePipingPresent=True, **{**good, field: v}),
                            status,
                        )
                    )
        self.compare(cases)


@unittest.skipUnless(
    importlib.util.find_spec("ifcopenshell"), "optional IFC dependency"
)
class VesselPorts(unittest.TestCase):
    def setUp(self):
        import ifcopenshell

        self.model = ifcopenshell.open(str(MODEL))
        self.tank = self.model[22]
        self.entry = json.loads(MODEL.with_suffix(".json").read_text())[
            "vesselInstallReviews"
        ][self.tank.GlobalId]
        self.trace = {}

    def read(self, **overrides):
        from vessel_install_ifc import vessel_install

        return vessel_install(self.tank, dict(self.entry, **overrides), self.trace)

    def test_every_plate(self):
        self.assertTrue(self.read()["reliefPlatesAvailable"])
        self.model[38].NominalValue.wrappedValue = False
        self.assertFalse(self.read()["reliefPlatesAvailable"])
        self.assertFalse(
            self.trace["connections"][self.model[37].GlobalId]["plateAvailable"]
        )
        self.model.remove(self.model[32])
        self.assertIsNone(self.read()["reliefPlatesAvailable"])
        self.model.remove(self.model[48])
        self.assertIsNone(self.read()["nameplateAvailable"])

    def test_ignore_no_unlisted_nozzle(self):
        refs = dict(self.entry["nozzles"])
        refs.pop(self.model[36].GlobalId)
        with self.assertRaises(ValueError):
            self.read(nozzles=refs)
        refs[self.model[36].GlobalId] = self.model[29].GlobalId
        with self.assertRaises(ValueError):
            self.read(nozzles=refs)
        with self.assertRaises(ValueError):
            self.read(reliefPlatesAvailable=True)
        with self.assertRaises(ValueError):
            self.read(connectionsConfirmed=1)

    def test_unsafe_classification(self):
        for n, field, bad in [
            (22, "PredefinedType", "STORAGE"),
            (29, "PredefinedType", "ISOLATING"),
            (25, "SystemType", "DOMESTICCOLDWATER"),
            (25, "FlowDirection", "SOURCE"),
            (35, "RealizingElement", self.model[29]),
            (28, "GlobalId", self.model[23].GlobalId),
            (38, "NominalValue", self.model.createIfcLabel("yes")),
            (39, "HasProperties", (self.model[30],)),
            (34, "RelatingObject", self.model[24]),
        ]:
            with self.subTest(n=n, field=field):
                obj = self.model[n]
                old = getattr(obj, field)
                setattr(obj, field, bad)
                with self.assertRaises(ValueError):
                    self.read()
                setattr(obj, field, old)

    def test_dangling_connection(self):
        self.model.remove(self.model[43])
        with self.assertRaises(ValueError):
            self.read()
