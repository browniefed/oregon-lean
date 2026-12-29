"""Direct unit tests for IFC4 indoor fuel oil storage totals."""

import importlib.util
import unittest
from copy import deepcopy

if __package__:
    from .oil_storage_ifc import oil_storage
else:
    from oil_storage_ifc import oil_storage


def guid(number):
    return f"{number:022d}"


PROJECT = 1
BUILDING = 21
STOREY = 22
AGG_STOREY = 23
PSET_BUILDING, REL_PSET_BUILDING, PROP_BUILDING = 25, 26, 27
TANK1, TANK2 = 30, 40
PSET1, REL_PSET1, REF1, STORED1, ERROR1 = 31, 32, 33, 34, 35
PSET2, REL_PSET2, REF2, STORED2, ERROR2 = 41, 42, 43, 44, 45
CONTAIN = 50
WATER, CONTAIN_WATER = 60, 61
AGG_PROJECT = 80

ENTRY = {
    "edition": "2023 ORSC",
    "recordRef": "PRIVATE-OIL-0",
    "source": "PRIVATE-PROJECT",
    "scopeConfirmed": True,
    "exceptionsCleared": True,
    "recordConfirmed": True,
    "inventoryConfirmed": True,
    "tanks": [guid(TANK1), guid(TANK2)],
    "tanksConfirmed": True,
}

STEP = f"""ISO-10303-21;
HEADER;
FILE_DESCRIPTION(('ViewDefinition [DesignTransferView]'),'2;1');
FILE_NAME('oil-storage.ifc','2026-12-29T00:00:00',('Oregon Lean'),('Oregon Lean'),'Oregon Lean','Oregon Lean','');
FILE_SCHEMA(('IFC4'));
ENDSEC;
DATA;
#{PROJECT}=IFCPROJECT('{guid(PROJECT)}',$,'Oil storage survey',$,$,$,$,(#2),#3);
#2=IFCGEOMETRICREPRESENTATIONCONTEXT($,'Model',3,1.E-6,#4,$);
#3=IFCUNITASSIGNMENT((#5));
#4=IFCAXIS2PLACEMENT3D(#6,$,$);
#5=IFCSIUNIT(*,.LENGTHUNIT.,.MILLI.,.METRE.);
#6=IFCCARTESIANPOINT((0.,0.,0.));
#9=IFCLOCALPLACEMENT($,#4);
#{BUILDING}=IFCBUILDING('{guid(BUILDING)}',$,'House',$,$,#9,$,$,.ELEMENT.,$,$,$);
#{STOREY}=IFCBUILDINGSTOREY('{guid(STOREY)}',$,'Basement',$,$,#9,$,$,.ELEMENT.,0.);
#{AGG_STOREY}=IFCRELAGGREGATES('{guid(AGG_STOREY)}',$,$,$,#{BUILDING},(#{STOREY}));
#{PROP_BUILDING}=IFCPROPERTYSINGLEVALUE('RecordRef',$,IFCIDENTIFIER('PRIVATE-OIL-0'),$);
#{PSET_BUILDING}=IFCPROPERTYSET('{guid(PSET_BUILDING)}',$,'OregonOilStorage',$,(#{PROP_BUILDING}));
#{REL_PSET_BUILDING}=IFCRELDEFINESBYPROPERTIES('{guid(REL_PSET_BUILDING)}',$,$,$,(#{BUILDING}),#{PSET_BUILDING});
#{TANK1}=IFCTANK('{guid(TANK1)}',$,'Tank1',$,'IndoorFuelOil',#9,$,$,.STORAGE.);
#{REF1}=IFCPROPERTYSINGLEVALUE('RecordRef',$,IFCIDENTIFIER('PRIVATE-OIL-0'),$);
#{STORED1}=IFCPROPERTYSINGLEVALUE('StoredMl',$,IFCINTEGER(1000000),$);
#{ERROR1}=IFCPROPERTYSINGLEVALUE('StoredMlError',$,IFCINTEGER(5000),$);
#{PSET1}=IFCPROPERTYSET('{guid(PSET1)}',$,'OregonOilQuantity',$,(#{REF1},#{STORED1},#{ERROR1}));
#{REL_PSET1}=IFCRELDEFINESBYPROPERTIES('{guid(REL_PSET1)}',$,$,$,(#{TANK1}),#{PSET1});
#{TANK2}=IFCTANK('{guid(TANK2)}',$,'Tank2',$,'IndoorFuelOil',#9,$,$,.STORAGE.);
#{REF2}=IFCPROPERTYSINGLEVALUE('RecordRef',$,IFCIDENTIFIER('PRIVATE-OIL-0'),$);
#{STORED2}=IFCPROPERTYSINGLEVALUE('StoredMl',$,IFCINTEGER(250000),$);
#{ERROR2}=IFCPROPERTYSINGLEVALUE('StoredMlError',$,IFCINTEGER(0),$);
#{PSET2}=IFCPROPERTYSET('{guid(PSET2)}',$,'OregonOilQuantity',$,(#{REF2},#{STORED2},#{ERROR2}));
#{REL_PSET2}=IFCRELDEFINESBYPROPERTIES('{guid(REL_PSET2)}',$,$,$,(#{TANK2}),#{PSET2});
#{CONTAIN}=IFCRELCONTAINEDINSPATIALSTRUCTURE('{guid(CONTAIN)}',$,$,$,(#{TANK1},#{TANK2}),#{BUILDING});
#{WATER}=IFCTANK('{guid(WATER)}',$,'Rainwater',$,$,#9,$,$,.STORAGE.);
#{CONTAIN_WATER}=IFCRELCONTAINEDINSPATIALSTRUCTURE('{guid(CONTAIN_WATER)}',$,$,$,(#{WATER}),#{STOREY});
#{AGG_PROJECT}=IFCRELAGGREGATES('{guid(AGG_PROJECT)}',$,$,$,#{PROJECT},(#{BUILDING}));
ENDSEC;
END-ISO-10303-21;
"""

