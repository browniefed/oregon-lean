"""Reusable IFC4 cooking exhaust role and hood box survey."""

import importlib.util
import json
import unittest
from copy import deepcopy

if __package__:
    from .cooking_exhaust_ifc import cooking_exhaust
else:
    from cooking_exhaust_ifc import cooking_exhaust


def guid(number):
    return f"{number:022d}"


COOKER, HOOD, CABINET, SHELF, GROUP, LINK = 100, 200, 300, 400, 500, 501
ENTRY = {
    "edition": "2023 ORSC",
    "source": "survey.pdf",
    "recordRef": "CK-1",
    "scopeConfirmed": True,
    "layoutConfirmed": True,
    "group": guid(GROUP),
    "equipment": guid(HOOD),
    "overhead": [guid(CABINET), guid(SHELF)],
    "positionErrorUm": 0,
}


def element(n, kind, label, origin, size, tail="USERDEFINED"):
    """Eight entities from n: occurrence, placement and body."""
    x, y, z = origin
    width, depth, height = size
    return f"""#{n}={kind}('{guid(n)}',$,'Member',$,{label},#{n + 1},#{n + 4},$,.{tail}.);
#{n + 1}=IFCLOCALPLACEMENT(#8,#{n + 2});
#{n + 2}=IFCAXIS2PLACEMENT3D(#{n + 3},$,$);
#{n + 3}=IFCCARTESIANPOINT(({x}.,{y}.,{z}.));
#{n + 4}=IFCPRODUCTDEFINITIONSHAPE($,$,(#{n + 5}));
#{n + 5}=IFCSHAPEREPRESENTATION(#2,'Body','SweptSolid',(#{n + 6}));
#{n + 6}=IFCEXTRUDEDAREASOLID(#{n + 7},$,#7,{height}.);
#{n + 7}=IFCRECTANGLEPROFILEDEF(.AREA.,$,$,{width}.,{depth}.);"""


# World boxes in mm:
#   cooker   x -380..380  y -325..325  z 0..900
#   hood     x -450..450  y -350..350  z 1650..1800
#   cabinet  x -450..450  y -25..325   z 2000..2500
#   shelf    x 400..700   y -300..300  z 1900..1920
# The shelf lies over the hood but beside the cooker.
STEP = f"""ISO-10303-21;
HEADER;
FILE_DESCRIPTION(('ViewDefinition [DesignTransferView]'),'2;1');
FILE_NAME('cooking.ifc','2026-12-29T00:00:00',('Oregon Lean'),('Oregon Lean'),'Oregon Lean','Oregon Lean','');
FILE_SCHEMA(('IFC4'));
ENDSEC;
DATA;
#1=IFCPROJECT('{guid(1)}',$,'Cooking survey',$,$,$,$,(#2),#3);
#2=IFCGEOMETRICREPRESENTATIONCONTEXT($,'Model',3,1.E-6,#4,$);
#3=IFCUNITASSIGNMENT((#5));
#4=IFCAXIS2PLACEMENT3D(#6,$,$);
#5=IFCSIUNIT(*,.LENGTHUNIT.,.MILLI.,.METRE.);
#6=IFCCARTESIANPOINT((0.,0.,0.));
#7=IFCDIRECTION((0.,0.,1.));
#8=IFCLOCALPLACEMENT($,#4);
{element(COOKER, "IFCELECTRICAPPLIANCE", "$", (0, 0, 0), (760, 650, 900), "ELECTRICCOOKER")}
#{COOKER + 8}=IFCPROPERTYSET('{guid(COOKER + 8)}',$,'OregonCookingExhaust',$,(#{COOKER + 10}));
#{COOKER + 9}=IFCRELDEFINESBYPROPERTIES('{guid(COOKER + 9)}',$,$,$,(#{COOKER}),#{COOKER + 8});
#{COOKER + 10}=IFCPROPERTYSINGLEVALUE('RecordRef',$,IFCIDENTIFIER('CK-1'),$);
{element(HOOD, "IFCFAN", "'Hood'", (0, 0, 1650), (900, 700, 150))}
{element(CABINET, "IFCBUILDINGELEMENTPROXY", "'HoodClearanceSurface'", (0, 150, 2000), (900, 350, 500))}
{element(SHELF, "IFCBUILDINGELEMENTPROXY", "'HoodClearanceSurface'", (550, 0, 1900), (300, 600, 20))}
#{GROUP}=IFCGROUP('{guid(GROUP)}',$,'Range',$,'CookingExhaust');
#{LINK}=IFCRELASSIGNSTOGROUP('{guid(LINK)}',$,$,$,(#{SHELF},#{COOKER},#{CABINET},#{HOOD}),$,#{GROUP});
ENDSEC;
END-ISO-10303-21;
"""


