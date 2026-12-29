"""Synthetic IFC4 combustion air elevation surveys."""

import importlib.util
import unittest

if __package__:
    from .combustion_air_ifc import combustion_air
else:
    from combustion_air_ifc import combustion_air


def guid(n):
    return f"{n:022d}"


ENTRY = {
    "edition": "2023 ORSC",
    "source": "survey.pdf",
    "recordRef": "CA-1",
    "scopeConfirmed": True,
    "datum": guid(20),
    "datumConfirmed": True,
    "positionErrorUm": 0,
}

STEP = f"""ISO-10303-21;
HEADER;
FILE_DESCRIPTION(('ViewDefinition [DesignTransferView]'),'2;1');
FILE_NAME('air.ifc','2026-12-29T00:00:00',('Oregon Lean'),('Oregon Lean'),'Oregon Lean','Oregon Lean','');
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
#10=IFCAIRTERMINAL('{guid(10)}',$,'Opening',$,$,#11,#14,$,.GRILLE.);
#11=IFCLOCALPLACEMENT(#8,#12);
#12=IFCAXIS2PLACEMENT3D(#13,$,$);
#13=IFCCARTESIANPOINT((0.,0.,100.));
#14=IFCPRODUCTDEFINITIONSHAPE($,$,(#15));
#15=IFCSHAPEREPRESENTATION(#2,'Body','SweptSolid',(#16));
#16=IFCEXTRUDEDAREASOLID(#17,$,#7,50.);
#17=IFCRECTANGLEPROFILEDEF(.AREA.,$,$,200.,100.);
#20=IFCBUILDINGELEMENTPROXY('{guid(20)}',$,'Datum',$,'FloodDatum',#21,#24,$,.USERDEFINED.);
#21=IFCLOCALPLACEMENT(#8,#22);
#22=IFCAXIS2PLACEMENT3D(#23,$,$);
#23=IFCCARTESIANPOINT((0.,0.,-30.));
#24=IFCPRODUCTDEFINITIONSHAPE($,$,(#25));
#25=IFCSHAPEREPRESENTATION(#2,'Body','SweptSolid',(#26));
#26=IFCEXTRUDEDAREASOLID(#27,$,#7,10.);
#27=IFCRECTANGLEPROFILEDEF(.AREA.,$,$,400.,150.);
#30=IFCRELASSIGNSTOPRODUCT('{guid(30)}',$,$,$,(#20),$,#10);
#31=IFCPROPERTYSET('{guid(31)}',$,'OregonCombustionAir',$,(#33));
#32=IFCRELDEFINESBYPROPERTIES('{guid(32)}',$,$,$,(#10),#31);
#33=IFCPROPERTYSINGLEVALUE('RecordRef',$,IFCIDENTIFIER('CA-1'),$);
ENDSEC;
END-ISO-10303-21;
"""


