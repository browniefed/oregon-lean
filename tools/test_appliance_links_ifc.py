"""Direct adapter checks for one appliance and its exclusive IFC4 assignment."""

import importlib.util
import json
import unittest
from copy import deepcopy
from functools import partial
from pathlib import Path

if __package__:
    from .appliance_links_ifc import generator_drive, oil_vent
else:
    from appliance_links_ifc import generator_drive, oil_vent

FIXTURES = Path(__file__).parent / "fixtures" / "building"


def guid(number):
    return f"{number:022d}"


class Links(unittest.TestCase):
    """Fixture entity numbers equal the numeric GlobalIds."""

    stem = key = None
    adapter = None

    def setUp(self):
        import ifcopenshell

        self.model = ifcopenshell.open(str(FIXTURES / f"{self.stem}.ifc"))
        manifest = json.loads((FIXTURES / f"{self.stem}.json").read_text())
        self.entries = deepcopy(manifest[self.key])
        self.trace = {"existing": True}

    def run_adapter(self, n):
        return type(self).adapter(self.model[n], self.entries[guid(n)], self.trace)

    def rejected(self, n, error=ValueError):
        before = deepcopy(self.trace)
        with self.assertRaises(error):
            self.run_adapter(n)
        self.assertEqual(self.trace, before)

    def assign(self, product, *parts, number=900):
        return self.model.createIfcRelAssignsToProduct(
            guid(number), None, None, None, list(parts), None, product
        )

    def pset(self, obj, name, ref, number=910, **flags):
        props = [
            self.model.createIfcPropertySingleValue(
                "RecordRef", None, self.model.createIfcIdentifier(ref), None
            )
        ] + [
            self.model.createIfcPropertySingleValue(
                key, None, self.model.createIfcBoolean(value), None
            )
            for key, value in flags.items()
        ]
        definition = self.model.createIfcPropertySet(
            guid(number), None, name, None, props
        )
        self.model.createIfcRelDefinesByProperties(
            guid(number + 1), None, None, None, [obj], definition
        )
        return definition

    def malformed(self, n, field):
        """Shared manifest shape checks. Each mutation alone must be refused."""
        base = deepcopy(self.entries[guid(n)])
        mutations = {
            "unconfirmed": {"assignmentConfirmed": False},
            "truthy": {"assignmentConfirmed": 1},
            "text": {"assignmentConfirmed": "true"},
            "extra": {"note": "see drawing"},
            "numeric": {field: int(base[field])},
            "list": {field: [base[field]]},
            "empty": {field: ""},
            "padded": {field: base[field] + " "},
            "lowercase": {field: base[field].lower() + "x"},
            "bad context": {"recordConfirmed": "yes"},
            "bad record ref": {"recordRef": None},
        }
        for label, change in mutations.items():
            with self.subTest(label):
                self.entries[guid(n)] = {**base, **change}
                self.rejected(n)
        for missing in ("assignmentConfirmed", field):
            with self.subTest(missing=missing):
                self.entries[guid(n)] = {k: v for k, v in base.items() if k != missing}
                self.rejected(n)


