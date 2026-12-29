"""Synthetic IFC4 ceramic kiln hood surveys."""

import importlib.util
import unittest

if __package__:
    from .kiln_ifc import kiln
else:
    from kiln_ifc import kiln


def guid(n):
    return f"{n:022d}"


ENTRY = {
    "edition": "2023 ORSC",
    "source": "survey.pdf",
    "recordRef": "KN-1",
    "scopeConfirmed": True,
    "hood": guid(20),
    "hoodConfirmed": True,
    "positionErrorUm": 0,
}

STEP = f"""ISO-10303-21;
HEADER;
FILE_DESCRIPTION(('ViewDefinition [DesignTransferView]'),'2;1');
FILE_NAME('kiln.ifc','2026-12-29T00:00:00',('Oregon Lean'),('Oregon Lean'),'Oregon Lean','Oregon Lean','');
FILE_SCHEMA(('IFC4'));
ENDSEC;
DATA;
#1=IFCPROJECT('{guid(1)}',$,'Survey',$,$,$,$,(#2),#3);
#2=IFCGEOMETRICREPRESENTATIONCONTEXT($,'Model',3,1.E-6,#4,$);
#3=IFCUNITASSIGNMENT((#5));
#4=IFCAXIS2PLACEMENT3D(#6,$,$);
#5=IFCSIUNIT(*,.LENGTHUNIT.,.MILLI.,.METRE.);
#6=IFCCARTESIANPOINT((0.,0.,0.));
#7=IFCDIRECTION((0.,0.,1.));
#8=IFCLOCALPLACEMENT($,#4);
#10=IFCBUILDINGELEMENTPROXY('{guid(10)}',$,'Kiln',$,'CeramicKiln',#11,#14,$,.USERDEFINED.);
#11=IFCLOCALPLACEMENT(#8,#12);
#12=IFCAXIS2PLACEMENT3D(#13,$,$);
#13=IFCCARTESIANPOINT((0.,0.,100.));
#14=IFCPRODUCTDEFINITIONSHAPE($,$,(#15));
#15=IFCSHAPEREPRESENTATION(#2,'Body','SweptSolid',(#16));
#16=IFCEXTRUDEDAREASOLID(#17,$,#7,50.);
#17=IFCRECTANGLEPROFILEDEF(.AREA.,$,$,200.,100.);
#20=IFCBUILDINGELEMENTPROXY('{guid(20)}',$,'Hood',$,'KilnHoodOpening',#21,#24,$,.USERDEFINED.);
#21=IFCLOCALPLACEMENT(#8,#22);
#22=IFCAXIS2PLACEMENT3D(#23,$,$);
#23=IFCCARTESIANPOINT((0.,0.,400.));
#24=IFCPRODUCTDEFINITIONSHAPE($,$,(#25));
#25=IFCSHAPEREPRESENTATION(#2,'Body','SweptSolid',(#26));
#26=IFCEXTRUDEDAREASOLID(#27,$,#7,10.);
#27=IFCRECTANGLEPROFILEDEF(.AREA.,$,$,400.,150.);
#30=IFCRELASSIGNSTOPRODUCT('{guid(30)}',$,$,$,(#20),$,#10);
#31=IFCPROPERTYSET('{guid(31)}',$,'OregonKiln',$,(#33));
#32=IFCRELDEFINESBYPROPERTIES('{guid(32)}',$,$,$,(#10),#31);
#33=IFCPROPERTYSINGLEVALUE('RecordRef',$,IFCIDENTIFIER('KN-1'),$);
ENDSEC;
END-ISO-10303-21;
"""


