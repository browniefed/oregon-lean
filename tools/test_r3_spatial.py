"""Direct tests of the reviewed R-3 spatial inventory on in-memory IFC4 models."""

import copy
import importlib.util
import unittest

from r3_spatial import inventory

BUILDING, BASEMENT, FIRST, SECOND, HOME_A, HOME_B, HALL, STUDIO, SPARE, OTHER = (
    f"{n:022}" for n in range(10, 101, 10)
)


class Interface(unittest.TestCase):
    def test_unsupported_arguments(self):
        for building in (None, {}, "IfcBuilding", object()):
            with self.subTest(building=building), self.assertRaisesRegex(
                ValueError, "IFC4 building"
            ):
                inventory(building, {}, {})
        with self.assertRaisesRegex(ValueError, "trace record"):
            inventory(None, {}, None)
        with self.assertRaisesRegex(ValueError, "reviewed spatial inventory"):
            inventory(None, [], {})


@unittest.skipUnless(
    importlib.util.find_spec("ifcopenshell"), "optional IFC dependency"
)
class ModelCase(unittest.TestCase):
    schema = "IFC4"

    def setUp(self):
        import ifcopenshell

        self.model = ifcopenshell.file(schema=self.schema)
        self.building = self.model.create_entity(
            "IfcBuilding", GlobalId=BUILDING, CompositionType="ELEMENT"
        )
        # Elevations deliberately disagree with the reviewed grade plane.
        self.basement = self.storey(BASEMENT, 3200.0)
        self.first = self.storey(FIRST, -400.0)
        self.second = self.storey(SECOND, 0.0)
        self.aggregate(self.building, self.second, self.basement, self.first)
        self.home_b = self.space(HOME_B, "USERDEFINED", "R3Dwelling")
        self.home_a = self.space(HOME_A, "USERDEFINED", "R3Dwelling")
        self.hall = self.space(HALL, "NOTDEFINED")
        self.studio = self.space(STUDIO, "USERDEFINED", "Studio")
        self.aggregate(self.first, self.home_b, self.hall)
        self.aggregate(self.second, self.home_a, self.studio)
        self.entry = {
            "stories": [FIRST, SECOND, BASEMENT],
            "aboveGrade": [SECOND, FIRST],
            "storiesConfirmed": True,
            "units": {HOME_B: "record/b", HOME_A: "record/a"},
            "unitsConfirmed": True,
        }

    def storey(self, guid, elevation=0.0, composition="ELEMENT"):
        return self.model.create_entity(
            "IfcBuildingStorey",
            GlobalId=guid,
            CompositionType=composition,
            Elevation=elevation,
        )

    def space(self, guid, kind, object_type=None, composition="ELEMENT"):
        return self.model.create_entity(
            "IfcSpace",
            GlobalId=guid,
            ObjectType=object_type,
            CompositionType=composition,
            PredefinedType=kind,
        )

    def aggregate(self, parent, *children):
        return self.model.create_entity(
            "IfcRelAggregates",
            GlobalId=f"rel{self.model.create_entity('IfcLabel', 'x').id():019}",
            RelatingObject=parent,
            RelatedObjects=list(children),
        )

    def rejected(self, problem, **changes):
        entry = copy.deepcopy(self.entry)
        for key, value in changes.items():
            if value is KeyError:
                del entry[key]
            else:
                entry[key] = value
        trace = {}
        with self.assertRaisesRegex(ValueError, problem):
            inventory(self.building, entry, trace)
        self.assertEqual(trace, {})


