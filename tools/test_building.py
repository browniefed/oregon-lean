"""Public JSON checks run without IFC. Install requirements-ifc.txt for the adapter tests."""

import csv
import hashlib
import importlib.util
import json
import tempfile
import unittest
from pathlib import Path

import opsc_locators
from building_ifc import extract, rectangle_union, review
from building_report import ADVICE, ISSUE, notices_only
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
            ("applianceWidth", "2025 OMSC", "um", 762000),
            ("cleanoutHeight", "2026 OPSC", "um", 457200),
            ("fireRoadHeight", "2025 OFC", "um", 4114800),
            ("panelLighting", "2026 OESC", "milli-fc", 10000),
            ("highVoltageLighting", "2026 OESC", "milli-fc", 10000),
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
                        "pdxLongTerm": False,
                        "evidenceRef": "fixture",
                        "unit": unit,
                        "edition": edition,
                        "scopeConfirmed": True,
                        "exceptionsCleared": True,
                        "coverageConfirmed": True,
                        "unitBasis": "US",
                        "systemVolts": 208,
                        "currentKind": "AC",
                        "energizedService": True,
                        "voltsToGround": 150,
                        "probeUm": 5000000,
                        "measured": limit + sign * delta,
                        "uncertainty": error,
                    }
                )
                expected.append(result)
        self.assertEqual(statuses(cases), expected)

    def test_energy_locator_pages(self):
        entries = query(
            {"action": "buildingInventory", "discipline": "energy", "prefix": "E"}
        )["locators"]
        energy = {x["identifier"]: x for x in entries if x["source"] == "BCD 25oeesc"}
        self.assertEqual(len(energy), 55)
        self.assertEqual({x["page"] for x in energy.values()}, set(range(1, 6)))
        self.assertEqual(len({x["sha256"] for x in energy.values()}), 1)
        for key, page in (
            ("E103.3.2", 1),
            ("E103.3.2.1", 2),
            ("E301.1.2", 3),
            ("E301.5(a)", 4),
            ("E301.5(b)", 5),
        ):
            self.assertEqual(energy[key]["page"], page)
        for key, count in (("E301.5(a)", 6), ("E301.5(b)", 2)):
            self.assertEqual(energy[key]["scope"], "partial")
            self.assertEqual(len(energy[key]["rules"]), count)
        for key in (
            "E104.2",
            "E301.1.1",
            "E301.1.2",
            "E301.2(a)",
            "E301.2(b)",
            "E301.6(a)",
            "E301.6(c)",
            "E301.6(d)",
            "E301.7(a)",
            "E301.7(c)",
        ):
            self.assertEqual(energy[key]["scope"], "partial")
            self.assertTrue(energy[key]["gap"])
            self.assertEqual(
                len(energy[key]["rules"]), 2 if key in ("E301.2(a)", "E301.7(c)") else 1
            )
        for key in ("E101.1", "E104.2.1", "E201.2"):
            self.assertEqual(energy[key]["scope"], "source-locator")
            self.assertEqual(energy[key].get("rules", []), [])

    def test_data_center_intervals(self):
        from fractions import Fraction
        from itertools import product

        cases, expected = [], []
        # Enumerate every integer reading in small intervals independently of
        # Lean's two endpoint comparisons. Probe both sides of each trigger.
        for basis, unit, threshold in [("US", 304800**2, 20), ("SI", 10**12, 215)]:
            for watts, delta, ew, ea in product(
                [99999, 100000, 100001, 125000], [-1, 0, 1], range(3), range(3)
            ):
                area = watts * unit // threshold + delta
                possible = {
                    w > 100000 and Fraction(w * unit, a) > threshold
                    for w in range(watts - ew, watts + ew + 1)
                    for a in range(area - ea, area + ea + 1)
                }
                expected.append(
                    REVIEW
                    if len(possible) > 1
                    else MET if True in possible else "inapplicable"
                )
                cases.append(
                    {
                        "rule": "dedicatedPower",
                        "subject": "S",
                        "unit": "determination",
                        "edition": "2025 OEESC",
                        "scopeConfirmed": True,
                        "coverageConfirmed": True,
                        "exceptionsCleared": True,
                        "evidenceRef": "R",
                        "energySystemReview": {
                            "recordRef": "test",
                            "recordConfirmed": True,
                            "inventoryConfirmed": True,
                            "basisConfirmed": True,
                            "densityBasis": basis,
                            "otherLoads": False,
                            "rooms": [
                                {
                                    "loadW": {"value": watts, "error": ew},
                                    "areaUm2": {"value": area, "error": ea},
                                }
                            ],
                        },
                    }
                )
        self.assertEqual(statuses(cases), expected)

    def test_refrigerant(self):
        cases, expected = [], []
        shared = {
            "recordRef": "PRIVATE",
            "recordConfirmed": True,
            "inventoryConfirmed": True,
            "assembliesConfirmed": True,
            "crossings": {"definite": 2, "possible": 2},
        }

        def check(rule, state, **fields):
            cases.append(
                {
                    "rule": rule,
                    "subject": "PRIVATE",
                    "edition": "2025 OMSC",
                    "evidenceRef": "PRIVATE",
                    "unit": "determination",
                    "coverageConfirmed": True,
                    "scopeConfirmed": True,
                    "exceptionsCleared": True,
                    "measured": 1,
                    "uncertainty": 0,
                    "refrigerantReview": dict(shared, **fields),
                }
            )
            expected.append(state)

        for lo, hi, status in [
            (0, 1, "inapplicable"),
            (1, 2, REVIEW),
            (2, 2, MET),
            (2, 3, MET),
            (3, 2, MISSING),
        ]:
            check(
                "shaftWater",
                status,
                route="water",
                waterRefrigerant=True,
                crossings={"definite": lo, "possible": hi},
            )
        check(
            "shaftWater",
            MISSING,
            route="water",
            waterRefrigerant=True,
            assembliesConfirmed=False,
        )
        check(
            "shaftWater", MISSING, route="water", waterRefrigerant=True, recordRef=" "
        )
        check("shaftWater", FAIL, route="water", waterRefrigerant=False)
        check("shaftWater", "inapplicable", route="rated")
        check("shaftRated", FAIL, route="rated", enclosed=False)
        check("shaftRated", MISSING, route="rated", enclosed=True)
        check("shaftRated", MET, route="rated", enclosed=True, ratingVerified=True)
        check("shaftExterior", MET, route="exterior", exterior=True, outdoorVent=True)
        check("shaftExterior", FAIL, route="exterior", exterior=False, outdoorVent=True)
        check("shaftCharge", FAIL, route="charge", directSystem=False)

        def point(v, e=0):
            return {"value": v, "error": e}

        basis = {"selected": True, "volumeUm3": point(100, 1)}

        def charge(status, **changes):
            fields = {
                "route": "charge",
                "directSystem": True,
                "spaceInventoryConfirmed": True,
                "limitConfirmed": True,
                "chargeMg": point(98, 1),
                "limitMg": point(100, 1),
                "spaces": [basis],
            }
            fields.update(changes)
            check("shaftCharge", status, **fields)

        charge(MET)
        charge(REVIEW, chargeMg=point(102, 1))
        charge(FAIL, chargeMg=point(103, 1))
        charge(MISSING, limitConfirmed=False)
        charge(MISSING, spaceInventoryConfirmed=False)
        charge(MISSING, spaces=[])
        charge(MISSING, spaces=[basis, basis])
        for volume, state in [(98, FAIL), (99, REVIEW), (101, MET)]:
            charge(
                state, spaces=[basis, {"selected": False, "volumeUm3": point(volume)}]
            )
        alt = {
            "route": "tested",
            "a2l": True,
            "methodConfirmed": True,
            "elected": True,
            "standardVerified": True,
            "pipeOnly": True,
            "continuous": True,
            "allJoints": True,
            "testVerified": True,
        }
        check("shaftTested", MET, **alt)
        for field in alt:
            if field != "route":
                check(
                    "shaftTested",
                    MISSING,
                    **{k: v for k, v in alt.items() if k != field},
                )
                state = (
                    REVIEW if field in ("methodConfirmed", "a2l", "elected") else FAIL
                )
                check("shaftTested", state, **dict(alt, **{field: False}))
        check("a2lStandard", "inapplicable", elected=False)
        check("a2lStandard", FAIL, **dict(alt, standardVerified=False))
        check("a2lStandard", MET, **dict(alt, crossings=None))
        self.assertEqual(statuses(cases), expected)
        rows = query(
            {
                "action": "buildingInventory",
                "discipline": "mechanical",
                "prefix": "1109.2.5",
            }
        )["locators"]
        self.assertEqual(
            {k for r in rows for k in r["rules"]},
            {"shaftRated", "shaftCharge", "shaftExterior", "shaftWater", "shaftTested"},
        )

    def test_residential_fan(self):
        cases, expected = [], []

        def point(flow, power, ef=0, ep=0, **changes):
            return {
                "procedure": "AMCA 210/ASHRAE 51",
                "listed": True,
                "outdoorTotal": True,
                "flowMilliCfm": {"value": flow, "error": ef},
                "powerMilliW": {"value": power, "error": ep},
                **changes,
            }

        def check(state, kind, points, rule="fanEfficacy26", **changes):
            cases.append(
                {
                    "rule": rule,
                    "unit": "determination",
                    "subject": "PRIVATE",
                    "edition": "2026 ORSC",
                    "evidenceRef": "PRIVATE",
                    "scopeConfirmed": True,
                    "exceptionsCleared": True,
                    "coverageConfirmed": True,
                    "residentialFanReview": {
                        "recordRef": "PRIVATE",
                        "recordConfirmed": True,
                        "inventoryConfirmed": True,
                        "prescriptive": True,
                        "service": "wholeHouse",
                        "kind": kind,
                        "points": points,
                        **changes,
                    },
                }
            )
            expected.append(state)

        for kind, flow, power in [
            ("inline", 114000, 30000),
            ("otherExhaust", 84000, 30000),
            ("otherExhaust", 91000, 26000),
            ("otherExhaust", 200000, 50000),
            ("balanced", 160000, 100000),
            ("hrv", 170000, 100000),
            ("erv", 170000, 100000),
        ]:
            method = "CSA C439" if kind in ("hrv", "erv") else "AMCA 210/ASHRAE 51"
            for change, error, state in [
                (0, 0, MET),
                (0, 1, REVIEW),
                (1, 0, FAIL),
                (-1, 1, MET),
            ]:
                check(
                    state,
                    kind,
                    [point(flow, power + change, ep=error, procedure=method)],
                )
        for flow, power in [(90000, 30000), (200000, 55000)]:
            check(MET, "otherExhaust", [point(flow - 1, power)])
            check(FAIL, "otherExhaust", [point(flow, power)])
            check(REVIEW, "otherExhaust", [point(flow, power, ef=1)])
        high, low = point(80000, 10000), point(80000, 40000)
        check(MET, "inline", [low, high])
        check(MISSING, "inline", [low, {}])
        check(REVIEW, "inline", [low, point(80000, 10000, procedure="other")])
        check(MISSING, "inline", [])
        check(MISSING, "inline", [point(80000, 0)])
        check(MISSING, "inline", [high], inventoryConfirmed=False)
        check(MISSING, "inline", [point(80000, 10000, listed=False)])
        check(MISSING, "balanced", [point(80000, 10000, outdoorTotal=False)])
        check(REVIEW, "hrv", [high])
        check(REVIEW, "other", [low])
        check(MISSING, "inline", None, "fanSupply26")
        check(FAIL, None, None, "fanSupply26", centralSupply=True)
        check(MET, None, None, "fanSupply26", centralSupply=False)
        check("inapplicable", None, None, "fanSupply26", service="bathroom")
        self.assertEqual(statuses(cases), expected)

    def test_climate(self):
        cases, expected = [], []
        outside = "inapplicable"

        def check(rule, state, **fields):
            cases.append(
                {
                    "rule": rule + "26",
                    "edition": "2026 ORSC",
                    "unit": "determination",
                    "subject": "PRIVATE",
                    "evidenceRef": "PRIVATE",
                    "scopeConfirmed": True,
                    "exceptionsCleared": True,
                    "coverageConfirmed": True,
                    "climateReview": {
                        "recordConfirmed": True,
                        "recordRef": "PRIVATE",
                        "inventoryConfirmed": True,
                        "prescriptive": True,
                        "mode": "both",
                        "thermostatCount": 1,
                        "humidistatCount": 1,
                        "addsMoisture": True,
                        **fields,
                    },
                }
            )
            expected.append(state)

        def limit(rule, key, value, direction, **extra):
            for delta, error, state in [
                (0, 0, MET),
                (0, 1, REVIEW),
                (1, 1, MET),
                (-1, 0, FAIL),
                (-1, 1, REVIEW),
            ]:
                check(
                    rule,
                    state,
                    **{key: {"value": value + direction * delta, "error": error}},
                    **extra,
                )
            check(rule, MISSING, **extra)

        for scale, mode, low, high in [
            ("F", "heat", 55, 75),
            ("C", "heat", 13, 24),
            ("F", "cool", 70, 85),
            ("C", "cool", 21, 29),
            ("F", "both", 55, 85),
            ("C", "both", 13, 29),
        ]:
            limit("temperatureLow", "minMilli", low * 1000, -1, scale=scale, mode=mode)
            limit("temperatureHigh", "maxMilli", high * 1000, 1, scale=scale, mode=mode)
        for scale, band in [("F", 5000), ("C", 2800)]:
            limit(
                "temperatureBand",
                "bandMilli",
                band,
                1,
                scale=scale,
                outputVerified=True,
            )
        limit("humidityUpper", "additionCutoff", 30000, -1, controlsAddition=True)
        limit("humidityLower", "removalCutoff", 60000, 1, controlsRemoval=True)
        check(
            "humidityLower",
            REVIEW,
            controlsRemoval=True,
            removalCutoff={"value": 100001, "error": 0},
        )
        check("humidityUpper", REVIEW, controlsAddition=True, addsMoisture=False)
        check("humidityLower", outside, controlsRemoval=False)
        check("humidistat", FAIL, additionCount=0)
        check("humidistat", MISSING, additionCount=2)
        check("thermostat", MISSING, inventoryConfirmed=False)
        check("thermostat", REVIEW, prescriptive=False)
        check(
            "temperatureLow",
            REVIEW,
            scale="F",
            minMilli={"value": 75000, "error": 0},
            maxMilli={"value": 55000, "error": 0},
        )
        check("temperatureSequence", MISSING)
        check(
            "temperatureBand", MISSING, scale="F", bandMilli={"value": 5000, "error": 0}
        )
        check("temperatureSequence", outside, mode="heat")
        check("temperatureReset", outside, mode="cool")
        check("temperatureSetback", REVIEW, setbackException=True)
        check("temperatureSetback", MISSING, setbackException=False, automatic=True)
        check("smartThermostat", outside, newConstruction=False)
        check("smartThermostat", REVIEW, newConstruction=True, smartException=True)
        for state, props in [
            (MET, {"occupancy": True}),
            (MET, {"approvedEquivalent": True}),
            (MET, {"geofence": True}),
            (MISSING, {"occupancy": False, "geofence": False}),
            (
                FAIL,
                {"occupancy": False, "geofence": False, "approvedEquivalent": False},
            ),
        ]:
            check(
                "smartThermostat",
                state,
                newConstruction=True,
                smartException=False,
                energyStarCriteria=True,
                **props,
            )
        self.assertEqual(statuses(cases), expected)

    def test_split(self):
        cases, expected = [], []

        def check(state, rule="splitException26", **changes):
            cases.append(
                {
                    "rule": rule,
                    "unit": "determination",
                    "subject": "PRIVATE",
                    "edition": "2026 ORSC",
                    "evidenceRef": "PRIVATE",
                    "scopeConfirmed": True,
                    "exceptionsCleared": True,
                    "coverageConfirmed": True,
                    "splitReview": {
                        "recordRef": "PRIVATE",
                        "recordConfirmed": True,
                        "inventoryConfirmed": True,
                        "prescriptive": True,
                        "newDwelling": True,
                        "splitCooling": True,
                        "pairConfirmed": True,
                        "coolingOptOut": True,
                        "basis": "US",
                        "dwellingConfirmed": True,
                        "dwellingMm2": {"value": 139354560, "error": 0},
                        "measures": 3,
                        "measuresVerified": True,
                        "envelopeVerified": True,
                        "ductsInside": True,
                        "equipmentInside": True,
                        "exteriorRoute": False,
                        **changes,
                    },
                }
            )
            expected.append(state)

        for basis, boundary in [("US", 139354560), ("SI", 139400000)]:
            for delta, error, state in [
                (0, 0, MET),
                (1, 0, FAIL),
                (0, 1, REVIEW),
                (1, 1, REVIEW),
                (-1, 1, MET),
            ]:
                check(
                    state,
                    basis=basis,
                    dwellingMm2={"value": boundary + delta, "error": error},
                )
            check(
                MET,
                basis=basis,
                dwellingMm2={"value": boundary + 1, "error": 0},
                measures=4,
            )
        for key in (
            "dwellingConfirmed",
            "measuresVerified",
            "inventoryConfirmed",
            "pairConfirmed",
        ):
            check(MISSING, **{key: False})
        for key in (
            "envelopeVerified",
            "ductsInside",
            "equipmentInside",
            "exteriorRoute",
        ):
            check(FAIL, **{key: key == "exteriorRoute"})
            check(MISSING, **{key: None})
        check(REVIEW, prescriptive=False)
        check("inapplicable", newDwelling=False)
        check("inapplicable", splitCooling=False)
        check("inapplicable", coolingOptOut=False)
        check(MISSING, "splitFirstStage26", coolingOptOut=None, firstStage=True)
        check(REVIEW, "splitFirstStage26", firstStage=True)
        check(MISSING, "splitBackup26", coolingOptOut=False, designSource=True)
        check(
            FAIL,
            "splitBackup26",
            coolingOptOut=False,
            designSource=False,
            respondsToShortfall=True,
        )
        check(MISSING, "splitOperation26", coolingOptOut=False, heating=True)
        check(
            FAIL, "splitOperation26", coolingOptOut=False, heating=True, cooling=False
        )
        self.assertEqual(statuses(cases), expected)

    def test_pipe_insulation(self):
        cases, expected = [], []
        outside = "inapplicable"

        def point(n, error=0):
            return {"value": n, "error": error}

        def check(rule, state, **changes):
            cases.append(
                {
                    "rule": rule + "26",
                    "unit": "determination",
                    "subject": "PRIVATE",
                    "edition": "2026 ORSC",
                    "evidenceRef": "PRIVATE",
                    "scopeConfirmed": True,
                    "exceptionsCleared": True,
                    "coverageConfirmed": True,
                    "pipeInsulationReview": {
                        "recordRef": "PRIVATE",
                        "recordConfirmed": True,
                        "inventoryConfirmed": True,
                        "prescriptive": True,
                        "uniformConfirmed": True,
                        "service": (
                            "mechanical" if rule == "mechanicalPipeR" else "domestic"
                        ),
                        "milliR": point(3000),
                        "connection": "outlet",
                        "connectionVerified": True,
                        **changes,
                    },
                }
            )
            expected.append(state)

        for basis, low, high, distance in [
            ("US", 55000, 105000, 2438400),
            ("SI", 13000, 40500, 2438000),
        ]:
            for d, e, state in [
                (0, 0, outside),
                (1, 0, MET),
                (0, 1, REVIEW),
                (1, 1, REVIEW),
                (2, 1, MET),
                (-1, 1, outside),
            ]:
                check(
                    "mechanicalPipeR",
                    state,
                    basis=basis,
                    lowMilli=point(low - d, e),
                    highMilli=point(high),
                )
                check(
                    "mechanicalPipeR",
                    state,
                    basis=basis,
                    lowMilli=point(low),
                    highMilli=point(high + d, e),
                )
                check("heaterPipeR", state, basis=basis, startUm=point(distance - d, e))
            check(
                "mechanicalPipeR",
                REVIEW,
                basis=basis,
                lowMilli=point(high),
                highMilli=point(low),
            )
            check("mechanicalPipeR", MISSING, basis=basis, lowMilli=point(-1))
            check(
                "mechanicalPipeR",
                MET,
                basis=basis,
                lowMilli=point(-1),
                highMilli=point(0),
            )
        for n, e, state in [
            (3000, 0, MET),
            (2999, 0, FAIL),
            (3000, 1, REVIEW),
            (3001, 1, MET),
        ]:
            check("waterPipeR", state, recirculating=True, milliR=point(n, e))
            check("waterPipeR", state, outsideConditioned=True, milliR=point(n, e))
        check("waterPipeR", MISSING, outsideConditioned=False)
        check("waterPipeR", outside, outsideConditioned=False, recirculating=False)
        check("waterPipeR", MISSING, recirculating=True, uniformConfirmed=False)
        check(
            "heaterPipeR",
            MISSING,
            connectionVerified=False,
            startUm=point(0),
            basis="US",
        )
        check("pipeShield", MISSING, weatherExposed=True, damageProtected=True)
        check("pipeTape", MISSING, weatherExposed=True)
        check("pipeTape", outside, weatherExposed=False)
        check("pipeTape", FAIL, weatherExposed=True, adhesiveTape=True)
        self.assertEqual(statuses(cases), expected)

    def test_heat_measures(self):
        cases, expected = [], []

        def rating(value, error=0):
            return {"value": value, "error": error}

        def check(kind, state, yr="26", **fields):
            system = {
                "gas": "gasBoiler",
                "air": "airSource",
                "ground": "groundSource",
                "combustion": "airSource",
                "gasWater": "propaneWater",
                "pumpWater": "electricPumpWater",
            }[kind]
            cases.append(
                {
                    "rule": kind + "Measure" + yr,
                    "unit": "determination",
                    "subject": "PRIVATE",
                    "edition": "20" + yr + " ORSC",
                    "evidenceRef": "PRIVATE",
                    "scopeConfirmed": True,
                    "exceptionsCleared": True,
                    "coverageConfirmed": True,
                    "heatMeasureReview": {
                        "recordRef": "PRIVATE",
                        "recordConfirmed": True,
                        "inventoryConfirmed": True,
                        "prescriptive": True,
                        "selected": True,
                        "system": system,
                        **fields,
                    },
                }
            )
            expected.append(state)

        for yr in ("23", "26"):
            for delta, error, state in [
                (0, 0, MET),
                (-1, 0, FAIL),
                (-1, 1, REVIEW),
                (0, 1, REVIEW),
                (1, 1, MET),
            ]:
                check(
                    "gas",
                    state,
                    yr,
                    afue=rating((940 if yr == "23" else 950) + delta, error),
                )
                check(
                    "air",
                    state,
                    yr,
                    hspf2=rating(8500),
                    seer2=rating(15000 + delta, error),
                )
                check(
                    "ground",
                    state,
                    yr,
                    energyStar=False,
                    cop=rating(3500 + delta, error),
                )
                check("pumpWater", state, yr, uef=rating(3450 + delta, error))
                check(
                    "gasWater",
                    state,
                    yr,
                    uef=rating(800 + delta, error),
                    showerRecovery=True,
                    instantaneous=True,
                )
                check(
                    "gasWater",
                    state,
                    yr,
                    uef=rating(900 + delta, error),
                    showerRecovery=False,
                )
            check("gasWater", MET, yr, uef=rating(900))
            check(
                "gasWater",
                MET,
                yr,
                uef=rating(900, 1),
                showerRecovery=True,
                instantaneous=True,
            )
            check("gasWater", MISSING, yr, uef=rating(899))
            check("ground", MET, yr, energyStar=True)
            check("ground", MISSING, yr, cop=rating(3499))
            check("combustion", MISSING, yr, combustionInside=True, sealed=True)
            check("combustion", "inapplicable", yr, combustionInside=False)
            check("air", MISSING, yr, hspf2=rating(8500))
            check("gas", REVIEW, yr, afue=rating(95000))
            check("gas", MISSING, yr, afue=rating(950), inventoryConfirmed=False)
            check("gas", "inapplicable", yr, selected=False)
            check("gas", MISSING, yr, afue=rating(950), system="airSource")
        check("air", FAIL, "23", hspf=rating(10000), seer=rating(14000))
        check(
            "air",
            MET,
            "23",
            hspf=rating(10000),
            seer=rating(16000),
            hspf2=rating(8400),
            seer2=rating(14000),
        )
        check(
            "air",
            FAIL,
            "23",
            hspf=rating(9999),
            seer=rating(16000),
            hspf2=rating(8500),
            seer2=rating(14999),
        )
        check("air", REVIEW, "23", hspf=rating(10000), seer2=rating(15000))
        check("air", MISSING, hspf=rating(10000), seer=rating(16000))
        check("gasWater", MISSING, "23", uef=rating(800), showerRecovery=True)
        check("gasWater", MET, uef=rating(800), showerRecovery=True)
        self.assertEqual(statuses(cases), expected)
        locators = query(
            {
                "action": "buildingInventory",
                "discipline": "residential",
                "prefix": "N1101.1(2)",
            }
        )["locators"]
        self.assertEqual(
            {
                rule
                for row in locators
                for rule in row["rules"]
                if rule.endswith("Measure23")
            },
            {f["rule"] for f in cases if f["edition"] == "2023 ORSC"},
        )

    def test_home_light(self):
        cases, expected = [], []

        def point(n, e=0):
            return {"value": n, "error": e}

        def check(state, rule="homeInterior26", **changes):
            cases.append(
                {
                    "rule": rule,
                    "unit": "determination",
                    "subject": "PRIVATE",
                    "edition": "2026 ORSC",
                    "evidenceRef": "PRIVATE",
                    "scopeConfirmed": True,
                    "exceptionsCleared": True,
                    "coverageConfirmed": True,
                    "homeLightReview": {
                        "recordRef": "PRIVATE",
                        "recordConfirmed": True,
                        "inventoryConfirmed": True,
                        "prescriptive": True,
                        "permanent": True,
                        "exterior": False,
                        "room": "garage",
                        "integrated": False,
                        **changes,
                    },
                }
            )
            expected.append(state)

        led = {"kind": "LED"}

        def lamp(n, e=0):
            return {"kind": "other", "flux": point(n, e), "input": point(1000)}

        for change, error, state in [
            (0, 0, MET),
            (1, 1, MET),
            (0, 1, REVIEW),
            (-1, 0, FAIL),
            (-1, 1, REVIEW),
        ]:
            check(
                state,
                input=point(1000),
                flux=point(45000 + change, error),
                lamps=[lamp(64999)],
            )
            check(
                state,
                input=point(1000),
                flux=point(44999),
                lamps=[led, lamp(65000 + change, error)],
            )
            check(
                state,
                "homeVacancy26",
                automatic=True,
                dimmer=False,
                elapsedSeconds=point(1200 - change, error),
            )
        check(MET, integrated=True)
        check(
            MET,
            lamps=[
                led,
                {"kind": "COMPACTFLUORESCENT"},
                {"kind": "FLUORESCENT", "linearT8OrSmaller": True},
            ],
        )
        check(MISSING, lamps=[lamp(64999)])
        check(MISSING, lamps=[], input=point(1000), flux=point(44999))
        check(
            MISSING,
            lamps=[{"kind": "FLUORESCENT", "input": point(1000), "flux": point(1)}],
            input=point(1000),
            flux=point(1),
        )
        check(MISSING, lamps=[led], inventoryConfirmed=False)
        check("inapplicable", permanent=False)
        check("inapplicable", "homeExterior26", exterior=True, attached=False)
        check(REVIEW, "homeNotice26", finalInspection=False)
        check(MISSING, "homeNotice26", finalInspection=True)
        check(MET, "homeVacancy26", dimmer=True)
        check(MISSING, "homeVacancy26", dimmer=False, automatic=True)
        check("inapplicable", "homeManual26", room="other")
        check(REVIEW, "homeVacancy26", room="unknown")
        check(FAIL, "homeManual26", manualSwitch=False, dimmer=True)
        self.assertEqual(statuses(cases), expected)

    def test_rating_path(self):
        cases, expected = [], []

        def check(rule, state, **values):
            record = {
                "recordConfirmed": True,
                "recordRef": "PRIVATE",
                "inventoryConfirmed": True,
                "ratingPath": True,
                "climateZone": "4C",
                "indexMilli": {"value": 53000, "error": 0},
                "powerExcluded": True,
                "referenceVerified": True,
            }
            record.update(values)
            cases.append(
                {
                    "rule": rule,
                    "subject": "PRIVATE",
                    "edition": "2026 ORSC",
                    "unit": "determination",
                    "evidenceRef": "PRIVATE",
                    "scopeConfirmed": True,
                    "coverageConfirmed": True,
                    "exceptionsCleared": True,
                    "energyRatingReview": record,
                }
            )
            expected.append(state)

        check("eriScore26", MET)
        check("eriScore26", REVIEW, indexMilli={"value": 53000, "error": 1})
        check("eriScore26", FAIL, indexMilli={"value": 53002, "error": 1})
        check(
            "eriScore26", MET, climateZone="5B", indexMilli={"value": 53002, "error": 1}
        )
        check("eriScore26", REVIEW, powerExcluded=False)
        check("eriScore26", "inapplicable", ratingPath=False)
        check("eriScore26", MISSING, inventoryConfirmed=None)
        check("eriScore26", MISSING, recordRef=" ")
        check(
            "eriEnvelope26",
            REVIEW,
            proposedMilliUa={"value": 110, "error": 0},
            prescriptiveMilliUa={"value": 100, "error": 1},
            prescriptiveVerified=True,
            uaUnit="W/K",
        )
        check(
            "eriVerification26", MISSING, verifiedBy="agency", verificationComplete=True
        )
        check("eriSoftware26", FAIL, softwareApproved=False)
        check("eriPermit26", "inapplicable", reportStage="occupancy")
        check("eriOccupancy26", MISSING, reportStage="occupancy")
        self.assertEqual(statuses(cases), expected)

    def test_ducts26(self):
        cases, expected = [], []

        def point(value, error=0):
            return {"value": value, "error": error}

        def check(
            rule, state, basis="US", edition="2026 ORSC", new=True, count=2, **fields
        ):
            survey = {
                "dwellingConfirmed": True,
                "servedConfirmed": True,
                "protocol": "ASTM E1554",
                "stage": "rough",
                "totalMeasured": True,
                "supplyReturn": True,
                "outsideConfirmed": True,
                "blowerConfirmed": True,
            }
            survey["pressurePa" if basis == "SI" else "pressureMilliIn"] = (
                25 if basis == "SI" else 100
            )
            survey.update(fields)
            record = {
                "recordRef": "PRIVATE",
                "recordConfirmed": True,
                "inventoryConfirmed": True,
                "newWork": True,
                "outsideEnvelope": True,
                "service": "supplyReturn",
                "prescriptive": True,
                "singleRoute": True,
                "newBuilding": new,
                "route": "attic",
                "basis": basis,
                "survey": survey,
                "measuresVerified": True,
                "measures": count,
            }
            cases.append(
                {
                    "rule": "duct" + rule + "26",
                    "edition": edition,
                    "subject": "PRIVATE",
                    "unit": "determination",
                    "evidenceRef": "PRIVATE",
                    "coverageConfirmed": True,
                    "exceptionsCleared": True,
                    "scopeConfirmed": True,
                    "ductReview": record,
                }
            )
            expected.append(state)

        for basis, boundary, unit, area, flow in [
            ("US", 139354560, "outsideMilliCfm", 9290304, 3000),
            ("SI", 139400000, "outsideMlMin", 9290000, 85000),
        ]:
            for delta, err, state in [
                (0, 0, MET),
                (1, 0, FAIL),
                (0, 1, REVIEW),
                (1, 1, REVIEW),
                (-1, 1, MET),
            ]:
                check(
                    "Measures", state, basis, dwellingMm2=point(boundary + delta, err)
                )
                check(
                    "Leakage",
                    state,
                    basis,
                    servedMm2=point(area),
                    **{unit: point(flow + delta, err)},
                )
                check("Blower", state, basis, milliAch50=point(3250 + delta, err))
            check("Measures", MET, basis, dwellingMm2=point(boundary + 1), count=3)
            check(
                "Leakage",
                REVIEW,
                basis,
                servedMm2=point(area, 1),
                **{unit: point(flow)},
            )
            check(
                "Leakage",
                MISSING,
                basis,
                servedMm2=point(area),
                outsideMilliCfm=point(0),
                outsideMlMin=point(0),
            )
        check("Test", MET, protocol="ANSI/RESNET/ICC 380")
        check("Test", MISSING, stage="final")
        check("Test", FAIL, stage="final", entireSystem=False)
        check("Test", FAIL, totalMeasured=False)
        check("Test", REVIEW, pressureMilliIn=99)
        check("Test", MISSING, pressurePa=25)
        check("Test", REVIEW, protocol="unverified")
        check("Test", REVIEW, new=False)
        check("Test", MISSING, new=None)
        check("Test", REVIEW, edition="2023 ORSC")
        check("Report", MISSING, signed=True)
        check("Report", FAIL, signed=False, delivered=True)
        check("Cooling", MISSING)
        check("Cooling", FAIL, coolingOptOut=True)
        check(
            "Leakage",
            REVIEW,
            supplyReturn=False,
            outsideMilliCfm=point(0),
            servedMm2=point(100),
        )
        for key in (
            "servedConfirmed",
            "outsideConfirmed",
            "dwellingConfirmed",
            "totalMeasured",
            "supplyReturn",
            "protocol",
            "stage",
        ):
            check(
                "Leakage",
                MISSING,
                outsideMilliCfm=point(0),
                servedMm2=point(100),
                **{key: None},
            )
        check("Leakage", MISSING, outsideMilliCfm=point(0), servedMm2=point(0))
        check("Blower", MISSING, blowerConfirmed=False, milliAch50=point(100))
        self.assertEqual(statuses(cases), expected)
        rows = query(
            {
                "action": "buildingInventory",
                "discipline": "residential",
                "prefix": "N11",
            }
        )["locators"]
        rows = [r for r in rows if r["source"] == "ORSC 2026 Chapter 11"]
        self.assertEqual(len(rows), 301)
        self.assertEqual(sum(r["unresolved"] for r in rows), 4)
        self.assertEqual(
            {k for r in rows for k in r["rules"]},
            {
                r["rule"]
                for r in query(
                    {"action": "buildingInventory", "discipline": "residential"}
                )["checks"]
                if r["edition"] == "2026 ORSC"
                and r["source"].split("#")[0].endswith("26orsc-ch11.pdf")
            },
        )
        self.assertTrue(
            all(
                not r["rules"] or (r["marker"] == "heading" and r["scope"] == "partial")
                for r in rows
            )
        )

    def test_ducts(self):
        cases, expected = [], []
        base = {
            "recordRef": "PRIVATE",
            "recordConfirmed": True,
            "inventoryConfirmed": True,
            "prescriptive": True,
            "singleRoute": True,
            "newWork": True,
            "outsideEnvelope": True,
            "service": "return",
        }
        outside = "inapplicable"

        def check(rule, state, route="short", **fields):
            cases.append(
                {
                    "rule": rule,
                    "edition": "2023 ORSC",
                    "subject": "PRIVATE",
                    "unit": "determination",
                    "evidenceRef": "PRIVATE",
                    "coverageConfirmed": True,
                    "exceptionsCleared": True,
                    "scopeConfirmed": True,
                    "measured": 1,
                    "uncertainty": 0,
                    "ductReview": dict(base, route=route, **fields),
                }
            )
            expected.append(state)

        for rule, route, key, limit, maximum, extra in [
            ("ductWrap", "short", "ductMilliR", 8000, False, {}),
            ("ductWrap", "atticWrap", "ductMilliR", 27000, False, {}),
            ("ductOutsideLength", "short", "lengthUm", 3048000, True, {}),
            (
                "ductDepthMarkers",
                "attic",
                "markerGapUm",
                3048000,
                True,
                {"markersApproved": False},
            ),
            ("ductCover", "attic", "coverMilliR", 19000, False, {}),
            ("ductCrawlFloor", "vented", "floorMilliR", 30000, False, {}),
            ("ductSeamOverlap", "unvented", "seamUm", 304800, False, {"basis": "US"}),
            ("ductSeamOverlap", "unvented", "seamUm", 305000, False, {"basis": "SI"}),
        ]:
            direction = -1 if maximum else 1
            for delta, err, state in [
                (0, 0, MET),
                (0, 1, REVIEW),
                (1, 1, MET),
                (-1, 0, FAIL),
                (-1, 1, REVIEW),
            ]:
                check(
                    rule,
                    state,
                    route,
                    **extra,
                    **{key: {"value": limit + direction * delta, "error": err}},
                )
            check(rule, MISSING, route, **extra)
        for service in ("exhaust", "intake"):
            check("ductWrap", outside, service=service)
        check("ductWrap", REVIEW, service="unknown")
        check("ductWrap", outside, outsideEnvelope=False)
        check("ductWrap", REVIEW, newWork=False)
        check("ductWrap", REVIEW, prescriptive=False)
        check("ductWrap", REVIEW, singleRoute=False)
        check("ductWrap", MISSING, singleRoute=None)
        check(
            "ductOutsideLength",
            MET,
            service="supplyReturn",
            lengthUm={"value": 50, "error": 50},
        )
        check("ductOutsideLength", MISSING, lengthUm={"value": 0, "error": 0})
        check("ductWrap", REVIEW, "other")
        check("ductFill", outside, "unvented", gapsFilled=True)
        check("ductFill", MISSING, "vented", gapsFilled=True, inventoryConfirmed=False)
        check("ductDepthMarkers", outside, "attic", markersApproved=True)
        check(
            "ductDepthMarkers", MISSING, "attic", markerGapUm={"value": 100, "error": 0}
        )
        check("ductMeasures", MISSING, "vented", measures=2, newBuilding=True)
        check("ductMeasures", MISSING, "vented", measures=2, measuresVerified=True)
        check(
            "ductMeasures",
            REVIEW,
            "vented",
            measures=2,
            measuresVerified=True,
            newBuilding=False,
        )
        check(
            "ductMeasures",
            FAIL,
            "vented",
            measures=1,
            measuresVerified=True,
            newBuilding=True,
        )
        check(
            "ductMeasures",
            MET,
            "vented",
            measures=2,
            measuresVerified=True,
            newBuilding=True,
        )
        check("ductSeamSeal", FAIL, "unvented", allSealed=False, crawlVerified=True)
        check("ductSeamSeal", MISSING, "unvented", allSealed=True)
        for label, state in [
            ("I", FAIL),
            ("II", MET),
            ("III", MET),
            ("absent", FAIL),
            ("X", MISSING),
        ]:
            check("ductVapor", state, "ventedWrap", vaporClass=label)
        self.assertEqual(statuses(cases), expected)
        locators = query(
            {
                "action": "buildingInventory",
                "discipline": "residential",
                "prefix": "N1105.",
            }
        )["locators"]
        locators = [
            r
            for r in locators
            if r["source"] in ("BCD 23orsc-errata", "ORSC 2023 HVAC bulletin")
        ]
        self.assertEqual({r["page"] for r in locators}, {1, 4, 6, 7, 8})
        corrections = [r for r in locators if r["source"] == "BCD 23orsc-errata"]
        self.assertEqual(
            [r["identifier"] for r in corrections],
            ["N1105.3", "N1105.3.2", "N1105.3.3"],
        )
        self.assertTrue(
            all(r["page"] == 4 and len(r["sha256"]) == 64 for r in corrections)
        )
        self.assertEqual(
            {rule for r in locators for rule in r["rules"]},
            {case["rule"] for case in cases},
        )

    def test_lift_power(self):
        cases = []
        outside = "inapplicable"

        def check(kind, state, **changes):
            r = {
                "recordRef": "PRIVATE",
                "recordConfirmed": True,
                "receptacleConfirmed": True,
                "ratedVolts": 125,
                "ratedAmps": 15,
                "singlePhase": True,
                "location": "pit",
                "locationConfirmed": True,
                "sumpPump": False,
                "gfciType": True,
                "listed": True,
                "classA": True,
                "disconnectConfirmed": True,
                "remoteProvision": False,
                "sprinklerOpening": True,
                "sprinklersInstalled": True,
                "servesElevator": True,
                "fireAlarmConfirmed": True,
                "opensBeforeWater": True,
                "autoCloseProvision": False,
                "manualRestoreOnly": True,
                **changes,
            }
            cases.append(
                (
                    {
                        "rule": "liftPower" + kind,
                        "edition": "2026 OESC",
                        "unit": "determination",
                        "liftPowerReview": r,
                        "scopeConfirmed": True,
                        "coverageConfirmed": True,
                        "exceptionsCleared": True,
                        "subject": "PRIVATE",
                        "evidenceRef": "PRIVATE",
                    },
                    state,
                )
            )

        for kind in ("Gfci", "Remote", "Opening", "AutoClose", "Restore"):
            check(kind, MET)
            check(kind, MISSING, recordConfirmed=False)
        check("Gfci", FAIL, listed=False, ratedAmps=20)
        check("Gfci", outside, ratedAmps=30)
        check(
            "Gfci",
            outside,
            sumpPump=True,
            singleReceptacle=True,
            additionalToRequired=True,
            listed=False,
        )
        check("Gfci", MISSING, sumpPump=True, gfciType=False)
        check(
            "Gfci",
            FAIL,
            sumpPump=True,
            singleReceptacle=False,
            additionalToRequired=True,
            gfciType=False,
        )
        check("Gfci", REVIEW, location="car")
        check("Gfci", REVIEW, location="machineRoom")
        check("Gfci", MISSING, locationConfirmed=False)
        check("Remote", FAIL, remoteProvision=True)
        check("Opening", REVIEW, opensBeforeWater=False)
        check("Opening", REVIEW, fireAlarmConfirmed=False)
        check("Opening", outside, sprinklerOpening=False)
        check("Opening", MISSING, fireAlarmConfirmed=None)
        check("AutoClose", FAIL, autoCloseProvision=True)
        check("Restore", FAIL, manualRestoreOnly=False)
        report = query({"action": "buildingReport", "facts": [f for f, _ in cases]})
        self.assertNotIn("PRIVATE", json.dumps(report))
        self.assertEqual(
            [r["status"] for r in report["findings"]], [s for _, s in cases]
        )
        self.assertEqual(report["findings"][0]["ratedVolts"], 125)
        rows = query(
            {
                "action": "buildingInventory",
                "discipline": "electrical",
                "prefix": "620.",
            }
        )["locators"]
        self.assertEqual(
            {
                k
                for row in rows
                for k in row.get("rules", [])
                if k.startswith("liftPower")
            },
            {f["rule"] for f, _ in cases},
        )

    def test_lift_disconnect(self):
        cases = []

        def check(kind, state, **changes):
            record = {
                "recordRef": "PRIVATE",
                "recordConfirmed": True,
                "basis": "US",
                "disconnectConfirmed": True,
                "machineRoom": True,
                "controlArea": False,
                "multiCar": True,
                "firstDisconnect": True,
                "openSideConfirmed": True,
                "nearestEdgeConfirmed": True,
                "lift": "platformLift",
                "residential": False,
                "occupancyConfirmed": True,
                "doorSwingsInward": True,
                "clearanceRelief": False,
                "workingSpaceConfirmed": True,
            }
            record.update(changes)
            cases.append(
                (
                    {
                        "rule": "liftDisconnect" + kind,
                        "edition": "2026 OESC",
                        "scopeConfirmed": True,
                        "exceptionsCleared": True,
                        "coverageConfirmed": True,
                        "subject": "PRIVATE",
                        "evidenceRef": "PRIVATE",
                        "unit": "determination",
                        "liftDisconnectReview": record,
                    },
                    state,
                )
            )

        def point(n, error=0):
            return {"value": n, "error": error}

        for basis, door, controller in [
            ("US", 609600, 1828800),
            ("SI", 610000, 1830000),
        ]:
            check("Door", MET, basis=basis, doorGapUm=point(door))
            check("Door", FAIL, basis=basis, doorGapUm=point(door + 1))
            check("Door", REVIEW, basis=basis, doorGapUm=point(door, 1))
            for span, at, above in [
                ("nearest", REVIEW, FAIL),
                ("farthest", MET, REVIEW),
            ]:
                for delta, expected in [(0, at), (1, above)]:
                    check(
                        "Controller",
                        expected,
                        basis=basis,
                        controllerGapUm=point(controller + delta),
                        controllerSpan=span,
                    )
        check("Door", MISSING, openSideConfirmed=False, doorGapUm=point(1))
        check("Door", "inapplicable", firstDisconnect=False)
        check("Group", REVIEW, controlArea=True, groupAdjacent=True)
        check("Control", REVIEW, controlArea=True, inControlArea=True)
        check("Sight", REVIEW, residential=True, sightOfLift=True)
        check("Sight", MISSING, sightOfLift=False)
        check("Runway", REVIEW, lift="stairwayChairlift")
        check("Swing", REVIEW, clearanceRelief=True)
        for ok, state in [(True, MET), (False, FAIL)]:
            check("Swing", state, arcEncroaches=not ok)
            check(
                "Control", state, machineRoom=False, controlArea=True, inControlArea=ok
            )
            check("Group", state, groupAdjacent=ok)
            check("Sight", state, sightOfLift=ok, sightOfController=False)
            check("Runway", state, inRunwayEnclosure=not ok)
        report = query({"action": "buildingReport", "facts": [f for f, _ in cases]})
        self.assertNotIn("PRIVATE", json.dumps(report))
        self.assertEqual(
            [r["status"] for r in report["findings"]], [s for _, s in cases]
        )
        self.assertEqual(report["findings"][0]["comparison"]["maximum"], 609600)
        rows = query(
            {
                "action": "buildingInventory",
                "discipline": "electrical",
                "prefix": "620.",
            }
        )["locators"]
        self.assertEqual(
            {
                k
                for row in rows
                for k in row.get("rules", [])
                if k.startswith("liftDisconnect")
            },
            {f["rule"] for f, _ in cases},
        )

    def test_fixture_setting(self):
        cases = []

        def check(kind, n, expected, error=0, **changes):
            record = {
                "recordRef": "PRIVATE",
                "recordConfirmed": True,
                "inventoryConfirmed": True,
                "basis": "US",
                "fixture": "waterCloset",
                "dwelling": False,
                "occupancyConfirmed": True,
                "centerConfirmed": True,
                "frontEdgeConfirmed": True,
                "nearestConfirmed": True,
                "sideTarget": "wall",
                "neighbor": "waterCloset",
                "hasNeighbor": True,
                kind.lower() + "Um": {"value": n, "error": error},
                **changes,
            }
            cases.append(
                (
                    {
                        "rule": "fixtureSetting" + kind,
                        "edition": "2026 OPSC",
                        "scopeConfirmed": True,
                        "exceptionsCleared": True,
                        "coverageConfirmed": True,
                        "subject": "PRIVATE",
                        "evidenceRef": "PRIVATE",
                        "unit": "determination",
                        "fixtureSettingReview": record,
                    },
                    expected,
                )
            )

        for kind, limit in [("Side", 381000), ("Front", 609600), ("Spacing", 762000)]:
            check(kind, limit, MET)
            check(kind, limit - 1, FAIL)
            check(kind, limit, REVIEW, 1)
            check(kind, limit, MISSING, inventoryConfirmed=False)
            check(kind, limit, MISSING, nearestConfirmed=None)
        check("Front", 533400, MET, dwelling=True)
        check("Front", 533400, FAIL, dwelling=True, fixture="lavatory")
        check("Front", 533400, MISSING, dwelling=True, occupancyConfirmed=False)
        check("Front", 609600, FAIL, basis="SI")
        check("Side", 304800, MET, fixture="urinal")
        check("Side", 304800, FAIL, fixture="urinal", basis="SI")
        check("Side", 200000, REVIEW, sideTarget="grabBar")
        check("Spacing", 400000, REVIEW, neighbor="bidet")
        check("Spacing", 400000, "inapplicable", hasNeighbor=False)
        report = query({"action": "buildingReport", "facts": [f for f, _ in cases]})
        self.assertNotIn("PRIVATE", json.dumps(report))
        self.assertEqual(
            [r["status"] for r in report["findings"]], [s for _, s in cases]
        )
        self.assertEqual(report["findings"][0]["comparison"]["minimum"], 381000)
        rows = query(
            {"action": "buildingInventory", "discipline": "plumbing", "prefix": "402.5"}
        )["locators"]
        self.assertEqual(
            {k for row in rows for k in row.get("rules", [])},
            {f["rule"] for f, _ in cases},
        )

    def test_shower(self):
        outside = "inapplicable"
        cases, expected = [], []
        base = {
            "recordRef": "PRIVATE",
            "recordConfirmed": True,
            "inventoryConfirmed": True,
            "hasCurb": True,
            "hasDoor": True,
            "highPointConfirmed": True,
        }

        def point(value, error=0):
            return {"value": value, "error": error}

        def check(rule, status, **record):
            cases.append(
                {
                    "rule": rule,
                    "subject": "PRIVATE",
                    "edition": "2026 OPSC",
                    "evidenceRef": "PRIVATE",
                    "unit": "determination",
                    "coverageConfirmed": True,
                    "scopeConfirmed": True,
                    "exceptionsCleared": True,
                    "measured": 1,
                    "uncertainty": 0,
                    "showerReview": dict(base, **record),
                }
            )
            expected.append(status)

        for basis, us in [("SI", False), ("US", True)]:
            for fitting in ("bodySpray", "head"):
                for delta, error, state in [
                    (0, 0, MET),
                    (1, 0, FAIL),
                    (0, 1, REVIEW),
                    (-1, 1, MET),
                ]:
                    rating = (
                        {"flowMilliGpm": point(1800 + delta, error), "pressurePsi": 80}
                        if us
                        else {
                            "flowMlMin": point(6800 + delta, error),
                            "pressureKpa": 552,
                        }
                    )
                    check("showerFlow", state, basis=basis, fitting=fitting, **rating)
            for rule, field, lo, hi in [
                (
                    "showerCurb",
                    "curbDepthUm",
                    50800 if us else 51000,
                    228600 if us else 229000,
                ),
                ("showerOpening", "openingUm", 558800 if us else 559000, None),
                ("showerFloodDepth", "waterDepthUm", 50800 if us else 51000, None),
                ("showerFloodTime", "durationSeconds", 900, None),
            ]:
                for delta, error, state in [
                    (0, 0, MET),
                    (-1, 0, FAIL),
                    (0, 1, REVIEW),
                    (1, 1, MET),
                ]:
                    check(rule, state, basis=basis, **{field: point(lo + delta, error)})
                if hi:
                    for delta, error, state in [
                        (0, 0, MET),
                        (1, 0, FAIL),
                        (0, 1, REVIEW),
                        (-1, 1, MET),
                    ]:
                        check(
                            rule,
                            state,
                            basis=basis,
                            **{field: point(hi + delta, error)},
                        )
        for pressure, state in [(None, MISSING), (79, REVIEW), (80, MET)]:
            check(
                "showerFlow",
                state,
                basis="US",
                fitting="head",
                flowMilliGpm=point(1650),
                pressurePsi=pressure,
            )
        check(
            "showerFlow",
            MISSING,
            basis="US",
            fitting="head",
            flowMilliGpm=point(1800),
            pressurePsi=80,
            flowMlMin=point(6700),
        )
        check(
            "showerFlow",
            MISSING,
            basis="SI",
            fitting="unclassified",
            flowMlMin=point(6800),
            pressureKpa=552,
        )
        check("showerOpening", outside, hasDoor=False)
        check("showerCurb", outside, hasCurb=False)
        check(
            "showerFloodDepth",
            MISSING,
            highPointConfirmed=False,
            waterDepthUm=point(58000),
            basis="SI",
        )
        check(
            "showerFloodTime",
            MISSING,
            durationSeconds=point(900),
            recordConfirmed=False,
        )
        check("showerFloodTime", MISSING, durationSeconds=point(900), recordRef=" ")
        check(
            "showerFloodTime",
            MISSING,
            durationSeconds=point(900),
            inventoryConfirmed=False,
        )
        check("showerFloodBarrier", outside, hasCurb=True)
        check("showerReduction", outside, reductionInstalled=False)
        check("showerValve", outside, reductionInstalled=False)
        for known, state in [(False, FAIL), (True, MET), (None, MISSING)]:
            check(
                "showerFloodBarrier",
                state,
                hasCurb=False,
                temporaryBarrierVerified=known,
            )
            check("showerFloodPlug", state, bothFaces=known)
            check("showerWatertight", state, watertight=known)
            check("showerReduction", state, reductionInstalled=True, asse1062=known)
            check("showerValve", state, reductionInstalled=True, separateValve=known)
        self.assertEqual(statuses(cases), expected)
        locators = query(
            {"action": "buildingInventory", "discipline": "plumbing", "prefix": "408."}
        )["locators"]
        selected = [
            r for r in locators if r["source"] == "OPSC 2026 selected provisions"
        ]
        self.assertEqual([r["page"] for r in selected], [27, 27, 28, 28])
        self.assertEqual(
            {rule for r in selected for rule in r["rules"]}, {c["rule"] for c in cases}
        )

    def test_energy_forms(self):
        from itertools import product

        outside = "inapplicable"
        unit = 304800**2
        cases, expected = [], []

        def point(value, error=0):
            return {"value": value, "error": error}

        def sample(rate, area=1000, error=0):
            return {
                "pressurePa": 75,
                "flowMilliCfm": point(rate * area // 1000, error),
                "reportedMicroCfmFt2": point(rate, error),
            }

        base = {
            "recordRef": "PRIVATE",
            "recordConfirmed": True,
            "inventoryConfirmed": True,
            "path": "measured",
            "mode": "conditioned",
            "areaBasisConfirmed": True,
            "exteriorUm2": point(1000 * unit),
            "approvedProcedure": True,
            "samples": [sample(350000)],
            "tracer": True,
            "pressurized": True,
            "visual": True,
            "sealed": True,
            "nondestructive": True,
            "submittedOfficial": True,
            "submittedOwner": True,
            "scheduleConfirmed": True,
            "climateZone": "4C",
            "electrical": False,
            "whole": False,
            "outlet": False,
        }

        def add(rule, state, **updates):
            cases.append(
                {
                    "rule": rule,
                    "subject": "PRIVATE",
                    "evidenceRef": "PRIVATE",
                    "scopeConfirmed": True,
                    "exceptionsCleared": True,
                    "coverageConfirmed": True,
                    "edition": "2025 OEESC",
                    "unit": "determination",
                    "measured": 1,
                    "uncertainty": 0,
                    "energyFormReview": dict(base, **updates),
                }
            )
            expected.append(state)

        for area, error, state in [
            (9999, 0, FAIL),
            (10000, 0, MET),
            (10000, 1, REVIEW),
            (10001, unit, MET),
        ]:
            add(
                "blowerPath",
                state,
                path="barrier",
                newBuilding=True,
                floors=[
                    {
                        "gross": point(12000 * unit),
                        "conditioned": point(area * unit, error),
                    }
                ],
            )
        for new, state in [(False, outside), (None, REVIEW)]:
            add(
                "blowerPath",
                state,
                path="barrier",
                newBuilding=new,
                floors=[
                    {"gross": point(12000 * unit), "conditioned": point(9999 * unit)}
                ],
            )
        add("blowerPath", MISSING, path="barrier")
        add("blowerProvider", FAIL, independent=False)
        add(
            "barrierReview",
            MET,
            path="barrier",
            design=True,
            planLocation=True,
            inspections=True,
            accessible=True,
        )
        for rate, error, state, follow in [
            (349999, 1, MET, outside),
            (350000, 0, MET, outside),
            (350000, 1, REVIEW, REVIEW),
            (350001, 0, REVIEW, MET),
            (450000, 0, REVIEW, MET),
            (450000, 1, REVIEW, REVIEW),
            (450001, 0, FAIL, outside),
        ]:
            add("blowerRate", state, samples=[sample(rate, error=error)])
            add("blowerRepairs", follow, samples=[sample(rate, error=error)])
        add("blowerRate", MISSING, areaBasisConfirmed=False)
        add("blowerRate", MISSING, inventoryConfirmed=False)
        add("blowerRate", REVIEW, approvedProcedure=False)
        add("blowerRate", REVIEW, samples=[dict(sample(350000), pressurePa=50)])
        add(
            "blowerRate",
            REVIEW,
            samples=[dict(sample(350000), flowMilliCfm=point(100000))],
        )
        add("blowerRate", REVIEW, exteriorUm2=point(1000 * unit, 1))
        add("blowerRate", MET, mode="semiheated", semiUm2=point(1000 * unit))
        add(
            "blowerRate",
            MISSING,
            mode="combined",
            semiUm2=point(unit),
            separatingUm2=point(unit + 1),
        )
        for second, status in [(350000, MET), (350001, REVIEW), (450001, FAIL)]:
            add(
                "blowerRate",
                status,
                mode="separate",
                semiUm2=point(2000 * unit),
                samples=[sample(300000), sample(second, 2000)],
            )
        add("blowerRate", MISSING, mode="separate", semiUm2=point(2000 * unit))
        for tracer, infrared, state in [
            (False, True, MET),
            (False, False, FAIL),
            (False, None, MISSING),
        ]:
            add(
                "blowerRepairs",
                state,
                samples=[sample(400000)],
                tracer=tracer,
                infrared=infrared,
            )
        for plan, state in [(None, MISSING), (False, FAIL), (True, MET)]:
            add(
                "blowerRecords",
                state,
                deferredTest=True,
                completionPlan=plan,
                signedDated=True,
                documented=True,
                delivered=True,
                retained=True,
            )

        for outlet, electrical, whole in product((True, False), repeat=3):
            amount = 5000 * int(outlet) + 2000 * int(electrical or whole)
            add(
                "creditAdditions",
                MET,
                outlet=outlet,
                electrical=electrical,
                whole=whole,
                extraMilliCredits=amount,
            )
        add(
            "creditTotal",
            FAIL,
            baseMilliCredits=43000,
            extraMilliCredits=7000,
            totalMilliCredits=49999,
        )
        add(
            "deferredCredits",
            FAIL,
            deferred=True,
            onPlans=False,
            approvedAttachment=False,
        )
        add("deferredCredits", MET, deferred=True, onPlans=True)
        add("deferredCredits", outside, deferred=False)
        for renewable, setting, selected, state in [
            (True, "none", True, MET),
            (False, "roofEquipment", False, MET),
            (True, "roofEquipment", True, FAIL),
            (False, "other", False, FAIL),
            (True, "none", None, MISSING),
        ]:
            add(
                "creditSoftware",
                state,
                comcheck=True,
                onSite=renewable,
                exceptionSetting=setting,
                r01Selected=selected,
            )

        def measure(code, amount):
            return {"code": code, "milliCredits": amount}

        office = {
            "stage": "ordinary",
            "areaUm2": unit,
            "useType": "Office",
            "current": [measure("H01", 43000)],
        }
        for stage, required in [
            ("ordinary", 43000),
            ("centralShell", 21500),
            ("otherShell", 14190),
            ("buildOutGeneration", 21500),
            ("buildOutServed", 10750),
            ("substantial", 21500),
            ("parking", 11500),
            ("semiheated", 11500),
            ("unconditioned", 11500),
        ]:
            use = "Other" if required == 11500 else "Office"
            for delta, state in [(0, MET), (-1, FAIL)]:
                add(
                    "creditAchievement",
                    state,
                    portions=[
                        dict(
                            office,
                            stage=stage,
                            useType=use,
                            permanentOnly=True,
                            current=[measure("W01", required + delta)],
                        )
                    ],
                )
        add(
            "creditBase",
            MISSING,
            portions=[dict(office, stage="otherShell", permanentOnly=False)],
        )
        add(
            "creditBase",
            REVIEW,
            baseMilliCredits=39667,
            portions=[office, dict(office, areaUm2=2 * unit, useType="Retail")],
        )
        for entries, state in [
            ([("E01", 43000)], MET),
            ([("E01", 22000), ("H01", 21000)], MISSING),
            ([("R01", 25800), ("W01", 17200)], MET),
            ([("R01", 25801), ("W01", 17199)], REVIEW),
            ([("R01", 43000)], REVIEW),
            ([("R01", 42999)], FAIL),
        ]:
            add(
                "creditAchievement",
                state,
                portions=[dict(office, current=[measure(*m) for m in entries])],
            )
        add("creditAchievement", MISSING, scheduleConfirmed=False, portions=[office])
        add(
            "creditAchievement",
            MISSING,
            portions=[dict(office, current=office["current"] * 2)],
        )
        add(
            "creditAchievement",
            MISSING,
            portions=[dict(office, current=[measure("X99", 43000)])],
        )
        for code in ("L02", "L03", "L04", "L05", "L06", "G01", "G02", "G03", "H03"):
            part = dict(
                office,
                stage="combinedPermits",
                current=[measure("H01", 41000)],
                prior=[measure(code, 2000)],
            )
            add(
                "creditAchievement",
                MET if code in ("G03", "H03") else FAIL,
                portions=[part],
            )
        self.assertEqual(statuses(cases), expected)

    def test_energy_form_inventory(self):
        entries = query(
            {"action": "buildingInventory", "discipline": "energy", "prefix": "Form "}
        )["locators"]
        self.assertEqual(len(entries), 51)
        self.assertEqual(len({r["sha256"] for r in entries}), 7)
        self.assertTrue(all(r["gap"] and r["scope"] == "partial" for r in entries))
        self.assertEqual(len({r["rules"][0] for r in entries}), 51)

    def test_energy_project(self):
        from fractions import Fraction
        from itertools import product

        unit = 304800**2
        outside = "inapplicable"
        cases, expected = [], []

        def point(n, error=0):
            return {"value": n, "error": error}

        def floor(g, c, error=0):
            return {"gross": point(g * unit), "conditioned": point(c * unit, error)}

        base = {
            "recordRef": "PRIVATE",
            "recordConfirmed": True,
            "inventoryConfirmed": True,
            "floors": [floor(5000, 5000), floor(5000, 5000)],
            "testBasisConfirmed": True,
            "leakageMicroCfmFt2": point(300000),
            "testVerified": True,
            "creditSelected": True,
            "electricBasisConfirmed": True,
            "creditBasisConfirmed": True,
            "ratingsMilliW": [point(6792187, 1)],
            "baseMilliCredits": 14000,
            "capConfirmed": True,
            "claimedMilliCredits": 25090,
            "requiredMilliCredits": 43000,
        }

        def add(rule, state, **updates):
            cases.append(
                {
                    "rule": rule,
                    "subject": "PRIVATE",
                    "evidenceRef": "PRIVATE",
                    "scopeConfirmed": True,
                    "exceptionsCleared": True,
                    "coverageConfirmed": True,
                    "edition": "2025 OEESC",
                    "unit": "determination",
                    "measured": 1,
                    "uncertainty": 0,
                    "energyProjectReview": dict(base, **updates),
                }
            )
            expected.append(state)

        add("energyVentilationBasis", MET, ventilationBasis="OMSC")
        add("energyVentilationBasis", REVIEW, ventilationBasis="other")
        add(
            "energyVentilationBasis",
            FAIL,
            ventilationBasis="alternate",
            alternateApproved=False,
        )
        add("energyVentilationBasis", MISSING, ventilationBasis="alternate")
        add("energyElectricalBasis", MET, electricalBasis="OESC")
        for rule, field in (
            ("compressedAirBasis", "reliesCompressed"),
            ("renewableBasis", "reliesRenewables"),
            ("onSiteBasis", "reliesOnSite"),
            ("creditAdjustmentBasis", "usesAdjustmentE"),
        ):
            for value, state in [(None, MISSING), (True, FAIL), (False, MET)]:
                add(rule, state, **{field: value})
        add("spaceApproval", FAIL, classification="semiheated", officialApproved=False)
        add("spaceApproval", outside, classification="conditioned")
        add(
            "radiantClassification",
            MISSING,
            classification="unconditioned",
            limitedRadiant=True,
        )
        add("leakageSubmission", outside, reportRequired=False)
        add("leakageSubmission", MET, reportRequired=True, reportSubmitted=True)
        add("leakageException", FAIL, testVerified=False)
        add("leakageException", MISSING, testBasisConfirmed=False)
        add("leakageException", MISSING, floors=[floor(1, 2)])
        for area, error, state in [
            (24999, 0, MET),
            (25000, 0, FAIL),
            (25000, 1, REVIEW),
            (25001, unit, FAIL),
        ]:
            add("leakageException", state, floors=[floor(26000, area, error)])
        for rate, error, state in [
            (300000, 0, MET),
            (300001, 0, FAIL),
            (300000, 1, REVIEW),
            (299999, 1, MET),
        ]:
            add("leakageException", state, leakageMicroCfmFt2=point(rate, error))
        for power, error, state in [
            (1000000, 0, MET),
            (999999, 0, FAIL),
            (1000000, 1, REVIEW),
            (1000001, 1, MET),
        ]:
            add("renewableMinimum", state, ratingsMilliW=[point(power, error)])
        add("renewableMinimum", outside, creditSelected=False)
        add("renewableMinimum", MISSING, electricBasisConfirmed=False)
        add("renewableCredit", REVIEW, ratingsMilliW=[])
        add("renewableCredit", MISSING, creditBasisConfirmed=False)
        add("renewableCredit", MISSING, inventoryConfirmed=False)
        # Oregon training slide 26. The rounded display exceeds the
        # unrounded amount. Only test the exact comparison after confirmation.
        rating = Fraction(60375 * 1125, 10000)
        credit = 14 * (rating - 5000) / 1000
        self.assertEqual(round(credit * 10), 251)
        self.assertEqual(int(credit * 1000), 25090)
        add("renewableCredit", MET)
        add("renewableCredit", FAIL, claimedMilliCredits=25091)
        add("renewableAllocation", MET, claimedMilliCredits=25800)
        add("renewableAllocation", FAIL, claimedMilliCredits=25801)
        add("renewableAllocation", MISSING, capConfirmed=False)
        # Independently enumerate possible top-three rankings across a tie.
        for power, claim in product(
            (2499999, 2500000, 2500001), (2496, 2497, 2498, 2499)
        ):
            possible = set()
            for x, y, w in product(
                range(999, 1002), range(998, 1001), range(power - 1, power + 2)
            ):
                top = sum(sorted([1000, 1000, x, y], reverse=True)[:3])
                possible.add(claim <= Fraction(1000 * (w - 500 * top), 100 * 4004))
            state = REVIEW if len(possible) > 1 else MET if True in possible else FAIL
            add(
                "renewableCredit",
                state,
                baseMilliCredits=1000,
                claimedMilliCredits=claim,
                ratingsMilliW=[point(power, 1)],
                floors=[
                    floor(1001, 1000),
                    floor(1001, 1000),
                    floor(1001, 1000, unit),
                    floor(1001, 999, unit),
                ],
            )
        self.assertEqual(statuses(cases), expected)

    def test_lighting(self):
        outside = "inapplicable"
        cases, expected = [], []

        def point(n, error=0):
            return {"value": n, "error": error}

        good = {"permanent": True, "input": point(10000), "flux": point(500000)}
        bad = dict(good, flux=point(499999), lamps=[])
        base = {
            "recordRef": "PRIVATE",
            "recordConfirmed": True,
            "inventoryConfirmed": True,
            "work": "system",
            "dwelling": True,
            "exterior": False,
            "createsSpace": False,
            "previousInput": point(10000),
            "allowanceClaim": False,
            "fixtures": [good],
        }

        def add(rule, state, **updates):
            cases.append(
                {
                    "rule": rule,
                    "subject": "PRIVATE",
                    "edition": "2025 OEESC",
                    "unit": "determination",
                    "evidenceRef": "PRIVATE",
                    "coverageConfirmed": True,
                    "exceptionsCleared": True,
                    "scopeConfirmed": True,
                    "measured": 1,
                    "uncertainty": 0,
                    "lightingReview": dict(base, **updates),
                }
            )
            expected.append(state)

        for value, error, status in [
            (10000, 0, MET),
            (9999, 0, FAIL),
            (9999, 1, REVIEW),
            (10001, 1, MET),
        ]:
            add("interiorLightingPower", status, previousInput=point(value, error))
        for work, state in [
            ("maintenance", outside),
            ("luminaire", outside),
            ("unknown", REVIEW),
        ]:
            add("interiorLightingPower", state, work=work)
        add("interiorLightingPower", outside, createsSpace=True)
        add("interiorLightingPower", MISSING, fixtures=[good, {}])
        add(
            "interiorLightingPower",
            MISSING,
            previousInput=point(1),
            allowanceClaim=None,
        )
        add(
            "interiorLightingPower",
            MISSING,
            previousInput=point(1),
            allowanceClaim=True,
            allowance=point(12000),
        )
        add(
            "interiorLightingPower",
            MET,
            previousInput=point(1),
            allowanceClaim=True,
            allowanceVerified=True,
            allowance=point(10000),
        )
        for value, error, state in [
            (10000, 0, MET),
            (9999, 1, REVIEW),
            (9998, 1, FAIL),
        ]:
            add(
                "exteriorLightingPower",
                state,
                exterior=True,
                work="luminaire",
                previousInput=point(9000),
                allowanceClaim=True,
                allowanceVerified=True,
                usesBaseSite=False,
                allowance=point(value, error),
            )
        add(
            "exteriorLightingPower",
            REVIEW,
            exterior=True,
            previousInput=point(9000),
            allowanceClaim=True,
            allowanceVerified=True,
            usesBaseSite=True,
            allowance=point(15000),
        )
        add(
            "exteriorSiteAllowance",
            FAIL,
            exterior=True,
            allowanceClaim=True,
            usesBaseSite=True,
        )
        add("exteriorSiteAllowance", outside, exterior=True)
        for value, state in [(True, MET), (False, FAIL), (None, MISSING)]:
            add("newSpaceLighting", state, createsSpace=True, spaceVerified=value)
            add(
                "interiorLightingControls",
                state,
                changesControls=True,
                controlsVerified=value,
            )
        for functions, state in [
            (["B", "A", "C"], MET),
            (["A"], FAIL),
            (["A", "A"], MISSING),
            (None, MISSING),
        ]:
            add(
                "exteriorLightingControls",
                state,
                exterior=True,
                existingFunctions=["A", "B"],
                fixtures=[
                    {"newOrReplacement": False},
                    {"newOrReplacement": True, "functions": functions},
                ],
            )
        add("dwellingEfficacy", FAIL, fixtures=[good, good, good, bad])
        add("dwellingEfficacy", MET, fixtures=[good, dict(bad, permanent=False)])
        add("dwellingEfficacy", outside, fixtures=[dict(bad, permanent=False)])
        add("dwellingEfficacy", MISSING, inventoryConfirmed=False)
        add("dwellingEfficacy", MISSING, fixtures=[dict(bad, lamps=None)])
        add("dwellingEfficacy", REVIEW, fixtures=[dict(bad, flux=point(500000, 1))])
        add("dwellingEfficacy", REVIEW, fixtures=[dict(bad, input=point(0))])
        for value, error, state in [
            (75000, 0, MET),
            (74999, 0, FAIL),
            (75000, 1, REVIEW),
            (75001, 1, MET),
        ]:
            add(
                "dwellingEfficacy",
                state,
                fixtures=[
                    dict(
                        bad,
                        lamps=[
                            {"input": point(1000), "flux": point(90000)},
                            {"input": point(1000), "flux": point(value, error)},
                        ],
                    )
                ],
            )
        for included, state in [(True, FAIL), (False, MET), (None, MISSING)]:
            add(
                "lightingArea",
                state,
                included=included,
                buildingAreaMethod=True,
                floorUm2=point(10000),
            )
        add("lightingArea", outside, buildingAreaMethod=False)
        self.assertEqual(statuses(cases), expected)

    def test_system_energy(self):
        outside = "inapplicable"

        def room(w, area=400 * 10**12, error=0, area_error=0):
            return {
                "loadW": {"value": w, "error": error, "extra": "PRIVATE"},
                "areaUm2": {"value": area, "error": area_error},
            }

        base = {
            "recordRef": "PRIVATE",
            "recordConfirmed": True,
            "inventoryConfirmed": True,
            "dwelling": True,
            "stories": 3,
            "normallyLocked": False,
            "buildingEntry": True,
            "approved": False,
            "rooms": [room(100001)],
            "otherLoads": False,
            "densityBasis": "SI",
            "basisConfirmed": True,
            "reviewedPath": "90.4",
            "verified": True,
            "useType": "Office",
            "climateZone": "4C",
            "scheduleConfirmed": True,
            "allocationConfirmed": True,
            "earnedCredits": 45,
            "creditClaim": True,
            "designatedContinuous": False,
            "controlHazard": False,
            "automatic": True,
            "linked": True,
        }
        cases, expected = [], []

        def add(rule, state, **overrides):
            cases.append(
                {
                    "rule": rule,
                    "subject": "PRIVATE",
                    "evidenceRef": "PRIVATE",
                    "scopeConfirmed": True,
                    "exceptionsCleared": True,
                    "coverageConfirmed": True,
                    "edition": "2025 OEESC",
                    "unit": "determination",
                    "measured": 1,
                    "uncertainty": 0,
                    "energySystemReview": dict(base, **overrides),
                }
            )
            expected.append(state)

        rules = set()
        for letter in (
            "3(f)",
            "3(g)",
            "3(h)",
            "4(a)",
            "4(b)",
            "4(c)",
            "4(d)",
            "4(e)",
            "4(f)",
            "6(b)",
        ):
            (item,) = query(
                {
                    "action": "buildingInventory",
                    "discipline": "energy",
                    "prefix": "E301." + letter,
                }
            )["locators"]
            self.assertEqual(
                (item["scope"], item["page"]), ("partial", 5 if letter == "6(b)" else 4)
            )
            rules.update(item["rules"])
        self.assertEqual(len(rules), 11)
        for rule in sorted(rules):
            add(rule, MISSING, recordConfirmed=False)
            add(rule, MISSING, inventoryConfirmed=False)
            add(rule, MISSING, recordRef=" ")
            add(rule, MISSING)
            cases[-1]["coverageConfirmed"] = False
            add(rule, REVIEW)
            cases[-1]["exceptionsCleared"] = False
        d = "energyDoorException"
        add(d, MET)
        add(d, MISSING, stories=0)
        add(d, FAIL, stories=4)
        add(
            d,
            MET,
            stories=None,
            normallyLocked=True,
            buildingEntry=False,
            approved=True,
        )
        add(
            d,
            MISSING,
            dwelling=False,
            normallyLocked=True,
            buildingEntry=False,
            approved=None,
        )
        add(
            d,
            FAIL,
            dwelling=False,
            normallyLocked=True,
            buildingEntry=True,
            approved=True,
        )
        for rule, key in [
            ("voltageDropBasis", "usesVoltageDrop"),
            ("computerPath", "usesComputerPath"),
            ("powerAlternative", "usesPowerAlternative"),
        ]:
            for b, status in [(True, FAIL), (False, MET), (None, MISSING)]:
                add(rule, status, **{key: b})
        for rule in ("dataHVAC", "dedicatedPower", "dataPower"):
            add(rule, MET)
            add(rule, MISSING, basisConfirmed=False)
            add(rule, MISSING, rooms=[])
            add(rule, REVIEW, rooms=[room(100001, error=1)])
            add(rule, outside, rooms=[room(100000)], computerElection=False)
            add(rule, REVIEW, rooms=[room(107501, 500 * 10**12, area_error=10**12)])
            add(
                rule,
                outside,
                rooms=[room(107500, 500 * 10**12)],
                computerElection=False,
            )
            add(rule, MET, rooms=[room(107501, 500 * 10**12)])
            add(rule, MET, rooms=[room(60000, 200 * 10**12), room(40001, 200 * 10**12)])
            add(
                rule,
                outside,
                rooms=[room(120000, 6000 * 304800**2)],
                densityBasis="US",
                computerElection=False,
            )
            add(rule, MET, rooms=[room(120001, 6000 * 304800**2)], densityBasis="US")
            add(rule, REVIEW, rooms=[room(100002, 0)])
        add("dataHVAC", REVIEW, rooms=[room(10001, error=1)])
        add("dataHVAC", outside, rooms=[room(10000)], computerElection=True)
        add("dataHVAC", MISSING, rooms=[room(10001)])
        add("dataHVAC", MET, rooms=[room(10001)], computerElection=True)
        add("dataHVAC", FAIL, otherLoads=True)
        add("dataHVAC", MET, otherLoads=True, reviewedPath="6.5")
        add("dataHVAC", REVIEW, reviewedPath="PRIVATE")
        add("dataPower", MET, otherLoads=True)
        add("dataPower", FAIL, verified=False)
        add("dataPower", MISSING, verified=None)
        add("dedicatedPower", FAIL, otherLoads=True)
        for rule, goal in [
            ("outletException", 48),
            ("electricMonitoring", 45),
            ("buildingMonitoring", 45),
        ]:
            add(rule, FAIL, earnedCredits=goal - 1)
            add(rule, MET, earnedCredits=goal)
            add(rule, MET, earnedCredits=goal - 1, climateZone="5B")
            add(rule, MISSING, allocationConfirmed=False)
            add(rule, MISSING, scheduleConfirmed=False)
            add(rule, MISSING, climateZone="PRIVATE")
        for flag in ["controlHazard", "designatedContinuous"]:
            add("outletException", MET, earnedCredits=None, **{flag: True})
            add("outletControl", outside, automatic=False, **{flag: True})
        add("outletControl", MISSING, linked=False)
        add("outletControl", FAIL, automatic=False)
        add("outletControl", MET)
        add("outletControl", outside, earnedCredits=48)
        add("outletControl", MISSING, controlHazard=None)
        add("outletControl", MISSING, creditClaim=None)
        add("outletControl", MET, creditClaim=False, scheduleConfirmed=None)
        for action in ("buildingNotice", "buildingReport"):
            result = query({"action": action, "facts": cases})
            rows = result["findings"]
            self.assertEqual([x["status"] for x in rows], expected)
            self.assertNotIn("PRIVATE", json.dumps(result))
            self.assertTrue(any("wrong path" in x["why"] for x in rows))
            if action == "buildingNotice":
                self.assertNotRegex(
                    json.dumps(result),
                    r"itLoadW|expectedPath|densityBasis|100001|earnedCredits|requiredCredits|shortfall",
                )

    def test_heated_union(self):
        # Independently count cells on a small grid. Test every subset,
        # including disjoint, nested and multiply overlapping footprints.
        from fractions import Fraction

        rects = [
            (-3, 2, -2, 2),
            (0, 4, -1, 5),
            (1, 2, 0, 1),
            (-3, 2, 2, 3),
            (0, 1, -5, -4),
            (2, 5, 1, 4),
            (-3, 2, -2, 2),
        ]
        for mask in range(1 << len(rects)):
            cells, spans = set(), []
            for index, rect in enumerate(rects):
                if mask & (1 << index):
                    x0, x1, y0, y1 = rect
                    cells.update((x, y) for x in range(x0, x1) for y in range(y0, y1))
                    spans.append(tuple(Fraction(v, 3) for v in rect))
            self.assertEqual(rectangle_union(spans), Fraction(len(cells), 9))

    def test_hvac_energy(self):
        outside = "inapplicable"

        def reading(v, e=0):
            return {"value": v, "error": e, "extra": "PRIVATE"}

        area = 500 * 304800**2
        common = {
            "recordRef": "PRIVATE",
            "recordConfirmed": True,
            "inventoryConfirmed": True,
            "newBuilding": True,
            "coolingBtuH": reading(240999),
            "basisConfirmed": True,
            "heatBasis": "Btu/h",
            "supplemental": reading(21500),
            "resistance": reading(21501),
            "pumpFirst": True,
            "selectionTable": "6.8.1-1",
            "uses621": True,
            "heatingMK": reading(292150),
            "coolingMK": reading(296150),
            "spaceMK": reading(294150),
            "supplyMlps": [reading(0), reading(0)],
            "nontransient": True,
            "dwellings": 1,
            "requiredMilliCfm": reading(60001),
            "recoveryUnits": 1,
            "outdoorRecovery": True,
            "occupiedSpot": True,
            "heatedUm2": reading(area),
            "floorUm2": reading(10 * area),
            "automatic": True,
            "controlPath": "6.4.3.3.1(c)",
            "controlVerified": True,
        }
        cases, expected = [], []

        def add(rule, state, **updates):
            cases.append(
                {
                    "rule": rule,
                    "subject": "PRIVATE",
                    "unit": "determination",
                    "edition": "2025 OEESC",
                    "evidenceRef": "PRIVATE",
                    "measured": 1,
                    "uncertainty": 0,
                    "scopeConfirmed": True,
                    "coverageConfirmed": True,
                    "exceptionsCleared": True,
                    "energyHVACReview": dict(common, **updates),
                }
            )
            expected.append(state)

        locators = query(
            {"action": "buildingInventory", "discipline": "energy", "prefix": "E301.3"}
        )["locators"]
        rules = []
        for letter in "bcde":
            item = next(x for x in locators if x["identifier"] == f"E301.3({letter})")
            self.assertEqual(item["page"], 4 if letter == "e" else 3)
            self.assertEqual(item["scope"], "partial")
            rules.extend(item["rules"])
        self.assertEqual(len(rules), 8)
        for letter in "fgh":
            item = next(x for x in locators if x["identifier"] == f"E301.3({letter})")
            self.assertEqual((item["page"], item["scope"]), (4, "partial"))
            self.assertTrue(item["rules"])
            if letter in "gh":
                self.assertIn("March 4, 2025", item["gap"])
        for rule in rules:
            add(rule, MISSING, recordConfirmed=False)
            add(rule, MISSING, inventoryConfirmed=None)
            add(rule, MISSING, recordRef=" ")
            add(rule, MISSING)
            cases[-1]["coverageConfirmed"] = False
            add(rule, REVIEW)
            cases[-1]["edition"] = "PRIVATE"
        for r in ("packagedSupplemental", "packagedFirstStage", "packagedSelection"):
            add(r, outside, coolingBtuH=reading(241000))
            add(r, REVIEW, coolingBtuH=reading(240999, 1))
            add(r, REVIEW, newBuilding=False)
            add(r, MISSING, basisConfirmed=False)
            add(r, REVIEW, heatBasis="PRIVATE")
        for basis, limit in (("W", 6000), ("Btu/h", 21500)):
            for delta, err, sup, stage in (
                (0, 0, MET, outside),
                (1, 1, REVIEW, REVIEW),
                (1, 0, FAIL, MET),
                (-1, 1, MET, outside),
            ):
                add(
                    "packagedSupplemental",
                    sup,
                    heatBasis=basis,
                    supplemental=reading(limit + delta, err),
                )
                add(
                    "packagedFirstStage",
                    stage,
                    heatBasis=basis,
                    resistance=reading(limit + delta, err),
                )
        add("packagedFirstStage", FAIL, pumpFirst=False)
        add("packagedFirstStage", MISSING, pumpFirst=None)
        add("packagedSupplemental", outside, selectionTable="6.8.1-2")
        add("packagedSelection", MET, selectionTable="6.8.1-2")
        add("packagedSelection", FAIL)
        add("packagedSelection", REVIEW, selectionTable="PRIVATE")
        z = "zoneShutoff"
        add(z, MET)
        add(z, outside, uses621=False)
        add(z, MISSING, supplyMlps=[])
        add(z, REVIEW, supplyMlps=[reading(0, 1)])
        add(z, FAIL, supplyMlps=[reading(0), reading(2, 1)])
        for t, e, s in [
            (292149, 0, outside),
            (292150, 0, REVIEW),
            (292151, 1, REVIEW),
            (296149, 0, MET),
            (296150, 0, REVIEW),
            (296151, 0, outside),
        ]:
            add(z, s, spaceMK=reading(t, e))
        add(z, REVIEW, heatingMK=reading(296151))
        d = "dwellingRecovery"
        add(d, MET)
        add(d, FAIL, outdoorRecovery=False)
        add(d, FAIL, outdoorRecovery=None, recoveryUnits=0)
        add(d, REVIEW, recoveryUnits=0)
        add(d, REVIEW, requiredMilliCfm=reading(60001, 1))
        add(d, outside, requiredMilliCfm=reading(60000))
        add(d, outside, nontransient=False)
        add(d, outside, dwellings=2)
        add("sharedRecovery", outside)
        add("sharedRecovery", MISSING, dwellings=2)
        add("sharedRecovery", FAIL, dwellings=2, sharedVerified=False)
        add(
            "sharedRecovery",
            MET,
            dwellings=2,
            sharedVerified=True,
            requiredMilliCfm=None,
        )
        for f, limit in (
            (area * 3, area),
            (area * 10, area),
            (area * 20 + 9, area * 2),
        ):
            for delta, error, s in (
                (0, 0, MET),
                (0, 1, REVIEW),
                (1, 0, FAIL),
                (1, 1, REVIEW),
            ):
                add(
                    "radiantFootprint",
                    s,
                    floorUm2=reading(f),
                    heatedUm2=reading(limit + delta, error),
                )
        add(
            "radiantFootprint",
            REVIEW,
            floorUm2=reading(area * 20, 1),
            heatedUm2=reading(area * 2),
        )
        add("radiantControls", MET)
        add("radiantControls", FAIL, automatic=False, controlVerified=None)
        add("radiantControls", REVIEW, controlPath="PRIVATE")
        add("radiantControls", MISSING, controlVerified=None)
        add("radiantControls", FAIL, controlVerified=False)
        for action in ("buildingReport", "buildingNotice"):
            result = query({"action": action, "facts": cases})
            self.assertNotIn("PRIVATE", json.dumps(result))
            self.assertEqual([x["status"] for x in result["findings"]], expected)
            if action == "buildingNotice":
                self.assertNotRegex(
                    json.dumps(result),
                    r"6000|21500|maximumUpper|294150|heatedUm2|heatBasis",
                )

    def test_garage_energy(self):
        cases, expected = [], []

        def reading(value, error=0):
            return {"value": value, "error": error}

        def fan(hp, design, actual, error=0):
            return {
                "milliHp": hp,
                "design": reading(design),
                "halfFlow": reading(actual, error),
            }

        def add(rule, status, **changes):
            r = {
                "recordRef": "PRIVATE-E",
                "recordConfirmed": True,
                "inventoryConfirmed": True,
                "airSections": 1,
                "controlSections": 1,
                "controlsLinked": True,
                "sensorsLinked": True,
                "automaticDetection": True,
                "automaticControl": True,
                "mechanicalEdition": "2025 OMSC",
                "mechanicalVerified": True,
                "flowBasisConfirmed": True,
                "halfFlowConfirmed": True,
                "fans": [fan(3000, 10000, 4000), fan(2001, 10000, 2000)],
                "designFlow": reading(10000),
                "capableFlow": reading(1950),
                "configuredFlow": reading(2000),
            }
            r.update(changes)
            cases.append(
                {
                    "rule": rule,
                    "subject": "PRIVATE-F",
                    "unit": "determination",
                    "edition": "2025 OEESC",
                    "scopeConfirmed": True,
                    "coverageConfirmed": True,
                    "exceptionsCleared": True,
                    "evidenceRef": "PRIVATE-S",
                    "measured": 1,
                    "uncertainty": 0,
                    "garageReview": r,
                }
            )
            expected.append(status)

        rows = query(
            {
                "action": "buildingInventory",
                "discipline": "energy",
                "prefix": "E301.3(a)",
            }
        )["locators"]
        self.assertEqual(len(rows), 1)
        self.assertEqual((rows[0]["scope"], rows[0]["page"]), ("partial", 3))
        rules = rows[0]["rules"]
        self.assertEqual(
            rules,
            [
                "garageSystems",
                "garageDetection",
                "garageLowFlow",
                "garageFanPower",
                "garageMechanical",
            ],
        )
        for rule in rules:
            add(rule, MET)
            add(
                rule,
                "inapplicable",
                fans=[{"milliHp": 3000}, {"milliHp": 2000}],
                controlSections=None,
            )
            add(rule, MISSING, fans=[{"milliHp": 4999}, {}])
            add(rule, MISSING, fans=[])
            add(rule, MISSING, fans=[{"milliHp": 0}])
            add(rule, MISSING, airSections=0)
            add(rule, MISSING, inventoryConfirmed=False)
            add(rule, MISSING, recordRef=" ")
            add(rule, MISSING, recordConfirmed=False)
            add(
                rule,
                FAIL if rule == "garageSystems" else REVIEW,
                airSections=2,
                fans=[{"milliHp": 2000}],
            )
        add("garageSystems", FAIL, controlSections=2)
        add("garageDetection", REVIEW, controlSections=2)
        add("garageDetection", MISSING, controlsLinked=False)
        add("garageDetection", MISSING, sensorsLinked=False)
        add("garageDetection", FAIL, automaticDetection=False, automaticControl=False)
        add("garageDetection", MISSING, automaticDetection=None)
        add("garageMechanical", REVIEW, mechanicalEdition="PRIVATE")
        add("garageMechanical", FAIL, mechanicalVerified=False)
        add("garageMechanical", MISSING, mechanicalVerified=None)
        for value, error, state in [
            (1999, 1, MET),
            (2000, 1, REVIEW),
            (2001, 0, FAIL),
            (2001, 1, REVIEW),
            (2002, 1, FAIL),
        ]:
            add("garageLowFlow", state, configuredFlow=reading(value, error))
        add(
            "garageLowFlow",
            FAIL,
            capableFlow=reading(2100),
            configuredFlow=reading(2200),
        )
        # A wide setting interval cannot reconcile a minimum above design.
        add(
            "garageLowFlow",
            REVIEW,
            capableFlow=reading(11000),
            configuredFlow=reading(10500, 600),
        )
        add("garageLowFlow", REVIEW, capableFlow=reading(2200))
        add("garageLowFlow", REVIEW, designFlow=reading(10000, 1))
        add("garageLowFlow", REVIEW, designFlow=reading(10000, 10000))
        add("garageLowFlow", MISSING, flowBasisConfirmed=False)
        add("garageLowFlow", MISSING, configuredFlow=None)
        add("garageFanPower", MISSING, halfFlowConfirmed=False)
        add("garageFanPower", MISSING, fans=[{"milliHp": 5500}])
        add("garageFanPower", REVIEW, fans=[fan(5500, 0, 0)])
        for actual, error, state in [
            (1999, 1, MET),
            (2000, 1, REVIEW),
            (2001, 0, FAIL),
            (2001, 1, REVIEW),
            (2002, 1, FAIL),
        ]:
            add(
                "garageFanPower",
                state,
                fans=[fan(3000, 10000, 4000), fan(2500, 10000, actual, error)],
            )
        for action in ("buildingNotice", "buildingReport"):
            result = query({"action": action, "facts": cases})
            self.assertNotIn("PRIVATE", json.dumps(result))
            rows = result["findings"]
            self.assertEqual([r["status"] for r in rows], expected)
            self.assertTrue(any("same ventilation" in r["why"] for r in rows))
            self.assertTrue(
                any("cannot reach" in r["why"] and "setting" in r["why"] for r in rows)
            )
            if action == "buildingNotice":
                self.assertNotIn("10000", json.dumps(rows))
            else:
                self.assertEqual(rows[-1]["powerMilliW"]["halfFlow"], reading(6002, 1))

    def test_credit_table(self):
        base = {
            "rule": "energyCredits",
            "subject": "B",
            "edition": "2025 OEESC",
            "evidenceRef": "submitted schedule",
            "scopeConfirmed": True,
            "exceptionsCleared": True,
            "coverageConfirmed": True,
            "unit": "credits",
            "uncertainty": 0,
        }
        cases, expected = [], []
        for use, c4, c5 in [
            ("Multifamily", 32, 41),
            ("HealthCare", 47, 47),
            ("HotelMotel", 42, 34),
            ("Office", 43, 42),
            ("Restaurant", 49, 49),
            ("Retail", 38, 36),
            ("Education", 41, 39),
            ("Warehouse", 30, 30),
            ("Other", 23, 23),
        ]:
            for zone, target in [("4C", c4), ("5B", c5)]:
                for n in [target, target - 1]:
                    cases.append(dict(base, useType=use, climateZone=zone, measured=n))
                expected.extend([MET, FAIL])
        for use, zone in [
            (None, "4C"),
            ("Office", None),
            ("Unknown", "4C"),
            ("Office", "5A"),
        ]:
            cases.append(dict(base, useType=use, climateZone=zone, measured=100))
        result = query({"action": "building", "facts": cases})["findings"]
        self.assertEqual(
            [r["status"] for r in result], expected + [MISSING, MISSING, REVIEW, REVIEW]
        )
        self.assertEqual([r["spec"]["limit"] for r in result[-4:]], [None] * 4)

    @unittest.skipUnless(importlib.util.find_spec("fitz"), "optional PDF dependency")
    def test_local_intake(self):
        import fitz
        from building_intake import extract_pdf

        with tempfile.TemporaryDirectory() as folder:
            out = Path(folder)
            path = out / "fixture.pdf"
            with fitz.open() as book:
                book.new_page().insert_text((50, 50), "Test heading")
                book.new_page()
                book.save(path)
                book.save(
                    out / "locked.pdf",
                    encryption=fitz.PDF_ENCRYPT_AES_256,
                    owner_pw="fixture",
                    permissions=fitz.PDF_PERM_PRINT,
                )
            result = extract_pdf(path, out)
            self.assertEqual(result["sparsePages"], [1, 2])
            target = out / (hashlib.sha256(path.read_bytes()).hexdigest() + ".jsonl")
            first, second = map(json.loads, target.read_text().splitlines())
            self.assertEqual(first["blocks"][0]["text"].strip(), "Test heading")
            self.assertEqual(second["blocks"], [])
            self.assertEqual(extract_pdf(path, out)["status"], "already extracted")
            with self.assertRaises(ValueError):
                extract_pdf(out / "locked.pdf", out)
            self.assertEqual(len(list(out.glob("*.jsonl"))), 1)

    def test_inventory(self):
        base = {"action": "buildingInventory"}
        report = query(base)
        self.assertFalse(report["complete"])
        self.assertEqual(len(report["editions"]), 19)
        self.assertTrue(
            all(r["authority"] in report["sources"] for r in report["editions"])
        )
        self.assertEqual(report["locatorCounts"]["OPSC 2026 TOC"], 2056)
        self.assertEqual(report["locatorCounts"]["BCD 25ossc-ch34-amendments"], 7)
        self.assertEqual(report["locatorCounts"]["BCD 26oesc-table1-E"], 190)
        for prefix, scope in [
            ("707.9", "adopted-chapter"),
            ("L ", "local-election"),
            ("N ", "local-election"),
            ("Q ", "outside-state-list"),
        ]:
            matches = query(dict(base, discipline="plumbing", prefix=prefix))[
                "locators"
            ]
            if prefix == "707.9":
                self.assertEqual(
                    {rule for r in matches for rule in r.get("rules", [])},
                    {
                        "cleanoutFront",
                        "cleanoutWidth",
                        "cleanoutHeight",
                        "cleanoutPath",
                    },
                )
            matches = [r for r in matches if r["source"] == "OPSC 2026 TOC"]
            self.assertTrue(matches)
            self.assertEqual({r["scope"] for r in matches}, {scope})
        rows = query(dict(base, discipline="electrical", prefix="110.26"))["locators"]
        self.assertEqual(
            [
                (r["identifier"], r["page"])
                for r in rows
                if r["source"] == "BCD 26oesc-table1-E"
            ],
            [("110.26(C)(3)", 3), ("110.26(D)", 3)],
        )
        nec = [r for r in rows if r["source"].startswith("NFPA 70")]
        self.assertEqual(len(nec), 19)
        self.assertTrue(all(len(r["sha256"]) == 64 and r["gap"] for r in nec))
        width = [r for r in nec if r["identifier"] == "110.26(A)(2)"]
        self.assertEqual(
            [(r["scope"], r["rules"]) for r in width],
            [("partial", ["panelWidth"]), ("partial", ["panelOpening"])],
        )
        self.assertEqual({r["printedPage"] for r in width}, {"70-71"})
        self.assertEqual(
            query(dict(base, discipline="plumbing", prefix="110.26"))["locators"], []
        )
        with self.assertRaises(ValueError):
            query(dict(base, discipline="unknown"))

    def test_change_summary_inventory(self):
        base = {"action": "buildingInventory", "discipline": "plumbing"}
        report = query(base)
        key = "BCD 26opsc-change-summary"
        self.assertEqual(report["locatorCounts"][key], 765)
        counts = report["plumbingCrosswalk"]
        self.assertEqual(counts["matchingHeadings"], 553)
        self.assertEqual(counts["contentsWithoutHeading"], 1503)
        self.assertEqual(len(counts["headingsOutsideContents"]), 14)
        self.assertIn("1317.1.3", counts["headingsOutsideContents"])
        self.assertNotIn("713.7", counts["headingsOutsideContents"])
        notes = [
            r for r in query(dict(base, prefix="1317.1.3"))["locators"] if "review" in r
        ]
        self.assertEqual([(n["page"], n["marker"]) for n in notes], [(66, "blue")])
        self.assertIn("integrated body", notes[0]["review"])
        self.assertNotIn(
            "plumbingCrosswalk", query(dict(base, discipline="electrical"))
        )

        def pages(prefix):
            return [
                (
                    r["identifier"],
                    r["page"],
                    r["marker"],
                    r["relatedIdentifier"],
                    r["inContents"],
                )
                for r in query(dict(base, prefix=prefix))["locators"]
                if r["source"] == key
            ]

        self.assertEqual(pages("713.7"), [("713.7", 45, "red", "713.2", False)])
        self.assertEqual(
            pages("713.2"),
            [
                ("713.2", 45, "upc-start", "713.6", True),
                ("713.2", 45, "blue", "713.7", True),
            ],
        )
        self.assertIn(("507.7", 35, "blue", "507.14", True), pages("507.7"))
        self.assertEqual(pages("707.9"), [("707.9", 43, "plain", None, True)])
        with tempfile.TemporaryDirectory() as folder:
            path = Path(folder) / "unreviewed.pdf"
            path.write_bytes(b"other printing")
            with self.assertRaisesRegex(ValueError, "reviewed"):
                opsc_locators.generate(path)

    def test_mechanical_and_state_locators(self):
        def find(area, prefix):
            return query(
                {"action": "buildingInventory", "discipline": area, "prefix": prefix}
            )["locators"]

        mechanical = find("mechanical", "306.")
        self.assertEqual(len(mechanical), 15)
        mechanical += find("mechanical", "305.5")
        self.assertEqual(len(mechanical), 17)
        self.assertTrue(
            all(row["page"] == 6 and row["printedPage"] == "34" for row in mechanical)
        )
        earlier = [
            r
            for r in find("mechanical", "30")
            if r.get("printedPage") and r["page"] < 6
        ]
        self.assertEqual(len(earlier), 60)
        self.assertTrue(
            all(int(r["printedPage"]) == r["page"] + 28 and r["gap"] for r in earlier)
        )
        self.assertEqual(find("mechanical", "Figure 304.6")[0]["page"], 4)
        table = find("mechanical", "Table 305.4")[0]
        self.assertEqual(table["page"], 5)
        self.assertEqual(
            set(table["rules"]),
            {"pipeSpacing", "pipeContinuous", "pipeGuides", "pipeSeismic"},
        )
        corrections = find("mechanical", "507.2.11") + find("mechanical", "C406.4.1")
        self.assertEqual(len(corrections), 2)
        self.assertTrue(
            all(
                r["page"] == 1 and r["gap"] and len(r["sha256"]) == 64
                for r in corrections
            )
        )
        mechanical += corrections
        mechanical += earlier
        refrigerant = find("mechanical", "1109.2.5") + find("mechanical", "1101.1.1")
        self.assertEqual(len(refrigerant), 6)
        self.assertTrue(
            all(
                r["source"] == "OMSC 2025 Oregon SAM 25-01"
                and r["page"] == 2
                and r["gap"]
                and len(r["sha256"]) == 64
                for r in refrigerant
            )
        )
        mechanical += refrigerant
        mechanical += find("mechanical", "BCD interpretation ")
        louvers = find("mechanical", "BOD 19-08 ")
        self.assertEqual(len(louvers), 7)
        self.assertEqual(
            [row["identifier"] for row in louvers if not row["rules"]],
            ["BOD 19-08 G"],
        )
        self.assertTrue(all(row["source"] == "Portland BOD 19-08" for row in louvers))
        mechanical += louvers
        self.assertEqual({r["scope"] for r in mechanical}, {"partial", "review"})
        expected = {
            r["rule"]
            for r in query({"action": "buildingInventory", "discipline": "mechanical"})[
                "checks"
            ]
            if r["status"] == "experimental"
        }
        self.assertEqual(
            {rule for row in mechanical for rule in row["rules"]}, expected
        )
        self.assertEqual(
            [(r["identifier"], r["page"]) for r in find("fire", "837-040-")],
            [
                ("837-040-0010", 1),
                ("837-040-0015", 2),
                ("837-040-0020", 3),
                ("837-040-0140", 4),
            ],
        )
        self.assertCountEqual(
            [
                (r["source"], r["page"])
                for r in find("residential", "R110")
                if r["identifier"] == "R110" and r.get("marker") != "cross-reference"
            ],
            [("BCD 26orsc-ch01", 14), ("ORSC 2023 amendment summary", 13)],
        )
        self.assertCountEqual(
            [(r["source"], r["page"]) for r in find("residential", "M1502.6")],
            [("BCD 23orsc-errata", 4), ("ORSC 2023 amendment summary", 168)],
        )
        self.assertFalse(find("residential", "R905.6"))
        self.assertEqual(find("fire", "306."), [])

    def test_parking_surfaces(self):
        def grid(x, y, e=0, w=48000):
            face = {"runXUm": w, "runYUm": 48000, "riseXUm": x, "riseYUm": y}
            return {
                "gridConfirmed": True,
                "riseErrorUm": e,
                "facets": [face, face],
                "stable": True,
                "firm": True,
                "slipResistant": True,
                "nonCarpet": True,
                "openingsConfirmed": True,
                "slots": [],
            }

        base = {
            "van": False,
            "stallSurface": grid(0, 0),
            "aisleSurface": grid(0, 0),
            "noOtherSteps": True,
            "seamErrorUm": 0,
            "seamOffsetsUm": [0, 0],
            "parkingConfirmed": True,
            "twiceGapsUm": [0],
            "gapErrorUm": 0,
        }
        cases = []

        def add(rule, status, basis="US", **kw):
            cases.append(
                (
                    {
                        "rule": rule,
                        "unit": "survey",
                        "unitBasis": basis,
                        "scopeConfirmed": True,
                        "exceptionsCleared": True,
                        "coverageConfirmed": True,
                        "subject": "PRIVATE_BAY",
                        "edition": "2010 ADA",
                        "evidenceRef": "PRIVATE_EVIDENCE",
                        "measured": 1,
                        "uncertainty": 0,
                        "adaBay": dict(base, **kw),
                    },
                    status,
                )
            )

        for x, y, e, result in [
            (0, 0, 0, MET),
            (1000, 0, 0, MET),
            (1001, 0, 0, FAIL),
            (0, 1001, 0, FAIL),
            (600, 800, 0, MET),
            (600, 801, 0, FAIL),
            (600, 800, 1, REVIEW),
            (599, 799, 1, MET),
            (601, 801, 1, REVIEW),
            (602, 802, 1, FAIL),
            (800, 800, 0, FAIL),
        ]:
            add("adaSlope", result, stallSurface=grid(x, y, e))
            add("adaSlope", result, aisleSurface=grid(y, x, e))
        for missing in (
            None,
            grid(0, 0, w=0),
            dict(grid(0, 0), facets=[]),
            dict(grid(0, 0), gridConfirmed=False),
            dict(grid(0, 0), riseErrorUm=None),
        ):
            add("adaSlope", MISSING, aisleSurface=missing, stallSurface=grid(1001, 0))
        add("adaSlope", FAIL, stallSurface=grid(1001, 0), aisleSurface=grid(1000, 0, 1))
        add("adaLevel", MET)
        add("adaLevel", FAIL, noOtherSteps=False)
        add("adaLevel", REVIEW, seamErrorUm=1)
        add("adaLevel", MISSING, seamOffsetsUm=[0])
        add("adaLevel", MISSING, noOtherSteps=None)
        add("adaLevel", MISSING, stallSurface=None)
        add("adaLevel", FAIL, seamOffsetsUm=[0, 2, 0], seamErrorUm=1)
        add("adaLevel", REVIEW, seamOffsetsUm=[0, 1], seamErrorUm=1)
        add("adaFinish", MET)
        add("adaFinish", REVIEW, stallSurface=dict(grid(0, 0), nonCarpet=False))
        for key in ("stable", "firm", "slipResistant"):
            add("adaFinish", FAIL, aisleSurface=dict(grid(0, 0), **{key: False}))
            add("adaFinish", MISSING, stallSurface=dict(grid(0, 0), **{key: None}))
        for system, cap in (("US", 12700), ("SI", 13000)):
            for n, m, e, result in [
                (cap, cap, 0, MET),
                (cap + 1, 2 * cap, 0, FAIL),
                (cap, 2 * cap, 1, REVIEW),
                (cap - 1, 2 * cap, 1, MET),
                (cap, cap - 1, 0, FAIL),
                (cap, cap - 1, 1, REVIEW),
                (cap, cap - 3, 1, FAIL),
                (0, cap, 0, MISSING),
            ]:
                add(
                    "adaOpenings",
                    result,
                    system,
                    stallSurface=dict(
                        grid(0, 0), slots=[{"alongUm": n, "acrossUm": m}], slotErrorUm=e
                    ),
                )
        add("adaOpenings", MET)
        add(
            "adaOpenings",
            MISSING,
            aisleSurface=dict(grid(0, 0), openingsConfirmed=False),
        )
        add("adaOpenings", MISSING, None)
        add("adaOverhang", MISSING, twiceGapsUm=[])
        add("adaOverhang", MISSING, parkingConfirmed=False)
        for gap, e, result in [
            (0, 0, MET),
            (-1, 0, FAIL),
            (0, 1, REVIEW),
            (-2, 1, REVIEW),
            (-3, 1, FAIL),
            (2, 1, MET),
        ]:
            add("adaOverhang", result, twiceGapsUm=[20000, gap], gapErrorUm=e)
        q = {"action": "buildingReport", "facts": [f for f, _ in cases]}
        for action in ("buildingReport", "buildingNotice"):
            r = query(dict(q, action=action))
            self.assertNotIn("PRIVATE_", json.dumps(r))
            self.assertEqual(len(cases), len(r["findings"]))
            for (f, status), row in zip(cases, r["findings"]):
                self.assertEqual(row["status"], status, (f, row))
        details = query(dict(q, action="building"))["findings"]
        for row in details:
            if row["status"] in (REVIEW, MISSING):
                self.assertIsNone(row["spec"]["limit"])
                self.assertNotIn("stallFailures", row["spec"])

    def test_pit_and_door_records(self):
        cases = []

        def check(rule, expected, **changes):
            pit = rule.startswith("elevatorPit")
            group = "elevatorPitReview" if pit else "adaDoorReview"
            record = (
                {
                    "recordRef": "PRIVATE",
                    "recordConfirmed": True,
                    "adjacentPit": True,
                    "guardPresent": True,
                    "installationConfirmed": True,
                    "higherFloorConfirmed": True,
                    "lowestTopConfirmed": True,
                    "accessDoor": False,
                    "openingSurveyComplete": True,
                    "perforated": True,
                }
                if pit
                else {
                    "accessibleRoute": True,
                    "manualSwinging": True,
                    "userPassage": True,
                    "singleLeaf": True,
                    "newConstruction": True,
                    "openNinetyConfirmed": True,
                    "projectionsAccounted": True,
                    "thresholdProvided": True,
                }
            )
            f = {
                "rule": rule,
                "edition": "2024 Oregon Elevator Specialty Code" if pit else "2010 ADA",
                "unit": "determination",
                "subject": "PRIVATE",
                "evidenceRef": "PRIVATE",
                "exceptionsCleared": True,
                "scopeConfirmed": True,
                "coverageConfirmed": True,
                "measured": 1,
                "uncertainty": 0,
                group: {**record, "unitBasis": "US", **changes},
            }
            cases.append((f, expected))

        def read(n, e=0):
            return {"value": n, "error": e}

        check("elevatorPitMaterial", MISSING, guardMaterial="metal", recordRef="")
        check("elevatorPitMaterial", FAIL, guardPresent=False)
        check("elevatorPitMaterial", FAIL, guardMaterial="wood")
        check(
            "elevatorPitOpenings",
            FAIL,
            perforated=False,
            accessDoor=True,
            doorSelfClosing=False,
        )
        check("elevatorPitOpenings", REVIEW, largestOpeningUm=read(50800))
        check("elevatorPitOpenings", MET, largestOpeningUm=read(50400))
        check("elevatorPitOpenings", FAIL, largestOpeningUm=read(50400), unitBasis="SI")
        check(
            "elevatorPitHeight",
            REVIEW,
            unitBasis=None,
            topAboveHigherFloorUm=read(2003000),
        )
        check("elevatorPitHeight", FAIL, topAboveHigherFloorUm=read(2003000))
        check("elevatorPitHeight", MET, topAboveHigherFloorUm=read(2006600))
        record = {
            "recordRef": "PRIVATE",
            "recordConfirmed": True,
            "operatingPointConfirmed": True,
            "interior": True,
            "fireDoor": False,
            "sustainedOnly": True,
        }
        for basis, lo, hi, unit, limit in [
            ("US", 863600, 1219200, "milliLbf", 5000),
            ("SI", 865000, 1220000, "mN", 22200),
        ]:
            for n, status in [(lo - 1, FAIL), (lo, MET), (hi, MET), (hi + 1, FAIL)]:
                check(
                    "adaDoorHardware",
                    status,
                    unitBasis=basis,
                    hardwareHeightUm=read(n),
                    **record,
                )
            for n, error, status in [
                (limit, 0, MET),
                (limit + 1, 0, FAIL),
                (limit, 1, REVIEW),
            ]:
                check(
                    "adaDoorForce",
                    status,
                    unitBasis=basis,
                    openingForce=read(n, error),
                    forceUnit=unit,
                    **record,
                )
        for check_name, device, start, end, minimum in [
            ("adaDoorCloser", "closer", 90, 12, 5000),
            ("adaDoorSpring", "spring", 70, 0, 1500),
        ]:
            for n, error, state in [
                (minimum, 0, MET),
                (minimum - 1, 0, FAIL),
                (minimum, 1, REVIEW),
            ]:
                check(
                    check_name,
                    state,
                    closerType=device,
                    testStartDegrees=start,
                    testEndDegrees=end,
                    closingMs=read(n, error),
                    **record,
                )
            check(
                check_name,
                MISSING,
                closerType=device,
                testStartDegrees=start - 1,
                testEndDegrees=end,
                closingMs=read(minimum),
                **record,
            )
        check("adaDoorForce", REVIEW, fireDoor=True)
        check("adaDoorForce", MISSING, openingForce=read(1), forceUnit="mN", **record)
        check("adaDoorWidth", MISSING, openNinetyConfirmed=False)
        for status, d in [
            (MET, read(609600)),
            (REVIEW, read(609600, 1)),
            (FAIL, read(609601)),
        ]:
            check("adaDoorWidth", status, openingDepthUm=d, clearWidthUm=read(812800))
        check("adaDoorThreshold", MISSING, thresholdHeightUm=read(12700))
        check(
            "adaDoorThreshold", MET, thresholdHeightUm=read(12700), bevelConfirmed=True
        )
        check(
            "adaDoorThreshold",
            FAIL,
            thresholdHeightUm=read(12700),
            bevelConfirmed=False,
        )
        check(
            "adaDoorThreshold",
            REVIEW,
            thresholdHeightUm=read(12700, 1),
            bevelConfirmed=True,
        )
        result = query({"action": "buildingNotice", "facts": [f for f, _ in cases]})
        self.assertNotIn("PRIVATE", json.dumps(result))
        self.assertEqual(
            [r["status"] for r in result["findings"]], [v for _, v in cases]
        )
        rows = query(
            {
                "action": "buildingInventory",
                "discipline": "accessibility",
                "prefix": "404.2.",
            }
        )["locators"]
        self.assertEqual(
            [(r["page"], r["rules"]) for r in rows if r["rules"]],
            [
                (123, ["adaDoorWidth"]),
                (128, ["adaDoorThreshold"]),
                (129, ["adaDoorHardware"]),
                (130, ["adaDoorCloser"]),
                (130, ["adaDoorSpring"]),
                (130, ["adaDoorForce"]),
            ],
        )

    def test_elevator(self):
        base = {
            "edition": "2024 Oregon Elevator Specialty Code",
            "subject": "PRIVATE",
            "evidenceRef": "PRIVATE",
            "unit": "um",
            "unitBasis": "US",
            "componentRef": "PRIVATE",
            "maintenanceConfirmed": True,
            "footprintConfirmed": True,
            "scopeConfirmed": True,
            "exceptionsCleared": True,
            "coverageConfirmed": True,
            "uncertainty": 0,
            "measured": 610000,
        }
        cases = []
        for rule in ("elevatorPath", "elevatorAccess"):
            f = {**base, "rule": rule}
            for basis, limit in [("US", 609600), ("SI", 600000)]:
                for delta, error, status in [
                    (-2, 1, FAIL),
                    (-1, 1, REVIEW),
                    (0, 1, REVIEW),
                    (1, 1, MET),
                    (0, 0, MET),
                ]:
                    cases.append(
                        (
                            dict(
                                f,
                                unitBasis=basis,
                                measured=limit + delta,
                                uncertainty=error,
                            ),
                            status,
                        )
                    )
            for key in (
                "componentRef",
                "unitBasis",
                "maintenanceConfirmed",
                "footprintConfirmed",
                "uncertainty",
            ):
                cases.append(({**f, key: None}, MISSING))
            cases.extend(
                [
                    (dict(f, componentRef=" "), MISSING),
                    (dict(f, unitBasis="X"), REVIEW),
                    (dict(f, edition="2026 OESC"), REVIEW),
                ]
            )
        f = dict(
            base,
            rule="elevatorDrains",
            unit="drains",
            measured=0,
            drainInventoryConfirmed=True,
            elevatorSpace="machineRoom",
        )
        for space in ("machineRoom", "machinerySpace", "controlRoom", "controlSpace"):
            cases.extend(
                [
                    (dict(f, elevatorSpace=space), MET),
                    (dict(f, elevatorSpace=space, measured=1), FAIL),
                ]
            )
        cases.extend(
            [
                (dict(f, elevatorSpace="pit"), REVIEW),
                (dict(f, drainInventoryConfirmed=False), MISSING),
                (dict(f, uncertainty=1), MISSING),
            ]
        )
        result = query({"action": "buildingNotice", "facts": [f for f, _ in cases]})
        self.assertNotIn("PRIVATE", json.dumps(result))
        self.assertEqual(
            [f["status"] for f in result["findings"]], [s for _, s in cases]
        )

    def test_boiler(self):
        base = {
            "edition": "2024 OBPVSC",
            "subject": "PRIVATE",
            "evidenceRef": "PRIVATE",
            "scopeConfirmed": True,
            "coverageConfirmed": True,
            "exceptionsCleared": True,
            "boilerBattery": False,
            "boilerManhole": False,
            "boilerAboveThreshold": True,
            "heatingBoiler": True,
            "boilerClearanceBasis": "standard",
            "systemsClassified": True,
            "footprintConfirmed": True,
            "unit": "um",
            "unitBasis": "US",
            "probeUm": 2000000,
            "measured": 1000000,
            "uncertainty": 0,
        }
        cases = []
        for rule in ("boilerSides", "boilerTop"):

            def check(expected, rule=rule, **changes):
                cases.append(({**base, "rule": rule, **changes}, expected))

            for basis, limit in [("US", 914400), ("SI", 914000)]:
                for delta, error, status in [
                    (-2, 1, FAIL),
                    (-1, 1, REVIEW),
                    (0, 1, REVIEW),
                    (1, 1, MET),
                    (0, 0, MET),
                ]:
                    check(
                        status,
                        unitBasis=basis,
                        measured=limit + delta,
                        uncertainty=error,
                    )
            for key in (
                "boilerBattery",
                "boilerManhole",
                "boilerAboveThreshold",
                "boilerClearanceBasis",
                "heatingBoiler",
                "systemsClassified",
                "footprintConfirmed",
                "unitBasis",
                "probeUm",
                "uncertainty",
            ):
                check(MISSING, **{key: None})
            check(REVIEW, boilerAboveThreshold=False, measured=0)
            check(REVIEW, boilerBattery=True)
            check(REVIEW, boilerManhole=True)
            check(REVIEW, boilerClearanceBasis="manufacturer")
            check(REVIEW, unitBasis="other")
            check(REVIEW, edition="2025 OMSC")
            check(REVIEW, measured=2000001)
            check(MISSING, probeUm=914399)
            check("inapplicable", heatingBoiler=False)
        result = query({"action": "buildingNotice", "facts": [f for f, _ in cases]})
        self.assertNotIn("PRIVATE", json.dumps(result))
        self.assertEqual(
            [f["status"] for f in result["findings"]], [v for _, v in cases]
        )

    def test_manufactured_duct(self):
        def reading(n, e=0):
            return {"value": n, "error": e}

        base = {
            "evidenceRef": "PRIVATE",
            "subject": "PRIVATE",
            "scopeConfirmed": True,
            "coverageConfirmed": True,
            "exceptionsCleared": True,
            "edition": "2010 OMDISC",
            "unit": "determination",
            "measured": 1,
            "uncertainty": 0,
        }
        common = {
            "recordRef": "PRIVATE",
            "recordConfirmed": True,
            "underfloorHVAC": True,
            "installationConfirmed": True,
        }
        tests = []

        def check(suffix, status, **values):
            tests.append(
                (
                    {
                        **base,
                        "rule": "mdDuct" + suffix,
                        "manufacturedDuctReview": {**common, **values},
                    },
                    status,
                )
            )

        check("Listing", MISSING, listedUL181=True, recordRef=" ")
        check("Listing", MISSING, listedUL181=True, installationConfirmed=False)
        check("Listing", "inapplicable", underfloorHVAC=False)
        check("Listing", FAIL, listedUL181=False)
        check("Listing", MET, listedUL181=True)
        check("Support", REVIEW, supportMethod="PRIVATE")
        check("Support", FAIL, supportMethod="none")
        for method in ("strap", "masonryBlock", "pressureTreatedBlock"):
            check("Support", MET, supportMethod=method)
        for offset, state in [(-2, FAIL), (-1, REVIEW), (0, REVIEW), (1, MET)]:
            check("Insulation", state, milliR=reading(8000 + offset, 1))
            check("Vapor", state, milliPerm=reading(1000 - offset, 1))
            check(
                "Gap",
                state,
                outerEnvelopeConfirmed=True,
                bearingSurfaceConfirmed=True,
                clearanceUm=reading(25400 + offset, 1),
                recordRef=None,
                recordConfirmed=False,
            )
        check("Gap", MISSING, outerEnvelopeConfirmed=True, clearanceUm=reading(28000))
        for delta, state in [(-3, FAIL), (-2, REVIEW), (1, REVIEW), (2, MET)]:
            check(
                "Bore",
                state,
                collarsConfirmed=True,
                largestCollarUm=reading(200000, 1),
                boreUm=reading(200000 + delta, 1),
            )
        check(
            "Bore",
            MISSING,
            collarsConfirmed=True,
            largestCollarUm=reading(0),
            boreUm=reading(200000),
        )
        check(
            "Condition",
            MISSING,
            undamaged=True,
            penetrationsSealed=True,
            instructionsFollowed=True,
        )
        r = query({"action": "buildingNotice", "facts": [f for f, _ in tests]})
        self.assertNotIn("PRIVATE", json.dumps(r))
        self.assertEqual([x["status"] for x in r["findings"]], [s for _, s in tests])
        inv = query(
            {
                "action": "buildingInventory",
                "discipline": "manufactured",
                "prefix": "8-5",
            }
        )
        self.assertEqual(
            {rule for row in inv["locators"] for rule in row["rules"]},
            {f["rule"] for f, _ in tests},
        )
        installation = [c for c in inv["checks"] if c["edition"] == "2010 OMDISC"]
        self.assertEqual(len(installation), 7)

    def test_ramp(self):
        def reading(n, e=0):
            return {"value": n, "error": e}

        base = {
            "subject": "PRIVATE",
            "evidenceRef": "PRIVATE",
            "edition": "2010 ADA",
            "scopeConfirmed": True,
            "exceptionsCleared": True,
            "coverageConfirmed": True,
            "unit": "determination",
            "measured": 1,
            "uncertainty": 0,
        }
        record = {
            "newConstruction": True,
            "accessibleRoute": True,
            "straightPlanarRun": True,
            "fullRunConfirmed": True,
            "runUm": reading(9120000),
            "riseUm": reading(760000),
            "spanUm": reading(1200000),
            "crossRiseUm": reading(25000),
        }
        cases = []

        def add(kind, expected, basis="SI", **changes):
            cases.append(
                (
                    {
                        **base,
                        "rule": "adaRamp" + kind,
                        "unitBasis": basis,
                        "rampReview": {**record, **changes},
                    },
                    expected,
                )
            )

        for kind in ("Slope", "Cross", "Rise"):
            add(kind, MET)
            add(kind, MISSING, fullRunConfirmed=False)
            add(kind, MISSING, runUm=reading(1, 1))
            add(kind, REVIEW, newConstruction=False)
            add(kind, "inapplicable", accessibleRoute=False)
            add(kind, REVIEW, straightPlanarRun=False)
            add(kind, MISSING, newConstruction=None)
        add("Slope", FAIL, runUm=reading(9119999))
        add("Slope", REVIEW, runUm=reading(9119999, 1))
        add("Slope", MET, runUm=reading(9120013, 1), riseUm=reading(760000, 1))
        add("Slope", FAIL, runUm=reading(9119986, 1), riseUm=reading(760000, 1))
        add("Cross", FAIL, crossRiseUm=reading(25001))
        add("Cross", REVIEW, crossRiseUm=reading(25001, 1))
        add("Cross", MISSING, crossRiseUm=None)
        add("Rise", MET, "US", riseUm=reading(762000))
        add("Rise", FAIL, "SI", riseUm=reading(762000))
        add("Rise", REVIEW, "SI", riseUm=reading(760000, 1))
        add("Rise", MISSING, None)
        add("Rise", REVIEW, "unknown")
        self.assertEqual(statuses([f for f, _ in cases]), [s for _, s in cases])
        rows = query(
            {
                "action": "buildingInventory",
                "discipline": "accessibility",
                "prefix": "405.",
            }
        )["locators"]
        self.assertEqual(
            [(r["identifier"], r["rules"]) for r in rows if r["rules"]],
            [
                ("405.2", ["adaRampSlope"]),
                ("405.3", ["adaRampCross"]),
                ("405.6", ["adaRampRise"]),
            ],
        )
        self.assertTrue(all(r["kind"] == "subsection" for r in rows if r["rules"]))

    def test_federal_counts(self):
        base = {
            "edition": "2010 ADA",
            "evidenceRef": "PRIVATE_SCHEDULE",
            "subject": "PRIVATE_SUBJECT",
            "scopeConfirmed": True,
            "coverageConfirmed": True,
            "exceptionsCleared": True,
            "measured": 0,
            "uncertainty": 999,
        }

        def group(total, eligible):
            return {"total": total, "eligible": eligible}

        a = {
            k: group(0, 0)
            for k in ("general", "hospital", "therapy", "resident", "extra")
        }
        a.update(
            inventoryConfirmed=True,
            distributionConfirmed=True,
            dwellingUnits=0,
            mobilityUnits=0,
            vans=0,
        )
        cases = []

        def add(status, van=False, **kw):
            cases.append(
                (
                    dict(
                        base,
                        rule="adaVanCount" if van else "adaCount",
                        unit="stalls" if van else "shortfall",
                        adaFacility=dict(a, **kw),
                    ),
                    status,
                )
            )

        for n, target in [
            (1, 1),
            (25, 1),
            (26, 2),
            (50, 2),
            (51, 3),
            (75, 3),
            (76, 4),
            (100, 4),
            (101, 5),
            (150, 5),
            (151, 6),
            (200, 6),
            (201, 7),
            (300, 7),
            (301, 8),
            (400, 8),
            (401, 9),
            (500, 9),
            (501, 11),
            (550, 11),
            (551, 12),
            (1000, 20),
            (1001, 21),
            (1100, 21),
            (1101, 22),
        ]:
            add(MET, general=group(n, target))
            add(FAIL, general=group(n, target - 1))
            van = (target + 5) // 6
            add(MET, True, general=group(n, target), vans=van)
            add(FAIL, True, general=group(n, target), vans=van - 1)
        # The federal denominator is six required spaces. Oregon uses nine designations.
        add(MET, True, general=group(200, 9), vans=1)
        federal = cases[-1][0]
        oregon = dict(
            base,
            rule="parkingVanCount",
            edition="2025 ORS",
            measured=1,
            uncertainty=0,
            unit="stalls",
            pdxLongTerm=False,
            lot={"total": 200, "accessible": 9, "van": 1, "reserved": 1},
        )
        self.assertEqual(statuses([federal, oregon]), [MET, FAIL])
        add(FAIL, True, general=group(201, 6), vans=1)
        hospital_case = len(cases)
        add(FAIL, general=group(100, 9), hospital=group(11, 1))
        add(MET, general=group(100, 4), hospital=group(11, 2), therapy=group(6, 2))
        add(FAIL, therapy=group(6, 1))
        add(MET, resident=group(25, 1), dwellingUnits=30, mobilityUnits=4)
        add(FAIL, resident=group(30, 3), dwellingUnits=30, mobilityUnits=4)
        add(
            FAIL,
            resident=group(30, 4),
            dwellingUnits=30,
            mobilityUnits=4,
            extra=group(51, 1),
        )
        add(
            MET,
            resident=group(30, 4),
            dwellingUnits=30,
            mobilityUnits=4,
            extra=group(51, 2),
        )
        add(REVIEW, resident=group(2, 2), dwellingUnits=3, extra=group(1, 1))
        add(REVIEW, general=group(4, 5))
        add(REVIEW, general=group(5, 2), vans=3)
        add(REVIEW)
        add(MISSING, inventoryConfirmed=False)
        add(MISSING, distributionConfirmed=False)
        r = query({"action": "buildingReport", "facts": [f for f, _ in cases]})
        self.assertNotIn("PRIVATE_", json.dumps(r))
        self.assertEqual(len(cases), len(r["findings"]))
        for (f, status), item in zip(cases, r["findings"]):
            self.assertEqual(item["status"], status, (f, item))
        self.assertIn("hospital outpatient", r["findings"][hospital_case]["why"])
        inv = query(
            {
                "action": "buildingInventory",
                "discipline": "accessibility",
                "prefix": "502.",
            }
        )
        self.assertEqual(
            {name for row in inv["locators"] for name in row["rules"]},
            {
                "adaWidths",
                "adaLength",
                "adaSlope",
                "adaLevel",
                "adaFinish",
                "adaOpenings",
                "adaOverhang",
                "adaHeadroom",
                "adaAisleSide",
                "adaLayout",
                "adaSignHeight",
                "adaSignContent",
            },
        )
        rooms = query(
            {
                "action": "buildingInventory",
                "discipline": "accessibility",
                "prefix": "60",
            }
        )
        mapped = {
            (row["identifier"], name)
            for row in rooms["locators"]
            if row["source"] == "DOJ 2010 ADA chapters"
            for name in row["rules"]
        }
        self.assertEqual(
            mapped,
            {
                (item["provision"], item["rule"])
                for item in inv["checks"]
                if item["edition"] == "2010 ADA" and item["provision"].startswith("60")
            },
        )
        self.assertTrue(
            all(row["gap"] and row["page"] >= 153 for row in inv["locators"])
        )

    def test_federal_bay(self):
        base = {
            "edition": "2010 ADA",
            "evidenceRef": "PRIVATE_SCHEDULE",
            "subject": "PRIVATE_SUBJECT",
            "scopeConfirmed": True,
            "coverageConfirmed": True,
            "exceptionsCleared": True,
            "measured": 9999999,
            "uncertainty": 999,
        }
        units = {
            "adaWidths": "pair",
            "adaLayout": "layout",
            "adaSignContent": "sign",
            "adaAisleSide": "match",
        }
        bay = {
            "van": True,
            "angled": True,
            "passengerSide": True,
            "stallErrorUm": 0,
            "aisleErrorUm": 0,
            "stallLengthUm": 6000000,
            "aisleLengthUm": 6200000,
            "twiceOffsetUm": 200000,
            "lengthErrorUm": 0,
            "siteTotal": 5,
            "assignedResidential": False,
            "signPresent": True,
            "symbol": True,
            "vanLegend": True,
            "signErrorUm": 0,
            "routesConfirmed": True,
            "probeUm": 3000000,
            "clearanceErrorUm": 0,
            "stallMarked": True,
            "aisleMarked": True,
            "routeAdjoins": True,
            "roadwayOverlap": False,
        }
        cases = []

        def add(rule, status, basis="US", **kw):
            cases.append(
                (
                    dict(
                        base,
                        unitBasis=basis,
                        unit=units.get(rule, "um"),
                        rule=rule,
                        adaBay=dict(bay, **kw),
                    ),
                    status,
                )
            )

        for basis, ordinary, wide, aisle, height in [
            ("SI", 2440000, 3350000, 1525000, 2490000),
            ("US", 2438400, 3352800, 1524000, 2489200),
        ]:
            for delta, err, status in [
                (-1, 0, FAIL),
                (0, 0, MET),
                (0, 1, REVIEW),
                (1, 1, MET),
            ]:
                add(
                    "adaWidths",
                    status,
                    basis,
                    stallWidthUm=wide + delta,
                    aisleWidthUm=aisle,
                    stallErrorUm=err,
                )
                add(
                    "adaWidths",
                    status,
                    basis,
                    stallWidthUm=ordinary,
                    aisleWidthUm=ordinary + delta,
                    aisleErrorUm=err,
                )
                add(
                    "adaWidths",
                    status,
                    basis,
                    van=False,
                    stallWidthUm=ordinary,
                    aisleWidthUm=aisle + delta,
                    aisleErrorUm=err,
                )
                add(
                    "adaSignHeight",
                    status,
                    basis,
                    signHeightUm=aisle + delta,
                    signErrorUm=err,
                )
                add(
                    "adaHeadroom",
                    status,
                    basis,
                    clearancesUm=[3000000, height + delta, 3000000],
                    clearanceErrorUm=err,
                )
            add(
                "adaWidths",
                FAIL,
                basis,
                stallWidthUm=wide - 1,
                aisleWidthUm=ordinary - 1,
            )
            add(
                "adaWidths",
                MET,
                basis,
                stallWidthUm=wide,
                aisleWidthUm=ordinary,
                aisleErrorUm=1,
            )
            add(
                "adaWidths",
                REVIEW,
                basis,
                stallWidthUm=wide - 1,
                aisleWidthUm=ordinary - 1,
                aisleErrorUm=1,
            )
            add(
                "adaHeadroom",
                MISSING,
                basis,
                probeUm=height - 1,
                clearancesUm=[height] * 3,
            )
        add("adaHeadroom", REVIEW, clearancesUm=[3000000] * 3, probeUm=2600000)
        add("adaHeadroom", MISSING, clearancesUm=[3000000] * 2)
        add("adaHeadroom", MISSING, clearancesUm=[3000000] * 3, routesConfirmed=False)
        add("adaHeadroom", "inapplicable", van=False)
        add("adaLength", MET)
        add("adaLength", FAIL, twiceOffsetUm=200001)
        add("adaLength", REVIEW, lengthErrorUm=1)
        add("adaAisleSide", MET)
        add("adaAisleSide", FAIL, passengerSide=False)
        add("adaAisleSide", MISSING, angled=None)
        add("adaAisleSide", "inapplicable", angled=False)
        add("adaLayout", MET)
        add("adaLayout", FAIL, roadwayOverlap=True)
        add("adaLayout", MISSING, stallMarked=None)
        add("adaSignContent", MET)
        add("adaSignContent", FAIL, vanLegend=False)
        add("adaSignContent", FAIL, signPresent=False, symbol=None)
        add("adaSignHeight", MISSING, signPresent=False)
        add("adaSignContent", "inapplicable", siteTotal=4)
        add("adaSignContent", "inapplicable", assignedResidential=True)
        add("adaSignContent", MISSING, siteTotal=None)
        r = query({"action": "buildingReport", "facts": [f for f, _ in cases]})
        self.assertNotIn("PRIVATE_", json.dumps(r))
        self.assertEqual(len(cases), len(r["findings"]))
        for (f, status), item in zip(cases, r["findings"]):
            self.assertEqual(item["status"], status, (f, item))
        self.assertIn(" or ", r["findings"][0]["change"])

    def test_lot_table(self):
        base = {
            "rule": "parkingCount",
            "subject": "Lot A",
            "edition": "2025 ORS",
            "evidenceRef": "inventory",
            "scopeConfirmed": True,
            "exceptionsCleared": True,
            "coverageConfirmed": True,
            "uncertainty": 0,
            "unit": "stalls",
            "pdxLongTerm": False,
        }
        cases = []
        for first, last, limit in [
            (1, 25, 1),
            (26, 50, 2),
            (51, 75, 3),
            (76, 100, 4),
            (101, 150, 5),
            (151, 200, 6),
            (201, 300, 7),
            (301, 400, 8),
            (401, 500, 9),
            (501, 550, 11),
            (551, 600, 12),
            (951, 1000, 20),
            (1001, 1100, 21),
            (1101, 1200, 22),
        ]:
            for size in (first, last):
                for n in (limit, limit - 1):
                    lot = {"total": size, "accessible": n, "van": 0, "reserved": 0}
                    cases.append(
                        dict(base, lot=lot, measured=n, partialHundredConfirmed=True)
                    )
        self.assertEqual(statuses(cases), [MET, FAIL] * (len(cases) // 2))
        edge = cases[-4]
        self.assertEqual(
            statuses(
                [
                    dict(edge, **update)
                    for update in [
                        {"lot": None},
                        {"pdxLongTerm": None},
                        {"pdxLongTerm": True},
                        {"partialHundredConfirmed": None},
                        {"uncertainty": 1},
                        {"measured": 999},
                        {"lot": dict(edge["lot"], van=99)},
                        {"lot": dict(edge["lot"], reserved=1)},
                        {"lot": dict(edge["lot"], total=0)},
                    ]
                ]
            ),
            [
                MISSING,
                MISSING,
                "inapplicable",
                REVIEW,
                REVIEW,
                REVIEW,
                REVIEW,
                REVIEW,
                REVIEW,
            ],
        )
        cases = []
        for total, n, v, r in [
            (25, 1, 1, 0),
            (100, 5, 1, 0),
            (400, 8, 1, 1),
            (401, 9, 1, 1),
            (501, 17, 3, 3),
            (500, 10, 3, 2),
        ]:
            lot = {"total": total, "accessible": n, "van": v, "reserved": r}
            cases.extend(
                [
                    dict(base, rule=rule, measured=value, lot=lot)
                    for rule, value in [
                        ("parkingVanCount", v),
                        ("parkingReservedCount", r),
                    ]
                ]
            )
        self.assertEqual(
            statuses(cases),
            [MET, MET, MET, FAIL, MET, MET, FAIL, FAIL, MET, MET, MET, FAIL],
        )

    def test_structural_repair(self):
        cases, expected = [], []
        outside = "inapplicable"

        def force(n, error=0):
            return {"n": n, "errorN": error}

        def add(rule, status, section=None, **fields):
            record = {
                "recordRef": "PRIVATE-1",
                "recordConfirmed": True,
                "basisConfirmed": True,
                "snowBasis": "current",
            }
            record.update(fields)
            cases.append(
                {
                    "rule": rule,
                    "unit": "determination",
                    "edition": "2025 OSSC (April 2026)",
                    "subject": "PRIVATE-2",
                    "evidenceRef": "PRIVATE-3",
                    "scopeConfirmed": True,
                    "coverageConfirmed": True,
                    "exceptionsCleared": True,
                    "measured": 1,
                    "uncertainty": 0,
                    "alterationSection": section,
                    "repairReview": record,
                }
            )
            expected.append(status)

        for method, limit in [("ASD", 15000), ("LRFD", 13000)]:
            for n, error, state in [
                (limit - 1, 1, outside),
                (limit, 0, outside),
                (limit, 1, REVIEW),
                (limit + 1, 0, FAIL),
                (limit + 1, 1, REVIEW),
                (limit + 2, 1, FAIL),
            ]:
                add(
                    "criticalRepair",
                    state,
                    substantial=False,
                    dangerous=False,
                    method=method,
                    priorDemand=force(n, error),
                    existing=force(10000),
                    newConstructionVerified=False,
                )
        critical = {
            "substantial": False,
            "dangerous": True,
            "newConstructionVerified": True,
        }
        for changes, state in [
            ({}, MET),
            ({"newConstructionVerified": None}, MISSING),
            ({"dangerous": False}, MISSING),
            ({"substantial": True}, outside),
            ({"recordConfirmed": False}, MISSING),
            ({"basisConfirmed": None}, MISSING),
            ({"recordRef": " "}, MISSING),
            ({"snowBasis": "PRIVATE"}, REVIEW),
        ]:
            add("criticalRepair", state, **dict(critical, **changes))
        add(
            "criticalRepair",
            REVIEW,
            substantial=False,
            dangerous=False,
            method="ASD",
            priorDemand=force(15001),
            existing=force(10000, 1),
            newConstructionVerified=True,
        )
        add(
            "criticalRepair",
            MISSING,
            substantial=False,
            method="ASD",
            priorDemand=force(15000),
            existing=force(10000),
        )
        for changes, state in [
            ({}, MET),
            ({"snowVerified": False}, FAIL),
            ({"substantial": True}, outside),
            ({"snowRelated": False}, outside),
            ({"snowBasis": "certificate"}, REVIEW),
            ({"snowRelated": None}, MISSING),
        ]:
            add(
                "snowRepair",
                state,
                **dict(
                    {"substantial": False, "snowRelated": True, "snowVerified": True},
                    **changes,
                ),
            )
        historical = dict(
            critical,
            snowBasis="certificate",
            snowRelated=False,
            certificateRef="PRIVATE-CERT",
            certificateValid=True,
            certificateBasisVerified=True,
        )
        for changes, state in [
            ({}, MET),
            ({"certificateRef": ""}, MISSING),
            ({"certificateValid": False}, REVIEW),
            ({"certificateBasisVerified": False}, REVIEW),
            ({"snowRelated": True}, REVIEW),
            ({"snowRelated": None}, MISSING),
        ]:
            add("criticalRepair", state, **dict(historical, **changes))
        altered = {
            "gravityMember": True,
            "existing": force(10000),
            "proposed": force(9999),
            "demand": force(9999),
        }
        for sec in ("3405.3.3", "3408.5.2"):
            for changes, state in [
                ({}, MET),
                ({"proposed": force(10000)}, outside),
                ({"proposed": force(10001, 1)}, outside),
                ({"proposed": force(9999, 1)}, REVIEW),
                ({"demand": force(10000)}, FAIL),
                ({"demand": force(10000, 1)}, REVIEW),
                ({"demand": force(0)}, REVIEW),
                ({"demand": None}, MISSING),
                ({"gravityMember": False}, outside),
            ]:
                add("alteredCapacity", state, sec, **dict(altered, **changes))
        add("alteredCapacity", REVIEW, "3407.6.2", **altered)
        add("alteredCapacity", REVIEW, "PRIVATE", **altered)
        add("alteredCapacity", MISSING, None, **altered)
        receiver = {
            "receives": True,
            "undamaged": True,
            "demand": force(9000),
            "existing": force(9000),
            "retrofit": False,
        }
        base = {
            "gravityMember": True,
            "substantial": True,
            "retrofit": True,
            "proposed": force(10000),
            "demand": force(9900),
            "inventoryConfirmed": True,
            "receivers": [receiver],
        }
        for changes, state in [
            ({}, MET),
            ({"retrofit": False}, FAIL),
            ({"proposed": force(9899)}, FAIL),
            ({"proposed": force(9899, 1)}, REVIEW),
            ({"substantial": False}, outside),
            ({"inventoryConfirmed": False}, MISSING),
            ({"receivers": None}, MISSING),
            ({"receivers": [{"receives": False}]}, MET),
        ]:
            add("gravityRetrofit", state, **dict(base, **changes))
        for changes, state in [
            ({"existing": force(8999)}, FAIL),
            ({"existing": force(8999, 1)}, REVIEW),
            ({"undamaged": False}, REVIEW),
            ({"retrofit": True}, MISSING),
            ({"retrofit": True, "proposed": force(9000)}, MET),
            ({"retrofit": True, "proposed": force(8999)}, FAIL),
        ]:
            add(
                "gravityRetrofit",
                state,
                **dict(base, receivers=[receiver, dict(receiver, **changes)]),
            )
        for action in ("buildingReport", "buildingNotice"):
            report = query({"action": action, "facts": cases})
            self.assertNotIn("PRIVATE", json.dumps(report))
            rows = report["findings"]
            self.assertEqual([row["status"] for row in rows], expected)
            self.assertIn("receiving", rows[-1]["why"])
            if action == "buildingNotice":
                self.assertNotIn("9999", json.dumps(rows))
                self.assertNotIn("forcesN", json.dumps(rows))

    def test_interpretation_sources(self):
        inv = query({"action": "buildingInventory", "prefix": "BCD interpretation "})
        links = {name: r for r in inv["locators"] for name in r["rules"]}
        self.assertTrue(links)
        for check in inv["checks"]:
            if not check["provision"].startswith("BCD interpretation "):
                continue
            row = links[check["rule"]]
            self.assertEqual(row["identifier"], check["provision"])
            self.assertEqual(row["sha256"], check["sha256"])
            self.assertEqual(
                inv["sources"][row["source"]] + "#page=" + str(row["page"]),
                check["source"],
            )

    def test_structural_amendment_inventory(self):
        result = query(
            {"action": "buildingInventory", "discipline": "structural", "prefix": "34"}
        )
        entries = [
            r for r in result["locators"] if r["source"] == "BCD 25ossc-ch34-amendments"
        ]
        self.assertEqual([r["page"] for r in entries], [1, 1, 1, 1, 2, 2, 2])
        self.assertEqual(
            {key for r in entries for key in r["rules"]},
            {
                "snowRepair",
                "criticalRepair",
                "gravityRetrofit",
                "alteredCapacity",
                "gravityLoad",
                "roofLayerWeight",
            },
        )
        self.assertTrue(
            all(
                r["scope"] == "partial" and r["gap"] and len(r["sha256"]) == 64
                for r in entries
            )
        )
        self.assertEqual(
            [r["scope"] for r in result["locators"] if r["identifier"] == "3408.5.2"],
            ["partial", "source-locator"],
        )

    def test_gravity_trigger(self):
        base = {
            "rule": "gravityLoad",
            "edition": "2025 OSSC (April 2026)",
            "subject": "beam",
            "evidenceRef": "engineer",
            "unit": "N",
            "alterationSection": "3405.3.3",
            "scopeConfirmed": True,
            "exceptionsCleared": True,
            "coverageConfirmed": True,
            "existingLoadN": 20000,
            "existingErrorN": 0,
            "measured": 21000,
            "uncertainty": 0,
            "loadBasisConfirmed": True,
        }
        variants = [
            ({}, MET),
            ({"alterationSection": "3407.6.2"}, MET),
            ({"alterationSection": "3408.5.2"}, MET),
            ({"measured": 21001}, REVIEW),
            ({"measured": 21002, "uncertainty": 1}, REVIEW),
            ({"measured": 21001, "uncertainty": 1}, REVIEW),
            ({"existingErrorN": 1}, REVIEW),
            ({"existingErrorN": 1, "measured": 20998}, MET),
            ({"existingLoadN": 20001, "measured": 21001}, MET),
            ({"existingLoadN": 20001, "measured": 21002}, REVIEW),
            ({"existingLoadN": 0}, REVIEW),
            ({"measured": 0}, REVIEW),
            ({"existingErrorN": 20000}, REVIEW),
            ({"existingErrorN": None}, MISSING),
            ({"existingLoadN": None}, MISSING),
            ({"alterationSection": None}, MISSING),
            ({"alterationSection": "PRIVATE_SENTINEL"}, REVIEW),
            ({"loadBasisConfirmed": False}, MISSING),
            ({"exceptionsCleared": False}, REVIEW),
            ({"coverageConfirmed": False}, MISSING),
            ({"unit": "kg"}, REVIEW),
        ]
        facts = [dict(base, **changes) for changes, _ in variants]
        report = query({"action": "buildingReport", "facts": facts})["findings"]
        self.assertNotIn("PRIVATE_SENTINEL", json.dumps(report))
        self.assertEqual([f["status"] for f in report], [s for _, s in variants])
        self.assertEqual(
            [f["citation"] for f in report[:3]], ["3405.3.3", "3407.6.2", "3408.5.2"]
        )
        self.assertIn("exceeds", report[3]["why"])
        self.assertIn("straddle", report[5]["why"])
        self.assertIn("straddle", report[6]["why"])
        self.assertFalse(any("target" in f or "change" in f for f in report))

    def test_dedicated_limits(self):
        base = {
            "rule": "dedicatedHeight",
            "subject": "EP",
            "evidenceRef": "survey",
            "edition": "2026 OESC",
            "scopeConfirmed": True,
            "exceptionsCleared": True,
            "coverageConfirmed": True,
            "unit": "um",
            "unitBasis": "US",
            "currentKind": "AC",
            "systemVolts": 480,
            "footprintConfirmed": True,
            "systemsClassified": True,
            "installation": "indoor",
            "equipmentTopUm": 1800000,
            "structuralCeilingUm": 4000000,
            "probeUm": 4000000,
            "measured": 3628800,
            "uncertainty": 0,
        }
        cases = [
            ({}, MET),
            ({"measured": 3628799}, FAIL),
            ({"uncertainty": 1}, REVIEW),
            ({"measured": 3600000, "unitBasis": "SI"}, MET),
            ({"energizedService": False}, MET),
            ({"systemVolts": 1001}, REVIEW),
            ({"structuralCeilingUm": 3000000, "measured": 3000000}, MET),
            ({"structuralCeilingUm": 1700000}, REVIEW),
            ({"installation": "outdoor"}, REVIEW),
            (
                {
                    "installation": "outdoor",
                    "structuralCeilingUm": None,
                    "measured": 3600000,
                },
                FAIL,
            ),
            ({"probeUm": 3628799}, MISSING),
            ({"measured": 4000001}, REVIEW),
            ({"systemsClassified": False}, MISSING),
            ({"exceptionsCleared": False}, REVIEW),
        ]
        cases.extend(
            ({field: None}, MISSING)
            for field in base
            if field not in ("subject", "rule")
        )
        results = query(
            {"action": "building", "facts": [dict(base, **d) for d, _ in cases]}
        )["findings"]
        self.assertEqual([r["status"] for r in results], [s for _, s in cases])
        self.assertEqual(results[6]["spec"]["limit"], 3000000)
        self.assertIsNone(results[8]["spec"]["limit"])

    def test_electrical_passage_profiles(self):
        clear = {"widthUm": 609600, "heightUm": 1981200}
        wide = {"widthUm": 1000000, "heightUm": 1981199}
        high = {"widthUm": 609599, "heightUm": 2100000}
        base = {
            "rule": "openPassage",
            "subject": "panel",
            "unit": "routes",
            "unitBasis": "US",
            "currentKind": "AC",
            "systemVolts": 480,
            "edition": "2026 OESC",
            "scopeConfirmed": True,
            "coverageConfirmed": True,
            "exceptionsCleared": True,
            "evidenceRef": "survey",
            "footprintConfirmed": True,
            "profileErrorUm": 0,
            "routes": [[clear]],
            "leavesOpenConfirmed": True,
            "travelMilliDegrees": 90000,
            "travelErrorMilliDegrees": 0,
        }
        large = dict(
            base,
            rule="largeAccess",
            routes=[[clear], [clear]],
            singleEquipment=True,
            qualifyingDevices=True,
            ratedAmps=1200,
            twoEndsConfirmed=True,
            equipmentWidthUm=1828801,
            equipmentWidthErrorUm=0,
        )
        tests = [
            (base, MET),
            (dict(base, routes=[[wide, high]], measured=1), FAIL),
            (dict(base, routes=[[wide, clear, high]]), MET),
            (dict(base, routes=[[wide, high]], profileErrorUm=1), REVIEW),
            (dict(base, unitBasis="SI"), FAIL),
            (
                dict(
                    base,
                    unitBasis="SI",
                    routes=[[{"widthUm": 610000, "heightUm": 2000000}]],
                ),
                MET,
            ),
            (dict(base, routes=[[]]), MISSING),
            (dict(base, routes=None, measured=1, uncertainty=0), MISSING),
            (dict(base, travelMilliDegrees=89999), REVIEW),
            (dict(base, travelErrorMilliDegrees=1), REVIEW),
            (dict(base, leavesOpenConfirmed=False), MISSING),
            (dict(base, coverageConfirmed=False), MISSING),
            (large, MET),
            (dict(large, routes=[[clear], [wide, high]]), FAIL),
            (dict(large, routes=[[clear]]), MISSING),
            (dict(large, twoEndsConfirmed=False), MISSING),
            (dict(large, exceptionsCleared=False), REVIEW),
            (dict(large, singleEquipment=False), REVIEW),
            (dict(large, qualifyingDevices=False), "inapplicable"),
            (dict(large, ratedAmps=1199), "inapplicable"),
            (dict(large, ratedAmps=0), REVIEW),
            (dict(large, equipmentWidthUm=1828800), "inapplicable"),
            (dict(large, unitBasis="SI", equipmentWidthUm=1800000), "inapplicable"),
            (dict(large, unitBasis="SI", equipmentWidthUm=1800001), FAIL),
            (dict(large, equipmentWidthErrorUm=1), REVIEW),
            (dict(large, equipmentWidthErrorUm=None), MISSING),
        ]
        result = query({"action": "building", "facts": [f for f, _ in tests]})[
            "findings"
        ]
        self.assertEqual([r["status"] for r in result], [s for _, s in tests])
        self.assertEqual(result[1]["measured"], 0)
        self.assertIsNone(result[3]["measured"])
        self.assertEqual(result[13]["measured"], 1)

    def test_special_access(self):
        base = {
            "rule": "limitedShort",
            "subject": "opening",
            "unit": "um",
            "unitBasis": "US",
            "currentKind": "AC",
            "systemVolts": 208,
            "edition": "2026 OESC",
            "energizedService": True,
            "scopeConfirmed": True,
            "coverageConfirmed": True,
            "exceptionsCleared": True,
            "evidenceRef": "survey",
            "openingConfirmed": True,
            "limitedLocation": "ceiling",
            "locationRequired": True,
            "measured": 558800,
            "uncertainty": 0,
        }
        crawl = dict(base, limitedLocation="crawl", rule="limitedLong")
        rear = dict(
            base,
            rule="rearDepth",
            deadFront=True,
            otherAccess=True,
            rearWork="nonelectrical",
            footprintConfirmed=True,
            probeUm=1000000,
            measured=762000,
        )
        cases = [
            (base, MET),
            (dict(base, rule="limitedLong"), MET),
            (dict(base, unitBasis="SI"), FAIL),
            (dict(base, unitBasis="SI", measured=559000), MET),
            (dict(base, openingConfirmed=False), MISSING),
            (dict(base, locationRequired=False), "inapplicable"),
            (dict(base, locationRequired=None), MISSING),
            (dict(base, limitedLocation="other"), REVIEW),
            (dict(base, energizedService=None), MISSING),
            (crawl, FAIL),
            (dict(crawl, measured=762000), MET),
            (dict(crawl, measured=761999, uncertainty=1), REVIEW),
            (rear, MET),
            (dict(rear, measured=761999), FAIL),
            (dict(rear, measured=762000, uncertainty=1), REVIEW),
            (dict(rear, probeUm=760000), MISSING),
            (dict(rear, footprintConfirmed=None), MISSING),
            (dict(rear, deadFront=None), MISSING),
            (dict(rear, deadFront=False), REVIEW),
            (dict(rear, otherAccess=False), REVIEW),
            (dict(rear, rearWork="electrical"), REVIEW),
            (dict(rear, rearWork=None), MISSING),
        ]
        self.assertEqual(statuses([f for f, _ in cases]), [s for _, s in cases])

    def test_cleanout_limits(self):
        common = {
            "edition": "2026 OPSC",
            "unitBasis": "US",
            "scopeConfirmed": True,
            "coverageConfirmed": True,
            "exceptionsCleared": True,
            "subject": "CO",
            "evidenceRef": "survey",
            "uncertainty": 0,
            "unit": "um",
        }
        front = dict(
            common,
            rule="cleanoutFront",
            nominalSizeUm=50800,
            footprintConfirmed=True,
            measured=457200,
        )
        si = dict(front, unitBasis="SI", nominalSizeUm=50000, measured=457000)
        ext = dict(
            common,
            rule="cleanoutExtension",
            straightConfirmed=True,
            twoWayConfirmed=True,
            measured=914400,
        )
        route = dict(
            common,
            rule="cleanoutPath",
            footprintConfirmed=True,
            routes=[
                [
                    {"widthUm": 762000, "heightUm": 457199},
                    {"widthUm": 761999, "heightUm": 457200},
                ]
            ],
            profileErrorUm=0,
        )
        route["unit"] = "routes"
        cases = [
            front,
            dict(front, nominalSizeUm=50801),
            dict(front, nominalSizeUm=None),
            dict(front, uncertainty=1),
            si,
            dict(si, nominalSizeUm=50001),
            dict(si, nominalSizeUm=51000, measured=610000),
            ext,
            dict(ext, measured=914401),
            dict(ext, unitBasis="SI"),
            dict(ext, twoWayConfirmed=False),
            dict(ext, straightConfirmed=None),
            route,
            dict(route, profileErrorUm=1),
            dict(route, unitBasis="SI"),
            dict(route, unitBasis=None),
        ]
        result = query({"action": "building", "facts": cases})["findings"]
        self.assertEqual(
            [r["status"] for r in result],
            [
                MET,
                FAIL,
                MISSING,
                REVIEW,
                MET,
                FAIL,
                MET,
                MET,
                FAIL,
                FAIL,
                REVIEW,
                MISSING,
                FAIL,
                REVIEW,
                FAIL,
                MISSING,
            ],
        )
        self.assertEqual(result[14]["spec"]["heightUm"], 457200)
        self.assertEqual(result[4]["spec"]["limit"], 457000)
        self.assertIsNone(result[2]["spec"]["limit"])

    def test_plate_limits(self):
        shield = {
            "rule": "shieldThickness",
            "edition": "2025 OMSC",
            "unitBasis": "SI",
            "unit": "nm",
            "scopeConfirmed": True,
            "coverageConfirmed": True,
            "exceptionsCleared": True,
            "subject": "pipe",
            "evidenceRef": "site",
            "uncertainty": 0,
            "pipeMaterial": "plastic",
            "penetrationConfirmed": True,
            "concealed": True,
            "nearestEdgeConfirmed": True,
            "edgeDistanceUm": 31999,
            "edgeErrorUm": 0,
            "steelConfirmed": True,
            "projectionConfirmed": True,
            "measured": 1460500,
        }
        nail = dict(
            shield,
            rule="nailThickness",
            edition="2026 OPSC",
            unitBasis="US",
            edgeDistanceUm=25399,
            exposedFace=True,
            measured=1214120,
        )
        ext = dict(
            shield, rule="shieldExtension", memberKind="top", unit="um", measured=50800
        )
        outside = "inapplicable"
        tests = [
            (shield, MET),
            (dict(shield, edgeDistanceUm=32000), outside),
            (dict(shield, edgeErrorUm=1), REVIEW),
            (dict(shield, edgeDistanceUm=32001, edgeErrorUm=1), outside),
            (dict(shield, unitBasis="US", edgeDistanceUm=31750), outside),
            (dict(shield, pipeMaterial="castIron"), outside),
            (dict(shield, concealed=False), outside),
            (dict(shield, pipeMaterial="unclassified"), REVIEW),
            (dict(shield, nearestEdgeConfirmed=False), MISSING),
            (dict(shield, measured=1460499), FAIL),
            (dict(shield, uncertainty=1), REVIEW),
            (ext, FAIL),
            (dict(ext, memberKind=None), MISSING),
            (dict(ext, unitBasis="US", edgeDistanceUm=31749), MET),
            (nail, MET),
            (dict(nail, edgeDistanceUm=25400), REVIEW),
            (dict(nail, edgeDistanceUm=25401), outside),
            (dict(nail, edgeDistanceUm=25401, edgeErrorUm=1), REVIEW),
            (dict(nail, measured=1214119), FAIL),
            (dict(nail, unitBasis="SI", measured=1200000), MET),
            (dict(nail, exposedFace=None), MISSING),
            (dict(nail, steelConfirmed=None), MISSING),
            (dict(nail, rule="nailExtension", unit="um", measured=38099), FAIL),
        ]
        results = query({"action": "building", "facts": [f for f, _ in tests]})[
            "findings"
        ]
        for r, (case, status) in zip(results, tests):
            self.assertEqual(r["status"], status, case)
            if status in (outside, MISSING):
                self.assertIsNone(r["spec"]["limit"])
        report = query(
            {"action": "buildingReport", "facts": [dict(nail, measured=1200000)]}
        )["findings"][0]
        self.assertEqual(report["change"], "Increase by 0.01412 mm")

    def test_interfaces(self):
        cases, expected = [], []

        def add(rule, edition, status, **kw):
            record = {
                "recordRef": "PRIVATE-1",
                "recordConfirmed": True,
                "regulated": True,
                "inventoryConfirmed": True,
                "governingEdition": edition,
                "reviewEdition": edition,
                "reviewRef": "PRIVATE-2",
            }
            record.update(kw)
            cases.append(
                {
                    "subject": "PRIVATE-3",
                    "evidenceRef": "PRIVATE-4",
                    "edition": "2025 OMSC",
                    "coverageConfirmed": True,
                    "scopeConfirmed": True,
                    "exceptionsCleared": True,
                    "rule": rule,
                    "unit": "determination",
                    "measured": 1,
                    "uncertainty": 0,
                    "interfaceReview": record,
                }
            )
            expected.append(status)

        outside = "inapplicable"
        power = {
            "medium": "CABLE",
            "system": "ELECTRICAL",
            "flow": "SINK",
            "peerMedium": "CABLE",
            "peerSystem": "ELECTRICAL",
            "peerFlow": "SOURCE",
            "service": "power",
            "accepted": True,
        }

        def electrical(status, **opts):
            params = {
                "ports": [power],
                "hasWiring": True,
                "hasControls": False,
                "wiringAccepted": True,
            }
            params.update(opts)
            add("electricalInterface", "2026 OESC", status, **params)

        electrical(MET)
        for key, value in (
            ("recordConfirmed", False),
            ("recordRef", " "),
            ("regulated", None),
            ("inventoryConfirmed", False),
            ("ports", None),
            ("reviewEdition", None),
            ("reviewRef", "  "),
            ("hasWiring", None),
            ("wiringAccepted", None),
        ):
            electrical(MISSING, **{key: value})
        electrical(REVIEW, hasWiring=False)
        electrical(REVIEW, reviewEdition="2023 OESC")
        electrical(REVIEW, governingEdition="2023 OESC", reviewEdition="2023 OESC")
        electrical(FAIL, ports=[power, dict(power, accepted=False)])
        electrical(FAIL, ports=[], hasControls=True, controlsAccepted=False)
        electrical(MISSING, ports=[dict(power, accepted=None)])
        for difference in (
            {"peerMedium": "PIPE"},
            {"peerFlow": "SINK"},
            {"peerSystem": "CONTROL"},
            {"service": "PRIVATE"},
            {"service": "control"},
        ):
            electrical(REVIEW, ports=[dict(power, **difference)])
        electrical(outside, regulated=False)
        electrical(outside, ports=[], hasWiring=False)
        water = dict(
            power,
            medium="PIPE",
            peerMedium="PIPE",
            system="WATERSUPPLY",
            peerSystem="WATERSUPPLY",
            service="potable",
        )
        add("plumbingInterface", "2026 OPSC", MET, ports=[water, power])
        add("plumbingInterface", "2026 OPSC", FAIL, ports=[dict(water, accepted=False)])
        add(
            "plumbingInterface",
            "2026 OPSC",
            outside,
            ports=[dict(water, service="nonpotable")],
        )
        gas = dict(water, system="GAS", peerSystem="GAS", service="fuelGas")
        for status, changes in [
            (MET, {}),
            (REVIEW, {"gasPiping": False}),
            (FAIL, {"gasApproval": False}),
            (MISSING, {"gasInstallation": None}),
            (FAIL, {"gasInstallation": False, "ports": [], "gasPiping": False}),
        ]:
            args = {
                "ports": [gas],
                "gasEquipment": False,
                "gasVenting": True,
                "gasPiping": True,
                "gasApproval": True,
                "gasInstallation": True,
            }
            args.update(changes)
            add("gasInterface", "2025 OMSC", status, **args)
        add(
            "hvacEnergy",
            "2025 OEESC",
            MET,
            hvac=True,
            energyDesign=True,
            energyInstallation=True,
        )
        add(
            "hvacEnergy",
            "2025 OEESC",
            FAIL,
            hvac=True,
            energyDesign=True,
            energyInstallation=False,
        )
        add("hvacEnergy", "2025 OEESC", outside, hvac=False)
        for walls, status in [
            ([True, True], MET),
            ([True, False], FAIL),
            ([], MISSING),
            (None, MISSING),
        ]:
            add(
                "rodentEntry",
                "2025 OSSC",
                status,
                foodOrFeedUse=True,
                walls=walls,
                buildingProtected=True,
            )
        add("rodentEntry", "2025 OSSC", MISSING, occupiedUse=False)
        add("rodentEntry", "2025 OSSC", outside, occupiedUse=False, foodOrFeedUse=False)
        for action in ["buildingNotice", "buildingReport"]:
            report = query({"action": action, "facts": cases})
            self.assertNotIn("PRIVATE", json.dumps(report))
            self.assertEqual([r["status"] for r in report["findings"]], expected)

    def test_service_access(self):
        cases, expected = [], []

        def add(rule, status, location="attic", basis="SI", **kw):
            record = {"recordRef": "PRIVATE-REVIEW", "recordConfirmed": True}
            record.update(kw)
            cases.append(
                {
                    "subject": "PRIVATE-EQUIPMENT",
                    "evidenceRef": "PRIVATE-SOURCE",
                    "edition": "2025 OMSC",
                    "scopeConfirmed": True,
                    "exceptionsCleared": True,
                    "coverageConfirmed": True,
                    "unit": "determination",
                    "rule": rule,
                    "unitBasis": basis,
                    "applianceLocation": location,
                    "measured": 1,
                    "uncertainty": 0,
                    "accessReview": record,
                }
            )
            expected.append(status)

        plans = [
            {
                "operation": op,
                "feasible": True,
                "disablesRating": False,
                "removesConstruction": False,
                "removesAppliance": False,
                "removesVenting": False,
                "removesUnrelatedPipe": False,
                "removesUnrelatedDuct": False,
            }
            for op in ["inspection", "service", "repair", "replacement"]
        ]
        add("serviceDisruption", MET, plans=plans)
        add("serviceDisruption", MISSING, plans=plans[1:], alternativesComplete=True)
        add(
            "serviceDisruption",
            MISSING,
            plans=plans + [dict(plans[0], operation="PRIVATE")],
        )
        for key in list(plans[0])[1:]:
            rejected = plans[:3] + [dict(plans[3], **{key: key != "feasible"})]
            add("serviceDisruption", FAIL, plans=rejected, alternativesComplete=True)
            add("serviceDisruption", REVIEW, plans=rejected)
            add(
                "serviceDisruption",
                MET,
                plans=rejected + [plans[3]],
                alternativesComplete=True,
            )

        def electrical(status, **kw):
            e = {
                "locationsConfirmed": True,
                "connectionsConfirmed": True,
                "electricalReview": True,
                "nearbyLights": [True, False],
                "switchesAtOpening": [True, False],
                "controls": [[0], [1]],
                "nearbyOutlets": [True],
            }
            e.update(kw)
            add("atticElectrical", status, electrical=e)

        electrical(MET)
        electrical(FAIL, controls=[[1], [0]])
        electrical(MET, controls=[[1, 0], []])
        electrical(FAIL, nearbyOutlets=[])
        electrical(FAIL, nearbyLights=[], controls=[[], []])
        electrical(FAIL, electricalReview=False)
        electrical(MISSING, controls=[[5], []])
        electrical(MISSING, controls=[[0]])
        electrical(MISSING, connectionsConfirmed=False)
        electrical(MISSING, locationsConfirmed=False)
        electrical(MISSING, electricalReview=None)
        add("atticElectrical", "inapplicable", location="underfloor")

        def path(status, location="attic", basis="SI", **kw):
            dwelling = location == "room"
            p = {
                "largestConfirmed": True,
                "orientationConfirmed": True,
                "transferConfirmed": True,
                "openingHorizontal": not dwelling,
                "bodyWidthUm": 600000,
                "bodyHeightUm": 1000000,
                "bodyDepthUm": 700000,
                "routeWidthUm": 610000,
                "routeHeightUm": 1000000,
                "openingWidthUm": 610000,
                "openingOtherUm": 1000000 if dwelling else 700000,
                "errorUm": 0,
                "accessOpen": True,
                "level": True,
                "serviceSideConfirmed": True,
                "serviceDepthUm": 762000,
                "serviceHeightUm": 1000000,
            }
            p.update(kw)
            add(
                "dwellingAccess" if dwelling else "removalFit",
                status,
                location,
                basis,
                path=p,
                dwellingEligible=True,
            )

        path(MET)
        path(MET, "underfloor")
        path(REVIEW, errorUm=1)
        path(FAIL, openingOtherUm=699998, errorUm=1)
        path(FAIL, routeHeightUm=999999)
        path(FAIL, openingHorizontal=False)
        path(FAIL, openingWidthUm=599999, routeWidthUm=599999)
        path(MISSING, largestConfirmed=False)
        path(MISSING, orientationConfirmed=False)
        path(MISSING, transferConfirmed=None)
        path(MET, "room")
        path(MISSING, "room", accessOpen=False)
        path(MISSING, "room", serviceSideConfirmed=False)
        path(FAIL, "room", level=False)
        path(FAIL, "room", serviceHeightUm=999999)
        path(FAIL, "room", bodyHeightUm=650000, serviceHeightUm=761999)
        path(FAIL, "room", serviceDepthUm=761999)
        path(FAIL, "room", routeWidthUm=609600)
        path(MET, "room", "US", routeWidthUm=609600)
        path(REVIEW, "room", "US", routeWidthUm=609599, errorUm=1)
        add("dwellingAccess", "inapplicable", location="room", dwellingEligible=False)
        self.assertEqual(statuses(cases), expected)
        rows = query({"action": "buildingReport", "facts": cases})["findings"]
        self.assertNotIn("PRIVATE", json.dumps(rows))
        self.assertTrue(
            any(
                r.get("corrections")
                == [
                    {
                        "dimension": "hatch depth",
                        "measured": "699.998 mm",
                        "target": "700.001 mm",
                        "increase": "0.003 mm",
                    }
                ]
                for r in rows
            )
        )
        for row in rows:
            if row["status"] != FAIL:
                self.assertNotIn("corrections", row)

    def test_installation_reviews(self):
        cases, expected = [], []
        outside = "inapplicable"

        def add(rule, status, **kw):
            record = {"recordRef": "PRIVATE-REVIEW", "recordConfirmed": True}
            record.update(kw)
            cases.append(
                {
                    "subject": "PRIVATE-EQUIPMENT",
                    "evidenceRef": "PRIVATE-SOURCE",
                    "edition": "2025 OMSC",
                    "scopeConfirmed": True,
                    "exceptionsCleared": True,
                    "coverageConfirmed": True,
                    "unit": "um" if rule == "combustibleGap" else "determination",
                    "rule": rule,
                    "measured": 999999,
                    "uncertainty": 0,
                    "installationReview": record,
                }
            )
            expected.append(status)

        for status, on_site in [(MET, True), (FAIL, False), (MISSING, None)]:
            add(
                "installationTerms",
                status,
                approvalTerms=True,
                listingTerms=True,
                manualTerms=True,
                otherCodeTerms=True,
                manualOnSite=on_site,
            )
        add("garageSeparation", outside, fuelFired=False)
        add("garageSeparation", outside, parkingConnection=False)
        for n, vestibule, elevated, exc, status in [
            (1, None, True, False, MET),
            (2, None, True, False, MISSING),
            (1, False, True, False, MET),
            (1, False, False, False, FAIL),
            (1, False, None, False, MISSING),
            (2, True, None, False, MET),
            (2, False, True, False, FAIL),
            (0, False, False, True, outside),
            (3, True, True, False, REVIEW),
            (0, False, False, None, MISSING),
        ]:
            add(
                "garageSeparation",
                status,
                fuelFired=True,
                parkingConnection=True,
                garageException=exc,
                doorways=n,
                vestibule=vestibule,
                elevatedSources=elevated,
            )
        for hazard, status in [(None, MISSING), (False, MET), (True, FAIL)]:
            add(
                "ignitionZone",
                status,
                ignitionSource=True,
                restrictedArea=True,
                openHazard=hazard,
            )
        for method, status in [
            (None, MISSING),
            ("natural", MET),
            ("mechanical", MET),
            ("engineered", MET),
            ("PRIVATE", MISSING),
            ("absent", FAIL),
        ]:
            add(
                "hydrogenInstallation",
                status,
                hydrogen=True,
                garageScope=True,
                listingTerms=True,
                manualTerms=True,
                ventilationPath=method,
            )
        add("plantProtection", FAIL, plantRoom=True, buildingProtection=False)
        add("plantProtection", MISSING, plantRoom=True)
        add("areaMarking", outside, remoteService=False)
        add(
            "areaMarking",
            MET,
            remoteService=True,
            permanentMark=True,
            uniqueAsset=True,
            identifiesAreas=True,
            markingApproved=True,
        )

        def gap(distance, exact=True):
            return {"distanceUm": distance, "exactSweep": exact}

        def compare(status, **kw):
            c = {
                "listingUm": 350000,
                "manualUm": 300000,
                "codeUm": 0,
                "reduction": False,
                "sameBasis": True,
                "inventoryConfirmed": True,
                "unrestrictedMotion": True,
                "errorUm": 1,
                "gaps": [gap(350000)],
            }
            c.update(kw)
            add("combustibleGap", status, heatProducing=True, clearance=c)

        compare(MET, errorUm=0)
        compare(REVIEW)
        compare(REVIEW, gaps=[gap(349999)])
        compare(MET, gaps=[gap(350001, False)])
        compare(REVIEW, gaps=[gap(120000, False), gap(410000)])
        compare(FAIL, gaps=[gap(120000, False), gap(349998)])
        compare(FAIL, manualUm=370000)
        compare(FAIL, codeUm=360000)
        compare(REVIEW, reduction=True)
        compare(REVIEW, sameBasis=False)
        compare(MISSING, gaps=[])
        compare(MISSING, unrestrictedMotion=False)
        compare(MISSING, inventoryConfirmed=False)
        for field in [
            "listingUm",
            "manualUm",
            "codeUm",
            "errorUm",
            "sameBasis",
            "reduction",
            "gaps",
        ]:
            compare(MISSING, **{field: None})
        add("combustibleGap", outside, heatProducing=False)
        add(
            "plantProtection",
            MISSING,
            plantRoom=True,
            buildingProtection=True,
            recordConfirmed=False,
        )
        self.assertEqual(statuses(cases), expected)
        result = query({"action": "buildingReport", "facts": cases})
        self.assertNotIn("PRIVATE", json.dumps(result))
        self.assertIn("availability", result["findings"][1]["why"])
        self.assertTrue(any("349.998 mm" in f["why"] for f in result["findings"]))

    def test_location_reviews(self):
        inside = {"marginUm": 10, "overlapUm": 100}
        away = {"marginUm": -100, "overlapUm": -10}
        outside = "inapplicable"
        cases, expected = [], []

        def add(
            rule, status, use="ordinary", *, source="outdoor", host=None, **changes
        ):
            room = {
                "roomUse": use,
                "body": inside,
                "intakes": [away],
                "dedicated": False,
            }
            room.update(host or {})
            record = {
                "recordRef": "PRIVATE-REF",
                "recordConfirmed": True,
                "kind": "boiler",
                "fuel": "other",
                "directVent": False,
                "directAirPath": True,
                "errorUm": 10,
                "intakeCount": 1,
                "rooms": [room, {"roomUse": source, "body": away, "intakes": [inside]}],
            }
            record.update(changes)
            cases.append(
                {
                    "subject": "PRIVATE-ID",
                    "evidenceRef": "PRIVATE-SOURCE",
                    "rule": rule,
                    "edition": "2025 OMSC",
                    "scopeConfirmed": True,
                    "exceptionsCleared": True,
                    "unit": "determination",
                    "coverageConfirmed": True,
                    "measured": 1,
                    "uncertainty": 0,
                    "locationReview": record,
                }
            )
            expected.append(status)

        for patch in [
            {"recordRef": ""},
            {"recordConfirmed": False},
            {"errorUm": None},
            {"rooms": []},
            {"rooms": [{"roomUse": "shaft"}]},
        ]:
            add("shaftIntrusion", MISSING, **patch)
        add("shaftIntrusion", REVIEW, "PRIVATE-USE")
        add("shaftIntrusion", MET, source="shaft")
        add("shaftIntrusion", REVIEW, source="shaft", errorUm=11)
        for depth, status in [
            (-10, MET),
            (-9, REVIEW),
            (0, REVIEW),
            (10, REVIEW),
            (11, FAIL),
        ]:
            add(
                "shaftIntrusion",
                status,
                "shaft",
                host={"body": {"marginUm": -50, "overlapUm": depth}},
            )
        add(
            "outdoorLocation",
            REVIEW,
            "outdoor",
            errorUm=11,
            outdoorListed=True,
            outdoorLabeled=True,
        )
        add(
            "outdoorLocation",
            REVIEW,
            "outdoor",
            rooms=[{"roomUse": "outdoor", "body": inside}] * 2,
        )
        add("locationConditions", MET, locationConditions=True, otherLocationRules=True)
        add(
            "locationConditions",
            FAIL,
            locationConditions=False,
            otherLocationRules=True,
        )
        add("locationConditions", MISSING, locationConditions=True)
        add("hazardLocation", outside, host={"hazardous": False})
        add("hazardLocation", MISSING)
        add("damageBarrier", outside, damageExposure=False)
        add("outdoorLocation", outside)
        for v, status in [(None, MISSING), (True, MET), (False, FAIL)]:
            add(
                "hazardLocation",
                status,
                host={"hazardous": True},
                hazardApproved=True,
                hazardListed=v,
            )
            add(
                "hazardLocation",
                status,
                host={"hazardous": True},
                hazardApproved=v,
                hazardListed=True,
            )
            add("damageBarrier", status, damageExposure=True, approvedBarrier=v)
            for use in ["storageCloset", "closet", "alcove"]:
                for kind in ["boiler", "furnace"]:
                    add("enclosureListing", status, use, kind=kind, enclosureListed=v)
            add(
                "outdoorLocation",
                status,
                "outdoor",
                outdoorListed=True,
                outdoorLabeled=v,
            )
            add(
                "outdoorLocation",
                status,
                "outdoor",
                outdoorListed=v,
                outdoorLabeled=True,
            )
            add("careAppliance", status, host={"careCondition": True}, careVerified=v)
            add(
                "careAppliance",
                status,
                host={"careCondition": True},
                kind="fireplace",
                fuel="none",
                careVerified=v,
                intakeCount=0,
            )
        add("careAppliance", outside, host={"careCondition": False})
        add(
            "careAppliance",
            outside,
            host={"careCondition": True},
            fuel="none",
            intakeCount=0,
        )
        add("enclosureListing", outside, "alcove", kind="appliance")
        add("fuelRoom", outside, "sleeping", fuel="none", intakeCount=0)
        add("fuelRoom", REVIEW, "sleeping", fuel="none")
        add("fuelRoom", REVIEW, "sleeping", fuel="PRIVATE-FUEL")
        add("fuelRoom", MISSING, "sleeping", intakeCount=0)
        add("fuelRoom", MISSING, "sleeping", intakeCount=2)
        add("combustionSource", MISSING, host={"intakes": None})
        add("combustionSource", REVIEW, host={"intakes": [inside]})
        for use in ["sleeping", "bathroom", "toilet", "storageCloset", "surgical"]:
            add("fuelRoom", FAIL, use)
            add("combustionSource", MET, use)
            add("fuelRoom", MET, source=use)
            add("combustionSource", FAIL, source=use, directVent=True)
            add("fuelRoom", outside, use, directVent=True)
            add("fuelRoom", FAIL, use, directVent=True, directAirPath=False)
            add("fuelRoom", MISSING, use, directVent=None)
            add("fuelRoom", MISSING, use, directVent=True, directAirPath=None)
            add(
                "combustionSource",
                outside,
                source=use,
                fuel="solid",
                manufacturerAir=True,
            )
            add("combustionSource", MISSING, source=use, fuel="solid")
            add(
                "combustionSource",
                FAIL,
                source=use,
                fuel="solid",
                manufacturerAir=False,
            )
        good = {"solid": True, "weatherStripped": True, "approvedCloser": True}
        for doors, status in [(None, MISSING), ([], MISSING), ([good, good], outside)]:
            add(
                "fuelRoom",
                status,
                "sleeping",
                host={"dedicated": True, "doors": doors},
                chapter7Air=True,
            )
        for key in good:
            for v, status in [(None, MISSING), (False, FAIL)]:
                add(
                    "fuelRoom",
                    status,
                    "sleeping",
                    chapter7Air=True,
                    host={"dedicated": True, "doors": [good, {**good, key: v}]},
                )
        add(
            "fuelRoom",
            FAIL,
            "sleeping",
            chapter7Air=False,
            host={"dedicated": True, "doors": [good]},
        )
        add(
            "fuelRoom",
            FAIL,
            "sleeping",
            source="ordinary",
            chapter7Air=True,
            host={"dedicated": True, "doors": [good]},
        )
        for action in ("buildingReport", "buildingNotice"):
            rows = query({"action": action, "facts": cases})["findings"]
            self.assertEqual([row["status"] for row in rows], expected)
            encoded = json.dumps(rows)
            self.assertNotIn("PRIVATE", encoded)
            if action == "buildingNotice":
                self.assertNotRegex(encoded, "failedIntakes|marginUm|overlapUm")
            else:
                self.assertIn('"failedIntakes": [1]', encoded)

    def test_structure_reviews(self):
        facts, expected = [], []
        outside = "inapplicable"

        def check(rule, status, **updates):
            record = {
                "recordRef": "PRIVATE-REF",
                "recordConfirmed": True,
                "framing": "wood",
                "truss": True,
                "operation": "cut",
            }
            record.update(updates)
            facts.append(
                {
                    "subject": "PRIVATE-ID",
                    "evidenceRef": "PRIVATE-SOURCE",
                    "rule": rule,
                    "edition": "2025 OMSC",
                    "scopeConfirmed": True,
                    "exceptionsCleared": True,
                    "unit": "determination",
                    "coverageConfirmed": True,
                    "measured": 1,
                    "uncertainty": 0,
                    "structureReview": record,
                }
            )
            expected.append(status)

        for change in (
            {"recordConfirmed": False},
            {"recordRef": " "},
            {"framing": None},
            {"operation": None},
            {"truss": None},
        ):
            check(
                "structureSafety",
                MISSING,
                noWeakening=True,
                finalConditionSafe=True,
                **change,
            )
        for change in (
            {"framing": "PRIVATE"},
            {"operation": "PRIVATE"},
            {"framing": "assembly"},
            {"framing": "coldNonstructural"},
            {"operation": "none", "openings": [{}]},
        ):
            check(
                "structureSafety",
                REVIEW,
                noWeakening=True,
                finalConditionSafe=True,
                **change,
            )
        check("structureSafety", MET, operation="none", noWeakening=True)
        check("structureSafety", MISSING, operation="replacement", noWeakening=True)
        check("structureSafety", FAIL, noWeakening=True, finalConditionSafe=False)
        check("structureSafety", FAIL, noWeakening=False, finalConditionSafe=True)
        check("structureSafety", MET, noWeakening=True, finalConditionSafe=True)
        check("assemblyProtection", MISSING)
        check("assemblyProtection", outside, openings=[])
        good = {"penetration": True, "chapter7Protected": True}
        bad = {"penetration": True, "chapter7Protected": False}
        for floor, rated, status in [
            (True, None, FAIL),
            (None, True, FAIL),
            (False, True, FAIL),
            (True, False, FAIL),
            (False, False, outside),
            (False, None, MISSING),
            (None, False, MISSING),
        ]:
            check(
                "assemblyProtection",
                status,
                openings=[good, bad],
                floorCeiling=floor,
                ratingRequired=rated,
            )
        for openings, status in [
            ([good, good], MET),
            ([{}, bad], MISSING),
            ([{"penetration": False}], outside),
            ([good, {"penetration": True}], MISSING),
            ([good, {"penetration": False}, bad, bad], FAIL),
        ]:
            check("assemblyProtection", status, openings=openings, ratingRequired=True)
        for framing in ("wood", "composite", "glulam", "iJoist"):
            check("woodAlteration", MISSING, framing=framing)
            check("woodAlteration", FAIL, framing=framing, woodFramingVerified=False)
            check("woodAlteration", MET, framing=framing, woodFramingVerified=True)
            for maker, design, expected_status in [
                (None, True, MET),
                (True, None, MET),
                (True, False, MET),
                (False, True, MET),
                (False, False, FAIL),
                (False, None, MISSING),
                (None, False, MISSING),
            ]:
                check(
                    "engineeredWood",
                    expected_status,
                    framing=framing,
                    truss=framing == "wood",
                    manufacturerPermits=maker,
                    designerConsidered=design,
                )
        check("engineeredWood", outside, truss=False)
        check("engineeredWood", outside, operation="splice")
        for operation in ("notch", "splice", "other", "bore"):
            check(
                "trussApproval", MISSING, operation=operation, manufacturerPermits=True
            )
            check(
                "trussApproval",
                FAIL,
                operation=operation,
                writtenConcurrence=True,
                designerApproval=False,
            )
            check(
                "trussApproval",
                FAIL,
                operation=operation,
                writtenConcurrence=False,
                designerApproval=True,
            )
            check(
                "trussApproval",
                MET,
                operation=operation,
                writtenConcurrence=True,
                designerApproval=True,
            )
        check("trussApproval", outside, truss=False)
        check("trussApproval", outside, operation="none")
        load = {
            "addedLoadsN": [650, 450],
            "availableN": 1100,
            "loadAdded": True,
            "basisConfirmed": True,
            "capacityVerified": True,
        }
        for patch, status in [
            ({}, MET),
            ({"operation": "none"}, MET),
            ({"truss": False}, outside),
            ({"loadAdded": False, "addedLoadsN": []}, outside),
            ({"loadAdded": False}, REVIEW),
            ({"addedLoadsN": [0]}, REVIEW),
            ({"addedLoadsN": []}, MISSING),
            ({"addedLoadsN": None}, MISSING),
            ({"capacityVerified": None}, MISSING),
            ({"capacityVerified": False}, FAIL),
            ({"availableN": 1099}, FAIL),
            ({"availableN": 1101}, MET),
            ({"availableN": None}, MISSING),
            ({"basisConfirmed": False}, MISSING),
        ]:
            check("trussLoad", status, **{**load, **patch})
        for framing, field, wrong in (
            ("coldStructural", "s240Verified", "s220Verified"),
            ("coldNonstructural", "s220Verified", "s240Verified"),
        ):
            for v, status in ((None, MISSING), (False, FAIL), (True, MET)):
                check(
                    "coldFormedCut",
                    status,
                    framing=framing,
                    truss=False,
                    **{field: v, wrong: True},
                )
            check("steelAlteration", outside, framing=framing, truss=False)
        check("coldFormedCut", outside, framing="steel")
        for v, status in ((None, MISSING), (False, FAIL), (True, MET)):
            check("steelAlteration", status, framing="steel", designerPrescribed=v)
        for action in ("buildingReport", "buildingNotice"):
            rows = query({"action": action, "facts": facts})["findings"]
            self.assertEqual([r["status"] for r in rows], expected)
            raw = json.dumps(rows)
            self.assertNotIn("PRIVATE", raw)
            if action == "buildingNotice":
                self.assertNotRegex(raw, r"1100|1099|failedOpenings|addedLoadsN")
            else:
                self.assertIn("1100 N against 1099 N", raw)
                self.assertIn('"failedOpenings": [3, 4]', raw)

    def test_pipe_supports(self):
        examples, expected = [], []
        outside = "inapplicable"

        def add(status, rule="pipeSpacing", **data):
            run = rule in ("pipeSpacing", "pipeGuides", "pipeContinuous")
            item = {
                "rule": rule,
                "subject": "PRIVATE-ID",
                "edition": "2025 OMSC",
                "evidenceRef": "PRIVATE-REF",
                "scopeConfirmed": True,
                "coverageConfirmed": True,
                "exceptionsCleared": True,
                "unit": "um" if rule == "pipeSpacing" else "determination",
                "measured": 0,
                "uncertainty": 0,
            }
            record = {"recordConfirmed": True}
            if run:
                record.update(
                    method="table",
                    material="steelPipe",
                    vertical=False,
                    lengthUm=100000,
                    stationsUm=[0, 100000],
                    stationErrorUm=0,
                )
            record.update(data)
            item["pipeRun" if run else "pipeSupport"] = record
            examples.append(item)
            expected.append(status)

        # Exercise each material, both orientations and exact transitions in the size branches.
        for material in (
            "abs",
            "pvc",
            "aluminum",
            "lead",
            "castIron",
            "copperPipe",
            "steelPipe",
            "copperTube",
            "steelTube",
            "cpvc",
            "pex",
            "peRt",
            "pp",
        ):
            for vertical in (False, True):
                data = {
                    "material": material,
                    "vertical": vertical,
                    "tenFootLengths": False,
                    "nominalMilliInch": 1000,
                }
                if material == "lead" and not vertical:
                    add(outside, **data)
                    continue
                if vertical:
                    inches = (
                        48
                        if material == "lead"
                        else (
                            180
                            if material in ("aluminum", "steelPipe", "castIron")
                            else 120
                        )
                    )
                elif material in ("steelPipe", "copperPipe"):
                    inches = 144
                elif material in ("steelTube", "copperTube"):
                    inches = 96
                else:
                    inches = {
                        "abs": 48,
                        "pvc": 48,
                        "cpvc": 36,
                        "aluminum": 120,
                        "castIron": 60,
                    }.get(material, 32)
                limit = inches * 25400
                for delta, status in [(0, MET), (1, FAIL)]:
                    add(
                        status,
                        **data,
                        lengthUm=limit + delta,
                        stationsUm=[0, limit + delta],
                    )
        for material in ("cpvc", "pex", "pp", "peRt"):
            for size, status in [
                (None, MISSING),
                (0, REVIEW),
                (1000, FAIL),
                (1001, REVIEW),
                (1249, REVIEW),
                (1250, MET),
            ]:
                add(
                    status,
                    material=material,
                    nominalMilliInch=size,
                    lengthUm=1219200,
                    stationsUm=[0, 1219200],
                )
        add(MISSING, material="castIron")
        for length, status in [(3048000, MET), (3048001, FAIL)]:
            add(
                status,
                material="castIron",
                tenFootLengths=True,
                lengthUm=length,
                stationsUm=[0, length],
            )
        for delta, status in [
            (-2, MET),
            (-1, REVIEW),
            (0, REVIEW),
            (2, REVIEW),
            (3, FAIL),
        ]:
            last = 3657600 + delta
            add(
                status,
                stationErrorUm=1,
                lengthUm=last + 5000,
                stationsUm=[0, 5000, 5000 + last],
            )
        add(MISSING, recordConfirmed=False)
        add(REVIEW, method="sp58")
        add(MISSING, method=None)
        add(REVIEW, material="synthetic")
        add(MISSING, vertical=None)
        add(MISSING, stationErrorUm=None)
        for xs, status in [
            ([], MISSING),
            ([0], MISSING),
            ([1000, 100000], MISSING),
            ([0, 90000], MISSING),
            ([0, 100, 100, 100000], REVIEW),
            ([0, 2, 100000], REVIEW),
            ([0, 90000, 89000, 100000], REVIEW),
        ]:
            add(status, stationsUm=xs, stationErrorUm=1)
        for continuous, status in [(None, MISSING), (True, MET), (False, FAIL)]:
            add(
                status,
                "pipeContinuous",
                material="lead",
                continuous=continuous,
                stationsUm=None,
            )
        add(outside, "pipeContinuous", material="lead", vertical=True)
        for guides, status in [
            ([], MISSING),
            ([True, False], FAIL),
            ([True, True], MET),
        ]:
            add(
                status,
                "pipeGuides",
                material="abs",
                vertical=True,
                storyInventoryConfirmed=True,
                guides=guides,
            )
        add(MISSING, "pipeGuides", material="pvc", vertical=True, guides=[True])
        add(outside, "pipeGuides", material="steelPipe", vertical=True)
        add(outside, "pipeGuides", material="abs", vertical=False)
        for rule, trigger, fields in [
            ("pipeSeismic", "seismicRequired", ["seismicDesign", "seismicInstalled"]),
            ("pipeAttachment", "hangerOrAnchor", ["attachmentApproved"]),
            (
                "pipeContact",
                "directContact",
                ["materialApproved", "compatible", "galvanicSafe"],
            ),
        ]:
            add(outside, rule, **{trigger: False})
            add(MISSING, rule, **dict.fromkeys(fields, True))
            record = dict.fromkeys(fields + [trigger], True)
            add(MET, rule, **record)
            for field in fields:
                add(MISSING, rule, **{**record, field: None})
                add(FAIL, rule, **{**record, field: False})
        loads = {
            "staticDemandN": 1100,
            "staticCapacityN": 1100,
            "dynamicRequired": True,
            "dynamicDemandN": 500,
            "dynamicCapacityN": 500,
            "combinationsOK": True,
        }
        for patch, status in [
            ({}, MET),
            ({"dynamicDemandN": 501}, FAIL),
            ({"staticCapacityN": 1099}, FAIL),
            ({"dynamicRequired": False}, REVIEW),
            ({"dynamicCapacityN": None}, MISSING),
            ({"combinationsOK": False}, FAIL),
            ({"staticDemandN": 0}, REVIEW),
            ({"recordConfirmed": False}, MISSING),
        ]:
            add(status, "pipeLoads", **{**loads, **patch})
        add(
            MET,
            "pipeLoads",
            staticDemandN=400,
            staticCapacityN=400,
            dynamicRequired=False,
        )
        for action in ("buildingReport", "buildingNotice"):
            report = query({"action": action, "facts": examples})
            self.assertEqual([r["status"] for r in report["findings"]], expected)
            raw = json.dumps(report)
            self.assertNotIn("PRIVATE", raw)
            if action == "buildingNotice":
                self.assertNotRegex(
                    raw,
                    r"812\.8|1100|stationsUm|failedSpans|failedStories|supportIssues",
                )
                for phrase in (
                    "Static demand exceeds",
                    "Dynamic demand exceeds",
                    "unacceptable load combination",
                    "contact material lacks approval",
                    "incompatible with the pipe",
                    "galvanic corrosion",
                    "seismic design review",
                    "installed seismic restraint",
                ):
                    self.assertIn(phrase, raw)
            else:
                self.assertIn('"failedStories": [2]', raw)
                self.assertIn('"failedSpans": [2]', raw)
                self.assertIn("812.8 mm", raw)

    def test_equipment_review(self):
        cases, expected = [], []

        def add(rule, status, section, record, **changes):
            cases.append(
                {
                    "subject": "PRIVATE_ITEM",
                    "edition": "2025 OMSC",
                    "evidenceRef": "PRIVATE_REF",
                    "scopeConfirmed": True,
                    "coverageConfirmed": True,
                    "exceptionsCleared": True,
                    "unit": "determination",
                    "rule": rule,
                    "measured": 1,
                    "uncertainty": 0,
                    "equipmentReview": {
                        "recordConfirmed": True,
                        "recordRef": "PRIVATE_RECORD",
                        section: dict(record, **changes),
                    },
                }
            )
            expected.append(status)

        outside = "inapplicable"
        for rule, section, flags in [
            ("applianceListing", "program", "listedForUse labeledForUse"),
            (
                "labelTesting",
                "program",
                "agencyApproved sampleRepresentative standardsCovered testsArchived detailAdequate",
            ),
            (
                "labelInspection",
                "program",
                "agencyApproved periodicInspection productionMatches plantInspected",
            ),
            ("labelAgency", "program", "competent objective conflictsDisclosed"),
            (
                "labelStaff",
                "program",
                "experienced trainedTesting trainedSupervision trainedEvaluation",
            ),
            ("labelLab", "program", "instrumentsAdequate calibrationCurrent"),
            (
                "nameplateIdentity",
                "plate",
                "permanent factoryApplied attached readable maker model serial agencyMark",
            ),
            (
                "nameplateRatings",
                "plate",
                "volts amps phase output clearances combustibleClearances hourlyRating minimumRating fuelType refrigerant coolingCapacity approvedFuel",
            ),
            ("fuelSuitability", "fuel", "fuelSuitable altitudeSuitable"),
            ("fuelConversion", "fuel", "conversionApproved instructionsFollowed"),
            ("vibrationRestraint", "site", "approvedRestraint"),
            ("repairApproval", "site", "corrected approvalPreserved"),
            ("windSupport", "site", "windDesign windInstalled"),
            ("seismicSupport", "site", "seismicDesign seismicInstalled"),
        ]:
            record = dict.fromkeys(flags.split(), True)
            record.update(
                {
                    "program": {
                        "refrigeration": False,
                        "alternateApproval": False,
                        "plantRequired": True,
                    },
                    "plate": {
                        "electrical": True,
                        "absorption": True,
                        "fuelBurning": True,
                        "electricHeat": True,
                        "stagedOrModulating": True,
                    },
                    "fuel": {"fuelFired": True, "converted": True},
                    "site": {
                        "isolation": True,
                        "defective": True,
                        "windExposed": True,
                        "seismicRequired": True,
                    },
                }[section]
            )
            add(rule, MET, section, record)
            for field in flags.split():
                add(rule, FAIL, section, record, **{field: False})
                add(rule, MISSING, section, record, **{field: None})
            if rule == "nameplateRatings":
                add(
                    rule,
                    MET,
                    section,
                    record,
                    stagedOrModulating=False,
                    minimumRating=None,
                )
                add(
                    rule,
                    REVIEW,
                    section,
                    record,
                    electrical=False,
                    absorption=False,
                    fuelBurning=False,
                    electricHeat=False,
                )
            if rule == "labelInspection":
                add(
                    rule, MET, section, record, plantRequired=False, plantInspected=None
                )
        add("applianceListing", outside, "program", {"refrigeration": True})
        add(
            "applianceListing",
            outside,
            "program",
            {"refrigeration": False, "alternateApproval": True},
        )
        add("fuelConversion", outside, "fuel", {"converted": False})
        add("fuelConversion", REVIEW, "fuel", {"fuelFired": False, "converted": True})
        add("windSupport", outside, "site", {"windExposed": False})
        add("seismicSupport", outside, "site", {"seismicRequired": False})
        add("vibrationRestraint", outside, "site", {"isolation": False})
        add("repairApproval", outside, "site", {"defective": False})
        c = {"phase": True, "volts": True, "amps": True}
        plate = {"electrical": True, "electricHeat": True, "inventoryConfirmed": True}
        for cs, status in [
            ([], MISSING),
            ([c, dict(c, volts=None)], MISSING),
            ([c, dict(c, phase=False)], FAIL),
            ([dict(c, amps=False)], MISSING),
            ([dict(c, amps=False, watts=False)], FAIL),
            ([c, dict(c, watts=True, amps=None)], MET),
        ]:
            add("componentMarks", status, "plate", plate, components=cs)
        add(
            "componentMarks",
            REVIEW,
            "plate",
            plate,
            components=[dict(c, volts=False)],
            electricHeat=False,
        )
        add(
            "componentMarks",
            MISSING,
            "plate",
            plate,
            components=[c],
            inventoryConfirmed=None,
        )
        fuel = {
            "fuelFired": True,
            "altitudeLimitsVerified": True,
            "minimumW": 12501,
            "maximumW": 21005,
        }
        for m, e, status in [
            (12501, 0, MET),
            (12500, 0, FAIL),
            (12500, 1, REVIEW),
            (12502, 1, MET),
            (21005, 0, MET),
            (21005, 1, REVIEW),
            (21006, 1, REVIEW),
            (21007, 1, FAIL),
            (0, 0, REVIEW),
            (14000, None, MISSING),
        ]:
            add("fuelInput", status, "fuel", fuel, inputW=m, errorW=e)
        add("fuelInput", REVIEW, "fuel", fuel, inputW=16500, errorW=1, minimumW=22000)
        add(
            "fuelInput",
            MISSING,
            "fuel",
            fuel,
            inputW=16500,
            errorW=1,
            altitudeLimitsVerified=False,
        )
        site = {
            "floodHazard": True,
            "datumConfirmed": True,
            "utilityLevelUm": -12345,
            "bottomUm": -12347,
            "bottomErrorUm": 1,
        }
        add("floodProtection", MISSING, "site", site)
        add("floodProtection", FAIL, "site", site, protectionUsed=False)
        add("floodProtection", MET, "site", site, bottomUm=-12344)
        add("floodProtection", MET, "site", site, bottomUm=-12345, bottomErrorUm=0)
        add(
            "floodProtection",
            REVIEW,
            "site",
            site,
            bottomUm=-12346,
            protectionUsed=False,
        )
        add(
            "floodProtection",
            MISSING,
            "site",
            site,
            bottomUm=-10000,
            datumConfirmed=False,
        )
        add("floodProtection", outside, "site", {"floodHazard": False})
        add(
            "floodProtection",
            REVIEW,
            "site",
            {"floodHazard": False, "coastalWaveZone": True},
        )
        site.update(protectionUsed=True)
        protections = [
            "watertight",
            "noAccumulation",
            "hydrostatic",
            "hydrodynamic",
            "buoyancy",
        ]
        site.update(dict.fromkeys(protections, True))
        add("floodProtection", MET, "site", site)
        for field in protections:
            add("floodProtection", MISSING, "site", site, **{field: None})
            add("floodProtection", FAIL, "site", site, **{field: False})
        for mounted, through, status in [
            (False, False, MET),
            (True, False, FAIL),
            (False, True, FAIL),
            (False, None, MISSING),
        ]:
            add(
                "coastalWalls",
                status,
                "site",
                site,
                coastalWaveZone=True,
                mountedOnBreakaway=mounted,
                throughBreakaway=through,
            )
        for field in ("recordConfirmed", "recordRef"):
            cases.append(
                dict(
                    cases[0],
                    equipmentReview=dict(cases[0]["equipmentReview"], **{field: None}),
                )
            )
            expected.append(MISSING)
        for action in ("buildingReport", "buildingNotice"):
            report = query({"action": action, "facts": cases})
            self.assertEqual([r["status"] for r in report["findings"]], expected)
            text = json.dumps(report)
            self.assertNotIn("PRIVATE", text)
            if action == "buildingNotice":
                self.assertNotRegex(text, r"12501|21005|12\.345|12345")
            else:
                self.assertIn("-12.345 mm", text)
                self.assertIn("12501 to 21005 W", text)
                self.assertIn("conflict disclosure", text)

    def test_mechanical_records(self):
        base = {
            "subject": "PRIVATE_ID",
            "edition": "2025 OMSC",
            "evidenceRef": "PRIVATE_SOURCE",
            "scopeConfirmed": True,
            "exceptionsCleared": True,
            "coverageConfirmed": True,
            "measured": 42,
            "uncertainty": 42,
        }
        r = {
            "correctionConfirmed": True,
            "recordRef": "PRIVATE_REFERENCE",
            "lpGas": False,
            "nfpa54": False,
            "welded": False,
            "serviceMilliInWC": 13999,
            "serviceErrorMilliInWC": 0,
            "minimumMilliPsig": 10000,
            "pressureErrorMilliPsi": 0,
            "heldSeconds": 900,
            "timeErrorSeconds": 0,
            "perceptibleDrop": False,
        }
        cases = []

        def add(rule, status, basis="US", **kw):
            units = {
                "gasTestPressure": "milli-psig",
                "gasTestDuration": "seconds",
                "gasTestDrop": "drop",
                "hoodSuppression": "determination",
            }
            f = dict(
                base,
                rule=rule,
                unit=units[rule],
                unitBasis=basis,
                mechanicalRecord=dict(r, **kw),
            )
            cases.append((f, status))

        for welded, service, pressure, duration in [
            (False, 13999, 10000, 900),
            (True, 13999, 60000, 1800),
            (False, 14001, 60000, 1800),
            (True, 14001, 60000, 1800),
        ]:
            for delta, e, status in [
                (-1, 0, FAIL),
                (0, 0, MET),
                (0, 1, REVIEW),
                (1, 1, MET),
            ]:
                add(
                    "gasTestPressure",
                    status,
                    welded=welded,
                    serviceMilliInWC=service,
                    minimumMilliPsig=pressure + delta,
                    pressureErrorMilliPsi=e,
                )
                add(
                    "gasTestDuration",
                    status,
                    welded=welded,
                    serviceMilliInWC=service,
                    heldSeconds=duration + delta,
                    timeErrorSeconds=e,
                )
        add("gasTestDrop", FAIL, welded=True, perceptibleDrop=True)
        add("gasTestDrop", "inapplicable", serviceMilliInWC=14001)
        add("gasTestDrop", MISSING, perceptibleDrop=None)
        for rule in ("gasTestPressure", "gasTestDuration", "gasTestDrop"):
            add(rule, MISSING, recordRef=" ")
            add(rule, MISSING, correctionConfirmed=False)
            add(rule, MISSING, welded=None)
            add(rule, MISSING, nfpa54=None)
            add(rule, REVIEW, "SI")
            add(rule, REVIEW, serviceMilliInWC=14000)
            add(rule, REVIEW, serviceErrorMilliInWC=1)
            add(rule, REVIEW, serviceMilliInWC=14001, serviceErrorMilliInWC=1)
            add(rule, MISSING, lpGas=True)
            add(rule, MISSING, lpGas=True, firstStageConfirmed=False, lpSegment="downstream")
            add(rule, REVIEW, lpSegment="downstream")
            for segment, status in [
                ("upstream", "inapplicable"),
                ("regulator", "inapplicable"),
                ("downstream", MET),
                ("mixed", REVIEW),
                ("PRIVATE_UNKNOWN", REVIEW),
            ]:
                add(rule, status, lpGas=True, firstStageConfirmed=True, lpSegment=segment)
            add(
                rule, "inapplicable", lpGas=True, nfpa54=True,
                firstStageConfirmed=True, lpSegment="downstream",
            )
            add(rule, REVIEW, nfpa54=True)
        add("hoodSuppression", "inapplicable", typeI=False)
        add("hoodSuppression", FAIL, typeI=True, installed=False)
        add("hoodSuppression", REVIEW, typeI=True, installed=False, approved=True)
        hood = {
            "typeI": True,
            "installed": True,
            "automatic": True,
            "approved": True,
            "buildingCodeVerified": True,
        }
        add("hoodSuppression", MET, **hood)
        for key in ("automatic", "approved", "buildingCodeVerified"):
            add("hoodSuppression", MISSING, **dict(hood, **{key: None}))
            add("hoodSuppression", FAIL, **dict(hood, **{key: False}))
        report = query({"action": "buildingReport", "facts": [f for f, _ in cases]})
        self.assertNotIn("PRIVATE_", json.dumps(report))
        self.assertNotIn("904.12", json.dumps(report))
        self.assertEqual(len(cases), len(report["findings"]))
        for (f, status), out in zip(cases, report["findings"]):
            self.assertEqual(out["status"], status, (f, out))
            if f["mechanicalRecord"]["lpGas"] and f["rule"] != "hoodSuppression":
                self.assertIn("93-79", out["scopeCitation"])
                self.assertIn("interp-93-79", out["scopeSource"])
            else:
                self.assertNotIn("scopeSource", out)
            self.assertNotIn("change", out)
            self.assertNotIn("target", out)

    def test_hydrogen_rules(self):
        base = {
            "subject": "PRIVATE_SUBJECT",
            "edition": "2025 OMSC",
            "scopeConfirmed": True,
            "coverageConfirmed": True,
            "exceptionsCleared": True,
            "evidenceRef": "PRIVATE_SOURCE",
            "measured": 123,
            "uncertainty": 456,
        }
        o = {
            "shortUm": 76200,
            "extentUm": 304800,
            "permanent": True,
            "outdoors": True,
            "screen": "bare",
            "grossUm2": 10**12,
        }
        h = {
            "method": "natural",
            "facility": "repair",
            "operation": "both",
            "floorUm2": 23 * 10**12,
            "floorErrorUm2": 0,
            "outputError": 0,
            "ratingsRef": "PRIVATE_RATING",
            "ratings": [1890000],
            "volumeUm3": 610 * 10**18,
            "volumeErrorUm3": 0,
            "areaErrorUm2": 0,
            "dimensionErrorUm": 0,
            "high": o,
            "low": o,
            "sameExteriorWall": True,
            "ignitionTopsUm": [1000000, 2694999],
            "ceilingUm": 3000000,
            "ignitionErrorUm": 0,
        }
        cases = []

        def add(rule, status, basis="SI", **kw):
            unit = {
                "h2Engineered": "approval",
                "h2Pair": "pair",
                "h2Output": "uL/s" if basis == "SI" else "micro-scfm",
                "h2Floor": "um2",
                "h2FreeArea": "um2",
            }.get(rule, "um")
            cases.append(
                (
                    dict(
                        base,
                        rule=rule,
                        unitBasis=basis,
                        unit=unit,
                        hydrogen=dict(h, **kw),
                    ),
                    status,
                )
            )

        ft = 304800
        for basis, floor, area, rate, short, band, volume in [
            ("SI", 79 * 10**12, 23 * 10**12, 1890000, 76000, 305000, 610 * 10**18),
            ("US", 850 * ft**2, 250 * ft**2, 4000000, 76200, ft, 2000 * ft * 10**12),
        ]:
            for delta, e, status in [
                (-1, 0, MET),
                (0, 0, MET),
                (0, 1, REVIEW),
                (1, 0, FAIL),
            ]:
                add("h2Floor", status, basis, floorUm2=floor + delta, floorErrorUm2=e)
                add(
                    "h2Output",
                    status,
                    basis,
                    floorUm2=area,
                    ratings=[rate - 1, 1 + delta] if delta >= 0 else [rate - 1],
                    outputError=e,
                )
                add(
                    "h2Short",
                    status,
                    basis,
                    high=dict(o, shortUm=short - delta),
                    dimensionErrorUm=e,
                )
                add(
                    "h2Band",
                    status,
                    basis,
                    low=dict(o, extentUm=band + delta),
                    dimensionErrorUm=e,
                )
                add(
                    "h2FreeArea",
                    status,
                    basis,
                    volumeUm3=volume + delta,
                    volumeErrorUm3=e,
                )
            add(
                "h2Output",
                REVIEW,
                basis,
                floorUm2=area,
                ratings=[rate],
                floorErrorUm2=1,
            )
            add("h2Output", FAIL, basis, floorUm2=area - 1, ratings=[rate])
        add("h2Output", "inapplicable", operation="refueling")
        add("h2Output", MISSING, ratings=[])
        add("h2Output", MISSING, ratingsRef=" ")
        add("h2Output", MISSING, ratings=[0])
        add("h2Floor", MISSING, floorUm2=0)
        add("h2Floor", REVIEW, facility="unknown")
        add("h2FreeArea", MISSING, volumeErrorUm3=None)
        wood = dict(
            o,
            screen="woodLouver",
            grossUm2=4 * 10**12,
            designAndAreaUnknown=True,
            fixedOpen=True,
        )
        metal = dict(wood, screen="metalGrille", grossUm2=2 * 10**12)
        add("h2FreeArea", MET, high=wood, low=metal)
        add("h2FreeArea", MISSING, high=dict(wood, designAndAreaUnknown=False))
        add("h2FreeArea", MISSING, high=dict(wood, screen="plastic"))
        add("h2FreeArea", MISSING, low=dict(metal, netUm2=1))
        known = dict(
            metal,
            netUm2=10**12 - 1,
            designAndAreaUnknown=False,
            ratingRef="PRIVATE_NET",
        )
        add("h2FreeArea", FAIL, low=known)
        add("h2FreeArea", MISSING, low=dict(known, ratingRef=""))
        add("h2FreeArea", MISSING, low=dict(known, netUm2=3 * 10**12))
        add("h2Pair", MET, high=wood)
        add("h2Pair", MISSING, high=dict(wood, fixedOpen=None))
        add("h2Pair", FAIL, low=dict(wood, fixedOpen=False))
        add("h2Pair", FAIL, sameExteriorWall=False)
        add("h2Pair", FAIL, high=dict(o, outdoors=False))
        add("h2Pair", FAIL, high=dict(o, permanent=False))
        add("h2Ignition", MET)
        add("h2Ignition", REVIEW, ignitionTopsUm=[2695000])
        add("h2Ignition", FAIL, ignitionTopsUm=[2695001])
        add("h2Ignition", MISSING, ignitionTopsUm=[])
        add("h2Ignition", MISSING, method="mechanical", outletBottomsUm=[])
        add("h2Ignition", MET, method="mechanical", outletBottomsUm=[2800000, 2695000])
        add(
            "h2Ignition",
            REVIEW,
            method="mechanical",
            outletBottomsUm=[2695000],
            ignitionErrorUm=1,
        )
        add("h2Ignition", FAIL, method="mechanical", outletBottomsUm=[2800000, 2694999])
        add("h2Floor", "inapplicable", method="engineered")
        add("h2Engineered", MISSING, method="engineered", approved=True)
        add(
            "h2Engineered",
            MET,
            method="engineered",
            approved=True,
            approvalRef="PRIVATE_DECISION",
        )
        add(
            "h2Engineered",
            FAIL,
            method="engineered",
            approved=False,
            approvalRef="PRIVATE_DECISION",
        )
        report = query({"action": "buildingReport", "facts": [f for f, _ in cases]})
        self.assertNotIn("PRIVATE_", json.dumps(report))
        self.assertEqual(len(report["findings"]), len(cases))
        for (f, status), r in zip(cases, report["findings"]):
            self.assertEqual(r["status"], status, (f, r))
        self.assertEqual(report["findings"][-5]["citation"], "304.5.2")
        self.assertTrue(report["findings"][-5]["source"].endswith("#page=4"))

    def test_guard_rules(self):
        base = {
            "subject": "PRIVATE_SUBJECT",
            "edition": "2025 OMSC",
            "evidenceRef": "PRIVATE_SOURCE",
            "scopeConfirmed": True,
            "exceptionsCleared": True,
            "coverageConfirmed": True,
            "measured": 9999999,
            "uncertainty": 150000,
        }
        guard = {
            "kind": "service",
            "work": "ordinary",
            "anchorage": False,
            "edgeConfirmed": True,
            "distanceUm": 3047999,
            "distanceErrorUm": 0,
            "dropUm": 762001,
            "dropErrorUm": 0,
            "guardConfirmed": True,
            "present": True,
            "heightUm": 1067000,
            "endsUm": [762000, 762000],
            "openingsUm": [0, 532999],
            "errorUm": 0,
            "exceptionRef": "PRIVATE_RECORD",
        }
        cases = []

        def add(rule, expected, basis="SI", **kw):
            f = dict(
                base,
                rule=rule,
                unit="guard" if rule == "guardPresent" else "um",
                unitBasis=basis,
                edgeGuard=dict(guard, **kw),
            )
            cases.append((f, expected))

        outside = "inapplicable"
        add("guardPresent", MET)
        add("guardPresent", FAIL, present=False)
        add("guardHeight", MISSING, present=False)
        add("guardPresent", MISSING, guardConfirmed=None)
        add("guardPresent", MISSING, edgeConfirmed=False)
        add("guardPresent", MISSING, distanceErrorUm=None)
        add("guardPresent", MISSING, anchorage=None)
        add("guardPresent", MISSING, anchorage=True, exceptionRef=" ")
        add("guardPresent", outside, anchorage=True)
        add("guardPresent", outside, work="lawfulExisting")
        add("guardPresent", REVIEW, kind="hatch", work="lawfulExisting")
        add("guardPresent", REVIEW, distanceUm=3048000)
        add("guardPresent", REVIEW, distanceErrorUm=1)
        add("guardPresent", outside, distanceUm=3048001)
        add("guardPresent", outside, dropUm=762000)
        add("guardPresent", REVIEW, dropErrorUm=1)
        add("guardEnds", MET)
        add("guardEnds", MISSING, endsUm=[800000])
        add("guardEnds", FAIL, endsUm=[761999, 999999])
        add("guardEnds", FAIL, endsUm=[999999, 761999])
        add("guardGap", MISSING, openingsUm=[])
        add("guardHeight", REVIEW, "other")
        for basis, h, gap in [("SI", 1067000, 533000), ("US", 1066800, 533400)]:
            for delta, e, status in [
                (-1, 0, FAIL),
                (0, 0, MET),
                (0, 1, REVIEW),
                (1, 1, MET),
            ]:
                add("guardHeight", status, basis, heightUm=h + delta, errorUm=e)
                add(
                    "guardGap",
                    status,
                    basis,
                    openingsUm=[gap - 1 - delta, 0],
                    errorUm=e,
                )
        facts = [f for f, _ in cases]
        self.assertEqual(statuses(facts), [s for _, s in cases])
        r = query({"action": "buildingReport", "facts": facts})
        self.assertNotIn("PRIVATE_", json.dumps(r))
        self.assertIn("no guard", r["findings"][1]["why"])
        self.assertEqual(r["findings"][-7]["target"], "533.399 mm")
        self.assertIn("strictly below 533.4 mm", r["findings"][-7]["why"])

    def test_pit_rules(self):
        base = {
            "subject": "pit",
            "edition": "2025 OMSC",
            "unit": "um",
            "evidenceRef": "survey",
            "scopeConfirmed": True,
            "exceptionsCleared": True,
            "coverageConfirmed": True,
            "measured": 9999999,
            "uncertainty": 999999,
        }
        pit = {
            "errorUm": 0,
            "controlFace": "+Y",
            "perimeterUm": [762000, 305000, 305000, 305000],
            "floorGapUm": 76000,
            "depthUm": 305001,
            "gradeErrorUm": 0,
            "rimUm": [102000] * 4,
            "liningVerified": True,
            "soilSeparated": True,
            "floodApproved": True,
            "approvalRef": "PRIVATE_REFERENCE",
        }
        cases = []

        def add(rule, status, si=True, **kw):
            f = dict(
                base, rule=rule, unitBasis="SI" if si else "US", pit=dict(pit, **kw)
            )
            if rule == "pitSafeguards":
                f["unit"] = "safeguards"
            cases.append((f, status))

        for si, minimum, threshold, rim in [
            (True, 76000, 305000, 102000),
            (False, 76200, 304800, 101600),
        ]:
            for delta, error, status in [
                (-1, 0, FAIL),
                (0, 0, MET),
                (0, 1, REVIEW),
                (1, 1, MET),
            ]:
                add("pitFloor", status, si, floorGapUm=minimum + delta, errorUm=error)
                add(
                    "pitSides",
                    status,
                    si,
                    perimeterUm=[900000, 600000, 500000, threshold + delta],
                    errorUm=error,
                )
                add(
                    "pitControl",
                    status,
                    si,
                    perimeterUm=[300000, 762000 + delta, 0, 0],
                    controlFace="-Y",
                    errorUm=error,
                )
                add(
                    "pitLining",
                    status,
                    si,
                    rimUm=[400000, 400000, rim + delta, 400000],
                    errorUm=error,
                )
            add(
                "pitLining",
                "inapplicable",
                si,
                depthUm=threshold,
                rimUm=None,
                liningVerified=None,
            )
            add("pitLining", REVIEW, si, depthUm=threshold + 1, gradeErrorUm=1)
            add(
                "pitLining",
                MISSING,
                si,
                depthUm=threshold + 2,
                gradeErrorUm=1,
                rimUm=None,
            )
            add(
                "pitLining",
                REVIEW,
                si,
                depthUm=threshold + 2,
                gradeErrorUm=1,
                errorUm=1,
                rimUm=[rim + 1] * 4,
            )
        add("pitLining", MISSING, liningVerified=False)
        add("pitLining", MISSING, rimUm=[400000] * 3)
        add("pitSides", MISSING, perimeterUm=[400000] * 3)
        add("pitControl", MISSING, controlFace=None)
        add("pitSafeguards", MET)
        add("pitSafeguards", MISSING, approvalRef=" ")
        add("pitSafeguards", MISSING, floodApproved=None)
        add("pitSafeguards", FAIL, soilSeparated=False)
        add("pitSafeguards", FAIL, floodApproved=False, approvalRef=None)
        results = query({"action": "building", "facts": [f for f, _ in cases]})[
            "findings"
        ]
        for (f, status), result in zip(cases, results):
            self.assertEqual(result["status"], status, f)
            if status in (MISSING, "inapplicable"):
                self.assertIsNone(result["measured"])
                self.assertIsNone(result["spec"]["limit"])
        report = query(
            {"action": "buildingReport", "facts": [f for f, _ in cases[-5:]]}
        )
        self.assertNotIn("PRIVATE_REFERENCE", json.dumps(report))
        self.assertIn("contacts soil", report["findings"][-2]["why"])
        self.assertIn("flood protection", report["findings"][-1]["why"])

    def test_installation_heights(self):
        base = {
            "subject": "AHU",
            "evidenceRef": "installation review",
            "edition": "2025 OMSC",
            "scopeConfirmed": True,
            "coverageConfirmed": True,
            "exceptionsCleared": True,
            "unit": "um",
            "levelConfirmed": True,
            "measured": 1,
            "uncertainty": 1234,
        }
        public = {"kind": "public", "impactException": False, "vehicleBelow": False}
        private = {"kind": "private", "impactException": False}
        over = dict(
            public,
            vehicleBelow=True,
            doorsConfirmed=True,
            doorHeightsUm=[2800000, 2200000],
            doorErrorUm=0,
            instructionsConfirmed=True,
            manufacturerMinimumUm=2700000,
        )
        ign = {
            "kind": "repair",
            "vaporResistantListing": False,
            "sourcesConfirmed": True,
        }
        pad = {
            "kind": "pad",
            "instructionsConfirmed": True,
            "supportConfirmed": True,
            "materialConfirmed": True,
        }
        suspended = {
            "kind": "suspended",
            "instructionsConfirmed": True,
            "supportConfirmed": True,
        }
        checks = []

        def add(rule, m, gap, status, basis="SI", error=0, **flags):
            settings = {"gapUm": gap, "gapErrorUm": error, "datumConfirmed": True, **m}
            f = dict(base, rule=rule, mounting=settings, unitBasis=basis)
            f.update(flags)
            checks.append((f, status))

        for rule, m, si, us in [
            ("garageHeight", public, 2438000, 2438400),
            ("garageHeight", private, 1829000, 1828800),
            ("garageHeight", over, 3105000, 3104800),
            (
                "garageHeight",
                dict(over, manufacturerMinimumUm=3200000),
                3200000,
                3200000,
            ),
            (
                "garageHeight",
                dict(over, doorHeightsUm=[1800000], manufacturerMinimumUm=0),
                2438000,
                2438400,
            ),
            ("ignitionHeight", ign, 457000, 457200),
            ("applianceGrade", pad, 76000, 76200),
            ("applianceGrade", suspended, 152000, 152400),
        ]:
            for basis, limit in [("SI", si), ("US", us)]:
                for delta, error, status in [
                    (-1, 0, FAIL),
                    (0, 0, MET),
                    (0, 1, REVIEW),
                    (1, 1, MET),
                ]:
                    add(rule, m, limit + delta, status, basis, error)
            add(rule, dict(m, datumConfirmed=False), si, MISSING)
            add(rule, m, si, REVIEW, "invalid")
        for key in (
            "doorsConfirmed",
            "doorErrorUm",
            "instructionsConfirmed",
            "manufacturerMinimumUm",
            "doorHeightsUm",
            "impactException",
            "vehicleBelow",
        ):
            add("garageHeight", dict(over, **{key: None}), 4000000, MISSING)
        for ds in [[], [1000000, 0]]:
            add("garageHeight", dict(over, doorHeightsUm=ds), 4000000, MISSING)
        add("garageHeight", dict(over, doorErrorUm=1000), 3106000, REVIEW, error=1)
        add("garageHeight", dict(over, doorErrorUm=1000), 3106001, MET, error=1)
        add("garageHeight", dict(public, impactException=True), 0, REVIEW)
        add("garageHeight", dict(public, kind="PRIVATE_SENTINEL"), 0, REVIEW)
        add("ignitionHeight", dict(ign, vaporResistantListing=True), 0, "inapplicable")
        add("ignitionHeight", dict(ign, vaporResistantListing=None), 0, MISSING)
        add("ignitionHeight", dict(ign, sourcesConfirmed=False), 457000, MISSING)
        add("applianceGrade", pad, 76000, MISSING, levelConfirmed=False)
        add("applianceGrade", dict(pad, materialConfirmed=False), 76000, MISSING)
        add("applianceGrade", dict(suspended, supportConfirmed=False), 152000, MISSING)
        add(
            "applianceGrade",
            dict(suspended, instructionsConfirmed=False),
            152000,
            MISSING,
        )
        results = query({"action": "building", "facts": [f for f, _ in checks]})[
            "findings"
        ]
        for (f, status), result in zip(checks, results):
            self.assertEqual(result["status"], status, f)
            if status == "inapplicable" or status == MISSING:
                self.assertIsNone(result["measured"])
                self.assertIsNone(result["spec"]["limit"])

    def test_appliance_service(self):
        rect = {"widthUm": 762000, "depthUm": 762000}
        base = {
            "rule": "applianceService",
            "edition": "2025 OMSC",
            "unit": "um",
            "subject": "servicing",
            "evidenceRef": "survey",
            "scopeConfirmed": True,
            "coverageConfirmed": True,
            "exceptionsCleared": True,
            "applianceLocation": "control",
            "levelConfirmed": True,
            "footprintConfirmed": True,
            "serviceSideConfirmed": True,
            "profileErrorUm": 0,
            "serviceRects": [rect],
            "measured": 9999999,
            "uncertainty": 9000000,
        }
        attic = dict(base, applianceLocation="attic")
        under = dict(base, applianceLocation="underfloor", directAccessException=True)
        split = [dict(rect, widthUm=761999), dict(rect, depthUm=761999)]
        examples = [
            (base, MET),
            (dict(base, serviceRects=split), FAIL),
            (dict(base, serviceRects=split, profileErrorUm=1), REVIEW),
            (dict(base, profileErrorUm=1), REVIEW),
            (
                dict(
                    base,
                    profileErrorUm=1,
                    serviceRects=[{"widthUm": 762001, "depthUm": 762001}],
                ),
                MET,
            ),
            (dict(base, serviceRects=[]), MISSING),
            (dict(base, applianceLocation="room"), REVIEW),
            (dict(base, directAccessException=True), REVIEW),
            (attic, MISSING),
            (dict(attic, directAccessException=True), "inapplicable"),
            (dict(attic, directAccessException=False), MET),
            (under, MISSING),
            (dict(under, accessOpen=True), MET),
            (dict(under, accessOpen=True, serviceRects=split), FAIL),
            (dict(under, directAccessException=False), MET),
        ]
        examples.extend(
            (dict(base, **{key: None}), MISSING)
            for key in (
                "serviceSideConfirmed",
                "footprintConfirmed",
                "levelConfirmed",
                "coverageConfirmed",
                "profileErrorUm",
                "serviceRects",
                "applianceLocation",
            )
        )
        findings = query({"action": "building", "facts": [f for f, _ in examples]})[
            "findings"
        ]
        self.assertEqual([f["status"] for f in findings], [s for _, s in examples])
        self.assertEqual(findings[1]["measured"], 761999)
        self.assertEqual(findings[0]["uncertainty"], 0)
        self.assertEqual(
            [findings[i]["spec"]["citation"] for i in [0, 10, 12]],
            ["306.1", "306.3", "306.4"],
        )
        self.assertIsNone(findings[9]["spec"]["limit"])
        self.assertIsNone(findings[11]["measured"])

    def test_escape_openings(self):
        window = {
            "operable": True,
            "destination": "connectedCourt",
            "otherCriteriaMet": True,
        }
        room = {"kind": "sleeping", "scheduleConfirmed": True, "candidates": [window]}
        facts = {
            "rule": "escapeOpenings",
            "subject": "room",
            "evidenceRef": "inspection",
            "unit": "openings",
            "edition": "2023 ORSC",
            "scopeConfirmed": True,
            "amendmentConfirmed": True,
            "exceptionsCleared": True,
            "coverageConfirmed": True,
            "measured": 100,
            "uncertainty": 100,
        }
        basement = dict(
            room, kind="basementSleeping", dwelling13D=True, r311Routes=1, candidates=[]
        )
        checks = [
            (room, MET),
            (dict(room, kind="habitableAttic"), MET),
            (dict(room, kind="ordinaryBasement"), MET),
            (dict(room, kind="stormShelter"), REVIEW),
            (dict(room, kind="mechanicalOnly"), REVIEW),
            (dict(room, scheduleConfirmed=False), MISSING),
            (dict(room, candidates=None), MISSING),
            (dict(room, candidates=[]), FAIL),
            (dict(room, candidates=[dict(window, operable=False)]), FAIL),
            (dict(room, candidates=[dict(window, otherCriteriaMet=False)]), FAIL),
            (dict(room, candidates=[dict(window, destination="other")]), FAIL),
            (dict(room, candidates=[dict(window, destination="publicWay")]), MET),
            (dict(room, candidates=[dict(window, destination="unverified")]), MISSING),
            (dict(room, candidates=[window, {}]), MISSING),
            (basement, MISSING),
            (dict(basement, dwelling13D=None), MISSING),
            (dict(basement, r311Routes=2, dwelling13D=False), FAIL),
            (dict(basement, r311Routes=2), "inapplicable"),
            (dict(basement, basementOpening=True), "inapplicable"),
            (dict(basement, basementOpening=False), FAIL),
            (dict(basement, basementOpening=True, r311Routes=0), FAIL),
            (dict(basement, basementOpening=False, candidates=[window]), REVIEW),
        ]
        examples = [dict(facts, escape=r) for r, _ in checks]
        examples.extend(
            [
                dict(facts, escape=room, amendmentConfirmed=False),
                dict(facts, escape=room, edition="2026 ORSC"),
            ]
        )
        results = query({"action": "building", "facts": examples})["findings"]
        self.assertEqual(
            [f["status"] for f in results], [s for _, s in checks] + [MISSING, REVIEW]
        )
        for f in results:
            if f["status"] not in (MET, FAIL):
                self.assertIsNone(f["measured"])
                self.assertIsNone(f["spec"]["limit"])
            else:
                self.assertEqual(f["measured"], int(f["status"] == MET))
        rows = query(
            {
                "action": "buildingInventory",
                "discipline": "residential",
                "prefix": "R310.1",
            }
        )["locators"]
        amendment = next(r for r in rows if r["scope"] == "partial")
        self.assertIn("deletes", amendment["gap"])
        self.assertEqual(amendment["rules"], ["escapeOpenings"])

    def test_loft_scope_and_limits(self):
        outside = "inapplicable"
        base = {
            "subject": "survey",
            "rule": "loftFloorArea",
            "unitBasis": "SI",
            "unit": "um2",
            "edition": "2023 ORSC",
            "amendmentConfirmed": True,
            "scopeConfirmed": True,
            "exceptionsCleared": True,
            "coverageConfirmed": True,
            "evidenceRef": "room",
        }
        m = 10**12

        def floor(**fields):
            return dict(
                base,
                loft={
                    "areaUm2": 6 * m,
                    "areaErrorUm2": 0,
                    "depthUm": 914000,
                    "depthErrorUm": 0,
                    "permanentEgress": True,
                    **fields,
                },
            )

        def zone(height, area=3 * m):
            return {"areaUm2": area, "heightUm": height}

        def high(h, err=0):
            return dict(
                floor(zones=[zone(h), zone(2200000)], heightErrorUm=err),
                rule="loftHighArea",
            )

        def room(area=9 * m, **extra):
            return dict(
                floor(
                    roomAreaUm2=area,
                    roomErrorUm2=0,
                    singleLoft=True,
                    dwelling13D=True,
                    **extra,
                ),
                rule="loftRoomShare",
            )

        cap = 6500000000000
        cases = [
            (floor(), MET),
            (dict(floor(), amendmentConfirmed=False), REVIEW),
            (dict(floor(), edition="2026 ORSC"), REVIEW),
            (dict(floor(), amendmentConfirmed=None), MISSING),
            (floor(permanentEgress=False), outside),
            (floor(depthUm=913999), outside),
            (floor(depthErrorUm=1), REVIEW),
            (floor(areaUm2=3300000000000 - 1), outside),
            (floor(areaUm2=3300000000000), MET),
            (floor(areaUm2=3300000000000, areaErrorUm2=1), REVIEW),
            (floor(areaUm2=cap - 1), MET),
            (floor(areaUm2=cap), FAIL),
            (floor(areaUm2=cap, areaErrorUm2=1), REVIEW),
            (
                dict(
                    floor(depthUm=914400, areaUm2=70 * 304800**2),
                    unitBasis="US",
                    measured=1,
                ),
                FAIL,
            ),
            (high(2134000), MET),
            (high(2134001), FAIL),
            (high(2134000, 1), REVIEW),
            (
                dict(
                    floor(zones=[zone(2200000)], heightErrorUm=0), rule="loftHighArea"
                ),
                REVIEW,
            ),
            (room(), MET),
            (room(9 * m - 1), FAIL),
            (room(9 * m + 1, areaErrorUm2=1), REVIEW),
            (
                dict(floor(singleLoft=False, dwelling13D=True), rule="loftRoomShare"),
                outside,
            ),
        ]
        self.assertEqual(statuses([f for f, _ in cases]), [s for _, s in cases])
        report = query(
            {"action": "buildingReport", "facts": [floor(areaUm2=cap), room(9 * m - 1)]}
        )["findings"]
        self.assertIn("strictly below 6.5 m²", report[0]["why"])
        self.assertNotIn("target", report[0])
        self.assertIn("R325.3", report[1]["nextStep"])
        entries = query(
            {
                "action": "buildingInventory",
                "discipline": "residential",
                "prefix": "R332.",
            }
        )["locators"]
        self.assertTrue(
            any(
                r["identifier"] == "R332.2" and "loftHighArea" in r["rules"]
                for r in entries
            )
        )

    def test_ladder_limits(self):
        common = {
            "subject": "survey",
            "unitBasis": "SI",
            "edition": "2023 ORSC",
            "amendmentConfirmed": True,
            "scopeConfirmed": True,
            "coverageConfirmed": True,
            "exceptionsCleared": True,
            "evidenceRef": "room",
            "loft": {
                "areaUm2": 6 * 10**12,
                "depthUm": 2000000,
                "areaErrorUm2": 0,
                "depthErrorUm": 0,
                "permanentEgress": True,
            },
        }

        def check(rule, unit="um", us=False, **fields):
            ladder = {
                "complete": True,
                "widthsUm": [305000] * 3,
                "pitchesUm": [254000, 263500],
                "pitchBasis": "rail",
                "widthErrorUm": 0,
                "pitchErrorUm": 0,
                "angleMilliDegrees": 70000,
                "angleErrorMilliDegrees": 0,
                **fields,
            }
            return dict(
                common,
                rule="loft" + rule,
                unit=unit,
                unitBasis="US" if us else "SI",
                ladder=ladder,
                measured=999999,
                uncertainty=0,
            )

        def rating(**fields):
            return check(
                "RungRating", "g", ratingUnit="g", ratingsConfirmed=True, **fields
            )

        tests = [
            (check("RungWidth"), MET),
            (check("RungWidth", widthsUm=[305000, 304999, 310000]), FAIL),
            (check("RungWidth", widthErrorUm=1), REVIEW),
            (check("RungWidth", us=True, widthsUm=[304800] * 3), MET),
            (check("PitchMin"), MET),
            (check("PitchMin", pitchesUm=[253999, 255000]), FAIL),
            (check("PitchMax", pitchesUm=[356000, 350000]), MET),
            (check("PitchMax", us=True, pitchesUm=[356000, 350000]), FAIL),
            (check("PitchSpread"), MET),
            (check("PitchSpread", pitchErrorUm=1), REVIEW),
            (check("PitchSpread", pitchesUm=[254000, 263501]), FAIL),
            (check("PitchSpread", pitchesUm=[254000, 263525], us=True), MET),
            (check("PitchMax", pitchesUm=[254000]), REVIEW),
            (check("PitchMin", pitchBasis="unknown"), REVIEW),
            (check("Incline", "millidegrees"), MET),
            (check("Incline", "millidegrees", angleMilliDegrees=69999), FAIL),
            (check("Incline", "millidegrees", angleMilliDegrees=80000), MET),
            (check("Incline", "millidegrees", angleMilliDegrees=80001), FAIL),
            (check("Incline", "millidegrees", angleErrorMilliDegrees=1), REVIEW),
            (rating(), MISSING),
            (rating(ratings=[136000] * 2), REVIEW),
            (rating(ratings=[136000] * 3), MET),
            (
                check(
                    "RungRating",
                    "milli-lb",
                    us=True,
                    ratingUnit="milli-lb",
                    ratingsConfirmed=True,
                    ratings=[300000, 299999, 300000],
                ),
                FAIL,
            ),
            (dict(check("RungWidth"), ladder=None), MISSING),
            (dict(check("RungWidth"), loft=None), MISSING),
        ]
        self.assertEqual(statuses([f for f, _ in tests]), [s for _, s in tests])

    def test_portland_access(self):
        ft = 304800
        outside = "inapplicable"
        access = {
            "city": "Portland, OR",
            "adoptionConfirmed": True,
            "modification": "none",
            "hydrantConfirmed": True,
        }
        base = {
            "rule": "pdxHydrantWidth",
            "edition": "2026 PFC",
            "unitBasis": "US",
            "subject": "private",
            "evidenceRef": "private",
            "scopeConfirmed": True,
            "exceptionsCleared": True,
            "coverageConfirmed": True,
            "footprintConfirmed": True,
            "unit": "um",
            "measured": 26 * ft,
            "uncertainty": 0,
            "fireAccess": access,
        }
        tests = [
            (base, MET),
            (dict(base, measured=26 * ft - 1), FAIL),
            (dict(base, uncertainty=1), REVIEW),
            (dict(base, edition="2025 OFC"), REVIEW),
            (dict(base, unitBasis="SI"), REVIEW),
            (dict(base, footprintConfirmed=False), MISSING),
        ]
        for change, expected in [
            ({"city": "Yamhill"}, outside),
            ({"city": None}, MISSING),
            ({"adoptionConfirmed": False}, REVIEW),
            ({"adoptionConfirmed": None}, MISSING),
            ({"modification": "alternate"}, REVIEW),
            ({"hydrantConfirmed": False}, outside),
            ({"hydrantConfirmed": None}, MISSING),
        ]:
            tests.append((dict(base, fireAccess=dict(access, **change)), expected))
        for length, error, expected in [
            (300 * ft - 1, 0, outside),
            (300 * ft, 0, REVIEW),
            (300 * ft + 1, 0, MET),
            (500 * ft, 0, MET),
            (500 * ft, 1, REVIEW),
            (500 * ft + 1, 0, REVIEW),
            (501 * ft, 0, FAIL),
            (750 * ft, 0, FAIL),
            (750 * ft + 1, 0, REVIEW),
            (501 * ft, None, MISSING),
        ]:
            fields = dict(
                access, deadEndConfirmed=True, lengthUm=length, lengthErrorUm=error
            )
            tests.append(
                (
                    dict(
                        base,
                        rule="pdxDeadEndWidth",
                        measured=20 * ft,
                        fireAccess=fields,
                    ),
                    expected,
                )
            )
        for width, error, count, expected in [
            (20 * ft, 0, 1, FAIL),
            (26 * ft - 1, 0, 2, MET),
            (26 * ft, 0, 2, REVIEW),
            (26 * ft + 1, 1, 1, REVIEW),
            (26 * ft + 1, 0, 1, MET),
            (32 * ft, 0, 1, outside),
            (27 * ft, 0, 3, REVIEW),
            (27 * ft, 0, None, MISSING),
        ]:
            fields = dict(
                access,
                signsConfirmed=True,
                signedSides=count,
                roadWidthUm=width,
                widthErrorUm=error,
            )
            tests.append(
                (
                    dict(
                        base,
                        rule="pdxLaneSigns",
                        unit="sides",
                        measured=2,
                        fireAccess=fields,
                    ),
                    expected,
                )
            )
        for kind, straight, reduction, opening, expected in [
            ("single", False, None, 20, MET),
            ("single", True, None, 14, MISSING),
            ("single", True, True, 14, MET),
            ("single", False, True, 14, REVIEW),
            ("single", True, False, 14, FAIL),
            ("dwelling", None, None, 12, MET),
            ("divided", None, None, 11, FAIL),
            ("unknown", None, None, 20, REVIEW),
        ]:
            fields = dict(
                access,
                gateKind=kind,
                straightApproaches=straight,
                reductionConfirmed=reduction,
            )
            tests.append(
                (
                    dict(
                        base,
                        rule="pdxGateWidth",
                        measured=opening * ft,
                        fireAccess=fields,
                    ),
                    expected,
                )
            )
        for motion, expected in [
            ("swing", MET),
            ("slide", MET),
            ("lift", FAIL),
            ("pivotVertical", FAIL),
            ("unknown", REVIEW),
            (None, MISSING),
        ]:
            fields = dict(access, motion=motion)
            tests.append(
                (
                    dict(
                        base,
                        rule="pdxGateMotion",
                        unit="motion",
                        measured=1,
                        fireAccess=fields,
                    ),
                    expected,
                )
            )
        findings = query({"action": "building", "facts": [case for case, _ in tests]})[
            "findings"
        ]
        for result, (case, expected) in zip(findings, tests):
            with self.subTest(case=case):
                self.assertEqual(result["status"], expected)
                if case["uncertainty"] == 1:
                    # Measurement straddles a known limit. The selection itself is settled.
                    self.assertEqual(result["spec"]["limit"], 26 * ft)
                elif expected not in (MET, FAIL):
                    self.assertIsNone(result["spec"]["limit"])
        records = query(
            {"action": "buildingInventory", "discipline": "fire", "prefix": "D103."}
        )["locators"]
        self.assertEqual(
            {r for row in records for r in row["rules"]},
            {case["rule"] for case, _ in tests}
            | {"pdxFireGrade", "yamhillFireGrade", "pdxTurnInside", "pdxTurnOutside"},
        )
        self.assertTrue(all(row["gap"] and row["sha256"] for row in records))

    def test_fire_grades(self):
        base = {
            "rule": "pdxFireGrade",
            "edition": "2026 PFC",
            "unit": "steepSegments",
            "subject": "Survey A",
            "evidenceRef": "Private source",
            "coverageConfirmed": True,
            "scopeConfirmed": True,
            "exceptionsCleared": True,
            "measured": 0,
            "uncertainty": 0,
        }
        profile = {
            "jurisdiction": "Portland, OR",
            "kind": "road",
            "modification": "none",
            "adoptionConfirmed": True,
            "profileConfirmed": True,
            "gradeApproval": False,
            "roadStandardsCleared": True,
        }
        county = dict(base, rule="yamhillFireGrade", edition="2025 OFC")
        yamhill = dict(profile, jurisdiction="Yamhill County, OR")
        paved = dict(
            yamhill,
            gradeApproval=True,
            pavedConfirmed=True,
            approvedBasis="paved",
            approvalRef="PRIVATE",
            authorityConfirmed=True,
        )
        protected = dict(
            paved, approvedBasis="pavedSprinklered", sprinklerApproved=True
        )

        def seg(rise, run=1000000, e=0, r=0):
            return {"riseUm": rise, "runUm": run, "riseErrorUm": e, "runErrorUm": r}

        cases = []
        for facts, evidence, percent in [
            (base, profile, 15),
            (base, dict(profile, kind="intersection"), 6),
            (base, dict(profile, kind="turnaround"), 6),
            (
                base,
                dict(
                    profile,
                    gradeApproval=True,
                    sprinklerApproved=True,
                    authorityConfirmed=True,
                    approvalRef="Portland decision",
                ),
                18,
            ),
            (county, yamhill, 10),
            (county, dict(yamhill, kind="turnaround"), 5),
            (county, dict(yamhill, kind="intersection"), 5),
            (county, dict(yamhill, kind="waterBar"), 5),
            (county, paved, 12),
            (county, protected, 15),
        ]:
            bound = percent * 10000
            for segments, expect in [
                ([seg(bound)], MET),
                ([seg(bound + 1)], FAIL),
                ([seg(bound - 1, e=1)], MET),
                ([seg(bound, e=1)], REVIEW),
                ([seg(bound + 1, e=1)], REVIEW),
                ([seg(bound + 2, e=1)], FAIL),
                ([seg(bound, r=1)], REVIEW),
                ([seg(0, 1, r=1)], REVIEW),
                ([seg(1, 0)], REVIEW),
                ([seg(bound + 1), seg(0, 0)], REVIEW),
                ([seg(0), seg(bound, e=1), seg(bound + 1)], FAIL),
                ([], MISSING),
                (None, MISSING),
            ]:
                cases.append(
                    (dict(facts, fireProfile=dict(evidence, segments=segments)), expect)
                )
        for facts, fields, expected in [
            (base, dict(profile, adoptionConfirmed=False), REVIEW),
            (base, dict(profile, modification=None), MISSING),
            (base, dict(profile, kind="curve"), REVIEW),
            (base, dict(profile, profileConfirmed=False), MISSING),
            (base, dict(profile, gradeApproval=None), MISSING),
            (base, dict(profile, gradeApproval=True, sprinklerApproved=True), MISSING),
            (
                base,
                dict(
                    profile,
                    gradeApproval=True,
                    sprinklerApproved=True,
                    authorityConfirmed=False,
                    approvalRef="A",
                ),
                REVIEW,
            ),
            (base, dict(profile, gradeApproval=True), MISSING),
            (base, dict(profile, gradeApproval=True, sprinklerApproved=False), REVIEW),
            (
                base,
                dict(
                    profile,
                    kind="intersection",
                    gradeApproval=True,
                    sprinklerApproved=True,
                ),
                REVIEW,
            ),
            (
                county,
                dict(yamhill, gradeApproval=True, sprinklerApproved=True),
                MISSING,
            ),
            (county, dict(protected, kind="turnaround"), REVIEW),
            (county, dict(protected, gradeApproval=False), REVIEW),
            (county, dict(protected, authorityConfirmed=None), MISSING),
            (county, dict(protected, authorityConfirmed=False), REVIEW),
            (county, dict(protected, approvalRef="   "), MISSING),
            (county, dict(protected, approvedBasis="custom"), REVIEW),
            (county, dict(protected, pavedConfirmed=False), REVIEW),
            (county, dict(protected, pavedConfirmed=None), MISSING),
            (county, dict(protected, sprinklerApproved=None), MISSING),
            (county, dict(protected, sprinklerApproved=False), REVIEW),
            (county, dict(yamhill, roadStandardsCleared=None), MISSING),
            (base, dict(profile, roadStandardsCleared=False), REVIEW),
            (base, dict(profile, approvedBasis="paved"), REVIEW),
            (county, profile, "inapplicable"),
            (base, yamhill, "inapplicable"),
            (dict(base, edition="2025 OFC"), profile, REVIEW),
            (dict(base, coverageConfirmed=False), profile, MISSING),
        ]:
            cases.append(
                (dict(facts, fireProfile=dict(fields, segments=[seg(0)])), expected)
            )
        results = query({"action": "building", "facts": [f for f, _ in cases]})[
            "findings"
        ]
        self.assertEqual(len(results), len(cases))
        for finding, (f, expected) in zip(results, cases):
            with self.subTest(case=f):
                self.assertEqual(finding["status"], expected)
                if expected in (MET, FAIL):
                    grade = finding["spec"]["grade"]
                    self.assertEqual(finding["measured"], len(grade["failed"]))
                    if len(f["fireProfile"]["segments"]) == 3:
                        self.assertEqual(grade["failed"], [3])
                        self.assertEqual(grade["uncertain"], [2])
                else:
                    self.assertIsNone(finding["measured"])
                    self.assertIsNone(finding["spec"]["limit"])
        examples = [
            dict(base, fireProfile=dict(profile, segments=[s]))
            for s in [seg(150010, e=2, r=1), seg(400000, e=160000)]
        ]
        out = query({"action": "buildingReport", "facts": examples})["findings"]
        self.assertIn("149.997 mm", out[0]["target"])
        self.assertNotIn("target", out[1])

    def test_county_guide(self):
        entries = query(
            {"action": "buildingInventory", "discipline": "fire", "prefix": "D103.2"}
        )
        source = "Yamhill access and supply guide April 2026"
        self.assertEqual(entries["locatorCounts"][source], 55)
        self.assertTrue(
            {"ORS 368.039", "ORS 455.610", "OAR 918-480-0125"}
            <= entries["sources"].keys()
        )
        guide = [r for r in entries["locators"] if r["source"] == source]
        self.assertEqual(len(guide), 1)
        self.assertEqual(
            (guide[0]["page"], guide[0]["printedPage"], guide[0]["rules"]),
            (7, "8", ["yamhillFireGrade"]),
        )
        draft = query(
            {"action": "buildingInventory", "discipline": "fire", "prefix": "505.1"}
        )["locators"]
        self.assertTrue(
            any(
                r["source"] == source and r["scope"] == "review" and "Draft" in r["gap"]
                for r in draft
            )
        )

    def test_electrical_records(self):
        base = {
            "subject": "SECRET",
            "evidenceRef": "SECRET",
            "edition": "2026 OESC",
            "scopeConfirmed": True,
            "exceptionsCleared": True,
            "coverageConfirmed": True,
            "unit": "determination",
            "doorSection": "110.26(C)(3)",
            "ratedAmps": 800,
            "qualifyingDevices": True,
            "excludedDwelling": False,
            "entranceAndEgress": True,
            "distanceUm": 7599999,
            "distanceErrorUm": 0,
            "unitBasis": "SI",
            "measured": 1,
            "uncertainty": 0,
        }
        dev = {
            "kind": "panic",
            "recordConfirmed": True,
            "singleLeaf": True,
            "osscVerified": True,
            "leafUm": 900000,
            "leafErrorUm": 0,
            "actuatorUm": 450000,
            "actuatorErrorUm": 0,
            "balanced": True,
            "panicRequired": True,
            "pushPad": True,
            "reachUm": 450000,
            "reachErrorUm": 0,
            "ul305": True,
            "forceBasis": "SI",
            "peakMilli": 67000,
            "forceErrorMilli": 0,
        }
        examples, expected = [], []

        def add(rule, status, changes=None, **fields):
            examples.append(
                dict(base, rule=rule, exitDevice=dict(dev, **(changes or {})), **fields)
            )
            expected.append(status)

        outside = "inapplicable"
        add("personnelHardware", MET)
        add("personnelHardware", FAIL, {"kind": "absent"})
        add("personnelHardware", MISSING, doorSection=None)
        add("personnelHardware", outside, ratedAmps=799)
        add("personnelHardware", outside, excludedDwelling=True)
        add("personnelHardware", outside, distanceUm=7600000)
        add("personnelHardware", REVIEW, distanceErrorUm=1)
        add("personnelHardware", REVIEW, {"singleLeaf": False})
        add(
            "personnelHardware",
            MET,
            doorSection="110.33(A)(3)",
            ratedAmps=None,
            excludedDwelling=True,
        )
        add(
            "personnelHardware",
            outside,
            doorSection="110.33(A)(3)",
            entranceAndEgress=False,
        )
        add("personnelHardware", MISSING, doorSection="110.33(A)(3)", distanceUm=None)
        enclosure = {
            "doorSection": "110.31(A)(4)",
            "distanceUm": None,
            "unitBasis": None,
            "ratedAmps": None,
        }
        add(
            "personnelOpening",
            MET,
            **enclosure,
            personnelDoor=True,
            measured=90000,
            unit="millidegrees",
        )
        add("personnelHardware", outside, **enclosure, personnelDoor=False)
        add(
            "electricalLocks",
            MET,
            {"lockInstalled": True, "keptLocked": True, "qualifiedOnly": True},
            **enclosure,
        )
        add(
            "electricalLocks",
            FAIL,
            {"lockInstalled": True, "keptLocked": True, "qualifiedOnly": False},
            **enclosure,
        )
        add("electricalLocks", FAIL, {"lockInstalled": False}, **enclosure)
        add(
            "electricalLocks",
            REVIEW,
            {"lockInstalled": False, "keptLocked": True},
            **enclosure,
        )
        add("exitListing", MET)
        add("exitListing", MISSING, {"kind": "fireExit"})
        add("exitListing", FAIL, {"kind": "fireExit", "ul10c": False})
        add("exitListing", MET, {"kind": "fireExit", "ul10c": True})
        for rule in ("exitListing", "balancedPad", "exitActuator", "exitForce"):
            add(rule, MISSING, {"osscVerified": None})
            add(rule, REVIEW, {"osscVerified": False})
        for rule, key in [("balancedPad", "reach"), ("exitActuator", "actuator")]:
            add(rule, MET)
            add(rule, FAIL, {key + "Um": 450001 if key == "reach" else 449999})
            add(rule, REVIEW, {key + "ErrorUm": 1})
            add(rule, REVIEW, {"leafErrorUm": 1})
            add(rule, MISSING, {key + "Um": None})
        add("balancedPad", FAIL, {"pushPad": False, "reachUm": None})
        add("balancedPad", outside, {"balanced": False})
        for basis, unit, limit in [("SI", "mN", 67000), ("US", "milli-lbf", 15000)]:
            for delta, error, status in [
                (0, 0, MET),
                (1, 0, FAIL),
                (0, 1, REVIEW),
                (1, 1, REVIEW),
                (-1, 1, MET),
                (0, None, MISSING),
            ]:
                add(
                    "exitForce",
                    status,
                    {
                        "peakMilli": limit + delta,
                        "forceErrorMilli": error,
                        "forceBasis": basis,
                    },
                    unit=unit,
                )
        for groups, status in [
            ([], MISSING),
            (None, MISSING),
            ([False, False], FAIL),
            ([False, True], MET),
        ]:
            add(
                "panelControls",
                status,
                lightReview={"reviewConfirmed": True, "independent": groups},
            )
        for action in ("buildingReport", "buildingNotice"):
            report = query({"action": action, "facts": examples})
            self.assertNotIn("SECRET", json.dumps(report))
            rows = report["findings"]
            self.assertEqual([r["status"] for r in rows], expected)
            self.assertTrue(rows[8]["source"].endswith("#page=4"))
            self.assertIn("110.31(A)(4)", rows[11]["citation"])
            if action == "buildingNotice":
                self.assertNotRegex(
                    json.dumps(report), r"450000|450001|67000|lbf|mN|±|UL 305|UL 10C"
                )
            else:
                self.assertIn("15.001 lbf", json.dumps(report))
                self.assertIn("67.001 N", json.dumps(report))

    def test_register(self):
        with (DATA.parents[2] / "audit/building-checks.csv").open() as f:
            registry = [
                row for row in csv.DictReader(f) if row["status"] == "experimental"
            ]
        self.assertEqual(len(registry), 1161)
        self.assertEqual(set(ADVICE), {r["rule"] for r in registry})
        examples = [{"rule": row["rule"], "subject": "inventory"} for row in registry]
        result = query({"action": "building", "facts": examples})
        for row, finding in zip(registry, result["findings"]):
            self.assertEqual(finding["spec"]["edition"], row["edition"])
            self.assertEqual(finding["status"], MISSING)
            self.assertEqual(len(bytes.fromhex(row["sha256"])), 32)

    def test_export_boundaries_across_rules(self):
        secret = "PRIVATE_SENTINEL"
        private = dict.fromkeys(
            [
                "subject",
                "evidenceRef",
                "notes",
                "edition",
                "unit",
                "applianceLocation",
                "alterationSection",
                "unitBasis",
                "useType",
                "climateZone",
                "currentKind",
                "scope",
                "excluded",
                "citation",
                "source",
                "reason",
            ],
            secret,
        )
        examples = [dict(private, rule=rule, scopeConfirmed=True) for rule in ADVICE]
        report = query({"action": "buildingReport", "facts": examples})
        self.assertNotIn(secret, json.dumps(report))
        self.assertEqual(set(report), {"findings", "warning"})
        self.assertEqual([r["rule"] for r in report["findings"]], list(ADVICE))
        for result in report["findings"]:
            self.assertEqual(
                set(result),
                {
                    "item",
                    "rule",
                    "status",
                    "edition",
                    "citation",
                    "source",
                    "why",
                    "checkScope",
                    "outsideCheck",
                    "nextStep",
                },
            )
            self.assertTrue(result["checkScope"] and result["outsideCheck"])
            self.assertIn(result["status"], (MISSING, REVIEW))

    def test_notice_templates(self):
        # Exercise every failure template independently of the geometric fixtures.
        self.assertEqual(set(ISSUE), set(ADVICE))
        facts = [{"rule": rule, "subject": "PRIVATE_MARKER"} for rule in ADVICE]
        decision = query({"action": "building", "facts": facts})
        for finding in decision["findings"]:
            finding.update(status=FAIL, reason="PRIVATE_MARKER", measured=123456789)
            finding["spec"]["limit"] = 123456789
            finding["spec"]["supportIssues"] = ["PRIVATE_MARKER"]
            finding["spec"]["installationIssues"] = ["PRIVATE_MARKER"]
            finding["spec"]["accessIssues"] = ["PRIVATE_MARKER"]
            finding["spec"]["interfaceIssues"] = ["PRIVATE_MARKER"]
            finding["spec"]["retrofitIssue"] = "PRIVATE_MARKER"
            finding["spec"]["garageIssues"] = ["PRIVATE_MARKER"]
            finding["spec"]["energyForm"] = {"issues": ["PRIVATE_MARKER"]}
        notices = notices_only(decision)
        self.assertNotIn("PRIVATE_MARKER", json.dumps(notices))
        self.assertNotIn("123456789", json.dumps(notices))
        self.assertEqual(len(notices["findings"]), len(ISSUE))
        for i, row in enumerate(notices["findings"], 1):
            self.assertEqual(
                set(row),
                {
                    "item",
                    "rule",
                    "status",
                    "edition",
                    "citation",
                    "source",
                    "why",
                    "nextStep",
                    "checkScope",
                    "outsideCheck",
                },
            )
            self.assertEqual(row["item"], i)
            self.assertEqual(row["why"], ISSUE[row["rule"]])
            for k in ("why", "nextStep", "checkScope", "outsideCheck"):
                self.assertTrue(row[k])
                self.assertNotRegex(
                    row[k], r"\d\s*(?:°|%|mm|inches|feet|degrees|ft\b)|[±$]"
                )
            self.assertNotRegex(row["why"], r"\d")
            self.assertTrue(row["citation"] and row["source"] and row["edition"])

    def test_notice(self):
        panel, hvac = json.loads((DATA / "facts.json").read_text())["facts"]
        secret = "PRIVATE_MARKER"
        panel.update(subject=secret, evidenceRef=secret, reason=secret, citation=secret)
        facts = [
            panel,
            dict(panel, measured=700000),
            hvac,
            dict(panel, measured=914400),
            dict(panel, scopeConfirmed=None),
            dict(panel, scopeConfirmed=False),
        ]
        notice = query({"action": "buildingNotice", "facts": facts})
        encoded = json.dumps(notice)
        for value in (
            secret,
            "800",
            "700",
            "914",
            "915",
            " mm",
            "target",
            '"change"',
            "basis",
            "assumptions",
        ):
            self.assertNotIn(value, encoded)
        rows = notice["findings"]
        self.assertEqual(
            [r["status"] for r in rows],
            [FAIL, FAIL, MET, REVIEW, MISSING, "inapplicable"],
        )
        self.assertEqual(dict(rows[0], item=2), rows[1])
        self.assertIn("too shallow", rows[0]["why"])
        self.assertIn("obstruction", rows[0]["nextStep"])
        self.assertIn("110.26(A)(1)", rows[0]["citation"])
        for row in rows[2:]:
            self.assertNotIn("obstruction", row["nextStep"])
        with self.assertRaises(ValueError) as ctx:
            query({"action": "buildingNotice", "facts": [dict(panel, rule=secret)]})
        self.assertNotIn(secret, str(ctx.exception))

    def test_findings_only(self):
        panel, hvac = json.loads((DATA / "facts.json").read_text())["facts"]
        secret = "PRIVATE_SENTINEL"
        panel.update(subject=secret, evidenceRef=secret, privateNote=secret)
        roof = dict(
            panel,
            rule="roofLayerWeight",
            unit="milli-lb/ft2",
            edition="2025 OSSC (April 2026)",
            measured=3170,
            uncertainty=10,
        )
        facts = [
            panel,
            hvac,
            roof,
            dict(panel, measured=914400),
            dict(panel, scopeConfirmed=None),
            dict(panel, scopeConfirmed=False),
            dict(panel, unitBasis=secret),
            dict(panel, unitBasis="SI"),
            dict(roof, measured=8000, uncertainty=4000),
        ]
        report = query({"action": "buildingReport", "facts": facts, "notes": secret})
        self.assertNotIn(secret, json.dumps(report))
        self.assertNotIn("assumptions", report)
        self.assertNotIn("evidenceRef", json.dumps(report))
        results = report["findings"]
        self.assertEqual([f["item"] for f in results], list(range(1, len(facts) + 1)))
        self.assertEqual(
            [f["status"] for f in results],
            [FAIL, MET, FAIL, REVIEW, MISSING, "inapplicable", REVIEW, FAIL, FAIL],
        )
        self.assertIn("800 mm ± 1 mm", results[0]["why"])
        self.assertIn("Clear depth", results[0]["checkScope"])
        self.assertIn("dedicated space", results[0]["outsideCheck"])
        self.assertIn("below the minimum", results[0]["why"])
        self.assertIn("above the maximum", results[2]["why"])
        self.assertEqual(results[0]["target"], "915.4 mm")
        self.assertEqual(results[0]["change"], "Increase by 115.4 mm")
        self.assertEqual(results[0]["basis"], "US customary")
        self.assertEqual(results[2]["change"], "Decrease by 0.18 lb/ft²")
        self.assertEqual(results[7]["target"], "901 mm")
        self.assertNotIn("target", results[8])
        for r in results:
            self.assertTrue(r["source"].startswith("https://"))
            if r["status"] != FAIL:
                self.assertNotIn("change", r)
                self.assertNotIn("target", r)
        with self.assertRaises(ValueError) as ctx:
            query({"action": "buildingReport", "facts": [dict(panel, rule=secret)]})
        self.assertNotIn(secret, str(ctx.exception))

    def test_residential_access(self):
        cases, expected = [], []

        def check(rule, state, **changes):
            f = {
                "rule": "home" + rule,
                "unit": "um",
                "subject": "PRIVATE",
                "edition": "2023 ORSC",
                "evidenceRef": "PRIVATE",
                "scopeConfirmed": True,
                "exceptionsCleared": True,
                "coverageConfirmed": True,
                "applianceLocation": "attic",
                "newStructure": True,
                "unitBasis": "US",
                "uncertainty": 0,
                "measured": 15240000,
                "clearWidthUm": 558800,
                "clearHeightUm": 1828800,
                "profileErrorUm": 0,
                "directAccessException": False,
            }
            cases.append(dict(f, **changes))
            expected.append(state)

        check("RouteLength", MET)
        check("RouteLength", FAIL, measured=15240001)
        check("RouteLength", FAIL, clearHeightUm=1828799)
        check("RouteLength", REVIEW, profileErrorUm=1)
        check("RouteLength", MISSING, newStructure=None)
        check("RouteLength", REVIEW, newStructure=False)
        check("RouteLength", REVIEW, edition="2026 ORSC")
        check("RouteLength", REVIEW, applianceLocation="room")
        check("RouteLength", MISSING, clearWidthUm=None)
        check("RouteLength", "inapplicable", applianceLocation="underfloor")
        check(
            "RouteLength",
            FAIL,
            applianceLocation="underfloor",
            unitBasis="SI",
            clearWidthUm=559000,
            clearHeightUm=1828999,
        )
        check(
            "RouteLength",
            "inapplicable",
            applianceLocation="underfloor",
            unitBasis="SI",
            clearWidthUm=559000,
            clearHeightUm=1829000,
        )
        check(
            "RouteWidth",
            MISSING,
            applianceLocation="underfloor",
            directAccessException=True,
        )
        check(
            "RouteWidth",
            "inapplicable",
            applianceLocation="underfloor",
            directAccessException=True,
            accessOpen=True,
        )
        check("OpeningShort", MISSING, applianceLocation="underfloor")
        check(
            "OpeningShort",
            FAIL,
            applianceLocation="underfloor",
            roughFrameConfirmed=True,
            measured=558799,
        )
        check("OpeningShort", REVIEW, measured=508000, uncertainty=1)
        check("OpeningShort", MET, directAccessException=True, measured=508000)
        check("OpeningShort", REVIEW, newStructure=False, measured=508000)
        check("OpeningLong", FAIL, measured=761999)
        check("AtticDeck", FAIL, measured=609999, unitBasis="SI")
        check(
            "Lining",
            "inapplicable",
            applianceLocation="underfloor",
            gradeDepthUm=304800,
            gradeErrorUm=0,
        )
        check(
            "Lining",
            FAIL,
            applianceLocation="underfloor",
            gradeDepthUm=304801,
            gradeErrorUm=0,
            measured=101599,
        )
        check("Service", "inapplicable", directAccessException=True)
        check(
            "Service",
            MISSING,
            applianceLocation="underfloor",
            directAccessException=True,
            accessOpen=True,
        )
        check(
            "Service",
            MET,
            applianceLocation="underfloor",
            directAccessException=True,
            accessOpen=True,
            levelConfirmed=True,
            serviceSideConfirmed=True,
            footprintConfirmed=True,
            serviceRects=[{"widthUm": 762000, "depthUm": 762000}],
        )
        self.assertEqual(statuses(cases), expected)

    def test_passage_limits(self):
        base = {
            "subject": "route",
            "edition": "2025 OMSC",
            "scopeConfirmed": True,
            "exceptionsCleared": True,
            "coverageConfirmed": True,
            "unit": "um",
            "unitBasis": "US",
            "uncertainty": 0,
            "evidenceRef": "fixture",
            "surveyHeightUm": 2100000,
            "surveyWidthUm": 1000000,
            "directAccessException": False,
        }
        cases, expected = [], []
        for location, unit, width, height in [
            ("room", "US", 914400, 2032000),
            ("room", "SI", 914000, 2032000),
            ("attic", "US", 558800, 762000),
            ("underfloor", "SI", 559000, 762000),
        ]:
            for suffix, minimum in [("Width", width), ("Height", height)]:
                f = dict(
                    base,
                    rule="applianceRoute" + suffix,
                    applianceLocation=location,
                    unitBasis=unit,
                    measured=minimum,
                )
                cases.extend(
                    [
                        f,
                        dict(f, measured=minimum - 1),
                        dict(f, uncertainty=1),
                        dict(f, unitBasis=None),
                    ]
                )
                expected.extend([MET, FAIL, REVIEW, MISSING])
        f = dict(
            base,
            applianceLocation="attic",
            rule="applianceRouteLength",
            measured=6096000,
            clearWidthUm=558800,
            clearHeightUm=1828799,
            profileErrorUm=0,
        )
        for change, status in [
            ({}, MET),
            ({"measured": 6096001}, FAIL),
            ({"uncertainty": 1}, REVIEW),
            ({"directAccessException": None}, MISSING),
            ({"directAccessException": True}, "inapplicable"),
            ({"clearHeightUm": None}, MISSING),
            ({"applianceLocation": "unknown"}, REVIEW),
            ({"measured": 15240000, "clearHeightUm": 1828800}, MET),
            ({"measured": 15240001, "clearHeightUm": 1828800}, FAIL),
            (
                {"measured": 15240000, "clearHeightUm": 1828800, "profileErrorUm": 1},
                REVIEW,
            ),
            (
                {
                    "measured": 15250000,
                    "clearHeightUm": 1829000,
                    "clearWidthUm": 559000,
                    "unitBasis": "SI",
                },
                MET,
            ),
            (
                {
                    "measured": 15250001,
                    "clearHeightUm": 1829000,
                    "clearWidthUm": 559000,
                    "unitBasis": "SI",
                },
                FAIL,
            ),
            (
                {"measured": 7000000, "clearHeightUm": 2000000, "clearWidthUm": 558799},
                FAIL,
            ),
        ]:
            cases.append(dict(f, **change))
            expected.append(status)
        f.update(applianceLocation="underfloor", measured=20000000)
        for h, e, result in [
            (1828799, 0, FAIL),
            (1828800, 0, REVIEW),
            (1928999, 0, REVIEW),
            (1929000, 0, "inapplicable"),
            (1929000, 1, REVIEW),
            (1929001, 1, "inapplicable"),
        ]:
            cases.append(
                dict(f, clearHeightUm=h, profileErrorUm=e, clearWidthUm=600000)
            )
            expected.append(result)
        self.assertEqual(statuses(cases), expected)

    def test_voltage_rows(self):
        base = json.loads((DATA / "facts.json").read_text())["facts"][0]
        cases, expected = [], []
        for volts, kind, depths in [
            (1, "AC", [36, 36, 36]),
            (150, "DC", [36, 36, 36]),
            (151, "AC", [36, 42, 48]),
            (600, "DC", [36, 42, 48]),
            (601, "AC", [36, 48, 60]),
            (1000, "AC", [36, 48, 60]),
            (1001, "DC", [36, 48, 60]),
            (1500, "DC", [36, 48, 60]),
        ]:
            for condition, depth in enumerate(depths, 1):
                exact = depth * 25400
                f = dict(
                    base,
                    currentKind=kind,
                    voltsToGround=volts,
                    systemVolts=volts,
                    facingCondition=condition,
                    measured=exact,
                    uncertainty=0,
                )
                cases.extend(
                    [
                        f,
                        dict(f, measured=exact - 1),
                        dict(f, uncertainty=1),
                        dict(f, probeUm=exact - 1),
                    ]
                )
                expected.extend([MET, FAIL, REVIEW, MISSING])
                metric = {36: 900000, 42: 1000000, 48: 1200000, 60: 1500000}[depth]
                si = dict(f, unitBasis="SI", measured=metric)
                cases.extend(
                    [si, dict(si, measured=metric - 1), dict(si, unitBasis="US")]
                )
                expected.extend([MET, FAIL, FAIL])
        for key in ["unitBasis", "systemVolts", "energizedService", "currentKind"]:
            cases.append(dict(base, **{key: None}))
            expected.append(MISSING)
        cases.extend(
            [
                dict(base, systemVolts=1100),
                dict(base, energizedService=False),
                dict(base, unitBasis="mm"),
                dict(base, systemVolts=60),
            ]
        )
        expected.extend([REVIEW, "inapplicable", REVIEW, REVIEW])
        for volts, kind, condition, status in [
            (0, "AC", 1, REVIEW),
            (1001, "AC", 1, REVIEW),
            (1501, "DC", 2, REVIEW),
            (1001, None, 1, MISSING),
            (480, "AC", None, MISSING),
            (480, "AC", 0, REVIEW),
            (480, "AC", 4, REVIEW),
            (120, "unknown", 1, REVIEW),
        ]:
            cases.append(
                dict(
                    base,
                    voltsToGround=volts,
                    systemVolts=volts,
                    currentKind=kind,
                    facingCondition=condition,
                )
            )
            expected.append(status)
        self.assertEqual(statuses(cases), expected)

    def test_retained_location(self):
        f = json.loads((DATA / "facts.json").read_text())["facts"][0]
        f.update(
            rule="replacementDepth",
            installedYear=1978,
            installedMonth=6,
            conductorsAdequate=True,
            existingLocation=True,
            otherRequirementsMet=True,
            measured=762000,
            uncertainty=0,
        )
        cases, expected = [], []
        for update, status in [
            ({}, MET),
            ({"measured": 761999}, FAIL),
            ({"installedMonth": 7}, "inapplicable"),
            ({"installedYear": 1977, "installedMonth": 12}, MET),
            ({"installedYear": 0}, REVIEW),
            ({"installedMonth": 13}, REVIEW),
            ({"installedMonth": None}, MISSING),
            ({"existingLocation": False}, "inapplicable"),
            ({"voltsToGround": 151}, "inapplicable"),
            ({"otherRequirementsMet": False}, REVIEW),
            ({"otherRequirementsMet": None}, MISSING),
            ({"conductorsAdequate": False}, MISSING),
            ({"conductorsAdequate": False, "conduitAdequate": True}, MET),
            ({"conductorsAdequate": False, "conduitAdequate": False}, REVIEW),
        ]:
            cases.append(dict(f, **update))
            expected.append(status)
        self.assertEqual(statuses(cases), expected)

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
                MISSING,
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

    def check_inspection_records(self, name, suffix="26", *, appliance=False):
        path = DATA / (name + suffix + ".ifc")
        self.manifest = json.loads(path.with_suffix(".json").read_text())
        rows = review(path, self.manifest, findings_only=True)["findings"]
        self.assertTrue(rows)
        self.assertNotIn("PRIVATE", json.dumps(rows))
        if appliance:
            # These inspection-only models cannot establish service clearance.
            self.assertEqual(
                {r["status"] for r in rows if r["rule"] == "applianceDepth"}, {MISSING}
            )
            rows = [r for r in rows if r["rule"] != "applianceDepth"]
            self.assertTrue(rows)
        for rule in {r["rule"] for r in rows}:
            self.assertTrue(
                {MET, FAIL} <= {r["status"] for r in rows if r["rule"] == rule}, rule
            )
        return path.read_text()

    def test_ifc_fenestration(self):
        src = self.check_inspection_records("fenestration")
        cases = []
        for old, new, state in [
            ("'RateError',$,IFCINTEGER(0)", "'RateError',$,IFCINTEGER(1)", REVIEW),
            ("'window'", "'swingingDoor'", MISSING),
            ("'US'", "'SI'", MISSING),
            (
                "'SiteBuilt',$,IFCBOOLEAN(.F.)",
                "'SiteBuilt',$,IFCBOOLEAN(.T.)",
                "inapplicable",
            ),
            (
                "'Prescriptive',$,IFCBOOLEAN(.T.)",
                "'Prescriptive',$,IFCBOOLEAN(.F.)",
                REVIEW,
            ),
            ("PRIVATE-20", "MISMATCH", MISSING),
        ]:
            self.assertIn(old, src)
            facts, _ = self.changed(src.replace(old, new))
            cases.append((facts[0], state))
        self.assertEqual(statuses([f for f, _ in cases]), [s for _, s in cases])

    def test_ifc_backup(self):
        src = self.check_inspection_records("backup")
        cases = []
        for old, new, i, state in [
            ("'resistance'", "'unknown'", 0, REVIEW),
            ("'resistance'", "'none'", 0, "inapplicable"),
            ("'Defrost',$,IFCBOOLEAN(.T.)", "'Defrost',$,IFCBOOLEAN(.F.)", 1, FAIL),
            (
                "'UtilityResponse',$,IFCBOOLEAN(.F.)",
                "'UtilityResponse',$,IFCBOOLEAN(.T.)",
                3,
                MET,
            ),
            (
                "'Operating',$,IFCBOOLEAN(.T.)",
                "'Operating',$,IFCBOOLEAN(.F.)",
                1,
                "inapplicable",
            ),
        ]:
            self.assertIn(old, src)
            facts, _ = self.changed(src.replace(old, new))
            cases.append((facts[i], state))
        facts, _ = self.changed(src)
        for fact in (facts[1], facts[3]):
            fact["supplementalHeatReview"].pop("shortfall")
        cases.extend([(facts[1], MET), (facts[3], MISSING)])
        self.assertEqual(statuses([f for f, _ in cases]), [s for _, s in cases])

    def test_ifc_air(self):
        src = self.check_inspection_records("air-barrier")
        cases = []
        for old, new, rule, state in [
            ("'table'", "'blowerDoor'", "airGeneral26", "inapplicable"),
            ("'table'", "'PRIVATE_VALUE'", "airDuctTest26", MET),
            (
                "'BarrierAligned',$,IFCBOOLEAN(.T.)",
                "'BarrierAligned',$,IFCBOOLEAN(.F.)",
                "airGeneral26",
                FAIL,
            ),
            (
                "'BarrierContinuous',$,IFCBOOLEAN(.T.)",
                "'BarrierContinuous',$,IFCBOOLEAN(.F.)",
                "airContinuity26",
                FAIL,
            ),
            ("'none'", "'PRIVATE_VALUE'", "airSealant26", REVIEW),
            ("IFCINTEGER(3000)", "IFCINTEGER(3250)", "airDuctTest26", REVIEW),
        ]:
            self.assertIn(old, src)
            facts, _ = self.changed(src.replace(old, new))
            cases.append((next(f for f in facts if f["rule"] == rule), state))
        self.assertEqual(statuses([f for f, _ in cases]), [s for _, s in cases])
        export = query({"action": "buildingReport", "facts": [cases[1][0]]})
        self.assertNotIn("PRIVATE", json.dumps(export))

    def test_ifc_simulation(self):
        src = self.check_inspection_records("simulation")
        cases = []
        for old, new, state in [
            ("IFCINTEGER(84000)", "IFCINTEGER(85000)", REVIEW),
            ("IFCINTEGER(84000)", "IFCINTEGER(86000)", FAIL),
            ("'USD-cent'", "'Btu'", MISSING),
            (
                "'SimulationPath',$,IFCBOOLEAN(.T.)",
                "'SimulationPath',$,IFCBOOLEAN(.F.)",
                "inapplicable",
            ),
            (
                "'AnnualPairVerified',$,IFCBOOLEAN(.T.)",
                "'AnnualPairVerified',$,IFCBOOLEAN(.F.)",
                REVIEW,
            ),
        ]:
            self.assertIn(old, src)
            facts, _ = self.changed(src.replace(old, new))
            cases.append((facts[0], state))
        self.assertEqual(statuses([f for f, _ in cases]), [s for _, s in cases])

    def test_ifc_dwelling_paths(self):
        import ifcopenshell

        path = DATA / "energy-rating26.ifc"
        self.manifest = json.loads(path.with_suffix(".json").read_text())
        model = ifcopenshell.open(str(path))
        dwelling = model[100]
        assertion = self.manifest["energyRatingReviews"][dwelling.GlobalId]
        self.manifest["simulationReviews"] = {dwelling.GlobalId: assertion}
        ref = model.createIfcPropertySingleValue(
            "RecordRef", None, model.createIfcIdentifier(assertion["recordRef"]), None
        )
        elected = model.createIfcPropertySingleValue(
            "SimulationPath", None, model.createIfcBoolean(True), None
        )
        pset = model.createIfcPropertySet(
            "0000000000000000000900", None, "OregonSimulation", None, [ref, elected]
        )
        model.createIfcRelDefinesByProperties(
            "0000000000000000000901", None, None, None, [dwelling], pset
        )
        with self.assertRaisesRegex(ValueError, "conflicting dwelling energy paths"):
            self.changed(model.to_string())
        elected.NominalValue.wrappedValue = False
        facts, _ = self.changed(model.to_string())
        self.assertEqual(len(facts), 31)
        self.assertEqual(
            {f["rule"] for f in facts if "simulationReview" in f},
            {
                "simAnnual26",
                "simEnvelope26",
                "simTool26",
                "simInputs26",
                "simVendor26",
                "simPermit26",
                "simOccupancy26",
            },
        )

    def test_ifc_window_u(self):
        path = DATA / "window-u26.ifc"
        self.manifest = json.loads(path.with_suffix(".json").read_text())
        src = path.read_text()
        facts, _ = extract(path, self.manifest)
        self.assertEqual(statuses(facts), [MET, FAIL])
        rating = facts[0]["envelopeOpeningsReview"]["maxWindowMilliU"]
        self.assertEqual(rating, {"value": 246, "error": 3})
        cases = []
        for old, new, state in [
            ("MEASURE(1.4)", "MEASURE(1.533)", REVIEW),
            ("MEASURE(1.4)", "MEASURE(0.)", MISSING),
            ("THERMALTRANSMITTANCEMEASURE", "REAL", MISSING),
            ("'ThermalTransmittance'", "'Other'", MISSING),
            ("#42,-2", "#42,2", MISSING),
            ("MEASURE(1.4),$", "MEASURE(1.4),#48", MET),
        ]:
            self.assertIn(old, src)
            changed, _ = self.changed(src.replace(old, new))
            cases.append((changed[0], state))
        for field, value, state in [
            ("wholeWindowConfirmed", False, MISSING),
            ("errorMilliSI", None, MISSING),
            ("alterationBasis", "architectural", MET),
            ("prescriptive", False, REVIEW),
        ]:
            self.manifest = json.loads(path.with_suffix(".json").read_text())
            self.manifest["alterationWindowReviews"][facts[1]["subject"]][field] = value
            cases.append((extract(path, self.manifest)[0][1], state))
        self.assertEqual(statuses([f for f, _ in cases]), [s for _, s in cases])

    def test_ifc_envelope(self):
        src = self.check_inspection_records("envelope-openings")
        facts, _ = self.changed(src)
        record = facts[0]["envelopeOpeningsReview"]
        cases = []
        for rule, updates, state in [
            (
                "envelopeAlteration26",
                {
                    "alterationWindows": True,
                    "alterationBasis": "table",
                    "maxWindowMilliU": {"value": 270, "error": 1},
                },
                REVIEW,
            ),
            (
                "envelopeAlteration26",
                {"alterationWindows": True, "alterationBasis": "mixed"},
                REVIEW,
            ),
            (
                "envelopeHeaders26",
                {"deepHeaders": True, "minDeepHeaderMilliR": None},
                MISSING,
            ),
            ("envelopeHydronic26", {"slabOnGrade": False}, "inapplicable"),
            (
                "envelopePerimeter26",
                {
                    "slabOnGrade": True,
                    "monolithic": True,
                    "perimeterContinuous": True,
                    "startsAtSlabTop": True,
                    "reachesThickenedEdgeBottom": True,
                    "minRunMilliInch": None,
                },
                MET,
            ),
        ]:
            cases.append(
                (
                    dict(
                        facts[0],
                        rule=rule,
                        envelopeOpeningsReview={**record, **updates},
                    ),
                    state,
                )
            )
        self.assertEqual(statuses([f for f, _ in cases]), [s for _, s in cases])

    def test_ifc_insulation(self):
        src = self.check_inspection_records("insulation")
        facts, _ = self.changed(src)
        record = facts[0]["insulationReview"]
        cases = []
        for rule, updates, state in [
            (
                "insulationVent26",
                {
                    "unlistedVent": True,
                    "lengthUnit": "mm",
                    "ventGapMilli": {"value": 76000, "error": 1},
                    "sleevePermanent": True,
                    "sleeveNoncombustible": True,
                },
                REVIEW,
            ),
            (
                "insulationVent26",
                {"unlistedVent": True, "lengthUnit": "unknown"},
                MISSING,
            ),
            ("insulationProduct26", {"instructionsFollowed": None}, MISSING),
            (
                "insulationBatt26",
                {"warmFaceFlush": False, "warmContactPracticable": False},
                REVIEW,
            ),
            ("insulationExposure26", {"exteriorExposed": False}, "inapplicable"),
            ("insulationAccess26", {"compressionAvoided": False}, FAIL),
            ("insulationVapor26", {"vaporInstallationVerified": None}, MISSING),
            (
                "insulationCover26",
                {"groundCoverPresent": False, "coverInstallationVerified": None},
                FAIL,
            ),
            ("insulationStair26", {"pullDownStair": False}, "inapplicable"),
            (
                "insulationDam26",
                {"looseFill": True, "damInstalled": True, "damPermanent": None},
                MISSING,
            ),
            (
                "insulationHatch26",
                {"accessHatch": True, "ceilingVerified": False},
                REVIEW,
            ),
        ]:
            cases.append(
                (
                    dict(facts[0], rule=rule, insulationReview={**record, **updates}),
                    state,
                )
            )
        self.assertEqual(statuses([f for f, _ in cases]), [s for _, s in cases])

    def test_ifc_fixture_efficiency(self):
        src = self.check_inspection_records("fixture-efficiency")
        facts, _ = self.changed(src)
        cases = []
        for rule, fields, state in [
            ("kitchenRate26", {"temporaryBoost": True}, REVIEW),
            ("kitchenRate26", {"metering": True}, REVIEW),
            ("kitchenRate26", {"metering": None}, MISSING),
            ("urinalVolume26", {"flushVolume": {"value": 0, "error": 0}}, MISSING),
            ("kitchenRate26", {"ors447145Exception": None}, MISSING),
            (
                "lavatoryRate26",
                {"useClass": "public", "occupancyClass": "residential"},
                REVIEW,
            ),
            ("lavatoryRate26", {"metering": True}, REVIEW),
            ("lavatoryRate26", {"ratedPressure": {"value": 60, "error": 1}}, REVIEW),
            ("urinalVolume26", {"nonwaterUrinal": True}, "inapplicable"),
            ("urinalVolume26", {"watersenseUrinal": None}, MISSING),
            ("urinalVolume26", {"ors447145Exception": True}, REVIEW),
        ]:
            fact = next(f for f in facts if f["rule"] == rule)
            record = {**fact["fixtureEfficiencyReview"], **fields}
            cases.append((dict(fact, fixtureEfficiencyReview=record), state))
        self.assertIn(".WASHHANDBASIN.", src)
        changed, _ = self.changed(src.replace(".WASHHANDBASIN.", ".SINK."))
        for before, after in zip(facts, changed):
            if before["rule"] == "lavatoryRate26":
                cases.append((after, MISSING))
        self.assertEqual(statuses([f for f, _ in cases]), [s for _, s in cases])

    def test_ifc_accessible_toilet(self):
        src = self.check_inspection_records("ada-toilet", "")
        cases = []
        for old, new, state in [
            ("PRIVATE-20", "PRIVATE-wrong", MISSING),
            (".TOILETPAN.", ".URINAL.", MISSING),
            (
                "'ExceptionOrAlternate',$,IFCBOOLEAN(.F.)",
                "'ExceptionOrAlternate',$,IFCBOOLEAN(.T.)",
                REVIEW,
            ),
            ("IFCINTEGER(430000)", "IFCINTEGER(406400)", REVIEW),
            ("IFCINTEGER(430000)", "IFCINTEGER(405399)", FAIL),
        ]:
            self.assertIn(old, src)
            facts, _ = self.changed(src.replace(old, new))
            cases.append((facts[0], state))
        self.assertEqual(statuses([f for f, _ in cases]), [s for _, s in cases])

    def test_ifc_accessible_basin(self):
        src = self.check_inspection_records("ada-basin", "")
        # An extra-deep recess behind a shallow knee profile cannot supply
        # all the missing approach space.
        short = src.replace("IFCINTEGER(787400)", "IFCINTEGER(584200)").replace(
            "IFCINTEGER(431800)", "IFCINTEGER(635000)"
        )
        floor, _ = self.changed(short)
        mismatch, _ = self.changed(src.replace(".WASHHANDBASIN.", ".SINK."))
        timed, _ = self.changed(
            src.replace(
                "'OpenMsError',$,IFCINTEGER(0)", "'OpenMsError',$,IFCINTEGER(1)"
            )
        )
        metering = next(f for f in timed if f["rule"] == "adaBasinMetering")
        self.assertEqual(
            statuses([floor[0], mismatch[0], metering]), [FAIL, MISSING, REVIEW]
        )
        automatic = next(
            f
            for f in floor
            if f["rule"] == "adaBasinFaucet"
            and f["accessibleBasinReview"].get("faucetOperation") == "automatic"
        )
        automatic["accessibleBasinReview"]["forceUnit"] = "PRIVATE-NEVER-EXPORT"
        report = query({"action": "buildingReport", "facts": [automatic]})
        self.assertNotIn("PRIVATE", json.dumps(report))

    def test_ifc_accessible_urinal(self):
        src = self.check_inspection_records("ada-urinal", "")
        cases = []
        for old, new, state in [
            (".URINAL.", ".TOILETPAN.", MISSING),
            ("PRIVATE-URINAL-1", "PRIVATE-WRONG", MISSING),
            ("IFCINTEGER(425000)", "IFCINTEGER(431800)", REVIEW),
            ("IFCINTEGER(425000)", "IFCINTEGER(433801)", FAIL),
        ]:
            self.assertIn(old, src)
            facts, _ = self.changed(src.replace(old, new))
            cases.append((facts[0], state))
        self.assertEqual(statuses([f for f, _ in cases]), [s for _, s in cases])

    def test_malformed_review_isolation(self):
        cases = []
        for name, profile, rule, bad in [
            ("rooftop-geometry", "rooftopGeometry", "rtuWeight", {"source": 123}),
            (
                "rooftop-geometry",
                "rooftopGeometry",
                "rtuDimensions",
                {"recordConfirmed": False},
            ),
            (
                "toilet-geometry",
                "toiletGeometry",
                "adaToiletSeat",
                {"scopeConfirmed": 1},
            ),
            ("toilet-geometry", "toiletGeometry", "adaToiletSeat", {"edition": []}),
            ("basin-geometry", "basinGeometry", "adaBasinHeight", {"source": []}),
            ("urinal-geometry", "urinalGeometry", "adaUrinalDepth", {"edition": []}),
            (
                "legacy-wiring26",
                "legacyWiringReviews",
                "legacySurvey",
                {"recordConfirmed": "yes"},
            ),
            (
                "legacy-wiring26",
                "legacyWiringReviews",
                "legacySurvey",
                {"recordRef": {}},
            ),
        ]:
            path = DATA / (name + ".ifc")
            manifest = json.loads(path.with_suffix(".json").read_text())
            guid = next(iter(manifest[profile]))
            manifest[profile][guid].update(bad)
            facts, _ = extract(path, manifest)
            selected = [f for f in facts if f["rule"] == rule]
            self.assertEqual(len(selected), 2)
            cases.extend(selected)
        self.assertEqual(statuses(cases), [MISSING, FAIL] * 8)

    def test_conflicting_surveys(self):
        for name, profile, survey in [
            ("toilet-geometry", "toiletGeometry", "accessibleToiletReviews"),
            ("compartment-geometry", "compartmentGeometry", "accessibleToiletReviews"),
            ("rollin-geometry", "rollinGeometry", "accessibleShowerReviews"),
            ("basin-geometry", "basinGeometry", "accessibleBasinReviews"),
            ("urinal-geometry", "urinalGeometry", "accessibleUrinalReviews"),
            ("rooftop-geometry", "rooftopGeometry", "rooftopReplacementReviews"),
        ]:
            path = DATA / (name + ".ifc")
            manifest = json.loads(path.with_suffix(".json").read_text())
            guid = next(iter(manifest[profile]))
            manifest[survey] = {guid: {}}
            with self.assertRaisesRegex(ValueError, "choose one source"):
                extract(path, manifest)

    def test_fixed_fixture_targets(self):
        for kind, expected in (
            ("basin", [("864 mm", "Decrease by 26 mm")]),
            ("urinal", [("429 mm", "Decrease by 21 mm"), ("346 mm", "Increase by 16 mm")]),
        ):
            path = DATA / (kind + "-geometry.ifc")
            manifest = json.loads(path.with_suffix(".json").read_text())
            rows = review(path, manifest, findings_only=True)["findings"]
            self.assertEqual(
                [(r["target"], r["change"]) for r in rows if r["status"] == FAIL],
                expected,
            )
            notices = review(path, manifest, qualitative=True)["findings"]
            for row in notices:
                self.assertNotIn("change", row)
                self.assertNotIn("target", row)

    def test_embedded_fixture_record(self):
        cases = []
        for kind, count in (
            ("basin", 1),
            ("urinal", 2),
            ("toilet", 4),
            ("compartment", 2),
            ("rollin", 3),
        ):
            path = DATA / (kind + "-geometry.ifc")
            self.manifest = json.loads(path.with_suffix(".json").read_text())
            profile = kind + "Geometry"
            guid = next(iter(self.manifest[profile]))
            pset = "OregonAccessible" + {
                "compartment": "Toilet",
                "rollin": "Shower",
            }.get(kind, kind.capitalize())
            step = next(
                line.split("=")[0]
                for line in path.read_text().splitlines()
                if f"IFCSANITARYTERMINAL('{guid}'" in line
            )
            end = "ENDSEC;\nEND-ISO"
            lines = [
                "#951=IFCPROPERTYSINGLEVALUE('RecordRef',$,IFCIDENTIFIER('PRIVATE-RECORD'),$);",
                f"#952=IFCPROPERTYSET('0000000000000000000952',$,'{pset}',$,(#951));",
                f"#953=IFCRELDEFINESBYPROPERTIES('0000000000000000000953',$,$,$,({step}),#952);",
            ]
            src = path.read_text().replace(end, "\n".join(lines) + "\n" + end)
            facts, detail = self.changed(src)
            self.assertIn(pset, detail[profile][guid]["problem"])
            self.assertEqual(len(facts), count * 2)
            for fact in facts:
                cases.append((fact, MISSING if fact["subject"] == guid else FAIL))
        self.assertEqual(statuses([f for f, _ in cases]), [s for _, s in cases])

    def test_ifc_rooftop_replacement(self):
        src = self.check_inspection_records("rooftop-replacement", "", appliance=True)
        cases = []
        for rule, old, new, status in [
            ("rtuWeight", ".ROOFTOPUNIT.", ".AIRHANDLER.", MISSING),
            ("rtuWeight", "IFCINTEGER(13000)", "IFCINTEGER(0)", MISSING),
            ("rtuWeight", "IFCINTEGER(13000)", "IFCINTEGER(13200)", REVIEW),
            (
                "rtuCurb",
                "'CurbSizeChanged',$,IFCBOOLEAN(.F.)",
                "'CurbSizeChanged',$,IFCBOOLEAN(.T.)",
                REVIEW,
            ),
            ("rtuCurb", "IFCLABEL('existing')", "IFCLABEL('adapter')", FAIL),
        ]:
            self.assertIn(old, src)
            facts, _ = self.changed(src.replace(old, new))
            cases.append((next(f for f in facts if f["rule"] == rule), status))
        self.assertEqual(statuses([f for f, _ in cases]), [s for _, s in cases])

    def test_ifc_heat_pump_drain(self):
        src = self.check_inspection_records("heat-pump-drain", "", appliance=True)
        facts, _ = self.changed(src.replace("ventedCrawlspace", "garageOnly"))
        wrong, _ = self.changed(src.replace("Heat pump water heater", "Fan"))
        # The garage exclusion cannot exempt an outdoor termination.
        run = next(f for f in facts if f["rule"] == "hpwhFreeze")
        end = next(f for f in facts if f["rule"] == "hpwhOutlet")
        climates = []
        for v in (273150, 273151, 273201):
            changed, _ = self.changed(
                src.replace("IFCINTEGER(273100)", f"IFCINTEGER({v})")
            )
            climates.append(next(f for f in changed if f["rule"] == "hpwhCold"))
        self.assertEqual(
            statuses(
                [
                    run,
                    end,
                    next(f for f in wrong if f["rule"] == "hpwhInstructions"),
                    *climates,
                ]
            ),
            ["inapplicable", MET, MISSING, REVIEW, REVIEW, "inapplicable"],
        )

    def test_ifc_room_accessories(self):
        path = DATA / "ada-accessories.ifc"
        self.manifest = json.loads(path.with_suffix(".json").read_text())
        src = path.read_text()
        rows = review(path, self.manifest, findings_only=True)["findings"]
        self.assertEqual([r["status"] for r in rows], [MET, FAIL, MET, FAIL])
        self.assertNotIn("PRIVATE", json.dumps(rows))
        mirror, other, shelf, low = self.manifest["roomAccessories"].values()
        mirror.update(errorUm=1, heightUm={"value": 1, "error": 0})
        del other["overLavatoryOrCounter"]
        shelf["datumConfirmed"] = False
        low["finishedFloor"] = str(20).zfill(22)
        facts, trace = self.changed(src)
        self.assertEqual(
            facts[0]["roomAccessoryReview"]["heightUm"], {"value": 890000, "error": 1}
        )
        self.assertIn("problem", trace["roomAccessories"][facts[-1]["subject"]])
        bad, _ = self.changed(src.replace("MirrorReflector", "OuterFrame"))
        remote, _ = self.changed(src.replace("-900.,0.,1190.", "-2100.,0.,1190."))
        self.assertEqual(
            statuses(facts + [bad[0], remote[0]]), [REVIEW] + [MISSING] * 5
        )

    def test_ifc_legacy_wiring(self):
        src = self.check_inspection_records("legacy-wiring")
        facts, _ = self.changed(src)
        self.assertEqual(len(facts), 20)
        cases, expected = [], []

        def check(name, status, **fields):
            base = next(f for f in facts if f["rule"] == "legacy" + name)
            cases.append(
                dict(
                    base, legacyWiringReview=dict(base["legacyWiringReview"], **fields)
                )
            )
            expected.append(status)

        for f in facts[:10]:
            name = f["rule"][6:]
            check(name, MISSING, inventoryConfirmed=None)
            check(name, "inapplicable", existingConcealed=False)
        check(
            "Survey",
            MET,
            inspector="certifiedElectricalInspector",
            contractorEmployerLicensed=None,
        )
        check("Survey", MISSING, inspector="unknown")
        check("Repairs", REVIEW, electricalChanges=False)
        check("Work", REVIEW, electricalChanges=False)
        check("Insulation", MET, form="loose")
        check("Flame", MISSING, astmE84EditionConfirmed=None)
        check("Smoke", REVIEW, smokeDensity={"value": 450, "error": 1})
        check("Enclosure", FAIL, protectiveEnclosures=False)
        check("Sides", REVIEW, protectiveEnclosures=False)
        check("Sides", FAIL, minSideUm={"value": 76199, "error": 0})
        check("Sides", REVIEW, minSideUm={"value": 115000, "error": 0})
        check("Height", "inapplicable", exposedConnections=False)
        check("Protection", MET, devices="breakers", adaptersVerified=None)
        check("Protection", MISSING, devices="typeS", adaptersVerified=None)
        check("Protection", FAIL, devices="other")
        self.assertEqual(statuses(cases), expected)
        missing, _ = self.changed(src.replace("'MaxSideUmError'", "'Unknown'"))
        self.assertEqual(
            statuses([f for f in missing if f["rule"] == "legacySides"]), [MISSING] * 2
        )
        rows = query(
            {
                "action": "buildingInventory",
                "discipline": "electrical",
                "prefix": "394.12",
            }
        )["locators"]
        self.assertEqual(
            {r for l in rows for r in l.get("rules", [])}, {f["rule"] for f in facts}
        )

    def test_ifc_receptacle_geometry(self):
        src = self.check_inspection_records("receptacle-geometry", suffix="")
        guid = next(iter(self.manifest["receptacleGeometry"]))
        self.manifest["receptacleGeometry"][guid]["outlets"] = []
        facts, _ = self.changed(src)
        self.assertEqual(
            statuses([f for f in facts if f["subject"] == guid]), [MISSING] * 2
        )
        self.manifest["receptacleReviews"] = {guid: {"checks": ["receptacleAlcove"]}}
        with self.assertRaisesRegex(ValueError, "one source"):
            self.changed(src)

    def test_ifc_receptacles(self):
        src = self.check_inspection_records("receptacle")
        facts, _ = self.changed(src)
        self.assertEqual(len(facts), 10)
        cases, expected = [], []

        def point(x, e=0):
            return {"value": x, "error": e}

        def check(kind, state, **values):
            base = next(f for f in facts if f["rule"] == "receptacle" + kind)
            cases.append(
                dict(base, receptacleReview=dict(base["receptacleReview"], **values))
            )
            expected.append(state)

        outside = "inapplicable"
        for k in ("Alcove", "Hallway", "Outdoor", "Height", "Hvac"):
            check(k, MISSING, recordConfirmed=False)
            check(k, MISSING, inventoryConfirmed=None)
        check("Alcove", outside, adjoins="other")
        check("Alcove", outside, alcoveDepthUm=point(599999))
        check("Alcove", REVIEW, alcoveDepthUm=point(600000))
        check("Alcove", REVIEW, alcoveLengthUm=point(914400, 1))
        check("Hallway", outside, alcoveReceptacle=False)
        check("Hallway", MISSING, hallwayIndependent=None)
        check("Outdoor", outside, areaMm2=point(1858060))
        check("Outdoor", REVIEW, areaMm2=point(1858061))
        check("Outdoor", MET, areaMm2=point(1900000))
        check(
            "Outdoor",
            FAIL,
            space="balcony",
            areaMm2=point(1),
            accessibleReceptacle=False,
        )
        check("Outdoor", REVIEW, gapUm=point(102000))
        check("Outdoor", outside, gapUm=point(102001))
        check("Height", outside, projectionUm=point(304000))
        check("Height", REVIEW, projectionUm=point(304800))
        check("Height", REVIEW, receptacleHeightUm=point(2000000))
        check("Hvac", outside, replacingExisting=False)
        check("Hvac", MISSING, relianceOnExisting=None)
        check("Hvac", FAIL, sameLevel=False)
        check("Hvac", REVIEW, distanceUm=point(23000000))
        check("Hvac", REVIEW, distanceUm=point(22860000, 1))
        self.assertEqual(statuses(cases), expected)
        wrong, _ = self.changed(src.replace("'hvacReplacement'", "'alcove'"))
        self.assertEqual(
            statuses([f for f in wrong if f["rule"] == "receptacleHvac"]), [MISSING] * 2
        )
        locators = query(
            {
                "action": "buildingInventory",
                "discipline": "electrical",
                "prefix": "210.",
            }
        )["locators"]
        self.assertEqual(
            {
                r
                for l in locators
                for r in l.get("rules", [])
                if r.startswith("receptacle")
            },
            {f["rule"] for f in facts},
        )

    def test_ifc_plumbing_safety(self):
        src = self.check_inspection_records("plumbing-safety")
        facts, _ = self.changed(src)
        self.assertEqual(len(facts), 38)
        cases, expected = [], []

        def check(rule, state, **overrides):
            base = next(f for f in facts if f["rule"] == rule)
            record = dict(base["plumbingSafetyReview"], **overrides)
            cases.append(dict(base, plumbingSafetyReview=record))
            expected.append(state)

        def value(v, e=0):
            return {"value": v, "error": e}

        outside = "inapplicable"
        for rule in {f["rule"] for f in facts}:
            check(rule, MISSING, inventoryConfirmed=None)
            check(rule, MISSING, recordConfirmed=False)
            check(rule, MISSING, recordRef=" ")
            check(rule, MISSING, service=None)
        for rule in (
            "tankUpperStrap",
            "tankLowerStrap",
            "tankControlGap",
            "tankRestraint",
        ):
            check(rule, outside, dwelling="oneOrTwoFamily", seismicCategory="C")
            check(rule, outside, dwelling="townhouse", seismicCategory="B")
            check(rule, MET, dwelling="townhouse", seismicCategory="C")
            check(rule, MISSING, dwelling=None)
            check(rule, MISSING, seismicCategory="unclassified")
            check(rule, outside, service="instantaneous")
        check("tankRestraint", FAIL, restraint="none")
        check("tankRestraint", MET, restraint="anchor")
        check("tankUpperStrap", outside, restraint="anchor")
        check("tankUpperStrap", REVIEW, tankHeightUm=value(1500000, 1))
        check("tankUpperStrap", REVIEW, upperUm=value(1600000))
        check("tankLowerStrap", REVIEW, lowerUm=value(500000, 1))
        check("tankPan", outside, locationOrDamageTrigger=False)
        check("tankPan", MISSING, replacement=True)
        check("tankPan", outside, replacement=True, existingPanOrDrain=False)
        check("tankPan", REVIEW, replacement=True, existingPanOrDrain=True)
        check(
            "tankPan",
            REVIEW,
            replacement=True,
            existingPanOrDrain=True,
            bothExisting=False,
        )
        check(
            "tankPan", MET, replacement=True, existingPanOrDrain=True, bothExisting=True
        )
        check("tankLowerStrap", REVIEW, lowerUm=value(100000, 200000))
        check("tankControlGap", REVIEW, restraint="none")
        check(
            "standpipeRoom",
            MISSING,
            room="unknown",
            inCabinet=True,
            cabinetOpening=False,
        )
        check("standpipeAccess", FAIL, inCabinet=True, cabinetOpening=False)
        check(
            "standpipeAccess",
            MET,
            inCabinet=True,
            cabinetOpening=True,
            inspectionAndCleaning=None,
        )
        check("standpipeTrap", MISSING, trapAboveFloor=None)
        check("standpipeTrap", FAIL, trapAboveFloor=False)
        check("tankPan", outside, service="instantaneous")
        check("reliefMaterial", MET, asmeConforming=True, temperatureAdequate=None)
        check("reliefMaterial", MET, asmeConforming=None)
        check("reliefMaterial", MISSING, asmeConforming=None, useApproved=False)
        check("reliefSize", MISSING, sizesComparable=False)
        check("reliefSize", REVIEW, outletSizeUm=value(19050, 1))
        check("reliefDestination", MET, destination="drainAirGap")
        check("reliefDestination", FAIL, destination="heaterPan")
        check("reliefDestination", MISSING, destination="unconfirmed")
        check("reliefExterior", outside, destination="onGradeConcreteGarage")
        check("standpipeRoom", REVIEW, inCabinet=True, cabinetOpening=True)
        check("standpipeRoom", FAIL, room="closet")
        check("standpipeRoom", REVIEW, room="bath", washerInRoom=False)
        check("standpipeRoom", MET, room="general", inCabinet=True, cabinetOpening=True)
        for rule, key, us, si in [
            ("tankControlGap", "controlsGapUm", (101600, None), (102000, None)),
            ("tankPanDepth", "panDepthUm", (38100, None), (38000, None)),
            ("tankPanSize", "drainDiameterUm", (19050, None), (20000, None)),
            ("reliefExterior", "exteriorHeightUm", (152400, 609600), (152000, 610000)),
            (
                "standpipeHeight",
                "standpipeHeightUm",
                (457200, 762000),
                (457000, 762000),
            ),
            ("standpipeTrap", "trapHeightUm", (152400, 457200), (152000, 457000)),
        ]:
            check(rule, MISSING, unitBasis=None)
            check(rule, MISSING, **{key: None})
            for basis, limits in (("US", us), ("SI", si)):
                for x, sign in zip(limits, (-1, 1)):
                    if x is None:
                        continue
                    check(rule, MET, unitBasis=basis, **{key: value(x)})
                    check(rule, REVIEW, unitBasis=basis, **{key: value(x, 1)})
                    check(rule, FAIL, unitBasis=basis, **{key: value(x + sign)})
        for offset in range(0, len(cases), 50):
            self.assertEqual(
                statuses(cases[offset : offset + 50]), expected[offset : offset + 50]
            )
        wrong, _ = self.changed(src.replace("'washerStandpipe'", "'storageHeater'"))
        self.assertEqual(
            statuses([f for f in wrong if f["rule"] == "standpipeHeight"]),
            [MISSING] * 2,
        )
        for section, page in [
            ("507.2", 33),
            ("507.4", 34),
            ("608.5", 39),
            ("804.1", 48),
        ]:
            locators = query(
                {
                    "action": "buildingInventory",
                    "discipline": "plumbing",
                    "prefix": section,
                }
            )["locators"]
            selected = [
                r for r in locators if r["source"] == "OPSC 2026 selected provisions"
            ]
            self.assertTrue(selected)
            self.assertEqual({r["page"] for r in selected}, {page})

    def test_ifc_tank_geometry(self):
        src = self.check_inspection_records("tank-geometry", suffix="")
        guid = next(iter(self.manifest["tankGeometry"]))
        entry = self.manifest["tankGeometry"][guid]
        entry.update(dwelling="oneOrTwoFamily", seismicCategory="C")
        facts, _ = self.changed(src)
        self.assertEqual(
            statuses([f for f in facts if f["subject"] == guid]), ["inapplicable"] * 3
        )
        entry["fullStrapExtentsConfirmed"] = False
        facts, _ = self.changed(src)
        self.assertEqual(
            statuses([f for f in facts if f["subject"] == guid]), [MISSING] * 3
        )
        self.manifest["plumbingSafetyReviews"] = {guid: {"checks": ["tankControlGap"]}}
        with self.assertRaisesRegex(ValueError, "one source"):
            self.changed(src)

    def test_ifc_standpipe_geometry(self):
        src = self.check_inspection_records("standpipe-geometry", suffix="")
        guid = next(iter(self.manifest["standpipeGeometry"]))
        self.manifest["standpipeGeometry"][guid]["trapWeirAtBottomConfirmed"] = False
        facts, _ = self.changed(src)
        self.assertEqual(
            statuses([f for f in facts if f["subject"] == guid]), [MISSING] * 2
        )
        self.manifest["plumbingSafetyReviews"] = {guid: {"checks": ["standpipeTrap"]}}
        with self.assertRaisesRegex(ValueError, "one source"):
            self.changed(src)

    def test_ifc_skylight_geometry(self):
        path = DATA / "skylight-geometry.ifc"
        self.manifest = json.loads(path.with_suffix(".json").read_text())
        rows = review(path, self.manifest, findings_only=True)["findings"]
        self.assertEqual([r["status"] for r in rows], [MET])
        self.assertNotIn("PRIVATE", json.dumps(rows))
        src = path.read_text()
        above, _ = self.changed(src.replace("800.,500.", "800.,501."))
        entry = next(iter(self.manifest["skylightGeometry"].values()))
        entry["spanErrorUm"] = 1
        uncertain, _ = self.changed(src)
        self.manifest["disciplines"].remove("architecture")
        incomplete, _ = self.changed(src)
        self.assertEqual(
            statuses(above + uncertain + incomplete), [FAIL, REVIEW, MISSING]
        )
        self.manifest["thermalProductReviews"] = {
            entry["skylights"][0]: dict(entry, checks=["thermalSkyShare26"])
        }
        with self.assertRaisesRegex(ValueError, "one source"):
            self.changed(src)

    def test_ifc_thermal_product(self):
        src = self.check_inspection_records("thermal-product")
        facts, _ = self.changed(src)
        self.assertEqual(len(facts), 24)
        report = review(self.path, self.manifest, findings_only=True)["findings"]
        for key in (
            "installedCount",
            "productionNumber",
            "soldCount",
            "recordRef",
            "labelRoute",
            "areaBasis",
        ):
            self.assertNotIn(key, json.dumps(report))
        cases = []
        for rule, old, new, state in [
            (
                "Volume",
                "'InstalledCountError',$,IFCINTEGER(0)",
                "'InstalledCountError',$,IFCINTEGER(1)",
                REVIEW,
            ),
            ("Volume", "'ProductionBasisConfirmed'", "'Missing'", MISSING),
            (
                "WindowLabel",
                "'Printed',$,IFCBOOLEAN(.T.)",
                "'Printed',$,IFCBOOLEAN(.F.)",
                REVIEW,
            ),
            ("WindowLabel", "'window'", "'glazedDoor'", MISSING),
            ("Feature", "'allFeatures'", "'allSkylights'", MISSING),
            (
                "SkyShare",
                "'AllGlazingMm2Error',$,IFCINTEGER(0)",
                "'AllGlazingMm2Error',$,IFCINTEGER(1)",
                REVIEW,
            ),
            ("SkyShare", ".SKYLIGHT.", ".WINDOW.", MISSING),
            ("SkyShare", "'NewOrAddition'", "'Missing'", MISSING),
            ("Sunroom", "'sunroomGlazing'", "'allFeatures'", MISSING),
            ("Testing", "'Nfrc100'", "'Unknown'", MISSING),
            ("SkyLabel", "IFCINTEGER(20000)", "IFCINTEGER(19050)", REVIEW),
            ("SkyLabel", "'SI'", "'US'", MET),
            ("SkyDefault", "'GapUm'", "'Unknown'", MISSING),
            (
                "SkyDefault",
                "'GapUm',$,IFCINTEGER(12700)",
                "'GapUm',$,IFCINTEGER(12699)",
                REVIEW,
            ),
            ("Distribution", "'lowVolume'", "'nfrc'", "inapplicable"),
        ]:
            self.assertIn(old, src)
            facts, _ = self.changed(src.replace(old, new))
            cases.append(
                (next(f for f in facts if f["rule"] == "thermal" + rule + "26"), state)
            )
        self.assertEqual(statuses([f for f, _ in cases]), [s for _, s in cases])
        entry = next(iter(self.manifest["thermalProductReviews"].values()))
        for bad in (
            [],
            None,
            "thermalVolume26",
            ["panelDepth"],
            ["thermalVolume26"] * 2,
        ):
            entry["checks"] = bad
            with self.assertRaisesRegex(ValueError, "distinct thermal"):
                self.changed(src)

    def test_ifc_energy_rating(self):
        path = DATA / "energy-rating26.ifc"
        self.manifest = json.loads(path.with_suffix(".json").read_text())
        rows = review(path, self.manifest, findings_only=True)["findings"]
        self.assertNotIn("PRIVATE", json.dumps(rows))
        self.assertEqual(len(rows), 24)
        for rule in (
            "eriScore26",
            "eriEnvelope26",
            "eriVerification26",
            "eriSoftware26",
            "eriPermit26",
            "eriOccupancy26",
        ):
            self.assertTrue(
                {MET, FAIL} <= {r["status"] for r in rows if r["rule"] == rule}
            )
        src = path.read_text()
        cases = []
        for field in ("IndexMilliError", "IndexMilli", "ClimateZone"):
            self.assertIn("'" + field + "'", src)
            facts, _ = self.changed(src.replace("'" + field + "'", "'UnknownField'"))
            cases.append(facts[0])
        self.manifest = json.loads(path.with_suffix(".json").read_text())
        for a in self.manifest["energyRatingReviews"].values():
            a["recordRef"] = "WRONG"
        cases += extract(path, self.manifest)[0]
        self.assertEqual(statuses(cases), [MISSING] * len(cases))

    def test_ifc_door_operation(self):
        path = DATA / "door-tested.ifc"
        src = path.read_text()
        self.manifest = json.loads(path.with_suffix(".json").read_text())
        rows = review(path, self.manifest, findings_only=True)["findings"]
        self.assertNotIn("PRIVATE", json.dumps(rows))
        self.assertEqual(
            [row["status"] for row in rows], [MET, MET, "inapplicable", MET]
        )
        self.assertEqual(rows[-1]["comparison"]["unit"], "mN")
        cases = []
        for old, new, i, state in [
            ("PRIVATE-TEST", "UNKNOWN", 0, MISSING),
            ("IFCINTEGER(910000)", "IFCINTEGER(830000)", 0, FAIL),
            ("IFCINTEGER(5200)", "IFCINTEGER(5000)", 1, REVIEW),
            ("IFCINTEGER(90)", "IFCINTEGER(89)", 1, MISSING),
            ("IFCINTEGER(22000)", "IFCINTEGER(23000)", 3, FAIL),
            ("'mN'", "'milliLbf'", 3, MISSING),
            ("'ForceError'", "'Unverified'", 3, MISSING),
            ("'FireDoor',$,IFCBOOLEAN(.F.)", "'FireDoor',$,IFCBOOLEAN(.T.)", 3, REVIEW),
        ]:
            self.assertIn(old, src)
            facts, _ = self.changed(src.replace(old, new))
            cases.append((facts[i], state))
        self.assertEqual(statuses([f for f, _ in cases]), [s for _, s in cases])

    def test_ifc_pit_and_door(self):
        cases = []

        def check(text, expected):
            facts, _ = self.changed(text)
            self.assertEqual(len(facts), len(expected))
            cases.extend(zip(facts, expected))

        path = DATA / "door-ada.ifc"
        src = path.read_text()
        self.manifest = json.loads(path.with_suffix(".json").read_text())
        rows = review(path, self.manifest, findings_only=True)["findings"]
        self.assertEqual(rows[0]["clearWidthUm"]["value"], 840000)
        self.assertEqual(rows[1]["thresholdHeightUm"]["value"], 15000)
        self.assertNotIn("PRIVATE", json.dumps(rows))
        check(src, [MET, FAIL])
        check(src.replace("442.5,120.", "400.,120."), [MISSING] * 2)
        check(
            src.replace("900.,45.", "900.,85.").replace("-427.5,550.", "-407.5,550."),
            [FAIL, FAIL],
        )
        check(src.replace("#34,#4,#7,15.", "#34,#4,#7,6."), [MET, MET])
        self.manifest["adaDoors"][PANEL]["openNinetyConfirmed"] = False
        check(src, [MISSING, FAIL])
        path = DATA / "elevator-pits.ifc"
        src = path.read_text()
        self.manifest = json.loads(path.with_suffix(".json").read_text())
        check(src, [MET] * 3)
        check(src.replace("50.,2400.", "50.,2399."), [MISSING] * 3)
        check(src.replace("#34,#4,#7,2100.", "#34,#4,#7,1999."), [MET, MET, FAIL])
        self.manifest["elevatorPits"][DUCT]["guardMaterial"] = "wood"
        check(src, [FAIL, MET, MET])
        self.manifest["disciplines"] = ["mechanical"]
        check(src, [MISSING] * 3)
        self.assertEqual(statuses([f for f, _ in cases]), [v for _, v in cases])

    def test_ifc_elevator(self):
        path = DATA / "elevator.ifc"
        src = path.read_text()
        self.manifest = json.loads(path.with_suffix(".json").read_text())
        r = review(path, self.manifest, findings_only=True)
        self.assertNotIn("PRIVATE", json.dumps(r))
        self.assertEqual([f["status"] for f in r["findings"]], [MET, FAIL, FAIL])
        self.assertIn("1 drain ", r["findings"][2]["why"])
        self.assertIn("50 mm", r["findings"][1]["change"])
        cases = []

        def check(text, expected):
            facts, _ = self.changed(text)
            self.assertEqual(len(facts), 3)
            cases.extend(zip(facts, expected))

        check(
            src.replace("1500.0,0.0,-100.0", "1500.0,0.0,2900.0"), [MET, FAIL, MISSING]
        )
        check(src.replace("1500.0,0.0,-100.0", "1950.0,0.0,-100.0"), [MET, FAIL, FAIL])
        check(src.replace("FLOORWASTE", "GULLYTRAP"), [MET, FAIL, FAIL])
        check(src.replace("2100.0", "1.0"), [MISSING, MISSING, FAIL])
        check(src.replace("800.0,550.0", "1.0,550.0"), [MET, MISSING, FAIL])
        check(src.replace("1500.0,0.0,-100.0", "2200.0,0.0,-100.0"), [MET, FAIL, MET])
        check(
            src.replace("1500.0,0.0,-100.0", "2000.0,0.0,-100.0"), [MET, FAIL, MISSING]
        )
        check(
            src.replace("1500.0,0.0,-100.0", "0.0,600.0,100.0"),
            [MISSING, MISSING, FAIL],
        )
        check(src.replace("1300.0,0.0", "1301.0,0.0"), [MISSING, MISSING, FAIL])
        check(src.replace("550.0", "600.0").replace("725.0", "700.0"), [MET, MET, FAIL])
        check(src.replace("600.0,2000.0", "599.999,2000.0"), [FAIL, FAIL, FAIL])
        check(src.replace("#55,#51", "#55,$"), [MISSING] * 3)
        spaces = self.manifest["elevatorSpaces"]
        roles = spaces[DUCT]["objects"]
        roles[str(50).zfill(22)] = "other"
        check(src, [MET, FAIL, MISSING])
        roles.pop(str(50).zfill(22))
        check(src, [MET, FAIL, MISSING])
        self.manifest["disciplines"] = ["electrical"]
        check(src, [MISSING] * 3)
        self.assertEqual(statuses([f for f, _ in cases]), [s for _, s in cases])

    def test_ifc_boiler(self):
        path = DATA / "boiler.ifc"
        src = path.read_text()
        self.manifest = json.loads(path.with_suffix(".json").read_text())
        r = review(path, self.manifest)
        self.assertEqual([x["status"] for x in r["findings"]], [FAIL, MET])
        boiler, wall, beam = (str(i).zfill(22) for i in (10, 20, 30))
        trace = r["ifc"]["heatingBoilers"][boiler]
        self.assertEqual((trace["sideObject"], trace["overheadObject"]), (wall, beam))
        report = review(path, self.manifest, findings_only=True)
        self.assertIn("target", report["findings"][0])
        self.assertNotIn("PRIVATE", json.dumps(report))
        a = self.manifest["heatingBoilers"][boiler]
        cases = []

        def check(text, expected):
            facts, _ = self.changed(text)
            self.assertEqual(len(facts), 2)
            cases.extend(zip(facts, expected))
            return facts

        check(
            src.replace("1500.,0.,0.", "1614.4,0.,0.").replace("2714.4", "2714.399"),
            [MET, FAIL],
        )
        corner = check(src.replace("1500.,0.,0.", "1500.,1200.,0."), [MET, MET])
        self.assertEqual(
            (corner[0]["measured"], corner[0]["uncertainty"]), (1000000, 0)
        )
        rounded = check(src.replace("1500.,0.,0.", "1500.,1201.,0."), [MET, MET])
        self.assertEqual(rounded[0]["uncertainty"], 1)
        check(src.replace("#35,#31", "#35,$"), [MISSING] * 2)
        check(
            src.replace("IFCBOILER", "IFCWALL").replace(".WATER.", ".STANDARD."),
            [MISSING] * 2,
        )
        a["uncertainty"] = 1
        check(src, [FAIL, REVIEW])
        a["objects"][beam] = "equipment"
        check(src.replace("2714.4", "2000.0"), [MISSING] * 2)
        a["objects"][beam] = "unknown"
        check(src, [MISSING] * 2)
        a["objects"].pop(beam)
        check(src, [MISSING] * 2)
        a["objects"][beam] = "structure"
        self.manifest["disciplines"] = ["mechanical"]
        check(src, [MISSING] * 2)
        self.assertEqual(statuses([f for f, _ in cases]), [v for _, v in cases])

    def test_ifc_manufactured_duct(self):
        path = DATA / "md-ducts.ifc"
        src = path.read_text()
        self.manifest = json.loads(path.with_suffix(".json").read_text())
        for qualitative in (True, False):
            rows = review(
                path,
                self.manifest,
                findings_only=not qualitative,
                qualitative=qualitative,
            )["findings"]
            self.assertEqual([f["status"] for f in rows], [MET] * 7 + [FAIL] * 7)
            self.assertNotIn("PRIVATE", json.dumps(rows))
            self.assertIn("damaged", rows[-1]["why"])
            if qualitative:
                self.assertNotIn("25400", json.dumps(rows))
                self.assertNotIn("milliPerm", json.dumps(rows))
            else:
                self.assertEqual(rows[3]["boreUm"]["value"], 200000)
                self.assertEqual(rows[4]["clearanceUm"]["value"], 25400)
        cases = []

        def check(text, expected):
            facts, _ = self.changed(text)
            cases.extend(zip(facts[:7], expected))

        check(
            src.replace("150.,100.,$,$", "150.,$,$,$"),
            [MET] * 3 + [MISSING, MISSING, MET, MET],
        )
        check(
            src.replace("5000.,3000.", "2000.,3000."), [MET] * 4 + [MISSING, MET, MET]
        )
        check(
            src.replace("150.,100.,$,$", "150.,99.,$,$"),
            [MET] * 3 + [FAIL, MET, MET, MET],
        )
        check(
            src.replace("PRIVATE-DUCT-100", "WRONG"),
            [MISSING] * 4 + [MET, MISSING, MISSING],
        )
        check(
            src.replace("IFCINTEGER(8000)", "IFCREAL(8000.)"),
            [MISSING] * 4 + [MET, MISSING, MISSING],
        )
        a = self.manifest["manufacturedDuctReviews"][str(100).zfill(22)]
        a["geometryErrorUm"] = 1
        check(src, [MET] * 3 + [REVIEW, REVIEW, MET, MET])
        a["errors"] = {}
        check(src, [MET, MISSING, MISSING, MISSING, REVIEW, MET, MET])
        a["edition"] = "2002 OMD&P"
        check(src, [REVIEW] * 7)
        self.assertEqual(statuses([f for f, _ in cases]), [s for _, s in cases])

    def test_ifc_ramp(self):
        path = DATA / "ramps.ifc"
        src = path.read_text()
        self.manifest = json.loads(path.with_suffix(".json").read_text())
        expected = [MET] * 3 + [FAIL] * 3 + [REVIEW] * 3
        for qualitative in (True, False):
            items = review(
                path,
                self.manifest,
                findings_only=not qualitative,
                qualitative=qualitative,
            )["findings"]
            self.assertEqual([r["status"] for r in items], expected)
            self.assertNotIn("PRIVATE", json.dumps(items))
            self.assertIn("horizontal", items[3]["nextStep"])
            if qualitative:
                self.assertNotIn("riseUm", json.dumps(items))
                self.assertNotIn("763000", json.dumps(items))
            else:
                self.assertEqual(items[3]["riseUm"]["value"], 763000)
        cases = []

        def check(text, status):
            facts, _ = self.changed(text)
            cases.extend((f, status) for f in facts[:3])

        check(
            src.replace(
                "#9=IFCLOCALPLACEMENT($,#4);",
                "#9=IFCLOCALPLACEMENT($,#901);\n#901=IFCAXIS2PLACEMENT3D(#6,#7,#8);",
            ),
            MET,
        )
        check(src.replace("785.", "786."), MISSING)
        check(src.replace("(1,3,4)", "(1,2,4)"), MISSING)
        check(src.replace("(1,3,4)", "(1,2,3)"), MISSING)
        check(src.replace(".STRAIGHT.", ".SPIRAL."), MISSING)
        entry = self.manifest["adaRamps"][str(100).zfill(22)]
        entry.update(travelAxis="guessed", riseUm=1)
        check(src, MISSING)
        entry.update(travelAxis="localX", dimensionErrorUm=False)
        check(src, MISSING)
        entry.update(dimensionErrorUm=0)
        self.manifest["coverageConfirmed"] = False
        check(src, MISSING)
        self.assertEqual(statuses([f for f, _ in cases]), [s for _, s in cases])

    def test_ifc_interfaces(self):
        path = DATA / "interfaces.ifc"
        src = path.read_text()
        self.manifest = json.loads(path.with_suffix(".json").read_text())
        facts, detail = self.changed(src)
        self.assertFalse(detail["problems"])
        self.assertEqual(len(facts[2]["interfaceReview"]["ports"]), 5)
        self.assertEqual(
            detail["interfaceReviews"][HVAC]["ports"][str(100).zfill(22)]["element"],
            DUCT,
        )
        for qualitative in (True, False):
            rows = review(
                path,
                self.manifest,
                findings_only=not qualitative,
                qualitative=qualitative,
            )["findings"]
            self.assertEqual([r["status"] for r in rows], [FAIL, MET, FAIL, FAIL, MET])
            self.assertEqual(
                [r["citation"] for r in rows],
                ["301.17", "301.2", "301.10", "301.11", "301.6"],
            )
            self.assertNotIn("PRIVATE", json.dumps(rows))
            self.assertNotIn(HVAC, json.dumps(rows))
            self.assertIn("wall", rows[0]["why"])
            self.assertIn("control connection", rows[2]["why"])
            self.assertIn("approved diagram", rows[2]["nextStep"])
            self.assertIn("discharge route", rows[3]["nextStep"])
            self.assertIn("drain", rows[3]["why"])
        cases, expected = [], []

        def check(text, status, idx=2):
            changed, _ = self.changed(text)
            cases.append(changed[idx])
            expected.append(status)

        disconnected = src.replace(
            next(x for x in src.splitlines() if x.startswith("#103=")), ""
        )
        check(disconnected, MISSING)
        check(disconnected, MET, 1)
        check(src.replace(".SOURCE.,.CABLE.", ".SINK.,.CABLE.", 1), REVIEW)
        check(
            src.replace(
                ".SOURCE.,.CABLE.,.ELECTRICAL.", ".SOURCE.,.CABLE.,.CONTROL.", 1
            ),
            REVIEW,
        )
        check(
            src.replace(
                "IFCIDENTIFIER('" + DUCT + "')", "IFCIDENTIFIER('" + PANEL + "')"
            ),
            MISSING,
        )
        check(src.replace("PRIVATE-WALL", "WRONG"), MISSING, 0)
        check(src.replace(".PHYSICAL.", ".VIRTUAL."), MISSING, 0)
        check(src.replace("PRIVATE-LINK-140", "WRONG"), MISSING, 4)
        check(src.replace("2026 OESC", "2023 OESC"), REVIEW)
        dynamic = src.replace(
            "IFCRELNESTS('" + str(102).zfill(22) + "',$,$,$,#30,(#101))",
            "IFCRELCONNECTSPORTTOELEMENT('" + str(102).zfill(22) + "',$,$,$,#101,#30)",
        )
        self.assertNotEqual(dynamic, src)
        check(dynamic, FAIL)
        check(
            src.replace(
                "ENDSEC;\nEND-ISO",
                "#999=IFCRELCONNECTSPORTTOELEMENT('0000000000000000000999',$,$,$,#101,#40);\nENDSEC;\nEND-ISO",
            ),
            MISSING,
        )
        self.manifest["interfaceReviews"][HVAC]["portRefs"].pop(str(100).zfill(22))
        check(src, MISSING)
        self.assertEqual(statuses(cases), expected)

    def test_ifc_home_power(self):
        cases, expected = [], []
        for name, suffix, states, location in [
            ("access", ".residential.json", [MET, FAIL], "attic"),
            ("home-access", ".json", [FAIL, MET], "underfloor"),
        ]:
            path = DATA / (name + ".ifc")
            src = path.read_text()
            self.manifest = json.loads(path.with_suffix(suffix).read_text())
            entry = self.manifest["accessReviews"][HVAC]
            attic = location == "attic"
            for qualitative in (True, False):
                rows = review(
                    path,
                    self.manifest,
                    qualitative=qualitative,
                    findings_only=not qualitative,
                )["findings"]
                self.assertEqual([r["status"] for r in rows], states)
                self.assertNotRegex(json.dumps(rows), r"PRIVATE|00000000000000000")
                self.assertEqual(
                    [r["citation"] for r in rows],
                    (
                        ["M1305.1.2", "M1305.1.2.1"]
                        if attic
                        else ["M1305.1.3", "M1305.1.3.3"]
                    ),
                )
                self.assertTrue(
                    rows[1]["source"].endswith("#page=163" if attic else "#page=164")
                )
                if attic:
                    self.assertIn("opening switch", rows[1]["nextStep"])
                    self.assertNotIn("outlet", rows[1]["nextStep"])
                elif qualitative:
                    self.assertNotRegex(json.dumps(rows), r"799|800|corrections")
                    self.assertIn("wide", rows[0]["why"])
                else:
                    self.assertEqual(rows[0]["corrections"][0]["increase"], "1 mm")
            facts, _ = self.changed(src)
            for changes, state in [
                ({"directAccessException": None}, MISSING),
                ({"directAccessException": True}, REVIEW),
                ({"newStructure": False}, REVIEW),
                ({"edition": "2026 ORSC"}, REVIEW),
                ({"applianceLocation": "room"}, REVIEW),
            ]:
                cases.extend(dict(f, **changes) for f in facts)
                expected.extend([state, state])
            if attic:
                cases.append(self.changed(src.replace("#70,#100);", "#70,#80);"))[0][1])
                expected.append(MET)
            else:
                for old, new, i, state in [
                    ("650.,799.", "650.,800.", 0, MET),
                    ("650.,799.", "650.,799.9995", 0, REVIEW),
                    ("#70,#80);", "#70,#100);", 1, FAIL),
                    (".POWEROUTLET.", ".DATAOUTLET.", 1, FAIL),
                    ("OregonUnderfloorDevice", "OregonAtticDevice", 1, MISSING),
                ]:
                    self.assertIn(old, src)
                    cases.append(self.changed(src.replace(old, new))[0][i])
                    expected.append(state)
            entry["deviceRefs"].clear()
            cases.append(self.changed(src)[0][1])
            expected.append(MISSING)
        self.assertEqual(statuses(cases), expected)

    def test_ifc_service_access(self):
        path = DATA / "access.ifc"
        src = path.read_text()
        self.manifest = json.loads(path.with_suffix(".json").read_text())
        entry = self.manifest["accessReviews"][HVAC]
        facts, detail = self.changed(src)
        records = [f["accessReview"] for f in facts]
        self.assertEqual(len(records[0]["plans"]), 5)
        self.assertEqual(records[1]["path"]["openingOtherUm"], 650000)
        self.assertEqual(records[2]["electrical"]["controls"], [[1]])
        self.assertEqual(detail["accessReviews"][HVAC]["removalFit"]["roundingUm"], 0)
        for qualitative in (True, False):
            rows = review(
                path,
                self.manifest,
                findings_only=not qualitative,
                qualitative=qualitative,
            )["findings"]
            self.assertEqual([r["status"] for r in rows], [FAIL, MET, FAIL])
            self.assertEqual(
                [r["citation"] for r in rows], ["306.1", "306.3", "306.3.1"]
            )
            self.assertNotIn("PRIVATE", json.dumps(rows))
            self.assertNotIn(HVAC, json.dumps(rows))
            self.assertIn("replacement", rows[0]["why"])
            self.assertIn("ductwork", rows[0]["why"])
            self.assertNotIn("fire resistance", rows[0]["why"])
            self.assertIn("switch", rows[2]["why"])
            self.assertIn("opening switch", rows[2]["nextStep"])
            self.assertNotIn("outlet", rows[2]["nextStep"])
        cases, expected = [], []

        def check(text, index, status):
            facts, _ = self.changed(text)
            cases.append(facts[index])
            expected.append(status)

        check(
            src.replace(
                "'RemovesUnrelatedDuct',$,IFCBOOLEAN(.T.)",
                "'RemovesUnrelatedDuct',$,IFCBOOLEAN(.F.)",
            ),
            0,
            MET,
        )
        check(
            src.replace(
                "'AlternativesComplete',$,IFCBOOLEAN(.T.)",
                "'AlternativesComplete',$,IFCBOOLEAN(.F.)",
            ),
            0,
            REVIEW,
        )
        check(src.replace("(#20),$,#203", "(#70),$,#203"), 0, MISSING)
        check(src.replace("650.,800.", "650.,799."), 1, FAIL)
        check(src.replace("650.,800.", "650.,799.9995"), 1, REVIEW)
        check(src.replace("-4625.", "-4650."), 1, MISSING)
        check(src.replace("850.,8000.", "700.,8000."), 1, FAIL)
        check(src.replace("-4600.,550.", "-4100.,0."), 1, MISSING)
        check(src.replace("-4600.,550.", "-4600.,0."), 1, MISSING)
        check(src.replace(".TOGGLESWITCH.", ".CONTACTOR."), 2, MISSING)
        check(src.replace("#70,#100);", "#70,#80);"), 2, MET)
        check(src.replace("#70,#100);", "#80,#70);"), 2, MISSING)
        check(src.replace("#70,#100);", "#70,#90);"), 2, MISSING)
        check(src.replace("PRIVATE-90", "OTHER"), 2, MISSING)
        check(src.replace(".POWEROUTLET.", ".DATAOUTLET."), 2, FAIL)
        check(src.replace(".POWEROUTLET.", ".NOTDEFINED."), 2, MISSING)
        check(src.replace("PRIVATE-20'", "UNRELATED'"), 0, MISSING)
        entry["deviceRefs"].pop(str(80).zfill(22))
        check(src, 2, MISSING)
        self.manifest["disciplines"].remove("structure")
        check(src, 1, MISSING)
        path = DATA / "dwelling-access.ifc"
        src = path.read_text()
        self.manifest = json.loads(path.with_suffix(".json").read_text())
        entry = self.manifest["accessReviews"][HVAC]
        check(src, 0, MET)
        check(src.replace("100.,610.", "100.,609.6"), 0, FAIL)
        rows = review(self.path, self.manifest, qualitative=True)["findings"]
        self.assertIn("narrow", rows[0]["why"])
        self.assertNotIn("609", json.dumps(rows))
        self.assertNotIn("corrections", rows[0])
        entry["unitBasis"] = "US"
        check(src.replace("100.,610.", "100.,609.6"), 0, MET)
        check(src.replace("100.,610.", "100.,599."), 0, FAIL)
        check(
            src.replace("'Level',$,IFCBOOLEAN(.T.)", "'Level',$,IFCBOOLEAN(.F.)"),
            0,
            FAIL,
        )
        check(src.replace("3200.,0.,-100.", "3200.,0.,-200."), 0, MISSING)
        check(
            src.replace(
                "'AccessOpen',$,IFCBOOLEAN(.T.)", "'AccessOpen',$,IFCBOOLEAN(.F.)"
            ),
            0,
            MISSING,
        )
        entry["serviceFace"] = "-Y"
        check(src, 0, MISSING)
        self.assertEqual(statuses(cases), expected)

    def test_ifc_installation_reviews(self):
        path = DATA / "installation.ifc"
        src = path.read_text()
        self.manifest = json.loads(path.with_suffix(".json").read_text())
        entry = self.manifest["installationReviews"][HVAC]
        facts, detail = self.changed(src)
        record = facts[5]["installationReview"]
        self.assertEqual(
            record["clearance"]["gaps"],
            [
                {"distanceUm": 300000, "exactSweep": True},
                {"distanceUm": 600000, "exactSweep": False},
            ],
        )
        self.assertTrue(record["remoteService"])
        self.assertEqual(
            detail["installationReviews"][HVAC]["served"], [str(50).zfill(22)]
        )
        for qualitative in (False, True):
            rows = review(
                path,
                self.manifest,
                findings_only=not qualitative,
                qualitative=qualitative,
            )["findings"]
            self.assertEqual(
                [r["status"] for r in rows],
                [FAIL, MET, "inapplicable", "inapplicable", MET, FAIL, FAIL],
            )
            self.assertNotIn("PRIVATE", json.dumps(rows))
            self.assertNotIn(HVAC, json.dumps(rows))
            self.assertIn("304.9", rows[5]["citation"])
            self.assertTrue(rows[5]["source"].endswith("#page=5"))
            if qualitative:
                self.assertIn("unavailable at inspection", rows[0]["why"])
                self.assertIn("areas served", rows[6]["why"])
                self.assertNotIn("350", json.dumps(rows))
                self.assertNotIn("mm", rows[5]["why"])
                self.assertNotIn("target", rows[5])
                self.assertIn("movement", rows[5]["nextStep"])
            else:
                self.assertEqual(rows[5]["target"], "351 mm")
                self.assertEqual(rows[5]["change"], "Increase by 51 mm")
        cases, expected = [], []

        def check(text, index, status):
            facts, _ = self.changed(text)
            cases.append(facts[index])
            expected.append(status)

        check(src.replace("#62,(#50)", "#62,(#10)"), 6, "inapplicable")
        check(src.replace("#62,(#50)", "#62,(#10,#50)"), 6, FAIL)
        check(src.replace("PRIVATE-REVIEW-20", "OTHER"), 0, MISSING)
        check(src.replace("IFCINTEGER(350000)", "IFCLABEL('PRIVATE')"), 5, MISSING)
        check(src.replace("#45,#41", "$,$"), 5, MISSING)
        check(src.replace("1200.,0.,400.", "1250.,0.,400."), 5, REVIEW)
        check(src.replace("1200.,0.,400.", "1251.,0.,400."), 5, MET)
        check(src.replace("1200.,0.,400.", "1200.,1000.,400."), 5, MET)
        entry["objects"][DUCT] = "fixed"
        check(src, 5, MET)
        check(src.replace("-1250.", "-900."), 5, REVIEW)
        entry["objects"].pop(DUCT)
        check(src, 5, MISSING)
        entry["objects"][DUCT] = "fixed"
        entry["systemsConfirmed"] = False
        check(src, 6, MISSING)
        self.manifest["disciplines"].remove("architecture")
        check(src, 5, MISSING)
        self.assertEqual(statuses(cases), expected)

    def test_ifc_location_reviews(self):
        path = DATA / "location.ifc"
        src = path.read_text()
        self.manifest = json.loads(path.with_suffix(".json").read_text())
        boiler, duct = self.manifest["locationReviews"].values()
        facts, detail = self.changed(src)
        outside = "inapplicable"
        expected = (
            [MET, outside, MET, FAIL, FAIL, MET, outside, MET, outside]
            + [outside] * 7
            + [FAIL, outside]
        )
        self.assertEqual(len(facts), len(expected))
        self.assertEqual(
            facts[2]["locationReview"]["rooms"][0]["body"]["marginUm"], 200000
        )
        self.assertEqual(
            facts[16]["locationReview"]["rooms"][3]["body"]["overlapUm"], 50000
        )
        intake_ids = detail["locationReviews"][str(50).zfill(22)]["intakes"]
        self.assertEqual([r["id"] for r in intake_ids], sorted(boiler["intakes"]))
        for qualitative in (False, True):
            rows = review(
                path,
                self.manifest,
                findings_only=not qualitative,
                qualitative=qualitative,
            )["findings"]
            self.assertEqual([r["status"] for r in rows], expected)
            self.assertEqual(rows[3]["citation"], "303.3")
            self.assertTrue(rows[3]["source"].endswith("#page=2"))
            self.assertTrue(rows[16]["source"].endswith("#page=3"))
            self.assertNotRegex(
                json.dumps(rows), r"PRIVATE|000000000000|Synthetic room|50000"
            )
            if qualitative:
                self.assertNotIn("failedIntakes", json.dumps(rows))
            else:
                self.assertEqual(rows[3]["failedIntakes"], [1])

        def check(text, index, status):
            facts.append(self.changed(text)[0][index])
            expected.append(status)

        # One outdoor intake cannot excuse a second source inside a bathroom.
        direct = src.replace(
            "'DirectVent',$,IFCBOOLEAN(.F.)", "'DirectVent',$,IFCBOOLEAN(.T.)"
        )
        check(direct, 3, FAIL)
        check(src.replace("#60,#50);", "#50,#60);"), 3, MISSING)
        check(src.replace("#60,#50);", "#70,#50);"), 3, MISSING)
        check(src.replace("5000.,200.,2000.", "6500.,200.,2000."), 3, REVIEW)
        check(src.replace("5000.,200.,2000.", "8500.,200.,2000."), 3, REVIEW)
        check(src.replace("5000.,200.,2000.", "9000.,200.,2000."), 3, MET)
        check(src.replace("(#50),#10);", "(#50),#20);"), 2, REVIEW)
        check(src.replace("(5000.,0.,0.)", "(0.,0.,0.)"), 2, REVIEW)
        check(src.replace("PRIVATE-20", "PRIVATE-21"), 3, MISSING)
        check(
            src.replace("#31,$,.ELEMENT.,.NOTDEFINED.", "#31,$,.ELEMENT.,.INTERNAL."),
            3,
            MISSING,
        )
        check(
            src.replace("#21,$,.ELEMENT.,.NOTDEFINED.", "#21,$,.ELEMENT.,.EXTERNAL."),
            3,
            MISSING,
        )
        check(
            src.replace("#31,$,.ELEMENT.,.NOTDEFINED.", "#31,$,.ELEMENT.,.EXTERNAL."),
            3,
            FAIL,
        )
        check(src.replace("IFCLABEL('boiler')", "IFCLABEL('component')"), 2, MISSING)
        check(src.replace("IFCLABEL('closet')", "IFCLABEL('mystery')"), 2, REVIEW)
        check(src.replace("13450.,0.,2400.", "13401.,0.,2400."), 16, REVIEW)
        check(src.replace("13450.,0.,2400.", "13399.,0.,2400."), 16, MET)
        check(src.replace("13450.,0.,2400.", "13402.,0.,2400."), 16, FAIL)
        fractional = src.replace("13450.,0.,2400.", "13401.0005,0.,2400.")
        check(fractional, 16, REVIEW)
        self.assertEqual(facts[-1]["locationReview"]["errorUm"], 1001)
        enclosed = src.replace("IFCLABEL('closet')", "IFCLABEL('sleeping')").replace(
            "5000.,200.,2000.", "9000.,200.,2000."
        )
        check(enclosed, 2, outside)
        check(
            enclosed.replace(
                "'ApprovedCloser',$,IFCBOOLEAN(.T.)",
                "'ApprovedCloser',$,IFCBOOLEAN(.F.)",
            ),
            2,
            FAIL,
        )
        check(enclosed.replace(".PHYSICAL.", ".VIRTUAL."), 2, MISSING)
        check(enclosed.replace("0.,1500.,0.", "0.,1100.,0."), 2, MISSING)
        check(enclosed.replace("PRIVATE-80", "PRIVATE-81"), 2, MISSING)
        boiler["intakes"].pop()
        check(src, 3, MISSING)
        check(src, 5, MET)
        boiler["airInventoryConfirmed"] = False
        check(src, 3, MISSING)
        boiler["inventoryConfirmed"] = False
        check(src, 4, MISSING)
        duct["spaceRefs"].pop(str(40).zfill(22))
        check(src, 16, MISSING)
        self.assertEqual(statuses(facts), expected)

    def test_ifc_structure_reviews(self):
        path = DATA / "structure.ifc"
        self.manifest = json.loads(path.with_suffix(".json").read_text())
        src = path.read_text()
        facts, detail = self.changed(src)
        expected = [
            MISSING,
            "inapplicable",
            MET,
            MET,
            FAIL,
            FAIL,
            "inapplicable",
            "inapplicable",
            MET,
            FAIL,
        ] + ["inapplicable"] * 6
        self.assertEqual(len(facts), 16)
        self.assertEqual(facts[5]["structureReview"]["addedLoadsN"], [600, 475])
        self.assertEqual(
            len(detail["structureReviews"][str(40).zfill(22)]["openings"]), 2
        )
        report = review(path, self.manifest, findings_only=True)["findings"]
        self.assertEqual([r["status"] for r in report], expected)
        self.assertEqual(report[9]["failedOpenings"], [2])
        self.assertIn("1075 N against 1050 N", report[5]["why"])
        self.assertIn("written concurrence", report[4]["why"])
        notice = review(path, self.manifest, qualitative=True)["findings"]
        self.assertEqual([r["status"] for r in notice], expected)
        for rows in (report, notice):
            self.assertEqual(rows[9]["citation"], "302.2")
            self.assertNotRegex(
                json.dumps(rows), r"PRIVATE|00000000000000|Synthetic structural"
            )
        self.assertNotRegex(
            json.dumps(notice), r"1075|1050|failedOpenings|MechanicalLoad"
        )

        def change(old, new, index, status):
            self.assertIn(old, src)
            facts.append(self.changed(src.replace(old, new))[0][index])
            expected.append(status)

        # Confirm IFC label and standard-specific field selection even when
        # the adjacent standard would give a different answer.
        for framing, field, index in (
            ("coldStructural", "S240Verified", 6),
            ("coldNonstructural", "S220Verified", 6),
            ("steel", "DesignerPrescribed", 7),
        ):
            member = (
                src.replace("IFCLABEL('wood')", f"IFCLABEL('{framing}')")
                .replace("'Truss',$,IFCBOOLEAN(.T.)", "'Truss',$,IFCBOOLEAN(.F.)")
                .replace("WoodFramingVerified", field)
            )
            facts.append(self.changed(member)[0][index])
            expected.append(MET)
            member = member.replace(
                f"'{field}',$,IFCBOOLEAN(.T.)", f"'{field}',$,IFCBOOLEAN(.F.)"
            )
            facts.append(self.changed(member)[0][index])
            expected.append(FAIL)
        change("IFCINTEGER(475)", "IFCINTEGER(0)", 5, REVIEW)
        change("IFCINTEGER(475)", "IFCLABEL('475')", 5, MISSING)
        change("IFCINTEGER(475)", "IFCINTEGER(-1)", 5, MISSING)
        change("PRIVATE-30", "PRIVATE-31", 5, MISSING)
        change("$,#10,#30);", "$,#30,#10);", 5, MISSING)
        change("$,#10,#30);", "$,#10,#20);", 5, MISSING)
        change("MechanicalLoad", "UnverifiedLoad", 5, MISSING)
        change("IFCINTEGER(1050)", "IFCINTEGER(1075)", 5, FAIL)
        repaired = src.replace("IFCINTEGER(1050)", "IFCINTEGER(1075)").replace(
            "'CapacityVerified',$,IFCBOOLEAN(.F.)",
            "'CapacityVerified',$,IFCBOOLEAN(.T.)",
        )
        facts.append(self.changed(repaired)[0][5])
        expected.append(MET)
        change("PRIVATE-60", "PRIVATE-61", 9, MISSING)
        change("1000.,0.,-10.", "2360.,0.,-10.", 9, MISSING)
        change("$,#40,#60);", "$,#10,#60);", 9, MISSING)
        change(
            "'Chapter7Protected',$,IFCBOOLEAN(.F.)",
            "'Chapter7Protected',$,IFCBOOLEAN(.T.)",
            9,
            MET,
        )
        truss, floor = self.manifest["structureReviews"].values()
        truss["inventoryConfirmed"] = False
        floor["openingRefs"].pop(str(60).zfill(22))
        altered = self.changed(src)[0]
        facts.extend([altered[4], altered[9]])
        expected.extend([MISSING, MISSING])
        self.assertEqual(statuses(facts), expected)

    def test_ifc_pipe_supports(self):
        path = DATA / "supports.ifc"
        self.manifest = json.loads(path.with_suffix(".json").read_text())
        group, a = next(iter(self.manifest["pipeRuns"].items()))
        src = path.read_text()
        facts, ev = self.changed(src)
        self.assertEqual(len(facts), 15)
        self.assertEqual(facts[0]["pipeRun"]["stationsUm"], [0, 800000, 1640000])
        trace = ev["pipeRuns"][group]
        self.assertEqual(trace["axis"], "Y")
        self.assertEqual(trace["segments"], a["segments"])
        self.assertEqual(trace["stations"][1]["id"], str(40).zfill(22))
        expected = [
            FAIL,
            "inapplicable",
            "inapplicable",
            MET,
            MET,
            MET,
            MET,
            FAIL,
            MET,
            MET,
            MET,
            MET,
            FAIL,
            MET,
            MET,
        ]
        report = review(path, self.manifest, findings_only=True)
        self.assertNotIn("PRIVATE", json.dumps(report))
        spacing = report["findings"][0]
        self.assertEqual(spacing["target"], "810.8 mm maximum measured interval")
        self.assertEqual(spacing["failedSpans"], [2])
        notices = review(path, self.manifest, qualitative=True)["findings"]
        self.assertEqual([item["status"] for item in notices], expected)
        self.assertIn("Dynamic demand", notices[7]["why"])
        self.assertIn("galvanic corrosion", notices[12]["why"])
        self.assertNotIn("compatibility", notices[12]["why"])
        encoded = json.dumps(notices)
        for hidden in (
            group,
            "PRIVATE",
            "840",
            "812.8",
            "810.8",
            "failedSpans",
            "supportIssues",
            "450 N",
            "400 N",
            a["source"],
        ):
            self.assertNotIn(hidden, encoded)

        def check(text, status, index=0):
            facts.append(self.changed(text)[0][index])
            expected.append(status)

        check(src.replace("IFCINTEGER(1000)", "IFCINTEGER(1250)"), MET)
        check(src.replace("IFCINTEGER(1000)", "IFCINTEGER(1100)"), REVIEW)
        check(src.replace("IFCLABEL('table')", "IFCLABEL('sp58')"), REVIEW)
        check(src.replace("IFCLABEL('pex')", "IFCLABEL('lead')"), "inapplicable")
        check(
            src.replace("IFCLABEL('pex')", "IFCLABEL('lead')")
            .replace(
                "#100=IFCPROPERTYSET",
                """#106=IFCPROPERTYSINGLEVALUE('Continuous',$,IFCBOOLEAN(.F.),$);
#100=IFCPROPERTYSET""",
            )
            .replace("#104,#105)", "#104,#105,#106)"),
            FAIL,
            1,
        )
        check(src.replace("PRIVATE-R1", "PRIVATE-R2"), MISSING)
        check(src.replace("PRIVATE-H30", "PRIVATE-H60"), MISSING, 3)
        check(src.replace("IFCINTEGER(1100)", "IFCINTEGER(-1)"), MISSING, 3)
        check(src.replace("IFCINTEGER(1100)", "IFCREAL(1100.)"), MISSING, 3)
        check(src.replace("(800.,0.,0.)", "(800.,1.,0.)"), MISSING)
        check(src.replace("(800.,0.,0.)", "(0.,0.,0.)"), REVIEW)
        check(src.replace("#50,#10),$,#80", "#10),$,#80"), MISSING)
        check(
            src.replace("#26=IFCCARTESIANPOINT((820.", "#26=IFCCARTESIANPOINT((821."),
            MISSING,
        )
        check(
            src.replace("#26=IFCCARTESIANPOINT((820.", "#26=IFCCARTESIANPOINT((819."),
            MISSING,
        )
        check(
            src.replace(
                "#53=IFCCARTESIANPOINT((1640.", "#53=IFCCARTESIANPOINT((1639.9999"
            ),
            MISSING,
        )
        check(
            src.replace(
                "#23=IFCSWEPTDISKSOLID(#24,15.0", "#23=IFCSWEPTDISKSOLID(#24,16.0"
            ),
            MISSING,
        )
        check(src.replace("((800.,0.,0.))", "((800.0005,0.,0.))"), FAIL)
        self.assertEqual(facts[-1]["pipeRun"]["stationErrorUm"], 1001)
        meter = (
            src.replace(".MILLI.", "$")
            .replace("#14,15.0", "#14,0.015")
            .replace("#24,15.0", "#24,0.015")
        )
        for x in (800, 820, 1640):
            meter = meter.replace(f"(({x}.,0.,0.))", f"(({x/1000},0.,0.))")
        check(meter, FAIL)
        self.assertEqual(facts[-1]["pipeRun"]["stationsUm"], [0, 800000, 1640000])
        vertical = src
        for x in (800, 820, 1640):
            vertical = vertical.replace(f"(({x}.,0.,0.))", f"((0.,0.,{x}.))")
        check(vertical, MET)
        check(vertical, MISSING, 2)
        vertical = vertical.replace(
            "#100=IFCPROPERTYSET",
            """#106=IFCPROPERTYSINGLEVALUE('MidStory.Main',$,IFCBOOLEAN(.F.),$);
#100=IFCPROPERTYSET""",
        ).replace("#104,#105)", "#104,#105,#106)")
        a.update(stories=["Main"], storyInventoryConfirmed=True)
        check(vertical, FAIL, 2)
        a.update(stories=["Main", "Other"])
        check(vertical, MISSING, 2)
        a.update(stationsConfirmed=False)
        check(src, MISSING)
        a.update(inventoryConfirmed=False, stationsConfirmed=True)
        check(src, MISSING)
        check(src, MISSING, 3)
        self.assertEqual(statuses(facts), expected)

    def test_ifc_equipment_review(self):
        path = DATA / "equipment.ifc"
        self.manifest = json.loads(path.with_suffix(".json").read_text())
        a = self.manifest["equipmentReviews"][HVAC]
        src = path.read_text()
        facts, trace = self.changed(src)
        self.assertEqual(len(facts), 18)
        self.assertEqual(trace["equipmentReviews"][HVAC]["steps"]["Plate.Maker"], 127)
        site = facts[0]["equipmentReview"]["site"]
        self.assertEqual((site["bottomUm"], site["bottomErrorUm"]), (-50000, 1))
        failed = {
            "labelLab",
            "nameplateIdentity",
            "fuelInput",
            "floodProtection",
            "coastalWalls",
            "seismicSupport",
        }
        expected = [FAIL if f["rule"] in failed else MET for f in facts]

        def check(rule, status, text=src, **changes):
            a.update(checks=[rule], **changes)
            (f,) = self.changed(text)[0]
            facts.append(f)
            expected.append(status)

        check("applianceListing", MISSING, src.replace("PRIVATE-BOILER-17", "another"))
        check("fuelInput", MISSING, src.replace("IFCINTEGER(40002)", "IFCREAL(40002.)"))
        check("fuelInput", MISSING, src.replace("IFCINTEGER(40002)", "IFCINTEGER(-1)"))
        check("fuelInput", MISSING, src.replace("Fuel.MaximumW", "Fuel.MinimumW"))
        check("fuelInput", FAIL, inputW=20000, maximumW=50000)
        check("componentMarks", MISSING, components=["Pump"])
        check(
            "componentMarks",
            MISSING,
            src.replace("Component.Pump.Volts", "Component.Pump.Phase"),
            components=["Pump", "Blower"],
        )
        check(
            "floodProtection",
            MISSING,
            src.replace("'SweptSolid'", "'MappedRepresentation'"),
        )
        check("floodProtection", MET, utilityLevelUm=-50001)
        check("floodProtection", REVIEW, src.replace("-250.", "-250.0001"))
        check("floodProtection", REVIEW, utilityLevelUm=-50000)
        check("floodProtection", MISSING, datumConfirmed=False)
        check("floodProtection", MISSING, datumConfirmed=True, datumOffsetUm=True)
        check("nameplateIdentity", MISSING, recordConfirmed=False)
        self.assertEqual(statuses(facts), expected)
        with self.assertRaises(ValueError):
            a.update(checks=["fuelInput", "fuelInput"])
            self.changed(src)

    def test_ifc_mechanical_records(self):
        path = DATA / "records.ifc"
        src = path.read_text()
        self.manifest = json.loads(path.with_suffix(".json").read_text())
        hood, gas = self.manifest["mechanicalRecords"].values()
        gas.update(heldSeconds=900, minimumMilliPsig=0)
        facts, trace = extract(path, self.manifest)
        self.assertEqual(facts[2]["mechanicalRecord"]["heldSeconds"], 899)
        self.assertEqual(
            set(trace["mechanicalRecords"]), set(self.manifest["mechanicalRecords"])
        )
        report = review(path, self.manifest, findings_only=True)
        self.assertNotIn("Synthetic-", json.dumps(report))
        self.assertNotIn(HVAC, json.dumps(report))
        self.assertEqual(
            [r["status"] for r in report["findings"]], [MET, MET, FAIL, MET]
        )
        cases = []

        def check(text, i, status):
            cases.append((self.changed(text)[0][i], status))

        check(src.replace("IFCINTEGER(899)", "IFCINTEGER(900)"), 2, MET)
        check(
            src.replace("Welded',$,IFCBOOLEAN(.F.)", "Welded',$,IFCBOOLEAN(.T.)"),
            1,
            FAIL,
        )
        check(src.replace("IFCINTEGER(7000)", "IFCINTEGER(14000)"), 1, REVIEW)
        check(src.replace("IFCINTEGER(899)", "IFCLABEL('899')"), 2, MISSING)
        check(src.replace("HeldSeconds", "ServiceMilliInWC"), 2, MISSING)
        check(
            src.replace("Approved',$,IFCBOOLEAN(.T.)", "Approved',$,IFCBOOLEAN(.F.)"),
            0,
            FAIL,
        )
        check(src.replace("TypeIHood", "Unclassified"), 0, MISSING)
        check(
            src.replace("Installed',$,IFCBOOLEAN(.T.)", "Installed',$,IFCBOOLEAN(.F.)"),
            0,
            MISSING,
        )
        check(src.replace("Synthetic-G1", "Other"), 1, MISSING)
        gas["correctionConfirmed"] = False
        check(src, 2, MISSING)
        gas["correctionConfirmed"] = True
        gas["recordVerified"] = False
        check(src, 1, MISSING)
        hood["members"].pop()
        check(src, 0, MISSING)
        self.assertEqual(statuses([f for f, _ in cases]), [s for _, s in cases])

    def test_ifc_hydrogen(self):
        path = DATA / "hydrogen.ifc"
        src = path.read_text()
        self.manifest = json.loads(path.with_suffix(".json").read_text())
        a = self.manifest["hydrogenRooms"][HVAC]
        a.update(ratingsRef="PRIVATE_SCHEDULE", floorUm2=10, volumeUm3=10)
        a["low"]["grossUm2"] = 10**13
        facts, trace = extract(path, self.manifest)
        h = facts[0]["hydrogen"]
        self.assertEqual(h["volumeUm3"], 915 * 10**17)
        self.assertEqual(h["high"]["extentUm"], 300000)
        self.assertEqual(h["low"]["grossUm2"], 560000000000)
        self.assertEqual(trace["hydrogenRooms"][HVAC]["floorUm2"], "30500000000000")
        report = review(path, self.manifest, findings_only=True)
        self.assertNotIn("PRIVATE_", json.dumps(report))
        self.assertNotIn(HVAC, json.dumps(report))
        r = report["findings"]
        self.assertEqual([f["status"] for f in r], [MET] * 5 + [FAIL, MET])
        self.assertEqual(r[5]["target"], "0.15 m² per opening")
        self.assertIn("0.01 m²", r[5]["change"])
        self.assertIn("2.4 L/s", r[2]["why"])
        cases = []

        def check(text, rule, status):
            result = self.changed(text)[0]
            f = next(f for f in result if f["rule"] == rule)
            cases.append((f, status))

        check(src.replace("2800.,200.", "3000.,200."), "h2FreeArea", MET)
        check(src.replace("2600.,2700.", "2600.,2694."), "h2Band", FAIL)
        check(src.replace("2600.,100.", "2600.,106."), "h2Band", FAIL)
        check(src.replace("2800.,200.", "75.,200."), "h2Short", FAIL)
        check(src.replace("2600.,100.", "2601.,100."), "h2Pair", MISSING)
        check(src.replace("2600.,100.", "2600.,2700."), "h2Pair", MISSING)
        check(src.replace("0.,2500.", "0.,2600."), "h2Ignition", FAIL)
        check(src.replace("0.,2500.", "0.,2594.9999"), "h2Ignition", REVIEW)
        check(src.replace("HydrogenGenerator", "IgnitionSource"), "h2Ignition", MISSING)
        check(src.replace("HydrogenGenerator", "Other"), "h2Output", MISSING)
        a["unducted"] = False
        check(src, "h2Pair", MISSING)
        a.update(method="mechanical", outlets=["80".zfill(22)], outletsConfirmed=True)
        check(src, "h2Ignition", MET)
        check(src.replace("0.,2750.", "0.,2600."), "h2Ignition", FAIL)
        check(src.replace("Exhaust", "Intake"), "h2Ignition", MISSING)
        a["outletsConfirmed"] = False
        check(src, "h2Ignition", MISSING)
        a.update(method="engineered", approved=True, approvalRef="PRIVATE_DECISION")
        check(src, "h2Engineered", MET)
        self.manifest["disciplines"] = ["mechanical"]
        check(src, "h2Engineered", MISSING)
        for (f, status), got in zip(cases, statuses([f for f, _ in cases])):
            self.assertEqual(got, status, f)

    def test_ifc_guard(self):
        path = DATA / "guard.ifc"
        src = path.read_text()
        self.manifest = json.loads(path.with_suffix(".json").read_text())
        a, _b = self.manifest["guardSurveys"]
        a.update(source="PRIVATE_SOURCE", endsUm=[1, 1], heightUm=1, present=False)
        facts, trace = extract(path, self.manifest)
        self.assertEqual(trace["guardSurveys"][0]["distanceUm"], "700000")
        self.assertEqual(facts[-1]["edgeGuard"]["openingsUm"], [500000, 450000])
        report = review(path, self.manifest, findings_only=True)
        self.assertNotIn("PRIVATE_", json.dumps(report))
        self.assertNotIn(HVAC, json.dumps(report))
        findings = report["findings"][-8:]
        self.assertEqual([r["status"] for r in findings], [MET] * 6 + [FAIL, MET])
        self.assertIn("100 mm and 100 mm", findings[-2]["change"])
        cases = []

        def check(text, i, status):
            cases.append((self.changed(text)[0][i], status))

        check(src.replace("67.);", "66.);"), -7, FAIL)
        check(src.replace("2950.,4500.", "2950.,4533."), -5, FAIL)
        check(src.replace("2950.,4500.", "2950.,4532.9999"), -5, REVIEW)
        check(src.replace("0.,2000.,4000.", "1.,2000.,4000."), -6, FAIL)
        check(src.replace("0.,2000.,4000.", "0.,-349.,4000."), -8, "inapplicable")
        check(src.replace("0.,0.,-200.", "0.,0.,3038."), -8, "inapplicable")
        check(src.replace("2950.,4500.", "2951.,4500."), -8, MISSING)
        check(src.replace(".GUARDRAIL.", ".HANDRAIL."), -8, MISSING)
        check(src.replace("14000.,12000.", "14000.,5000."), -8, MISSING)
        a["serviceRequired"] = False
        check(src, -8, MISSING)
        a["serviceRequired"] = True
        a["rails"].pop()
        check(src, -8, MISSING)
        del a["rails"]
        check(src, -8, MISSING)
        a["rails"] = []
        check(src, -8, MISSING)
        empty = src.split("#50=")[0] + "#70=" + src.split("#70=")[1]
        check(empty, -8, FAIL)
        check(empty, -7, MISSING)
        self.manifest["disciplines"] = ["architecture"]
        check(empty, -8, MISSING)
        self.assertEqual(statuses([f for f, _ in cases]), [s for _, s in cases])

    def test_ifc_pit(self):
        path = DATA / "pit.ifc"
        src = path.read_text()
        self.manifest = json.loads(path.with_suffix(".json").read_text())
        a = next(iter(self.manifest["appliancePits"].values()))
        a.update(perimeterUm=[9999999] * 4, approvalRef="PRIVATE_REFERENCE")
        facts, trace = extract(path, self.manifest)
        self.assertEqual(
            facts[-1]["pit"]["perimeterUm"], [760000, 640000, 400000, 400000]
        )
        self.assertEqual(facts[-1]["pit"]["rimUm"], [102000, 120000, 130000, 120000])
        self.assertIn("appliancePits", trace)
        report = review(path, self.manifest, findings_only=True)
        self.assertNotIn("PRIVATE_REFERENCE", json.dumps(report))
        self.assertNotIn(HVAC, json.dumps(report))
        findings = report["findings"][-5:]
        self.assertEqual([r["status"] for r in findings], [MET, MET, FAIL, MET, MET])
        self.assertEqual(findings[2]["change"], "Increase by 2 mm")
        tests = []

        def check(text, i, status):
            f = self.changed(text)[0][i]
            tests.append((f, status))
            return f

        check(src.replace("4000.,0.,76.", "4002.,0.,76."), -3, MET)
        check(src.replace("4000.,0.,76.", "4000.,0.,75."), -5, FAIL)
        check(src.replace("4000.,0.,76.", "4000.,96.,76."), -4, FAIL)
        check(src.replace("502.);", "501.);"), -2, FAIL)
        check(src.replace("2890.,0.,0.", "2891.,0.,0."), -2, MISSING)
        check(src.replace("3940.,0.,-100.", "3940.,0.,-101."), -4, MISSING)
        check(src.replace("4000.,0.,76.", "4000.,0.,76.0001"), -5, REVIEW)
        a["linings"].pop()
        check(src, -2, MISSING)
        check(src.replace("400.);", "305.);"), -2, "inapplicable")
        a["gradeConfirmed"] = False
        check(src, -2, MISSING)
        a["controlSideConfirmed"] = False
        check(src, -3, MISSING)
        check(src, -4, MET)
        self.assertEqual(statuses([f for f, _ in tests]), [s for _, s in tests])

    def test_ifc_installations(self):
        path = DATA / "mounting.ifc"
        self.manifest = json.loads(path.with_suffix(".json").read_text())
        src = path.read_text()
        group = self.manifest["applianceElevations"]
        garage = group[HVAC]["garageHeight"]
        garage.update(gapUm=9999999, source="PRIVATE_SENTINEL", doorHeightsUm=[1])
        report = review(path, self.manifest, findings_only=True)
        for token in (
            "PRIVATE_SENTINEL",
            HVAC,
            "AHU",
            "GarageVehicleOpening",
            "applianceElevations",
        ):
            self.assertNotIn(token, json.dumps(report))
        overhead, ignition, pad = report["findings"][-3:]
        self.assertEqual(overhead["status"], FAIL)
        self.assertIn("tallest", overhead["why"])
        self.assertEqual(overhead["target"], "3057 mm")
        self.assertEqual(overhead["change"], "Increase by 57 mm")
        self.assertEqual(ignition["status"], MET)
        self.assertEqual(pad["status"], MET)
        facts, ev = extract(path, self.manifest)
        self.assertEqual(facts[-3]["mounting"]["doorHeightsUm"], [2350000, 2750000])
        self.assertEqual(facts[-2]["mounting"]["gapUm"], 457000)
        self.assertEqual(facts[-1]["mounting"]["gapUm"], 80000)
        self.assertEqual(
            ev["applianceElevations"][HVAC]["garageHeight"]["lowUm"], "3000000"
        )
        checks = []

        def check(text, index, status):
            f = self.changed(text)[0][index]
            checks.append((f, status))
            return f

        check(src.replace("4000.,0.,3000.", "4000.,0.,3057."), -3, MET)
        check(src.replace("4000.,0.,3000.", "4000.,0.,3056."), -3, REVIEW)
        gap = check(src.replace("2750.);", "2750.0001);"), -3, FAIL)
        self.assertEqual(gap["mounting"]["doorErrorUm"], 2001)
        check(src.replace("4500.,-5000.,0.", "4500.,-5000.,1."), -3, MISSING)
        check(src.replace("-4000.,0.,457.", "-4000.,0.,456."), -2, FAIL)
        check(src.replace("-4000.,0.,457.", "-3000.,0.,457."), -2, MISSING)
        check(src.replace("15000.,0.,80.", "15000.,0.,81."), -1, MISSING)
        check(src.replace("1700.,1700.", "900.,900."), -1, MISSING)
        check(src.replace("15000.,0.,0.", "15000.,0.,5."), -1, MISSING)
        taller = garage["doors"].pop()
        check(src, -3, MISSING)
        garage["doors"].append(taller)
        sources = group[str(60).zfill(22)]["ignitionHeight"]["sources"]
        lower = sources.pop()
        check(src, -2, MISSING)
        sources.append(lower)
        garage["doors"] *= 2
        check(src, -3, MISSING)
        outdoor = group[str(90).zfill(22)]["applianceGrade"]
        outdoor.update(kind="suspended")
        del outdoor["pad"]
        suspended = src.replace("15000.,0.,80.", "15000.,0.,152.")
        check(suspended, -1, MET)
        check(suspended.replace("152.", "151."), -1, FAIL)
        self.assertEqual(statuses([f for f, _ in checks]), [s for _, s in checks])

    def test_ifc_service_profile(self):
        path = DATA / "service-area.ifc"
        src = path.read_text()
        self.manifest = json.loads(path.with_suffix(".json").read_text())
        guid = str(50).zfill(22)
        a = self.manifest["applianceService"][guid]
        a.update(source="PRIVATE_SENTINEL", measured=9000000, serviceRects=[])
        facts, ev = extract(path, self.manifest)
        self.assertEqual(ev["applianceService"][guid]["obstructions"], [DUCT])
        self.assertEqual(
            facts[-1]["serviceRects"],
            [
                {"widthUm": 1400000, "depthUm": 700000},
                {"widthUm": 740000, "depthUm": 1200000},
            ],
        )
        report = review(path, self.manifest, findings_only=True)
        for token in ("PRIVATE_SENTINEL", HVAC, DUCT, guid, "serviceRects"):
            self.assertNotIn(token, json.dumps(report))
        finding = report["findings"][-1]
        self.assertEqual(finding["status"], FAIL)
        self.assertIn("740 mm", finding["why"])
        self.assertIn("763 mm", finding["target"])
        tests = []

        def check(model, status):
            f = self.changed(model)[0][-1]
            tests.append((f, status))
            return f

        check(src.replace("340.,900.", "362.,900."), REVIEW)
        check(src.replace("340.,900.", "363.,900."), MET)
        check(src.replace("2900.,340.", "2837.,340."), MET)
        check(src.replace("2900.,340.", "2839.001,340."), FAIL)
        f = check(src.replace("2900.,340.", "2837.0001,340."), REVIEW)
        self.assertEqual(f["profileErrorUm"], 1001)
        check(src.replace("340.,900.", "0.,900."), FAIL)
        check(src.replace("3100.0,0.0,-100.0", "3100.0,0.0,-101.0"), MISSING)
        check(
            src.replace(
                "#74=IFCRECTANGLEPROFILEDEF(.AREA.,$,$,1200.0",
                "#74=IFCRECTANGLEPROFILEDEF(.AREA.,$,$,1199.9",
            ),
            MISSING,
        )
        check(src.replace("3100.0,0.0,0.0", "3099.0,0.0,0.0"), MISSING)
        check(src.replace("2000.0);", "1799.0);"), MISSING)
        check(src.replace("#35,#31", "$,$"), MISSING)
        a.update(serviceFace="-Y")
        check(src, MISSING)
        a.update(
            serviceFace="+Y", applianceLocation="underfloor", directAccessException=True
        )
        check(src, MISSING)
        a.update(accessOpen=True)
        check(src, FAIL)
        self.manifest["disciplines"] = ["mechanical"]
        check(src, MISSING)
        self.assertEqual(statuses([f for f, _ in tests]), [s for _, s in tests])

    def test_ifc_escape(self):
        path = DATA / "escape.ifc"
        manifest = json.loads(path.with_suffix(".json").read_text())
        space, window, door = [str(n).zfill(22) for n in (10, 20, 30)]
        entry = manifest["escapeRooms"][space]
        schedule = entry["schedule"]
        entry.update(source="PRIVATE_SENTINEL", measured=12, candidates=[])
        report = review(path, manifest, findings_only=True)
        for token in (
            "PRIVATE_SENTINEL",
            space,
            window,
            door,
            "Bedroom",
            "scheduleConfirmed",
        ):
            self.assertNotIn(token, json.dumps(report))
        finding = report["findings"][0]
        self.assertEqual(finding["status"], FAIL)
        self.assertIn("outdoor destination", finding["why"])
        self.assertIn("R310.1", finding["citation"])
        self.assertIn("operable", finding["nextStep"])
        schedule[window]["operable"] = True
        facts, trace = extract(path, manifest)
        self.assertTrue(trace["escapeRooms"][space]["matched"])
        self.assertEqual(len(facts[0]["escape"]["candidates"]), 2)
        schedule[door]["destination"] = "publicWay"
        facts += extract(path, manifest)[0]
        del schedule[door]
        facts += extract(path, manifest)[0]
        self.assertEqual(statuses(facts), [MET, MISSING, MISSING])

    def test_ifc_grade_profile(self):
        path = DATA / "grade.ifc"
        src = path.read_text()
        self.manifest = json.loads(path.with_suffix(".json").read_text())
        entry = self.manifest["fireProfiles"][PANEL]
        entry.update(source="SECRET", segments=[], measured=0)
        report = review(path, self.manifest, findings_only=True)
        self.assertNotIn("SECRET", json.dumps(report))
        self.assertNotIn(PANEL, json.dumps(report))
        failure = report["findings"][0]
        self.assertEqual(failure["failedSegments"], [2])
        self.assertIn("150 mm", failure["target"])
        self.assertIn("10 mm", failure["change"])
        facts, trace = extract(path, self.manifest)
        self.assertEqual(
            trace["fireProfiles"][PANEL][1], ["-3600000", "4000000", "5750000"]
        )
        segments = facts[0]["fireProfile"]["segments"]
        self.assertEqual([s["runUm"] for s in segments], [5000000, 1000000, 10000000])
        self.assertEqual([s["riseUm"] for s in segments], [750000, 160000, 590000])
        metric = (
            src.replace(".MILLI.", "$")
            .replace("3000.,4000.,750.", "3.,4.,0.75")
            .replace("3000.,5000.,590.", "3.,5.,0.59")
            .replace("3000.,15000.,0.", "3.,15.,0.")
        )
        self.assertEqual(
            self.changed(metric)[0][0]["fireProfile"]["segments"], segments
        )
        cases = []

        def check(text, expected):
            facts, _ = self.changed(text)
            cases.append((facts[0], expected))
            return facts[0]["fireProfile"].get("segments")

        check(src.replace("590.", "600."), MET)
        check(src.replace("590.", "599.999"), FAIL)
        check(src.replace("590.", "600.0001"), MET)
        check(src.replace("590.", "599.9999"), REVIEW)
        rounded = check(src.replace("3000.,5000.,590.", "3001.,5000.,590."), FAIL)
        self.assertEqual(rounded[1]["runErrorUm"], 1)
        check(src.replace("5000.,590.", "4000.,590."), REVIEW)
        check(src.replace("5000.,590.", "5000."), MISSING)
        check(src.replace("Curve3D", "Curve2D"), MISSING)
        check(src.replace("#16,#7,#8", "#16,#8,#7"), MISSING)
        entry.update(
            gradeApproval=True,
            sprinklerApproved=True,
            authorityConfirmed=True,
            approvalRef="Portland decision",
        )
        check(src, MET)
        del entry["approvalRef"]
        entry.update(
            rule="yamhillFireGrade",
            edition="2025 OFC",
            jurisdiction="Yamhill County, OR",
            gradeApproval=False,
        )
        check(src, FAIL)
        entry.update(
            gradeApproval=True,
            approvedBasis="paved",
            approvalRef="PRIVATE_DOCUMENT",
            authorityConfirmed=True,
            pavedConfirmed=True,
        )
        at_limit = src.replace("590.", "600.")
        check(at_limit, FAIL)
        entry.update(approvedBasis="pavedSprinklered")
        check(at_limit, MET)
        public = review(self.path, self.manifest, findings_only=True)
        self.assertNotIn("PRIVATE_DOCUMENT", json.dumps(public))
        self.assertIn("15%", public["findings"][0]["why"])
        entry["roadStandardsCleared"] = False
        check(at_limit, REVIEW)
        entry["roadStandardsCleared"] = True
        del entry["riseErrorUm"]
        check(src, MISSING)
        self.assertEqual(statuses([f for f, _ in cases]), [s for _, s in cases])

    def test_portland_access_ifc(self):
        path = DATA / "fire.ifc"
        self.manifest = json.loads(path.with_suffix(".json").read_text())
        road, gate = self.manifest["fireAccess"].values()
        road.update(
            source="PRIVATE_SENTINEL", measured=99999999, signedSides=2, lengthUm=1000
        )
        gate.update(motion="swing", notes="PRIVATE_SENTINEL")
        public = review(path, self.manifest, findings_only=True)
        self.assertNotIn("PRIVATE_SENTINEL", json.dumps(public))
        self.assertNotIn(PANEL, json.dumps(public))
        first = public["findings"][0]
        self.assertEqual(first["change"], "Increase by 304.8 mm")
        self.assertEqual(first["citation"], "D103.1")
        self.assertIn("hydrant", first["nextStep"])
        self.assertEqual(
            [r["status"] for r in public["findings"]], [FAIL, MET, MET, MET, MET]
        )
        src = path.read_text()
        cases = []

        def check(text, index, expected):
            facts, detail = self.changed(text)
            cases.append((facts[index], expected))
            return detail

        check(src.replace("7620.,121920.", "7924.8,121920."), 0, MET)
        check(src.replace("121920.", "200000."), 1, FAIL)
        check(src.replace("-4300.", "4400."), 2, FAIL)
        check(src.replace("FIREHYDRANT", "SPRINKLER"), 0, MISSING)
        check(src.replace("6096.,70000.", "6000.,70000."), 3, FAIL)
        check(src.replace("SLIDING_TO_RIGHT", "ROLLINGUP"), 4, FAIL)
        check(src.replace("SLIDING_TO_RIGHT", "NOTDEFINED"), 4, REVIEW)
        check(
            src.replace("IFCLOCALPLACEMENT($,#4)", "IFCLOCALPLACEMENT($,#990)").replace(
                "ENDSEC;\nEND-ISO",
                "#990=IFCAXIS2PLACEMENT3D(#6,$,#8);\nENDSEC;\nEND-ISO",
            ),
            0,
            FAIL,
        )
        detail = check(src.replace("4300.,5000.", "0.,5000."), 0, MISSING)
        self.assertIn("problem", detail["fireAccess"][PANEL]["pdxHydrantWidth"])
        gate["fullyOpenConfirmed"] = False
        check(src, 3, MISSING)
        self.manifest["disciplines"] = ["fire"]
        check(src, 1, MISSING)
        self.assertEqual(statuses([f for f, _ in cases]), [s for _, s in cases])

    def changed(self, text):
        self.path.write_text(text)
        self.manifest["sha256"] = hashlib.sha256(self.path.read_bytes()).hexdigest()
        return extract(self.path, self.manifest)

    def test_ifc_register(self):
        from building_coverage import AUDIT, audits

        coverage, subjects = audits()
        self.assertEqual(coverage, (AUDIT / "building-ifc.csv").read_text())
        self.assertEqual(subjects, (AUDIT / "building-ifc-subjects.csv").read_text())

    @unittest.skipUnless(
        importlib.util.find_spec("pytest"), "install pytest for IFC EXPRESS validation"
    )
    def test_fixture_schema(self):
        import ifcopenshell
        import ifcopenshell.validate
        from building_examples import examples

        for path in [*sorted(DATA.glob("*.ifc")), *examples(self.path.parent)]:
            with self.subTest(model=path.name):
                manifest = json.loads(path.with_suffix(".json").read_text())
                self.assertEqual(
                    hashlib.sha256(path.read_bytes()).hexdigest(), manifest["sha256"]
                )
                logger = ifcopenshell.validate.json_logger()
                # EXPRESS validation can miss invalid enumeration literals
                # reported only by the STEP parser.
                ifcopenshell.get_log()
                model = ifcopenshell.open(str(path))
                self.assertFalse(ifcopenshell.get_log())
                ifcopenshell.validate.validate(model, logger, express_rules=True)
                self.assertEqual(logger.statements, [])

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
                "pdxLongTerm": False,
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

    def test_credit_schedule(self):
        source = (
            MODEL.read_text().split("#10=")[0]
            + """
#10=IFCBUILDING('0000000000000000000010',$,'Main',$,$,#9,$,$,.ELEMENT.,$,$,$);
#11=IFCRELDEFINESBYPROPERTIES('0000000000000000000011',$,$,$,(#10),#12);
#12=IFCPROPERTYSET('0000000000000000000012',$,'OregonEnergyCredits',$,(#13,#14,#15,#16));
#13=IFCPROPERTYSINGLEVALUE('BuildingUse',$,IFCLABEL('Office'),$);
#14=IFCPROPERTYSINGLEVALUE('ClimateZone',$,IFCLABEL('4C'),$);
#15=IFCPROPERTYSINGLEVALUE('Credit.A',$,IFCINTEGER(24),$);
#16=IFCPROPERTYSINGLEVALUE('Credit.B',$,IFCINTEGER(18),$);
ENDSEC;
END-ISO-10303-21;
"""
        )
        self.manifest["equipment"] = {}
        a = {
            "rule": "energyCredits",
            "source": "schedule",
            "edition": "2025 OEESC",
            "scopeConfirmed": True,
            "exceptionsCleared": True,
            "creditScheduleConfirmed": True,
            "uncertainty": 0,
            "measured": 100,
        }
        self.manifest["quantities"] = {PANEL: a}
        facts, ev = self.changed(source)
        self.assertEqual(facts[0]["measured"], 42)
        self.assertEqual(ev["quantities"][PANEL]["entries"]["Credit.B"]["stepId"], 16)
        for before, after in [
            ("4C", "5B"),
            ("4C", "7"),
            ("Credit.B", "Credit.A"),
            ("18", "-1"),
            ("IFCINTEGER(18)", "IFCREAL(18.)"),
            ("BuildingUse", "Unused"),
        ]:
            facts.extend(self.changed(source.replace(before, after))[0])
        a["rule"] = "officeCredits"
        facts.extend(self.changed(source.replace("18", "19"))[0])
        facts.extend(self.changed(source.replace("4C", "5B"))[0])
        del a["creditScheduleConfirmed"]
        facts.extend(self.changed(source)[0])
        self.assertEqual(
            statuses(facts),
            [
                FAIL,
                MET,
                REVIEW,
                MISSING,
                MISSING,
                MISSING,
                MISSING,
                MET,
                REVIEW,
                MISSING,
            ],
        )

    def test_vertical_clearance_and_appliance_width(self):
        source = MODEL.read_text().replace(
            "ENDSEC;\nEND-ISO-10303-21;",
            """#40=IFCSPACE('0000000000000000000040',$,'Survey',$,'ROLE',#45,#41,$,.ELEMENT.,.USERDEFINED.,$);
#41=IFCPRODUCTDEFINITIONSHAPE($,$,(#42));
#42=IFCSHAPEREPRESENTATION(#2,'Body','SweptSolid',(#43));
#43=IFCEXTRUDEDAREASOLID(#44,#4,#7,5000.);
#44=IFCRECTANGLEPROFILEDEF(.AREA.,$,$,2524.,800.);
#45=IFCLOCALPLACEMENT(#9,#46);
#46=IFCAXIS2PLACEMENT3D(#47,$,$);
#47=IFCCARTESIANPOINT((0.,1100.,0.));
ENDSEC;
END-ISO-10303-21;""",
        )
        guid = str(40).zfill(22)
        examples = []
        for rule, edition, role, target in [
            ("cleanoutHeight", "2026 OPSC", "CleanoutAccess", 457.2),
            ("fireRoadHeight", "2025 OFC", "FireApparatusAccess", 4114.8),
        ]:
            a = {
                "rule": rule,
                "edition": edition,
                "source": "survey",
                "widthAxis": "X",
                "footprintConfirmed": True,
                "scopeConfirmed": True,
                "exceptionsCleared": True,
                "uncertainty": 0,
            }
            self.manifest["spaces"] = {guid: a}
            model = source.replace("ROLE", role)
            for n in (target, target - 1):
                facts, ev = self.changed(model.replace("1100.,900.", f"1100.,{n}"))
                self.assertEqual(ev["spaces"][guid]["obstruction"], DUCT)
                examples.append(facts[-1])
            clear = model.replace("1100.,900.", "1100.,5500.")
            examples.append(self.changed(clear.replace("5000.", "400."))[0][-1])
            del a["footprintConfirmed"]
            examples.append(self.changed(clear)[0][-1])
        a.update(
            rule="applianceWidth",
            edition="2025 OMSC",
            appliance=HVAC,
            straightSurveyConfirmed=True,
            controlSideConfirmed=True,
        )
        # The AHU faces west. Place the survey against its west edge and a duct on its centerline.
        model = (
            source.replace("ROLE", "ApplianceWorkingSpace")
            .replace("0.,1100.", "3300.,0.")
            .replace("#47,$,$", "#47,#7,#8")
            .replace("1000.,200.", "200.,1000.")
        )
        examples.append(self.changed(model)[0][-1])
        clear = model.replace("3300.,0.,900.", "3300.,2200.,900.").replace(
            "2524.", "762."
        )
        examples.append(self.changed(clear)[0][-1])
        examples.append(self.changed(clear.replace("762.", "761."))[0][-1])
        examples.append(
            self.changed(clear.replace("3300.,0.,0.", "3200.,0.,0."))[0][-1]
        )
        del a["appliance"]
        examples.append(self.changed(model)[0][-1])
        self.assertEqual(
            statuses(examples),
            [MET, FAIL, MISSING, MISSING] * 2 + [FAIL, MET, FAIL, MISSING, MISSING],
        )

    def test_ifc_parking_surfaces(self):
        path = DATA / "surface.ifc"
        src = path.read_text()
        self.manifest = json.loads(path.with_suffix(".json").read_text())
        aisle = self.manifest["adaAisles"][HVAC]
        stall = aisle["stalls"][PANEL]
        stall.update(twiceGapsUm=[2000], seamOffsetsUm=[5000])
        stall["surface"]["facets"] = []
        facts, ev = extract(path, self.manifest)
        bay = facts[-1]["adaBay"]
        self.assertEqual(bay["twiceGapsUm"], [-200000])
        self.assertEqual(bay["seamOffsetsUm"], [0, 0])
        self.assertEqual(len(bay["stallSurface"]["facets"]), 2)
        self.assertEqual(
            ev["adaAisles"][HVAC]["stalls"][PANEL]["parkedGaps"][0]["route"], DUCT
        )
        r = review(path, self.manifest, findings_only=True)
        notices = review(path, self.manifest, qualitative=True)
        for result in (r, notices):
            for text in (PANEL, HVAC, DUCT, "Synthetic", "finishRef", "facets"):
                self.assertNotIn(text, json.dumps(result))
            self.assertEqual(
                [f["rule"] for f in result["findings"] if f["status"] == FAIL],
                ["adaSlope", "adaOverhang"],
            )
        self.assertIn("100 mm", r["findings"][-1]["why"])
        self.assertIn("stall triangles 1, 2", r["findings"][-5]["why"])
        self.assertNotIn("100 mm", json.dumps(notices))
        self.assertNotIn("1:48", json.dumps(notices))
        cases = []

        def check(text, rule, status):
            facts, _ = self.changed(text)
            cases.append((next(f for f in facts if f["rule"] == rule), status))

        check(src, "adaOpenings", MET)
        check(src, "adaLevel", MET)
        check(src, "adaFinish", MET)
        # A common quarter-turn leaves every survey result unchanged.
        rotated = src.replace(
            "#9=IFCLOCALPLACEMENT($,#4);",
            "#9=IFCLOCALPLACEMENT($,#901);\n#901=IFCAXIS2PLACEMENT3D(#6,#7,#8);",
        )
        for rule, status in (
            ("adaSlope", FAIL),
            ("adaLevel", MET),
            ("adaOpenings", MET),
            ("adaOverhang", FAIL),
        ):
            check(rotated, rule, status)
        check(src.replace("(-2880.,", "(-2879.,"), "adaSlope", MISSING)
        check(src.replace("#65,#66", "#66,#65"), "adaSlope", FAIL)
        check(src.replace("#63,#64", "#63"), "adaLevel", MISSING)
        flush = src.replace("-3000.,0.", "-3000.,48.").replace(
            "3000.,100.", "3000.,148."
        )
        check(flush, "adaSlope", MET)
        check(src.replace("-3000.,48.", "-3000.,49.", 1), "adaLevel", FAIL)
        check(src.replace("400.0,0.));", "300.0,0.));"), "adaOverhang", MET)
        check(src.replace("400.0,0.));", "300.001,0.));"), "adaOverhang", FAIL)
        check(src.replace("3600.0,0.));", "3601.0,0.));"), "adaOverhang", MISSING)
        check(src.replace("200.0,12.7", "12.7,200.0"), "adaOpenings", FAIL)
        check(src.replace("200.0,12.7", "200.0,12.701"), "adaOpenings", FAIL)
        duplicate = src[src.index("#50=") : src.index("#60=")]
        for i in range(50, 58):
            duplicate = duplicate.replace(f"#{i}", f"#{i+30}")
        duplicate = duplicate.replace("50".zfill(22), "80".zfill(22))
        added = src.replace("#60=", duplicate + "#60=")
        aisle["surface"]["openings"].append("80".zfill(22))
        check(added, "adaOpenings", MISSING)
        check(
            added.replace(
                "#87=IFCCARTESIANPOINT((1200.0,0.0",
                "#87=IFCCARTESIANPOINT((1200.0,12.7",
            ),
            "adaOpenings",
            MISSING,
        )
        check(
            added.replace(
                "#87=IFCCARTESIANPOINT((1200.0,0.0",
                "#87=IFCCARTESIANPOINT((1200.0,12.701",
            ),
            "adaOpenings",
            MET,
        )
        aisle["surface"]["openings"] = []
        check(src, "adaOpenings", MISSING)
        stall["protectedRoutes"] = []
        check(src, "adaOverhang", MISSING)
        stall["surface"]["slipResistant"] = False
        check(src, "adaFinish", FAIL)
        stall["surface"].pop("finishRef")
        check(src, "adaFinish", MISSING)
        self.assertEqual(statuses([f for f, _ in cases]), [s for _, s in cases])

    def test_ifc_federal_parking(self):
        path = DATA / "ada.ifc"
        src = path.read_text()
        self.manifest = json.loads(path.with_suffix(".json").read_text())
        aisle = next(iter(self.manifest["adaAisles"].values()))
        facility = next(iter(self.manifest["adaFacilities"].values()))
        van = aisle["stalls"][HVAC]
        van.update(stallWidthUm=1, signHeightUm=9999999, clearancesUm=[1, 1, 1])
        facts, trace = extract(path, self.manifest)
        self.assertEqual(
            next(f for f in facts if f["rule"] == "adaVanCount")["adaFacility"][
                "general"
            ],
            {"total": 5, "eligible": 2},
        )
        survey = next(iter(trace["adaAisles"].values()))["stalls"][HVAC]
        self.assertEqual(survey["overhead"]["60".zfill(22)]["obstacle"], DUCT)
        r = review(path, self.manifest, findings_only=True)
        self.assertNotIn(HVAC, json.dumps(r))
        self.assertNotIn("Synthetic", json.dumps(r))
        failed = {f["rule"]: f["change"] for f in r["findings"] if f["status"] == FAIL}
        self.assertEqual(
            failed,
            {
                "parkingWidth": "Increase by 304.8 mm",
                "adaHeadroom": "Increase by 39.2 mm",
                "adaSignHeight": "Increase by 24 mm",
            },
        )
        cases = []

        def check(text, rule, status, subject=HVAC):
            data = self.changed(text)[0]
            cases.append(
                (
                    next(
                        f for f in data if f["rule"] == rule and f["subject"] == subject
                    ),
                    status,
                )
            )

        check(src, "adaWidths", MET)
        check(src.replace("6000.,2450.", "6000.,2489.2"), "adaHeadroom", MET)
        check(src.replace("3100.,1500.", "3100.,1524."), "adaSignHeight", MET)
        check(src.replace("0.0,0.,0.", "0.0,1.,0."), "adaLength", FAIL)
        check(
            src.replace("0.0,0.,0.", "0.0,1.,0."),
            "parkingAisleWidth",
            MISSING,
            "40".zfill(22),
        )
        check(src.replace("VanVehicleRoute", "Other"), "adaHeadroom", MISSING)
        check(src.replace("ParkingSign", "Other"), "adaSignHeight", MISSING)
        van.update(angled=True, passengerSide="+X")
        check(src, "adaAisleSide", FAIL)
        van["passengerSide"] = "-X"
        check(src, "adaAisleSide", MET)
        van["routes"] = []
        check(src, "adaHeadroom", MISSING)
        aisle["wholeSiteConfirmed"] = False
        check(src, "adaSignContent", MISSING)
        aisle["markingDatumConfirmed"] = False
        check(src, "adaWidths", MISSING)
        facility["uses"].pop(HVAC)
        check(src, "adaCount", MISSING, "50".zfill(22))
        self.assertEqual(statuses([f for f, _ in cases]), [s for _, s in cases])

    def test_parking_lot(self):
        prefix = MODEL.read_text().split("#10=")[0]
        spaces = "".join(
            f"#{n}=IFCSPACE('{n:022d}',$,'Stall',$,'{role}',#9,$,$,.ELEMENT.,.PARKING.,$);\n"
            for n, role in enumerate(
                [
                    "Standard",
                    "Accessible",
                    "VanAccessible",
                    "WheelchairUserOnly",
                    "Accessible",
                    "Accessible",
                ],
                10,
            )
        )
        source = (
            prefix
            + spaces
            + """#20=IFCGROUP('0000000000000000000020',$,'Lot A',$,'ParkingLot');
#21=IFCRELASSIGNSTOGROUP('0000000000000000000021',$,$,$,(#10,#11,#12,#13,#14,#15),$,#20);
ENDSEC;
END-ISO-10303-21;
"""
        )
        a = {
            "edition": "2025 ORS",
            "source": "schedule",
            "scopeConfirmed": True,
            "exceptionsCleared": True,
            "inventoryConfirmed": True,
            "pdxLongTerm": False,
            "uncertainty": 0,
        }
        self.manifest["equipment"] = {}
        self.manifest["parkingLots"] = {HVAC: a}
        facts, ev = self.changed(source)
        self.assertEqual(
            ev["parkingLots"][HVAC]["counts"],
            {"total": 6, "accessible": 5, "van": 2, "reserved": 1},
        )
        facts.extend(
            self.changed(source.replace("VanAccessible", "WheelchairUserOnly"))[0]
        )
        facts.extend(self.changed(source.replace("Standard", "unknown"))[0])
        facts.extend(self.changed(source.replace(",#15)", ")"))[0])
        del a["inventoryConfirmed"]
        facts.extend(self.changed(source)[0])
        self.assertEqual(statuses(facts), [MET, MET, FAIL] + [MET] * 3 + [MISSING] * 9)
        with self.assertRaises(ValueError):
            self.changed(source.replace(",#15)", ",#15,#11)"))

    def test_access_aisle(self):
        model = DATA / "parking.ifc"
        self.manifest = json.loads((DATA / "parking.json").read_text())
        facts, ev = extract(model, self.manifest)
        aisle = str(40).zfill(22)
        self.assertEqual(
            ev["parkingAisles"][aisle]["obstructions"][aisle], [str(30).zfill(22)]
        )
        self.assertEqual(statuses(facts), [MET] * 6 + ["inapplicable", FAIL, MET, MET])
        del self.manifest["spaces"], self.manifest["parkingLots"]
        a = self.manifest["parkingAisles"][aisle]
        txt = model.read_text()
        cases = []

        def check(text, *expected):
            items, _ = self.changed(text)
            cases.extend(items)
            self.assertEqual(len(items), len(expected))
            results.extend(expected)

        results = []
        check(
            txt.replace("2438.4", "2438.398").replace("2590.8", "2590.799"),
            FAIL,
            "inapplicable",
            FAIL,
            MET,
            MET,
        )
        check(txt.replace("2590.8", "2590.9"), MISSING, MISSING, MISSING)
        check(txt.replace("WheelchairUserOnly", "Standard"), MISSING, MISSING, MISSING)
        check(
            txt.replace("-2590.8,0.,0.", "2590.8,0.,0."),
            MISSING,
            MISSING,
            MISSING,
        )
        del a["stalls"][HVAC]
        single = (
            txt.split("#20=")[0]
            + "#40="
            + txt.split("#40=")[1].split("#50=")[0]
            + "ENDSEC;\nEND-ISO-10303-21;\n"
        )
        single = single.replace("2438.4", "1828.8").replace("-2590.8", "-2286.0")
        check(single, MET, MISSING, FAIL, MET)
        a["stalls"][PANEL]["passengerSide"] = "-X"
        check(single, MET, FAIL, FAIL, MET)
        a["stalls"][PANEL]["passengerSide"] = "+X"
        check(single.replace("Accessible", "VanAccessible"), FAIL, MET, FAIL, MET)
        check(single.replace("0.,1100.,0.", "0.,3050.,0."), MET, MET, MET, MET)
        check(single.replace("0.,1100.,0.", "-2286.,1100.,0."), MET, MET, MET, FAIL)
        check(single.replace("#35,#31", "$,$"), MET, MET, MISSING, MISSING)
        check(
            single.replace(
                "#16=IFCAXIS2PLACEMENT3D(#17,$,$);",
                "#16=IFCAXIS2PLACEMENT3D(#17,#7,#38);\n#38=IFCDIRECTION((-1.,0.,0.));",
            ),
            MET,
            FAIL,
            FAIL,
            MET,
        )
        a["pdxLongTerm"] = True
        check(single, *(["inapplicable"] * 4))
        del a["pdxLongTerm"]
        check(single, *([MISSING] * 4))
        self.assertEqual(statuses(cases), results)

    def test_panel_branches(self):
        a = self.manifest["equipment"][PANEL]
        a.update(
            systemVolts=480,
            voltsToGround=480,
            currentKind="AC",
            facingCondition=2,
            uncertainty=0,
        )
        source = MODEL.read_text().replace("1100.,900.", "1366.8,900.")
        examples = [self.changed(source)[0][0]]
        a["facingCondition"] = 3
        examples.append(self.changed(source)[0][0])
        a.update(
            rule="replacementDepth",
            installedYear=1978,
            installedMonth=6,
            existingLocation=True,
            conduitAdequate=True,
            otherRequirementsMet=True,
            voltsToGround=120,
        )
        examples.append(self.changed(MODEL.read_text())[0][0])
        self.assertEqual(statuses(examples), [MET, FAIL, MET])
        self.manifest["equipment"][HVAC]["rule"] = "replacementDepth"
        with self.assertRaises(ValueError):
            self.changed(source)

    def test_exit_devices_and_lights(self):
        src = (DATA / "electrical.ifc").read_text()
        self.manifest = json.loads((DATA / "electrical.json").read_text())
        door = next(iter(self.manifest["openings"].values()))
        space = next(iter(self.manifest["quantities"].values()))
        facts, trace = self.changed(src)
        self.assertEqual(
            trace["openings"][str(50).zfill(22)]["device"]["steps"]["Kind"], 103
        )
        expected = [MET, FAIL, MET, FAIL, "inapplicable", FAIL, MET, MET]

        def check(text, rule, status):
            (f,) = [row for row in self.changed(text)[0] if row["rule"] == rule]
            facts.append(f)
            expected.append(status)

        check(
            src.replace("IFCLABEL('fireExit')", "IFCLABEL('absent')"),
            "personnelHardware",
            FAIL,
        )
        check(src.replace("IFCINTEGER(15001)", "IFCREAL(15001.)"), "exitForce", MISSING)
        check(src.replace("IFCINTEGER(15001)", "IFCINTEGER(-1)"), "exitForce", MISSING)
        check(src.replace("DEV-1", "DEV-2"), "exitListing", MISSING)
        check(src.replace("ActuatorUm", "LeafUm"), "exitActuator", MISSING)
        check(
            src.replace("SINGLE_SWING_LEFT", "DOUBLE_DOOR_SINGLE_SWING"),
            "personnelHardware",
            REVIEW,
        )
        door.update(
            doorSection="110.31(A)(4)", personnelDoor=True, travelConfirmed=False
        )
        door.pop("workspace")
        check(src, "electricalLocks", MET)
        check(src, "personnelOpening", MISSING)
        check(src, "personnelHardware", MET)
        check(
            src.replace(
                "'QualifiedOnly',$,IFCBOOLEAN(.T.)", "'QualifiedOnly',$,IFCBOOLEAN(.F.)"
            ),
            "electricalLocks",
            FAIL,
        )
        space.update(rule="highVoltageLighting")
        check(src, "lightingService", FAIL)
        check(src, "highVoltageControls", MET)
        check(
            src.replace(
                "'Independent.B',$,IFCBOOLEAN(.T.)", "'Independent.B',$,IFCBOOLEAN(.F.)"
            ),
            "highVoltageControls",
            FAIL,
        )
        check(
            src.replace("Independent.B", "Independent.a"),
            "highVoltageControls",
            MISSING,
        )
        space.update(groups=["A"])
        check(src, "highVoltageControls", MISSING)
        space.update(reviewConfirmed=False)
        check(src, "lightingService", MISSING)
        self.assertEqual(statuses(facts), expected)

    def test_lighting_schedule(self):
        src = (DATA / "lighting.ifc").read_text()
        self.manifest = json.loads((DATA / "lighting.json").read_text())
        (g,) = self.manifest["quantities"]
        a = self.manifest["quantities"][g]
        facts, ev = extract(DATA / "lighting.ifc", self.manifest)
        self.assertEqual(facts[0]["measured"], 10219)
        self.assertEqual(facts[0]["uncertainty"], 1)
        self.assertEqual(ev["quantities"][g]["propertyStepId"], 42)
        a["rule"] = "highVoltageLighting"
        for case in [
            src.replace("110.", "100."),
            src.replace("110.", "0."),
            src.replace("110.", "107.64"),
            src.replace("110.", "-1."),
            src.replace(".LUX.", ".LUMEN."),
            src.replace("IFCILLUMINANCEMEASURE", "IFCREAL"),
            src.replace(",#43);", ",$);"),
            src.replace("((#5))", "((#5,#43))").replace(",#43);", ",$);"),
        ]:
            facts.extend(self.changed(case)[0])
        del a["floorAverageConfirmed"]
        facts.extend(self.changed(src)[0])
        self.assertEqual(
            statuses(facts),
            [MET, FAIL, FAIL, REVIEW, MISSING, MISSING, MISSING, MISSING, MET, MISSING],
        )

    def test_panel_working_space(self):
        self.manifest = json.loads((DATA / "panel.json").read_text())
        src = (DATA / "panel.ifc").read_text()
        (g,) = self.manifest["workingSpaces"]
        facts, ev = extract(DATA / "panel.ifc", self.manifest)
        self.assertEqual(ev["workingSpaces"][g]["obstructions"], [])
        w, h = facts[-2:]
        self.assertEqual((w["measured"], h["measured"]), (762000, 2100000))
        self.assertEqual(
            (w["equipmentWidthUm"], h["equipmentHeightUm"]), (600000, 1800000)
        )
        examples = [w, h]
        expected = [MET, MET]
        for candidate, results in [
            (src.replace("81.,657.2", "82.,657.2"), [MISSING, MISSING]),
            (src.replace("81.,657.2", "81.,657.3"), [MISSING, MISSING]),
            (
                src.replace("914.4);", "914.2);").replace("657.2", "657.1"),
                [MISSING, MISSING],
            ),
            (src.replace("-800.,1100.", "950.,1100."), [FAIL, FAIL]),
            (src.replace("2100.", "1981.2"), [MET, MET]),
            (src.replace("2100.", "1981.199"), [MISSING, FAIL]),
            (src.replace("600.,400.", "600.0001,400."), [MISSING, MISSING]),
            (src.replace("#35,#31", "#35,$"), [MISSING, MISSING]),
            (src.replace("-800.,1100.", "0.,1100."), [FAIL, FAIL]),
            (
                src.replace("600.,400.", "800.,400.")
                .replace("762.,914.", "800.,914.")
                .replace("81.,657.", "0.,657.")
                .replace("-800.,1100.", "-900.,1100."),
                [MET, MET],
            ),
        ]:
            examples.extend(self.changed(candidate)[0][-2:])
            expected.extend(results)
        # Raise the board 500 mm and insert an obstacle entirely below its bottom.
        low = (
            src.replace("#14,#4,#7,1800.", "#14,#48,#7,1400.")
            .replace("-800.,1100.,900.", "0.,1100.,100.")
            .replace(
                "ENDSEC;\nEND-ISO",
                "#48=IFCAXIS2PLACEMENT3D(#49,$,$);\n#49=IFCCARTESIANPOINT((0.,0.,500.));\nENDSEC;\nEND-ISO",
            )
        )
        facts, ev = self.changed(low)
        self.assertEqual(facts[0]["measured"], 2000000)
        self.assertEqual(facts[-1]["measured"], 100000)
        self.assertEqual(ev["workingSpaces"][g]["heightBlocker"], DUCT)
        examples.extend(facts[-2:])
        expected.extend([FAIL, FAIL])
        self.manifest["workingSpaces"][g]["standingSurfaceConfirmed"] = False
        examples.extend(self.changed(src)[0][-2:])
        expected.extend([MISSING, MISSING])
        for delta, result in [(0, MET), (-1, FAIL)]:
            examples.extend(
                [
                    dict(h, unitBasis="SI", measured=2000000 + delta),
                    dict(h, equipmentHeightUm=2100000, measured=2100000 + delta),
                    dict(
                        w,
                        equipmentWidthUm=850000,
                        surveyWidthUm=850000,
                        measured=850000 + delta,
                    ),
                ]
            )
            expected.extend([result] * 3)
        examples.extend(
            [
                dict(h, measured=2100001),
                dict(w, uncertainty=1),
                dict(w, surveyHeightUm=None),
                dict(w, voltsToGround=480, systemVolts=480, facingCondition=2),
            ]
        )
        expected.extend([REVIEW, REVIEW, MISSING, MISSING])
        self.assertEqual(statuses(examples), expected)

    def test_opening_schedule(self):
        self.manifest = json.loads((DATA / "openings.json").read_text())
        source = (DATA / "openings.ifc").read_text()
        facts, ev = extract(DATA / "openings.ifc", self.manifest)
        panel, door = facts[-2:]
        self.assertEqual(door["distanceUm"], 7610000)
        self.assertEqual(panel["measured"], 90000)
        self.assertEqual(len(ev["openings"][PANEL]["leaves"]), 2)
        cases = [panel, door]
        expected = [MET, FAIL]
        for change, status in [
            ({"measured": 90000}, MET),
            ({"distanceUm": 7620000}, "inapplicable"),
            ({"distanceUm": 7619999}, FAIL),
            ({"distanceErrorUm": 10000}, REVIEW),
            ({"unitBasis": "SI"}, "inapplicable"),
            ({"unitBasis": "SI", "distanceUm": 7599999}, FAIL),
            ({"ratedAmps": 799}, "inapplicable"),
            ({"ratedAmps": 0}, REVIEW),
            ({"excludedDwelling": True}, "inapplicable"),
            ({"qualifyingDevices": False}, "inapplicable"),
            ({"entranceAndEgress": False}, "inapplicable"),
            ({"distanceErrorUm": None}, MISSING),
            ({"excludedDwelling": None}, MISSING),
            ({"measured": 360001}, REVIEW),
        ]:
            cases.append(dict(door, **change))
            expected.append(status)
        for src, results in [
            (source.replace("95000", "89000"), [FAIL, FAIL]),
            (source.replace("8749.4", "8759.4"), [MET, "inapplicable"]),
            (source.replace("Left", "Right"), [MISSING, FAIL]),
            (
                source.replace("EgressMilliDegrees", "OpeningMilliDegrees"),
                [MET, MISSING],
            ),
            (source.replace("IFCINTEGER(95000)", "IFCREAL(95000.)"), [MISSING, FAIL]),
            (source.replace("8749.4,0.", "8749.4,500."), [MET, MISSING]),
            (source.replace("8749.4", "8749.4001"), [MET, FAIL]),
        ]:
            pair = self.changed(src)[0][-2:]
            cases.extend(pair)
            expected.extend(results)
        self.assertEqual(pair[1]["distanceErrorUm"], 1)
        self.manifest["openings"][PANEL]["travelConfirmed"] = False
        self.manifest["openings"][str(50).zfill(22)]["workspaceConfirmed"] = False
        cases.extend(self.changed(source)[0][-2:])
        self.assertEqual(statuses(cases), expected + [MISSING, MISSING])

    def test_ifc_dedicated_spaces(self):
        path = DATA / "dedicated.ifc"
        src = path.read_text()
        self.manifest = json.loads(path.with_suffix(".json").read_text())
        facts, ev = extract(path, self.manifest)
        self.assertEqual(ev["dedicatedSpaces"][PANEL]["obstruction"], DUCT)
        self.assertEqual(facts[-1]["measured"], 3600000)
        cases = list(facts)
        a = self.manifest["dedicatedSpaces"][PANEL]

        def add(model):
            cases.append(self.changed(model)[0][-1])

        add(src.replace("3600.", "3628.8"))
        add(src.replace("3600.", "3628.7999"))
        add(src.replace("5000.,5000.", "799.,5000."))
        add(src.replace("#35,#31", "#35,$"))
        add(src.replace("0.,0.,3600.", "0.,299.,3600."))
        a["systems"] = {}
        add(src)
        add(src.replace("0.,0.,3600.", "0.,300.,3600."))
        add(src.replace("4000.", "3000."))
        a["systems"] = {DUCT: "unknown"}
        add(src)
        a["systems"][DUCT] = "foreign"
        add(
            src.replace("#14,#4,#7,1800.", "#14,#48,#7,1800.")
            .replace("3600.", "0.")
            .replace(
                "ENDSEC;\nEND-",
                """#48=IFCAXIS2PLACEMENT3D(#49,$,$);
#49=IFCCARTESIANPOINT((0.,0.,500.));
ENDSEC;
END-""",
            )
        )
        self.assertEqual(cases[-1]["measured"], 0)
        self.assertEqual(cases[-1]["equipmentTopUm"], 2300000)
        self.manifest["equipment"][PANEL]["unitBasis"] = "SI"
        add(src)
        a.update(installation="outdoor", probeUm=3900000)
        del a["ceiling"]
        add(src)
        self.manifest["disciplines"] = ["electrical"]
        add(src)
        self.assertEqual(
            statuses(cases),
            [
                MET,
                FAIL,
                MET,
                REVIEW,
                MISSING,
                MISSING,
                FAIL,
                MISSING,
                MET,
                MET,
                MISSING,
                FAIL,
                MET,
                MET,
                MISSING,
            ],
        )

    def test_cleanout_ifc(self):
        path = DATA / "cleanout.ifc"
        self.manifest = json.loads(path.with_suffix(".json").read_text())
        src = path.read_text()
        facts, ev = extract(path, self.manifest)
        self.assertEqual(ev["cleanouts"][PANEL]["path"]["lengthUm"], "2000000")
        self.assertEqual(statuses(facts), [MET, MET])
        low = src.replace("1600.0,457.2", "1600.0,457.199").replace(
            "IFCINTEGER(2000)", "IFCINTEGER(2500)"
        )
        wide = low.replace("900.0,2000.0", "2400.0,2000.0")
        self.assertEqual(statuses(self.changed(wide)[0]), [FAIL, FAIL])
        facts, _ = self.changed(low)
        self.assertEqual(statuses(facts), [FAIL, FAIL])
        report = review(self.path, self.manifest, findings_only=True)["findings"]
        self.assertIn("109.6 mm", report[0]["change"])
        self.assertNotIn(PANEL, json.dumps(report))
        self.assertNotIn("Synthetic", json.dumps(report))
        a = self.manifest["cleanouts"][PANEL]
        a["uncertainty"] = 1
        self.assertEqual(statuses(self.changed(low)[0]), [FAIL, REVIEW])
        a.update(face="-Y")
        self.assertEqual(statuses(self.changed(src)[0]), [MISSING, MISSING])
        a.update(face="+Y", unitBasis="SI")
        self.assertEqual(statuses(self.changed(src)[0]), [MET, REVIEW])
        a["uncertainty"] = 0
        self.assertEqual(
            statuses(self.changed(src.replace("NominalMillimetres", "Unknown"))[0]),
            [MISSING, MET],
        )
        self.manifest["disciplines"] = ["plumbing"]
        self.assertEqual(statuses(self.changed(src)[0]), [MISSING, MISSING])

    def test_sleeping_loft(self):
        path = DATA / "loft.ifc"
        self.manifest = json.loads(path.with_suffix(".json").read_text())
        src = path.read_text()
        a = self.manifest["sleepingLofts"][PANEL]
        facts, evidence = extract(path, self.manifest)
        self.assertEqual(evidence["sleepingLofts"][PANEL]["obstruction"], DUCT)
        report = review(path, self.manifest, findings_only=True)["findings"]
        self.assertEqual([f["status"] for f in report], [MET, MET, MET, FAIL, MET])
        self.assertEqual(report[3]["change"], "Increase by 34 mm")
        self.assertNotIn(DUCT, json.dumps(report))
        self.assertNotIn(a["source"], json.dumps(report))
        cases = []
        for offset in (749, 751):
            changed = src.replace("(750.0,0.0,4600.0)", f"({offset}.0,0.0,4600.0)")
            facts, ev = self.changed(changed)
            self.assertIn("ceilingProblem", ev["sleepingLofts"][PANEL])
            cases.extend(facts[1:3])
        a.update(unitBasis="US")
        cases.extend(self.changed(src)[0])
        a.update(
            unitBasis="SI",
            roomConfirmed=False,
            belowConfirmed=False,
            ceilingConfirmed=False,
        )
        cases.extend(self.changed(src)[0])
        self.manifest["disciplines"] = ["architecture"]
        cases.extend(self.changed(src)[0])
        self.assertEqual(
            statuses(cases),
            [MISSING] * 4 + [MET, MET, FAIL, FAIL, MET] + [MET] + [MISSING] * 9,
        )

    def test_ladder_survey(self):
        path = DATA / "ladder.ifc"
        src = path.read_text()
        self.manifest = json.loads(path.with_suffix(".json").read_text())
        a = self.manifest["sleepingLofts"][PANEL]["ladder"]
        facts, ev = extract(path, self.manifest)
        ladder = facts[-1]["ladder"]
        self.assertEqual(ladder["angleMilliDegrees"], 74055)
        self.assertEqual(ladder["pitchErrorUm"], 1)
        self.assertEqual(ladder["pitchesUm"], [291204] * 7)
        self.assertEqual(
            len(ev["sleepingLofts"][PANEL]["ladder"]["ratingDefinitions"]), 8
        )
        report = review(path, self.manifest, findings_only=True)["findings"][-6:]
        self.assertEqual([r["status"] for r in report], [MET] * 5 + [FAIL])
        self.assertEqual(report[-1]["change"], "Increase by 1 kg")
        self.assertNotIn(a["rungs"][0], json.dumps(report))
        a["pitchBasis"] = "vertical"
        facts, _ = self.changed(src.replace("RatedLoadGrams", "Unknown", 1))
        self.assertEqual(facts[-1]["ladder"]["pitchesUm"], [280000] * 7)
        self.assertEqual(statuses(facts[-6:]), [MET] * 5 + [MISSING])
        cases = []
        for altered in [
            src.replace("1620.0,280.0", "1621.0,280.0"),
            src.replace("LadderRung", "Other", 1),
        ]:
            cases.extend(self.changed(altered)[0][-6:])
        rungs = a["rungs"]
        for seq in [rungs[::-1], rungs + [rungs[0]], rungs[:1]]:
            a["rungs"] = seq
            cases.extend(self.changed(src)[0][-6:])
        self.assertEqual(statuses(cases), [MISSING] * len(cases))

    def test_pipe_protection(self):
        path = DATA / "shield.ifc"
        self.manifest = json.loads(path.with_suffix(".json").read_text())
        a = self.manifest["pipeProtection"][PANEL]
        src = path.read_text()
        facts, _ev = extract(path, self.manifest)
        self.assertEqual([f["measured"] for f in facts], [1500000, 51000])
        self.assertEqual(facts[0]["edgeDistanceUm"], 15000)
        self.assertEqual(statuses(facts), [MET, MET])
        cases = []
        for key, value in [
            ("face", "-Y"),
            ("plate", PANEL),
            ("member", DUCT),
            ("edgeErrorUm", None),
            ("projectionConfirmed", False),
        ]:
            prev = a[key]
            a[key] = value
            cases.extend(self.changed(src)[0])
            a[key] = prev
        for edited in [
            src.replace("70.75", "70.76"),
            src.replace("40.0,-150.0", "40.0,1.0"),
            src.replace("40.0,150.0", "39.0,150.0"),
        ]:
            cases.extend(self.changed(edited)[0])
        self.assertEqual(statuses(cases), [MISSING] * len(cases))
        a.update(memberKind="top")
        self.assertEqual(statuses(self.changed(src)[0]), [MET, FAIL])
        self.assertEqual(
            statuses(self.changed(src.replace("70.75,0.0", "70.75,-51.0"))[0]),
            [MET, MET],
        )
        a.update(discipline="plumbing", edition="2026 OPSC", exposedFace=True)
        self.changed(src)
        r = review(self.path, self.manifest, findings_only=True)["findings"]
        self.assertEqual([row["status"] for row in r], [MET, FAIL])
        self.assertEqual(r[1]["change"], "Increase by 3 mm")
        self.assertNotIn("Synthetic", json.dumps(r))
        self.assertNotIn(PANEL, json.dumps(r))
        self.assertEqual(
            statuses(self.changed(src.replace("100.0,1.5", "106.0,1.5"))[0]), [MET, MET]
        )

    def test_extension_ifc(self):
        path = DATA / "extension.ifc"
        self.manifest = json.loads(path.with_suffix(".json").read_text())
        src = path.read_text()
        facts, _ev = extract(path, self.manifest)
        self.assertEqual(facts[0]["measured"], 914400)
        self.assertEqual(statuses(facts), [MET])
        cases = []
        for end in ["0.0,0.0,914.401", "1.0,0.0,914.4", "0.0,0.0,0.0"]:
            cases.extend(self.changed(src.replace("0.0,0.0,914.4", end))[0])
        self.manifest["cleanouts"][PANEL]["alignmentConfirmed"] = False
        cases.extend(self.changed(src)[0])
        self.assertEqual(statuses(cases), [FAIL, MISSING, MISSING, REVIEW])

    def test_ifc_passages(self):
        path = DATA / "passages.ifc"
        self.manifest = json.loads(path.with_suffix(".json").read_text())
        src = path.read_text()
        report = review(path, self.manifest, findings_only=True)["findings"]
        self.assertEqual([r["status"] for r in report], [MISSING, MET, FAIL, MET])
        self.assertIn("1 of 2", report[2]["why"])
        self.assertIn("609.6 mm", report[2]["why"])
        self.assertNotIn("target", report[2])
        self.assertNotIn(PANEL, json.dumps(report))
        facts, ev = extract(path, self.manifest)
        surveys = ev["electricalPassages"][PANEL]
        self.assertEqual(
            surveys["largeAccess"]["right"]["obstructions"], [str(80).zfill(22)]
        )
        self.assertEqual(
            facts[-1]["routes"], [[{"widthUm": 609600, "heightUm": 2100000}]]
        )
        split = self.changed(src.replace("400.0,700.0", "400.0,150.0"))[0][-2]
        self.assertEqual(
            split["routes"][1],
            [
                {"widthUm": 700000, "heightUm": 1900000},
                {"widthUm": 275000, "heightUm": 2100000},
            ],
        )
        self.assertEqual(statuses([split]), [FAIL])
        checks = []
        self.manifest["equipment"][PANEL]["stripConfirmed"] = True
        checks.append(self.changed(src)[0][0])

        def add(model, index=-1):
            checks.append(self.changed(model)[0][index])

        add(src.replace("1900.0", "1981.2"), -2)
        add(src.replace("1900.0", "1981.1999"), -2)
        add(src.replace("1900.0", "1981.199"), -2)
        add(src.replace("-1500.0", "1500.0"), -2)
        add(src.replace("90000", "89999"))
        add(src.replace("990.0", "991.0"))
        add(src.replace("1609.6", "1609.59").replace("1004.8", "1004.795"))
        add(src.replace("#85,#81", "#85,$"))
        a = self.manifest["electricalPassages"][PANEL]
        a["openPassage"]["profileErrorUm"] = 1
        add(src)
        a["openPassage"]["leaves"].pop("OpeningMilliDegrees.Left")
        add(src)
        a["largeAccess"]["right"] = a["largeAccess"]["left"]
        add(src, -2)
        self.assertEqual(
            statuses(checks),
            [
                MISSING,
                MET,
                REVIEW,
                FAIL,
                MISSING,
                REVIEW,
                MISSING,
                FAIL,
                MISSING,
                REVIEW,
                MISSING,
                MISSING,
            ],
        )

    def test_ifc_special_spaces(self):
        path = DATA / "special.ifc"
        src = path.read_text()
        self.manifest = json.loads(path.with_suffix(".json").read_text())
        facts, ev = extract(path, self.manifest)
        detail = ev["specialSpaces"][PANEL]
        self.assertEqual((detail["face"], detail["obstruction"]), ("-Y", DUCT))
        self.assertEqual([f["measured"] for f in facts[-3:]], [750000, 558800, 762000])
        report = review(path, self.manifest, findings_only=True)["findings"]
        self.assertEqual([r["status"] for r in report[-3:]], [FAIL, MET, MET])
        self.assertEqual(report[-3]["change"], "Increase by 12 mm")
        self.assertEqual(report[-1]["basis"], "US customary")
        cases = []

        def add(model, index):
            cases.append(self.changed(model)[0][index])

        add(src.replace("-1050.", "-1062."), -3)
        add(src.replace("-1050.", "-1061.9999"), -3)
        add(src.replace("558.8", "558.799"), -2)
        add(src.replace("762.0", "761.999"), -1)
        add(src.replace("4000.,1200.,-100.", "4000.,0.,0."), -2)
        add(src.replace("ElectricalAccessOpening", "ApplianceAccessOpening"), -1)
        self.manifest["equipment"][PANEL]["face"] = "-Y"
        add(src, -3)
        self.manifest["equipment"][PANEL]["face"] = None
        add(src, -3)
        self.assertEqual(
            statuses(cases), [MET, REVIEW, FAIL, FAIL, MISSING, MISSING, MET, MISSING]
        )

    def test_ifc_refrigerant(self):
        path = DATA / "refrigerant.ifc"
        src = path.read_text()
        self.manifest = json.loads(path.with_suffix(".json").read_text())
        for qualitative in (True, False):
            result = review(
                path,
                self.manifest,
                qualitative=qualitative,
                findings_only=not qualitative,
            )
            rows = result["findings"]
            self.assertEqual(
                [r["status"] for r in rows], [FAIL, MET, MET, FAIL, MET, MET]
            )
            self.assertNotRegex(json.dumps(result), r"PRIVATE|00000000000000000003")
            self.assertTrue(all(r["source"].endswith("shaft.pdf#page=2") for r in rows))
            if qualitative:
                self.assertNotRegex(
                    json.dumps(result), r"2187000|2200000|volumesUm3|crossings"
                )
            else:
                self.assertEqual(rows[2]["crossings"], {"definite": 2, "possible": 2})
                self.assertEqual(rows[2]["volumesUm3"][1]["value"], 6720000000000000000)
                self.assertEqual(rows[2]["chargeMg"]["error"], 1000)
        cases, expected = [], []

        def check(i, state, old="", new=""):
            self.assertIn(old, src)
            facts, _ = self.changed(src.replace(old, new) if old else src)
            cases.append(facts[i])
            expected.append(state)

        check(
            0,
            MET,
            "'RatingVerified',$,IFCBOOLEAN(.F.)",
            "'RatingVerified',$,IFCBOOLEAN(.T.)",
        )
        check(1, REVIEW, "-2000.,0.,8000.", "-2000.,0.,6200.")
        check(1, "inapplicable", "-2000.,0.,8000.", "-2000.,0.,5500.")
        check(1, MISSING, "-2000.,0.,8000.", "-2001.,0.,8000.")
        check(1, MISSING, "PRIVATE-REF-2", "OTHER")
        check(1, MISSING, ".FLOOR.", ".ROOF.")
        check(1, MISSING, "0.,0.,6000.", "0.,0.,3100.")
        check(2, FAIL, "IFCINTEGER(2187000)", "IFCINTEGER(2300000)")
        check(2, MISSING, "IFCINTEGER(2187000)", "IFCREAL(2187000.)")
        check(2, MISSING, "0.,0.,3200.", "4000.,0.,3200.")
        check(2, FAIL, "1200.,2000.", "2400.,2000.")
        check(5, MISSING, "(#502),$,#500", "(#502,#402),$,#500")
        check(5, FAIL, "'AllJoints',$,IFCBOOLEAN(.T.)", "'AllJoints',$,IFCBOOLEAN(.F.)")
        check(5, REVIEW, "'Elected',$,IFCBOOLEAN(.T.)", "'Elected',$,IFCBOOLEAN(.F.)")
        a = self.manifest["refrigerantReviews"]
        charge = a["300".zfill(22)]
        charge["limitSpace"] = "30".zfill(22)
        check(2, FAIL)
        charge["occupiedSpaceErrorsUm3"].pop("40".zfill(22))
        check(2, MISSING)
        charge["excludedSpaces"] = {"40".zfill(22): "PRIVATE-UNOCCUPIED"}
        check(2, MET)
        a["200".zfill(22)]["assemblies"].pop()
        check(1, MISSING)
        a["500".zfill(22)]["route"] = "water"
        check(4, MISSING)
        self.assertEqual(statuses(cases), expected)

    def test_ifc_residential_fan(self):
        path = DATA / "fans26.ifc"
        src = path.read_text()
        self.manifest = json.loads(path.with_suffix(".json").read_text())
        for qualitative in (True, False):
            rows = review(
                path,
                self.manifest,
                qualitative=qualitative,
                findings_only=not qualitative,
            )["findings"]
            self.assertEqual(
                (rows[0]["rule"], rows[0]["status"]), ("applianceDepth", MISSING)
            )
            rows = rows[1:]
            self.assertEqual(
                [r["status"] for r in rows],
                [
                    MET,
                    "inapplicable",
                    FAIL,
                    MET,
                    MET,
                    MET,
                    MET,
                    MET,
                    FAIL,
                    MET,
                    REVIEW,
                    FAIL,
                ],
            )
            self.assertNotRegex(json.dumps(rows), r"PRIVATE|00000000000000000001")
            if qualitative:
                self.assertNotRegex(json.dumps(rows), r"30001|100000|powerMilliW")
            else:
                self.assertEqual([r["meets"] for r in rows[0]["ratings"]], [0, 1])
        cases, expected = [], []

        def check(i, state, old="", new=""):
            self.assertIn(old, src)
            facts, _ = self.changed(src.replace(old, new) if old else src)
            cases.append(facts[i + 1])
            expected.append(state)

        check(0, FAIL, "IFCINTEGER(26000)", "IFCINTEGER(26001)")
        check(0, MISSING, "OregonFanPoint.2", "OregonFanPoint.1")
        check(2, MISSING, "IFCINTEGER(114000)", "IFCREAL(114000.)")
        check(6, REVIEW, "CSA C439", "different")
        check(
            4,
            MISSING,
            "'OutdoorTotal',$,IFCBOOLEAN(.T.)",
            "'OutdoorTotal',$,IFCBOOLEAN(.F.)",
        )
        self.manifest["residentialFanReviews"][str(100).zfill(22)]["ratings"].pop("2")
        check(0, MISSING)
        self.assertEqual(statuses(cases), expected)

    def test_ifc_climate(self):
        path = DATA / "controls26.ifc"
        src = path.read_text()
        self.manifest = json.loads(path.with_suffix(".json").read_text())
        outside = "inapplicable"
        for qualitative in (True, False):
            rows = review(
                path,
                self.manifest,
                qualitative=qualitative,
                findings_only=not qualitative,
            )["findings"]
            self.assertEqual(
                [r["status"] for r in rows],
                [MET] * 13
                + [FAIL] * 9
                + [
                    MET,
                    outside,
                    MET,
                    MET,
                    outside,
                    outside,
                    MET,
                    outside,
                    MET,
                    FAIL,
                    FAIL,
                ],
            )
            self.assertNotRegex(json.dumps(rows), r"PRIVATE|00000000000000000001")
            if qualitative:
                self.assertNotRegex(json.dumps(rows), r"13001|55000|30001|comparison")
            else:
                self.assertEqual(rows[2]["comparison"]["maximum"], 55000)
                self.assertEqual(rows[14]["comparison"]["minimum"], 29000)
        cases, expected = [], []

        def check(i, state, old="", new=""):
            self.assertIn(old, src)
            facts, _ = self.changed(src.replace(old, new) if old else src)
            cases.append(facts[i])
            expected.append(state)

        check(
            1,
            FAIL,
            "'ControlsAddition',$,IFCBOOLEAN(.T.)",
            "'ControlsAddition',$,IFCBOOLEAN(.F.)",
        )
        check(1, MISSING, "OregonControlReview", "Missing")
        check(0, MISSING, ".THERMOSTAT.", ".HUMIDISTAT.")
        check(
            31,
            MISSING,
            src,
            src.replace("IFCFAN(", "IFCCONTROLLER(").replace(
                ".TUBEAXIAL.", ".PROGRAMMABLE."
            ),
        )
        check(2, MISSING, "IFCINTEGER(55000)", "IFCREAL(55000.)")
        check(2, MISSING, "OregonControlScope", "Missing")
        check(
            4, FAIL, "'Sequential',$,IFCBOOLEAN(.T.)", "'Sequential',$,IFCBOOLEAN(.F.)"
        )
        a = self.manifest["climateReviews"][str(100).zfill(22)]
        a["controls"][str(120).zfill(22)]["errors"]["minMilli"] = 1
        check(2, REVIEW)
        a["members"].pop()
        check(0, MISSING)
        check(2, MISSING)
        self.assertEqual(statuses(cases), expected)

    def test_ifc_split(self):
        path = DATA / "split26.ifc"
        src = path.read_text()
        self.manifest = json.loads(path.with_suffix(".json").read_text())
        for qualitative in (True, False):
            rows = review(
                path,
                self.manifest,
                qualitative=qualitative,
                findings_only=not qualitative,
            )["findings"]
            self.assertEqual(
                [r["status"] for r in rows], [MET] * 3 + [FAIL] * 3 + [MET, FAIL]
            )
            self.assertIn("Too few", rows[7]["why"])
            self.assertNotRegex(json.dumps(rows), r"PRIVATE|00000000000000000001")
            self.assertTrue(rows[6]["source"].endswith("#page=1"))
            self.assertTrue(rows[1]["source"].endswith("#page=16"))
            if qualitative:
                self.assertNotRegex(
                    json.dumps(rows), r"139354560|requiredMeasures|issues"
                )
            else:
                self.assertEqual(rows[6]["requiredMeasures"], 3)
                self.assertEqual(rows[7]["requiredMeasures"], 4)
        cases, expected = [], []

        def check(i, state, old="", new=""):
            self.assertIn(old, src)
            facts, _ = self.changed(src.replace(old, new) if old else src)
            cases.append(facts[i])
            expected.append(state)

        check(0, MISSING, ".DXCOOLINGCOIL.", ".HYDRONICCOIL.")
        check(0, MISSING, "OregonSplitCapability", "Missing")
        check(0, FAIL, "'Heating',$,IFCBOOLEAN(.T.)", "'Heating',$,IFCBOOLEAN(.F.)")
        check(
            6,
            FAIL,
            "'ExteriorRoute',$,IFCBOOLEAN(.F.)",
            "'ExteriorRoute',$,IFCBOOLEAN(.T.)",
        )
        check(6, FAIL, "9144.,15240.", "9144.,15241.")
        check(7, MISSING, "6000.,0.,0.", "0.,0.,0.")
        a = self.manifest["splitReviews"]
        a[str(300).zfill(22)]["areaErrorMm2"] = 1
        check(6, REVIEW)
        a[str(100).zfill(22)]["coil"] = str(240).zfill(22)
        check(0, MISSING)
        self.assertEqual(statuses(cases), expected)

    def test_ifc_pipe_insulation(self):
        path = DATA / "pipe-r26.ifc"
        src = path.read_text()
        self.manifest = json.loads(path.with_suffix(".json").read_text())
        out = "inapplicable"
        for qualitative in (True, False):
            rows = review(
                path,
                self.manifest,
                qualitative=qualitative,
                findings_only=not qualitative,
            )["findings"]
            self.assertEqual(
                [r["status"] for r in rows],
                [MET] * 3
                + [FAIL] * 3
                + [out, MET]
                + [out] * 6
                + [FAIL, out, FAIL, FAIL, out, FAIL, out, out, MET, out, out, out],
            )
            self.assertNotRegex(json.dumps(rows), r"PRIVATE|00000000000000000001")
            if qualitative:
                self.assertNotRegex(json.dumps(rows), r"startUm|comparison|2999|3000")
            else:
                self.assertEqual(rows[19]["startUm"]["value"], 0)
                self.assertEqual(rows[3]["comparison"]["reading"]["value"], 2999)
        cases, expected = [], []

        def check(i, state, old="", new=""):
            self.assertIn(old, src)
            facts, _ = self.changed(src.replace(old, new) if old else src)
            cases.append(facts[i])
            expected.append(state)

        check(0, out, "IFCINTEGER(105001)", "IFCINTEGER(105000)")
        check(3, MISSING, "IFCINTEGER(2999)", "IFCINTEGER(-1)")
        check(11, FAIL, "2438.4,300.", "2438.399,300.")
        check(11, REVIEW, "2438.4,300.", "2438.3999,300.")
        check(
            11,
            MISSING,
            "#345=IFCCARTESIANPOINT((2438.4",
            "#345=IFCCARTESIANPOINT((2439.0",
        )
        check(
            11,
            MISSING,
            "#345=IFCCARTESIANPOINT((2438.4",
            "#345=IFCCARTESIANPOINT((2438.0",
        )
        a = self.manifest["pipeInsulationReviews"]
        a[str(300).zfill(22)]["startErrorUm"] = 1
        check(11, REVIEW)
        a[str(400).zfill(22)]["heaterEnd"] = "min"
        check(15, FAIL)
        a[str(100).zfill(22)]["inventoryConfirmed"] = False
        check(0, MISSING)
        self.assertEqual(statuses(cases), expected)

    def test_ifc_heat_measures(self):
        path = DATA / "heat-measures.ifc"
        src = path.read_text()
        outside = "inapplicable"
        for revised, suffix in [(False, ".2023.json"), (True, ".json")]:
            self.manifest = json.loads(path.with_suffix(suffix).read_text())
            expected = [
                MET,
                MET,
                FAIL,
                FAIL,
                FAIL if revised else MET,
                outside,
                MET,
                outside,
                FAIL,
                outside,
                MISSING if revised else MET,
                outside,
                MET,
                outside,
                FAIL,
                outside,
                MET,
                MET if revised else FAIL,
                FAIL,
                MET,
                FAIL,
            ]
            for qualitative in (True, False):
                rows = review(
                    path,
                    self.manifest,
                    qualitative=qualitative,
                    findings_only=not qualitative,
                )["findings"]
                self.assertEqual(
                    [r["status"] for r in rows if r["rule"] == "applianceDepth"],
                    [MISSING] * 9,
                )
                rows = [r for r in rows if r["rule"] != "applianceDepth"]
                self.assertEqual([r["status"] for r in rows], expected)
                self.assertNotRegex(json.dumps(rows), r"PRIVATE|00000000000000000001")
                self.assertTrue(rows[0]["source"].endswith("#page=3"))
                self.assertTrue(
                    rows[16]["source"].endswith("#page=3" if revised else "#page=146")
                )
                if qualitative:
                    self.assertNotRegex(
                        json.dumps(rows), r"15000|3450|3499|directOutdoor"
                    )
                else:
                    self.assertEqual(rows[6]["seer2"]["value"], 15000)
        cases, expected = [], []

        def check(i, state, old="", new=""):
            self.assertIn(old, src)
            facts, _ = self.changed(src.replace(old, new) if old else src)
            cases.append([f for f in facts if f["rule"] != "applianceDepth"][i])
            expected.append(state)

        check(0, MISSING, "PRIVATE-HEAT-100", "UNKNOWN")
        check(0, MISSING, "IFCINTEGER(950)", "IFCREAL(950.)")
        check(0, MISSING, "IFCLABEL('gasBoiler')", "IFCLABEL('gasFurnace')")
        check(16, MISSING, ".WATER.", ".STEAM.")
        reviews = self.manifest["heatMeasureReviews"]
        reviews[str(400).zfill(22)]["errors"]["seer2"] = 1
        check(6, REVIEW)
        reviews[str(400).zfill(22)]["errors"].clear()
        check(6, MISSING)
        self.assertEqual(statuses(cases), expected)

    def test_ifc_home_light(self):
        path = DATA / "home-light26.ifc"
        src = path.read_text()
        self.manifest = json.loads(path.with_suffix(".json").read_text())
        for qualitative in (True, False):
            rows = review(
                path,
                self.manifest,
                qualitative=qualitative,
                findings_only=not qualitative,
            )["findings"]
            self.assertEqual(
                [r["status"] for r in rows],
                [MET, FAIL] + [MET] * 3 + [FAIL] * 3 + [MET] * 4 + [FAIL],
            )
            self.assertNotRegex(json.dumps(rows), r"PRIVATE|00000000000000000001")
            self.assertTrue(rows[9]["source"].endswith("#page=17"))
            if qualitative:
                self.assertNotRegex(
                    json.dumps(rows), r"lampResults|elapsedSeconds|1201|65000"
                )
            else:
                self.assertEqual(rows[8]["lampResults"], [True])
                self.assertTrue(rows[11]["luminaireQualifies"])
        cases, expected = [], []

        def check(i, state, old="", new=""):
            self.assertIn(old, src)
            facts, _ = self.changed(src.replace(old, new) if old else src)
            cases.append(facts[i])
            expected.append(state)

        check(5, MET, "IFCLUMINOUSFLUXMEASURE(449.0)", "IFCLUMINOUSFLUXMEASURE(450.0)")
        check(5, MISSING, "IFCPOWERMEASURE(10.0)", "IFCREAL(10.0)")
        check(3, MISSING, ".DIMMERSWITCH.", ".TOGGLESWITCH.")
        check(6, MET, "IFCINTEGER(1201)", "IFCINTEGER(1200)")
        check(9, MISSING, "ControlsLuminaire", "Unrelated")
        a = self.manifest["homeLightReviews"]
        a[str(500).zfill(22)]["controls"][str(550).zfill(22)]["errorSeconds"] = 1
        check(9, REVIEW)
        a[str(300).zfill(22)]["lamps"].clear()
        check(2, MISSING)
        self.assertEqual(statuses(cases), expected)

    def test_ifc_ducts26(self):
        path = DATA / "ducts26.ifc"
        src = path.read_text()
        self.manifest = json.loads(path.with_suffix(".json").read_text())
        for qualitative in (True, False):
            rows = review(
                path,
                self.manifest,
                qualitative=qualitative,
                findings_only=not qualitative,
            )["findings"]
            self.assertEqual(len(rows), 48)
            self.assertEqual(
                [i for i, r in enumerate(rows) if r["status"] == FAIL],
                [0, 6, 13, 14, 15, 18, 19, 24, 30, 40, 42, 47],
            )
            self.assertTrue(all(r["status"] in (FAIL, MET) for r in rows))
            self.assertTrue(rows[14]["source"].endswith("#page=15"))
            self.assertTrue(rows[4]["source"].endswith("#page=14"))
            self.assertNotRegex(json.dumps(rows), r"PRIVATE|00000000000000000001")
            if qualitative:
                self.assertNotRegex(
                    json.dumps(rows),
                    r"139354560|9290304|3250|3001|comparison|milli-cfm",
                )
            else:
                self.assertEqual(rows[9]["leakage"]["servedMm2"]["value"], 9290304)
                self.assertEqual(rows[13]["comparison"]["minimum"], 3)
        cases, expected = [], []

        def check(i, state, old="", new=""):
            self.assertIn(old, src)
            facts, _ = self.changed(src.replace(old, new) if old else src)
            cases.append(facts[i])
            expected.append(state)

        check(9, FAIL, "3048.,3048.", "3048.,3047.")
        check(9, MISSING, "10000.,0.,0.", "0.,0.,0.")
        check(3, FAIL, "12192.,10668.", "12192.,10669.")
        check(9, MISSING, "OregonDuctTest", "Absent")
        check(3, MET, "OregonDuctTest", "Absent")
        check(7, MISSING, "IFCINTEGER(100)", "IFCREAL(100.)")
        a = self.manifest["ductReviews"][str(200).zfill(22)]
        a["servedSpaces"] *= 2
        check(9, MISSING)
        check(3, MET)
        a["servedSpaces"] = [str(720).zfill(22)]
        check(9, MISSING)
        a["errors"]["dwellingMm2"] = 1
        check(3, REVIEW)
        a["dwellingSpaces"] *= 2
        check(3, MISSING)
        self.assertEqual(statuses(cases), expected)

    def test_ifc_ducts(self):
        path = DATA / "ducts.ifc"
        src = path.read_text()
        self.manifest = json.loads(path.with_suffix(".json").read_text())
        for qualitative in (True, False):
            rows = review(
                path,
                self.manifest,
                qualitative=qualitative,
                findings_only=not qualitative,
            )["findings"]
            self.assertEqual(
                [r["status"] for r in rows],
                [
                    FAIL,
                    MET,
                    MET,
                    MET,
                    MET,
                    MET,
                    FAIL,
                    MET,
                    FAIL,
                    FAIL,
                    FAIL,
                    MET,
                    MET,
                    MET,
                    FAIL,
                    MET,
                    MET,
                    MET,
                    MET,
                    MET,
                    FAIL,
                    MET,
                    FAIL,
                ],
            )
            self.assertNotRegex(json.dumps(rows), r"PRIVATE|00000000000000000001")
            self.assertTrue(rows[3]["source"].endswith("23orsc-errata.pdf#page=3"))
            self.assertTrue(rows[14]["source"].endswith("#page=8"))
            self.assertTrue(rows[20]["source"].endswith("#page=7"))
            self.assertTrue(rows[17]["source"].endswith("#page=6"))
            if qualitative:
                self.assertNotRegex(json.dumps(rows), r"7900|3048000|27000|comparison")
            else:
                self.assertEqual(rows[0]["comparison"]["reading"]["value"], 7900)
                self.assertEqual(rows[1]["comparison"]["reading"]["value"], 3048000)
                self.assertEqual(rows[6]["comparison"]["reading"]["value"], 3052000)
        cases, expected = [], []

        def check(i, state, old="", new=""):
            self.assertIn(old, src)
            facts, _ = self.changed(src.replace(old, new) if old else src)
            cases.append(facts[i])
            expected.append(state)

        check(1, FAIL, "1548.,250.", "1548.001,250.")
        check(1, REVIEW, "1548.,250.", "1548.0001,250.")
        check(0, MET, "IFCINTEGER(7900)", "IFCINTEGER(8000)")
        check(6, MISSING, "6100.,2000.,100.", "6099.,2000.,100.")
        check(6, MISSING, "3048.,2000.,100.", "3048.,2001.,100.")
        centered = (
            src.replace("6100.,250.", "6096.,250.")
            .replace("3050.,2000.,0.", "3048.,2000.,0.")
            .replace("6100.,2000.,100.", "6096.,2000.,100.")
        )
        check(6, MET, src, centered)
        check(
            6,
            "inapplicable",
            "'MarkersApproved',$,IFCBOOLEAN(.F.)",
            "'MarkersApproved',$,IFCBOOLEAN(.T.)",
        )
        check(2, MISSING, "PRIVATE-DUCT-2", "WRONG")
        check(2, MISSING, "IFCLABEL('attic')", "IFCLABEL('vented')")
        check(2, "inapplicable", "IFCLABEL('supply')", "IFCLABEL('exhaust')")
        check(20, MISSING, "IFCINTEGER(26900)", "IFCREAL(26900.)")
        groups = self.manifest["ductReviews"]
        groups["100".zfill(22)]["segments"].pop()
        check(1, MISSING)
        groups["200".zfill(22)]["markers"].pop()
        check(6, MISSING)
        groups["300".zfill(22)]["newBuilding"] = False
        check(8, REVIEW)
        groups["300".zfill(22)].pop("newBuilding")
        check(8, MISSING)
        groups["400".zfill(22)]["basis"] = "SI"
        check(15, FAIL)
        groups["400".zfill(22)]["errors"]["seamUm"] = 200
        check(15, REVIEW)
        self.assertEqual(statuses(cases), expected)

    def test_ifc_lift_power(self):
        path = DATA / "lift-power.ifc"
        self.manifest = json.loads(path.with_suffix(".json").read_text())
        src = path.read_text()
        result = review(path, self.manifest, findings_only=True)
        self.assertNotIn("PRIVATE", json.dumps(result))
        self.assertEqual([row["status"] for row in result["findings"]], [MET] * 5)
        cases = []

        def check(old, new, index, state):
            self.assertIn(old, src)
            fs, _ = self.changed(src.replace(old, new))
            cases.append((fs[index], state))

        check(".POWEROUTLET.", ".DATAOUTLET.", 4, MISSING)
        check("IFCINTEGER(125)", "IFCINTEGER(120)", 4, "inapplicable")
        check("IFCINTEGER(125)", "IFCLABEL('125')", 4, MISSING)
        check("'ClassA',$,IFCBOOLEAN(.T.)", "'ClassA',$,IFCBOOLEAN(.F.)", 4, FAIL)
        check(
            "'FireAlarmConfirmed',$,IFCBOOLEAN(.T.)",
            "'FireAlarmConfirmed',$,IFCBOOLEAN(.F.)",
            1,
            REVIEW,
        )
        check(
            "'ManualRestoreOnly',$,IFCBOOLEAN(.T.)",
            "'ManualRestoreOnly',$,IFCBOOLEAN(.F.)",
            3,
            FAIL,
        )
        check("PRIVATE-20", "UNVERIFIED", 2, MISSING)
        self.assertEqual(statuses([f for f, _ in cases]), [s for _, s in cases])

    def test_ifc_lift_disconnect(self):
        path = DATA / "lift-disconnect.ifc"
        self.manifest = json.loads(path.with_suffix(".json").read_text())
        src = path.read_text()
        rows = review(path, self.manifest, findings_only=True)["findings"]
        self.assertNotIn("PRIVATE", json.dumps(rows))
        self.assertEqual(
            rows[0]["comparison"]["reading"], {"value": 350000, "error": 1000}
        )
        self.assertEqual(
            rows[10]["comparison"]["reading"], {"value": 1552417, "error": 1001}
        )
        door, ctrl = [
            self.manifest["liftDisconnects"][str(i).zfill(22)] for i in (20, 30)
        ]
        cases = []

        def check(text, index, state):
            facts, _ = self.changed(text)
            cases.append((facts[index], state))

        check(src, 0, MET)
        check(src.replace("950.,150.", "1209.6,150."), 0, REVIEW)
        check(src.replace("950.,150.", "1211.,150."), 0, FAIL)
        check(src.replace(".SINGLE_SWING_LEFT.", ".DOUBLE_SWING_LEFT."), 0, MISSING)
        door["latchSide"] = "-X"
        check(src, 0, MISSING)
        door["latchSide"] = "+X"
        door["doorGapUm"] = {"value": 1, "error": 0}
        check(src, 0, MISSING)
        check(src, 10, MET)
        distant = src.replace("1050.,4050.", "2400.,4050.")
        check(distant, 10, REVIEW)
        ctrl["measurementBasis"] = "plan"
        check(src, 10, MISSING)
        ctrl["measurementBasis"] = "3d"
        ctrl["controllerSpan"] = "nearest"
        check(src, 10, REVIEW)
        check(distant, 10, FAIL)
        check(src.replace("1050.,4050.", "0.,4050."), 10, MISSING)
        ctrl["controllerConfirmed"] = False
        check(src, 10, MISSING)
        self.assertEqual(statuses([f for f, _ in cases]), [state for _, state in cases])

    def test_ifc_fixture_setting(self):
        path = DATA / "fixture-setting.ifc"
        self.manifest = json.loads(path.with_suffix(".json").read_text())
        src = path.read_text()
        record = self.manifest["fixtureSettings"][PANEL]
        rows = review(path, self.manifest, findings_only=True)["findings"]
        self.assertNotIn("PRIVATE", json.dumps(rows))
        self.assertEqual(
            [r["comparison"]["reading"]["value"] for r in rows],
            [385000, 700000, 800000] * 2,
        )
        cases = []

        def check(text, expected):
            facts, _ = self.changed(text)
            self.assertEqual(len(facts), 6)
            cases.extend(zip(facts[:3], expected))

        check(src, [MET] * 3)
        check(src.replace("400.,1150.", "400.,1030."), [MET, FAIL, MET])
        check(src.replace("800.,0.,0.", "740.,0.,0."), [MET, MET, FAIL])
        check(src.replace("-500.,350.", "-481.,350."), [REVIEW, MET, MET])
        check(src.replace(".TOILETPAN.", ".BIDET."), [MISSING] * 3)
        check(src.replace("400.,1150.", "400.,450."), [MET, FAIL, MET])
        record["verticalLimitsConfirmed"] = False
        check(src, [MISSING] * 3)
        record["verticalLimitsConfirmed"] = True
        roles = record["objects"]
        roles[str(24).zfill(22)] = "wall"
        check(src, [MISSING] * 3)
        roles[str(24).zfill(22)] = "partition"
        roles[str(11).zfill(22)] = "obstruction"
        check(src, [MISSING] * 3)
        roles[str(11).zfill(22)] = "waterCloset"
        # Reuse a proxy as a cabinet beside and above the front edge.
        roles[str(41).zfill(22)] = "obstruction"
        for position, expected in [
            ("270.,600.,100.", [MISSING] * 3),
            ("0.,600.,760.", [MET, FAIL, MET]),
            ("290.,175.,850.", [FAIL, MET, MET]),
            ("0.,600.,2200.", [MET] * 3),
        ]:
            check(src.replace("470.,175.,450.", position), expected)
        roles[str(41).zfill(22)] = "paperDispenser"
        check(src.replace("470.,175.,450.", "0.,600.,760."), [MISSING] * 3)
        check(src.replace("PaperDispenser", "Cabinet"), [MISSING] * 3)
        record["exclusionsConfirmed"] = False
        check(src, [MISSING] * 3)
        record["exclusionsConfirmed"] = True
        record["dwelling"] = True
        check(src.replace("400.,1150.", "400.,1030."), [MET] * 3)
        record["objects"].pop(str(40).zfill(22))
        check(src, [MISSING] * 3)
        self.assertEqual(statuses([f for f, _ in cases]), [v for _, v in cases])

    def test_ifc_showers(self):
        path = DATA / "showers.ifc"
        self.manifest = json.loads(path.with_suffix(".json").read_text())
        src = path.read_text()
        for qualitative in (True, False):
            result = review(
                path,
                self.manifest,
                qualitative=qualitative,
                findings_only=not qualitative,
            )
            rows = result["findings"]
            self.assertEqual(
                [r["status"] for r in rows],
                [FAIL, MET, FAIL, MET, MET, REVIEW, FAIL, "inapplicable", MET, MET],
            )
            self.assertNotIn("PRIVATE", json.dumps(result))
            self.assertIn("pressure", rows[0]["nextStep"])
            self.assertTrue(rows[6]["source"].endswith("#page=28"))
            if qualitative:
                self.assertNotRegex(
                    json.dumps(result),
                    r"comparison|1850|1800|559000|899|00000000000000000000",
                )
            else:
                self.assertEqual(rows[0]["comparison"]["maximum"], 1800)
                self.assertEqual(
                    rows[3]["comparison"]["reading"], {"value": 75000, "error": 100}
                )
                self.assertEqual(rows[6]["comparison"]["reading"]["value"], 899)
        cases, expected = [], []

        def check(i, state, old=None, new=None):
            if old:
                self.assertIn(old, src)
            facts, _ = self.changed(src.replace(old, new) if old else src)
            cases.append(facts[i])
            expected.append(state)

        check(0, REVIEW, "IFCINTEGER(80)", "IFCINTEGER(70)")
        check(0, MISSING, "PRIVATE-RATING", "UNRELATED")
        check(0, MET, "IFCINTEGER(1850)", "IFCINTEGER(1800)")
        check(1, FAIL, "'Asse1062',$,IFCBOOLEAN(.T.)", "'Asse1062',$,IFCBOOLEAN(.F.)")
        check(
            3,
            "inapplicable",
            "'HasCurb',$,IFCBOOLEAN(.T.)",
            "'HasCurb',$,IFCBOOLEAN(.F.)",
        )
        check(4, FAIL, "559.,", "558.9,")
        check(4, MISSING, "'Opening'", "'Unverified'")
        check(5, MET, "51.,", "51.1,")
        check(6, MET, "IFCINTEGER(899)", "IFCINTEGER(900)")
        check(7, MISSING, "'HasCurb',$,IFCBOOLEAN(.T.)", "'HasCurb',$,IFCBOOLEAN(.F.)")
        check(8, MISSING, "PRIVATE-TEST", "UNRELATED")
        check(
            9, FAIL, "'Watertight',$,IFCBOOLEAN(.T.)", "'Watertight',$,IFCBOOLEAN(.F.)"
        )
        with self.assertRaises(ValueError):
            self.changed(src.replace(".SHOWER.", ".BATH."))
        a = self.manifest["showerReviews"]
        a[str(15).zfill(22)]["basis"] = "SI"
        check(0, MISSING)
        a[str(16).zfill(22)]["errors"].pop("WaterDepthUm")
        check(5, MISSING)
        check(6, FAIL)
        check(4, MET)
        a[str(16).zfill(22)]["errors"].pop("DurationSeconds")
        check(6, MISSING)
        check(2, FAIL)
        self.assertEqual(statuses(cases), expected)

    def test_ifc_energy_forms(self):
        path = DATA / "energy-forms.ifc"
        src = path.read_text()
        self.manifest = json.loads(path.with_suffix(".json").read_text())
        outside = "inapplicable"
        for qualitative in (True, False):
            result = review(
                path,
                self.manifest,
                qualitative=qualitative,
                findings_only=not qualitative,
            )
            rows = result["findings"]
            self.assertEqual(
                [r["status"] for r in rows],
                [
                    MET,
                    MET,
                    REVIEW,
                    FAIL,
                    outside,
                    MET,
                    MET,
                    FAIL,
                    MET,
                    FAIL,
                    FAIL,
                    MET,
                    outside,
                ],
            )
            self.assertIn("owner", rows[3]["why"])
            self.assertNotIn("PRIVATE", json.dumps(result))
            self.assertNotIn(PANEL, json.dumps(result))
            if qualitative:
                self.assertNotRegex(
                    json.dumps(result),
                    r"envelopeUm2|MilliCredits|400000|41750|50750|flowsMilliCfm|H01|owner submission",
                )
            else:
                self.assertEqual(rows[3]["envelopeUm2"][0]["value"], 10000 * 304800**2)
                self.assertEqual(rows[6]["expectedBaseMilliCredits"], 41750)
                self.assertEqual(rows[7]["additionalMilliCredits"], 7000)
                self.assertEqual(rows[8]["enteredSumMilliCredits"], 50750)
                self.assertEqual(rows[9]["shortfallMilliCredits"], 250)
                self.assertEqual(rows[9]["earnedFloorMilliCredits"], 48500)
                self.assertEqual(rows[9]["requiredCeilingMilliCredits"], 48750)
        cases, expected = [], []

        def check(index, state, old=None, new=None):
            if old:
                self.assertIn(old, src)
            qs, _ = self.changed(src.replace(old, new) if old else src)
            cases.append(qs[index])
            expected.append(state)

        check(0, MET, "IFCLABEL('measured')", "IFCLABEL('barrier')")
        check(4, FAIL, "IFCLABEL('measured')", "IFCLABEL('barrier')")
        check(2, REVIEW, "IFCINTEGER(75)", "IFCINTEGER(50)")
        check(
            3,
            MET,
            "'SubmittedOwner',$,IFCBOOLEAN(.F.)",
            "'SubmittedOwner',$,IFCBOOLEAN(.T.)",
        )
        check(2, MISSING, "92.90304000", "300.0")
        check(2, MISSING, "'Test.FlowMilliCfm'", "'Test.WrongUnit'")
        check(2, REVIEW, "IFCINTEGER(4000000)", "IFCINTEGER(3000000)")
        check(6, MISSING, "696.77280000", "696.0")
        check(7, MET, "IFCINTEGER(9000)", "IFCINTEGER(7000)")
        check(8, FAIL, "IFCINTEGER(9000)", "IFCINTEGER(7000)")
        check(9, MET, "IFCINTEGER(44000)", "IFCINTEGER(45000)")
        check(9, MISSING, "'Current.H01'", "'Current.H02'")
        check(
            10,
            MET,
            "'LocationsVerified',$,IFCBOOLEAN(.F.)",
            "'LocationsVerified',$,IFCBOOLEAN(.T.)",
        )
        groups = self.manifest["energyFormReviews"]
        for code, state in [("E01", MET), ("R01", REVIEW)]:
            for part in groups["credits"][PANEL]["portions"].values():
                part["current"] = [code]
            revised = src.replace("Current.H01", "Current." + code).replace(
                "IFCINTEGER(44000)", "IFCINTEGER(45000)"
            )
            fs, _ = self.changed(revised)
            row = query({"action": "buildingReport", "facts": [fs[9]]})["findings"][0]
            self.assertEqual(row["status"], state)
            if code == "R01":
                self.assertNotIn("uncappedEarnedFloorMilliCredits", row)
                fs, _ = self.changed(src.replace("Current.H01", "Current.R01"))
                row = query({"action": "buildingReport", "facts": [fs[9]]})["findings"][
                    0
                ]
                self.assertEqual(row["status"], FAIL)
                self.assertEqual(row["uncappedEarnedFloorMilliCredits"], 48500)
                self.assertEqual(row["r01CountedFloorMilliCredits"], 25050)
        for part in groups["credits"][PANEL]["portions"].values():
            part["current"] = ["H01"]
        revised = src.replace("IFCLABEL('measured')", "IFCLABEL('barrier')").replace(
            "929.03040000", "900.0"
        )
        for flag, state in [(".T.", FAIL), (".F.", outside), (None, REVIEW)]:
            change = revised
            if flag:
                change = change.replace("#40));", "#40,#100));").replace(
                    "#41=IFCPROPERTYSET",
                    f"#100=IFCPROPERTYSINGLEVALUE('NewBuilding',$,IFCBOOLEAN({flag}),$);\n#41=IFCPROPERTYSET",
                )
            fs, _ = self.changed(change)
            cases.append(fs[0])
            expected.append(state)
        groups["air"][PANEL]["areaErrorsUm2"].pop("Separating")
        check(2, MISSING)
        check(5, MET)
        groups["credits"][PANEL]["portions"].pop(str(16).zfill(22))
        check(9, MISSING)
        check(8, MET)
        self.assertEqual(statuses(cases), expected)

    def test_ifc_energy_project(self):
        path = DATA / "energy-project.ifc"
        src = path.read_text()
        self.manifest = json.loads(path.with_suffix(".json").read_text())
        unit = 304800**2
        for qualitative in (True, False):
            result = review(
                path,
                self.manifest,
                qualitative=qualitative,
                findings_only=not qualitative,
            )
            rows = result["findings"]
            self.assertEqual(
                [r["status"] for r in rows],
                [MET, FAIL, MET, MET, FAIL, MET, MET, MET, MET, FAIL, MET, FAIL, MET],
            )
            self.assertNotIn("PRIVATE", json.dumps(result))
            self.assertNotIn(PANEL, json.dumps(result))
            self.assertIn("deduction", rows[11]["why"])
            self.assertIn("training.pdf", rows[12]["source"])
            if qualitative:
                self.assertNotRegex(
                    json.dumps(result),
                    r"projectUm2|MilliCredits|25000|25500|300000|43000|ratingMilliW|leakageIssue",
                )
            else:
                self.assertEqual(rows[8]["conditionedUm2"]["value"], 15000 * unit)
                self.assertEqual(rows[10]["minimumLowerMilliW"], 2500000)
                self.assertEqual(rows[11]["projectUm2"]["value"], 25000 * unit)
                self.assertEqual(rows[11]["topUpperUm2"], 13000 * unit)
                self.assertEqual(rows[11]["supportedMilliCredits"], 25200)
                self.assertEqual(rows[11]["ratingMilliW"]["value"], 11000000)
                self.assertEqual(rows[12]["capMilliCredits"], 25800)
        cases, expected = [], []

        def check(index, state, old=None, new=None):
            if old:
                self.assertIn(old, src)
            qs, _ = self.changed(src.replace(old, new) if old else src)
            cases.append(qs[index])
            expected.append(state)

        check(7, FAIL, "IFCLABEL('unconditioned')", "IFCLABEL('semiheated')")
        check(
            7, REVIEW, "'Automatic',$,IFCBOOLEAN(.T.)", "'Automatic',$,IFCBOOLEAN(.F.)"
        )
        check(7, REVIEW, "4000.,0.,0.", "5000.,0.,0.")
        check(7, MISSING, "'PRIVATE-SPOT'", "'PRIVATE-OTHER'")
        check(8, FAIL, "IFCINTEGER(300000)", "IFCINTEGER(300001)")
        check(8, MISSING, "185.80608000", "800.0")
        check(8, MET, "185.80608000", "0.0")
        check(9, FAIL, "'GrossFloorArea'", "'OtherArea'")
        check(11, MET, "IFCINTEGER(25500)", "IFCINTEGER(25200)")
        check(11, MISSING, ".SOLARPANEL.", ".SOLARCOLLECTOR.")
        check(11, MISSING, "IFCPOWERMEASURE(6.0),#20", "IFCPOWERMEASURE(6.0),#18")
        check(11, REVIEW, "IFCPOWERMEASURE(6.0),#20", "IFCPOWERMEASURE(6.05357142),#20")
        check(11, MISSING, "'GrossFloorArea'", "'OtherArea'")
        check(12, MET, "'GrossFloorArea'", "'OtherArea'")
        groups = self.manifest["energyProjectReviews"]
        groups["leakage"][PANEL]["stories"].pop()
        check(8, MISSING)
        groups["renewable"][PANEL]["panels"].pop(str(21).zfill(22))
        check(10, MISSING)
        check(11, MISSING)
        self.assertEqual(statuses(cases), expected)
        notices = query({"action": "buildingNotice", "facts": [cases[4]]})
        self.assertIn("seal leakage", notices["findings"][0]["nextStep"])
        self.assertNotIn("300001", json.dumps(notices))

    def test_ifc_lighting(self):
        path = DATA / "energy-lighting.ifc"
        src = path.read_text()
        self.manifest = json.loads(path.with_suffix(".json").read_text())
        for qualitative in (True, False):
            result = review(
                path,
                self.manifest,
                qualitative=qualitative,
                findings_only=not qualitative,
            )
            rows = result["findings"]
            self.assertEqual(
                [r["status"] for r in rows],
                [FAIL, "inapplicable", MET, MET, MET, FAIL, FAIL, FAIL],
            )
            self.assertNotIn("PRIVATE", json.dumps(result))
            self.assertNotIn(DUCT, json.dumps(result))
            self.assertIn("efficacy", rows[6]["why"])
            if qualitative:
                self.assertNotRegex(
                    json.dumps(result),
                    r"proposedMilliW|failedFixtures|floorUm2|40000|39000|499000|lampCount",
                )
            else:
                self.assertEqual(rows[0]["proposedMilliW"]["value"], 40000)
                self.assertEqual(rows[0]["maximumUpperMilliW"], 39000)
                self.assertEqual(rows[6]["failedFixtures"], [4])
                self.assertEqual(rows[7]["floorUm2"]["value"], 200 * 10**12)
        cases, expected = [], []

        def check(index, status, old=None, new=None):
            if old:
                self.assertIn(old, src)
            qs, _ = self.changed(src.replace(old, new) if old else src)
            cases.append(qs[index])
            expected.append(status)

        check(0, MET, "IFCPOWERMEASURE(39.0)", "IFCPOWERMEASURE(40.0)")
        check(0, MISSING, ".POWERUNIT.,$,.WATT.", ".POWERUNIT.,$,.LUMEN.")
        check(0, REVIEW, "IFCPOWERMEASURE(39.0)", "IFCPOWERMEASURE(39.9999)")
        check(
            3,
            REVIEW,
            "'UsesBaseSite',$,IFCBOOLEAN(.F.)",
            "'UsesBaseSite',$,IFCBOOLEAN(.T.)",
        )
        check(5, MET, "'PRIVATE-clock'", "'PRIVATE-dim,PRIVATE-clock'")
        check(6, MET, "IFCLUMINOUSFLUXMEASURE(499.0)", "IFCLUMINOUSFLUXMEASURE(500.0)")
        check(6, MISSING, "'LampCount',$,IFCINTEGER(1)", "'LampCount',$,IFCINTEGER(0)")
        check(7, MET, "'Included',$,IFCBOOLEAN(.T.)", "'Included',$,IFCBOOLEAN(.F.)")
        check(7, MISSING, "'Body','SweptSolid'", "'Body','Brep'")
        check(6, MISSING, "(#60,#61,#62,#63),#30", "(#60,#61,#62),#30")
        surveys = self.manifest["lightingReviews"]
        surveys["interior"][DUCT]["members"].pop()
        check(0, MISSING)
        surveys["efficacy"][DUCT]["fixtures"][str(62).zfill(22)]["lamps"].clear()
        check(6, MISSING)
        next(iter(surveys["exterior"].values()))["fixtures"][str(64).zfill(22)][
            "devices"
        ].clear()
        check(5, MISSING)
        self.assertEqual(statuses(cases), expected)

    def test_ifc_system_energy(self):
        path = DATA / "energy-systems.ifc"
        src = path.read_text()
        self.manifest = json.loads(path.with_suffix(".json").read_text())
        surveys = self.manifest["energySystemReviews"]
        facts, trace = self.changed(src)
        self.assertEqual(
            len(trace["energySystemReviews"]["power"][str(110).zfill(22)]["sections"]),
            3,
        )
        self.assertEqual(
            facts[8]["energySystemReview"]["rooms"][1]["areaUm2"]["value"], 200 * 10**12
        )
        for qualitative in (True, False):
            result = review(
                path,
                self.manifest,
                qualitative=qualitative,
                findings_only=not qualitative,
            )
            rows = result["findings"]
            self.assertEqual(
                [r["status"] for r in rows],
                [MET, MET, FAIL, MET, FAIL, MET, MET, MET, MET, FAIL, FAIL],
            )
            self.assertNotIn("PRIVATE", json.dumps(result))
            self.assertNotIn(HVAC, json.dumps(result))
            self.assertIn("credit margin", rows[4]["why"])
            self.assertIn("identified a deficiency", rows[10]["why"])
            if qualitative:
                self.assertNotRegex(
                    json.dumps(result),
                    r"itLoadW|100001|40001|densityBasis|90\.4|shortfall|requiredCredits",
                )
            else:
                self.assertEqual(rows[4]["shortfall"], 3)
                self.assertEqual(rows[6]["requiredCredits"], 45)
                self.assertEqual(rows[7]["requiredCredits"], 45)
                self.assertEqual(rows[8]["expectedPath"], "90.4")
                self.assertEqual(rows[8]["itLoadW"]["value"], 100001)
        cases, expected = [], []

        def check(i, status, old=None, new=None):
            if old:
                self.assertIn(old, src)
            qs, _ = self.changed(src.replace(old, new) if old else src)
            cases.append(qs[i])
            expected.append(status)
            return qs[i]["energySystemReview"]

        check(0, FAIL, "'Approved',$,IFCBOOLEAN(.T.)", "'Approved',$,IFCBOOLEAN(.F.)")
        check(
            1,
            FAIL,
            "'UsesComputerPath',$,IFCBOOLEAN(.F.)",
            "'UsesComputerPath',$,IFCBOOLEAN(.T.)",
        )
        check(2, MISSING, "PRIVATE-BASIS", "OTHER")
        check(4, MET, "IFCINTEGER(5)", "IFCINTEGER(8)")
        check(5, "inapplicable", "IFCINTEGER(5)", "IFCINTEGER(8)")
        check(5, FAIL, "'Automatic',$,IFCBOOLEAN(.T.)", "'Automatic',$,IFCBOOLEAN(.F.)")
        check(5, MISSING, "(#70),#60", "(#70),#80")
        check(6, FAIL, "IFCINTEGER(5)", "IFCINTEGER(4)")
        check(7, MISSING, "Credit.B", "Credit.A")
        check(8, MISSING, "#100,(#30,#40)", "#100,(#30)")
        check(
            8, MISSING, "'PrimaryIT',$,IFCBOOLEAN(.T.)", "'PrimaryIT',$,IFCBOOLEAN(.F.)"
        )
        check(
            8, MISSING, "#47=IFCCARTESIANPOINT((12000.", "#47=IFCCARTESIANPOINT((9000."
        )
        check(8, MISSING, "'SI'", "'US'")
        check(8, REVIEW, "IFCINTEGER(40001)", "IFCINTEGER(40000)")
        check(9, "inapplicable", "IFCINTEGER(40001)", "IFCINTEGER(40000)")
        check(10, MET, "'Verified',$,IFCBOOLEAN(.F.)", "'Verified',$,IFCBOOLEAN(.T.)")
        raw = src.replace(
            "'Dwelling',$,IFCBOOLEAN(.F.)", "'Dwelling',$,IFCBOOLEAN(.T.)"
        ).replace("'Approved',$,IFCBOOLEAN(.T.)", "'Approved',$,IFCBOOLEAN(.F.)")
        self.assertEqual(check(0, MET, src, raw)["stories"], 3)
        surveys["door"][HVAC]["stories"].pop()
        check(0, MISSING, src, raw)
        surveys["power"][str(110).zfill(22)]["sections"].pop()
        check(9, MET, "#110,(#30,#40,#50)", "#110,(#30,#40)")
        surveys["hvac"][str(100).zfill(22)]["rooms"][DUCT]["loadErrorW"] = 1
        check(8, REVIEW)
        surveys["outlet"][str(60).zfill(22)]["creditScheduleConfirmed"] = False
        check(4, MISSING)
        check(
            4,
            MET,
            "'ControlHazard',$,IFCBOOLEAN(.F.)",
            "'ControlHazard',$,IFCBOOLEAN(.T.)",
        )
        self.assertEqual(statuses(cases), expected)

    def test_ifc_hvac_energy(self):
        path = DATA / "energy-hvac.ifc"
        src = path.read_text()
        self.manifest = json.loads(path.with_suffix(".json").read_text())
        surveys = self.manifest["energyHVACReviews"]
        facts, detail = self.changed(src)
        self.assertEqual(len(detail["energyHVACReviews"]["zone"][DUCT]["outlets"]), 2)
        self.assertEqual(
            facts[7]["energyHVACReview"]["heatedUm2"]["value"], 60000000000000
        )
        for qualitative in (True, False):
            result = review(
                path,
                self.manifest,
                qualitative=qualitative,
                findings_only=not qualitative,
            )
            rows = result["findings"]
            self.assertEqual(
                [r["status"] for r in rows],
                [MISSING, MET, FAIL, FAIL, FAIL, MET, "inapplicable", MET, MET],
            )
            self.assertNotIn("PRIVATE", json.dumps(result))
            self.assertNotIn(HVAC, json.dumps(result))
            if not qualitative:
                self.assertEqual(rows[7]["maximumUpperUm2"], 60000000000000)
                self.assertEqual(rows[1]["maximumUpperHeat"], 6000)
                self.assertEqual(rows[4]["supplyMlps"][1]["value"], 15)
            else:
                self.assertNotRegex(
                    json.dumps(result), r"6000|240999|60001|maximumUpper"
                )
        cases, expected = [], []

        def check(idx, state, old=None, new=None):
            if old:
                self.assertIn(old, src)
            qs, _ = self.changed(src.replace(old, new) if old else src)
            cases.append(qs[idx])
            expected.append(state)

        check(1, FAIL, "IFCINTEGER(6000)", "IFCINTEGER(6001)")
        check(1, MISSING, "SupplementalW", "SupplementalBtuH")
        check(1, MISSING, "IFCINTEGER(6000)", "IFCREAL(6000.)")
        check(1, MISSING, "PRIVATE-HEAT", "UNVERIFIED")
        check(2, "inapplicable", "IFCINTEGER(6001)", "IFCINTEGER(6000)")
        check(3, MET, "6.8.1-1", "6.8.1-2")
        check(4, MISSING, "(#40,#50),$,#130", "(#40),$,#130")
        check(4, MISSING, "#130,(#30)", "#130,(#30,#70)")
        check(4, REVIEW, "IFCINTEGER(15)", "IFCINTEGER(0)")
        surveys["zone"][DUCT]["outletErrorsMlps"][str(50).zfill(22)] = 0
        check(4, MET, "IFCINTEGER(15)", "IFCINTEGER(0)")
        check(
            4,
            MISSING,
            "#242=IFCPROPERTYSINGLEVALUE('RecordRef',$,IFCIDENTIFIER('PRIVATE-ZONE')",
            "#242=IFCPROPERTYSINGLEVALUE('RecordRef',$,IFCIDENTIFIER('WRONG')",
        )
        check(5, "inapplicable", "IFCINTEGER(60001)", "IFCINTEGER(60000)")
        check(
            5,
            FAIL,
            "'OutdoorRecovery',$,IFCBOOLEAN(.T.)",
            "'OutdoorRecovery',$,IFCBOOLEAN(.F.)",
        )
        check(5, MISSING, "#140,(#60)", "#140,(#60,#70)")
        surveys["dwelling"][str(60).zfill(22)]["air"]["sections"].append(
            str(70).zfill(22)
        )
        check(5, "inapplicable", "#140,(#60)", "#140,(#60,#70)")
        check(6, MISSING, "#140,(#60)", "#140,(#60,#70)")
        check(7, FAIL, "4000.,0.,0.", "4001.,0.,0.")
        check(7, MISSING, "4000.,0.,0.", "7000.,0.,0.")
        check(7, MISSING, "(#100,#110)", "(#100)")
        check(7, MET, "4000.,0.,0.", "0.,0.,0.")
        check(8, FAIL, "'Automatic',$,IFCBOOLEAN(.T.)", "'Automatic',$,IFCBOOLEAN(.F.)")
        check(8, REVIEW, "6.4.3.3.1(b)", "unknown")
        self.assertEqual(statuses(cases), expected)

    def test_ifc_garage_energy(self):
        path = DATA / "garage.ifc"
        src = path.read_text()
        self.manifest = json.loads(path.with_suffix(".json").read_text())
        entry = self.manifest["garageReviews"][PANEL]
        facts, trace = self.changed(src)
        record = facts[0]["garageReview"]
        self.assertEqual(record["fans"][0]["design"]["value"], 2000000)
        self.assertEqual(record["designFlow"]["value"], 5000000)
        self.assertEqual(len(trace["garageReviews"][PANEL]["links"]), 2)
        for qualitative in (True, False):
            rows = review(
                path,
                self.manifest,
                findings_only=not qualitative,
                qualitative=qualitative,
            )["findings"]
            self.assertEqual([r["status"] for r in rows], [MET, FAIL, MET, FAIL, MET])
            self.assertEqual({r["citation"] for r in rows}, {"E301.3(a)"})
            self.assertIn("automatically respond", rows[1]["why"])
            self.assertNotIn("PRIVATE", json.dumps(rows))
            self.assertNotIn(PANEL, json.dumps(rows))
            if qualitative:
                self.assertNotIn("1050001", json.dumps(rows))
                self.assertNotIn("maximumUpper", json.dumps(rows))
                self.assertNotIn("half design", json.dumps(rows))
            else:
                self.assertEqual(rows[2]["maximumUpperFlowMlps"], 1000000)
                self.assertEqual(rows[3]["maximumUpperPowerMilliW"], 1050000)
                self.assertEqual(rows[3]["powerMilliW"]["halfFlow"]["value"], 1050001)
        cases, expected = [], []

        def check(idx, state, old=None, new=None):
            if old:
                self.assertIn(old, src)
            changed, _ = self.changed(src.replace(old, new) if old else src)
            cases.append(changed[idx])
            expected.append(state)
            return changed[idx]["garageReview"]

        check(0, "inapplicable", "IFCINTEGER(2500)", "IFCINTEGER(2000)")
        check(0, MISSING, "PRIVATE-FAN-20", "WRONG")
        check(0, MISSING, "IFCINTEGER(3000)", "IFCREAL(3000.)")
        check(0, MISSING, "(#20,#30),$,#100", "(#20),$,#100")
        check(0, MISSING, "#100,(#10)", "#100,(#10,#11)")
        check(1, MISSING, "(#40,#60),#20", "(#40),#20")
        check(1, MISSING, ".COSENSOR.", ".FIRESENSOR.")
        check(2, FAIL, "(1.0),#19", "(1.000001),#19")
        actual = check(2, REVIEW, "(1.0),#19", "(1.0000005),#19")
        self.assertEqual(actual["configuredFlow"]["error"], 1)
        check(2, MISSING, "(#15,3)", "(#15,2)")
        check(2, MISSING, "IFCVOLUMETRICFLOWRATEMEASURE(5.0)", "IFCREAL(5.0)")
        check(3, MET, "(450.001)", "(450.)")
        check(3, REVIEW, "(450.001)", "(450.0001)")
        check(3, MISSING, ".KILO.", ".MILLI.")
        check(3, MISSING, "(450.001),#14", "(450.001),$")
        check(4, MISSING, "PRIVATE-SECTION", "WRONG")
        entry["controls"]["sections"].append(str(11).zfill(22))
        check(0, FAIL, "#110,(#10)", "#110,(#10,#11)")
        entry["controls"]["sections"].pop()
        entry["air"]["sections"].append(str(11).zfill(22))
        check(0, FAIL, "#100,(#10)", "#100,(#10,#11)")
        entry["air"]["sections"].pop()
        entry["fanRefs"][DUCT]["errorsMilliW"]["HalfFlow"] = 1
        check(3, REVIEW)
        entry["fanRefs"].pop(DUCT)
        check(0, MISSING)
        self.assertEqual(statuses(cases), expected)

    def test_ifc_repair(self):
        path = DATA / "repair.ifc"
        src = path.read_text()
        self.manifest = json.loads(path.with_suffix(".json").read_text())
        facts, detail = self.changed(src)
        self.assertEqual(facts[1]["repairReview"]["existing"]["n"], 20000)
        self.assertEqual(len(facts[2]["repairReview"]["receivers"]), 2)
        self.assertEqual(
            detail["repairReviews"][HVAC]["receivers"][str(50).zfill(22)]["Existing"][
                "newtons"
            ],
            "19000",
        )
        for qualitative in (True, False):
            rows = review(
                path,
                self.manifest,
                findings_only=not qualitative,
                qualitative=qualitative,
            )["findings"]
            self.assertEqual([r["status"] for r in rows], [MET, FAIL, FAIL, FAIL])
            self.assertEqual(
                [r["citation"] for r in rows],
                ["3404.5.2.1.1", "3404.5.2.1.2", "3404.5.2.4", "3408.5.2"],
            )
            self.assertNotIn("PRIVATE", json.dumps(rows))
            self.assertNotIn(PANEL, json.dumps(rows))
            self.assertIn("foundation", rows[2]["why"])
            if qualitative:
                self.assertNotIn("10001", json.dumps(rows))
            else:
                self.assertEqual(
                    rows[3]["forcesN"]["demand"], {"n": 10001, "errorN": 0}
                )
        cases, expected = [], []

        def check(idx, state, old, new):
            self.assertIn(old, src)
            changed, _ = self.changed(src.replace(old, new))
            cases.append(changed[idx])
            expected.append(state)

        check(1, "inapplicable", "30001.", "30000.")
        check(1, REVIEW, "30001.", "30000.8")
        check(1, MISSING, "IFCFORCEMEASURE(30001.)", "IFCREAL(30001.)")
        check(1, MISSING, ".KILO.", ".MILLI.")
        check(1, MISSING, "PRIVATE-10", "PRIVATE-X")
        check(2, MET, "(19.0)", "(20.0)")
        check(2, REVIEW, "(19.0)", "(19.9992)")
        check(2, MISSING, "PRIVATE-50", "WRONG")
        check(
            2,
            MISSING,
            "IFCIDENTIFIER('" + HVAC + "')",
            "IFCIDENTIFIER('" + PANEL + "')",
        )
        check(2, MISSING, "#20,#50);", "#30,#50);")
        check(
            2,
            REVIEW,
            "'CertificateValid',$,IFCBOOLEAN(.T.)",
            "'CertificateValid',$,IFCBOOLEAN(.F.)",
        )
        check(3, MET, "(10001.)", "(10000.)")
        self.manifest["repairReviews"][HVAC]["receiverRefs"].pop(str(50).zfill(22))
        cases.append(self.changed(src)[0][2])
        expected.append(MISSING)
        self.manifest["repairReviews"][DUCT]["errorsN"].pop("Demand")
        cases.append(self.changed(src)[0][3])
        expected.append(MISSING)
        self.assertEqual(statuses(cases), expected)

    def test_ifc_gravity_loads(self):
        src = (DATA / "gravity.ifc").read_text()
        self.manifest = json.loads((DATA / "gravity.json").read_text())
        (guid,) = self.manifest["quantities"]
        facts, ev = extract(DATA / "gravity.ifc", self.manifest)
        self.assertEqual(facts[0]["existingLoadN"], 20000)
        self.assertEqual(facts[0]["measured"], 21001)
        self.assertEqual(ev["quantities"][guid]["ExistingLoad"]["propertyStepId"], 42)
        self.assertEqual(ev["quantities"][guid]["ProposedLoad"]["unitStepId"], 46)
        checks = [facts[0]]
        for source in (
            src.replace("21001.", "21000."),
            src.replace("21001.", "21000.1"),
            src.replace("(20.)", "(20.0001)"),
            src.replace("IFCFORCEMEASURE(20.)", "IFCREAL(20.)"),
            src.replace(".KILO.", ".MILLI."),
            src.replace("ProposedLoad", "ExistingLoad"),
            src.replace("),#46);", "),$);"),
            src.replace("),#46);", "),$);").replace("((#5))", "((#5,#46))"),
        ):
            checks.append(self.changed(source)[0][0])
        self.assertEqual(checks[2]["uncertainty"], 1)
        self.assertEqual(checks[3]["existingErrorN"], 1)
        self.assertEqual(
            statuses(checks),
            [REVIEW, MET, REVIEW, REVIEW, MISSING, MISSING, MISSING, MISSING, REVIEW],
        )

    def test_ifc_report_omits_private_fields(self):
        self.manifest["equipment"][PANEL]["source"] = "PRIVATE_SENTINEL"
        report = review(MODEL, self.manifest, findings_only=True)
        exported = json.dumps(report)
        for hidden in (
            "PRIVATE_SENTINEL",
            PANEL,
            HVAC,
            DUCT,
            self.manifest["sha256"],
            "assertions",
            "evidenceRef",
        ):
            self.assertNotIn(hidden, exported)
        self.assertEqual(report["findings"][0]["target"], "915.4 mm")
        notices = review(MODEL, self.manifest, qualitative=True)
        for hidden in (
            "PRIVATE_SENTINEL",
            PANEL,
            HVAC,
            DUCT,
            self.manifest["sha256"],
            " mm",
            "target",
        ):
            self.assertNotIn(hidden, json.dumps(notices))
        for short, full in zip(notices["findings"], report["findings"]):
            for key in ("item", "rule", "status", "edition", "citation", "source"):
                self.assertEqual(short[key], full[key])
        result = review(
            DATA / "openings.ifc",
            json.loads((DATA / "openings.json").read_text()),
            findings_only=True,
        )
        door = result["findings"][-1]
        self.assertEqual(door["change"], "Increase by 1°")
        self.assertEqual(
            door["why"],
            "Measured 89°. The selected minimum is 90°. The measurement is below the minimum.",
        )
        self.assertIn("110.26(C)(3)", door["citation"])

    def test_ifc_residential_access(self):
        cases, expected = [], []
        for name, section, states in [
            ("attic", "M1305.1.2", [MET] * 6),
            ("underfloor", "M1305.1.3", [MET, MET, "inapplicable", MET, MET, MET]),
            ("service-area", "M1305.1.2", [FAIL]),
        ]:
            path = DATA / (name + ".ifc")
            self.manifest = json.loads(
                path.with_suffix(".residential.json").read_text()
            )
            src = path.read_text()
            rows = review(path, self.manifest, findings_only=True)["findings"]
            self.assertEqual([r["status"] for r in rows], states)
            for r in rows:
                self.assertTrue(r["rule"].startswith("home"))
                self.assertTrue(r["source"].endswith("#page=163"))
                self.assertTrue(r["citation"].startswith(section))
                self.assertEqual(r["edition"], "2023 ORSC")
            if name == "attic":
                facts, _ = self.changed(src.replace("0.,1100.,900.", "0.,0.,700."))
                cases.extend(facts[:3])
                expected.extend([FAIL, FAIL, MISSING])
                self.manifest["disciplines"].remove("structure")
                cases.extend(self.changed(src)[0])
                expected.extend([MISSING] * 6)
            elif name == "underfloor":
                opening = next(iter(self.manifest["applianceOpenings"].values()))
                opening.pop("roughFrameConfirmed")
                cases.extend(self.changed(src)[0][-2:])
                expected.extend([MISSING, MISSING])
            else:
                self.assertIn("740 mm", rows[0]["why"])
                notice = review(path, self.manifest, qualitative=True)["findings"][0]
                self.assertNotRegex(
                    json.dumps(notice), r"740|762|Synthetic|00000000000000000000"
                )
                self.manifest["applianceService"].clear()
                with self.assertRaisesRegex(ValueError, "link residential"):
                    self.changed(src)
        self.assertEqual(statuses(cases), expected)

    def test_appliance_routes(self):
        src = (DATA / "attic.ifc").read_text()
        self.manifest = json.loads((DATA / "attic.json").read_text())
        (guid,) = self.manifest["applianceRoutes"]
        a = self.manifest["applianceRoutes"][guid]
        facts, ev = extract(DATA / "attic.ifc", self.manifest)
        self.assertEqual(ev["applianceRoutes"][guid]["appliance"], HVAC)
        self.assertEqual(
            [f["measured"] for f in facts[1:4]], [650000, 1830000, 8000000]
        )
        examples = facts[1:4]
        expected = [MET, MET, MET]
        for model, results in [
            (src.replace("1830.", "1828.799"), [MET, MET, FAIL]),
            (src.replace("-300.,0.,0.", "-301.,0.,0."), [MISSING] * 3),
            (src.replace("650.,8000.", "558.799,8000."), [FAIL, MISSING, FAIL]),
            (src.replace("1830.", "1830.0001"), [MET, MET, MET]),
            (src.replace("#35,#31", "#35,$"), [MISSING] * 3),
        ]:
            examples.extend(self.changed(model)[0][1:4])
            expected.extend(results)
        blocked = src.replace("0.,1100.,900.", "0.,0.,700.")
        facts, ev = self.changed(blocked)
        self.assertEqual(ev["applianceRoutes"][guid]["heightBlocker"], DUCT)
        self.assertEqual(facts[2]["measured"], 700000)
        examples.extend(facts[1:4])
        expected.extend([FAIL, FAIL, MISSING])
        a["profileConfirmed"] = False
        examples.extend(self.changed(src)[0][1:4])
        expected.extend([MET, MET, MISSING])
        a.update(applianceLocation="underfloor", profileConfirmed=True)
        under = src.replace("ApplianceAtticAccess", "ApplianceUnderfloorAccess")
        examples.extend(self.changed(under)[0][1:4])
        expected.extend([MET, MET, REVIEW])
        a["directAccessException"] = True
        examples.extend(self.changed(under)[0][1:4])
        expected.extend(["inapplicable"] * 3)
        a.update(applianceLocation="room", directAccessException=False)
        room = (
            src.replace("ApplianceAtticAccess", "ApplianceRoomAccess")
            .replace("650.,8000.", "914.4,8000.")
            .replace("1830.", "2032.")
        )
        examples.extend(self.changed(room)[0][1:3])
        expected.extend([MET, MET])
        self.assertEqual(statuses(examples), expected)

    def test_aperture_and_floor(self):
        self.manifest = json.loads((DATA / "attic.json").read_text())
        src = (DATA / "attic.ifc").read_text()
        route = next(iter(self.manifest["applianceRoutes"].values()))
        hatch = next(iter(self.manifest["applianceOpenings"].values()))
        cases, expected = [], []
        for model, results in [
            (src, [MET, MET, MET]),
            (src.replace("609.6);", "609.599);"), [FAIL, MET, MET]),
            (src.replace("8000.0,609.6", "7999.0,609.6"), [MISSING, MET, MET]),
            (src.replace("762.0,508.0", "508.0,762.0"), [MET, MET, MET]),
            (src.replace("762.0,508.0", "761.999,507.999"), [MET, FAIL, FAIL]),
            (src.replace("-4681.0,0.0", "-4600.0,0.0"), [MET, MISSING, MISSING]),
        ]:
            facts, _ = self.changed(model)
            cases.extend(facts[-3:])
            expected.extend(results)
        route["solidFloorConfirmed"] = False
        hatch["openingConfirmed"] = False
        cases.extend(self.changed(src)[0][-3:])
        expected.extend([MISSING] * 3)
        hatch["openingConfirmed"] = True
        route["directAccessException"] = True
        cases.extend(self.changed(src)[0][1:])
        expected.extend(["inapplicable"] * 4 + [MET, MET])
        self.assertEqual(statuses(cases), expected)

    def test_lining(self):
        self.manifest = json.loads((DATA / "underfloor.json").read_text())
        src = (DATA / "underfloor.ifc").read_text()
        route = next(iter(self.manifest["applianceRoutes"].values()))
        facts, evidence = extract(DATA / "underfloor.ifc", self.manifest)
        self.assertEqual(facts[4]["measured"], 101600)
        self.assertEqual(facts[4]["gradeDepthUm"], 400000)
        self.assertIn(evidence["equipment"][HVAC]["obstruction"], route["linings"])
        cases = facts[:]
        expected = [FAIL, MET, MET, "inapplicable", MET, MET, MET]
        for model, result in [
            (src.replace("501.6);", "501.599);"), FAIL),
            (src.replace("-375.0,0.0", "375.0,0.0"), MISSING),
            (src.replace("8000.0,100.0", "7999.0,100.0"), MISSING),
            (src.replace("375.0,0.0", "376.0,0.0"), MISSING),
        ]:
            cases.append(self.changed(model)[0][4])
            expected.append(result)
        for grade, error, result in [
            (304800, 0, "inapplicable"),
            (304801, 0, MET),
            (304800, 1, REVIEW),
            (400000, 1, REVIEW),
            (None, 0, MISSING),
        ]:
            route.update(adjoiningGradeUm=grade, gradeErrorUm=error)
            cases.append(self.changed(src)[0][4])
            expected.append(result)
        route.update(adjoiningGradeUm=300000, unitBasis="SI")
        dropped = src.replace("3300.0,0.0,0.0", "3300.0,0.0,-50.0")
        f = self.changed(dropped)[0][4]
        self.assertEqual(f["gradeDepthUm"], 350000)
        cases.extend(
            [
                f,
                dict(f, measured=101999),
                dict(f, measured=102000),
                dict(f, gradeDepthUm=305000),
                dict(f, gradeDepthUm=305001),
            ]
        )
        expected.extend([MET, FAIL, MET, "inapplicable", MET])
        self.assertEqual(statuses(cases), expected)
