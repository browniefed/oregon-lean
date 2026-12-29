"""Inline IFC4 pipe and placement-only gray water mark survey."""

import importlib.util
import json
import unittest
from copy import deepcopy

if __package__:
    from .gray_mark_ifc import gray_mark
else:
    from gray_mark_ifc import gray_mark


def guid(n):
    return f"{n:022d}"


ENTRY = {
    "edition": "2026 OPSC",
    "recordRef": "PRIVATE-PIPE",
    "source": "PRIVATE-SURVEY",
    "scopeConfirmed": True,
    "exceptionsCleared": True,
    "recordConfirmed": True,
    "inventoryConfirmed": True,
    "marks": [guid(40), guid(20), guid(30)],
    "marksConfirmed": True,
    "errorUm": 0,
}


def mark(n, x):
    return f"""#{n}=IFCANNOTATION('{guid(n)}',$,'Mark',$,'GrayWaterMark',#{n + 1},$);
#{n + 1}=IFCLOCALPLACEMENT(#8,#{n + 2});
#{n + 2}=IFCAXIS2PLACEMENT3D(#{n + 3},$,$);
#{n + 3}=IFCCARTESIANPOINT(({x}.,0.,0.));
"""


STEP = f"""ISO-10303-21;
HEADER;
FILE_DESCRIPTION(('ViewDefinition [DesignTransferView]'),'2;1');
FILE_NAME('gray-mark.ifc','2026-12-28T00:00:00',('Test'),('Test'),'Test','Test','');
FILE_SCHEMA(('IFC4'));
ENDSEC;
DATA;
#1=IFCPROJECT('{guid(1)}',$,'Pipe survey',$,$,$,$,(#2),#3);
#2=IFCGEOMETRICREPRESENTATIONCONTEXT($,'Model',3,1.E-6,#4,$);
#3=IFCUNITASSIGNMENT((#5));
#4=IFCAXIS2PLACEMENT3D(#6,$,$);
#5=IFCSIUNIT(*,.LENGTHUNIT.,.MILLI.,.METRE.);
#6=IFCCARTESIANPOINT((0.,0.,0.));
#8=IFCLOCALPLACEMENT($,#4);
#10=IFCPIPESEGMENT('{guid(10)}',$,'Pipe',$,$,#8,#11,$,.RIGIDSEGMENT.);
#11=IFCPRODUCTDEFINITIONSHAPE($,$,(#12));
#12=IFCSHAPEREPRESENTATION(#2,'Axis','Curve3D',(#13));
#13=IFCPOLYLINE((#14,#15));
#14=IFCCARTESIANPOINT((100.,0.,0.));
#15=IFCCARTESIANPOINT((3100.,0.,0.));
{mark(20, 100)}{mark(30, 1300)}{mark(40, 3100)}
ENDSEC;
END-ISO-10303-21;
"""


