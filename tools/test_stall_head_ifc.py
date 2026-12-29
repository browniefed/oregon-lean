"""Reusable IFC4 stall head survey with a duct that starts behind the head edge."""

import importlib.util
import json
import unittest
from copy import deepcopy

if __package__:
    from .stall_head_ifc import stall_head
else:
    from stall_head_ifc import stall_head


def guid(number):
    return f"{number:022d}"


SPACE = guid(10)
DUCT = guid(20)
ENTRY = {"obstruction": DUCT, "headConfirmed": True, "errorUm": 0}
CARDINALS = ((1.0, 0.0, 0.0), (0.0, 1.0, 0.0), (-1.0, 0.0, 0.0), (0.0, -1.0, 0.0))


# The stall is 2600 x 5000 x 2300 mm on a floor at 500 mm. The duct is wider than
# the stall, starts 200 mm behind the head and ends 600 mm inside it.
STEP = f"""ISO-10303-21;
HEADER;
FILE_DESCRIPTION(('ViewDefinition [DesignTransferView]'),'2;1');
FILE_NAME('stall-head.ifc','2026-12-28T00:00:00',('Oregon Lean'),('Oregon Lean'),'Oregon Lean','Oregon Lean','');
FILE_SCHEMA(('IFC4'));
ENDSEC;
DATA;
#1=IFCPROJECT('{guid(1)}',$,'Stall head survey',$,$,$,$,(#2),#3);
#2=IFCGEOMETRICREPRESENTATIONCONTEXT($,'Model',3,1.E-6,#4,$);
#3=IFCUNITASSIGNMENT((#5));
#4=IFCAXIS2PLACEMENT3D(#6,$,$);
#5=IFCSIUNIT(*,.LENGTHUNIT.,.MILLI.,.METRE.);
#6=IFCCARTESIANPOINT((0.,0.,0.));
#7=IFCDIRECTION((0.,0.,1.));
#8=IFCDIRECTION((0.,1.,0.));
#9=IFCLOCALPLACEMENT($,#4);
#10=IFCSPACE('{SPACE}',$,'Stall 12',$,'StallHeadSurvey',#15,#11,$,.ELEMENT.,.USERDEFINED.,$);
#11=IFCPRODUCTDEFINITIONSHAPE($,$,(#12));
#12=IFCSHAPEREPRESENTATION(#2,'Body','SweptSolid',(#13));
#13=IFCEXTRUDEDAREASOLID(#14,#4,#7,2300.);
#14=IFCRECTANGLEPROFILEDEF(.AREA.,$,$,2600.,5000.);
#15=IFCLOCALPLACEMENT(#9,#16);
#16=IFCAXIS2PLACEMENT3D(#17,$,$);
#17=IFCCARTESIANPOINT((3000.,4000.,500.));
#20=IFCDUCTSEGMENT('{DUCT}',$,'Exhaust duct',$,$,#25,#21,$,.RIGIDSEGMENT.);
#21=IFCPRODUCTDEFINITIONSHAPE($,$,(#22));
#22=IFCSHAPEREPRESENTATION(#2,'Body','SweptSolid',(#23));
#23=IFCEXTRUDEDAREASOLID(#24,#4,#7,400.);
#24=IFCRECTANGLEPROFILEDEF(.AREA.,$,$,3000.,800.);
#25=IFCLOCALPLACEMENT(#15,#26);
#26=IFCAXIS2PLACEMENT3D(#27,$,$);
#27=IFCCARTESIANPOINT((100.,-2300.,1400.));
#40=IFCRELAGGREGATES('{guid(40)}',$,$,$,#1,(#10));
#41=IFCRELCONTAINEDINSPATIALSTRUCTURE('{guid(41)}',$,$,$,(#20),#10);
ENDSEC;
END-ISO-10303-21;
"""

EXPECTED = {
    "projectionUm": {"value": 600000, "error": 1},
    "clearanceUm": {"value": 1400000, "error": 1},
    "obstructionKind": "duct",
}


