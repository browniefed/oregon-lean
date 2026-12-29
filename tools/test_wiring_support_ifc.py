"""Reusable IFC4 cable and direct support marker survey."""

import importlib.util
import json
import unittest
from copy import deepcopy

if __package__:
    from .wiring_support_ifc import supports
else:
    from wiring_support_ifc import supports


def guid(number):
    return f"{number:022d}"


RUN = guid(10)
ENTRY = {
    "supportsConfirmed": True,
    "supports": [guid(20), guid(30), guid(40)],
    "stationErrorUm": 0,
}


def marker(n, x):
    return f"""#{n}=IFCDISCRETEACCESSORY('{guid(n)}',$,'Support',$,'WiringSupport',#{n + 1},$,$,.USERDEFINED.);
#{n + 1}=IFCLOCALPLACEMENT(#8,#{n + 2});
#{n + 2}=IFCAXIS2PLACEMENT3D(#{n + 3},$,$);
#{n + 3}=IFCCARTESIANPOINT(({x}.,0.,0.));
"""


STEP = f"""ISO-10303-21;
HEADER;
FILE_DESCRIPTION(('ViewDefinition [DesignTransferView]'),'2;1');
FILE_NAME('wiring.ifc','2026-12-28T00:00:00',('Oregon Lean'),('Oregon Lean'),'Oregon Lean','Oregon Lean','');
FILE_SCHEMA(('IFC4'));
ENDSEC;
DATA;
#1=IFCPROJECT('{guid(1)}',$,'Wiring survey',$,$,$,$,(#2),#3);
#2=IFCGEOMETRICREPRESENTATIONCONTEXT($,'Model',3,1.E-6,#4,$);
#3=IFCUNITASSIGNMENT((#5));
#4=IFCAXIS2PLACEMENT3D(#6,$,$);
#5=IFCSIUNIT(*,.LENGTHUNIT.,.MILLI.,.METRE.);
#6=IFCCARTESIANPOINT((0.,0.,0.));
#8=IFCLOCALPLACEMENT($,#4);
#10=IFCCABLESEGMENT('{RUN}',$,'Cable',$,$,#8,#11,$,.CABLESEGMENT.);
#11=IFCPRODUCTDEFINITIONSHAPE($,$,(#12));
#12=IFCSHAPEREPRESENTATION(#2,'Axis','Curve3D',(#13));
#13=IFCPOLYLINE((#14,#15));
#14=IFCCARTESIANPOINT((0.,0.,0.));
#15=IFCCARTESIANPOINT((3000.,0.,0.));
{marker(20, 200)}{marker(30, 1400)}{marker(40, 2700)}
#50=IFCRELASSIGNSTOPRODUCT('{guid(50)}',$,$,$,(#40,#20,#30),$,#10);
ENDSEC;
END-ISO-10303-21;
"""


