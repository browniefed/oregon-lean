"""IFC4 play area inventory, geometry and interval tests, independent of Lean."""

import importlib.util
import json
import unittest

if __package__:
    from .park_play_ifc import play_areas
    from .test_park_lot_ifc import STEP as LOT_STEP
    from .test_park_lot_ifc import guid, rectangle
else:
    from park_play_ifc import play_areas
    from test_park_lot_ifc import STEP as LOT_STEP
    from test_park_lot_ifc import guid, rectangle


# Reuse the lot project's site, containment and rotated placement.
STEP = (
    LOT_STEP.partition("#20=")[0]
    + f"""
{rectangle(20, "ParkPlayArea", (0, 1000, 0, 1000))}
{rectangle(30, "ParkPlayArea", (2000, 5000, 0, 2000))}
{rectangle(40, "ParkPlayArea", (0, 6000, 0, 4000), 13)}
ENDSEC;
END-ISO-10303-21;
"""
)
ENTRY = {
    "playAreasConfirmed": True,
    "playAreas": [guid(20), guid(30), guid(40)],
    "areaErrorMm2": 10,
}


@unittest.skipUnless(
    importlib.util.find_spec("ifcopenshell"), "optional IFC dependency"
)
class ParkPlay(unittest.TestCase):
    def setUp(self):
        import ifcopenshell

        ifcopenshell.get_log()
        self.model = ifcopenshell.file.from_string(STEP)
        self.assertFalse(ifcopenshell.get_log())
        self.site = self.model[10]
        self.trace = {"existing": True}

    def measure(self, **changes):
        return play_areas(self.site, dict(ENTRY, **changes), self.trace)

    def rejected(self, entry=ENTRY):
        trace = {"existing": True}
        with self.assertRaises(ValueError):
            play_areas(self.site, entry, trace)
        self.assertEqual(trace, {"existing": True})

    def test_schema(self):
        import ifcopenshell.validate

        logger = ifcopenshell.validate.json_logger()
        ifcopenshell.validate.validate(
            self.model, logger, express_rules=bool(importlib.util.find_spec("pytest"))
        )
        self.assertEqual(logger.statements, [])

    def test_rotated_and_reordered(self):
        expected = {
            "smallestMm2": {"value": 1000000, "error": 11},
            "totalMm2": {"value": 31000000, "error": 31},
        }
        self.assertEqual(self.measure(), expected)
        self.assertEqual(
            self.trace["rectanglesMm"][guid(40)], ["10000", "14000", "5000", "11000"]
        )
        self.assertTrue(self.trace["existing"])
        json.dumps(self.trace)
        self.model[8].RelativePlacement = self.model[14]
        self.model[12].RelatedElements = [self.model[i] for i in (40, 20, 30)]
        self.model[23].Points = list(reversed(self.model[23].Points))
        self.assertEqual(self.measure(playAreas=ENTRY["playAreas"][::-1]), expected)

    def test_metres_and_zero_additional_error(self):
        self.model[5].Prefix = None
        for point in self.model.by_type("IfcCartesianPoint"):
            point.Coordinates = [v / 1000 for v in point.Coordinates]
        self.assertEqual(
            self.measure(areaErrorMm2=0),
            {
                "smallestMm2": {"value": 1000000, "error": 5},
                "totalMm2": {"value": 31000000, "error": 35},
            },
        )

    def test_one_fractional_area(self):
        self.model[12].RelatedElements = [self.model[20]]
        for i in (25, 26):
            _, y, z = self.model[i].Coordinates
            self.model[i].Coordinates = (1000.00075, y, z)
        reading = {"value": 1000001, "error": 11}
        self.assertEqual(
            self.measure(playAreas=[guid(20)]),
            {"smallestMm2": reading, "totalMm2": reading},
        )

    def test_minimum_can_switch(self):
        self.model[2].Precision = 0.1
        # A longer perimeter makes the 1,000,100 mm² rectangle's lower bound
        # smaller than the 1,000,000 mm² square's lower bound.
        self.model[35].Coordinates = (12000.0, 0.0, 0.0)
        self.model[36].Coordinates = (12000.0, 100.01, 0.0)
        self.model[37].Coordinates = (2000.0, 100.01, 0.0)
        smallest = self.measure()["smallestMm2"]
        self.assertEqual(smallest["value"], 1000000)
        self.assertLessEqual(smallest["value"] - smallest["error"], 998070)
        self.assertGreaterEqual(smallest["value"] + smallest["error"], 1000411)

    def test_overlap_touching_and_uncertain_gap(self):
        self.model[2].Precision = 0.5
        # After rotation the third rectangle starts at x - 4000. The second
        # ends at 5000, with up to half a millimetre of error on each edge.
        for x, y in ((8000.0, 0.0), (9000.0, 0.0), (9000.9, 0.0), (9000.0, 2000.0)):
            with self.subTest(x=x, y=y):
                self.model[15].Coordinates = (x, y, 0.0)
                self.rejected()
        for x, y in ((9001.1, 0.0), (8000.0, 2001.1)):
            self.model[15].Coordinates = (x, y, 0.0)
            self.assertEqual(self.measure()["totalMm2"]["value"], 31000000)

    def test_manifest(self):
        for key in ENTRY:
            with self.subTest(missing=key):
                self.rejected({k: v for k, v in ENTRY.items() if k != key})
        ids = ENTRY["playAreas"]
        for key, values in (
            ("playAreasConfirmed", (False, 1, "true")),
            (
                "playAreas",
                (
                    [],
                    None,
                    guid(20),
                    tuple(ids),
                    ids[:2],
                    [*ids, ids[0]],
                    [*ids, guid(99)],
                    [*ids, guid(10)],
                    [{}],
                ),
            ),
            ("areaErrorMm2", (-1, True, False, 1.0, "1", None)),
            ("smallestMm2", (None, 0, {"value": 42, "error": 0})),
            ("totalMm2", (0,)),
            ("areasMm2", ([1, 2, 3],)),
        ):
            for value in values:
                with self.subTest(key=key, value=value):
                    self.rejected(dict(ENTRY, **{key: value}))

    def test_direct_inventory_and_ids(self):
        model = self.model
        for members in ((20, 30), (20, 30, 40, 40), (20, 20, 40)):
            model[12].RelatedElements = [model[i] for i in members]
            self.rejected()
        model[12].RelatedElements = [model[20], model[30], model[40]]
        for role in (None, "Unknown", "ParkLotBoundary"):
            model[20].ObjectType = role
            self.rejected()
        model[20].ObjectType = "ParkPlayArea"
        model[20].GlobalId = "4" + "1" * 21
        self.rejected(dict(ENTRY, playAreas=[model[20].GlobalId, guid(30), guid(40)]))
        model[20].GlobalId = guid(20)
        proxy = model.create_entity(
            "IfcBuildingElementProxy", GlobalId=guid(50), ObjectType="ParkPlayArea"
        )
        model[12].RelatedElements = [model[20], model[30], model[40], proxy]
        self.rejected()
        model[12].RelatedElements = [model[20], model[30], model[40]]
        for duplicate in (10, 20):
            proxy.GlobalId = guid(duplicate)
            self.rejected()

    def test_complete_across_containment_links(self):
        model = self.model
        model[12].RelatedElements = [model[20], model[30]]
        link = model.create_entity(
            "IfcRelContainedInSpatialStructure",
            GlobalId=guid(50),
            RelatingStructure=self.site,
            RelatedElements=[model[40]],
        )
        self.assertEqual(self.measure()["totalMm2"]["value"], 31000000)
        self.rejected(dict(ENTRY, playAreas=[guid(20), guid(30)]))
        link.RelatedElements = [model[40], model[20]]
        self.rejected()

    def test_ambiguous_associations(self):
        model = self.model
        other = model.create_entity("IfcSite", GlobalId=guid(50))
        for relation in (
            "IfcRelContainedInSpatialStructure",
            "IfcRelReferencedInSpatialStructure",
        ):
            link = model.create_entity(
                relation, RelatingStructure=other, RelatedElements=[model[20]]
            )
            self.rejected()
            model.remove(link)
        kind = model.create_entity("IfcBuildingElementProxyType")
        for target in (10, 20):
            link = model.create_entity(
                "IfcRelDefinesByType", RelatedObjects=[model[target]], RelatingType=kind
            )
            self.rejected()
            model.remove(link)
        model.create_entity(
            "IfcRelNests", RelatingObject=model[20], RelatedObjects=[model[30]]
        )
        self.rejected()

    def test_site_project_and_geometry(self):
        model = self.model
        with self.assertRaises(ValueError):
            play_areas(model[20], ENTRY, {})
        for number, prop, value in (
            (10, "CompositionType", "COMPLEX"),
            (10, "Representation", model[21]),
            (10, "ObjectPlacement", None),
            (2, "Precision", None),
            (2, "Precision", 500.0),
            (5, "Prefix", "CENTI"),
            (13, "PlacementRelTo", model[13]),
            (15, "Coordinates", (14000.0, 5000.0, 0.01)),
            (17, "DirectionRatios", (1.0, 1.0, 0.0)),
            (20, "Representation", None),
            (21, "Representations", [model[22], model[32]]),
            (22, "RepresentationIdentifier", "Body"),
            (23, "Points", model[23].Points[:-1]),
            (24, "Coordinates", (1.0, 0.0, 0.0)),
        ):
            with self.subTest(number=number, prop=prop, value=value):
                original = getattr(model[number], prop)
                setattr(model[number], prop, value)
                self.rejected()
                setattr(model[number], prop, original)


if __name__ == "__main__":
    unittest.main()