class Reviewed(ModelCase):
    def test_inventory(self):
        entry = copy.deepcopy(self.entry)
        entry["callerOwned"] = {"anything": 1}
        before = copy.deepcopy(entry)
        trace = {}
        stories, units = inventory(self.building, entry, trace)
        self.assertIs(type(stories), int)
        self.assertEqual(stories, 2)
        self.assertEqual(units, [self.home_a, self.home_b])
        self.assertTrue(all(unit.is_a("IfcSpace") for unit in units))
        self.assertEqual(entry, before)
        self.assertEqual(
            trace,
            {
                "stories": [BASEMENT, FIRST, SECOND],
                "aboveGrade": [FIRST, SECOND],
                "units": {
                    HOME_A: {
                        "step": self.home_a.id(),
                        "storey": SECOND,
                        "recordRef": "record/a",
                    },
                    HOME_B: {
                        "step": self.home_b.id(),
                        "storey": FIRST,
                        "recordRef": "record/b",
                    },
                },
                "otherSpaces": [HALL, STUDIO],
            },
        )

    def test_grade_is_reviewed_not_measured(self):
        for above in ([], [BASEMENT], [FIRST], [BASEMENT, FIRST, SECOND]):
            with self.subTest(above=above):
                self.entry["aboveGrade"] = above
                stories, units = inventory(self.building, self.entry, {})
                self.assertEqual(stories, len(above))
                self.assertEqual(len(units), 2)

    def test_site_parent_and_split_relationships(self):
        site = self.model.create_entity("IfcSite", GlobalId=OTHER)
        self.aggregate(site, self.building)
        third = self.storey(SPARE, 6400.0)
        self.aggregate(self.building, third)
        self.aggregate(third, self.space("extra-home", "USERDEFINED", "R3Dwelling"))
        self.entry["stories"].append(SPARE)
        self.entry["units"]["extra-home"] = "record/c"
        stories, units = inventory(self.building, self.entry, {})
        self.assertEqual(stories, 2)
        self.assertEqual(
            [unit.GlobalId for unit in units], sorted([HOME_A, HOME_B, "extra-home"])
        )

    def test_confirmations(self):
        for key, problem in (
            ("storiesConfirmed", "confirm the reviewed levels"),
            ("unitsConfirmed", "confirm the reviewed dwellings"),
        ):
            for value in (False, 1, "true", None, KeyError):
                with self.subTest(key=key, value=value):
                    self.rejected(problem, **{key: value})

    def test_stories(self):
        for value in (
            KeyError,
            None,
            (FIRST, SECOND, BASEMENT),
            {FIRST: 1, SECOND: 1, BASEMENT: 1},
            [FIRST, SECOND, BASEMENT, BASEMENT],
            [FIRST, SECOND, BASEMENT, ""],
            [FIRST, SECOND, BASEMENT, None],
            [FIRST, SECOND, 3],
        ):
            with self.subTest(value=value):
                self.rejected("list each level once", stories=value)
        for value in ([], [FIRST, SECOND], [FIRST, SECOND, BASEMENT, SPARE]):
            with self.subTest(value=value):
                self.rejected("account for every level", stories=value, aboveGrade=[])

    def test_above_grade(self):
        for value in (
            KeyError,
            None,
            2,
            (FIRST,),
            {FIRST},
            [FIRST, FIRST],
            [FIRST, ""],
            [FIRST, None],
        ):
            with self.subTest(value=value):
                self.rejected("list each above-grade level once", aboveGrade=value)
        for value in ([SPARE], [FIRST, HOME_A], [BUILDING]):
            with self.subTest(value=value):
                self.rejected("among the listed levels", aboveGrade=value)

    def test_unit_records(self):
        for value in (KeyError, None, [HOME_A, HOME_B], {HOME_A: "a", "": "b"}):
            with self.subTest(value=value):
                self.rejected("dwelling records by identifier", units=value)
        self.rejected("dwelling records by identifier", units={HOME_A: "a", 7: "b"})
        for value in (
            {},
            {HOME_A: "a"},
            {HOME_A: "a", HOME_B: "b", HALL: "c"},
            {HOME_A: "a", HOME_B: "b", STUDIO: "c"},
            {HOME_A: "a", SPARE: "b"},
            {HOME_A: "a", HOME_B.lower() + " ": "b"},
        ):
            with self.subTest(value=value):
                self.rejected("every dwelling exactly once", units=value)
        for ref in ("", "  ", None, 4, ["record/b"], "record/a"):
            with self.subTest(ref=ref):
                self.rejected(
                    "its own record reference", units={HOME_A: "record/a", HOME_B: ref}
                )