@unittest.skipUnless(
    importlib.util.find_spec("ifcopenshell"), "optional IFC dependency"
)
class Kiln(unittest.TestCase):
    def setUp(self):
        self.reset()
        self.trace = {"existing": True}

    def reset(self, step=STEP):
        import ifcopenshell

        self.model = ifcopenshell.file.from_string(step)

    def measure(self, **changes):
        return kiln(self.model[10], dict(ENTRY, **changes), self.trace)

    def rejected(self, **changes):
        before = self.trace.copy()
        with self.assertRaises(ValueError):
            self.measure(**changes)
        self.assertEqual(self.trace, before)

    def test_schema_and_measurements(self):
        import ifcopenshell.validate

        logger = ifcopenshell.validate.json_logger()
        ifcopenshell.validate.validate(self.model, logger)
        self.assertEqual(logger.statements, [])
        survey = self.measure()
        self.assertEqual(
            survey,
            {
                "hoodGapUm": {"value": 250000, "error": 1},
                "kilnAreaMm2": {"value": 20000, "error": 1},
                "hoodAreaMm2": {"value": 60000, "error": 1},
            },
        )
        self.assertEqual(list(survey), ["hoodGapUm", "kilnAreaMm2", "hoodAreaMm2"])
        for point in survey.values():
            self.assertEqual(list(point), ["value", "error"])
            self.assertTrue(all(type(n) is int and n >= 0 for n in point.values()))
        self.assertEqual(
            self.trace,
            {
                "existing": True,
                "hood": guid(20),
                "assignment": guid(30),
                "boxesUm": {
                    guid(10): [
                        ["-100000", "-50000", "100000"],
                        ["100000", "50000", "150000"],
                    ],
                    guid(20): [
                        ["-200000", "-75000", "400000"],
                        ["200000", "75000", "410000"],
                    ],
                },
            },
        )

    def test_inverted_parent_uses_world_faces(self):
        m = self.model
        m[8].RelativePlacement = m.createIfcAxis2Placement3D(
            m.createIfcCartesianPoint((0.0, 0.0, -10.0)),
            m.createIfcDirection((0.0, 0.0, -1.0)),
            m.createIfcDirection((1.0, 0.0, 0.0)),
        )
        # The hood now lies below the kiln in world space.
        self.rejected()
        m[23].Coordinates = (0.0, 0.0, -300.0)
        # Kiln spans -160..-110 mm and the hood 280..290 mm.
        self.assertEqual(self.measure()["hoodGapUm"], {"value": 390000, "error": 1})

    def test_quarter_turn_keeps_plan_area(self):
        m = self.model
        m[12].RefDirection = m.createIfcDirection((0.0, 1.0, 0.0))
        m[12].Axis = m.createIfcDirection((0.0, 0.0, 1.0))
        survey = self.measure()
        self.assertEqual(survey["kilnAreaMm2"], {"value": 20000, "error": 1})
        self.assertEqual(
            self.trace["boxesUm"][guid(10)],
            [["-50000", "-100000", "100000"], ["50000", "100000", "150000"]],
        )

    def test_position_error_widens_every_measure(self):
        # Two boxes of 25 µm move the gap by 50 µm; each face of a box moves
        # by 25 µm, so (200.05 * 100.05) - 20000 = 15.0025 mm² and
        # (400.05 * 150.05) - 60000 = 27.5025 mm² before precision.
        self.assertEqual(
            self.measure(positionErrorUm=25),
            {
                "hoodGapUm": {"value": 250000, "error": 51},
                "kilnAreaMm2": {"value": 20000, "error": 16},
                "hoodAreaMm2": {"value": 60000, "error": 28},
            },
        )

    def test_metres_precision_and_rounding(self):
        m = self.model
        m[5].Prefix = None
        m[2].Precision = 1e-7
        m[13].Coordinates = (0.0, 0.0, 0.1)
        m[16].Depth = 0.05
        m[17].XDim, m[17].YDim = 0.2000005, 0.1
        m[23].Coordinates = (0.0, 0.0, 0.4000005)
        m[26].Depth = 0.01
        m[27].XDim, m[27].YDim = 0.4, 0.15
        # The half-µm gap tie rounds to even; 0.4 µm of precision keeps the
        # upper bound within the next whole µm.
        self.assertEqual(
            self.measure(),
            {
                "hoodGapUm": {"value": 250000, "error": 1},
                "kilnAreaMm2": {"value": 20000, "error": 1},
                "hoodAreaMm2": {"value": 60000, "error": 1},
            },
        )
        m[2].Precision = 0.0001
        self.assertEqual(
            self.measure(),
            {
                "hoodGapUm": {"value": 250000, "error": 401},
                "kilnAreaMm2": {"value": 20000, "error": 121},
                "hoodAreaMm2": {"value": 60000, "error": 221},
            },
        )

    def test_error_never_exceeds_a_natural_lower_bound(self):
        m = self.model
        m[23].Coordinates = (0.0, 0.0, 150.01)
        self.assertEqual(
            self.measure(positionErrorUm=1000)["hoodGapUm"],
            {"value": 10, "error": 2001},
        )
        # Faces that may cross leave a zero lower area, not a negative one.
        self.assertEqual(
            self.measure(positionErrorUm=60000)["kilnAreaMm2"],
            {"value": 20000, "error": 50401},
        )

    def test_clearance(self):
        point = self.model[23]
        for z in (150.0, 149.0, 100.0, -500.0):
            with self.subTest(z=z):
                point.Coordinates = (0.0, 0.0, z)
                self.rejected()
        point.Coordinates = (0.0, 0.0, 150.001)
        self.assertEqual(self.measure()["hoodGapUm"], {"value": 1, "error": 1})

    def test_unrelated_hood(self):
        point = self.model[23]
        for x in (300.0, 301.0, -300.0):
            point.Coordinates = (x, 0.0, 400.0)
            self.rejected()
        point.Coordinates = (299.99, 0.0, 400.0)
        self.rejected(positionErrorUm=5)
        point.Coordinates = (0.0, 0.0, 400.0)
        self.model[30].RelatedObjectsType = "ACTOR"
        self.rejected()

    def test_manifest(self):
        for key in ("hood", "hoodConfirmed", "positionErrorUm"):
            entry = ENTRY.copy()
            del entry[key]
            with self.assertRaises(ValueError):
                kiln(self.model[10], entry, self.trace)
        for key, values in (
            ("hood", [guid(10), guid(99), None, [guid(20)]]),
            ("hoodConfirmed", [1, False, None]),
            ("positionErrorUm", [True, -1, 0.0, "0"]),
            ("scopeConfirmed", [1]),
            ("hoodGapUm", [250000]),
            ("kilnAreaMm2", [20000]),
            ("hoodAreaMm2", [60000]),
        ):
            for value in values:
                with self.subTest(key=key, value=value):
                    self.rejected(**{key: value})

    def test_invalid_surveys(self):
        self.reset(STEP.replace("('IFC4')", "('IFC4X3_ADD2')"))
        self.rejected()

        def assign(m, parent, child):
            m.createIfcRelAssignsToProduct(
                guid(40), None, None, None, [m[child]], None, m[parent]
            )

        changes = {
            "wrong kiln": lambda m: setattr(m[10], "ObjectType", "Furnace"),
            "kiln type": lambda m: setattr(m[10], "PredefinedType", "NOTDEFINED"),
            "wrong hood": lambda m: setattr(m[20], "ObjectType", "Canopy"),
            "hood type": lambda m: setattr(m[20], "PredefinedType", "NOTDEFINED"),
            "duplicate id": lambda m: setattr(m[30], "GlobalId", guid(20)),
            "missing survey": lambda m: m.remove(m[32]),
            "shared survey": lambda m: setattr(m[32], "RelatedObjects", [m[10], m[20]]),
            "missing link": lambda m: m.remove(m[30]),
            "duplicate link": lambda m: assign(m, 10, 20),
            "reverse link": lambda m: assign(m, 20, 10),
            "extra member": lambda m: setattr(m[30], "RelatedObjects", [m[20], m[10]]),
            "shared hood": lambda m: m.createIfcRelAssignsToProduct(
                guid(40),
                None,
                None,
                None,
                [m[20]],
                None,
                m.createIfcBuildingElementProxy(guid(41)),
            ),
            "typed": lambda m: m.createIfcRelDefinesByType(
                guid(40),
                None,
                None,
                None,
                [m[10]],
                m.createIfcBuildingElementProxyType(guid(41)),
            ),
            "typed hood": lambda m: m.createIfcRelDefinesByType(
                guid(40),
                None,
                None,
                None,
                [m[20]],
                m.createIfcBuildingElementProxyType(guid(41)),
            ),
            "assembly": lambda m: m.createIfcRelAggregates(
                guid(40), None, None, None, m[20], [m[10]]
            ),
            "units": lambda m: setattr(m[5], "Prefix", "CENTI"),
            "duplicate units": lambda m: setattr(m[3], "Units", [m[5], m[5]]),
            "precision": lambda m: setattr(m[2], "Precision", None),
            "missing shape": lambda m: setattr(m[10], "Representation", None),
            "missing hood shape": lambda m: setattr(m[20], "Representation", None),
            "unsupported body": lambda m: setattr(m[25], "RepresentationType", "Brep"),
            "second solid": lambda m: setattr(m[15], "Items", [m[16], m[26]]),
            "unresolved faces": lambda m: setattr(m[26], "Depth", 1e-8),
            "unresolved plan": lambda m: setattr(m[17], "XDim", 1e-8),
            "cycle": lambda m: setattr(m[21], "PlacementRelTo", m[21]),
        }
        for name, change in changes.items():
            with self.subTest(name=name):
                self.reset()
                change(self.model)
                self.rejected()


if __name__ == "__main__":
    unittest.main()
