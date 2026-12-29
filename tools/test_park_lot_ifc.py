"""Reusable IFC4 lot survey with a rotated accessory overlapping the dwelling."""

import importlib.util
import json
import unittest
from copy import deepcopy

if __package__:
    from .park_lot_ifc import lot_areas
else:
    from park_lot_ifc import lot_areas


def guid(number):
    return f"{number:022d}"


SITE = guid(10)
ENTRY = {
    "lotAndFootprintsConfirmed": True,
    "lotBoundary": guid(20),
    "dwellingFootprints": [guid(30)],
    "accessoryFootprints": [guid(40)],
    "lotErrorMm2": 100,
    "occupiedErrorMm2": 200,
}


def rectangle(number, role, bounds, placement=8):
    """Emit the occurrence, shape and four reused corners at #number through #number+7."""
    n = number
    x0, x1, y0, y1 = bounds
    points = [(x0, y0), (x1, y0), (x1, y1), (x0, y1)]
    return f"""#{n}=IFCANNOTATION('{guid(n)}',$,'Survey',$,'{role}',#{placement},#{n + 1});
#{n + 1}=IFCPRODUCTDEFINITIONSHAPE($,$,(#{n + 2}));
#{n + 2}=IFCSHAPEREPRESENTATION(#2,'Axis','Curve3D',(#{n + 3}));
#{n + 3}=IFCPOLYLINE((#{n + 4},#{n + 5},#{n + 6},#{n + 7},#{n + 4}));
""" + "".join(
        f"#{i}=IFCCARTESIANPOINT(({float(x)},{float(y)},0.));\n"
        for i, (x, y) in enumerate(points, n + 4)
    )


STEP = f"""ISO-10303-21;
HEADER;
FILE_DESCRIPTION(('ViewDefinition [DesignTransferView]'),'2;1');
FILE_NAME('park-lot.ifc','2026-12-28T00:00:00',('Oregon Lean'),('Oregon Lean'),'Oregon Lean','Oregon Lean','');
FILE_SCHEMA(('IFC4'));
ENDSEC;
DATA;
#1=IFCPROJECT('{guid(1)}',$,'Lot survey',$,$,$,$,(#2),#3);
#2=IFCGEOMETRICREPRESENTATIONCONTEXT($,'Model',3,1.E-6,#4,$);
#3=IFCUNITASSIGNMENT((#5,#7));
#4=IFCAXIS2PLACEMENT3D(#6,$,$);
#5=IFCSIUNIT(*,.LENGTHUNIT.,.MILLI.,.METRE.);
#6=IFCCARTESIANPOINT((0.,0.,0.));
#7=IFCSIUNIT(*,.AREAUNIT.,$,.SQUARE_METRE.);
#8=IFCLOCALPLACEMENT($,#4);
#10=IFCSITE('{SITE}',$,'Reviewed lot',$,$,#8,$,$,.ELEMENT.,$,$,$,$,$);
#11=IFCRELAGGREGATES('{guid(11)}',$,$,$,#1,(#10));
#12=IFCRELCONTAINEDINSPATIALSTRUCTURE('{guid(12)}',$,$,$,(#20,#30,#40),#10);
#13=IFCLOCALPLACEMENT(#8,#14);
#14=IFCAXIS2PLACEMENT3D(#15,#16,#17);
#15=IFCCARTESIANPOINT((14000.,5000.,0.));
#16=IFCDIRECTION((0.,0.,1.));
#17=IFCDIRECTION((0.,1.,0.));
{rectangle(20, "ParkLotBoundary", (0, 20000, 0, 15000))}
{rectangle(30, "ParkDwellingFootprint", (2000, 12000, 2000, 9000))}
{rectangle(40, "ParkAccessoryFootprint", (0, 6000, 0, 4000), 13)}
ENDSEC;
END-ISO-10303-21;
"""