@unittest.skipUnless(
    importlib.util.find_spec("ifcopenshell"), "optional IFC dependency"
)
class WiringSupport(unittest.TestCase):
    def setUp(self):
        import ifcopenshell

        ifcopenshell.get_log()
        self.model = ifcopenshell.file.from_string(STEP)
        self.assertFalse(ifcopenshell.get_log())
        self.entry = deepcopy(ENTRY)
        self.trace = {"existing": True}

    def measure(self):
        return supports(self.model.by_guid(RUN), self.entry, self.trace)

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

    def test_order_and_reversed_axis(self):
        expected = {
            "longestGapUm": {"value": 1300000, "error": 1},
            "furthestEndUm": {"value": 300000, "error": 1},
        }
        self.assertEqual(self.measure(), expected)
        self.assertTrue(self.trace["existing"])
        self.assertEqual(
            self.trace["supportFractions"],
            {guid(20): "1/15", guid(30): "7/15", guid(40): "9/10"},
        )
        json.dumps(self.trace)
        self.entry["supports"].reverse()
        self.model[13].Points = [self.model[15], self.model[14]]
        self.assertEqual(self.measure(), expected)
        self.assertEqual(list(self.trace["supportFractions"]), self.entry["supports"])

    def test_conduit_and_metres(self):
        import ifcopenshell

        self.model = ifcopenshell.file.from_string(
            STEP.replace("IFCCABLESEGMENT", "IFCCABLECARRIERSEGMENT").replace(
                ".CABLESEGMENT.", ".CONDUITSEGMENT."
            )
        )
        self.model[5].Prefix = None
        self.model[2].Precision = 1e-9
        for point in self.model.by_type("IfcCartesianPoint"):
            point.Coordinates = [x / 1000 for x in point.Coordinates]
        self.entry["stationErrorUm"] = 50
        self.assertEqual(
            self.measure(),
            {
                "longestGapUm": {"value": 1300000, "error": 101},
                "furthestEndUm": {"value": 300000, "error": 101},
            },
        )
        self.model[10].PredefinedType = "CABLETRAYSEGMENT"
        self.rejected()

    def test_single_support_and_endpoint_supports(self):
        model = self.model
        self.entry["stationErrorUm"] = 7
        self.entry["supports"] = [guid(30)]
        model[50].RelatedObjects = [model[30]]
        self.assertEqual(
            self.measure(),
            {
                "longestGapUm": {"value": 0, "error": 0},
                "furthestEndUm": {"value": 1600000, "error": 15},
            },
        )
        self.entry["supports"] = [guid(20), guid(40)]
        model[50].RelatedObjects = [model[20], model[40]]
        model[23].Coordinates = model[14].Coordinates
        model[43].Coordinates = model[15].Coordinates
        self.assertEqual(self.measure()["longestGapUm"]["value"], 3000000)
        self.assertEqual(self.measure()["furthestEndUm"]["value"], 0)

    def test_independent_and_nested_frames(self):
        model = self.model
        expected = self.measure()
        origin = model.createIfcCartesianPoint((10.0, 30.0, -20.0))
        frame = model.createIfcAxis2Placement3D(
            origin,
            model.createIfcDirection((0.0, 0.0, 1.0)),
            model.createIfcDirection((0.0, -1.0, 0.0)),
        )
        model[8].PlacementRelTo = model.createIfcLocalPlacement(None, frame)
        model[31].PlacementRelTo = None
        model[33].Coordinates = (10.0, -1370.0, -20.0)
        model[41].PlacementRelTo = model[21]
        model[43].Coordinates = (2500.0, 0.0, 0.0)
        self.assertEqual(self.measure(), expected)
        frame.RefDirection.DirectionRatios = (1.0, 1.0, 0.0)
        self.rejected()
        frame.RefDirection = None
        self.rejected()

    def test_vertical_and_sloping(self):
        model = self.model
        for n in (14, 15, 23, 33, 43):
            x, _, _ = model[n].Coordinates
            model[n].Coordinates = (1.0, 2.0, 100.0 - x)
        self.assertEqual(self.measure()["longestGapUm"]["value"], 1300000)
        for n in (14, 15, 23, 33, 43):
            _, _, z = model[n].Coordinates
            model[n].Coordinates = (z, 2.0, z)
        self.assertEqual(self.measure()["longestGapUm"], {"value": 1838477, "error": 1})
        self.assertEqual(self.measure()["furthestEndUm"], {"value": 424264, "error": 1})

    def test_precision_and_fractional_conversion(self):
        self.model[43].Coordinates = (2700.0005, 0.0, 0.0)
        self.model[2].Precision = 0.001
        self.assertEqual(self.measure()["longestGapUm"], {"value": 1300000, "error": 5})
        self.assertEqual(self.measure()["furthestEndUm"], {"value": 299999, "error": 5})
        self.model[2].Precision = 1e-6
        self.model[8].RelativePlacement = self.model.createIfcAxis2Placement3D(
            self.model.createIfcCartesianPoint((0.0, 0.0, 1e14))
        )
        self.assertGreater(self.measure()["longestGapUm"]["error"], 100)

    def test_manifest(self):
        for key in ENTRY:
            with self.subTest(missing=key):
                self.entry = deepcopy(ENTRY)
                del self.entry[key]
                self.rejected()
        for key, invalid in (
            ("supportsConfirmed", [False, 1, "true"]),
            ("stationErrorUm", [True, -1, 1.0, None]),
            (
                "supports",
                [
                    [],
                    guid(20),
                    [None],
                    [{}],
                    [guid(20)] * 3,
                    [guid(20), RUN, guid(40)],
                    [guid(99)],
                    [guid(20), guid(30)],
                ],
            ),
            ("longestGapUm", [0, None]),
            ("furthestEndUm", [0, None]),
            ("stationsUm", [[]]),
        ):
            for value in invalid:
                with self.subTest(key=key, value=value):
                    self.entry = dict(ENTRY, **{key: value})
                    self.rejected()

    def test_assignment_coverage(self):
        model = self.model
        for members in ([20, 30], [20, 30, 40, 40], [20, 30, 10]):
            model[50].RelatedObjects = [model[n] for n in members]
            self.rejected()
        model[50].RelatedObjects = [model[20], model[30]]
        link = model.create_entity(
            "IfcRelAssignsToProduct",
            GlobalId=guid(51),
            RelatingProduct=model[10],
            RelatedObjects=[model[40]],
        )
        self.assertEqual(self.measure()["furthestEndUm"]["value"], 300000)
        link.GlobalId = guid(50)
        self.rejected()
        link.GlobalId = guid(51)
        link.RelatedObjects = [model[20], model[40]]
        self.rejected()
        link.RelatingProduct = model.create_entity("IfcCableSegment", GlobalId=guid(60))
        model[50].RelatedObjects = [model[20], model[30], model[40]]
        self.rejected()
        model.remove(link)
        model.by_guid(guid(60)).GlobalId = guid(20)
        self.rejected()

    def test_unsupported_and_ambiguous_occurrences(self):
        model = self.model
        with self.assertRaises(ValueError):
            supports(model[20], self.entry, {})
        for n, kind in ((10, "IfcCableSegmentType"), (20, "IfcDiscreteAccessoryType")):
            link = model.create_entity(
                "IfcRelDefinesByType",
                RelatedObjects=[model[n]],
                RelatingType=model.create_entity(kind),
            )
            self.rejected()
            model.remove(link)
        link = model.create_entity(
            "IfcRelAssignsToProduct",
            GlobalId=guid(51),
            RelatedObjects=[model[10]],
            RelatingProduct=model[20],
        )
        self.rejected()
        model.remove(link)
        model.create_entity(
            "IfcRelNests", RelatingObject=model[10], RelatedObjects=[model[20]]
        )
        self.rejected()

    def test_invalid_geometry_and_markers(self):
        model = self.model
        for n, field, invalid in (
            (20, "ObjectType", [None, "PipeSupport"]),
            (20, "PredefinedType", [None, "BRACKET"]),
            (20, "ObjectPlacement", [None]),
            (10, "ObjectPlacement", [None]),
            (10, "Representation", [None]),
            (11, "Representations", [[model[12], model[12]]]),
            (12, "RepresentationIdentifier", ["Body"]),
            (12, "RepresentationType", ["Curve2D"]),
            (12, "Items", [[model[13], model[13]]]),
            (
                12,
                "ContextOfItems",
                [model.create_entity("IfcGeometricRepresentationContext")],
            ),
            (13, "Points", [[model[14], model[23], model[15]], [model[14]] * 2]),
            (14, "Coordinates", [(0.0, 0.0)]),
            (21, "PlacementRelTo", [model[21]]),
            (
                23,
                "Coordinates",
                [
                    (-0.001, 0.0, 0.0),
                    (3000.001, 0.0, 0.0),
                    (200.0, 0.001, 0.0),
                    (200.0, 0.0, 0.001),
                    (1400.0, 0.0, 0.0),
                ],
            ),
            (5, "Prefix", ["CENTI"]),
            (2, "Precision", [None, 0.0, -1.0, 2000.0]),
        ):
            original = getattr(model[n], field)
            for value in invalid:
                with self.subTest(n=n, field=field, value=value):
                    setattr(model[n], field, value)
                    self.rejected()
            setattr(model[n], field, original)


if __name__ == "__main__":
    unittest.main()
