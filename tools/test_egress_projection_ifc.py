"""IFC4 projection spans and floor-relative edge heights."""

import importlib.util
import json
import unittest

if __package__:
    from .egress_projection_ifc import egress_projection
    from .test_egress_volume_ifc import SPACE, guid
    from .test_egress_width_ifc import STEP as WIDTH_STEP
else:
    from egress_projection_ifc import egress_projection
    from test_egress_volume_ifc import SPACE, guid
    from test_egress_width_ifc import STEP as WIDTH_STEP


STEP = (
    WIDTH_STEP.replace("EgressWidth", "EgressProjection")
    .replace("1200.,300.", "120.,300.")
    .replace("2600.", "1800.")
)
ENTRY = {"projectionConfirmed": True, "errorUm": 0}


@unittest.skipUnless(
    importlib.util.find_spec("ifcopenshell"), "optional IFC dependency"
)
class EgressProjection(unittest.TestCase):
    def setUp(self):
        import ifcopenshell

        ifcopenshell.get_log()
        self.model = ifcopenshell.file.from_string(STEP)
        self.assertFalse(ifcopenshell.get_log())
        self.space = self.model.by_guid(SPACE)
        self.trace = {"existing": True}

    def measure(self, **changes):
        return egress_projection(self.space, dict(ENTRY, **changes), self.trace)

    def rejected(self, entry=ENTRY):
        with self.assertRaises(ValueError):
            egress_projection(self.space, entry, self.trace)
        self.assertEqual(self.trace, {"existing": True})

    def test_local_span_and_floor_relative_edge(self):
        m = self.model
        expected = {
            "spanUm": {"value": 120000, "error": 1},
            "edgeUm": {"value": 1800000, "error": 1},
        }
        self.assertEqual(self.measure(), expected)
        m[16].Axis, m[16].RefDirection = m[7], m[8]
        self.assertEqual(self.measure(), expected)
        self.assertEqual(
            self.trace["boundsMm"][SPACE],
            ["2850", "3150", "1940", "2060", "500", "2300"],
        )
        self.assertEqual(self.trace["spanAxis"], "localX")
        self.assertEqual(self.trace["edgeAxis"], "localZ")
        self.assertTrue(self.trace["existing"])
        json.dumps(self.trace)
        # Rotate the extrusion itself and put the floor below the origin.
        m[13].Position = m[16]
        m[15].RelativePlacement = m[4]
        m[17].Coordinates = (0.0, 0.0, -2100.0)
        self.assertEqual(self.measure(), expected)
        self.assertEqual(self.trace["boundsMm"][SPACE][-2:], ["-2100", "-300"])
        m[14].XDim, m[14].YDim = 1200.0, 50.0
        self.assertEqual(self.measure()["spanUm"]["value"], 1200000)

    def test_rounding_and_two_face_errors(self):
        m = self.model
        m[2].Precision = 0.0004
        m[14].XDim = 120.0006
        m[13].Depth = 1800.0001
        self.assertEqual(
            self.measure(errorUm=100),
            {
                "spanUm": {"value": 120001, "error": 202},
                "edgeUm": {"value": 1800000, "error": 201},
            },
        )
        self.assertEqual(self.trace["errorUm"], 100)

    def test_metres_and_axis_specific_conversion_errors(self):
        m = self.model
        m[5].Prefix = None
        m[14].XDim, m[14].YDim, m[13].Depth = 0.12, 0.3, 1.8
        m[17].Coordinates = (3.0, 2.0, 0.5)
        self.assertEqual(
            self.measure(),
            {
                "spanUm": {"value": 120000, "error": 3},
                "edgeUm": {"value": 1800000, "error": 3},
            },
        )
        far = float(2**35)
        for coords, affected, unchanged in (
            ((far, 0.0, 0.0), "spanUm", "edgeUm"),
            ((0.0, 0.0, far), "edgeUm", "spanUm"),
        ):
            m[17].Coordinates = coords
            readings = self.measure()
            self.assertGreater(readings[affected]["error"], 3)
            self.assertEqual(readings[unchanged]["error"], 3)

    def test_manifest(self):
        for key, value in ENTRY.items():
            self.rejected({key: value})
        for bad in (False, 1, "true", None):
            self.rejected(dict(ENTRY, projectionConfirmed=bad))
        for bad in (True, -1, 1.0, "1", None, 60000):
            self.rejected(dict(ENTRY, errorUm=bad))
        for key in ("spanUm", "edgeUm", "widthUm"):
            self.rejected({**ENTRY, key: {"value": 42, "error": 0}})

    def test_role_identity_and_geometry(self):
        m = self.model
        for n, field, bad in (
            (10, "ObjectType", "EgressWidth"),
            (10, "PredefinedType", "NOTDEFINED"),
            (10, "CompositionType", "COMPLEX"),
            (10, "GlobalId", "invalid"),
            (11, "Representations", [m[12], m[12]]),
            (12, "Items", [m[13], m[13]]),
            (13, "ExtrudedDirection", m[8]),
            (13, "Depth", 0.0),
            (14, "ProfileType", "CURVE"),
            (14, "Position", m.create_entity("IfcAxis2Placement2D")),
            (14, "XDim", -1.0),
            (14, "YDim", 0.0),
            (15, "PlacementRelTo", m[15]),
            (16, "RefDirection", m[8]),
            (2, "Precision", None),
            (5, "Prefix", "CENTI"),
        ):
            with self.subTest(n=n, field=field):
                original = getattr(m[n], field)
                setattr(m[n], field, bad)
                self.rejected()
                setattr(m[n], field, original)
        m[16].Axis, m[16].RefDirection = m[8], m[7]
        self.rejected()
        m[16].Axis = m[16].RefDirection = None
        m.create_entity("IfcAnnotation", GlobalId=SPACE)
        self.rejected()

    def test_empty_space_only(self):
        m = self.model
        child = m.create_entity("IfcSpace", GlobalId=guid(20))
        for kind in ("IfcRelNests", "IfcRelAggregates"):
            rel = m.create_entity(
                kind, RelatingObject=self.space, RelatedObjects=[child]
            )
            self.rejected()
            m.remove(rel)
        proxy = m.create_entity("IfcBuildingElementProxy", GlobalId=guid(30))
        for kind in (
            "IfcRelContainedInSpatialStructure",
            "IfcRelReferencedInSpatialStructure",
        ):
            rel = m.create_entity(
                kind, RelatingStructure=self.space, RelatedElements=[proxy]
            )
            self.rejected()
            m.remove(rel)


if __name__ == "__main__":
    unittest.main()