DETAIL1 = {
    "containment": guid(CONTAIN),
    "definition": guid(PSET1),
    "steps": {"RecordRef": REF1, "StoredMl": STORED1, "StoredMlError": ERROR1},
}
DETAIL2 = {
    "containment": guid(CONTAIN),
    "definition": guid(PSET2),
    "steps": {"RecordRef": REF2, "StoredMl": STORED2, "StoredMlError": ERROR2},
}


@unittest.skipUnless(
    importlib.util.find_spec("ifcopenshell"), "optional IFC dependency"
)
class OilStorage(unittest.TestCase):
    def setUp(self):
        self.reset()
        self.trace = {"existing": True}

    def reset(self):
        import ifcopenshell

        ifcopenshell.get_log()
        self.model = ifcopenshell.file.from_string(STEP)
        self.assertFalse(ifcopenshell.get_log())
        self.entry = deepcopy(ENTRY)

    def run_adapter(self, building=BUILDING, entry=None, trace=None):
        return oil_storage(
            self.model[building] if isinstance(building, int) else building,
            self.entry if entry is None else entry,
            self.trace if trace is None else trace,
        )

    def rejected(self, building=BUILDING, entry=None, trace=None):
        target = self.trace if trace is None else trace
        before = deepcopy(target) if isinstance(target, dict) else None
        with self.assertRaises(ValueError):
            self.run_adapter(building=building, entry=entry, trace=trace)
        if isinstance(target, dict):
            self.assertEqual(target, before)

    def value(self, kind, value):
        return self.model.create_entity(kind, value)

    def prop(self, name, kind, value):
        return self.model.createIfcPropertySingleValue(
            name, None, self.value(kind, value), None
        )

    def quantity(self, obj, stored, error, number=910, ref="PRIVATE-OIL-0"):
        definition = self.model.createIfcPropertySet(
            guid(number),
            None,
            "OregonOilQuantity",
            None,
            [
                self.prop("RecordRef", "IfcIdentifier", ref),
                self.prop("StoredMl", "IfcInteger", stored),
                self.prop("StoredMlError", "IfcInteger", error),
            ],
        )
        self.model.createIfcRelDefinesByProperties(
            guid(number + 1), None, None, None, [obj], definition
        )
        return definition

    def tank(self, number=900, kind="STORAGE", label="IndoorFuelOil"):
        return self.model.createIfcTank(
            guid(number), None, "Tank", None, label, None, None, None, kind
        )

    def contain(self, obj, where=BUILDING, number=905):
        return self.model.createIfcRelContainedInSpatialStructure(
            guid(number), None, None, None, [obj], self.model[where]
        )

    def test_two_tanks_are_totalled(self):
        self.assertEqual(
            self.run_adapter(),
            {"storedMl": {"value": 1250000, "error": 5000}, "tankCount": 2},
        )
        self.assertEqual(
            self.trace,
            {
                "existing": True,
                "building": guid(BUILDING),
                "tanks": {guid(TANK1): DETAIL1, guid(TANK2): DETAIL2},
            },
        )

    def test_third_tank_listing_order_and_separate_containment(self):
        extra = self.tank()
        self.contain(extra)
        self.quantity(extra, 7, 3)
        self.entry["tanks"] = [guid(900), guid(TANK2), guid(TANK1)]
        self.model[BUILDING].CompositionType = None
        self.entry["scopeConfirmed"] = False
        self.assertEqual(
            self.run_adapter(),
            {"storedMl": {"value": 1250007, "error": 5003}, "tankCount": 3},
        )
        self.assertEqual(list(self.trace["tanks"]), self.entry["tanks"])
        self.assertEqual(self.trace["tanks"][guid(900)]["containment"], guid(905))

    def test_single_empty_tank_and_confirmed_empty_inventory(self):
        self.model[STORED1].NominalValue = self.value("IfcInteger", 0)
        self.model[ERROR1].NominalValue = self.value("IfcInteger", 0)
        self.model.remove(self.model[TANK2])
        self.model.remove(self.model[REL_PSET2])
        self.model.remove(self.model[PSET2])
        self.entry["tanks"] = [guid(TANK1)]
        self.assertEqual(
            self.run_adapter(),
            {"storedMl": {"value": 0, "error": 0}, "tankCount": 1},
        )
        self.model.remove(self.model[TANK1])
        self.model.remove(self.model[REL_PSET1])
        self.model.remove(self.model[PSET1])
        self.entry["tanks"] = []
        trace = {}
        self.assertEqual(
            self.run_adapter(trace=trace),
            {"storedMl": {"value": 0, "error": 0}, "tankCount": 0},
        )
        self.assertEqual(trace, {"building": guid(BUILDING), "tanks": {}})

    def test_tank_ports_are_accepted(self):
        port = self.model.createIfcDistributionPort(
            guid(900), None, "Fill", None, None, None, None, "SINK", "PIPE", "FUEL"
        )
        self.model.createIfcRelNests(
            guid(901), None, None, None, self.model[TANK1], [port]
        )
        self.assertEqual(self.run_adapter()["tankCount"], 2)

    def test_malformed_manifest_and_arguments(self):
        base = deepcopy(self.entry)
        mutations = {
            "unconfirmed": {"tanksConfirmed": False},
            "truthy int": {"tanksConfirmed": 1},
            "text confirm": {"tanksConfirmed": "true"},
            "none confirm": {"tanksConfirmed": None},
            "extra key": {"note": "see drawing"},
            "stored override": {"storedMl": 1},
            "nested override": {"storedMl": {"value": 1, "error": 0}},
            "count override": {"tankCount": 2},
            "error override": {"storedMlError": 0},
            "wrong confirm key": {"inventoryComplete": True},
            "none list": {"tanks": None},
            "single string": {"tanks": guid(TANK1)},
            "tuple": {"tanks": (guid(TANK1), guid(TANK2))},
            "mapping": {"tanks": {guid(TANK1): 1, guid(TANK2): 2}},
            "duplicate gid": {"tanks": [guid(TANK1), guid(TANK2), guid(TANK1)]},
            "non-string item": {"tanks": [guid(TANK1), TANK2]},
            "padded gid": {"tanks": [guid(TANK1), guid(TANK2) + " "]},
            "bad context bool": {"recordConfirmed": "yes"},
            "bad context int": {"scopeConfirmed": 1},
            "bad record ref": {"recordRef": None},
            "other record ref": {"recordRef": "PRIVATE-OIL-1"},
            "blank record ref": {"recordRef": " "},
            "bad edition": {"edition": 2023},
        }
        for label, change in mutations.items():
            with self.subTest(label):
                self.entry = {**base, **change}
                self.rejected()
        for missing in ("tanksConfirmed", "tanks", "recordRef"):
            with self.subTest(missing=missing):
                self.entry = {k: v for k, v in base.items() if k != missing}
                self.rejected()
        for bad_entry in (None, [], "entry"):
            with self.subTest(bad_entry=bad_entry):
                self.rejected(entry=bad_entry)
        for bad_trace in (None, [], "trace"):
            with self.subTest(bad_trace=bad_trace), self.assertRaises(ValueError):
                oil_storage(self.model[BUILDING], base, bad_trace)
        with self.assertRaises(ValueError):
            oil_storage(None, base, self.trace)

    def test_non_ifc4_schema_rejected(self):
        import ifcopenshell

        m = ifcopenshell.file(schema="IFC2X3")
        building = m.create_entity("IfcBuilding", GlobalId=guid(BUILDING))
        with self.assertRaises(ValueError):
            oil_storage(building, self.entry, self.trace)
        self.assertEqual(self.trace, {"existing": True})

    def test_incomplete_or_mismatched_inventory(self):
        # A model tank missing from the manifest.
        self.entry["tanks"] = [guid(TANK1)]
        self.rejected()
        self.entry["tanks"] = []
        self.rejected()

        # A manifest tank that is not an indoor fuel oil tank in the model.
        for bad in (guid(WATER), guid(BUILDING), guid(CONTAIN), guid(999)):
            with self.subTest(bad=bad):
                self.reset()
                self.entry["tanks"] = [guid(TANK1), guid(TANK2), bad]
                self.rejected()
                self.entry["tanks"] = [guid(TANK1), bad]
                self.rejected()

        # An unlisted indoor fuel oil tank, wherever and however it is held.
        for label, place in (
            ("building", lambda t: self.contain(t)),
            ("storey", lambda t: self.contain(t, STOREY)),
            ("loose", lambda t: None),
        ):
            for surveyed in (True, False):
                with self.subTest(label, surveyed=surveyed):
                    self.reset()
                    extra = self.tank()
                    place(extra)
                    if surveyed:
                        self.quantity(extra, 1, 0)
                    self.rejected()

    def test_ambiguous_tank_types(self):
        cases = {
            "userdefined": ("USERDEFINED", "IndoorFuelOil"),
            "vessel": ("VESSEL", "IndoorFuelOil"),
            "notdefined": ("NOTDEFINED", "IndoorFuelOil"),
            "unset": (None, "IndoorFuelOil"),
            "spaced": ("STORAGE", "Indoor Fuel Oil"),
            "lower": ("STORAGE", "indoorfueloil"),
            "snake": ("USERDEFINED", "INDOOR_FUEL_OIL"),
            "padded": ("STORAGE", " IndoorFuelOil"),
        }
        for label, (kind, text) in cases.items():
            with self.subTest(label, target="listed"):
                self.reset()
                self.model[TANK1].PredefinedType = kind
                self.model[TANK1].ObjectType = text
                self.rejected()
                self.entry["tanks"] = [guid(TANK2)]
                self.rejected()
            with self.subTest(label, target="extra"):
                self.reset()
                self.contain(self.tank(kind=kind, label=text))
                self.rejected()

        # An unlabelled tank still carrying an oil quantity record.
        self.reset()
        self.quantity(self.model[WATER], 1, 0)
        self.rejected()

        # An oil quantity record on something that is not a tank at all.
        self.reset()
        self.quantity(self.model[STOREY], 1, 0)
        self.rejected()
        self.reset()
        self.quantity(self.model[BUILDING], 1, 0)
        self.rejected()

        # An unlabelled tank typed as indoor fuel oil.
        for attribute in ("ElementType", "Name"):
            with self.subTest(attribute=attribute):
                self.reset()
                kind = self.model.createIfcTankType(
                    guid(900), None, None, None, None, None, None, None, None, "STORAGE"
                )
                setattr(kind, attribute, "IndoorFuelOil")
                self.model.createIfcRelDefinesByType(
                    guid(901), None, None, None, [self.model[WATER]], kind
                )
                self.rejected()

        # A type level oil quantity record that no occurrence shows.
        self.reset()
        definition = self.model.createIfcPropertySet(
            guid(900), None, "OregonOilQuantity", None, []
        )
        self.model.createIfcTankType(
            guid(901), None, None, None, None, [definition], None, None, None, "STORAGE"
        )
        self.rejected()

    def test_unresolved_storage_blocks_inventory(self):
        for name in ("IndoorFuelOil", "Fuel oil tank 3", "Tank", None):
            with self.subTest(name=name):
                self.reset()
                extra = self.tank(label=None)
                extra.Name = name
                self.contain(extra)
                self.rejected()

    def test_unrelated_tanks_are_ignored(self):
        kind = self.model.createIfcTankType(
            guid(900), None, "Cistern", None, None, None, None, None, None, "STORAGE"
        )
        self.model.createIfcRelDefinesByType(
            guid(901), None, None, None, [self.model[WATER]], kind
        )
        self.tank(number=902, kind="USERDEFINED", label="Propane")
        self.tank(number=903, kind="EXPANSION", label=None)
        self.assertEqual(self.run_adapter()["tankCount"], 2)

    def test_tank_relationships(self):
        # Typed tank.
        kind = self.model.createIfcTankType(
            guid(900), None, None, None, None, None, None, None, None, "STORAGE"
        )
        self.model.createIfcRelDefinesByType(
            guid(901), None, None, None, [self.model[TANK1]], kind
        )
        self.rejected()

        # Tank that is part of, or holds, an assembly.
        self.reset()
        self.model.createIfcRelAggregates(
            guid(900), None, None, None, self.model[TANK1], [self.model[WATER]]
        )
        self.rejected()
        self.reset()
        self.model.createIfcRelAggregates(
            guid(900), None, None, None, self.model[WATER], [self.model[TANK1]]
        )
        self.rejected()
        self.reset()
        self.model.createIfcRelNests(
            guid(900), None, None, None, self.model[TANK2], [self.model[TANK1]]
        )
        self.rejected()

        # Tank contained in a storey rather than directly in the building.
        self.reset()
        self.model[CONTAIN].RelatedElements = [self.model[TANK1]]
        self.contain(self.model[TANK2], STOREY)
        self.rejected()

        # Uncontained tank.
        self.reset()
        self.model[CONTAIN].RelatedElements = [self.model[TANK1]]
        self.rejected()

        # Doubly contained tank.
        self.reset()
        self.contain(self.model[TANK1])
        self.rejected()
        self.reset()
        self.contain(self.model[TANK1], STOREY)
        self.rejected()
        self.reset()
        self.model[CONTAIN].RelatedElements = [
            self.model[TANK1],
            self.model[TANK2],
            self.model[TANK1],
        ]
        self.rejected()

        # Extra spatial reference.
        self.reset()
        self.model.createIfcRelReferencedInSpatialStructure(
            guid(900), None, None, None, [self.model[TANK1]], self.model[STOREY]
        )
        self.rejected()

    def test_building_requirements(self):
        # A second building anywhere in the model.
        self.model.createIfcBuilding(
            guid(900),
            None,
            "ADU",
            None,
            None,
            None,
            None,
            None,
            "ELEMENT",
            None,
            None,
            None,
        )
        self.rejected()

        # A building part or complex rather than a whole building.
        for composition in ("PARTIAL", "COMPLEX"):
            with self.subTest(composition=composition):
                self.reset()
                self.model[BUILDING].CompositionType = composition
                self.rejected()

        # The survey nominated on something other than the building.
        self.reset()
        for other in (STOREY, TANK1, PROJECT):
            with self.subTest(other=other):
                self.rejected(building=other)

        # Building survey set missing, renamed, duplicated or shared.
        self.reset()
        self.model.remove(self.model[REL_PSET_BUILDING])
        self.rejected()
        self.reset()
        self.model[PSET_BUILDING].Name = "OregonOilStore"
        self.rejected()
        self.reset()
        self.model.createIfcRelDefinesByProperties(
            guid(900),
            None,
            None,
            None,
            [self.model[BUILDING]],
            self.model.createIfcPropertySet(
                guid(901), None, "OregonOilStorage", None, []
            ),
        )
        self.rejected()
        self.reset()
        self.model[REL_PSET_BUILDING].RelatedObjects = [
            self.model[BUILDING],
            self.model[STOREY],
        ]
        self.rejected()
        self.reset()
        self.model[PSET1].HasProperties = [
            self.model[PROP_BUILDING],
            self.model[STORED1],
            self.model[ERROR1],
        ]
        self.rejected()

    def test_tank_quantity_set_requirements(self):
        # Missing, renamed, duplicated or shared.
        self.model.remove(self.model[REL_PSET1])
        self.rejected()
        self.reset()
        self.model[PSET1].Name = "OregonOilCapacity"
        self.rejected()
        self.reset()
        self.quantity(self.model[TANK1], 1, 0)
        self.rejected()
        self.reset()
        self.model.remove(self.model[REL_PSET2])
        self.model.remove(self.model[PSET2])
        self.model[REL_PSET1].RelatedObjects = [self.model[TANK1], self.model[TANK2]]
        self.rejected()
        self.reset()
        self.model[PSET2].HasProperties = [
            self.model[REF2],
            self.model[STORED1],
            self.model[ERROR2],
        ]
        self.rejected()

        # An element quantity in place of the property record.
        self.reset()
        self.model.remove(self.model[REL_PSET1])
        self.model.remove(self.model[PSET1])
        self.model.createIfcRelDefinesByProperties(
            guid(900),
            None,
            None,
            None,
            [self.model[TANK1]],
            self.model.createIfcElementQuantity(
                guid(901),
                None,
                "OregonOilQuantity",
                None,
                None,
                [self.model.createIfcQuantityVolume("StoredMl", None, None, 1.0, None)],
            ),
        )
        self.rejected()

    def test_tank_quantity_schema(self):
        def swap(number, kind, value):
            self.model[number].NominalValue = self.value(kind, value)

        cases = {
            "other ref": lambda: swap(REF1, "IfcIdentifier", "PRIVATE-OIL-1"),
            "label ref": lambda: swap(REF1, "IfcLabel", "PRIVATE-OIL-0"),
            "second tank ref": lambda: swap(REF2, "IfcIdentifier", "PRIVATE-OIL-1"),
            "negative stored": lambda: swap(STORED1, "IfcInteger", -1),
            "negative error": lambda: swap(ERROR2, "IfcInteger", -1),
            "real stored": lambda: swap(STORED1, "IfcReal", 1000000.0),
            "volume stored": lambda: swap(STORED1, "IfcVolumeMeasure", 1.0),
            "count stored": lambda: swap(STORED1, "IfcCountMeasure", 1000000),
            "text stored": lambda: swap(STORED1, "IfcLabel", "1000000"),
            "boolean error": lambda: swap(ERROR1, "IfcBoolean", True),
            "real error": lambda: swap(ERROR1, "IfcReal", 0.0),
            "null stored": lambda: setattr(self.model[STORED1], "NominalValue", None),
            "null error": lambda: setattr(self.model[ERROR1], "NominalValue", None),
            "stored unit": lambda: setattr(self.model[STORED1], "Unit", self.model[5]),
            "capacity name": lambda: setattr(self.model[STORED1], "Name", "CapacityMl"),
            "case name": lambda: setattr(self.model[STORED1], "Name", "storedMl"),
            "unnamed": lambda: setattr(self.model[ERROR1], "Name", None),
            "no ref": lambda: setattr(
                self.model[PSET1],
                "HasProperties",
                [self.model[STORED1], self.model[ERROR1]],
            ),
            "no stored": lambda: setattr(
                self.model[PSET1],
                "HasProperties",
                [self.model[REF1], self.model[ERROR1]],
            ),
            "no error": lambda: setattr(
                self.model[PSET2],
                "HasProperties",
                [self.model[REF2], self.model[STORED2]],
            ),
            "extra capacity": lambda: setattr(
                self.model[PSET1],
                "HasProperties",
                [
                    *self.model[PSET1].HasProperties,
                    self.prop("CapacityMl", "IfcInteger", 2000000),
                ],
            ),
            "duplicate stored": lambda: setattr(
                self.model[PSET1],
                "HasProperties",
                [
                    *self.model[PSET1].HasProperties,
                    self.prop("StoredMl", "IfcInteger", 1),
                ],
            ),
            "case duplicate": lambda: setattr(
                self.model[PSET1],
                "HasProperties",
                [
                    *self.model[PSET1].HasProperties,
                    self.prop("storedml", "IfcInteger", 1),
                ],
            ),
            "enumerated stored": lambda: setattr(
                self.model[PSET1],
                "HasProperties",
                [
                    self.model[REF1],
                    self.model[ERROR1],
                    self.model.createIfcPropertyEnumeratedValue(
                        "StoredMl", None, [self.value("IfcInteger", 1)], None
                    ),
                ],
            ),
        }
        for label, change in cases.items():
            with self.subTest(label):
                self.reset()
                change()
                self.rejected()

    def test_duplicate_and_malformed_global_ids(self):
        for n in (
            BUILDING,
            PSET_BUILDING,
            REL_PSET_BUILDING,
            TANK1,
            PSET1,
            REL_PSET1,
            TANK2,
            CONTAIN,
        ):
            with self.subTest(duplicate=n):
                self.reset()
                self.model[n].GlobalId = guid(PROJECT)
                if n == TANK1:
                    self.entry["tanks"] = [guid(PROJECT), guid(TANK2)]
                self.rejected()

        for n in (BUILDING, TANK1, PSET2, REL_PSET2, CONTAIN):
            with self.subTest(malformed=n):
                self.reset()
                self.model[n].GlobalId = "not-a-valid-ifc-guid!"
                if n == TANK1:
                    self.entry["tanks"] = ["not-a-valid-ifc-guid!", guid(TANK2)]
                self.rejected()

        # Two listed tanks sharing one identifier.
        self.reset()
        self.model[TANK2].GlobalId = guid(TANK1)
        self.entry["tanks"] = [guid(TANK1)]
        self.rejected()


if __name__ == "__main__":
    unittest.main()
