"""Reviewed street and dwelling space boundaries, independent of Lean."""

import importlib.util
import json
import unittest

if __package__:
    from .park_extent_ifc import dimensions
    from .test_park_lot_ifc import STEP as LOT_STEP
    from .test_park_lot_ifc import guid, rectangle
else:
    from park_extent_ifc import dimensions
    from test_park_lot_ifc import STEP as LOT_STEP
    from test_park_lot_ifc import guid, rectangle


STEP = (
    LOT_STEP.partition("#20=")[0].replace("(#20,#30,#40)", "(#20)")
    + rectangle(20, "ParkStreetBoundary", (0, 6000, 0, 4000), 13)
    + "ENDSEC;\nEND-ISO-10303-21;\n"
)
ENTRY = {
    "boundary": guid(20),
    "boundaryConfirmed": True,
    "widthAxis": "X",
    "distanceErrorUm": 10,
}


@unittest.skipUnless(
    importlib.util.find_spec("ifcopenshell"), "optional IFC dependency"
)
class ParkExtent(unittest.TestCase):
    def setUp(self):
        import ifcopenshell

        ifcopenshell.get_log()
        self.model = ifcopenshell.file.from_string(STEP)
        self.assertFalse(ifcopenshell.get_log())
        self.site = self.model[10]
        self.trace = {"existing": True}

    def measure(self, kind="street", **changes):
        return dimensions(self.site, dict(ENTRY, **changes), self.trace, kind)

    def rejected(self, entry=ENTRY, kind="street"):
        trace = {"existing": True}
        with self.assertRaises(ValueError):
            dimensions(self.site, entry, trace, kind)
        self.assertEqual(trace, {"existing": True})

    def test_schema(self):
        import ifcopenshell.validate

        logger = ifcopenshell.validate.json_logger()
        ifcopenshell.validate.validate(
            self.model, logger, express_rules=bool(importlib.util.find_spec("pytest"))
        )
        self.assertEqual(logger.statements, [])

    def test_world_axes_and_roles(self):
        short = {"value": 4000000, "error": 11}
        long = {"value": 6000000, "error": 11}
        self.assertEqual(self.measure(), {"widthUm": short, "lengthUm": long})
        self.assertEqual(
            self.trace["rectanglesMm"][guid(20)], ["10000", "14000", "5000", "11000"]
        )
        self.assertEqual(self.trace["widthAxis"], "X")
        self.assertTrue(self.trace["existing"])
        json.dumps(self.trace)
        self.rejected(kind="space")
        self.model[20].ObjectType = "ParkSpaceBoundary"
        self.rejected()
        self.model[23].Points = list(reversed(self.model[23].Points))
        self.assertEqual(
            self.measure("space", widthAxis="Y"), {"widthUm": long, "lengthUm": short}
        )
        self.assertEqual(self.trace["widthAxis"], "Y")
        self.model[8].RelativePlacement = self.model[14]
        self.assertEqual(self.measure("space"), {"widthUm": long, "lengthUm": short})

    def test_metres_and_conversion_allowance(self):
        self.model[5].Prefix = None
        for point in self.model.by_type("IfcCartesianPoint"):
            point.Coordinates = [n / 1000 for n in point.Coordinates]
        # Two 1 µm endpoint tolerances plus a positive conversion allowance.
        self.assertEqual(
            self.measure(distanceErrorUm=0),
            {
                "widthUm": {"value": 4000000, "error": 3},
                "lengthUm": {"value": 6000000, "error": 3},
            },
        )

    def test_fractional_rounding_both_directions(self):
        self.model[2].Precision = 0.00035
        for i in (25, 26, 27):
            x, y, z = self.model[i].Coordinates
            self.model[i].Coordinates = (
                6000.0004 if x else x,
                4000.0008 if y else y,
                z,
            )
        # Rounding adds 0.2 or 0.4 µm to the two edges' combined 0.7 µm.
        self.assertEqual(
            self.measure(),
            {
                "widthUm": {"value": 4000001, "error": 11},
                "lengthUm": {"value": 6000000, "error": 12},
            },
        )

    def test_review_and_overrides(self):
        for kind in ("lot", "Street", None, []):
            self.rejected(kind=kind)
        for key in ENTRY:
            with self.subTest(missing=key):
                self.rejected({k: v for k, v in ENTRY.items() if k != key})
        for key, values in (
            ("boundary", (None, "", [], guid(10), guid(99))),
            ("boundaryConfirmed", (False, 1, "true")),
            ("widthAxis", (None, "x", "localX", "Z", 0)),
            ("distanceErrorUm", (-1, True, False, 1.0, "1", None)),
            ("widthUm", (None, 0, {"value": 1, "error": 0})),
            ("lengthUm", (0,)),
            ("widthErrorUm", (1,)),
        ):
            for value in values:
                with self.subTest(key=key, value=value):
                    self.rejected(dict(ENTRY, **{key: value}))

    def test_direct_inventory_and_ids(self):
        model = self.model
        marker = model[20]
        extra = model.create_entity("IfcAnnotation", GlobalId=guid(30))
        for role in ("ParkStreetBoundary", "ParkSpaceBoundary", "Other", None):
            extra.ObjectType = role
            model[12].RelatedElements = [marker, extra]
            self.rejected()
        proxy = model.create_entity(
            "IfcBuildingElementProxy",
            GlobalId=guid(40),
            ObjectType="ParkStreetBoundary",
        )
        for members in ([proxy], [marker, proxy], [marker, marker], [extra]):
            model[12].RelatedElements = members
            self.rejected()
        model[12].RelatedElements = [marker]
        for duplicate in (10, 20):
            extra.GlobalId = guid(duplicate)
            self.rejected()
        extra.GlobalId = guid(30)
        marker.GlobalId = "4" + "1" * 21
        self.rejected(dict(ENTRY, boundary=marker.GlobalId))

    def test_conflicting_associations(self):
        model = self.model
        other = model.create_entity("IfcSite", GlobalId=guid(30))
        for relation in (
            "IfcRelContainedInSpatialStructure",
            "IfcRelReferencedInSpatialStructure",
        ):
            for site in (self.site, other):
                link = model.create_entity(
                    relation, RelatingStructure=site, RelatedElements=[model[20]]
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
            "IfcRelNests", RelatingObject=other, RelatedObjects=[model[20]]
        )
        self.rejected()

    def test_site_project_and_geometry(self):
        model = self.model
        with self.assertRaises(ValueError):
            dimensions(model[20], ENTRY, {}, "street")
        for number, prop, value in (
            (10, "CompositionType", "COMPLEX"),
            (10, "Representation", model[21]),
            (10, "ObjectPlacement", None),
            (2, "Precision", None),
            (2, "Precision", 2000.0),
            (5, "Prefix", "CENTI"),
            (13, "PlacementRelTo", model[13]),
            (17, "DirectionRatios", (1.0, 1.0, 0.0)),
            (20, "ObjectPlacement", None),
            (20, "Representation", None),
            (22, "RepresentationIdentifier", "Body"),
            (23, "Points", model[23].Points[:-1]),
            (24, "Coordinates", (1.0, 0.0, 0.0)),
            (25, "Coordinates", (6000.0, 0.0, 1.0)),
        ):
            with self.subTest(number=number, prop=prop, value=value):
                original = getattr(model[number], prop)
                setattr(model[number], prop, value)
                self.rejected()
                setattr(model[number], prop, original)


if __name__ == "__main__":
    unittest.main()
