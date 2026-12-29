"""Reusable IFC4 egress survey with a raised floor and overlapping projections."""

import importlib.util
import json
import unittest
from copy import deepcopy

if __package__:
    from .egress_volume_ifc import egress_volume
else:
    from egress_volume_ifc import egress_volume


def guid(number):
    return f"{number:022d}"


SPACE = guid(10)
ENTRY = {
    "projectionsConfirmed": True,
    "projections": [guid(20), guid(30)],
    "errorUm": 0,
}


STEP = f"""ISO-10303-21;
HEADER;
FILE_DESCRIPTION(('ViewDefinition [DesignTransferView]'),'2;1');
FILE_NAME('egress-volume.ifc','2026-12-28T00:00:00',('Oregon Lean'),('Oregon Lean'),'Oregon Lean','Oregon Lean','');
FILE_SCHEMA(('IFC4'));
ENDSEC;
DATA;
#1=IFCPROJECT('{guid(1)}',$,'Egress survey',$,$,$,$,(#2),#3);
#2=IFCGEOMETRICREPRESENTATIONCONTEXT($,'Model',3,1.E-6,#4,$);
#3=IFCUNITASSIGNMENT((#5));
#4=IFCAXIS2PLACEMENT3D(#6,$,$);
#5=IFCSIUNIT(*,.LENGTHUNIT.,.MILLI.,.METRE.);
#6=IFCCARTESIANPOINT((0.,0.,0.));
#7=IFCDIRECTION((0.,0.,1.));
#8=IFCDIRECTION((0.,1.,0.));
#9=IFCLOCALPLACEMENT($,#4);
#10=IFCSPACE('{SPACE}',$,'Egress survey',$,'EgressVolume',#15,#11,$,.ELEMENT.,.USERDEFINED.,$);
#11=IFCPRODUCTDEFINITIONSHAPE($,$,(#12));
#12=IFCSHAPEREPRESENTATION(#2,'Body','SweptSolid',(#13));
#13=IFCEXTRUDEDAREASOLID(#14,#4,#7,2600.);
#14=IFCRECTANGLEPROFILEDEF(.AREA.,$,$,6000.,4000.);
#15=IFCLOCALPLACEMENT(#9,#16);
#16=IFCAXIS2PLACEMENT3D(#17,$,$);
#17=IFCCARTESIANPOINT((3000.,2000.,500.));
#20=IFCBUILDINGELEMENTPROXY('{guid(20)}',$,'Beam',$,'OverheadProjection',#25,#21,$,.USERDEFINED.);
#21=IFCPRODUCTDEFINITIONSHAPE($,$,(#22));
#22=IFCSHAPEREPRESENTATION(#2,'Body','SweptSolid',(#23));
#23=IFCEXTRUDEDAREASOLID(#24,#4,#7,400.);
#24=IFCRECTANGLEPROFILEDEF(.AREA.,$,$,2000.,1000.);
#25=IFCLOCALPLACEMENT(#15,#26);
#26=IFCAXIS2PLACEMENT3D(#27,$,$);
#27=IFCCARTESIANPOINT((-2000.,-1500.,2200.));
#30=IFCBUILDINGELEMENTPROXY('{guid(30)}',$,'Duct',$,'OverheadProjection',#35,#31,$,.USERDEFINED.);
#31=IFCPRODUCTDEFINITIONSHAPE($,$,(#32));
#32=IFCSHAPEREPRESENTATION(#2,'Body','SweptSolid',(#33));
#33=IFCEXTRUDEDAREASOLID(#34,#4,#7,100.);
#34=IFCRECTANGLEPROFILEDEF(.AREA.,$,$,2000.,1000.);
#35=IFCLOCALPLACEMENT(#15,#36);
#36=IFCAXIS2PLACEMENT3D(#37,#7,#8);
#37=IFCCARTESIANPOINT((-1500.,-500.,2100.));
#40=IFCRELAGGREGATES('{guid(40)}',$,$,$,#1,(#10));
#41=IFCRELCONTAINEDINSPATIALSTRUCTURE('{guid(41)}',$,$,$,(#20,#30),#10);
ENDSEC;
END-ISO-10303-21;
"""


