"""Direct and IFC regression cases for 2024 OBPVSC inspectionCycle."""

import importlib.util
import json
import unittest
from pathlib import Path

from building_ifc import extract, review
from law import query

MODEL = Path(__file__).parent / "fixtures/building/inspection-cycle.ifc"
MET, FAIL = "conditionMet", "conditionFailed"
MISSING, REVIEW, OUT = "missingEvidence", "requiresReview", "inapplicable"


def fact(kind, **changes):
    return {
        "rule": "inspectionCycle" + kind,
        "edition": "2024 OBPVSC",
        "subject": "PRIVATE-SPACE",
        "unit": "determination",
        "evidenceRef": "PRIVATE-SURVEY",
        "coverageConfirmed": True,
        "scopeConfirmed": True,
        "exceptionsCleared": True,
        "inspectionCycleReview": {
            "recordConfirmed": True,
            "recordRef": "PRIVATE-RECORD",
            "inventoryConfirmed": True,
            "classificationConfirmed": True,
            "anniversaryBasisConfirmed": True,
            "periodicRequired": True,
            "serviceInterrupted": False,
            "internalAnchorConfirmed": True,
            "externalAnchorConfirmed": True,
            "equipmentKind": "steamBoiler",
            "specialPermission": False,
            "additionalOrders": False,
            "internalExtension": False,
            "power": True,
            "lowSteam": False,
            "hotWaterHeatingOrSupply": False,
            "castIron": False,
            "externalUnderPressure": True,
            "externalNormalOperation": True,
            "internalAccessible": True,
            "internalPairAccepted": True,
            "externalPairAccepted": True,
            "externalPrevious": "2020-04-15",
            "internalPrevious": "2020-04-15",
            "internalNext": "2021-04-15",
            "externalNext": "2021-04-15",
            **changes,
        },
    }


