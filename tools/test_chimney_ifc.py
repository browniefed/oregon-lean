"""Synthetic IFC4 masonry chimney passage surveys."""

import importlib.util
import unittest

if __package__:
    from .chimney_ifc import chimney
else:
    from chimney_ifc import chimney


def guid(n):
    return f"{n:022d}"


ENTRY = {
    "edition": "2023 ORSC",
    "source": "survey.pdf",
    "recordRef": "CH-1",
    "scopeConfirmed": True,
    "passage": guid(20),
    "connectors": [guid(40), guid(50)],
    "areasConfirmed": True,
    "positionErrorUm": 0,
}


def box(n, kind, origin, x, y):
    return f"""#{n}=IFCBUILDINGELEMENTPROXY('{guid(n)}',$,'Box',$,'{kind}',#{n + 1},#{n + 4},$,.USERDEFINED.);
#{n + 1}=IFCLOCALPLACEMENT(#8,#{n + 2});
#{n + 2}=IFCAXIS2PLACEMENT3D(#{n + 3},$,$);
#{n + 3}=IFCCARTESIANPOINT({origin});
#{n + 4}=IFCPRODUCTDEFINITIONSHAPE($,$,(#{n + 5}));
#{n + 5}=IFCSHAPEREPRESENTATION(#2,'Body','SweptSolid',(#{n + 6}));
#{n + 6}=IFCEXTRUDEDAREASOLID(#{n + 7},$,#7,10.);
#{n + 7}=IFCRECTANGLEPROFILEDEF(.AREA.,$,$,{x},{y});
"""


STEP = f"""ISO-10303-21;
HEADER;
FILE_DESCRIPTION(('ViewDefinition [DesignTransferView]'),'2;1');
FILE_NAME('chimney.ifc','2026-12-29T00:00:00',('Oregon Lean'),('Oregon Lean'),'Oregon Lean','Oregon Lean','');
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
#10=IFCCHIMNEY('{guid(10)}',$,'Chimney',$,'ExistingMasonry',#8,$,$,.USERDEFINED.);
{box(20, "ChimneyPassage", "(0.,0.,0.)", "200.", "100.")}{box(40, "ConnectorOpening", "(5000.,0.,900.)", "150.", "100.")}{box(50, "ConnectorOpening", "(0.,0.,0.)", "100.", "80.")}#30=IFCRELASSIGNSTOPRODUCT('{guid(30)}',$,$,$,(#50,#20,#40),$,#10);
#31=IFCPROPERTYSET('{guid(31)}',$,'OregonChimney',$,(#33));
#32=IFCRELDEFINESBYPROPERTIES('{guid(32)}',$,$,$,(#10),#31);
#33=IFCPROPERTYSINGLEVALUE('RecordRef',$,IFCIDENTIFIER('CH-1'),$);
ENDSEC;
END-ISO-10303-21;
"""