class Decomposition(ModelCase):
    def test_building(self):
        self.building.CompositionType = "PARTIAL"
        self.rejected("ambiguous building decomposition")
        self.building.CompositionType = None
        self.rejected("ambiguous building decomposition")

    def test_building_within_building(self):
        whole = self.model.create_entity(
            "IfcBuilding", GlobalId=OTHER, CompositionType="COMPLEX"
        )
        self.aggregate(whole, self.building)
        self.rejected("nested building decomposition")

    def test_building_with_two_parents(self):
        for guid in (OTHER, SPARE):
            self.aggregate(
                self.model.create_entity("IfcSite", GlobalId=guid), self.building
            )
        self.rejected("ambiguous building decomposition")

    def test_no_levels(self):
        import ifcopenshell

        self.model = ifcopenshell.file(schema="IFC4")
        self.building = self.model.create_entity(
            "IfcBuilding", GlobalId=BUILDING, CompositionType="ELEMENT"
        )
        self.rejected("aggregate the building's levels")

    def test_level_composition(self):
        for composition in ("COMPLEX", "PARTIAL", None):
            with self.subTest(composition=composition):
                self.first.CompositionType = composition
                self.rejected("only whole levels")

    def test_space_directly_in_building(self):
        self.aggregate(self.building, self.space(SPARE, "USERDEFINED", "R3Dwelling"))
        self.rejected("only whole levels")

    def test_level_shared_with_another_building(self):
        other = self.model.create_entity(
            "IfcBuilding", GlobalId=OTHER, CompositionType="ELEMENT"
        )
        self.aggregate(other, self.first)
        self.rejected("ambiguous spatial decomposition")

    def test_level_within_level(self):
        self.aggregate(self.first, self.storey(SPARE, composition="PARTIAL"))
        self.rejected("only whole spaces")
        self.setUp()
        self.aggregate(self.first, self.storey(SPARE))
        self.rejected("only whole spaces")

    def test_nested_spaces(self):
        self.aggregate(self.hall, self.space(SPARE, "USERDEFINED", "R3Dwelling"))
        self.rejected("nested spaces")
        self.setUp()
        self.aggregate(self.home_a, self.space(SPARE, "NOTDEFINED"))
        self.rejected("nested spaces")

    def test_space_composition(self):
        for space in (self.home_a, self.hall):
            for composition in ("COMPLEX", "PARTIAL", None):
                with self.subTest(space=space.GlobalId, composition=composition):
                    space.CompositionType = composition
                    self.rejected("only whole spaces")
            space.CompositionType = "ELEMENT"

    def test_space_on_two_levels(self):
        self.aggregate(self.basement, self.home_a)
        self.rejected("ambiguous spatial decomposition")

    def test_repeated_relationship(self):
        self.aggregate(self.first, self.hall)
        self.rejected("repeated spatial decomposition")

    def test_nesting_relationships(self):
        for parent, child in (
            (self.building, self.space(SPARE, "USERDEFINED", "R3Dwelling")),
            (self.first, self.space(OTHER, "NOTDEFINED")),
            (self.home_a, self.hall),
        ):
            with self.subTest(parent=parent.GlobalId):
                rel = self.model.create_entity(
                    "IfcRelNests",
                    GlobalId="nest",
                    RelatingObject=parent,
                    RelatedObjects=[child],
                )
                self.rejected("nested spatial decomposition")
                self.model.remove(rel)
        inventory(self.building, self.entry, {})

    def test_contained_spaces(self):
        loose = self.space(SPARE, "USERDEFINED", "R3Dwelling")
        for host in (self.building, self.first, self.hall):
            with self.subTest(host=host.GlobalId):
                rel = self.model.create_entity(
                    "IfcRelContainedInSpatialStructure",
                    GlobalId="contained",
                    RelatingStructure=host,
                    RelatedElements=[loose],
                )
                self.rejected("outside the aggregation tree")
                self.model.remove(rel)

    def test_contained_products_are_not_spaces(self):
        self.model.create_entity(
            "IfcRelContainedInSpatialStructure",
            GlobalId="contained",
            RelatingStructure=self.first,
            RelatedElements=[self.model.create_entity("IfcWall", GlobalId=SPARE)],
        )
        self.assertEqual(inventory(self.building, self.entry, {})[0], 2)


class Identity(ModelCase):
    def test_level_identifiers(self):
        for guid in (BASEMENT, "", None, FIRST + " "):
            with self.subTest(guid=guid):
                self.first.GlobalId = guid
                self.rejected("distinct level identifiers")

    def test_dwelling_identifiers(self):
        for guid in (HOME_A, "", None, " " + HOME_B):
            with self.subTest(guid=guid):
                self.home_b.GlobalId = guid
                self.rejected("distinct dwelling identifiers")

    def test_duplicate_units_cannot_share_a_record(self):
        self.home_b.GlobalId = HOME_A
        self.rejected("distinct dwelling identifiers", units={HOME_A: "record/a"})

    def test_classification(self):
        for kind, object_type in (
            ("NOTDEFINED", "R3Dwelling"),
            ("INTERNAL", "R3Dwelling"),
            (None, "R3Dwelling"),
            ("USERDEFINED", "r3dwelling"),
            ("USERDEFINED", " R3Dwelling"),
            ("NOTDEFINED", "R3DWELLING "),
        ):
            with self.subTest(kind=kind, object_type=object_type):
                self.hall.PredefinedType = kind
                self.hall.ObjectType = object_type
                self.rejected("USERDEFINED R3Dwelling space")

    def test_ordinary_rooms(self):
        for kind, object_type in (
            ("USERDEFINED", None),
            ("USERDEFINED", "R3DwellingGarage"),
            ("INTERNAL", "Dwelling"),
            (None, None),
        ):
            with self.subTest(kind=kind, object_type=object_type):
                self.hall.PredefinedType = kind
                self.hall.ObjectType = object_type
                trace = {}
                self.assertEqual(
                    inventory(self.building, self.entry, trace)[1],
                    [self.home_a, self.home_b],
                )
                self.assertEqual(trace["otherSpaces"], [HALL, STUDIO])

    def test_no_dwellings(self):
        for home in (self.home_a, self.home_b):
            home.ObjectType = "Studio"
        self.rejected("identify the reviewed dwellings", units={})


class OtherSchema(ModelCase):
    schema = "IFC2X3"

    def setUp(self):
        import ifcopenshell

        self.model = ifcopenshell.file(schema=self.schema)
        self.building = self.model.create_entity(
            "IfcBuilding", GlobalId=BUILDING, CompositionType="ELEMENT"
        )
        self.entry = {}

    def test_rejected(self):
        self.rejected("IFC4 building")


if __name__ == "__main__":
    unittest.main()
