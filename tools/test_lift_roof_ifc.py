"""Inline IFC4 lift roof walkway envelope and roof fall line survey."""

import importlib.util
import json
import unittest
from copy import deepcopy

if __package__:
    from .lift_roof_ifc import lift_roof
else:
    from lift_roof_ifc import lift_roof


def guid(n):
    return f"{n:022d}"


ENTRY = {
    "edition": "2024 Oregon Elevator Specialty Code",
    "recordRef": "PRIVATE-ROOF",
    "source": "PRIVATE-SURVEY",
    "scopeConfirmed": True,
    "exceptionsCleared": True,
    "recordConfirmed": True,
    "inventoryConfirmed": True,
    "roof": guid(30),
    "surveyConfirmed": True,
    "widthErrorUm": 0,
    "slopeErrorMilliDegrees": 0,
}

STEP = f"""ISO-10303-21;
HEADER;
FILE_DESCRIPTION(('ViewDefinition [DesignTransferView]'),'2;1');
FILE_NAME('lift-roof.ifc','2026-12-28T00:00:00',('Test'),('Test'),'Test','Test','');
FILE_SCHEMA(('IFC4'));
ENDSEC;
DATA;
#1=IFCPROJECT('{guid(1)}',$,'Roof survey',$,$,$,$,(#2),#3);
#2=IFCGEOMETRICREPRESENTATIONCONTEXT($,'Model',3,1.E-6,#4,$);
#3=IFCUNITASSIGNMENT((#5));
#4=IFCAXIS2PLACEMENT3D(#6,$,$);
#5=IFCSIUNIT(*,.LENGTHUNIT.,.MILLI.,.METRE.);
#6=IFCCARTESIANPOINT((0.,0.,0.));
#8=IFCLOCALPLACEMENT($,#4);
#10=IFCSLAB('{guid(10)}',$,'Walkway',$,'LiftRoofWalkway',#11,#14,$,.USERDEFINED.);
#11=IFCLOCALPLACEMENT(#8,#12);
#12=IFCAXIS2PLACEMENT3D(#13,$,$);
#13=IFCCARTESIANPOINT((500.,1000.,3000.));
#14=IFCPRODUCTDEFINITIONSHAPE($,$,(#15));
#15=IFCSHAPEREPRESENTATION(#2,'Body','SweptSolid',(#16));
#16=IFCEXTRUDEDAREASOLID(#17,$,#18,2100.);
#17=IFCRECTANGLEPROFILEDEF(.AREA.,$,$,4000.,750.);
#18=IFCDIRECTION((0.,0.,1.));
#30=IFCROOF('{guid(30)}',$,'Roof',$,$,#8,#31,$,.FLAT_ROOF.);
#31=IFCPRODUCTDEFINITIONSHAPE($,$,(#32));
#32=IFCSHAPEREPRESENTATION(#2,'Axis','Curve3D',(#33));
#33=IFCPOLYLINE((#34,#35));
#34=IFCCARTESIANPOINT((0.,0.,3000.));
#35=IFCCARTESIANPOINT((3000.,0.,2750.));
ENDSEC;
END-ISO-10303-21;
"""