@unittest.skipUnless(
    importlib.util.find_spec("ifcopenshell"), "optional IFC dependency"
)
class OilVent(Links):
    stem, key, adapter = "oil-vent", "oilVentReviews", oil_vent
    GOOD, BAD, BARE = 29, 59, 89

    def sensor(self, n):
        return self.model.by_guid(guid(n + 8))

    def test_fixture_outcomes(self):
        self.assertEqual(
            self.run_adapter(self.GOOD),
            {
                "devicePresent": True,
                "stopsBurner": True,
                "manualReset": True,
                "installedPerInstructions": True,
            },
        )
        self.assertEqual(self.trace["device"], guid(37))
        self.assertEqual(self.trace["deviceReview"]["definition"], guid(43))
        self.assertTrue(self.trace["existing"])
        self.assertEqual(
            self.run_adapter(self.BAD),
            {
                "devicePresent": True,
                "stopsBurner": False,
                "manualReset": False,
                "installedPerInstructions": False,
            },
        )
        self.trace = {}
        self.assertEqual(self.run_adapter(self.BARE), {"devicePresent": False})
        self.assertEqual(self.trace, {})

    def test_malformed_manifest(self):
        self.malformed(self.GOOD, "device")

    def test_inconsistent_device_reference(self):
        # Another furnace's device, the furnace itself, the link and nothing at all.
        for named in (guid(67), guid(29), guid(38), guid(999)):
            with self.subTest(named):
                self.entries[guid(self.GOOD)]["device"] = named
                self.rejected(self.GOOD)

    def test_listed_device_without_assignment(self):
        self.entries[guid(self.BARE)]["device"] = guid(37)
        self.rejected(self.BARE)

    def test_unlisted_assigned_device(self):
        self.entries[guid(self.GOOD)]["device"] = None
        self.rejected(self.GOOD)

    def test_device_record_names_another_review(self):
        self.entries[guid(self.GOOD)]["recordRef"] = "PRIVATE-OIL-1"
        self.rejected(self.GOOD)

    def test_swapped_assignments(self):
        self.model[38].RelatingProduct = self.model[59]
        self.model[68].RelatingProduct = self.model[29]
        self.rejected(self.GOOD)
        self.rejected(self.BAD)

    def test_one_link_with_two_devices(self):
        self.model[38].RelatedObjects = [self.model[37], self.model[67]]
        self.rejected(self.GOOD)

    def test_two_links_on_one_furnace(self):
        self.model.remove(self.model[68])
        self.assign(self.model[29], self.model[67])
        self.rejected(self.GOOD)
        self.entries[guid(self.GOOD)]["device"] = guid(67)
        self.rejected(self.GOOD)

    def test_device_shared_by_two_furnaces(self):
        self.assign(self.model[89], self.model[37])
        self.rejected(self.GOOD)
        self.entries[guid(self.BARE)]["device"] = guid(37)
        self.rejected(self.BARE)

    def test_duplicate_assignment_of_same_device(self):
        self.assign(self.model[29], self.model[37])
        self.rejected(self.GOOD)

    def test_device_with_its_own_assignment(self):
        self.assign(self.model[37], self.model[67], number=901)
        self.rejected(self.GOOD)

    def test_furnace_assigned_to_another_product(self):
        self.assign(self.model[89], self.model[29])
        self.rejected(self.GOOD)

    def test_unlisted_furnace_with_any_assignment(self):
        self.assign(self.model[89], self.model[21])
        self.rejected(self.BARE)

    def test_duplicate_identifiers(self):
        for n in (29, 37, 38, 43, 44, 50, 51):
            with self.subTest(n):
                self.setUp()
                self.model[n].GlobalId = guid(21)
                self.rejected(self.GOOD)
        self.setUp()
        self.model[37].GlobalId = "not a guid"
        self.entries[guid(self.GOOD)]["device"] = "not a guid"
        self.rejected(self.GOOD)

    def test_incompatible_furnace_classification(self):
        furnace = self.model[29]
        for kind, label in (
            ("USERDEFINED", "GasFurnace"),
            ("USERDEFINED", "oilfurnace"),
            ("USERDEFINED", None),
            ("NOTDEFINED", "OilFurnace"),
            ("AIRHANDLER", "OilFurnace"),
        ):
            with self.subTest(kind=kind, label=label):
                furnace.PredefinedType, furnace.ObjectType = kind, label
                self.rejected(self.GOOD)

    def test_furnace_of_another_class(self):
        boiler = self.model.createIfcBoiler(
            guid(950), None, "Item", None, "OilFurnace", None, None, None, "USERDEFINED"
        )
        self.pset(boiler, "OregonOilVent", "PRIVATE-OIL-2")
        with self.assertRaises(ValueError):
            oil_vent(boiler, self.entries[guid(self.BARE)], self.trace)
        self.assertEqual(self.trace, {"existing": True})

    def test_incompatible_device_classification(self):
        device = self.model[37]
        for kind, label in (
            ("USERDEFINED", "SpillSwitch"),
            ("USERDEFINED", None),
            ("TEMPERATURESENSOR", "BlockedVentSwitch"),
            ("NOTDEFINED", "BlockedVentSwitch"),
        ):
            with self.subTest(kind=kind, label=label):
                device.PredefinedType, device.ObjectType = kind, label
                self.rejected(self.GOOD)

    def test_device_of_another_class(self):
        self.model.remove(self.model[38])
        for n, make in enumerate(
            (
                self.model.createIfcSwitchingDevice,
                self.model.createIfcUnitaryControlElement,
                self.model.createIfcAlarm,
            )
        ):
            with self.subTest(make=n):
                other = make(
                    guid(960 + n),
                    None,
                    "Item",
                    None,
                    "BlockedVentSwitch",
                    None,
                    None,
                    None,
                    "USERDEFINED",
                )
                self.pset(
                    other,
                    "OregonBlockedVentSwitch",
                    "PRIVATE-OIL-0",
                    number=970 + 2 * n,
                    StopsBurner=True,
                    ManualReset=True,
                    InstalledPerInstructions=True,
                )
                link = self.assign(self.model[29], other, number=980 + n)
                self.entries[guid(self.GOOD)]["device"] = guid(960 + n)
                self.rejected(self.GOOD)
                self.model.remove(link)

    def test_named_assignment_is_not_an_element(self):
        self.model.remove(self.model[38])
        task = self.model.createIfcTask(
            guid(960), None, "Service", None, None, None, None, None, None, False
        )
        self.assign(self.model[29], task)
        self.entries[guid(self.GOOD)]["device"] = guid(960)
        # profile_records records either error as the problem.
        self.rejected(self.GOOD, (ValueError, AttributeError))

    def test_typed_or_aggregated_objects(self):
        for n in (29, 37):
            with self.subTest(typed=n):
                self.setUp()
                kind = (
                    self.model.createIfcUnitaryEquipmentType
                    if n == 29
                    else self.model.createIfcSensorType
                )
                style = kind(
                    guid(940),
                    None,
                    "Style",
                    None,
                    None,
                    None,
                    None,
                    None,
                    None,
                    "NOTDEFINED",
                )
                self.model.createIfcRelDefinesByType(
                    guid(941), None, None, None, [self.model[n]], style
                )
                self.rejected(self.GOOD)
        self.setUp()
        self.model.createIfcRelAggregates(
            guid(942), None, None, None, self.model[29], [self.model[37]]
        )
        self.rejected(self.GOOD)

    def test_shared_survey_sets(self):
        self.model[44].RelatedObjects = [self.model[37], self.model[67]]
        self.rejected(self.GOOD)
        self.setUp()
        self.model[51].RelatedObjects = [self.model[29], self.model[59]]
        self.rejected(self.GOOD)
        self.setUp()
        self.model[73].HasProperties = [self.model[i] for i in (69, 40, 41, 42)]
        self.rejected(self.GOOD)

    def test_duplicate_device_survey(self):
        self.pset(self.model[37], "OregonBlockedVentSwitch", "PRIVATE-OIL-0")
        self.rejected(self.GOOD)

    def test_device_survey_field_shapes(self):
        self.model[40].NominalValue = self.model.createIfcLogical(True)
        self.rejected(self.GOOD)
        self.setUp()
        self.model[40].Name = "BurnerStops"
        self.rejected(self.GOOD)
        self.setUp()
        self.model[41].Name = "stopsburner"
        self.rejected(self.GOOD)
        self.setUp()
        self.model[39].NominalValue = self.model.createIfcIdentifier("PRIVATE-OIL-1")
        self.rejected(self.GOOD)

    def test_missing_device_answers_stay_unknown(self):
        self.model[43].HasProperties = [self.model[39], self.model[41]]
        self.model.remove(self.model[40])
        self.model.remove(self.model[42])
        self.assertEqual(
            self.run_adapter(self.GOOD), {"devicePresent": True, "manualReset": True}
        )

    def test_unlisted_device_wired_as_control_element(self):
        """A blocked vent switch tied by the control relation is not an absence."""
        self.model.remove(self.model[38])
        self.model.createIfcRelFlowControlElements(
            guid(900), None, None, None, [self.model[37]], self.model[29]
        )
        self.entries[guid(self.GOOD)]["device"] = None
        self.rejected(self.GOOD)

    def test_unlisted_device_connected_as_element(self):
        self.model.remove(self.model[38])
        self.model.createIfcRelConnectsElements(
            guid(900), None, None, None, None, self.model[37], self.model[29]
        )
        self.entries[guid(self.GOOD)]["device"] = None
        self.rejected(self.GOOD)

    def test_assigned_device_controls_another_furnace(self):
        """The assignment is not exclusive when the switch serves a second appliance."""
        self.model.createIfcRelFlowControlElements(
            guid(900), None, None, None, [self.model[37]], self.model[89]
        )
        self.rejected(self.GOOD)

    def test_assignment_type_filter_contradicts_device(self):
        self.model[38].RelatedObjectsType = "ACTOR"
        self.rejected(self.GOOD)