def reading(value, error=1):
    return {"value": value, "error": error}


EXPECTED = {
    "equipment": "hood",
    "overheadPresent": True,
    "cookerWidthUm": reading(760000),
    "hoodWidthUm": reading(900000),
    "coversFootprint": True,
    "overheadGapUm": reading(100000),
}
ROLE = {"equipment": "hood", "overheadPresent": True}


@unittest.skipUnless(
    importlib.util.find_spec("ifcopenshell"), "optional IFC dependency"
)
class CookingExhaust(unittest.TestCase):
    def setUp(self):
        import ifcopenshell

        ifcopenshell.get_log()
        self.model = ifcopenshell.file.from_string(STEP)
        self.assertFalse(ifcopenshell.get_log())
        self.entry = deepcopy(ENTRY)
        self.trace = {"existing": True}

    def measure(self):
        return cooking_exhaust(self.model.by_guid(guid(COOKER)), self.entry, self.trace)

    def rejected(self):
        before = deepcopy(self.trace)
        with self.assertRaises(ValueError):
            self.measure()
        self.assertEqual(self.trace, before)

    def unlist(self, *numbers):
        """Drop members from the manifest, the group and the model."""
        link = self.model[LINK]
        gone = [self.model[n] for n in numbers]
        link.RelatedObjects = [o for o in link.RelatedObjects if o not in gone]
        for obj in gone:
            self.model.remove(obj)
        ids = {guid(n) for n in numbers}
        self.entry["overhead"] = [k for k in self.entry["overhead"] if k not in ids]
        if self.entry["equipment"] in ids:
            self.entry["equipment"] = None

    def test_schema(self):
        import ifcopenshell.validate

        logger = ifcopenshell.validate.json_logger()
        ifcopenshell.validate.validate(
            self.model, logger, express_rules=bool(importlib.util.find_spec("pytest"))
        )
        self.assertEqual(logger.statements, [])

    def test_measurements_and_trace(self):
        self.assertEqual(self.measure(), EXPECTED)
        self.assertTrue(self.trace["existing"])
        self.assertEqual(self.trace["group"], guid(GROUP))
        self.assertEqual(self.trace["assignment"], guid(LINK))
        self.assertEqual(self.trace["omitted"], {})
        self.assertEqual(
            self.trace["boxesUm"],
            {
                guid(COOKER): [["-380000", "-325000", "0"], ["380000", "325000", "900000"]],
                guid(HOOD): [
                    ["-450000", "-350000", "1650000"],
                    ["450000", "350000", "1800000"],
                ],
                guid(CABINET): [
                    ["-450000", "-25000", "2000000"],
                    ["450000", "325000", "2500000"],
                ],
                guid(SHELF): [
                    ["400000", "-300000", "1900000"],
                    ["700000", "300000", "1920000"],
                ],
            },
        )
        json.dumps(self.trace)
        self.entry["overhead"].reverse()
        self.assertEqual(self.measure(), EXPECTED)

    def test_roles(self):
        for label, role in (
            ("DuctlessHood", "ductless"),
            ("Downdraft", "downdraft"),
            ("Integral", "integral"),
        ):
            with self.subTest(label=label):
                self.model[HOOD].ObjectType = label
                want = dict(EXPECTED, equipment=role)
                if role != "ductless":
                    want = {"equipment": role, "overheadPresent": True}
                self.assertEqual(self.measure(), want)
        self.assertEqual(self.trace["boxesUm"], {})
        self.assertEqual(self.trace["omitted"], {})
        for label in ("hood", "Hood ", "Canopy", None):
            with self.subTest(label=label):
                self.model[HOOD].ObjectType = label
                self.rejected()

    def test_no_equipment_or_overhead(self):
        self.entry["equipment"] = None
        self.rejected()
        self.unlist(HOOD)
        self.assertEqual(
            self.measure(), {"equipment": "none", "overheadPresent": True}
        )
        self.unlist(CABINET, SHELF)
        self.assertEqual(
            self.measure(), {"equipment": "none", "overheadPresent": False}
        )
        self.assertEqual(self.trace["boxesUm"], {})

    def test_hood_without_overhead(self):
        self.unlist(CABINET, SHELF)
        want = dict(EXPECTED, overheadPresent=False)
        del want["overheadGapUm"]
        self.assertEqual(self.measure(), want)
        self.assertEqual(self.trace["omitted"], {})

    def test_footprint(self):
        point = self.model[HOOD + 3]
        for origin, covers in (
            ((70.0, 25.0, 1650.0), True),  # clear by 0 on two edges is ambiguous
            ((69.0, 24.0, 950.0), True),
            ((71.0, 0.0, 1650.0), False),
            ((0.0, -26.0, 1650.0), False),
            ((0.0, 0.0, 899.0), False),
            ((2000.0, 0.0, 1650.0), False),
        ):
            with self.subTest(origin=origin):
                point.Coordinates = origin
                got = self.measure()
                self.assertEqual(got["hoodWidthUm"], reading(900000))
                if origin[:2] == (70.0, 25.0):
                    self.assertNotIn("coversFootprint", got)
                    self.assertIn("coversFootprint", self.trace["omitted"])
                else:
                    self.assertIs(got["coversFootprint"], covers)
        # A hood no wider than the cooker has no decidable edge.
        point.Coordinates = (0.0, 0.0, 1650.0)
        self.model[HOOD + 7].XDim = 760.0
        got = self.measure()
        self.assertEqual(got["hoodWidthUm"], got["cookerWidthUm"])
        self.assertNotIn("coversFootprint", got)
        self.model[HOOD + 7].XDim = 759.0
        self.assertIs(self.measure()["coversFootprint"], False)
        # Touching the cooker top is within the position error.
        self.model[HOOD + 7].XDim = 900.0
        point.Coordinates = (0.0, 0.0, 900.0)
        self.assertNotIn("coversFootprint", self.measure())

    def test_overhead_gap_from_hood_top(self):
        model = self.model
        # The shelf is over the hood only, 100 above its top and 1000 above
        # the cooker, whose own clearance is not measured.
        self.assertEqual(self.measure()["overheadGapUm"], reading(100000))
        model[COOKER + 3].Coordinates = (0.0, 0.0, -500.0)
        model[COOKER + 7].XDim = 100.0
        self.assertEqual(self.measure()["overheadGapUm"], reading(100000))
        model[HOOD + 3].Coordinates = (0.0, 0.0, 1700.0)
        self.assertEqual(self.measure()["overheadGapUm"], reading(50000))
        model[HOOD + 6].Depth = 120.0
        self.assertEqual(self.measure()["overheadGapUm"], reading(80000))
        # A surface over the cooker but beside a narrow hood does not count.
        model[HOOD + 7].XDim = 700.0
        self.assertEqual(self.measure()["overheadGapUm"], reading(180000))

    def test_multiple_overhead_surfaces(self):
        model = self.model
        shelf, cabinet = model[SHELF + 3], model[CABINET + 3]
        # The least gap governs whichever surface is listed first.
        for order in (1, -1):
            self.entry["overhead"] = ENTRY["overhead"][::order]
            cabinet.Coordinates = (0.0, 150.0, 2000.0)
            self.assertEqual(self.measure()["overheadGapUm"], reading(100000))
            cabinet.Coordinates = (0.0, 150.0, 1850.0)
            self.assertEqual(self.measure()["overheadGapUm"], reading(50000))
        cabinet.Coordinates = (0.0, 150.0, 2000.0)
        # A third surface joins the same assignment and manifest.
        soffit = model.createIfcBuildingElementProxy(
            guid(800),
            None,
            None,
            None,
            "HoodClearanceSurface",
            model.createIfcLocalPlacement(
                model[8],
                model.createIfcAxis2Placement3D(
                    model.createIfcCartesianPoint((-400.0, 0.0, 1830.0))
                ),
            ),
            model.createIfcProductDefinitionShape(
                None,
                None,
                [
                    model.createIfcShapeRepresentation(
                        model[2],
                        "Body",
                        "SweptSolid",
                        [
                            model.createIfcExtrudedAreaSolid(
                                model.createIfcRectangleProfileDef(
                                    "AREA", None, None, 200.0, 200.0
                                ),
                                None,
                                model[7],
                                40.0,
                            )
                        ],
                    )
                ],
            ),
            None,
            "USERDEFINED",
        )
        self.rejected()
        self.entry["overhead"].insert(1, guid(800))
        self.rejected()
        model[LINK].RelatedObjects = [*model[LINK].RelatedObjects, soffit]
        self.assertEqual(self.measure()["overheadGapUm"], reading(30000))
        self.assertEqual(len(self.trace["boxesUm"]), 5)
        # Surfaces clear of the hood footprint drop out one at a time.
        soffit.ObjectPlacement.RelativePlacement.Location.Coordinates = (
            -551.0,
            0.0,
            1830.0,
        )
        self.assertEqual(self.measure()["overheadGapUm"], reading(100000))
        shelf.Coordinates = (601.0, 0.0, 1900.0)
        self.assertEqual(self.measure()["overheadGapUm"], reading(200000))
        shelf.Coordinates = (0.0, 651.0, 1900.0)
        self.assertEqual(self.measure()["overheadGapUm"], reading(200000))
        # An edge to edge surface may or may not overlap.
        shelf.Coordinates = (600.0, 0.0, 1900.0)
        got = self.measure()
        self.assertEqual(got, {k: v for k, v in EXPECTED.items() if k != "overheadGapUm"})
        self.assertEqual(list(self.trace["omitted"]), ["overheadGapUm"])
        # Resting on the hood top saturates, while a lower one is not overhead.
        shelf.Coordinates = (550.0, 0.0, 1800.0)
        self.assertEqual(self.measure()["overheadGapUm"], reading(0))
        shelf.Coordinates = (550.0, 0.0, 1799.0)
        self.assertNotIn("overheadGapUm", self.measure())
        # No listed surface lies over the hood.
        shelf.Coordinates = (2000.0, 0.0, 1900.0)
        soffit.ObjectPlacement.RelativePlacement.Location.Coordinates = (0.0, 0.0, 1000.0)
        soffit.Representation.Representations[0].Items[0].SweptArea.XDim = 100.0
        cabinet.Coordinates = (0.0, 2000.0, 2000.0)
        got = self.measure()
        self.assertNotIn("overheadGapUm", got)
        self.assertIs(got["overheadPresent"], True)

    def test_independent_geometry(self):
        import ifcopenshell

        model = self.model
        no_gap = {k: v for k, v in EXPECTED.items() if k != "overheadGapUm"}
        hood_only = dict(ROLE, hoodWidthUm=reading(900000), overheadGapUm=reading(100000))
        model[SHELF + 5].RepresentationType = "Brep"
        self.assertEqual(self.measure(), no_gap)
        self.assertEqual(list(self.trace["omitted"]), ["overheadGapUm"])
        self.assertEqual(
            list(self.trace["boxesUm"]), [guid(COOKER), guid(HOOD), guid(CABINET)]
        )
        model[HOOD + 2].Axis = model.createIfcDirection((0.0, 0.6, 0.8))
        model[HOOD + 2].RefDirection = model.createIfcDirection((1.0, 0.0, 0.0))
        self.assertEqual(self.measure(), dict(ROLE, cookerWidthUm=reading(760000)))
        self.assertEqual(
            list(self.trace["omitted"]),
            ["hoodWidthUm", "coversFootprint", "overheadGapUm"],
        )
        self.assertEqual(list(self.trace["boxesUm"]), [guid(COOKER), guid(CABINET)])
        self.unlist(CABINET, SHELF)
        self.assertEqual(
            self.measure(),
            {
                "equipment": "hood",
                "overheadPresent": False,
                "cookerWidthUm": reading(760000),
            },
        )
        self.assertEqual(
            list(self.trace["omitted"]), ["hoodWidthUm", "coversFootprint"]
        )

        def turned(m):
            return m.createIfcAxis2Placement2D(
                m.createIfcCartesianPoint((0.0, 0.0)), m.createIfcDirection((0.6, 0.8))
            )

        cooker = (
            lambda m: setattr(m[COOKER], "Representation", None),
            lambda m: setattr(m[COOKER], "ObjectPlacement", None),
            lambda m: setattr(m[COOKER + 7], "XDim", 1e-9),
            lambda m: setattr(m[COOKER + 6], "Depth", 0.0),
            lambda m: setattr(
                m[COOKER + 6], "ExtrudedDirection", m.createIfcDirection((1.0, 0.0, 0.0))
            ),
            lambda m: setattr(m[COOKER + 7], "Position", turned(m)),
        )
        project = (
            lambda m: setattr(m[5], "Prefix", "CENTI"),
            lambda m: setattr(m[2], "Precision", None),
            lambda m: setattr(m[2], "CoordinateSpaceDimension", 2),
        )
        for want, missing, changes in (
            (hood_only, ["cookerWidthUm", "coversFootprint"], cooker),
            (ROLE, ["cookerWidthUm", "hoodWidthUm", "coversFootprint", "overheadGapUm"], project),
        ):
            for index, change in enumerate(changes):
                with self.subTest(missing=missing, index=index):
                    self.model = ifcopenshell.file.from_string(STEP)
                    self.entry = deepcopy(ENTRY)
                    change(self.model)
                    self.assertEqual(self.measure(), want)
                    self.assertEqual(list(self.trace["omitted"]), missing)
                    self.assertNotIn(guid(COOKER), self.trace["boxesUm"])
                    self.assertTrue(all(self.trace["omitted"].values()))
                    json.dumps(self.trace)

    def test_rotation_and_nested_frames(self):
        model = self.model
        root = model.createIfcLocalPlacement(
            None,
            model.createIfcAxis2Placement3D(
                model.createIfcCartesianPoint((10.0, 30.0, -20.0)),
                model.createIfcDirection((0.0, 0.0, 1.0)),
                model.createIfcDirection((0.0, -1.0, 0.0)),
            ),
        )
        model[8].PlacementRelTo = root
        # A quarter turn in plan swaps which extent is the world X width.
        want = dict(EXPECTED, cookerWidthUm=reading(650000), hoodWidthUm=reading(700000))
        self.assertEqual(self.measure(), want)
        self.assertEqual(
            self.trace["boxesUm"][guid(SHELF)],
            [["-290000", "-670000", "1880000"], ["310000", "-370000", "1900000"]],
        )
        model[HOOD + 1].PlacementRelTo = model[CABINET + 1]
        model[HOOD + 3].Coordinates = (0.0, -150.0, -350.0)
        self.assertEqual(self.measure(), want)
        # Turning the profile alone restores the hood width.
        model[HOOD + 7].Position = model.createIfcAxis2Placement2D(
            model.createIfcCartesianPoint((0.0, 0.0)),
            model.createIfcDirection((0.0, 1.0)),
        )
        got = self.measure()
        self.assertEqual(got["hoodWidthUm"], reading(900000))
        self.assertIs(got["coversFootprint"], False)
        self.assertEqual(got["overheadGapUm"], reading(200000))

    def test_metres_precision_and_position_error(self):
        import ifcopenshell

        self.model = model = ifcopenshell.file.from_string(STEP)
        model[5].Prefix = None
        model[2].Precision = 1e-9
        for point in model.by_type("IfcCartesianPoint"):
            point.Coordinates = [x / 1000 for x in point.Coordinates]
        for n in (COOKER, HOOD, CABINET, SHELF):
            model[n + 6].Depth /= 1000
            model[n + 7].XDim /= 1000
            model[n + 7].YDim /= 1000
        self.assertEqual(self.measure(), EXPECTED)
        self.entry["positionErrorUm"] = 50
        # Two faces move for a width and two boxes for a gap.
        want = {
            key: reading(value["value"], 101) if key.endswith("Um") else value
            for key, value in EXPECTED.items()
        }
        self.assertEqual(self.measure(), want)
        # The hood overhangs the cooker by 25 mm front and back.
        self.entry["positionErrorUm"] = 12500
        self.assertNotIn("coversFootprint", self.measure())
        self.entry["positionErrorUm"] = 12499
        self.assertIs(self.measure()["coversFootprint"], True)
        self.entry["positionErrorUm"] = 0
        model[2].Precision = 0.001
        got = self.measure()
        self.assertEqual(got["cookerWidthUm"], reading(760000, 4001))
        self.assertEqual(got["hoodWidthUm"], reading(900000, 4001))
        self.assertEqual(got["overheadGapUm"], reading(100000, 4001))

    def test_unequal_overhead_errors(self):
        # A distant frame adds conversion error to the cabinet alone.
        model = self.model
        far = model.createIfcLocalPlacement(
            None,
            model.createIfcAxis2Placement3D(model.createIfcCartesianPoint((0.0, 0.0, 1e14))),
        )
        model[CABINET + 1].PlacementRelTo = far
        model[CABINET + 3].Coordinates = (0.0, 150.0, 2000.0 - 1e14)
        self.assertEqual(self.measure()["overheadGapUm"], reading(100000))
        # Once it governs, its wider bound is the one reported.
        model[CABINET + 3].Coordinates = (0.0, 150.0, 1850.0 - 1e14)
        gap = self.measure()["overheadGapUm"]
        self.assertEqual(gap["value"], 50000)
        self.assertGreater(gap["error"], 60)
        # A coarse surface near the least gap widens the bound from below.
        model[CABINET + 3].Coordinates = (0.0, 150.0, 1900.03125 - 1e14)
        gap = self.measure()["overheadGapUm"]
        self.assertEqual(gap["value"], 100000)
        self.assertGreater(gap["error"], 30)

    def test_manifest(self):
        for key in ("group", "equipment", "overhead", "layoutConfirmed", "positionErrorUm"):
            with self.subTest(missing=key):
                self.entry = deepcopy(ENTRY)
                del self.entry[key]
                self.rejected()
        for key, invalid in (
            ("layoutConfirmed", [False, 1, "true", None]),
            ("positionErrorUm", [True, -1, 1.0, None, "0"]),
            ("edition", [None]),
            ("group", [None, 1, guid(99), guid(COOKER), guid(LINK), [guid(GROUP)]]),
            (
                "equipment",
                [None, 1, guid(99), guid(COOKER), guid(CABINET), [guid(HOOD)]],
            ),
            (
                "overhead",
                [
                    [],
                    None,
                    guid(CABINET),
                    [None],
                    [{}],
                    [guid(CABINET)],
                    ENTRY["overhead"] + [guid(CABINET)],
                    ENTRY["overhead"] + [guid(COOKER)],
                    ENTRY["overhead"] + [guid(HOOD)],
                    [guid(CABINET), guid(99)],
                    [guid(CABINET), guid(HOOD)],
                ],
            ),
            ("hoodWidthUm", [0, None]),
            ("coversFootprint", [True]),
            ("overheadGapUm", [0]),
            ("role", ["hood"]),
        ):
            for value in invalid:
                with self.subTest(key=key, value=value):
                    self.entry = deepcopy(ENTRY)
                    self.entry[key] = value
                    self.rejected()
        self.entry = "entry"
        self.rejected()

    def test_swapped_roles(self):
        self.entry["equipment"], self.entry["overhead"][0] = (
            self.entry["overhead"][0],
            self.entry["equipment"],
        )
        self.rejected()

    def test_inventory(self):
        import ifcopenshell

        def other_group(m, *members, label="CookingExhaust", kind="IfcGroup"):
            group = m.create_entity(kind, guid(700), None, "Other", None, label)
            m.createIfcRelAssignsToGroup(
                guid(701), None, None, None, list(members), None, group
            )

        def typed(m, n, kind):
            m.createIfcRelDefinesByType(
                guid(710), None, None, None, [m[n]], m.create_entity(kind, guid(711))
            )

        def shared(m):
            m[COOKER + 9].RelatedObjects = [m[COOKER], m[HOOD]]

        def second_fan(m):
            fan = m.createIfcFan(guid(720), None, None, None, "Hood")
            fan.PredefinedType = "USERDEFINED"
            m[LINK].RelatedObjects = [*m[LINK].RelatedObjects, fan]

        def split(m):
            m[LINK].RelatedObjects = [m[COOKER], m[HOOD], m[CABINET]]
            m.createIfcRelAssignsToGroup(
                guid(730), None, None, None, [m[SHELF]], None, m[GROUP]
            )

        def aggregate(m):
            m.createIfcRelAggregates(guid(740), None, None, None, m[HOOD], [m[SHELF]])

        changes = {
            "schema": None,
            "cooker class": lambda m: m.createIfcRelAssignsToGroup(
                guid(750), None, None, None, [m[HOOD]], None, m[GROUP]
            ),
            "cooker kind": lambda m: setattr(m[COOKER], "PredefinedType", "FREESTANDINGELECTRICHEATER"),
            "cooker typed": lambda m: typed(m, COOKER, "IfcElectricApplianceType"),
            "cooker guid": lambda m: setattr(m[COOKER + 8], "GlobalId", guid(COOKER)),
            "no survey": lambda m: m.remove(m[COOKER + 9]),
            "shared survey": shared,
            "second survey": lambda m: m.createIfcRelDefinesByProperties(
                guid(760),
                None,
                None,
                None,
                [m[COOKER]],
                m.createIfcPropertySet(guid(761), None, "OregonCookingExhaust", None, []),
            ),
            "group label": lambda m: setattr(m[GROUP], "ObjectType", "Cooking"),
            "group class": lambda m: setattr(m[LINK], "RelatingGroup", m.createIfcSystem(guid(770), None, None, None, "CookingExhaust")),
            "group guid": lambda m: setattr(m[LINK], "GlobalId", guid(HOOD)),
            "nested group": lambda m: other_group(m, m[GROUP], label="Kitchen"),
            "unassigned": lambda m: m.remove(m[LINK]),
            "split": split,
            "repeated": lambda m: setattr(
                m[LINK], "RelatedObjects", [*m[LINK].RelatedObjects, m[HOOD]]
            ),
            "second fan": second_fan,
            "unlisted": lambda m: setattr(
                m[LINK], "RelatedObjects", [m[COOKER], m[HOOD], m[CABINET]]
            ),
            "cooker elsewhere": lambda m: other_group(m, m[COOKER]),
            "hood elsewhere": lambda m: other_group(m, m[HOOD]),
            "surface elsewhere": lambda m: other_group(m, m[SHELF]),
            "fan kind": lambda m: setattr(m[HOOD], "PredefinedType", "CENTRIFUGALRADIAL"),
            "fan typed": lambda m: typed(m, HOOD, "IfcFanType"),
            "fan guid": lambda m: setattr(m[HOOD], "GlobalId", "bad"),
            "surface kind": lambda m: setattr(m[SHELF], "PredefinedType", "NOTDEFINED"),
            "surface label": lambda m: setattr(m[SHELF], "ObjectType", "Hood"),
            "surface part": aggregate,
            "stray fan": lambda m: setattr(
                m.createIfcFan(guid(790), None, None, None, "Downdraft"),
                "PredefinedType",
                "USERDEFINED",
            ),
            "stray surface": lambda m: m.createIfcBuildingElementProxy(
                guid(791), None, None, None, "HoodClearanceSurface"
            ),
        }
        for name, change in changes.items():
            with self.subTest(name=name):
                self.model = model = ifcopenshell.file.from_string(STEP)
                if name == "schema":
                    self.model = ifcopenshell.file.from_string(
                        STEP.replace("('IFC4')", "('IFC4X3_ADD2')")
                    )
                elif name == "cooker class":
                    self.entry = dict(
                        ENTRY, equipment=None, overhead=[guid(CABINET), guid(SHELF)]
                    )
                    self.rejected()
                    continue
                else:
                    change(model)
                self.entry = deepcopy(ENTRY)
                self.rejected()
        # Membership of an unrelated group or system is not a competing layout.
        self.model = model = ifcopenshell.file.from_string(STEP)
        other_group(model, model[HOOD], model[COOKER], label="Kitchen")
        model.createIfcRelAssignsToGroup(
            guid(780),
            None,
            None,
            None,
            [model[HOOD]],
            None,
            model.createIfcSystem(guid(781), None, None, None, "CookingExhaust"),
        )
        self.entry = deepcopy(ENTRY)
        self.assertEqual(self.measure(), EXPECTED)

    def test_wrong_subject(self):
        self.entry = deepcopy(ENTRY)
        before = deepcopy(self.trace)
        with self.assertRaises(ValueError):
            cooking_exhaust(self.model.by_guid(guid(HOOD)), self.entry, self.trace)
        self.assertEqual(self.trace, before)


if __name__ == "__main__":
    unittest.main()