@unittest.skipUnless(
    importlib.util.find_spec("ifcopenshell"), "optional IFC dependency"
)
class CombustionAir(unittest.TestCase):
    def setUp(self):
        self.reset()
        self.trace = {"existing": True}

    def reset(self, step=STEP):
        import ifcopenshell

        self.model = ifcopenshell.file.from_string(step)

    def measure(self, **changes):
        return combustion_air(self.model[10], dict(ENTRY, **changes), self.trace)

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
        self.assertEqual(
            self.measure(),
            {"openingZUm": 100000, "datumZUm": -20000, "verticalErrorUm": 1},
        )
        self.assertEqual(
            self.trace,
            {
                "existing": True,
                "datum": guid(20),
                "assignment": guid(30),
                "boxesUm": {
                    guid(10): [
                        ["-100000", "-50000", "100000"],
                        ["100000", "50000", "150000"],
                    ],
                    guid(20): [
                        ["-200000", "-75000", "-30000"],
                        ["200000", "75000", "-20000"],
                    ],
                },
            },
        )

    def test_inverted_parent_uses_world_faces_even_below_datum(self):
        m = self.model
        m[8].RelativePlacement = m.createIfcAxis2Placement3D(
            m.createIfcCartesianPoint((0.0, 0.0, -10.0)),
            m.createIfcDirection((0.0, 0.0, -1.0)),
            m.createIfcDirection((1.0, 0.0, 0.0)),
        )
        self.assertEqual(
            self.measure(),
            {"openingZUm": -160000, "datumZUm": 20000, "verticalErrorUm": 1},
        )

    def test_metres_precision_and_rounding(self):
        m = self.model
        m[5].Prefix = None
        m[2].Precision = 1e-7
        m[13].Coordinates = (0.0, 0.0, 0.1000005)
        m[23].Coordinates = (0.0, 0.0, -0.0300005)
        m[26].Depth = 0.01
        # Two 25 µm position errors, 0.4 µm precision and two half-µm ties.
        self.assertEqual(
            self.measure(positionErrorUm=25),
            {"openingZUm": 100000, "datumZUm": -20000, "verticalErrorUm": 52},
        )
        m[2].Precision = 0.0001
        self.assertEqual(self.measure()["verticalErrorUm"], 402)

    def test_distant_parent_adds_conversion_error(self):
        m = self.model
        m[11].PlacementRelTo = m.createIfcLocalPlacement(
            None,
            m.createIfcAxis2Placement3D(m.createIfcCartesianPoint((0.0, 0.0, 1e14))),
        )
        m[13].Coordinates = (0.0, 0.0, 100.0 - 1e14)
        self.assertEqual(
            self.measure(),
            {"openingZUm": 100000, "datumZUm": -20000, "verticalErrorUm": 126},
        )

    def test_footprint(self):
        point = self.model[23]
        point.Coordinates = (99.0, -24.0, 90.0)
        self.assertEqual(self.measure()["datumZUm"], 100000)
        for x, y in (
            (100.0, -25.0),
            (101.0, 0.0),
            (-101.0, 0.0),
            (0.0, 26.0),
            (0.0, -26.0),
        ):
            with self.subTest(x=x, y=y):
                point.Coordinates = (x, y, 90.0)
                self.rejected()

    def test_manifest(self):
        for key in ("datum", "datumConfirmed", "positionErrorUm"):
            entry = ENTRY.copy()
            del entry[key]
            with self.assertRaises(ValueError):
                combustion_air(self.model[10], entry, self.trace)
        for key, values in (
            ("datum", [guid(10), guid(99), None, [guid(20)]]),
            ("datumConfirmed", [1, False, None]),
            ("positionErrorUm", [True, -1, 0.0, "0"]),
            ("scopeConfirmed", [1]),
            ("openingZUm", [100000]),
            ("datumZUm", [-20000]),
            ("verticalErrorUm", [0]),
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
            "wrong grille": lambda m: setattr(m[10], "PredefinedType", "DIFFUSER"),
            "wrong datum": lambda m: setattr(m[20], "ObjectType", "Grade"),
            "proxy type": lambda m: setattr(m[20], "PredefinedType", "NOTDEFINED"),
            "duplicate id": lambda m: setattr(m[30], "GlobalId", guid(20)),
            "missing survey": lambda m: m.remove(m[32]),
            "shared survey": lambda m: setattr(m[32], "RelatedObjects", [m[10], m[20]]),
            "missing link": lambda m: m.remove(m[30]),
            "duplicate link": lambda m: assign(m, 10, 20),
            "reverse link": lambda m: assign(m, 20, 10),
            "extra member": lambda m: setattr(m[30], "RelatedObjects", [m[20], m[10]]),
            "shared datum": lambda m: m.createIfcRelAssignsToProduct(
                guid(40),
                None,
                None,
                None,
                [m[20]],
                None,
                m.createIfcAirTerminal(guid(41)),
            ),
            "typed": lambda m: m.createIfcRelDefinesByType(
                guid(40),
                None,
                None,
                None,
                [m[10]],
                m.createIfcAirTerminalType(guid(41)),
            ),
            "assembly": lambda m: m.createIfcRelAggregates(
                guid(40), None, None, None, m[20], [m[10]]
            ),
            "units": lambda m: setattr(m[5], "Prefix", "CENTI"),
            "duplicate units": lambda m: setattr(m[3], "Units", [m[5], m[5]]),
            "precision": lambda m: setattr(m[2], "Precision", None),
            "missing shape": lambda m: setattr(m[10], "Representation", None),
            "unsupported body": lambda m: setattr(m[25], "RepresentationType", "Brep"),
            "second solid": lambda m: setattr(m[15], "Items", [m[16], m[26]]),
            "unresolved faces": lambda m: setattr(m[26], "Depth", 1e-8),
            "cycle": lambda m: setattr(m[21], "PlacementRelTo", m[21]),
        }
        for name, change in changes.items():
            with self.subTest(name=name):
                self.reset()
                change(self.model)
                self.rejected()


if __name__ == "__main__":
    unittest.main()
