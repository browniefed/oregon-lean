"""Reusable IFC4 exhaust grille and nearby opening box survey."""

import importlib.util
import json
import unittest
from copy import deepcopy

if __package__:
    from .exhaust_opening_ifc import exhaust_opening
else:
    from exhaust_opening_ifc import exhaust_opening


def guid(number):
    return f"{number:022d}"


EXHAUST, GRAVITY, MECHANICAL, DOOR, WINDOW, LINK = 100, 200, 300, 400, 500, 600
ENTRY = {
    "edition": "2023 ORSC",
    "source": "survey.pdf",
    "recordRef": "EX-1",
    "scopeConfirmed": True,
    "openingsConfirmed": True,
    "openings": [guid(GRAVITY), guid(MECHANICAL), guid(DOOR), guid(WINDOW)],
    "positionErrorUm": 0,
}
TAILS = {
    "IFCAIRTERMINAL": ".GRILLE.",
    "IFCDOOR": "2000.,1000.,.DOOR.,.SINGLE_SWING_LEFT.,$",
    "IFCWINDOW": "1000.,1200.,.WINDOW.,.SINGLE_PANEL.,$",
}


def element(n, kind, origin, size, pset, fields):
    """Ten entities from n: occurrence, placement, body, record and its link."""
    x, y, z = origin
    width, depth, height = size
    names = ["RecordRef", *fields]
    values = ["IFCIDENTIFIER('EX-1')", *fields.values()]
    props = "".join(
        f"#{n + 10 + i}=IFCPROPERTYSINGLEVALUE('{name}',$,{value},$);\n"
        for i, (name, value) in enumerate(zip(names, values))
    )
    refs = ",".join(f"#{n + 10 + i}" for i in range(len(names)))
    return f"""#{n}={kind}('{guid(n)}',$,'Opening',$,$,#{n + 1},#{n + 4},$,{TAILS[kind]});
#{n + 1}=IFCLOCALPLACEMENT(#8,#{n + 2});
#{n + 2}=IFCAXIS2PLACEMENT3D(#{n + 3},$,$);
#{n + 3}=IFCCARTESIANPOINT(({x}.,{y}.,{z}.));
#{n + 4}=IFCPRODUCTDEFINITIONSHAPE($,$,(#{n + 5}));
#{n + 5}=IFCSHAPEREPRESENTATION(#2,'Body','SweptSolid',(#{n + 6}));
#{n + 6}=IFCEXTRUDEDAREASOLID(#{n + 7},$,#7,{height}.);
#{n + 7}=IFCRECTANGLEPROFILEDEF(.AREA.,$,$,{width}.,{depth}.);
#{n + 8}=IFCPROPERTYSET('{guid(n + 8)}',$,'{pset}',$,({refs}));
#{n + 9}=IFCRELDEFINESBYPROPERTIES('{guid(n + 9)}',$,$,$,(#{n}),#{n + 8});
{props}"""


def nearby(n, kind, origin, size, label, **flags):
    fields = {"Kind": f"IFCLABEL('{label}')"}
    fields.update(
        (key, f"IFCBOOLEAN(.{'T' if value else 'F'}.)") for key, value in flags.items()
    )
    return element(n, kind, origin, size, "OregonNearbyOpening", fields)