@unittest.skipUnless(
    importlib.util.find_spec("ifcopenshell"), "optional IFC dependency"
)
class PoweredEquipment(Links):
    stem, key, adapter = (
        "powered-equipment",
        "poweredEquipmentReviews",
        partial(generator_drive, survey="OregonPoweredEquipment"),
    )
    PISTON, TURBINE = 29, 55

    def test_fixture_outcomes(self):
        self.assertEqual(self.run_adapter(self.PISTON), {"drive": "internalCombustion"})
        self.assertEqual(self.trace, {"existing": True, "engine": guid(37)})
        self.assertEqual(self.run_adapter(self.TURBINE), {"drive": "turbine"})
        self.assertEqual(self.trace["engine"], guid(63))

    def test_malformed_manifest(self):
        self.malformed(self.PISTON, "engine")

    def test_engine_is_mandatory(self):
        self.entries[guid(self.PISTON)]["engine"] = None
        self.rejected(self.PISTON)
        self.model.remove(self.model[38])
        self.rejected(self.PISTON)
        self.entries[guid(self.PISTON)]["engine"] = guid(37)
        self.rejected(self.PISTON)

    def test_inconsistent_engine_reference(self):
        for named in (guid(63), guid(29), guid(38), guid(999)):
            with self.subTest(named):
                self.entries[guid(self.PISTON)]["engine"] = named
                self.rejected(self.PISTON)

    def test_swapped_engines(self):
        self.model[38].RelatingProduct = self.model[55]
        self.model[64].RelatingProduct = self.model[29]
        self.rejected(self.PISTON)
        self.rejected(self.TURBINE)
        # A manifest that follows the swap pairs a turbine with an engine generator set.
        self.entries[guid(self.PISTON)]["engine"] = guid(63)
        self.rejected(self.PISTON)

    def test_ambiguous_and_duplicate_assignments(self):
        self.model[38].RelatedObjects = [self.model[37], self.model[63]]
        self.rejected(self.PISTON)
        self.setUp()
        self.assign(self.model[55], self.model[37])
        self.rejected(self.PISTON)
        self.rejected(self.TURBINE)
        self.setUp()
        self.assign(self.model[29], self.model[37])
        self.rejected(self.PISTON)
        self.setUp()
        self.assign(self.model[37], self.model[63], number=901)
        self.rejected(self.PISTON)
        self.setUp()
        self.assign(self.model[55], self.model[29])
        self.rejected(self.PISTON)

    def test_duplicate_identifiers(self):
        for n in (29, 37, 38, 46, 47):
            with self.subTest(n):
                self.setUp()
                self.model[n].GlobalId = guid(21)
                self.rejected(self.PISTON)

    def test_incompatible_generator_classification(self):
        for kind in ("CHP", "USERDEFINED", "NOTDEFINED", None):
            with self.subTest(kind):
                self.model[29].PredefinedType = kind
                self.rejected(self.PISTON)
        self.model[55].PredefinedType = "ENGINEGENERATOR"
        self.rejected(self.TURBINE)

    def test_incompatible_engine_classification(self):
        engine = self.model[63]
        for kind, label in (
            ("EXTERNALCOMBUSTION", None),
            ("NOTDEFINED", "GasTurbine"),
            ("USERDEFINED", "SteamTurbine"),
            ("USERDEFINED", "gasturbine"),
            ("USERDEFINED", None),
            (None, "GasTurbine"),
        ):
            with self.subTest(kind=kind, label=label):
                engine.PredefinedType, engine.ObjectType = kind, label
                self.rejected(self.TURBINE)

    def test_contradictory_engine_labels(self):
        """An enumerated piston engine labelled as a turbine has no settled drive."""
        for n, label in ((self.PISTON, "GasTurbine"), (self.TURBINE, "ElectricMotor")):
            with self.subTest(label):
                self.setUp()
                engine = self.model[n + 8]
                engine.PredefinedType, engine.ObjectType = "INTERNALCOMBUSTION", label
                self.rejected(n)

    def test_engine_of_another_class(self):
        self.model.remove(self.model[38])
        motor = self.model.createIfcElectricMotor(
            guid(960), None, "Item", None, None, None, None, None, "DC"
        )
        self.assign(self.model[29], motor)
        self.entries[guid(self.PISTON)]["engine"] = guid(960)
        self.rejected(self.PISTON)

    def test_typed_or_aggregated_objects(self):
        style = self.model.createIfcEngineType(
            guid(940),
            None,
            "Style",
            None,
            None,
            None,
            None,
            None,
            None,
            "INTERNALCOMBUSTION",
        )
        self.model.createIfcRelDefinesByType(
            guid(941), None, None, None, [self.model[37]], style
        )
        self.rejected(self.PISTON)
        self.setUp()
        self.model.createIfcRelAggregates(
            guid(942), None, None, None, self.model[29], [self.model[37]]
        )
        self.rejected(self.PISTON)

    def test_shared_survey_set(self):
        self.model[47].RelatedObjects = [self.model[29], self.model[55]]
        self.rejected(self.PISTON)

    def test_engine_drives_a_second_generator_by_connection(self):
        """The prime mover is not exclusive when it is also connected elsewhere."""
        self.model.createIfcRelConnectsElements(
            guid(900), None, None, None, None, self.model[37], self.model[55]
        )
        self.rejected(self.PISTON)


del Links

if __name__ == "__main__":
    unittest.main()
