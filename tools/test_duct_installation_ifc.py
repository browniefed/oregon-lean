"""Reusable IFC4 duct support and earth clearance box survey."""

import importlib.util
import json
import unittest
from copy import deepcopy

if __package__:
    from .duct_installation_ifc import duct_installation
else:
    from duct_installation_ifc import duct_installation


def guid(number):
    return f"{number:022d}"


DUCT, WEST, MID, EAST, EARTH, GROUP, LINK = 100, 200, 300, 400, 500, 600, 601
STRAPS = (WEST, MID, EAST)
ENTRY = {
    "edition": "2023 ORSC",
    "source": "survey.pdf",
    "recordRef": "DI-1",
    "scopeConfirmed": True,
    "layoutConfirmed": True,
    "group": guid(GROUP),
    "supports": [guid(MID), guid(WEST), guid(EAST)],
    "earth": guid(EARTH),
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
#   duct   x -3000..3000  y -200..200    z 600..900
#   west   x -2020..-1980 y -200..200    z 598..600
#   mid    x -25..25      y -200..200    z 598..600
#   east   x 2481..2519   y -200..200    z 598..600
#   earth  x -4000..4000  y -1000..1000  z 350..450
# Centres lie 2000 and 2500 apart and the narrowest strap is 38 wide.
STEP = f"""ISO-10303-21;
HEADER;
FILE_DESCRIPTION(('ViewDefinition [DesignTransferView]'),'2;1');
FILE_NAME('duct.ifc','2026-12-29T00:00:00',('Oregon Lean'),('Oregon Lean'),'Oregon Lean','Oregon Lean','');
FILE_SCHEMA(('IFC4'));
ENDSEC;
DATA;
#1=IFCPROJECT('{guid(1)}',$,'Duct survey',$,$,$,$,(#2),#3);
#2=IFCGEOMETRICREPRESENTATIONCONTEXT($,'Model',3,1.E-6,#4,$);
#3=IFCUNITASSIGNMENT((#5));
#4=IFCAXIS2PLACEMENT3D(#6,$,$);
#5=IFCSIUNIT(*,.LENGTHUNIT.,.MILLI.,.METRE.);
#6=IFCCARTESIANPOINT((0.,0.,0.));
#7=IFCDIRECTION((0.,0.,1.));
#8=IFCLOCALPLACEMENT($,#4);
{element(DUCT, "IFCDUCTSEGMENT", "$", (0, 0, 600), (6000, 400, 300), "RIGIDSEGMENT")}
#{DUCT + 8}=IFCPROPERTYSET('{guid(DUCT + 8)}',$,'OregonDuctInstallation',$,(#{DUCT + 10}));
#{DUCT + 9}=IFCRELDEFINESBYPROPERTIES('{guid(DUCT + 9)}',$,$,$,(#{DUCT}),#{DUCT + 8});
#{DUCT + 10}=IFCPROPERTYSINGLEVALUE('RecordRef',$,IFCIDENTIFIER('DI-1'),$);
{element(WEST, "IFCDISCRETEACCESSORY", "'DuctStrap'", (-2000, 0, 598), (40, 400, 2))}
{element(MID, "IFCDISCRETEACCESSORY", "'DuctStrap'", (0, 0, 598), (50, 400, 2))}
{element(EAST, "IFCDISCRETEACCESSORY", "'DuctStrap'", (2500, 0, 598), (38, 400, 2))}
{element(EARTH, "IFCBUILDINGELEMENTPROXY", "'EarthSurface'", (0, 0, 350), (8000, 2000, 100))}
#{GROUP}=IFCGROUP('{guid(GROUP)}',$,'Crawl space run',$,'DuctInstallation');
#{LINK}=IFCRELASSIGNSTOGROUP('{guid(LINK)}',$,$,$,(#{EAST},#{DUCT},#{EARTH},#{WEST},#{MID}),$,#{GROUP});
ENDSEC;
END-ISO-10303-21;
"""


def reading(value, error=1):
    return {"value": value, "error": error}


EXPECTED = {
    "supportKind": "strap",
    "supportSpacingUm": reading(2500000),
    "strapWidthUm": reading(38000),
    "earthGapUm": reading(150000),
}


@unittest.skipUnless(
    importlib.util.find_spec("ifcopenshell"), "optional IFC dependency"
)
class DuctInstallation(unittest.TestCase):
    def setUp(self):
        self.reset()
        self.trace = {"existing": True}

    def reset(self):
        import ifcopenshell

        ifcopenshell.get_log()
        self.model = ifcopenshell.file.from_string(STEP)
        self.assertFalse(ifcopenshell.get_log())
        self.entry = deepcopy(ENTRY)

    def measure(self):
        return duct_installation(self.model.by_guid(guid(DUCT)), self.entry, self.trace)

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
        self.entry["supports"] = [k for k in self.entry["supports"] if k not in ids]
        if self.entry["earth"] in ids:
            self.entry["earth"] = None

    def move(self, n, x, y, z):
        self.model[n + 3].Coordinates = (float(x), float(y), float(z))

    def test_schema(self):
        import ifcopenshell.validate

        logger = ifcopenshell.validate.json_logger()
        ifcopenshell.validate.validate(
            self.model, logger, express_rules=bool(importlib.util.find_spec("pytest"))
        )
        self.assertEqual(logger.statements, [])

    def test_measurements_and_trace(self):
        self.assertEqual(self.measure(), EXPECTED)
        self.assertEqual(
            self.trace,
            {
                "existing": True,
                "group": guid(GROUP),
                "assignment": guid(LINK),
                "boxesUm": {
                    guid(DUCT): [
                        ["-3000000", "-200000", "600000"],
                        ["3000000", "200000", "900000"],
                    ],
                    guid(MID): [
                        ["-25000", "-200000", "598000"],
                        ["25000", "200000", "600000"],
                    ],
                    guid(WEST): [
                        ["-2020000", "-200000", "598000"],
                        ["-1980000", "200000", "600000"],
                    ],
                    guid(EAST): [
                        ["2481000", "-200000", "598000"],
                        ["2519000", "200000", "600000"],
                    ],
                    guid(EARTH): [
                        ["-4000000", "-1000000", "350000"],
                        ["4000000", "1000000", "450000"],
                    ],
                },
            },
        )
        json.dumps(self.trace)
        # Adjacency follows position along the run, not the listed order.
        for order in ([WEST, MID, EAST], [EAST, MID, WEST], [EAST, WEST, MID]):
            self.entry["supports"] = [guid(n) for n in order]
            self.assertEqual(self.measure(), EXPECTED)

    def test_support_kinds(self):
        for n in STRAPS:
            self.model[n].ObjectType = "DuctWire"
        want = dict(EXPECTED, supportKind="wire")
        del want["strapWidthUm"]
        self.assertEqual(self.measure(), want)
        # Straps and wires are not mixed in one installation.
        self.model[MID].ObjectType = "DuctStrap"
        self.rejected()
        for label in ("ductstrap", "DuctStrap ", "Hanger", None):
            with self.subTest(label=label):
                for n in STRAPS:
                    self.model[n].ObjectType = label
                self.rejected()

    def test_fewer_supports(self):
        self.entry["supports"] = [guid(WEST), guid(EAST)]
        self.rejected()
        self.unlist(MID)
        self.assertEqual(
            self.measure(), dict(EXPECTED, supportSpacingUm=reading(4500000))
        )
        # One support has a width but no spacing.
        self.unlist(EAST)
        self.assertEqual(
            self.measure(),
            {
                "supportKind": "strap",
                "strapWidthUm": reading(40000),
                "earthGapUm": reading(150000),
            },
        )
        self.model[WEST].ObjectType = "DuctWire"
        self.assertEqual(
            self.measure(), {"supportKind": "wire", "earthGapUm": reading(150000)}
        )
        self.unlist(WEST)
        self.assertEqual(
            self.measure(), {"supportKind": "none", "earthGapUm": reading(150000)}
        )
        self.assertEqual(list(self.trace["boxesUm"]), [guid(DUCT), guid(EARTH)])
        self.unlist(EARTH)
        self.assertEqual(self.measure(), {"supportKind": "none"})
        self.assertEqual(list(self.trace["boxesUm"]), [guid(DUCT)])

    def test_no_earth(self):
        self.entry["earth"] = None
        self.rejected()
        self.unlist(EARTH)
        want = dict(EXPECTED)
        del want["earthGapUm"]
        self.assertEqual(self.measure(), want)
        self.assertNotIn(guid(EARTH), self.trace["boxesUm"])

    def test_spacing_and_strap_width(self):
        model = self.model
        self.move(MID, 300, 0, 598)
        self.assertEqual(self.measure()["supportSpacingUm"], reading(2300000))
        # Centres, not edges: widening a strap about its centre changes nothing.
        model[WEST + 7].XDim = 400.0
        self.assertEqual(self.measure()["supportSpacingUm"], reading(2300000))
        self.assertEqual(self.measure()["strapWidthUm"], reading(38000))
        model[MID + 7].XDim = 25.0
        self.assertEqual(self.measure()["strapWidthUm"], reading(25000))
        # Half a micrometre in a centre is rounded within the bound.
        self.move(MID, 0, 0, 598)
        model[MID + 3].Coordinates = (0.001, 0.0, 598.0)
        self.assertEqual(self.measure()["supportSpacingUm"], reading(2499999))
        model[MID + 3].Coordinates = (0.0005, 0.0, 598.0)
        self.assertEqual(self.measure()["supportSpacingUm"], reading(2500000))
        # The strap thickness and the duct height are not measured.
        self.move(MID, 0, 0, 500)
        model[MID + 6].Depth = 100.0
        model[DUCT + 6].Depth = 1000.0
        self.assertEqual(self.measure(), dict(EXPECTED, strapWidthUm=reading(25000)))

    def test_support_contact(self):
        ok = (
            # Up to each end of the run.
            lambda m: self.move(WEST, -2980, 0, 598),
            lambda m: self.move(EAST, 2981, 0, 598),
            # A contact may be surveyed wider than the duct.
            lambda m: setattr(m[MID + 7], "YDim", 500.0),
        )
        bad = (
            lambda m: self.move(WEST, -2981, 0, 598),
            lambda m: self.move(EAST, 2982, 0, 598),
            lambda m: self.move(EAST, 5000, 0, 598),
            lambda m: self.move(MID, 0, 1, 598),
            lambda m: self.move(MID, 0, -1, 598),
            lambda m: setattr(m[MID + 7], "YDim", 398.0),
            # Below, into or over the duct rather than flush under it.
            lambda m: self.move(MID, 0, 0, 597),
            lambda m: self.move(MID, 0, 0, 599),
            lambda m: self.move(MID, 0, 0, 900),
            lambda m: setattr(m[MID + 6], "Depth", 3.0),
            lambda m: setattr(m[DUCT + 7], "XDim", 4000.0),
            lambda m: setattr(m[DUCT + 7], "YDim", 500.0),
            lambda m: self.move(DUCT, 0, 0, 601),
            # Overlapping, touching and coincident supports.
            lambda m: self.move(MID, -1960, 0, 598),
            lambda m: self.move(MID, -1955, 0, 598),
            lambda m: self.move(MID, -2000, 0, 598),
            lambda m: self.move(EAST, 0, 0, 598),
        )
        for index, change in enumerate(ok):
            with self.subTest(ok=index):
                self.reset()
                change(self.model)
                self.measure()
        for index, change in enumerate(bad):
            with self.subTest(bad=index):
                self.reset()
                self.trace = {"existing": True}
                change(self.model)
                self.rejected()
        # A resolved sliver between two supports is enough.
        self.reset()
        self.move(MID, -1954, 0, 598)
        self.assertEqual(self.measure()["supportSpacingUm"], reading(4454000))

    def test_earth(self):
        model = self.model
        self.move(EARTH, 0, 0, 100)
        self.assertEqual(self.measure()["earthGapUm"], reading(400000))
        model[EARTH + 6].Depth = 350.0
        self.assertEqual(self.measure()["earthGapUm"], reading(150000))
        # Supports and the earth are independent of one another.
        self.move(EARTH, 0, 0, 249)
        self.assertEqual(self.measure()["earthGapUm"], reading(1000))
        # A duct resting on the earth has no gap.
        self.move(EARTH, 0, 0, 250)
        self.assertEqual(self.measure()["earthGapUm"], reading(0))
        self.move(EARTH, 0, 0, 251)
        self.rejected()
        self.move(EARTH, 0, 0, 2000)
        self.rejected()
        # The footprint reaches every edge of the duct.
        self.move(EARTH, 1000, 800, 0)
        self.assertEqual(self.measure()["earthGapUm"], reading(250000))
        for origin in ((1001, 0), (-1001, 0), (0, 801), (0, -801), (9000, 0)):
            with self.subTest(origin=origin):
                self.move(EARTH, *origin, 0)
                self.rejected()

    def test_geometry(self):
        def turned(m):
            return m.createIfcAxis2Placement2D(
                m.createIfcCartesianPoint((0.0, 0.0)), m.createIfcDirection((0.6, 0.8))
            )

        def tilted(m, n):
            m[n + 2].Axis = m.createIfcDirection((0.0, 0.6, 0.8))
            m[n + 2].RefDirection = m.createIfcDirection((1.0, 0.0, 0.0))

        changes = [
            lambda m: setattr(m[5], "Prefix", "CENTI"),
            lambda m: setattr(m[2], "Precision", None),
            lambda m: setattr(m[2], "CoordinateSpaceDimension", 2),
        ]
        for n in (DUCT, MID, EARTH):
            changes += [
                lambda m, n=n: setattr(m[n], "Representation", None),
                lambda m, n=n: setattr(m[n], "ObjectPlacement", None),
                lambda m, n=n: setattr(m[n + 5], "RepresentationType", "Brep"),
                lambda m, n=n: setattr(m[n + 5], "RepresentationIdentifier", "Axis"),
                lambda m, n=n: setattr(m[n + 7], "XDim", 1e-9),
                lambda m, n=n: setattr(m[n + 6], "Depth", 0.0),
                lambda m, n=n: setattr(
                    m[n + 6], "ExtrudedDirection", m.createIfcDirection((1.0, 0.0, 0.0))
                ),
                lambda m, n=n: setattr(m[n + 7], "Position", turned(m)),
                lambda m, n=n: tilted(m, n),
            ]
        for index, change in enumerate(changes):
            with self.subTest(index=index):
                self.reset()
                change(self.model)
                self.rejected()

    def test_rotation_and_nested_frames(self):
        model = self.model

        def root(axis, ref):
            model[8].PlacementRelTo = model.createIfcLocalPlacement(
                None,
                model.createIfcAxis2Placement3D(
                    model.createIfcCartesianPoint((10.0, 30.0, -20.0)),
                    model.createIfcDirection(axis),
                    model.createIfcDirection(ref),
                ),
            )

        # A half turn in plan keeps the run along world X.
        root((0.0, 0.0, 1.0), (-1.0, 0.0, 0.0))
        self.assertEqual(self.measure(), EXPECTED)
        self.assertEqual(
            self.trace["boxesUm"][guid(EAST)],
            [["-2509000", "-170000", "578000"], ["-2471000", "230000", "580000"]],
        )
        model[MID + 1].PlacementRelTo = model[DUCT + 1]
        self.move(MID, 0, 0, -2)
        self.assertEqual(self.measure(), EXPECTED)
        # Turning one strap profile swaps its local dimensions only.
        model[EAST + 7].XDim, model[EAST + 7].YDim = 400.0, 38.0
        self.rejected()
        model[EAST + 7].Position = model.createIfcAxis2Placement2D(
            model.createIfcCartesianPoint((0.0, 0.0)),
            model.createIfcDirection((0.0, 1.0)),
        )
        self.assertEqual(self.measure(), EXPECTED)
        # A quarter turn runs the duct along world Y, which is not surveyed.
        root((0.0, 0.0, 1.0), (0.0, -1.0, 0.0))
        self.rejected()
        # Upside down, the contacts and the earth lie over the duct.
        root((0.0, 0.0, -1.0), (1.0, 0.0, 0.0))
        self.rejected()

    def test_metres_precision_and_position_error(self):
        model = self.model
        model[5].Prefix = None
        model[2].Precision = 1e-9
        for point in model.by_type("IfcCartesianPoint"):
            point.Coordinates = [x / 1000 for x in point.Coordinates]
        for n in (DUCT, *STRAPS, EARTH):
            model[n + 6].Depth /= 1000
            model[n + 7].XDim /= 1000
            model[n + 7].YDim /= 1000
        self.assertEqual(self.measure(), EXPECTED)
        # Two centres move for a spacing, two faces for a width or a gap.
        self.entry["positionErrorUm"] = 50
        want = {
            key: reading(value["value"], 101) if key.endswith("Um") else value
            for key, value in EXPECTED.items()
        }
        self.assertEqual(self.measure(), want)
        # West and mid lie 1955 mm apart edge to edge.
        self.entry["positionErrorUm"] = 977500
        self.rejected()
        self.entry["positionErrorUm"] = 977499
        self.assertEqual(
            self.measure()["supportSpacingUm"], reading(2500000, 1954999)
        )
        self.entry["positionErrorUm"] = 0
        model[2].Precision = 0.0001
        self.assertEqual(
            self.measure(),
            {
                key: reading(value["value"], 401) if key.endswith("Um") else value
                for key, value in EXPECTED.items()
            },
        )
        # A 2 mm contact is not resolved by a bound of 1 mm on each face.
        model[2].Precision = 0.0005
        self.rejected()
        model[2].Precision = 0.00049
        self.measure()

    def test_contact_within_position_error(self):
        # A contact 50 µm off flush, past an end or short of an edge needs
        # a position error of 25 µm on each of the two boxes.
        cases = (
            lambda m: setattr(m[MID + 3], "Coordinates", (0.0, 0.0, 597.95)),
            lambda m: setattr(m[MID + 3], "Coordinates", (0.0, 0.0, 598.05)),
            lambda m: setattr(m[WEST + 3], "Coordinates", (-2980.05, 0.0, 598.0)),
            lambda m: setattr(m[MID + 7], "YDim", 399.9),
            lambda m: setattr(m[EARTH + 3], "Coordinates", (0.0, 0.0, 500.05)),
            lambda m: setattr(m[EARTH + 3], "Coordinates", (1000.05, 0.0, 350.0)),
        )
        for index, change in enumerate(cases):
            with self.subTest(index=index):
                self.reset()
                change(self.model)
                self.rejected()
                self.entry["positionErrorUm"] = 24
                self.rejected()
                self.entry["positionErrorUm"] = 25
                got = self.measure()
                self.assertEqual(got["supportKind"], "strap")
                if index == 4:
                    # The overlap is clamped to a duct resting on the earth.
                    self.assertEqual(got["earthGapUm"], reading(0, 51))

    def test_unequal_errors(self):
        # A distant frame adds conversion error to the east strap alone.
        model = self.model
        far = model.createIfcLocalPlacement(
            None,
            model.createIfcAxis2Placement3D(model.createIfcCartesianPoint((0.0, 0.0, 1e14))),
        )
        model[EAST + 1].PlacementRelTo = far
        model[EAST + 3].Coordinates = (2500.0, 0.0, 598.0 - 1e14)
        got = self.measure()
        # Its coarse bound governs the widest spacing and the narrowest strap.
        self.assertEqual(got["supportSpacingUm"]["value"], 2500000)
        self.assertGreater(got["supportSpacingUm"]["error"], 60)
        self.assertEqual(got["strapWidthUm"]["value"], 38000)
        self.assertGreater(got["strapWidthUm"]["error"], 120)
        self.assertEqual(got["earthGapUm"], reading(150000))
        # A coarse strap just wider than the narrowest widens its bound.
        model[EAST + 7].XDim = 40.03125
        model[MID + 7].XDim = 40.0
        width = self.measure()["strapWidthUm"]
        self.assertEqual(width["value"], 40000)
        self.assertGreater(width["error"], 90)
        # Likewise a coarse spacing just under the widest.
        model[EAST + 7].XDim = 38.0
        self.move(WEST, -2500, 0, 598)
        model[EAST + 3].Coordinates = (2499.96875, 0.0, 598.0 - 1e14)
        spacing = self.measure()["supportSpacingUm"]
        self.assertEqual(spacing["value"], 2500000)
        self.assertGreater(spacing["error"], 60)

    def test_manifest(self):
        for key in ("group", "supports", "earth", "layoutConfirmed", "positionErrorUm"):
            with self.subTest(missing=key):
                self.entry = deepcopy(ENTRY)
                del self.entry[key]
                self.rejected()
        for key, invalid in (
            ("layoutConfirmed", [False, 1, "true", None]),
            ("positionErrorUm", [True, -1, 1.0, None, "0"]),
            ("edition", [None]),
            ("group", [None, 1, guid(99), guid(DUCT), guid(LINK), [guid(GROUP)]]),
            ("earth", [None, 1, guid(99), guid(DUCT), guid(MID), [guid(EARTH)]]),
            (
                "supports",
                [
                    [],
                    None,
                    guid(MID),
                    [None],
                    [{}],
                    [guid(MID)],
                    tuple(ENTRY["supports"]),
                    ENTRY["supports"] + [guid(MID)],
                    ENTRY["supports"] + [guid(DUCT)],
                    ENTRY["supports"] + [guid(EARTH)],
                    [guid(MID), guid(WEST), guid(99)],
                    [guid(MID), guid(WEST), guid(EARTH)],
                ],
            ),
            ("supportKind", ["strap"]),
            ("supportSpacingUm", [0, None]),
            ("strapWidthUm", [38000]),
            ("earthGapUm", [0]),
            ("earthLevel", [True]),
        ):
            for value in invalid:
                with self.subTest(key=key, value=value):
                    self.entry = deepcopy(ENTRY)
                    self.entry[key] = value
                    self.rejected()
        self.entry = "entry"
        self.rejected()

    def test_swapped_roles(self):
        self.entry["earth"], self.entry["supports"][0] = (
            self.entry["supports"][0],
            self.entry["earth"],
        )
        self.rejected()

    def test_inventory(self):
        import ifcopenshell

        def other_group(m, *members, label="DuctInstallation", kind="IfcGroup"):
            group = m.create_entity(kind, guid(700), None, "Other", None, label)
            m.createIfcRelAssignsToGroup(
                guid(701), None, None, None, list(members), None, group
            )

        def typed(m, n, kind):
            m.createIfcRelDefinesByType(
                guid(710), None, None, None, [m[n]], m.create_entity(kind, guid(711))
            )

        def shared(m):
            m[DUCT + 9].RelatedObjects = [m[DUCT], m[MID]]

        def second_earth(m):
            earth = m.createIfcBuildingElementProxy(
                guid(720), None, None, None, "EarthSurface"
            )
            earth.PredefinedType = "USERDEFINED"
            m[LINK].RelatedObjects = [*m[LINK].RelatedObjects, earth]

        def split(m):
            m[LINK].RelatedObjects = [m[DUCT], m[WEST], m[MID], m[EARTH]]
            m.createIfcRelAssignsToGroup(
                guid(730), None, None, None, [m[EAST]], None, m[GROUP]
            )

        def aggregate(m):
            m.createIfcRelAggregates(guid(740), None, None, None, m[MID], [m[EAST]])

        def stray(m, kind, label):
            m.create_entity(
                kind, guid(790), None, None, None, label
            ).PredefinedType = "USERDEFINED"

        changes = {
            "schema": None,
            "duct kind": lambda m: setattr(m[DUCT], "PredefinedType", "FLEXIBLESEGMENT"),
            "duct typed": lambda m: typed(m, DUCT, "IfcDuctSegmentType"),
            "duct guid": lambda m: setattr(m[DUCT + 8], "GlobalId", guid(DUCT)),
            "no survey": lambda m: m.remove(m[DUCT + 9]),
            "survey name": lambda m: setattr(m[DUCT + 8], "Name", "OregonDuctProfile"),
            "shared survey": shared,
            "second survey": lambda m: m.createIfcRelDefinesByProperties(
                guid(760),
                None,
                None,
                None,
                [m[DUCT]],
                m.createIfcPropertySet(guid(761), None, "OregonDuctInstallation", None, []),
            ),
            "group label": lambda m: setattr(m[GROUP], "ObjectType", "Duct"),
            "group class": lambda m: setattr(m[LINK], "RelatingGroup", m.createIfcSystem(guid(770), None, None, None, "DuctInstallation")),
            "group guid": lambda m: setattr(m[LINK], "GlobalId", guid(MID)),
            "nested group": lambda m: other_group(m, m[GROUP], label="Crawl space"),
            "unassigned": lambda m: m.remove(m[LINK]),
            "split": split,
            "repeated": lambda m: setattr(
                m[LINK], "RelatedObjects", [*m[LINK].RelatedObjects, m[MID]]
            ),
            "second earth": second_earth,
            "unlisted": lambda m: setattr(
                m[LINK], "RelatedObjects", [m[DUCT], m[WEST], m[MID], m[EARTH]]
            ),
            "duct elsewhere": lambda m: other_group(m, m[DUCT]),
            "support elsewhere": lambda m: other_group(m, m[EAST]),
            "earth elsewhere": lambda m: other_group(m, m[EARTH]),
            "support kind": lambda m: setattr(m[MID], "PredefinedType", "BRACKET"),
            "support typed": lambda m: typed(m, MID, "IfcDiscreteAccessoryType"),
            "support guid": lambda m: setattr(m[MID], "GlobalId", "bad"),
            "support part": aggregate,
            "earth kind": lambda m: setattr(m[EARTH], "PredefinedType", "NOTDEFINED"),
            "earth label": lambda m: setattr(m[EARTH], "ObjectType", "DuctStrap"),
            "stray strap": lambda m: stray(m, "IfcDiscreteAccessory", "DuctStrap"),
            "stray wire": lambda m: stray(m, "IfcDiscreteAccessory", "DuctWire"),
            "stray earth": lambda m: stray(m, "IfcBuildingElementProxy", "EarthSurface"),
        }
        for name, change in changes.items():
            with self.subTest(name=name):
                self.reset()
                if name == "schema":
                    self.model = ifcopenshell.file.from_string(
                        STEP.replace("('IFC4')", "('IFC4X3_ADD2')")
                    )
                else:
                    change(self.model)
                self.rejected()
        # Membership of an unrelated group or system is not a competing layout,
        # and a second installation keeps its own supports.
        self.reset()
        model = self.model
        other_group(model, model[MID], model[DUCT], label="Crawl space")
        model.createIfcRelAssignsToGroup(
            guid(780),
            None,
            None,
            None,
            [model[MID]],
            None,
            model.createIfcSystem(guid(781), None, None, None, "DuctInstallation"),
        )
        wire = model.createIfcDiscreteAccessory(guid(782), None, None, None, "DuctWire")
        wire.PredefinedType = "USERDEFINED"
        model.createIfcRelAssignsToGroup(
            guid(783),
            None,
            None,
            None,
            [wire],
            None,
            model.createIfcGroup(guid(784), None, None, None, "DuctInstallation"),
        )
        self.assertEqual(self.measure(), EXPECTED)

    def test_wrong_subject(self):
        for n in (MID, EARTH, GROUP):
            with self.subTest(n=n):
                before = deepcopy(self.trace)
                with self.assertRaises(ValueError):
                    duct_installation(self.model.by_guid(guid(n)), self.entry, self.trace)
                self.assertEqual(self.trace, before)


if __name__ == "__main__":
    unittest.main()