# World boxes in mm:
#   exhaust     x -150..150     y -100..100     z 3000..3100
#   gravity     x 1000..1300    y -100..100     z 2000..2100
#   mechanical  x -150..150     y 2000..2200    z 3000..3100
#   door        x -2650..-1650  y -100..100     z 0..2000
#   window      x -600..600     y -1650..-1550  z 1000..2000
STEP = f"""ISO-10303-21;
HEADER;
FILE_DESCRIPTION(('ViewDefinition [DesignTransferView]'),'2;1');
FILE_NAME('exhaust.ifc','2026-12-29T00:00:00',('Oregon Lean'),('Oregon Lean'),'Oregon Lean','Oregon Lean','');
FILE_SCHEMA(('IFC4'));
ENDSEC;
DATA;
#1=IFCPROJECT('{guid(1)}',$,'Exhaust survey',$,$,$,$,(#2),#3);
#2=IFCGEOMETRICREPRESENTATIONCONTEXT($,'Model',3,1.E-6,#4,$);
#3=IFCUNITASSIGNMENT((#5));
#4=IFCAXIS2PLACEMENT3D(#6,$,$);
#5=IFCSIUNIT(*,.LENGTHUNIT.,.MILLI.,.METRE.);
#6=IFCCARTESIANPOINT((0.,0.,0.));
#7=IFCDIRECTION((0.,0.,1.));
#8=IFCLOCALPLACEMENT($,#4);
{element(EXHAUST, "IFCAIRTERMINAL", (0, 0, 3000), (300, 200, 100), "OregonExhaustOpening", {})}
{nearby(GRAVITY, "IFCAIRTERMINAL", (1150, 0, 2000), (300, 200, 100), "gravity")}
{nearby(MECHANICAL, "IFCAIRTERMINAL", (0, 2100, 3000), (300, 200, 100), "mechanical", Combination=False, Instructions=True)}
{nearby(DOOR, "IFCDOOR", (-2150, 0, 0), (1000, 200, 2000), "door")}
{nearby(WINDOW, "IFCWINDOW", (0, -1600, 1000), (1200, 100, 1000), "window")}
#{LINK}=IFCRELASSIGNSTOPRODUCT('{guid(LINK)}',$,$,$,(#{WINDOW},#{GRAVITY},#{DOOR},#{MECHANICAL}),$,#{EXHAUST});
ENDSEC;
END-ISO-10303-21;
"""


def reading(value, error=1):
    return {"value": value, "error": error}


EXPECTED = [
    {
        "kind": "gravity",
        "distanceUm": reading(1237941),  # 850 across, 900 down
        "aboveUm": reading(900000),
    },
    {
        "kind": "mechanical",
        "distanceUm": reading(1900000),
        "aboveUm": reading(0),
        "combination": False,
        "instructions": True,
    },
    {
        "kind": "door",
        "distanceUm": reading(1802775),  # 1500 across, 1000 down
        "aboveUm": reading(1000000),
    },
    {
        "kind": "window",
        "distanceUm": reading(1761391),  # 1450 across, 1000 down
        "aboveUm": reading(1000000),
    },
]