@unittest.skipUnless(
    importlib.util.find_spec("ifcopenshell"), "optional IFC dependency"
)
class Chimney(unittest.TestCase):
    def setUp(self):
        self.reset()
        self.trace = {"existing": True}

    def reset(self, step=STEP):
        import ifcopenshell

        self.model = ifcopenshell.file.from_string(step)

    def measure(self, **changes):
        return chimney(self.model[10], dict(ENTRY, **changes), self.trace)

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
        # The boxes overlap or sit far apart: position carries no meaning.
        self.assertEqual(
            survey,
            {
                "passageMm2": {"value": 20000, "error": 1},
                "connectorsMm2": [
                    {"value": 15000, "error": 1},
                    {"value": 8000, "error": 1},
                ],
            },
        )
        self.assertEqual(list(survey), ["passageMm2", "connectorsMm2"])
        for point in [survey["passageMm2"], *survey["connectorsMm2"]]:
            self.assertEqual(list(point), ["value", "error"])
            self.assertTrue(all(type(n) is int and n >= 0 for n in point.values()))
        self.assertEqual(
            self.trace,
            {
                "existing": True,
                "passage": guid(20),
                "connectors": [guid(40), guid(50)],
                "assignment": guid(30),
                "boxesUm": {
                    guid(20): [
                        ["-100000", "-50000", "0"],
                        ["100000", "50000", "10000"],
                    ],
                    guid(40): [
                        ["4925000", "-50000", "900000"],
                        ["5075000", "50000", "910000"],
                    ],
                    guid(50): [["-50000", "-40000", "0"], ["50000", "40000", "10000"]],
                },
            },
        )
        self.assertEqual(list(self.trace["boxesUm"]), [guid(20), guid(40), guid(50)])
        self.assertIsNot(self.trace["connectors"], ENTRY["connectors"])

    def test_manifest_order_and_single_connector(self):
        ids = [guid(50), guid(40)]
        self.assertEqual(
            [p["value"] for p in self.measure(connectors=ids)["connectorsMm2"]],
            [8000, 15000],
        )
        self.assertEqual(self.trace["connectors"], ids)
        self.model[30].RelatedObjects = [self.model[20], self.model[40]]
        self.assertEqual(
            self.measure(connectors=[guid(40)]),
            {
                "passageMm2": {"value": 20000, "error": 1},
                "connectorsMm2": [{"value": 15000, "error": 1}],
            },
        )

    def test_quarter_turn_keeps_plan_area(self):
        m = self.model
        m[22].RefDirection = m.createIfcDirection((0.0, 1.0, 0.0))
        m[22].Axis = m.createIfcDirection((0.0, 0.0, 1.0))
        self.assertEqual(self.measure()["passageMm2"], {"value": 20000, "error": 1})
        self.assertEqual(
            self.trace["boxesUm"][guid(20)],
            [["-50000", "-100000", "0"], ["50000", "100000", "10000"]],
        )

    def test_position_error_and_precision(self):
        # Each face moves by 25 µm: 200.05 * 100.05 - 20000 = 15.0025 mm²,
        # 150.05 * 100.05 - 15000 = 12.5025 and 100.05 * 80.05 - 8000 = 9.0025
        # before precision.
        self.assertEqual(
            self.measure(positionErrorUm=25),
            {
                "passageMm2": {"value": 20000, "error": 16},
                "connectorsMm2": [
                    {"value": 15000, "error": 13},
                    {"value": 8000, "error": 10},
                ],
            },
        )
        # Faces that may cross leave a zero lower area, not a negative one.
        self.assertEqual(
            self.measure(positionErrorUm=60000)["passageMm2"],
            {"value": 20000, "error": 50401},
        )
        # 0.1 mm of precision moves each face by up to 200 µm.
        self.model[2].Precision = 0.1
        self.assertEqual(self.measure()["passageMm2"], {"value": 20000, "error": 121})

    def test_metres(self):
        m = self.model
        m[5].Prefix = None
        for n in (20, 40, 50):
            m[n + 3].Coordinates = (0.0, 0.0, 0.0)
            m[n + 6].Depth = 0.01
        m[27].XDim, m[27].YDim = 0.2, 0.1
        m[47].XDim, m[47].YDim = 0.15, 0.1
        m[57].XDim, m[57].YDim = 0.1, 0.08
        self.assertEqual(
            [p["value"] for p in self.measure()["connectorsMm2"]], [15000, 8000]
        )
        self.assertEqual(self.measure()["passageMm2"]["value"], 20000)

    def test_manifest(self):
        for key in ("passage", "connectors", "areasConfirmed", "positionErrorUm"):
            entry = ENTRY.copy()
            del entry[key]
            with self.assertRaises(ValueError):
                chimney(self.model[10], entry, self.trace)
        for key, values in (
            ("passage", [guid(10), guid(40), guid(99), None, [guid(20)]]),
            (
                "connectors",
                [
                    [],
                    None,
                    guid(40),
                    (guid(40), guid(50)),
                    [guid(40)],
                    [guid(40), guid(40)],
                    [guid(40), guid(50), guid(50)],
                    [guid(40), guid(50), guid(20)],
                    [guid(40), guid(50), guid(99)],
                    [guid(40), None],
                    [guid(40), [guid(50)]],
                ],
            ),
            ("areasConfirmed", [1, False, None]),
            ("positionErrorUm", [True, -1, 0.0, "0", [0, 0, 0]]),
            ("scopeConfirmed", [1]),
            ("passageMm2", [20000]),
            ("connectorsMm2", [[15000, 8000]]),
        ):
            for value in values:
                with self.subTest(key=key, value=value):
                    self.rejected(**{key: value})

    def test_invalid_surveys(self):
        self.reset(STEP.replace("('IFC4')", "('IFC4X3_ADD2')"))
        self.rejected()

        def assign(m, parent, *children):
            m.createIfcRelAssignsToProduct(
                guid(60), None, None, None, [m[c] for c in children], None, m[parent]
            )

        def typed(m, n, kind="IfcBuildingElementProxyType"):
            m.createIfcRelDefinesByType(
                guid(60), None, None, None, [m[n]], m.create_entity(kind, guid(61))
            )

        changes = {
            "wrong chimney": lambda m: setattr(m[10], "ObjectType", "Factory"),
            "chimney type": lambda m: setattr(m[10], "PredefinedType", "NOTDEFINED"),
            "wrong passage": lambda m: setattr(m[20], "ObjectType", "Flue"),
            "passage as connector": lambda m: setattr(
                m[20], "ObjectType", "ConnectorOpening"
            ),
            "connector as passage": lambda m: setattr(
                m[40], "ObjectType", "ChimneyPassage"
            ),
            "connector type": lambda m: setattr(m[50], "PredefinedType", "NOTDEFINED"),
            "duplicate id": lambda m: setattr(m[30], "GlobalId", guid(20)),
            "duplicate box id": lambda m: setattr(m[50], "GlobalId", guid(40)),
            "missing survey": lambda m: m.remove(m[32]),
            "shared survey": lambda m: setattr(m[32], "RelatedObjects", [m[10], m[20]]),
            "missing link": lambda m: m.remove(m[30]),
            "split links": lambda m: (
                setattr(m[30], "RelatedObjects", [m[20], m[40]]),
                assign(m, 10, 50),
            ),
            "duplicate link": lambda m: assign(m, 10, 20, 40, 50),
            "reverse link": lambda m: assign(m, 20, 10),
            "nested link": lambda m: assign(m, 20, 40),
            "missing member": lambda m: setattr(
                m[30], "RelatedObjects", [m[20], m[40]]
            ),
            "chimney member": lambda m: setattr(
                m[30], "RelatedObjects", [m[20], m[40], m[50], m[10]]
            ),
            "extra member": lambda m: setattr(
                m[30],
                "RelatedObjects",
                [
                    m[20],
                    m[40],
                    m[50],
                    m.createIfcBuildingElementProxy(
                        guid(60), None, None, None, "ConnectorOpening"
                    ),
                ],
            ),
            "link kind": lambda m: setattr(m[30], "RelatedObjectsType", "ACTOR"),
            "shared connector": lambda m: m.createIfcRelAssignsToProduct(
                guid(60),
                None,
                None,
                None,
                [m[40]],
                None,
                m.createIfcBuildingElementProxy(guid(61)),
            ),
            "typed": lambda m: typed(m, 10, "IfcChimneyType"),
            "typed passage": lambda m: typed(m, 20),
            "typed connector": lambda m: typed(m, 50),
            "assembly": lambda m: m.createIfcRelAggregates(
                guid(60), None, None, None, m[10], [m[20]]
            ),
            "units": lambda m: setattr(m[5], "Prefix", "CENTI"),
            "duplicate units": lambda m: setattr(m[3], "Units", [m[5], m[5]]),
            "precision": lambda m: setattr(m[2], "Precision", None),
            "missing passage shape": lambda m: setattr(m[20], "Representation", None),
            "missing connector shape": lambda m: setattr(m[50], "Representation", None),
            "unsupported body": lambda m: setattr(m[45], "RepresentationType", "Brep"),
            "second solid": lambda m: setattr(m[25], "Items", [m[26], m[46]]),
            "unresolved plan": lambda m: setattr(m[57], "XDim", 1e-8),
            "cycle": lambda m: setattr(m[41], "PlacementRelTo", m[41]),
        }
        for name, change in changes.items():
            with self.subTest(name=name):
                self.reset()
                change(self.model)
                self.rejected()
        self.reset()
        other = self.model.createIfcBuildingElementProxy(guid(60))
        with self.assertRaises(ValueError):
            chimney(other, ENTRY, self.trace)
        self.assertEqual(self.trace, {"existing": True})


if __name__ == "__main__":
    unittest.main()