class InspectionCycle(unittest.TestCase):
    def compare(self, cases):
        for action in ("buildingReport", "buildingNotice"):
            result = query({"action": action, "facts": [f for f, _ in cases]})
            self.assertEqual(
                [row["status"] for row in result["findings"]], [v for _, v in cases]
            )
            self.assertNotIn("PRIVATE", json.dumps(result))
            self.assertNotIn("-04-15", json.dumps(result))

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
            self.assertNotIn("-04-15", json.dumps(result))
        for row in packet["inspectionCycleReviews"].values():
            del row["inspectionsConfirmed"]
        facts, _ = extract(MODEL, packet)
        self.assertTrue(facts)
        self.compare([(f, MISSING) for f in facts])

    expected = tuple(
        (outcome if rule == equipment else OUT)
        for i, equipment in enumerate(
            (
                "Power",
                "Cast",
                "Steam",
                "Water",
                "Ammonia",
                "Air",
                "Beverage",
                "Exposed",
                "Residual",
                "Hazard",
                "Assembly",
            )
        )
        for outcome in (MET, FAIL)
        for rule in (
            ("Power", "Power", "Cast", "Steam", "Steam", "Water", "Water")
            if i < 4
            else (
                "Ammonia",
                "Air",
                "Air",
                "Beverage",
                "Beverage",
                "Exposed",
                "Exposed",
                "Residual",
                "Hazard",
                "Hazard",
                "Assembly",
                "Assembly",
            )
        )
    )

    def test_periodic_basis(self):
        cases = []
        for side in ("Internal", "External"):
            key = side.lower() + "AnchorConfirmed"
            for setting, result in (
                ({"periodicRequired": None}, MISSING),
                ({"periodicRequired": False}, OUT),
                ({"serviceInterrupted": None}, MISSING),
                ({"serviceInterrupted": True}, REVIEW),
                ({key: None}, MISSING),
                ({key: False}, REVIEW),
            ):
                cases.append((fact("Power" + side, **setting), result))
        cases.append((fact("PowerExternal", internalAnchorConfirmed=False), MET))
        cases.append((fact("PowerInternal", externalAnchorConfirmed=False), MET))
        self.compare(cases)

    @unittest.skipUnless(
        importlib.util.find_spec("ifcopenshell"), "optional IFC dependency"
    )
    def test_unmatched_determinations(self):
        packet = json.loads(MODEL.with_suffix(".json").read_text())
        subjects = {
            k: v
            for k, v in packet["inspectionCycleReviews"].items()
            if "determinationRef" in v
        }
        self.assertEqual(len(subjects), 2)
        packet["inspectionCycleReviews"] = subjects
        first, second = subjects.values()
        first["determinationRef"] = second.pop("determinationRef")
        facts, _ = extract(MODEL, packet)
        self.assertEqual(len(facts), 24)
        self.compare([(f, MISSING) for f in facts])

    def test_anniversary(self):
        cases = []
        for name, kind, attr, inside, outside in [
            ("Power", "steamBoiler", "power", 1, 1),
            ("Cast", "waterBoiler", "castIron", 0, 2),
            ("Steam", "steamBoiler", "lowSteam", 2, 2),
            ("Water", "waterBoiler", "hotWaterHeatingOrSupply", 6, 2),
        ]:
            for side, years in [("Internal", inside), ("External", outside)]:
                if not years:
                    continue
                for day, result in [(14, MET), (15, MET), (16, FAIL)]:
                    change = {
                        "equipmentKind": kind,
                        "power": False,
                        attr: True,
                        side.lower() + "Next": f"{2020+years}-04-{day}",
                    }
                    cases.append((fact(name + side, **change), result))
        self.compare(cases)

    def test_scope(self):
        cases = []
        for key in (
            "recordConfirmed",
            "inventoryConfirmed",
            "recordRef",
            "equipmentKind",
            "classificationConfirmed",
            "anniversaryBasisConfirmed",
            "specialPermission",
            "additionalOrders",
            "power",
            "castIron",
            "lowSteam",
            "hotWaterHeatingOrSupply",
            "internalAccessible",
            "internalExtension",
            "internalPairAccepted",
            "internalPrevious",
            "internalNext",
        ):
            cases.append((fact("PowerInternal", **{key: None}), MISSING))
        for key in (
            "externalPrevious",
            "externalNext",
            "externalNormalOperation",
            "externalUnderPressure",
            "externalPairAccepted",
        ):
            cases.append((fact("PowerExternal", **{key: None}), MISSING))
        for key in (
            "additionalOrders",
            "specialPermission",
            "castIron",
            "lowSteam",
            "internalExtension",
        ):
            cases.append((fact("PowerInternal", **{key: True}), REVIEW))
        cases.extend(
            [
                (fact("PowerInternal", internalAccessible=False), OUT),
                (fact("PowerExternal", internalExtension=True), MET),
                (fact("PowerExternal", externalUnderPressure=False), REVIEW),
                (fact("PowerExternal", externalNormalOperation=False), REVIEW),
                (fact("PowerInternal", externalUnderPressure=False), MET),
                (
                    fact("WaterExternal", power=False, hotWaterHeatingOrSupply=True),
                    REVIEW,
                ),
                (
                    fact(
                        "PowerInternal",
                        internalPrevious="2020-02-29",
                        internalNext="2021-02-28",
                    ),
                    REVIEW,
                ),
                (
                    fact(
                        "PowerInternal",
                        internalPrevious="2020-02-29",
                        internalNext="2021-03-01",
                    ),
                    REVIEW,
                ),
                (
                    fact(
                        "PowerInternal",
                        internalPrevious="2020-02-29",
                        internalNext="2021-03-02",
                    ),
                    FAIL,
                ),
                (fact("PowerInternal", internalNext="2021-02-29"), MISSING),
                (fact("PowerInternal", internalNext="2019-02-01"), MISSING),
            ]
        )
        self.compare(cases)

    def test_vessels(self):
        def vessel(rule="AirInternal", **changes):
            return fact(
                rule,
                **dict(
                    {
                        "equipmentKind": "vessel",
                        "beverageServiceTank": False,
                        "portableBeverageTank": False,
                        "power": None,
                        "unfired": True,
                        "publicAssembly": False,
                        "fixedAirOnly": True,
                        "beverageCo2OrHydropneumatic": False,
                        "fertilizerAmmonia": False,
                        "internalCorrosion": False,
                        "erosion": False,
                        "seriousShortExposureRisk": False,
                        "volumeMilliFt3": {"value": 20000, "error": 0},
                        "operatingMilliPsig": {"value": 200000, "error": 0},
                        "internalWaiver": False,
                        "internalNext": "2026-04-15",
                        "externalNext": "2026-04-15",
                    },
                    **changes,
                ),
            )

        cases = [
            (vessel(), MET),
            (vessel(internalWaiver=True), REVIEW),
            (vessel(internalWaiver=None), MISSING),
            (vessel("AirExternal", internalWaiver=True), MET),
            (vessel(seriousShortExposureRisk=True), REVIEW),
            (vessel(publicAssembly=True), OUT),
            (vessel("AssemblyInternal", publicAssembly=True), FAIL),
            (vessel("ExposedExternal", internalCorrosion=True), OUT),
            (
                vessel("ExposedExternal", internalCorrosion=True, fixedAirOnly=False),
                FAIL,
            ),
            (vessel("ResidualExternal", fixedAirOnly=False, erosion=True), REVIEW),
            (vessel("ResidualExternal", fixedAirOnly=False, unfired=False), REVIEW),
            (
                vessel(
                    "ResidualExternal",
                    fixedAirOnly=False,
                    seriousShortExposureRisk=None,
                ),
                MISSING,
            ),
            (
                vessel(
                    "HazardExternal",
                    fixedAirOnly=False,
                    publicAssembly=True,
                    seriousShortExposureRisk=True,
                ),
                REVIEW,
            ),
            (
                vessel(
                    "ResidualExternal", fixedAirOnly=False, externalNext="2024-04-15"
                ),
                MET,
            ),
            (
                vessel(
                    "ResidualExternal", fixedAirOnly=False, externalNext="2024-04-16"
                ),
                FAIL,
            ),
            (
                vessel(
                    "AmmoniaExternal",
                    fixedAirOnly=False,
                    fertilizerAmmonia=True,
                    externalNext="2023-04-15",
                ),
                MET,
            ),
            (
                vessel(
                    "AmmoniaExternal",
                    fixedAirOnly=False,
                    fertilizerAmmonia=True,
                    externalNext="2023-04-16",
                ),
                FAIL,
            ),
        ]
        for key in ("beverageServiceTank", "portableBeverageTank"):
            cases.append((vessel(**{key: None}), MISSING))
            cases.append((vessel(**{key: True}), REVIEW))
            cases.append((vessel(periodicRequired=False, **{key: True}), OUT))
        for rule in ("BeverageExternal", "BeverageInternal", "ResidualExternal"):
            for ref in (None, " ", "PRIVATE-RECORD", " PRIVATE-RECORD "):
                cases.append(
                    (
                        vessel(
                            rule,
                            fixedAirOnly=False,
                            beverageCo2OrHydropneumatic=True,
                            determinationRef=ref,
                        ),
                        REVIEW,
                    )
                )
            for key in ("beverageServiceTank", "portableBeverageTank"):
                cases.append(
                    (
                        vessel(
                            rule,
                            fixedAirOnly=False,
                            beverageCo2OrHydropneumatic=True,
                            determinationRef="PRIVATE-AUTHORITY",
                            **{key: True},
                        ),
                        REVIEW,
                    )
                )
        for beverage, limit in [(False, 200000), (True, 300000)]:
            for key, cap in [("operatingMilliPsig", limit), ("volumeMilliFt3", 20000)]:
                for v, err, result in [
                    (cap, 0, MET),
                    (cap - 1, 1, MET),
                    (cap, 1, REVIEW),
                    (cap + 1, 0, OUT),
                    (0, 0, MISSING),
                ]:
                    options = {
                        "fixedAirOnly": not beverage,
                        "beverageCo2OrHydropneumatic": beverage,
                        "determinationRef": "PRIVATE-DECISION" if beverage else None,
                        "operatingMilliPsig": {"value": limit, "error": 0},
                    }
                    options[key] = {"value": v, "error": err}
                    cases.append(
                        (
                            vessel(
                                "BeverageInternal" if beverage else "AirInternal",
                                **options,
                            ),
                            result,
                        )
                    )
        self.compare(cases)
