"""Reusable IFC4 vent duct and room intersection box survey."""

import importlib.util
import json
import unittest
from copy import deepcopy

if __package__:
    from .vent_enclosure_ifc import vent_enclosure
else:
    from vent_enclosure_ifc import vent_enclosure


def guid(number):
    return f"{number:022d}"


DUCT, LIVING, STORE, BED, SHAFT = 100, 200, 300, 400, 500
ROOMS = (LIVING, STORE, BED)
ENTRY = {
    "edition": "2023 ORSC",
    "source": "survey.pdf",
    "recordRef": "VE-1",
    "scopeConfirmed": True,
    "spacesConfirmed": True,
    "spaces": [guid(BED), guid(STORE), guid(LIVING)],
    "positionErrorUm": 0,
}


def element(n, head, tail, origin, size):
    """Eight entities from n: occurrence, placement and body."""
    x, y, z = origin
    width, depth, height = size
    return f"""#{n}={head}('{guid(n)}',$,'Member',$,{tail.format(f"#{n + 1},#{n + 4}")});
#{n + 1}=IFCLOCALPLACEMENT(#8,#{n + 2});
#{n + 2}=IFCAXIS2PLACEMENT3D(#{n + 3},$,$);
#{n + 3}=IFCCARTESIANPOINT(({x}.,{y}.,{z}.));
#{n + 4}=IFCPRODUCTDEFINITIONSHAPE($,$,(#{n + 5}));
#{n + 5}=IFCSHAPEREPRESENTATION(#2,'Body','SweptSolid',(#{n + 6}));
#{n + 6}=IFCEXTRUDEDAREASOLID(#{n + 7},$,#7,{height}.);
#{n + 7}=IFCRECTANGLEPROFILEDEF(.AREA.,$,$,{width}.,{depth}.);"""


def space(n, label, origin, size):
    return element(
        n, "IFCSPACE", f"'{label}',{{}},$,.ELEMENT.,.USERDEFINED.,$", origin, size
    )


# World boxes in mm:
#   duct    x -3000..3000  y -200..200    z 600..900
#   living  x -2000..0     y -1500..1500  z 0..2400   around the duct section
#   store   x 1000..2000   y 200..2000    z 0..2400   touching the duct side
#   bed     x 4000..6000   y -1500..1500  z 0..2400   1000 beyond the duct end
#   shaft   x 2000..3000   y -500..500    z 0..2400   around the duct, not a room
STEP = f"""ISO-10303-21;
HEADER;
FILE_DESCRIPTION(('ViewDefinition [DesignTransferView]'),'2;1');
FILE_NAME('vent.ifc','2026-12-29T00:00:00',('Oregon Lean'),('Oregon Lean'),'Oregon Lean','Oregon Lean','');
FILE_SCHEMA(('IFC4'));
ENDSEC;
DATA;
#1=IFCPROJECT('{guid(1)}',$,'Vent survey',$,$,$,$,(#2),#3);
#2=IFCGEOMETRICREPRESENTATIONCONTEXT($,'Model',3,1.E-6,#4,$);
#3=IFCUNITASSIGNMENT((#5));
#4=IFCAXIS2PLACEMENT3D(#6,$,$);
#5=IFCSIUNIT(*,.LENGTHUNIT.,.MILLI.,.METRE.);
#6=IFCCARTESIANPOINT((0.,0.,0.));
#7=IFCDIRECTION((0.,0.,1.));
#8=IFCLOCALPLACEMENT($,#4);
{element(DUCT, "IFCDUCTSEGMENT", "$,{},$,.RIGIDSEGMENT.", (0, 0, 600), (6000, 400, 300))}
#{DUCT + 8}=IFCPROPERTYSET('{guid(DUCT + 8)}',$,'OregonVentEnclosure',$,(#{DUCT + 10}));
#{DUCT + 9}=IFCRELDEFINESBYPROPERTIES('{guid(DUCT + 9)}',$,$,$,(#{DUCT}),#{DUCT + 8});
#{DUCT + 10}=IFCPROPERTYSINGLEVALUE('RecordRef',$,IFCIDENTIFIER('VE-1'),$);
{space(LIVING, "OccupiedRoom", (-1000, 0, 0), (2000, 3000, 2400))}
{space(STORE, "StorageRoom", (1500, 1100, 0), (1000, 1800, 2400))}
{space(BED, "OccupiedRoom", (5000, 0, 0), (2000, 3000, 2400))}
{space(SHAFT, "Shaft", (2500, 0, 0), (1000, 1000, 2400))}
#600=IFCRELAGGREGATES('{guid(600)}',$,$,$,#1,(#{LIVING},#{STORE},#{BED},#{SHAFT}));
ENDSEC;
END-ISO-10303-21;
"""