@unittest.skipUnless(
    importlib.util.find_spec("ifcopenshell"), "optional IFC dependency"
)
class ParkLot(unittest.TestCase):
    def setUp(self):
        import ifcopenshell

        ifcopenshell.get_log()
        self.model = ifcopenshell.file.from_string(STEP)
        self.assertFalse(ifcopenshell.get_log())
        self.entry = deepcopy(ENTRY)
        self.site = self.model.by_guid(SITE)
        self.trace = {"existing": True}

    def measure(self):
        return lot_areas(self.site, self.entry, self.trace)

    def rejected(self):
        trace = {"existing": True}
        with self.assertRaises(ValueError):
            lot_areas(self.site, self.entry, trace)
        self.assertEqual(trace, {"existing": True})

    def test_schema(self):
        import ifcopenshell.validate

        logger = ifcopenshell.validate.json_logger()
        ifcopenshell.validate.validate(
            self.model, logger, express_rules=bool(importlib.util.find_spec("pytest"))
        )
        self.assertEqual(logger.statements, [])

    def test_overlap_and_cardinal_placement(self):
        # 70 + 24 - 8 = 86 m². Rotation maps the accessory to [10,14] x [5,11].
        expected = {
            "lotMm2": {"value": 300000000, "error": 101},
            "occupiedMm2": {"value": 86000000, "error": 201},
        }
        self.assertEqual(self.measure(), expected)
        self.assertTrue(self.trace["existing"])
        self.assertEqual(
            self.trace["rectanglesMm"][guid(40)], ["10000", "14000", "5000", "11000"]
        )
        json.dumps(self.trace)
        self.model[8].RelativePlacement = self.model[14]
        self.model[12].RelatedElements = list(reversed(self.model[12].RelatedElements))
        self.model[33].Points = list(reversed(self.model[33].Points))
        self.assertEqual(self.measure(), expected)

    def test_touching_coincident_and_no_accessory(self):
        model = self.model
        model[15].Coordinates = (16000.0, 2000.0, 0.0)
        self.assertEqual(self.measure()["occupiedMm2"]["value"], 94000000)
        model[15].Coordinates = (12000.0, 2000.0, 0.0)
        self.assertEqual(self.measure()["occupiedMm2"]["value"], 70000000)
        model[12].RelatedElements = [model[20], model[30]]
        self.rejected()
        self.entry["accessoryFootprints"] = []
        self.assertEqual(self.measure()["occupiedMm2"]["value"], 70000000)

    def test_multiple_dwellings(self):
        self.model[40].ObjectType = "ParkDwellingFootprint"
        self.rejected()
        self.entry["dwellingFootprints"].append(guid(40))
        self.entry["accessoryFootprints"] = []
        self.assertEqual(self.measure()["occupiedMm2"]["value"], 86000000)

    def test_metres_and_fractional_rounding(self):
        model = self.model
        model[5].Prefix = None
        for p in model.by_type("IfcCartesianPoint"):
            p.Coordinates = [n / 1000 for n in p.Coordinates]
        self.assertEqual(self.measure()["lotMm2"], {"value": 300000000, "error": 171})
        self.assertEqual(self.measure()["occupiedMm2"]["value"], 86000000)
        model[2].Precision = 1e-9
        for i in (25, 26):
            _, y, z = model[i].Coordinates
            model[i].Coordinates = (20.00000005, y, z)
        self.assertEqual(self.measure()["lotMm2"], {"value": 300000001, "error": 101})

    def test_manifest(self):
        for key in ENTRY:
            with self.subTest(missing=key):
                original = self.entry.pop(key)
                self.rejected()
                self.entry[key] = original
        for key, invalid in (
            ("lotAndFootprintsConfirmed", [1, "true", False]),
            ("lotErrorMm2", [-1, 1.0, True, None]),
            ("occupiedErrorMm2", [-1, 1.0, False, None]),
            ("lotBoundary", [guid(30), guid(99), "", None]),
            ("dwellingFootprints", [[], guid(30), [guid(30)] * 2, [{}]]),
            ("accessoryFootprints", [[], [guid(30)], [guid(40)] * 2, [None]]),
            ("occupiedMm2", [0]),
            ("lotMm2", [0]),
        ):
            for value in invalid:
                with self.subTest(key=key, value=value):
                    self.entry = dict(ENTRY, **{key: value})
                    self.rejected()

    def test_direct_coverage_and_ambiguity(self):
        model = self.model
        for members in ([20, 40], [20, 30, 40, 40], [30, 40]):
            model[12].RelatedElements = [model[n] for n in members]
            self.rejected()
        extra = model.create_entity(
            "IfcAnnotation", GlobalId=guid(50), ObjectType="Other"
        )
        model[12].RelatedElements = [model[20], model[30], model[40], extra]
        self.rejected()
        model[12].RelatedElements = [model[20], model[30], model[40]]
        extra.GlobalId = guid(40)
        self.rejected()
        extra.GlobalId = guid(50)
        other = model.create_entity("IfcSite", GlobalId=guid(51))
        model.create_entity(
            "IfcRelContainedInSpatialStructure",
            RelatingStructure=other,
            RelatedElements=[model[40]],
        )
        self.rejected()

    def test_site_and_roles(self):
        model = self.model
        with self.assertRaises(ValueError):
            lot_areas(model[20], self.entry, {})
        for role in ("ParkLotBoundary", "ParkAccessoryFootprint", None, "Unknown"):
            model[30].ObjectType = role
            self.rejected()
        model[30].ObjectType = "ParkDwellingFootprint"
        self.site.CompositionType = "COMPLEX"
        self.rejected()
        self.site.CompositionType = "ELEMENT"
        self.site.Representation = model[21]
        self.rejected()

    def test_indirect_and_non_annotation_coverage(self):
        model = self.model
        other = model.create_entity("IfcSite", GlobalId=guid(51))
        link = model.create_entity(
            "IfcRelReferencedInSpatialStructure",
            RelatingStructure=other,
            RelatedElements=[model[30]],
        )
        self.rejected()
        model.remove(link)
        proxy = model.create_entity(
            "IfcBuildingElementProxy",
            GlobalId=guid(52),
            ObjectType="ParkAccessoryFootprint",
        )
        model[12].RelatedElements = [model[20], model[30], model[40], proxy]
        self.rejected()

    def test_typed_or_nested(self):
        model = self.model
        kind = model.create_entity("IfcBuildingElementProxyType")
        for target in (10, 20, 30, 40):
            relation = model.create_entity(
                "IfcRelDefinesByType", RelatedObjects=[model[target]], RelatingType=kind
            )
            self.rejected()
            model.remove(relation)
        model.create_entity(
            "IfcRelNests", RelatingObject=model[30], RelatedObjects=[model[40]]
        )
        self.rejected()

    def test_outside_or_different_plane(self):
        for x, y, z in (
            (3999.999, 0.0, 0.0),
            (20000.001, 0.0, 0.0),
            (14000.0, -0.01, 0.0),
            (14000.0, 9000.01, 0.0),
            (14000.0, 5000.0, 0.01),
        ):
            self.model[15].Coordinates = (x, y, z)
            self.rejected()
        self.model[15].Coordinates = (20000.0, 9000.0, 0.0)
        self.assertEqual(self.measure()["occupiedMm2"]["value"], 94000000)

    def test_closed_perimeter(self):
        model = self.model
        for ids in (
            (34, 35, 36, 37),
            (34, 35, 36, 37, 35),
            (34, 35, 36, 35, 34),
            (34, 36, 35, 37, 34),
            (34, 35, 36, 37, 34, 34),
        ):
            model[33].Points = [model[n] for n in ids]
            self.rejected()
        model[33].Points = [model[n] for n in (34, 35, 36, 37, 34)]
        for coords in ((0.0, 1.0), (0.0, 1.0, 0.0), (2000.0, 2000.0, 1.0)):
            model[34].Coordinates = coords
            self.rejected()

    def test_shape_and_placements(self):
        model = self.model
        for n, field, invalid in (
            (30, "Representation", [None]),
            (31, "Representations", [[model[32], model[42]]]),
            (32, "Items", [[model[33], model[43]]]),
            (32, "RepresentationIdentifier", ["Body"]),
            (32, "RepresentationType", ["Curve2D"]),
            (
                32,
                "ContextOfItems",
                [model.create_entity("IfcGeometricRepresentationContext")],
            ),
            (40, "ObjectPlacement", [None]),
            (10, "ObjectPlacement", [None]),
            (13, "PlacementRelTo", [model[13]]),
            (14, "RefDirection", [None]),
            (16, "DirectionRatios", [(1.0, 0.0, 0.0)]),
            (17, "DirectionRatios", [(1.0, 1.0, 0.0)]),
            (6, "Coordinates", [(1.0, 0.0, 0.0)]),
            (2, "Precision", [None, 0.0, -1.0, 2000.0]),
            (2, "CoordinateSpaceDimension", [2]),
        ):
            original = getattr(model[n], field)
            for value in invalid:
                with self.subTest(n=n, field=field, value=value):
                    setattr(model[n], field, value)
                    self.rejected()
            setattr(model[n], field, original)

    def test_project_units(self):
        model = self.model
        model[5].Prefix = "CENTI"
        self.rejected()
        model[5].Prefix = "MILLI"
        model[5].Name = "SQUARE_METRE"
        self.rejected()
        model[5].Name = "METRE"
        other = model.create_entity("IfcSIUnit", UnitType="LENGTHUNIT", Name="METRE")
        for units in ([model[7]], [model[5], other]):
            model[3].Units = units
            self.rejected()
        model[3].Units = [model[5]]
        model.create_entity("IfcProject", UnitsInContext=model[3])
        self.rejected()


if __name__ == "__main__":
    unittest.main()