@unittest.skipUnless(
    importlib.util.find_spec("ifcopenshell"), "optional IFC dependency"
)
class ExhaustOpening(unittest.TestCase):
    def setUp(self):
        import ifcopenshell

        ifcopenshell.get_log()
        self.model = ifcopenshell.file.from_string(STEP)
        self.assertFalse(ifcopenshell.get_log())
        self.entry = deepcopy(ENTRY)
        self.trace = {"existing": True}

    def measure(self):
        return exhaust_opening(
            self.model.by_guid(guid(EXHAUST)), self.entry, self.trace
        )

    def rejected(self):
        before = deepcopy(self.trace)
        with self.assertRaises(ValueError):
            self.measure()
        self.assertEqual(self.trace, before)

    def frame(self, origin, axis, ref):
        model = self.model
        return model.createIfcAxis2Placement3D(
            model.createIfcCartesianPoint(origin),
            model.createIfcDirection(axis),
            model.createIfcDirection(ref),
        )

    def test_schema(self):
        import ifcopenshell.validate

        logger = ifcopenshell.validate.json_logger()
        ifcopenshell.validate.validate(
            self.model, logger, express_rules=bool(importlib.util.find_spec("pytest"))
        )
        self.assertEqual(logger.statements, [])

    def test_measurements_and_manifest_order(self):
        self.assertEqual(self.measure(), {"openings": EXPECTED})
        self.assertTrue(self.trace["existing"])
        self.assertEqual(self.trace["assignment"], guid(LINK))
        self.assertEqual(list(self.trace["openings"]), self.entry["openings"])
        self.assertEqual(
            self.trace["boxesUm"][guid(WINDOW)],
            [["-600000", "-1650000", "1000000"], ["600000", "-1550000", "2000000"]],
        )
        json.dumps(self.trace)
        self.entry["openings"].reverse()
        self.assertEqual(self.measure(), {"openings": EXPECTED[::-1]})

    def test_empty_confirmed_inventory(self):
        self.entry["openings"] = []
        self.rejected()
        link = self.model[LINK]
        self.model.remove(link)
        # The unassigned records still name this survey.
        self.rejected()
        for n in (GRAVITY, MECHANICAL, DOOR, WINDOW):
            self.model[n + 10].NominalValue = self.model.createIfcIdentifier("EX-2")
        self.assertEqual(self.measure(), {"openings": [], "nearestOtherUm": 1237940})
        self.assertIsNone(self.trace["assignment"])
        self.assertEqual(list(self.trace["boxesUm"]), [guid(EXHAUST)])
        self.entry["openings"] = [guid(GRAVITY)]
        self.rejected()

    def test_touching_and_overlapping_boxes(self):
        model = self.model
        model[GRAVITY + 3].Coordinates = (300.0, 0.0, 2900.0)
        first = self.measure()["openings"][0]
        self.assertEqual(first["distanceUm"], reading(0))
        self.assertEqual(first["aboveUm"], reading(0))
        model[GRAVITY + 3].Coordinates = (100.0, 50.0, 3050.0)
        first = self.measure()["openings"][0]
        self.assertEqual(first["distanceUm"], reading(0))
        self.assertEqual(first["aboveUm"], reading(0))
        # An opening above the exhaust saturates the vertical reading.
        model[GRAVITY + 3].Coordinates = (0.0, 0.0, 4000.0)
        first = self.measure()["openings"][0]
        self.assertEqual(first["distanceUm"], reading(900000))
        self.assertEqual(first["aboveUm"], reading(0))

    def test_plan_rotation_and_nested_frames(self):
        model = self.model
        root = model.createIfcLocalPlacement(
            None, self.frame((10.0, 30.0, -20.0), (0.0, 0.0, 1.0), (0.0, -1.0, 0.0))
        )
        model[8].PlacementRelTo = root
        self.assertEqual(self.measure(), {"openings": EXPECTED})
        self.assertEqual(
            self.trace["boxesUm"][guid(GRAVITY)],
            [["-90000", "-1270000", "1980000"], ["110000", "-970000", "2080000"]],
        )
        # The door hangs from the gravity grille instead of the shared frame.
        model[DOOR + 1].PlacementRelTo = model[GRAVITY + 1]
        model[DOOR + 3].Coordinates = (-3300.0, 0.0, -2000.0)
        self.assertEqual(self.measure(), {"openings": EXPECTED})

    def test_tilted_orthogonal_frame(self):
        model = self.model
        # Local x, y and z become world z, -y and x.
        model[8].RelativePlacement = self.frame(
            (0.0, 0.0, 0.0), (1.0, 0.0, 0.0), (0.0, 0.0, 1.0)
        )
        result = self.measure()["openings"]
        self.assertEqual(
            [r["distanceUm"] for r in result], [r["distanceUm"] for r in EXPECTED]
        )
        self.assertEqual([r["aboveUm"]["value"] for r in result], [0, 0, 1500000, 0])
        self.assertEqual(
            self.trace["boxesUm"][guid(EXHAUST)],
            [["3000000", "-100000", "-150000"], ["3100000", "100000", "150000"]],
        )

    def test_equivalent_solid_and_profile_positions(self):
        model = self.model
        solid, profile = model[WINDOW + 6], model[WINDOW + 7]
        solid.Position = self.frame(
            (-50.0, 20.0, 0.0), (0.0, 0.0, -1.0), (1.0, 0.0, 0.0)
        )
        solid.ExtrudedDirection = model.createIfcDirection((0.0, 0.0, -1.0))
        profile.Position = model.createIfcAxis2Placement2D(
            model.createIfcCartesianPoint((50.0, 20.0)),
            model.createIfcDirection((0.0, 1.0)),
        )
        profile.XDim, profile.YDim = 100.0, 1200.0
        self.assertEqual(self.measure(), {"openings": EXPECTED})
        self.assertEqual(
            self.trace["boxesUm"][guid(WINDOW)],
            [["-600000", "-1650000", "1000000"], ["600000", "-1550000", "2000000"]],
        )
        profile.Position.RefDirection = None
        self.rejected()

    def test_declared_sizes(self):
        self.model[WINDOW].OverallWidth = 2000.0
        self.rejected()
        self.model[WINDOW].OverallWidth = 1200.0
        self.model[DOOR].OverallHeight = 2300.0
        self.rejected()

    def test_metres_precision_and_position_error(self):
        import ifcopenshell

        self.model = model = ifcopenshell.file.from_string(STEP)
        model[5].Prefix = None
        model[2].Precision = 1e-9
        for point in model.by_type("IfcCartesianPoint"):
            point.Coordinates = [x / 1000 for x in point.Coordinates]
        for n in (DOOR, WINDOW):
            model[n].OverallHeight /= 1000
            model[n].OverallWidth /= 1000
        for n in (EXHAUST, GRAVITY, MECHANICAL, DOOR, WINDOW):
            model[n + 6].Depth /= 1000
            model[n + 7].XDim /= 1000
            model[n + 7].YDim /= 1000
        self.assertEqual(self.measure(), {"openings": EXPECTED})
        self.entry["positionErrorUm"] = 50
        for got, want in zip(self.measure()["openings"], EXPECTED):
            self.assertEqual(
                got["distanceUm"], reading(want["distanceUm"]["value"], 101)
            )
            self.assertEqual(got["aboveUm"], reading(want["aboveUm"]["value"], 101))
        self.entry["positionErrorUm"] = 0
        model[2].Precision = 0.001
        # Two boxes, each allowed twice the 1 mm precision.
        self.assertEqual(
            self.measure()["openings"][1]["distanceUm"], reading(1900000, 4001)
        )
        self.assertEqual(self.measure()["openings"][1]["aboveUm"], reading(0, 4001))

    def test_fractional_and_distant_coordinates(self):
        model = self.model
        model[GRAVITY + 3].Coordinates = (1150.0005, 0.0, 2000.0004)
        first = self.measure()["openings"][0]
        self.assertEqual(first["distanceUm"], reading(1237941, 1))
        self.assertEqual(first["aboveUm"], reading(900000, 1))
        model[8].RelativePlacement = model.createIfcAxis2Placement3D(
            model.createIfcCartesianPoint((0.0, 0.0, 1e14))
        )
        self.assertGreater(self.measure()["openings"][0]["distanceUm"]["error"], 100)

    def test_manifest(self):
        for key in ("recordRef", "openingsConfirmed", "openings", "positionErrorUm"):
            with self.subTest(missing=key):
                self.entry = deepcopy(ENTRY)
                del self.entry[key]
                self.rejected()
        for key, invalid in (
            ("openingsConfirmed", [False, 1, "true"]),
            ("positionErrorUm", [True, -1, 1.0, None]),
            ("recordRef", [None, "", " ", "EX-2", 1]),
            ("edition", [None]),
            (
                "openings",
                [
                    [],
                    guid(GRAVITY),
                    [None],
                    [{}],
                    ENTRY["openings"][:3],
                    ENTRY["openings"] + [guid(GRAVITY)],
                    ENTRY["openings"] + [guid(EXHAUST)],
                    ENTRY["openings"][:3] + [guid(99)],
                ],
            ),
            ("distanceUm", [0, None]),
            ("aboveUm", [0]),
            ("kind", ["door"]),
        ):
            for value in invalid:
                with self.subTest(key=key, value=value):
                    self.entry = dict(ENTRY, **{key: value})
                    self.rejected()
        self.entry = ["openings"]
        self.rejected()

    def test_assignment_coverage(self):
        model = self.model
        every = [GRAVITY, MECHANICAL, DOOR, WINDOW]
        for members in (every[:3], every + [GRAVITY], every[:3] + [EXHAUST]):
            model[LINK].RelatedObjects = [model[n] for n in members]
            self.rejected()
        model[LINK].RelatedObjects = [model[n] for n in every[:3]]
        other = model.create_entity(
            "IfcRelAssignsToProduct",
            GlobalId=guid(LINK + 1),
            RelatingProduct=model[EXHAUST],
            RelatedObjects=[model[WINDOW]],
        )
        self.rejected()
        model[LINK].RelatedObjects = [model[n] for n in every]
        self.rejected()
        other.RelatingProduct = model[GRAVITY]
        self.rejected()
        other.RelatingProduct = model.create_entity(
            "IfcAirTerminal", GlobalId=guid(LINK + 2), PredefinedType="GRILLE"
        )
        self.rejected()
        other.RelatedObjects = [model[EXHAUST]]
        self.rejected()
        model.remove(other)
        self.assertEqual(self.measure(), {"openings": EXPECTED})
        model[LINK].GlobalId = guid(DOOR)
        self.rejected()
        model[LINK].GlobalId = "short"
        self.rejected()

    def test_unlisted_record_for_this_survey(self):
        model = self.model
        stray = model.create_entity(
            "IfcWindow", GlobalId=guid(700), PredefinedType="WINDOW"
        )
        pset = model.create_entity(
            "IfcPropertySet",
            GlobalId=guid(701),
            Name="OregonNearbyOpening",
            HasProperties=[
                model.createIfcPropertySingleValue(
                    "RecordRef", None, model.createIfcIdentifier("EX-2"), None
                )
            ],
        )
        model.create_entity(
            "IfcRelDefinesByProperties",
            GlobalId=guid(702),
            RelatedObjects=[stray],
            RelatingPropertyDefinition=pset,
        )
        self.rejected()  # The other survey has no measurable opening body.
        stray.Representation = model[WINDOW].Representation
        stray.ObjectPlacement = model[WINDOW].ObjectPlacement
        self.assertIn("nearestOtherUm", self.measure())
        pset.HasProperties[0].NominalValue = model.createIfcIdentifier("EX-1")
        self.rejected()

    def test_opening_records(self):
        model = self.model
        label, boolean = model.createIfcLabel, model.createIfcBoolean
        for n, field, invalid in (
            (
                GRAVITY + 10,
                "NominalValue",
                [model.createIfcIdentifier("EX-2"), label("EX-1"), None],
            ),
            (
                GRAVITY + 11,
                "NominalValue",
                [
                    label("mechanical "),
                    label("door"),
                    label("exhaust"),
                    boolean(True),
                    None,
                ],
            ),
            (DOOR + 11, "NominalValue", [label("window"), label("gravity")]),
            (WINDOW + 11, "NominalValue", [label("door"), label("Window")]),
            (GRAVITY + 11, "Name", ["kind", "Type"]),
            (
                MECHANICAL + 12,
                "NominalValue",
                [label("no"), model.createIfcLogical(False), model.createIfcInteger(0)],
            ),
            (MECHANICAL + 12, "Name", ["Dampered", "instructions"]),
            (GRAVITY + 8, "Name", ["OregonExhaustOpening", "Nearby"]),
            (EXHAUST + 8, "Name", ["OregonNearbyOpening"]),
            (
                GRAVITY + 8,
                "HasProperties",
                [[model[GRAVITY + 10]], [model[GRAVITY + 10], model[DOOR + 11]]],
            ),
            (GRAVITY + 9, "RelatedObjects", [[model[GRAVITY], model[700 - 300]]]),
            (GRAVITY, "PredefinedType", ["DIFFUSER", None]),
            (EXHAUST, "PredefinedType", ["DIFFUSER", None]),
        ):
            original = getattr(model[n], field)
            for value in invalid:
                with self.subTest(n=n, field=field, value=value):
                    setattr(model[n], field, value)
                    self.rejected()
            setattr(model[n], field, original)
        self.assertEqual(self.measure(), {"openings": EXPECTED})
        # Any recorded flag belongs to a mechanical opening alone.
        for n in (GRAVITY, DOOR, WINDOW):
            pset = model[n + 8]
            pset.HasProperties = [
                *pset.HasProperties,
                model.createIfcPropertySingleValue(
                    "LivingSpace", None, boolean(False), None
                ),
            ]
            self.rejected()
            pset.HasProperties = pset.HasProperties[:2]
        pset = model[MECHANICAL + 8]
        pset.HasProperties = [
            *pset.HasProperties,
            model.createIfcPropertySingleValue(
                "LivingSpace", None, boolean(True), None
            ),
        ]
        second = self.measure()["openings"][1]
        self.assertEqual(
            {k: second[k] for k in ("combination", "instructions", "livingSpace")},
            {"combination": False, "instructions": True, "livingSpace": True},
        )
        pset.HasProperties = pset.HasProperties[:2]
        self.assertEqual(
            self.measure()["openings"][1],
            {
                k: v
                for k, v in EXPECTED[1].items()
                if k not in ("combination", "instructions")
            },
        )

    def test_unsupported_and_ambiguous_occurrences(self):
        model = self.model
        with self.assertRaises(ValueError):
            exhaust_opening(model[DOOR], self.entry, {})
        for n, kind in (
            (EXHAUST, "IfcAirTerminalType"),
            (GRAVITY, "IfcAirTerminalType"),
            (DOOR, "IfcDoorType"),
        ):
            link = model.create_entity(
                "IfcRelDefinesByType",
                RelatedObjects=[model[n]],
                RelatingType=model.create_entity(kind),
            )
            self.rejected()
            model.remove(link)
        link = model.create_entity(
            "IfcRelAggregates",
            RelatingObject=model[WINDOW],
            RelatedObjects=[model[DOOR]],
        )
        self.rejected()
        model.remove(link)
        link = model.create_entity(
            "IfcRelVoidsElement",
            RelatingBuildingElement=model[DOOR],
            RelatedOpeningElement=model.create_entity("IfcOpeningElement"),
        )
        self.rejected()
        model.remove(link)
        model.create_entity("IfcAirTerminal", GlobalId=guid(WINDOW))
        self.rejected()

    def test_invalid_geometry(self):
        model = self.model
        tilted = self.frame((0.0, 0.0, 0.0), (0.0, 0.0, 1.0), (1.0, 1.0, 0.0))
        parallel = self.frame((0.0, 0.0, 0.0), (0.0, 0.0, 1.0), (0.0, 0.0, 1.0))
        scaled = self.frame((0.0, 0.0, 0.0), (0.0, 0.0, 2.0), (1.0, 0.0, 0.0))
        lone = model.createIfcAxis2Placement3D(
            model.createIfcCartesianPoint((0.0, 0.0, 0.0)),
            model.createIfcDirection((0.0, 0.0, 1.0)),
        )
        flat = model.createIfcAxis2Placement2D(
            model.createIfcCartesianPoint((0.0, 0.0))
        )
        skew = model.createIfcAxis2Placement2D(
            model.createIfcCartesianPoint((0.0, 0.0)),
            model.createIfcDirection((1.0, 1.0)),
        )
        for n, field, invalid in (
            (DOOR, "ObjectPlacement", [None]),
            (EXHAUST, "ObjectPlacement", [None]),
            (DOOR, "Representation", [None]),
            (EXHAUST, "Representation", [None]),
            (DOOR + 1, "PlacementRelTo", [model[DOOR + 1]]),
            (DOOR + 2, "Axis", [model[7]]),
            (DOOR + 1, "RelativePlacement", [tilted, parallel, scaled, lone, flat]),
            (EXHAUST + 1, "RelativePlacement", [tilted]),
            (8, "RelativePlacement", [tilted]),
            (DOOR + 3, "Coordinates", [(0.0, 0.0)]),
            (DOOR + 4, "Representations", [[model[DOOR + 5], model[DOOR + 5]]]),
            (DOOR + 5, "RepresentationIdentifier", ["Box", None]),
            (DOOR + 5, "RepresentationType", ["Brep", "Clipping"]),
            (DOOR + 5, "Items", [[model[DOOR + 6], model[WINDOW + 6]]]),
            (
                DOOR + 5,
                "ContextOfItems",
                [model.create_entity("IfcGeometricRepresentationContext")],
            ),
            (DOOR + 6, "Position", [tilted, lone]),
            (
                DOOR + 6,
                "ExtrudedDirection",
                [
                    model.createIfcDirection((1.0, 0.0, 0.0)),
                    model.createIfcDirection((0.0, 0.6, 0.8)),
                    model.createIfcDirection((0.0, 1.0)),
                ],
            ),
            (DOOR + 6, "Depth", [1e-7]),
            (
                DOOR + 6,
                "SweptArea",
                [
                    model.createIfcRoundedRectangleProfileDef(
                        "AREA", None, None, 1000.0, 200.0, 10.0
                    ),
                    model.createIfcRectangleHollowProfileDef(
                        "AREA", None, None, 1000.0, 200.0, 10.0
                    ),
                    model.createIfcCircleProfileDef("AREA", None, None, 100.0),
                ],
            ),
            (DOOR + 7, "ProfileType", ["CURVE"]),
            (DOOR + 7, "Position", [skew]),
            (DOOR + 7, "XDim", [1e-7]),
            (5, "Prefix", ["CENTI"]),
            (2, "Precision", [None, 0.0, -1.0, 2000.0]),
        ):
            original = getattr(model[n], field)
            for value in invalid:
                with self.subTest(n=n, field=field, value=value):
                    setattr(model[n], field, value)
                    self.rejected()
            setattr(model[n], field, original)
        self.assertEqual(self.measure(), {"openings": EXPECTED})
        model[DOOR + 5].Items = [
            model.createIfcBooleanClippingResult(
                "DIFFERENCE", model[DOOR + 6], model[WINDOW + 6]
            )
        ]
        self.rejected()


if __name__ == "__main__":
    unittest.main()