def counts(intersected, uncertain):
    return {"intersectedRooms": intersected, "uncertainRooms": uncertain}


EXPECTED = counts(1, 1)


@unittest.skipUnless(
    importlib.util.find_spec("ifcopenshell"), "optional IFC dependency"
)
class VentEnclosure(unittest.TestCase):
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
        return vent_enclosure(self.model.by_guid(guid(DUCT)), self.entry, self.trace)

    def rejected(self):
        before = deepcopy(self.trace)
        with self.assertRaises(ValueError):
            self.measure()
        self.assertEqual(self.trace, before)

    def move(self, n, x, y, z):
        self.model[n + 3].Coordinates = (float(x), float(y), float(z))

    def aggregate(self, whole, *parts):
        return self.model.createIfcRelAggregates(
            guid(900 + len(self.model.by_type("IfcRelAggregates"))),
            None,
            None,
            None,
            whole,
            list(parts),
        )

    def test_schema(self):
        import ifcopenshell.validate

        logger = ifcopenshell.validate.json_logger()
        ifcopenshell.validate.validate(
            self.model, logger, express_rules=bool(importlib.util.find_spec("pytest"))
        )
        self.assertEqual(logger.statements, [])

    def test_counts_and_trace(self):
        self.assertEqual(self.measure(), EXPECTED)
        self.assertEqual(
            self.trace,
            {
                "existing": True,
                "intersectedRooms": [guid(LIVING)],
                "uncertainRooms": [guid(STORE)],
            },
        )
        json.dumps(self.trace)
        for order in (ROOMS, ROOMS[::-1]):
            self.entry["spaces"] = [guid(n) for n in order]
            self.assertEqual(self.measure(), EXPECTED)
        # Any place in the spatial structure is accepted.
        storey = self.model.createIfcBuildingStorey(guid(800), None, "Level 1")
        self.aggregate(storey, self.model[LIVING], self.model[SHAFT])
        self.assertEqual(self.measure(), EXPECTED)

    def test_edges(self):
        # The store meets the duct side: 1 mm in, flush and 1 mm away.
        for y, want in ((1099, counts(2, 0)), (1100, EXPECTED), (1101, counts(1, 0))):
            for error, open_ in ((0, False), (499, False), (500, True)):
                with self.subTest(y=y, error=error):
                    self.move(STORE, 1500, y, 0)
                    self.entry["positionErrorUm"] = error
                    self.assertEqual(self.measure(), EXPECTED if open_ else want)
        self.entry["positionErrorUm"] = 0
        # Flush along X or Z alone, with real overlap on the other axes.
        for origin in ((3500, 0, 0), (1500, 0, 900), (1500, 0, -1800)):
            with self.subTest(origin=origin):
                self.move(STORE, *origin)
                self.assertEqual(self.measure(), EXPECTED)
        # One clear axis is enough, whatever the other two do.
        self.move(STORE, 1500, 0, 901)
        self.assertEqual(self.measure(), counts(1, 0))
        # A room wholly inside the duct, or around it, is intersected.
        self.model[STORE + 7].XDim, self.model[STORE + 7].YDim = 100.0, 100.0
        self.model[STORE + 6].Depth = 100.0
        self.move(STORE, 0, 0, 700)
        self.assertEqual(self.measure(), counts(2, 0))
        self.assertEqual(self.trace["intersectedRooms"], [guid(STORE), guid(LIVING)])

    def test_position_error(self):
        # The living room overlap is the 300 mm duct height.
        for error, want in (
            (149999, EXPECTED),
            (150000, counts(0, 2)),
            # The bedroom lies 1000 mm beyond the duct end.
            (499999, counts(0, 2)),
            (500000, counts(0, 3)),
        ):
            with self.subTest(error=error):
                self.entry["positionErrorUm"] = error
                self.assertEqual(self.measure(), want)
        self.assertEqual(
            self.trace["uncertainRooms"], [guid(BED), guid(STORE), guid(LIVING)]
        )
        self.assertEqual(self.trace["intersectedRooms"], [])

    def test_metres_and_precision(self):
        model = self.model
        model[5].Prefix = None
        model[2].Precision = 1e-9
        for point in model.by_type("IfcCartesianPoint"):
            point.Coordinates = [x / 1000 for x in point.Coordinates]
        for n in (DUCT, *ROOMS, SHAFT):
            model[n + 6].Depth /= 1000
            model[n + 7].XDim /= 1000
            model[n + 7].YDim /= 1000
        self.assertEqual(self.measure(), EXPECTED)
        self.move(STORE, 1.5, 1.099, 0)
        self.assertEqual(self.measure(), counts(2, 0))
        # A 1 mm overlap is not resolved by 0.5 mm on each face.
        model[2].Precision = 0.00025
        self.assertEqual(self.measure(), EXPECTED)
        model[2].Precision = 0.00024
        self.assertEqual(self.measure(), counts(2, 0))
        # Nor are the faces of a 300 mm duct by 150 mm each.
        model[2].Precision = 0.075
        self.rejected()

    def test_placement(self):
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

        # Turning or flipping the whole survey keeps every relation.
        for axis, ref in (
            ((0.0, 0.0, 1.0), (0.0, -1.0, 0.0)),
            ((0.0, 0.0, -1.0), (1.0, 0.0, 0.0)),
            ((1.0, 0.0, 0.0), (0.0, 0.0, 1.0)),
        ):
            with self.subTest(axis=axis, ref=ref):
                root(axis, ref)
                self.assertEqual(self.measure(), EXPECTED)
        # A room placed relative to the duct moves with the duct origin.
        model[BED + 1].PlacementRelTo = model[DUCT + 1]
        self.move(BED, 3999, 0, -600)
        self.assertEqual(self.measure(), counts(2, 1))
        # Turning one room alone carries it across the duct.
        model[BED + 2].Axis = model.createIfcDirection((0.0, 0.0, 1.0))
        model[BED + 2].RefDirection = model.createIfcDirection((0.0, 1.0, 0.0))
        self.move(BED, 0, 5000, -600)
        self.assertEqual(self.measure(), EXPECTED)
        self.move(BED, 0, 1200, -600)
        self.assertEqual(self.measure(), counts(1, 2))
        self.move(BED, 0, 1199, -600)
        self.assertEqual(self.measure(), counts(2, 1))
        # A turned profile swaps its local dimensions only.
        model[STORE + 7].XDim, model[STORE + 7].YDim = 1800.0, 1000.0
        self.assertEqual(self.measure(), counts(2, 0))
        model[STORE + 7].Position = model.createIfcAxis2Placement2D(
            model.createIfcCartesianPoint((0.0, 0.0)),
            model.createIfcDirection((0.0, 1.0)),
        )
        self.assertEqual(self.measure(), counts(2, 1))
        # An offset solid placement and a downward sweep move the body.
        model[STORE + 6].Position = model.createIfcAxis2Placement3D(
            model.createIfcCartesianPoint((0.0, -1.0, 2400.0)), None, None
        )
        model[STORE + 6].ExtrudedDirection = model.createIfcDirection((0.0, 0.0, -1.0))
        self.assertEqual(self.measure(), counts(3, 0))

    def test_geometry(self):
        def turned(m):
            return m.createIfcAxis2Placement2D(
                m.createIfcCartesianPoint((0.0, 0.0)), m.createIfcDirection((0.6, 0.8))
            )

        def tilted(m, n):
            m[n + 2].Axis = m.createIfcDirection((0.0, 0.6, 0.8))
            m[n + 2].RefDirection = m.createIfcDirection((1.0, 0.0, 0.0))

        def circle(m, n):
            m[n + 6].SweptArea = m.createIfcCircleProfileDef("AREA", None, None, 100.0)

        def second(m, n):
            m[n + 5].Items = [m[n + 6], m[DUCT + 6 if n != DUCT else BED + 6]]

        changes = [
            lambda m: setattr(m[5], "Prefix", "CENTI"),
            lambda m: setattr(m[2], "Precision", None),
            lambda m: setattr(m[2], "CoordinateSpaceDimension", 2),
        ]
        # Even a room far from the duct needs a supported body.
        for n in (DUCT, LIVING, BED):
            changes += [
                lambda m, n=n: setattr(m[n], "Representation", None),
                lambda m, n=n: setattr(m[n], "ObjectPlacement", None),
                lambda m, n=n: setattr(m[n + 1], "PlacementRelTo", m[n + 1]),
                lambda m, n=n: setattr(m[n + 5], "RepresentationType", "Brep"),
                lambda m, n=n: setattr(m[n + 5], "RepresentationIdentifier", "Axis"),
                lambda m, n=n: setattr(m[n + 7], "XDim", 1e-9),
                lambda m, n=n: setattr(m[n + 7], "ProfileType", "CURVE"),
                lambda m, n=n: setattr(m[n + 6], "Depth", 0.0),
                lambda m, n=n: setattr(
                    m[n + 6], "ExtrudedDirection", m.createIfcDirection((1.0, 0.0, 0.0))
                ),
                lambda m, n=n: setattr(m[n + 7], "Position", turned(m)),
                lambda m, n=n: tilted(m, n),
                lambda m, n=n: circle(m, n),
                lambda m, n=n: second(m, n),
            ]
        for index, change in enumerate(changes):
            with self.subTest(index=index):
                self.reset()
                change(self.model)
                self.rejected()

    def test_manifest(self):
        for key in ("spaces", "spacesConfirmed", "positionErrorUm"):
            with self.subTest(missing=key):
                self.entry = deepcopy(ENTRY)
                del self.entry[key]
                self.rejected()
        for key, invalid in (
            ("spacesConfirmed", [False, 1, "true", None]),
            ("positionErrorUm", [True, -1, 1.0, None, "0", [0]]),
            ("edition", [None]),
            (
                "spaces",
                [
                    [],
                    None,
                    guid(LIVING),
                    [None],
                    [{}],
                    [guid(LIVING)],
                    [guid(LIVING), guid(STORE)],
                    tuple(ENTRY["spaces"]),
                    set(ENTRY["spaces"]),
                    ENTRY["spaces"] + [guid(LIVING)],
                    ENTRY["spaces"] + [guid(SHAFT)],
                    ENTRY["spaces"] + [guid(DUCT)],
                    ENTRY["spaces"] + [guid(99)],
                    [guid(LIVING), guid(STORE), guid(SHAFT)],
                    [guid(LIVING), guid(STORE), guid(STORE)],
                ],
            ),
            ("intersectedRooms", [1]),
            ("uncertainRooms", [1, None]),
            ("group", [None]),
        ):
            for value in invalid:
                with self.subTest(key=key, value=value):
                    self.entry = deepcopy(ENTRY)
                    self.entry[key] = value
                    self.rejected()
        self.entry = "entry"
        self.rejected()

    def test_no_rooms(self):
        for n in ROOMS:
            self.model[n].ObjectType = "Corridor"
        self.rejected()
        self.entry["spaces"] = []
        self.assertEqual(self.measure(), counts(0, 0))
        self.assertEqual(
            self.trace,
            {"existing": True, "intersectedRooms": [], "uncertainRooms": []},
        )
        # An untagged space needs no body at all.
        self.model[LIVING].Representation = None
        self.assertEqual(self.measure(), counts(0, 0))
        del self.entry["spaces"]
        self.rejected()

    def test_inventory(self):
        model = self.model
        # A newly tagged room is an omission until it is listed.
        model[SHAFT].ObjectType = "StorageRoom"
        self.rejected()
        self.entry["spaces"].append(guid(SHAFT))
        self.assertEqual(self.measure(), counts(2, 1))
        # A room that is no longer tagged must leave the list.
        model[BED].ObjectType = "occupiedroom"
        self.rejected()
        self.entry["spaces"].remove(guid(BED))
        self.assertEqual(self.measure(), counts(2, 1))

        def typed(m, n):
            m.createIfcRelDefinesByType(
                guid(950),
                None,
                None,
                None,
                [m[n]],
                m.createIfcSpaceType(guid(951), None, "Room", PredefinedType="SPACE"),
            )

        changes = [
            lambda m, n: setattr(m[n], "PredefinedType", "INTERNAL"),
            lambda m, n: setattr(m[n], "PredefinedType", None),
            lambda m, n: setattr(m[n], "CompositionType", "COMPLEX"),
            lambda m, n: setattr(m[n], "CompositionType", None),
            lambda m, n: setattr(m[n], "GlobalId", guid(SHAFT)),
            lambda m, n: setattr(m[n], "GlobalId", guid(1)),
            lambda m, n: setattr(m[n], "GlobalId", "room"),
            typed,
            lambda m, n: self.aggregate(m[n], m[SHAFT]),
            lambda m, n: m.createIfcRelNests(guid(952), None, None, None, m[n], [m[SHAFT]]),
            lambda m, n: m.createIfcRelNests(guid(952), None, None, None, m[SHAFT], [m[n]]),
        ]
        # The far bedroom is held to the same form as the rooms at the duct.
        for n in (LIVING, BED):
            for index, change in enumerate(changes):
                with self.subTest(n=n, index=index):
                    self.reset()
                    change(self.model, n)
                    self.entry["spaces"] = [
                        self.model[room].GlobalId for room in ROOMS
                    ]
                    self.rejected()

    def test_duct(self):
        def shared(m):
            m[DUCT + 9].RelatedObjects = [m[DUCT], m[LIVING]]

        def typed(m):
            m.createIfcRelDefinesByType(
                guid(950),
                None,
                None,
                None,
                [m[DUCT]],
                m.createIfcDuctSegmentType(
                    guid(951), None, "Duct", PredefinedType="RIGIDSEGMENT"
                ),
            )

        def second(m):
            m.createIfcRelDefinesByProperties(
                guid(952), None, None, None, [m[BED]], m[DUCT + 8]
            )

        changes = [
            lambda m: setattr(m[DUCT], "PredefinedType", "FLEXIBLESEGMENT"),
            lambda m: setattr(m[DUCT], "PredefinedType", None),
            lambda m: setattr(m[DUCT], "GlobalId", guid(SHAFT)),
            lambda m: setattr(m[DUCT + 8], "Name", "OregonDuctInstallation"),
            lambda m: m.remove(m[DUCT + 9]),
            shared,
            typed,
            second,
            lambda m: self.aggregate(m[DUCT], m[SHAFT]),
        ]
        for index, change in enumerate(changes):
            with self.subTest(index=index):
                self.reset()
                change(self.model)
                before = deepcopy(self.trace)
                with self.assertRaises(ValueError):
                    vent_enclosure(self.model[DUCT], self.entry, self.trace)
                self.assertEqual(self.trace, before)

    def test_wrong_subject(self):
        pipe = self.model.createIfcPipeSegment(
            guid(960), PredefinedType="RIGIDSEGMENT"
        )
        for subject in (self.model[LIVING], self.model[SHAFT], self.model[1], pipe):
            with self.subTest(subject=subject.is_a()):
                before = deepcopy(self.trace)
                with self.assertRaises(ValueError):
                    vent_enclosure(subject, self.entry, self.trace)
                self.assertEqual(self.trace, before)


if __name__ == "__main__":
    unittest.main()
