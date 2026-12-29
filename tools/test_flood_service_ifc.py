"""Synthetic IFC4 flood service elevation surveys."""

import importlib.util
import unittest

if __package__:
    from .combustion_air_ifc import flood_service
else:
    from combustion_air_ifc import flood_service


def guid(n):
    return f"{n:022d}"


ENTRY = {
    "edition": "2023 ORSC",
    "source": "survey.pdf",
    "recordRef": "FS-1",
    "scopeConfirmed": True,
    "datum": guid(20),
    "datumConfirmed": True,
    "positionErrorUm": 0,
}

# Occurrence, supported type, unsupported type, expected asset.
ROLES = (
    ("IfcBoiler", "WATER", "STEAM", "boiler"),
    ("IfcElectricDistributionBoard", "DISTRIBUTIONBOARD", "SWITCHBOARD", "electrical"),
    ("IfcDuctSegment", "RIGIDSEGMENT", "FLEXIBLESEGMENT", "duct"),
    ("IfcSanitaryTerminal", "WASHHANDBASIN", "SINK", "plumbing"),
    ("IfcTank", "STORAGE", "PRESSUREVESSEL", "tank"),
)


def survey(kind="IfcBoiler", predefined="WATER"):
    return f"""ISO-10303-21;
HEADER;
FILE_DESCRIPTION(('ViewDefinition [DesignTransferView]'),'2;1');
FILE_NAME('service.ifc','2026-12-29T00:00:00',('Oregon Lean'),('Oregon Lean'),'Oregon Lean','Oregon Lean','');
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
#10={kind.upper()}('{guid(10)}',$,'Service',$,$,#11,#14,$,.{predefined}.);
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
#31=IFCPROPERTYSET('{guid(31)}',$,'OregonFloodService',$,(#33));
#32=IFCRELDEFINESBYPROPERTIES('{guid(32)}',$,$,$,(#10),#31);
#33=IFCPROPERTYSINGLEVALUE('RecordRef',$,IFCIDENTIFIER('FS-1'),$);
ENDSEC;
END-ISO-10303-21;
"""


