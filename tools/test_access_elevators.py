"""Direct checks of reviewed elevator presence on the access scope fixture."""

import hashlib
import importlib.util
import json
import unittest
from pathlib import Path

from access_elevators import evidence

MODEL = Path(__file__).parent / "fixtures/building/access-scope.ifc"


@unittest.skipUnless(
    importlib.util.find_spec("ifcopenshell"), "optional IFC dependency"
)
class Elevators(unittest.TestCase):
    def setUp(self):
        import ifcopenshell

        self.model = ifcopenshell.open(str(MODEL))
        self.building, self.lift, self.containment = (
            self.model[100],
            self.model[120],
            self.model[121],
        )
        self.manifest = json.loads(MODEL.with_suffix(".json").read_text())
        self.entry = self.manifest["accessScopeReviews"][self.building.GlobalId]

    def create(self, kind, **attrs):
        import ifcopenshell

        return self.model.create_entity(kind, GlobalId=ifcopenshell.guid.new(), **attrs)

    def aggregate(self, parent, child):
        return self.create(
            "IfcRelAggregates", RelatingObject=parent, RelatedObjects=[child]
        )

    def assign(self, kind="IfcTransportElementType", designation="ELEVATOR"):
        assigned = self.create(kind, PredefinedType=designation)
        self.create(
            "IfcRelDefinesByType", RelatingType=assigned, RelatedObjects=[self.lift]
        )
        return assigned

    def rejected(self, **changes):
        trace = {"scope": True}
        with self.assertRaises(ValueError):
            evidence(self.building, {**self.entry, **changes}, trace)
        self.assertEqual(trace, {"scope": True})

    def test_building_elevator(self):
        self.assertEqual(
            hashlib.sha256(MODEL.read_bytes()).hexdigest(), self.manifest["sha256"]
        )
        self.assertNotIn(
            "ElevatorProvided", [p.Name for p in self.model[101].HasProperties]
        )
        trace = {}
        self.assertIs(evidence(self.building, self.entry, trace), True)
        self.assertEqual(
            trace["elevators"],
            {self.lift.GlobalId: {"step": 120, "container": self.building.GlobalId}},
        )

    @unittest.skipUnless(importlib.util.find_spec("pytest"), "EXPRESS requires pytest")
    def test_express(self):
        import ifcopenshell.validate

        logger = ifcopenshell.validate.json_logger()
        ifcopenshell.validate.validate(self.model, logger, express_rules=True)
        self.assertEqual(logger.statements, [])

    def test_explicit_review(self):
        guid = self.lift.GlobalId
        for refs in (
            None,
            [],
            guid,
            (guid,),
            [guid, guid],
            [" "],
            [1],
            [{}],
            [guid + " "],
        ):
            with self.subTest(refs=refs):
                self.rejected(elevators=refs)
        for flag in (False, 1, "true", None):
            with self.subTest(flag=flag):
                self.rejected(elevatorsConfirmed=flag)
        for key in ("elevators", "elevatorsConfirmed"):
            with self.subTest(key=key), self.assertRaises(ValueError):
                evidence(
                    self.building, {k: v for k, v in self.entry.items() if k != key}, {}
                )

    def test_invalid_arguments(self):
        for args in (
            (None, self.entry, {}),
            (self.lift, self.entry, {}),
            (self.building, [], {}),
            (self.building, self.entry, None),
        ):
            with self.subTest(args=args), self.assertRaises(ValueError):
                evidence(*args)

    def test_all_listed_occurrences_must_match(self):
        other = self.create("IfcTransportElement", PredefinedType="ELEVATOR")
        self.containment.RelatedElements = [self.lift, other]
        self.assertIs(evidence(self.building, self.entry, {}), True)
        self.entry["elevators"].append(other.GlobalId)
        trace = {}
        self.assertIs(evidence(self.building, self.entry, trace), True)
        self.assertEqual(set(trace["elevators"]), set(self.entry["elevators"]))
        other.PredefinedType = "ESCALATOR"
        self.rejected()
        self.rejected(elevators=[self.lift.GlobalId, self.model[200].GlobalId])
        self.rejected(elevators=[self.lift.GlobalId, "0" * 22])

    def test_duplicate_model_guid(self):
        self.create("IfcTransportElement", PredefinedType="ELEVATOR").GlobalId = (
            self.lift.GlobalId
        )
        self.rejected()

    def test_name_and_object_type_are_insufficient(self):
        self.lift.ObjectType = "ELEVATOR"
        for kind in (None, "NOTDEFINED", "USERDEFINED", "ESCALATOR"):
            with self.subTest(kind=kind):
                self.lift.PredefinedType = kind
                self.rejected()

    def test_type_designation_and_conflicts(self):
        assigned = self.assign()
        self.assertIs(evidence(self.building, self.entry, {}), True)
        self.lift.PredefinedType = None
        self.assertIs(evidence(self.building, self.entry, {}), True)
        self.lift.PredefinedType = "ESCALATOR"
        self.rejected()
        self.lift.PredefinedType = "ELEVATOR"
        assigned.PredefinedType = "ESCALATOR"
        self.rejected()

    def test_wrong_type_class(self):
        self.assign("IfcDoorType", "DOOR")
        self.rejected()

    def test_ambiguous_type(self):
        self.assign()
        self.assign()
        self.rejected()

    def test_missing_or_wrong_building(self):
        self.containment.RelatingStructure = self.model[200]
        self.rejected()
        self.model.remove(self.containment)
        self.rejected()

    def test_two_containers(self):
        self.create(
            "IfcRelContainedInSpatialStructure",
            RelatingStructure=self.model[200],
            RelatedElements=[self.lift],
        )
        self.rejected()

    def test_space_with_competing_containment(self):
        space = self.create("IfcSpace")
        self.aggregate(self.building, space)
        self.containment.RelatingStructure = space
        self.create(
            "IfcRelContainedInSpatialStructure",
            RelatingStructure=self.model[200],
            RelatedElements=[space],
        )
        self.rejected()

    def test_storey_and_space_paths(self):
        storey = self.create("IfcBuildingStorey")
        space = self.create("IfcSpace")
        self.containment.RelatingStructure = storey
        self.rejected()
        levels = self.aggregate(self.building, storey)
        self.assertIs(evidence(self.building, self.entry, {}), True)
        self.containment.RelatingStructure = space
        rooms = self.aggregate(storey, space)
        self.assertIs(evidence(self.building, self.entry, {}), True)
        levels.RelatingObject = self.model[200]
        self.rejected()
        rooms.RelatingObject = self.building
        self.assertIs(evidence(self.building, self.entry, {}), True)
        self.aggregate(self.model[200], space)
        self.rejected()