@unittest.skipUnless(
    importlib.util.find_spec("ifcopenshell"), "optional IFC dependency"
)
class EgressVolume(unittest.TestCase):
    def setUp(self):
        import ifcopenshell

        ifcopenshell.get_log()
        self.model = ifcopenshell.file.from_string(STEP)
        self.assertFalse(ifcopenshell.get_log())
        self.space = self.model.by_guid(SPACE)
        self.entry = deepcopy(ENTRY)
        self.trace = {"existing": True}

    def measure(self, **changes):
        return egress_volume(self.space, dict(self.entry, **changes), self.trace)

    def rejected(self, **changes):
        trace = {"existing": True}
        with self.assertRaises(ValueError):
            egress_volume(self.space, dict(self.entry, **changes), trace)
        self.assertEqual(trace, {"existing": True})

    def test_schema(self):
        import ifcopenshell.validate

        logger = ifcopenshell.validate.json_logger()
        ifcopenshell.validate.validate(
            self.model, logger, express_rules=bool(importlib.util.find_spec("pytest"))
        )
        self.assertEqual(logger.statements, [])

    def test_overlap_and_lowest_underside(self):
        # The rotated duct and beam share 1000 x 500 mm of plan.
        expected = {
            "ceilingUm": {"value": 2600000, "error": 1},
            "ceilingMm2": {"value": 24000000, "error": 1},
            "reducedMm2": {"value": 3500000, "error": 1},
            "headroomUm": {"value": 2100000, "error": 1},
            "hasProjections": True,
        }
        self.assertEqual(self.measure(), expected)
        self.assertTrue(self.trace["existing"])
        self.assertEqual(
            self.trace["boundsMm"][guid(30)],
            ["1000", "2000", "500", "2500", "2600", "2700"],
        )
        json.dumps(self.trace)
        m = self.model
        m[41].RelatedElements = [m[30], m[20]]
        m[16].Axis, m[16].RefDirection = m[7], m[8]
        m[17].Coordinates = (-3000.0, 500.0, -12000.0)
        self.assertEqual(self.measure(), expected)

    def test_empty_and_single(self):
        m = self.model
        m[41].RelatedElements = [m[20]]
        self.rejected()
        one = self.measure(projections=[guid(20)])
        self.assertEqual(one["reducedMm2"]["value"], 2000000)
        self.assertEqual(one["headroomUm"]["value"], 2200000)
        m.remove(m[41])
        self.rejected()
        empty = self.measure(projections=[], errorUm=100)
        self.assertIs(empty["hasProjections"], False)
        self.assertNotIn("headroomUm", empty)
        self.assertEqual(empty["reducedMm2"], {"value": 0, "error": 0})

    def test_coincident_and_touching_footprints(self):
        m = self.model
        m[36].Axis = m[36].RefDirection = None
        m[37].Coordinates = (-2000.0, -1500.0, 2100.0)
        self.assertEqual(self.measure()["reducedMm2"]["value"], 2000000)
        m[37].Coordinates = (0.0, -1500.0, 2100.0)
        self.assertEqual(self.measure()["reducedMm2"]["value"], 4000000)
        m[35].RelativePlacement = m[26]
        m[33].Depth = m[23].Depth
        self.rejected()

    def test_face_error_and_rounding(self):
        result = self.measure(errorUm=1000)
        # For d just above 1 mm, the expanded ceiling is (6000+2d)(4000+2d).
        self.assertEqual(result["ceilingMm2"]["error"], 20005)
        self.assertEqual(result["ceilingUm"]["error"], 2001)
        self.assertEqual(result["headroomUm"]["error"], 2001)
        # Expanding both rectangles also expands the shared 1000 x 500 region.
        self.assertEqual(result["reducedMm2"]["error"], 9005)
        m = self.model
        m[13].Depth = 2600.0006
        m[37].Coordinates = (-1500.0, -500.0, 2100.0004)
        m[14].XDim = 6000.0002
        m[2].Precision = 0.0004
        result = self.measure()
        self.assertEqual(result["ceilingUm"], {"value": 2600001, "error": 2})
        self.assertEqual(result["headroomUm"], {"value": 2100000, "error": 2})
        self.assertEqual(result["ceilingMm2"]["value"], 24000001)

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
        self.assertEqual(result["ceilingUm"], {"value": 2600000, "error": 3})
        self.assertEqual(result["ceilingMm2"], {"value": 24000000, "error": 21})
        self.assertEqual(result["reducedMm2"]["value"], 3500000)
        self.assertEqual(result["headroomUm"], {"value": 2100000, "error": 3})
        m[17].Coordinates = (float(2**35), 0.0, float(2**35))
        shifted = self.measure()
        for key in ("headroomUm", "ceilingMm2", "reducedMm2"):
            self.assertGreater(shifted[key]["error"], result[key]["error"])

    def test_manifest(self):
        for key in ENTRY:
            original = self.entry.pop(key)
            self.rejected()
            self.entry[key] = original
        for bad in (1, False, None, "true"):
            self.rejected(projectionsConfirmed=bad)
        for bad in (True, None, -1, 1.0, "1", 50000):
            self.rejected(errorUm=bad)
        for bad in (
            None,
            [],
            guid(20),
            [guid(20)],
            [guid(30)] * 2,
            [guid(20), guid(30), guid(30)],
            [guid(20), guid(99)],
            [guid(20), SPACE],
            [guid(20), {}],
        ):
            self.rejected(projections=bad)
        for key in (
            "hasProjections",
            "headroomUm",
            "ceilingUm",
            "ceilingMm2",
            "reducedMm2",
        ):
            self.rejected(**{key: 0})

    def test_survey_roles_and_ids(self):
        m = self.model
        with self.assertRaises(ValueError):
            egress_volume(m[20], self.entry, {})
        for obj, attr, value in (
            (self.space, "PredefinedType", "PARKING"),
            (self.space, "CompositionType", "COMPLEX"),
            (self.space, "ObjectType", "OtherSpace"),
            (m[20], "PredefinedType", "NOTDEFINED"),
            (m[30], "ObjectType", "OtherProxy"),
        ):
            original = getattr(obj, attr)
            setattr(obj, attr, value)
            self.rejected()
            setattr(obj, attr, original)
        m[30].GlobalId = "bad"
        self.rejected(projections=[guid(20), "bad"])
        m[30].GlobalId = guid(30)
        other = m.create_entity("IfcAnnotation", GlobalId=guid(20))
        self.rejected()
        other.GlobalId = guid(50)
        other.ObjectType = "OverheadProjection"
        m[41].RelatedElements = [m[20], m[30], other]
        self.rejected()

        other.ObjectType = None
        self.rejected()

    def test_duplicate_unlisted_and_indirect(self):
        m = self.model
        m[41].RelatedElements = [m[20], m[30], m[30]]
        self.rejected()
        m[41].RelatedElements = [m[20], m[30]]
        other = m.create_entity("IfcSpace", GlobalId=guid(50))
        for rel, parent in (
            ("IfcRelContainedInSpatialStructure", other),
            ("IfcRelReferencedInSpatialStructure", other),
            ("IfcRelReferencedInSpatialStructure", self.space),
        ):
            link = m.create_entity(
                rel,
                GlobalId=guid(51),
                RelatingStructure=parent,
                RelatedElements=[m[30]],
            )
            self.rejected()
            m.remove(link)
        m[41].RelatedElements = [m[20]]
        m.create_entity(
            "IfcRelReferencedInSpatialStructure",
            GlobalId=guid(52),
            RelatingStructure=self.space,
            RelatedElements=[m[30]],
        )
        self.rejected(projections=[guid(20)])

    def test_ambiguous_solids(self):
        m = self.model
        for n, kind in ((10, "IfcSpaceType"), (30, "IfcBuildingElementProxyType")):
            rel = m.create_entity(
                "IfcRelDefinesByType",
                RelatedObjects=[m[n]],
                RelatingType=m.create_entity(kind),
            )
            self.rejected()
            m.remove(rel)
        for rel in ("IfcRelAggregates", "IfcRelNests"):
            link = m.create_entity(rel, RelatingObject=m[20], RelatedObjects=[m[30]])
            self.rejected()
            m.remove(link)
        m.create_entity(
            "IfcRelVoidsElement",
            RelatingBuildingElement=m[20],
            RelatedOpeningElement=m.create_entity("IfcOpeningElement"),
        )
        self.rejected()

    def test_out_of_bounds(self):
        m = self.model
        for coords in (
            (-2000.001, 0.0, 2200.0),
            (2000.001, 0.0, 2200.0),
            (0.0, -1500.001, 2200.0),
            (0.0, 1500.001, 2200.0),
            (0.0, 0.0, -1.0),
            (0.0, 0.0, 0.0),
            (0.0, 0.0, 2200.001),
            (0.0, 0.0, 2600.0),
        ):
            with self.subTest(coords=coords):
                m[27].Coordinates = coords
                self.rejected()
        m[27].Coordinates = (2000.0, 1500.0, 2200.0)
        self.assertEqual(self.measure()["reducedMm2"]["value"], 4000000)

    def test_body_placement_and_project(self):
        m = self.model
        for n, field, bad in (
            (10, "Representation", None),
            (11, "Representations", [m[12], m[22]]),
            (22, "Items", [m[23], m[33]]),
            (12, "RepresentationIdentifier", "Axis"),
            (32, "RepresentationType", "Brep"),
            (
                22,
                "ContextOfItems",
                m.create_entity("IfcGeometricRepresentationContext"),
            ),
            (13, "ExtrudedDirection", m[8]),
            (23, "Depth", 0.0),
            (24, "ProfileType", "CURVE"),
            (34, "XDim", -1000.0),
            (30, "ObjectPlacement", None),
            (25, "PlacementRelTo", m[25]),
            (36, "Axis", None),
            (8, "DirectionRatios", (1.0, 1.0, 0.0)),
            (5, "Prefix", "CENTI"),
            (2, "Precision", None),
            (2, "Precision", 50.0),
            (6, "Coordinates", (1.0, 0.0, 0.0)),
        ):
            with self.subTest(n=n, field=field):
                original = getattr(m[n], field)
                setattr(m[n], field, bad)
                self.rejected()
                setattr(m[n], field, original)

    def test_solid_offset(self):
        m = self.model
        m[33].Position = m.create_entity(
            "IfcAxis2Placement3D",
            Location=m.create_entity("IfcCartesianPoint", (0.0, 0.0, -10.0)),
        )
        self.assertEqual(self.measure()["headroomUm"]["value"], 2090000)
        m[33].Position.Location.Coordinates = (0.0, 1500.0, -10.0)
        self.rejected()

    def test_schema_and_units(self):
        import ifcopenshell

        other = ifcopenshell.file(schema="IFC4X3")
        space = other.create_entity(
            "IfcSpace", ObjectType="EgressVolume", GlobalId=SPACE
        )
        with self.assertRaises(ValueError):
            egress_volume(space, self.entry, {})
        m = self.model
        metre = m.create_entity("IfcSIUnit", UnitType="LENGTHUNIT", Name="METRE")
        m[3].Units = [m[5], metre]
        self.rejected()
        m[3].Units = [m[5]]
        m.create_entity("IfcProject", UnitsInContext=m[3])
        self.rejected()


if __name__ == "__main__":
    unittest.main()