@unittest.skipUnless(
    importlib.util.find_spec("ifcopenshell"), "optional IFC dependency"
)
class StallHead(unittest.TestCase):
    def setUp(self):
        import ifcopenshell

        ifcopenshell.get_log()
        self.model = ifcopenshell.file.from_string(STEP)
        self.assertFalse(ifcopenshell.get_log())
        self.space = self.model.by_guid(SPACE)
        self.entry = deepcopy(ENTRY)
        self.trace = {"existing": True}

    def measure(self, **changes):
        return stall_head(self.space, dict(self.entry, **changes), self.trace)

    def rejected(self, **changes):
        trace = {"existing": True}
        with self.assertRaises(ValueError):
            stall_head(self.space, dict(self.entry, **changes), trace)
        self.assertEqual(trace, {"existing": True})

    def turn(self, number, ratios):
        m = self.model
        m[number].Axis = m[7]
        m[number].RefDirection = m.create_entity("IfcDirection", ratios)

    def replace(self, kind, **fields):
        m = self.model
        other = m.create_entity(
            kind,
            GlobalId=guid(50),
            ObjectPlacement=m[25],
            Representation=m[21],
            **fields,
        )
        m[41].RelatedElements = [other]
        return other

    def test_schema(self):
        import ifcopenshell.validate

        logger = ifcopenshell.validate.json_logger()
        ifcopenshell.validate.validate(
            self.model, logger, express_rules=bool(importlib.util.find_spec("pytest"))
        )
        self.assertEqual(logger.statements, [])

    def test_projection_and_clearance(self):
        self.assertEqual(self.measure(), EXPECTED)
        self.assertEqual(
            self.trace,
            {
                "existing": True,
                "errorUm": 0,
                "obstruction": DUCT,
                "headFace": "minY",
                "boundsMm": {
                    SPACE: ["1700", "4300", "1500", "6500", "500", "2800"],
                    DUCT: ["1600", "4600", "1300", "2100", "1900", "2300"],
                },
            },
        )
        json.dumps(self.trace)

    def test_review_context(self):
        context = {
            "edition": "2025",
            "source": "BOD 06-01",
            "recordRef": "sheet A2",
            "scopeConfirmed": True,
            "exceptionsCleared": False,
            "recordConfirmed": True,
            "inventoryConfirmed": True,
        }
        self.assertEqual(self.measure(**context), EXPECTED)
        for key, bad in (("edition", 2025), ("scopeConfirmed", "yes")):
            self.rejected(**{key: bad})

    def test_cardinal_survey_rotations(self):
        # The duct is placed relative to the stall, so both turn together.
        faces = ("minY", "maxX", "maxY", "minX")
        for ratios, face in zip(CARDINALS, faces):
            with self.subTest(ratios=ratios):
                self.turn(16, ratios)
                self.assertEqual(self.measure(), EXPECTED)
                self.assertEqual(self.trace["headFace"], face)
        self.assertEqual(
            self.trace["boundsMm"][SPACE],
            ["500", "5500", "2700", "5300", "500", "2800"],
        )
        self.model[17].Coordinates = (-3000.0, 500.0, -12000.0)
        self.assertEqual(self.measure(), EXPECTED)

    def test_solid_frame_selects_the_head(self):
        m = self.model
        m[13].Position = m.create_entity("IfcAxis2Placement3D", Location=m[6])
        # A half-turn of the stall solid puts its head at the far end.
        self.turn(m[13].Position.id(), CARDINALS[2])
        self.rejected()
        m[27].Coordinates = (100.0, 2300.0, 1400.0)
        self.assertEqual(self.measure(), EXPECTED)
        self.assertEqual(self.trace["headFace"], "maxY")
        # A quarter-turn makes the stall 5000 mm along the placement X axis.
        self.turn(m[13].Position.id(), CARDINALS[1])
        self.rejected()
        m[27].Coordinates = (1000.0, 0.0, 1400.0)
        result = self.measure()
        self.assertEqual(result["projectionUm"]["value"], 3000000)
        self.assertEqual(self.trace["headFace"], "maxX")
        m[24].XDim, m[24].YDim = 800.0, 3000.0
        self.assertEqual(self.measure()["projectionUm"]["value"], 1900000)
        self.turn(26, CARDINALS[3])
        self.assertEqual(self.measure()["projectionUm"]["value"], 3000000)

    def test_turned_obstruction(self):
        m = self.model
        m[24].XDim, m[24].YDim = 800.0, 3000.0
        self.assertEqual(self.measure()["projectionUm"]["value"], 1700000)
        for ratios in (CARDINALS[1], CARDINALS[3]):
            self.turn(26, ratios)
            self.assertEqual(self.measure(), EXPECTED)
        m[23].Position = m.create_entity(
            "IfcAxis2Placement3D",
            Location=m.create_entity("IfcCartesianPoint", (50.0, 0.0, -10.0)),
        )
        # The solid's local X is the stall's negative Y after the turn.
        result = self.measure()
        self.assertEqual(result["projectionUm"]["value"], 550000)
        self.assertEqual(result["clearanceUm"]["value"], 1390000)

    def test_kinds(self):
        m = self.model
        other = self.replace("IfcPipeSegment")
        self.rejected()
        self.assertEqual(
            self.measure(obstruction=guid(50)), dict(EXPECTED, obstructionKind="pipe")
        )
        self.assertEqual(self.trace["obstruction"], guid(50))
        m.remove(other)
        for kind in ("shelf", "storage", "cabinet"):
            with self.subTest(kind=kind):
                other = self.replace(
                    "IfcBuildingElementProxy",
                    PredefinedType="USERDEFINED",
                    ObjectType=kind,
                )
                self.assertEqual(
                    self.measure(obstruction=guid(50)),
                    dict(EXPECTED, obstructionKind=kind),
                )
                for attr, bad in (
                    ("PredefinedType", "NOTDEFINED"),
                    ("PredefinedType", None),
                    ("ObjectType", kind.title()),
                    ("ObjectType", "beam"),
                    ("ObjectType", "duct"),
                    ("ObjectType", None),
                ):
                    original = getattr(other, attr)
                    setattr(other, attr, bad)
                    self.rejected(obstruction=guid(50))
                    setattr(other, attr, original)
                m.remove(other)

    def test_unsupported_products(self):
        for kind in (
            "IfcDuctFitting",
            "IfcPipeFitting",
            "IfcBeam",
            "IfcCableCarrierSegment",
            "IfcFurniture",
            "IfcAnnotation",
        ):
            with self.subTest(kind=kind):
                other = self.replace(kind, ObjectType="shelf")
                self.rejected(obstruction=guid(50))
                self.model.remove(other)

    def test_face_error_and_rounding(self):
        result = self.measure(errorUm=1000)
        self.assertEqual(result["projectionUm"], {"value": 600000, "error": 2001})
        self.assertEqual(result["clearanceUm"], {"value": 1400000, "error": 2001})
        self.assertEqual(self.trace["errorUm"], 1000)
        m = self.model
        m[27].Coordinates = (100.0, -2300.0, 1400.0004)
        m[24].YDim = 800.0012
        m[2].Precision = 0.0004
        result = self.measure()
        self.assertEqual(result["projectionUm"], {"value": 600001, "error": 2})
        self.assertEqual(result["clearanceUm"], {"value": 1400000, "error": 2})

    def test_metres_and_conversion(self):
        m = self.model
        m[5].Prefix = None
        for point in m.by_type("IfcCartesianPoint"):
            point.Coordinates = [n / 1000 for n in point.Coordinates]
        for solid in m.by_type("IfcExtrudedAreaSolid"):
            solid.Depth /= 1000
            solid.SweptArea.XDim /= 1000
            solid.SweptArea.YDim /= 1000
        result = self.measure()
        self.assertEqual(result["projectionUm"]["value"], 600000)
        self.assertEqual(result["clearanceUm"]["value"], 1400000)
        m[17].Coordinates = (float(2**35), 0.0, float(2**35))
        shifted = self.measure()
        for key in ("projectionUm", "clearanceUm"):
            self.assertGreater(shifted[key]["error"], result[key]["error"])

    def test_manifest(self):
        for key in ENTRY:
            original = self.entry.pop(key)
            self.rejected()
            self.entry[key] = original
        for bad in (1, False, None, "true"):
            self.rejected(headConfirmed=bad)
        for bad in (True, None, -1, 1.0, "1", 300000):
            self.rejected(errorUm=bad)
        for bad in (None, [DUCT], {}, "bad", guid(99), SPACE, guid(41)):
            self.rejected(obstruction=bad)
        for key in (
            "projectionUm",
            "clearanceUm",
            "obstructionKind",
            "projectionsConfirmed",
            "limitUm",
        ):
            self.rejected(**{key: 0})
        with self.assertRaises(ValueError):
            stall_head(self.space, None, {})

    def test_survey_role_and_ids(self):
        m = self.model
        with self.assertRaises(ValueError):
            stall_head(m[20], self.entry, {})
        for attr, bad in (
            ("PredefinedType", "PARKING"),
            ("PredefinedType", None),
            ("CompositionType", "COMPLEX"),
            ("ObjectType", "EgressVolume"),
            ("ObjectType", None),
        ):
            original = getattr(self.space, attr)
            setattr(self.space, attr, bad)
            self.rejected()
            setattr(self.space, attr, original)
        m[20].GlobalId = "bad"
        self.rejected(obstruction="bad")
        m[20].GlobalId = DUCT
        other = m.create_entity("IfcAnnotation", GlobalId=DUCT)
        self.rejected()
        other.GlobalId = SPACE
        self.rejected()
        other.GlobalId = guid(50)
        self.assertEqual(self.measure(), EXPECTED)

    def test_duplicate_extra_and_indirect(self):
        m = self.model
        m[41].RelatedElements = [m[20], m[20]]
        self.rejected()
        extra = m.create_entity(
            "IfcPipeSegment",
            GlobalId=guid(50),
            ObjectPlacement=m[25],
            Representation=m[21],
        )
        m[41].RelatedElements = [m[20], extra]
        self.rejected()
        self.rejected(obstruction=guid(50))
        m[41].RelatedElements = [m[20]]
        link = m.create_entity(
            "IfcRelContainedInSpatialStructure",
            GlobalId=guid(51),
            RelatingStructure=self.space,
            RelatedElements=[extra],
        )
        self.rejected()
        m.remove(link)
        other = m.create_entity("IfcSpace", GlobalId=guid(52))
        for rel, parent in (
            ("IfcRelContainedInSpatialStructure", other),
            ("IfcRelReferencedInSpatialStructure", other),
            ("IfcRelReferencedInSpatialStructure", self.space),
        ):
            link = m.create_entity(
                rel, GlobalId=guid(51), RelatingStructure=parent, RelatedElements=[m[20]]
            )
            self.rejected()
            m.remove(link)
        self.assertEqual(self.measure(), EXPECTED)
        m.remove(m[41])
        self.rejected()

    def test_ambiguous_solids(self):
        m = self.model
        for n, kind in ((10, "IfcSpaceType"), (20, "IfcDuctSegmentType")):
            rel = m.create_entity(
                "IfcRelDefinesByType",
                RelatedObjects=[m[n]],
                RelatingType=m.create_entity(kind),
            )
            self.rejected()
            m.remove(rel)
        part = m.create_entity("IfcDuctSegment", GlobalId=guid(50))
        for rel in ("IfcRelAggregates", "IfcRelNests"):
            for whole, piece in ((m[20], part), (part, m[20])):
                link = m.create_entity(
                    rel, RelatingObject=whole, RelatedObjects=[piece]
                )
                self.rejected()
                m.remove(link)
        port = m.create_entity("IfcDistributionPort", GlobalId=guid(53))
        link = m.create_entity("IfcRelNests", RelatingObject=m[20], RelatedObjects=[port])
        self.rejected()
        m.remove(link)
        self.assertEqual(self.measure(), EXPECTED)
        m.create_entity(
            "IfcRelVoidsElement",
            RelatingBuildingElement=m[20],
            RelatedOpeningElement=m.create_entity("IfcOpeningElement"),
        )
        self.rejected()

    def test_depth_intersection(self):
        m = self.model
        # The far face must lie strictly between the head and rear edges.
        for y, projection in (
            (-2900.0, None),
            (-2899.999, 1),
            (0.0, 2900000),
            (2099.999, 4999999),
            (2100.0, None),
            (2600.0, None),
            (4000.0, None),
        ):
            with self.subTest(y=y):
                m[27].Coordinates = (100.0, y, 1400.0)
                if projection is None:
                    self.rejected()
                else:
                    self.assertEqual(self.measure()["projectionUm"]["value"], projection)
        # Face error makes a 1 mm projection indistinguishable from the head.
        m[27].Coordinates = (100.0, -2899.0, 1400.0)
        self.assertEqual(self.measure()["projectionUm"]["value"], 1000)
        self.rejected(errorUm=500)
        self.assertEqual(self.measure(errorUm=499)["projectionUm"]["error"], 999)

    def test_width_intersection(self):
        m = self.model
        for x, valid in (
            (-2800.0, False),
            (-2799.0, True),
            (0.0, True),
            (2799.0, True),
            (2800.0, False),
            (9000.0, False),
        ):
            with self.subTest(x=x):
                m[27].Coordinates = (x, -2300.0, 1400.0)
                if valid:
                    self.assertEqual(self.measure(), EXPECTED)
                else:
                    self.rejected()
        self.rejected(errorUm=500)
        # An obstruction narrower than the stall is also supported.
        m[24].XDim = 300.0
        m[27].Coordinates = (-1000.0, -2300.0, 1400.0)
        self.assertEqual(self.measure(), EXPECTED)

    def test_heights(self):
        m = self.model
        for z, clearance in (
            (-400.0, None),
            (-0.001, None),
            (0.0, 0),
            (2299.999, 2299999),
            (2300.0, None),
            (3000.0, None),
        ):
            with self.subTest(z=z):
                m[27].Coordinates = (100.0, -2300.0, z)
                if clearance is None:
                    self.rejected()
                else:
                    self.assertEqual(self.measure()["clearanceUm"]["value"], clearance)
        # The obstruction may rise above the surveyed stall volume.
        m[27].Coordinates = (100.0, -2300.0, 2000.0)
        self.assertEqual(self.measure()["clearanceUm"]["value"], 2000000)
        self.assertEqual(self.trace["boundsMm"][DUCT][4:], ["2500", "2900"])
        m[27].Coordinates = (100.0, -2300.0, 2299.0)
        self.rejected(errorUm=500)

    def test_body_placement_and_project(self):
        m = self.model
        for n, field, bad in (
            (10, "Representation", None),
            (20, "Representation", None),
            (11, "Representations", [m[12], m[22]]),
            (22, "Items", [m[23], m[13]]),
            (12, "RepresentationIdentifier", "Axis"),
            (22, "RepresentationType", "Brep"),
            (
                22,
                "ContextOfItems",
                m.create_entity("IfcGeometricRepresentationContext"),
            ),
            (13, "ExtrudedDirection", m[8]),
            (23, "ExtrudedDirection", m[8]),
            (23, "Depth", 0.0),
            (
                23,
                "SweptArea",
                m.create_entity("IfcCircleProfileDef", ProfileType="AREA", Radius=400.0),
            ),
            (
                24,
                "Position",
                m.create_entity(
                    "IfcAxis2Placement2D",
                    Location=m.create_entity("IfcCartesianPoint", (0.0, 0.0)),
                ),
            ),
            (14, "ProfileType", "CURVE"),
            (24, "XDim", -3000.0),
            (20, "ObjectPlacement", None),
            (25, "PlacementRelTo", m[25]),
            (16, "Axis", m[8]),
            (26, "Axis", m[7]),
            (5, "Prefix", "CENTI"),
            (2, "Precision", None),
            (2, "Precision", 500.0),
            (6, "Coordinates", (1.0, 0.0, 0.0)),
        ):
            with self.subTest(n=n, field=field):
                original = getattr(m[n], field)
                setattr(m[n], field, bad)
                self.rejected()
                setattr(m[n], field, original)
        self.turn(26, (1.0, 1.0, 0.0))
        self.rejected()

    def test_schema_and_units(self):
        import ifcopenshell

        other = ifcopenshell.file(schema="IFC4X3")
        space = other.create_entity(
            "IfcSpace", ObjectType="StallHeadSurvey", GlobalId=SPACE
        )
        with self.assertRaises(ValueError):
            stall_head(space, self.entry, {})
        m = self.model
        metre = m.create_entity("IfcSIUnit", UnitType="LENGTHUNIT", Name="METRE")
        m[3].Units = [m[5], metre]
        self.rejected()
        m[3].Units = [m[5]]
        m.create_entity("IfcProject", UnitsInContext=m[3])
        self.rejected()


if __name__ == "__main__":
    unittest.main()
