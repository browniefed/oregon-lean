"""Reviewed rectangular IFC4 floor areas and per-face uncertainty."""

import importlib.util
import unittest

if __package__:
    from .occupancy_area_ifc import occupancy_area
    from .test_egress_volume_ifc import SPACE, guid
    from .test_egress_volume_ifc import STEP as VOLUME_STEP
else:
    from occupancy_area_ifc import occupancy_area
    from test_egress_volume_ifc import SPACE, guid
    from test_egress_volume_ifc import STEP as VOLUME_STEP


STEP = (
    VOLUME_STEP.partition("#20=")[0].replace("EgressVolume", "OccupancyArea")
    + f"#40=IFCRELAGGREGATES('{guid(40)}',$,$,$,#1,(#10));\n"
    + "ENDSEC;\nEND-ISO-10303-21;\n"
)
ENTRY = {"areaConfirmed": True, "errorUm": 0}


@unittest.skipUnless(
    importlib.util.find_spec("ifcopenshell"), "optional IFC dependency"
)
class OccupancyArea(unittest.TestCase):
    def setUp(self):
        import ifcopenshell

        ifcopenshell.get_log()
        self.model = ifcopenshell.file.from_string(STEP)
        self.assertFalse(ifcopenshell.get_log())
        self.space = self.model.by_guid(SPACE)
        self.trace = {"existing": True}

    def rejected(self, entry=ENTRY):
        with self.assertRaises(ValueError):
            occupancy_area(self.space, entry, self.trace)
        self.assertEqual(self.trace, {"existing": True})

    def test_rotation_and_face_error(self):
        m = self.model
        expected = {"areaMm2": {"value": 24000000, "error": 1}}
        self.assertEqual(occupancy_area(self.space, ENTRY, self.trace), expected)
        m[16].Axis, m[16].RefDirection = m[7], m[8]
        self.assertEqual(occupancy_area(self.space, ENTRY, self.trace), expected)
        self.assertEqual(
            self.trace["boundsMm"][SPACE],
            ["1000", "5000", "-1000", "5000", "500", "3100"],
        )
        # Each span expands by 2 mm plus project precision and conversion error.
        entry = dict(ENTRY, errorUm=1000)
        self.assertEqual(
            occupancy_area(self.space, entry, self.trace),
            {"areaMm2": {"value": 24000000, "error": 20005}},
        )
        self.assertEqual(self.trace["errorUm"], 1000)
        self.assertTrue(self.trace["existing"])

    def test_metres_and_rounding(self):
        m = self.model
        m[5].Prefix = None
        m[14].XDim, m[14].YDim, m[13].Depth = 6.0, 4.0, 2.6
        m[17].Coordinates = (3.0, 2.0, 0.5)
        self.assertEqual(
            occupancy_area(self.space, ENTRY, self.trace),
            {"areaMm2": {"value": 24000000, "error": 21}},
        )
        m[14].XDim = 6.0000002
        self.assertEqual(
            occupancy_area(self.space, ENTRY, self.trace)["areaMm2"]["value"], 24000001
        )

    def test_manifest(self):
        for key, value in ENTRY.items():
            self.rejected({key: value})
        for bad in (1, False, "true", None):
            self.rejected(dict(ENTRY, areaConfirmed=bad))
        for bad in (True, -1, 1.0, "1", None, 1300000):
            self.rejected(dict(ENTRY, errorUm=bad))
        for key in ("areaMm2", "grossMm2", "netMm2", "areaMm2Error", "widthUm"):
            self.rejected({**ENTRY, key: 0})

    def test_invalid_space_and_geometry(self):
        m = self.model
        for n, field, bad in (
            (10, "GlobalId", "invalid"),
            (10, "ObjectType", "EgressVolume"),
            (10, "PredefinedType", "NOTDEFINED"),
            (10, "CompositionType", "PARTIAL"),
            (11, "Representations", [m[12], m[12]]),
            (12, "Items", [m[13], m[13]]),
            (13, "ExtrudedDirection", m[8]),
            (13, "SweptArea", m.create_entity("IfcCircleProfileDef")),
            (14, "XDim", 0.0),
            (15, "PlacementRelTo", m[15]),
            (16, "RefDirection", m[8]),
            (5, "Prefix", "CENTI"),
        ):
            with self.subTest(field=field):
                original = getattr(m[n], field)
                setattr(m[n], field, bad)
                self.rejected()
                setattr(m[n], field, original)
        m.create_entity("IfcAnnotation", GlobalId=SPACE)
        self.rejected()

    def test_contents_parts_and_assignments(self):
        m = self.model
        child = m.create_entity("IfcBuildingElementProxy", GlobalId=guid(20))
        for kind in (
            "IfcRelContainedInSpatialStructure",
            "IfcRelReferencedInSpatialStructure",
        ):
            link = m.create_entity(
                kind, RelatingStructure=self.space, RelatedElements=[child]
            )
            self.rejected()
            m.remove(link)
        for kind in ("IfcRelAggregates", "IfcRelNests"):
            link = m.create_entity(
                kind, RelatingObject=self.space, RelatedObjects=[child]
            )
            self.rejected()
            m.remove(link)
        m.create_entity(
            "IfcRelAssignsToGroup",
            RelatingGroup=m.create_entity("IfcGroup"),
            RelatedObjects=[self.space],
        )
        self.rejected()


if __name__ == "__main__":
    unittest.main()