@unittest.skipUnless(
    importlib.util.find_spec("ifcopenshell"), "optional IFC dependency"
)
class GrayMark(unittest.TestCase):
    def setUp(self):
        import ifcopenshell

        ifcopenshell.get_log()
        self.model = ifcopenshell.file.from_string(STEP)
        self.assertFalse(ifcopenshell.get_log())
        self.entry = deepcopy(ENTRY)
        self.trace = {"existing": True}

    def measure(self):
        return gray_mark(self.model[10], self.entry, self.trace)

    def rejected(self):
        before = deepcopy(self.trace)
        with self.assertRaises(ValueError):
            self.measure()
        self.assertEqual(self.trace, before)

    def test_schema(self):
        import ifcopenshell.validate

        logger = ifcopenshell.validate.json_logger()
        ifcopenshell.validate.validate(
            self.model, logger, express_rules=bool(importlib.util.find_spec("pytest"))
        )
        self.assertEqual(logger.statements, [])

    def test_order_and_trace(self):
        expected = {"maxGapUm": {"value": 1800000, "error": 1}}
        self.assertEqual(self.measure(), expected)
        self.assertEqual(
            self.trace,
            {
                "existing": True,
                "markFractions": {guid(20): "0", guid(30): "2/5", guid(40): "1"},
                "errorUm": 0,
            },
        )
        json.dumps(self.trace)
        self.entry["marks"].reverse()
        self.model[13].Points = [self.model[n] for n in (15, 33, 14)]
        self.assertEqual(self.measure(), expected)
        self.assertEqual(
            list(self.trace["markFractions"]), [guid(n) for n in (40, 30, 20)]
        )
        self.assertEqual(self.trace["markFractions"][guid(30)], "3/5")

    def test_metres_and_shared_transform(self):
        model = self.model
        model[5].Prefix = None
        model[2].Precision = 1e-9
        for point in model.by_type("IfcCartesianPoint"):
            point.Coordinates = [c / 1000 for c in point.Coordinates]
        frame = model.createIfcAxis2Placement3D(
            model.createIfcCartesianPoint((1e12, 2.0, -3.0)),
            model.createIfcDirection((0.0, 0.0, 1.0)),
            model.createIfcDirection((0.0, -1.0, 0.0)),
        )
        model[8].PlacementRelTo = model.createIfcLocalPlacement(None, frame)
        self.entry["errorUm"] = 50
        self.assertEqual(self.measure()["maxGapUm"], {"value": 1800000, "error": 101})
        frame.RefDirection = None
        self.rejected()

    def test_interior_maximum_and_equal_gaps(self):
        import ifcopenshell

        self.model = ifcopenshell.file.from_string(
            STEP.replace("ENDSEC;\nEND-ISO", mark(50, 2900) + "ENDSEC;\nEND-ISO")
        )
        self.rejected()
        self.entry["marks"].append(guid(50))
        self.assertEqual(self.measure()["maxGapUm"], {"value": 1600000, "error": 1})
        self.model[33].Coordinates = (1100.0, 0.0, 0.0)
        self.model[53].Coordinates = (2100.0, 0.0, 0.0)
        self.assertEqual(self.measure()["maxGapUm"], {"value": 1000000, "error": 1})

    def test_vertical_and_diagonal(self):
        for n in (14, 15, 23, 33, 43):
            x, _, _ = self.model[n].Coordinates
            self.model[n].Coordinates = (7.0, 2.0, -x)
        self.assertEqual(self.measure()["maxGapUm"], {"value": 1800000, "error": 1})
        for n in (14, 15, 23, 33, 43):
            _, _, z = self.model[n].Coordinates
            self.model[n].Coordinates = (7.0, z, -z)
        self.assertEqual(self.measure()["maxGapUm"], {"value": 2545584, "error": 1})

    def test_rounding_and_precision(self):
        self.model[33].Coordinates = (1299.9991, 0.0, 0.0)
        self.model[2].Precision = 0.0001
        self.entry["errorUm"] = 3
        # 1,800,000.9 µm plus 0.4 µm for model precision and 6 µm for survey.
        self.assertEqual(self.measure()["maxGapUm"], {"value": 1800000, "error": 8})
        self.model[2].Precision = 1e-6
        for n in (14, 15, 23, 33, 43):
            x, _, _ = self.model[n].Coordinates
            self.model[n].Coordinates = (x, 0.0, 1e14)
        self.assertGreater(self.measure()["maxGapUm"]["error"], 100)

    def test_inventory_and_endpoints(self):
        model = self.model
        self.entry["marks"].remove(guid(30))
        self.rejected()
        model[31].PlacementRelTo = model[21]
        self.rejected()
        model[31].PlacementRelTo = None
        self.assertEqual(self.measure()["maxGapUm"], {"value": 3000000, "error": 1})
        self.entry["marks"].append(guid(30))
        self.rejected()
        model[31].PlacementRelTo = model[8]
        for n, x in ((23, 101.0), (43, 3099.0)):
            before = model[n].Coordinates
            model[n].Coordinates = (x, 0.0, 0.0)
            self.rejected()
            model[n].Coordinates = before

    def test_manifest(self):
        for entry in (None, [], "pipe"):
            self.entry = entry
            self.rejected()
        for key in ("marks", "marksConfirmed", "errorUm"):
            self.entry = deepcopy(ENTRY)
            del self.entry[key]
            self.rejected()
        for key, values in {
            "marks": [
                None,
                [],
                guid(20),
                [{}] * 2,
                [guid(20)] * 3,
                [guid(10), guid(30), guid(40)],
                ENTRY["marks"] + [guid(99)],
            ],
            "marksConfirmed": [False, 1, "yes"],
            "errorUm": [True, None, -1, 1.0],
            "scopeConfirmed": ["true"],
            "maxGapUm": [0, None],
            "stations": [[]],
        }.items():
            for value in values:
                with self.subTest(key=key, value=value):
                    self.entry = dict(ENTRY, **{key: value})
                    self.rejected()

    def test_ambiguous_occurrences(self):
        model = self.model
        with self.assertRaises(ValueError):
            gray_mark(model[20], self.entry, self.trace)
        other = model.create_entity("IfcPipeSegment", GlobalId=guid(60))
        for n in (8, 31):
            other.ObjectPlacement = model[n]
            self.rejected()
        other.ObjectPlacement = None
        for n in (10, 30):
            other.GlobalId = guid(n)
            self.rejected()
        other.GlobalId = guid(60)
        link = model.create_entity(
            "IfcRelAssignsToProduct",
            GlobalId=guid(70),
            RelatingProduct=other,
            RelatedObjects=[model[30]],
        )
        self.rejected()
        link.RelatingProduct = model[10]
        link.RelatedObjects = [model.create_entity("IfcAnnotation", GlobalId=guid(80))]
        self.rejected()

    def test_invalid_global_ids(self):
        self.model[30].GlobalId = "invalid"
        self.entry["marks"][2] = "invalid"
        self.rejected()
        self.model[30].GlobalId = guid(30)
        self.entry["marks"][2] = guid(30)
        self.model[10].GlobalId = "4" * 22
        self.rejected()

    def test_invalid_geometry(self):
        model = self.model
        for n, field, invalid in (
            (10, "ObjectPlacement", [None]),
            (10, "Representation", [None]),
            (8, "PlacementRelTo", [model[8], model[21]]),
            (11, "Representations", [[model[12]] * 2]),
            (12, "RepresentationIdentifier", ["Body"]),
            (12, "RepresentationType", ["Curve2D"]),
            (12, "Items", [[model[13]] * 2]),
            (
                12,
                "ContextOfItems",
                [model.create_entity("IfcGeometricRepresentationContext")],
            ),
            (13, "Points", [[model[14]] * 2, [model[n] for n in (14, 33, 14, 15)]]),
            (14, "Coordinates", [(100.0, 0.0)]),
            (30, "ObjectType", [None, "GrayWater"]),
            (30, "ObjectPlacement", [None, model[21]]),
            (31, "PlacementRelTo", [None, model[31], model[41]]),
            (
                33,
                "Coordinates",
                [
                    (99.0, 0.0, 0.0),
                    (3101.0, 0.0, 0.0),
                    (1300.0, 0.001, 0.0),
                    (1300.0, 0.0, 0.001),
                    (100.0, 0.0, 0.0),
                    (100.000001, 0.0, 0.0),
                ],
            ),
            (5, "Prefix", ["CENTI"]),
            (2, "Precision", [None, 0.0, -1.0, 500.0]),
        ):
            original = getattr(model[n], field)
            for value in invalid:
                with self.subTest(n=n, field=field, value=value):
                    setattr(model[n], field, value)
                    self.rejected()
            setattr(model[n], field, original)

    def test_bent_polyline(self):
        point = self.model.createIfcCartesianPoint((1300.0, 0.0, 1.0))
        self.model[13].Points = [self.model[14], point, self.model[15]]
        self.rejected()


if __name__ == "__main__":
    unittest.main()