@unittest.skipUnless(
    importlib.util.find_spec("ifcopenshell"), "optional IFC dependency"
)
class LiftRoof(unittest.TestCase):
    def setUp(self):
        import ifcopenshell

        ifcopenshell.get_log()
        self.model = ifcopenshell.file.from_string(STEP)
        self.assertFalse(ifcopenshell.get_log())
        self.entry = deepcopy(ENTRY)
        self.trace = {"existing": True}

    def measure(self):
        return lift_roof(self.model[10], self.entry, self.trace)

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

    def test_readings_and_trace(self):
        # atan(250 / 3000) is 4.7636 degrees. The ends are 3010 mm apart, so
        # one nanometre of model precision turns the line by far less than 1.
        self.assertEqual(
            self.measure(),
            {
                "clearWidthUm": {"value": 750000, "error": 1},
                "slopeMilliDegrees": {"value": 4764, "error": 2},
            },
        )
        self.assertEqual(
            self.trace,
            {
                "existing": True,
                "roof": guid(30),
                "fallRiseUm": "250000",
                "fallLengthUm": 3010398,
                "widthErrorUm": 0,
                "slopeErrorMilliDegrees": 0,
            },
        )
        json.dumps(self.trace)

    def test_manifest_errors_add(self):
        self.entry.update(widthErrorUm=2000, slopeErrorMilliDegrees=250)
        readings = self.measure()
        self.assertEqual(readings["clearWidthUm"], {"value": 750000, "error": 2001})
        self.assertEqual(readings["slopeMilliDegrees"], {"value": 4764, "error": 252})

    def test_direction_and_placement_do_not_change_slope(self):
        model = self.model
        model[33].Points = [model[35], model[34]]
        self.assertEqual(self.measure()["slopeMilliDegrees"]["value"], 4764)
        model[34].Coordinates = (100.0, 200.0, 0.0)
        model[35].Coordinates = (400.0, 600.0, 500.0)
        self.assertEqual(self.measure()["slopeMilliDegrees"]["value"], 45000)
        frame = model.createIfcAxis2Placement3D(
            model.createIfcCartesianPoint((9000.0, -2.0, 7.0)),
            model.createIfcDirection((0.0, 0.0, 1.0)),
            model.createIfcDirection((0.0, -1.0, 0.0)),
        )
        model[30].ObjectPlacement = model.createIfcLocalPlacement(model[8], frame)
        model[12].Axis = model.createIfcDirection((0.0, 0.0, 1.0))
        model[12].RefDirection = model.createIfcDirection((0.0, 1.0, 0.0))
        readings = self.measure()
        self.assertEqual(readings["slopeMilliDegrees"]["value"], 45000)
        self.assertEqual(readings["clearWidthUm"]["value"], 750000)
        model[34].Coordinates = (100.0, 200.0, 500.0)
        self.assertEqual(self.measure()["slopeMilliDegrees"], {"value": 0, "error": 2})

    def test_local_y_is_the_width(self):
        self.model[17].XDim, self.model[17].YDim = 750.0, 4000.0
        self.assertEqual(self.measure()["clearWidthUm"]["value"], 4000000)
        self.model[17].YDim = 750.0014
        self.assertEqual(self.measure()["clearWidthUm"], {"value": 750001, "error": 1})

    def test_metres(self):
        model = self.model
        model[5].Prefix = None
        model[2].Precision = 1e-5
        for point in model.by_type("IfcCartesianPoint"):
            point.Coordinates = [c / 1000 for c in point.Coordinates]
        model[16].Depth = 2.1
        model[17].XDim, model[17].YDim = 4.0, 0.75
        # Ten micrometres at each face, and at each end of a 3.01 m line:
        # 180000 * 10 / 3010398 is 0.6 millidegrees.
        readings = self.measure()
        self.assertEqual(readings["clearWidthUm"], {"value": 750000, "error": 21})
        self.assertEqual(readings["slopeMilliDegrees"], {"value": 4764, "error": 2})

    def test_short_fall_line_widens_the_angle(self):
        self.model[2].Precision = 0.01
        self.model[35].Coordinates = (12.0, 0.0, 2999.0)
        # 180000 * 10 / 12041 is 149.5 millidegrees.
        self.assertEqual(
            self.measure()["slopeMilliDegrees"], {"value": 4764, "error": 151}
        )
        self.model[2].Precision = 10.0
        self.rejected()

    def test_manifest(self):
        for key, value in (
            ("surveyConfirmed", False),
            ("surveyConfirmed", 1),
            ("widthErrorUm", -1),
            ("widthErrorUm", 1.0),
            ("widthErrorUm", True),
            ("slopeErrorMilliDegrees", -1),
            ("slopeErrorMilliDegrees", None),
            ("roof", guid(10)),
            ("roof", guid(1)),
            ("roof", guid(99)),
            ("roof", 30),
            ("clearWidthUm", 900000),
            ("slopeMilliDegrees", 0),
            ("scopeConfirmed", "yes"),
        ):
            with self.subTest(key=key, value=value):
                self.entry = deepcopy(ENTRY)
                self.entry[key] = value
                self.rejected()
        for key in (
            "roof",
            "surveyConfirmed",
            "widthErrorUm",
            "slopeErrorMilliDegrees",
        ):
            with self.subTest(missing=key):
                self.entry = deepcopy(ENTRY)
                del self.entry[key]
                self.rejected()
        self.entry = None
        self.rejected()

    def test_walkway(self):
        for change in (
            lambda model: setattr(model[10], "ObjectType", "RoofWalkway"),
            lambda model: setattr(model[10], "PredefinedType", "ROOF"),
            lambda model: setattr(model[18], "DirectionRatios", (1.0, 0.0, 0.0)),
            lambda model: setattr(model[17], "YDim", 0.0),
            lambda model: setattr(model[15], "RepresentationIdentifier", "Axis"),
            lambda model: setattr(
                model[12], "Axis", model.createIfcDirection((1.0, 0.0, 0.0))
            ),
            lambda model: setattr(model[10], "GlobalId", guid(1)),
            lambda model: model.createIfcRelVoidsElement(
                guid(50),
                None,
                None,
                None,
                model[10],
                model.createIfcOpeningElement(guid(51)),
            ),
        ):
            with self.subTest():
                self.setUp()
                change(self.model)
                self.rejected()
        self.setUp()
        wall = self.model.createIfcWall(guid(60))
        with self.assertRaises(ValueError):
            lift_roof(wall, self.entry, self.trace)

    def test_roof(self):
        for change in (
            lambda model: setattr(model[35], "Coordinates", (0.0, 0.0, 2750.0)),
            lambda model: setattr(model[35], "Coordinates", (0.0, 0.0, 3000.0)),
            lambda model: setattr(model[35], "Coordinates", (3000.0, 0.0)),
            lambda model: setattr(
                model[33], "Points", [model[34], model[35], model[6]]
            ),
            lambda model: setattr(model[32], "RepresentationIdentifier", "Body"),
            lambda model: setattr(model[32], "RepresentationType", "Curve2D"),
            lambda model: setattr(model[30], "Representation", None),
            lambda model: setattr(model[30], "ObjectPlacement", None),
            lambda model: setattr(
                model[30],
                "ObjectPlacement",
                model.createIfcLocalPlacement(
                    None,
                    model.createIfcAxis2Placement3D(
                        model[6],
                        model.createIfcDirection((0.0, 1.0, 0.0)),
                        model.createIfcDirection((1.0, 0.0, 0.0)),
                    ),
                ),
            ),
            lambda model: setattr(
                model[31],
                "Representations",
                [
                    model[32],
                    model.createIfcShapeRepresentation(
                        model[2], "Axis", "Curve3D", [model[33]]
                    ),
                ],
            ),
        ):
            with self.subTest():
                self.setUp()
                change(self.model)
                self.rejected()

    def test_roof_may_carry_other_representations(self):
        model = self.model
        body = model.createIfcShapeRepresentation(
            model[2], "Body", "SweptSolid", [model[16]]
        )
        model[31].Representations = [body, model[32]]
        self.assertEqual(self.measure()["slopeMilliDegrees"]["value"], 4764)


if __name__ == "__main__":
    unittest.main()