@unittest.skipUnless(
    importlib.util.find_spec("ifcopenshell"), "optional IFC dependency"
)
class FloodService(unittest.TestCase):
    def setUp(self):
        self.reset()

    def reset(self, step=None):
        import ifcopenshell

        self.model = ifcopenshell.file.from_string(survey() if step is None else step)
        self.trace = {"existing": True}

    def measure(self, **changes):
        return flood_service(self.model[10], dict(ENTRY, **changes), self.trace)

    def rejected(self, **changes):
        with self.assertRaises(ValueError):
            self.measure(**changes)
        self.assertEqual(self.trace, {"existing": True})

    def cases(self, changes):
        for name, change in changes.items():
            with self.subTest(name=name):
                self.reset()
                change(self.model)
                self.rejected()

    def test_schema_and_measurements_for_each_asset(self):
        import ifcopenshell.validate

        for kind, predefined, _, asset in ROLES:
            with self.subTest(kind=kind):
                self.reset(survey(kind, predefined))
                logger = ifcopenshell.validate.json_logger()
                ifcopenshell.validate.validate(self.model, logger)
                self.assertEqual(logger.statements, [])
                result = self.measure()
                self.assertEqual(
                    result,
                    {
                        "bottomZUm": 100000,
                        "datumZUm": -20000,
                        "verticalErrorUm": 1,
                        "asset": asset,
                    },
                )
                for key in ("bottomZUm", "datumZUm", "verticalErrorUm"):
                    self.assertIs(type(result[key]), int)
                self.assertTrue(self.trace["existing"])
                self.assertEqual(self.trace["datum"], guid(20))
                self.assertEqual(self.trace["assignment"], guid(30))
                self.assertEqual(
                    self.trace["boxesUm"],
                    {
                        guid(10): [
                            ["-100000", "-50000", "100000"],
                            ["100000", "50000", "150000"],
                        ],
                        guid(20): [
                            ["-200000", "-75000", "-30000"],
                            ["200000", "75000", "-20000"],
                        ],
                    },
                )

    def test_only_supported_occurrences(self):
        for kind, predefined, other, asset in ROLES:
            with self.subTest(kind=kind, wrong_type=other):
                self.reset(survey(kind, other))
                self.model[10].Name = asset
                self.rejected()
            with self.subTest(kind=kind, typed=True):
                self.reset(survey(kind, predefined))
                m = self.model
                typ = m.create_entity(
                    kind + "Type", guid(41), PredefinedType=predefined
                )
                m.createIfcRelDefinesByType(guid(40), None, None, None, [m[10]], typ)
                self.rejected()
        self.reset(survey("IfcAirTerminal", "GRILLE"))
        self.rejected()
        self.reset(survey().replace("('IFC4')", "('IFC4X3_ADD2')"))
        self.rejected()

    def test_inverted_parent_uses_world_faces_even_below_datum(self):
        m = self.model
        m[8].RelativePlacement = m.createIfcAxis2Placement3D(
            m.createIfcCartesianPoint((0.0, 0.0, -10.0)),
            m.createIfcDirection((0.0, 0.0, -1.0)),
            m.createIfcDirection((1.0, 0.0, 0.0)),
        )
        self.assertEqual(
            self.measure(),
            {
                "bottomZUm": -160000,
                "datumZUm": 20000,
                "verticalErrorUm": 1,
                "asset": "boiler",
            },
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
            {
                "bottomZUm": 100000,
                "datumZUm": -20000,
                "verticalErrorUm": 52,
                "asset": "boiler",
            },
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
        self.assertEqual(self.measure()["verticalErrorUm"], 126)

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
                self.reset()
                self.model[23].Coordinates = (x, y, 90.0)
                self.rejected()

    def test_manifest(self):
        for key in ("recordRef", "datum", "datumConfirmed", "positionErrorUm"):
            with self.subTest(missing=key):
                entry = ENTRY.copy()
                del entry[key]
                with self.assertRaises(ValueError):
                    flood_service(self.model[10], entry, self.trace)
                self.assertEqual(self.trace, {"existing": True})
        for key, values in (
            ("recordRef", ["FS-2", "fs-1", None]),
            ("datum", [guid(10), guid(99), None, [guid(20)]]),
            ("datumConfirmed", [1, False, None]),
            ("positionErrorUm", [True, -1, 0.0, "0"]),
            ("scopeConfirmed", [1]),
            ("asset", ["boiler"]),
            ("bottomZUm", [100000]),
            ("datumZUm", [-20000]),
            ("verticalErrorUm", [0]),
        ):
            for value in values:
                with self.subTest(key=key, value=value):
                    self.rejected(**{key: value})

    def test_local_record(self):
        def mark(m, name="RecordRef"):
            return m.createIfcPropertySingleValue(
                name, None, m.createIfcIdentifier(ENTRY["recordRef"])
            )

        def extra_set(m, name, subject=10):
            pset = m.createIfcPropertySet(guid(41), None, name, None, [mark(m)])
            m.createIfcRelDefinesByProperties(
                guid(40), None, None, None, [m[subject]], pset
            )

        self.cases(
            {
                "absent": lambda m: m.remove(m[32]),
                "unnamed set": lambda m: setattr(m[31], "Name", None),
                "wrong set": lambda m: setattr(m[31], "Name", "OregonCombustionAir"),
                "set alias": lambda m: setattr(m[31], "Name", " oregonfloodservice "),
                "duplicate set": lambda m: extra_set(m, "OregonFloodService"),
                "ambiguous set": lambda m: extra_set(m, " oregonfloodservice "),
                "datum record": lambda m: extra_set(m, "OregonFloodService", 20),
                "datum alias": lambda m: extra_set(m, " oregonfloodservice ", 20),
                "shared relation": lambda m: setattr(
                    m[32], "RelatedObjects", [m[10], m[20]]
                ),
                "shared set": lambda m: m.createIfcRelDefinesByProperties(
                    guid(40), None, None, None, [m[20]], m[31]
                ),
                "shared property": lambda m: m.createIfcPropertySet(
                    guid(40), None, "Other", None, [m[33]]
                ),
                "wrong property": lambda m: setattr(m[33], "Name", "RecordREF"),
                "empty property name": lambda m: setattr(m[33], "Name", ""),
                "duplicate property": lambda m: setattr(
                    m[31], "HasProperties", [m[33], mark(m)]
                ),
                "ambiguous property": lambda m: setattr(
                    m[31], "HasProperties", [m[33], mark(m, " recordref ")]
                ),
                "wrong value": lambda m: setattr(
                    m[33], "NominalValue", m.createIfcIdentifier("FS-2")
                ),
                "label": lambda m: setattr(
                    m[33], "NominalValue", m.createIfcLabel("FS-1")
                ),
                "no value": lambda m: setattr(m[33], "NominalValue", None),
                "unit": lambda m: setattr(m[33], "Unit", m[5]),
            }
        )

    def test_exclusive_datum(self):
        def assign(m, parent, child):
            m.createIfcRelAssignsToProduct(
                guid(40), None, None, None, [m[child]], None, m[parent]
            )

        self.cases(
            {
                "wrong datum": lambda m: setattr(m[20], "ObjectType", "Grade"),
                "datum alias": lambda m: setattr(m[20], "ObjectType", " flooddatum "),
                "proxy type": lambda m: setattr(m[20], "PredefinedType", "NOTDEFINED"),
                "duplicate id": lambda m: setattr(m[30], "GlobalId", guid(20)),
                "missing link": lambda m: m.remove(m[30]),
                "duplicate link": lambda m: assign(m, 10, 20),
                "reverse link": lambda m: assign(m, 20, 10),
                "extra member": lambda m: setattr(
                    m[30], "RelatedObjects", [m[20], m[10]]
                ),
                "shared datum": lambda m: m.createIfcRelAssignsToProduct(
                    guid(40),
                    None,
                    None,
                    None,
                    [m[20]],
                    None,
                    m.createIfcBoiler(guid(41)),
                ),
                "typed datum": lambda m: m.createIfcRelDefinesByType(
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
            }
        )

    def test_plain_complete_bodies(self):
        def check_body(n):
            self.cases(
                {
                    "projection": lambda m: m.createIfcRelProjectsElement(
                        guid(40),
                        None,
                        None,
                        None,
                        m[n],
                        m.createIfcProjectionElement(guid(41)),
                    ),
                    "opening": lambda m: m.createIfcRelVoidsElement(
                        guid(40),
                        None,
                        None,
                        None,
                        m[n],
                        m.createIfcOpeningElement(guid(41)),
                    ),
                    "no placement": lambda m: setattr(m[n], "ObjectPlacement", None),
                    "no shape": lambda m: setattr(m[n], "Representation", None),
                    "no representation": lambda m: setattr(
                        m[n + 4], "Representations", []
                    ),
                    "no solid": lambda m: setattr(m[n + 5], "Items", []),
                    "wrong name": lambda m: setattr(
                        m[n + 5], "RepresentationIdentifier", "body"
                    ),
                    "wrong body": lambda m: setattr(
                        m[n + 5], "RepresentationType", "Brep"
                    ),
                    "second solid": lambda m: setattr(
                        m[n + 5], "Items", [m[16], m[26]]
                    ),
                    "missing profile": lambda m: m.remove(m[n + 7]),
                    "round profile": lambda m: setattr(
                        m[n + 6],
                        "SweptArea",
                        m.createIfcCircleProfileDef("AREA", None, None, 50.0),
                    ),
                    "unresolved faces": lambda m: setattr(m[n + 6], "Depth", 1e-8),
                    "cycle": lambda m: setattr(m[n + 1], "PlacementRelTo", m[n + 1]),
                }
            )

        for n in (10, 20):
            with self.subTest(product=n):
                check_body(n)

    def test_project(self):
        self.cases(
            {
                "units": lambda m: setattr(m[5], "Prefix", "CENTI"),
                "duplicate units": lambda m: setattr(m[3], "Units", [m[5], m[5]]),
                "precision": lambda m: setattr(m[2], "Precision", None),
            }
        )


if __name__ == "__main__":
    unittest.main()
