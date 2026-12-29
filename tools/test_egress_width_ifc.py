"""Reviewed IFC4 clear width prism, independent of the capacity comparison."""

import importlib.util
import json
import unittest

if __package__:
    from .egress_width_ifc import egress_width
    from .test_egress_volume_ifc import SPACE, guid
    from .test_egress_volume_ifc import STEP as VOLUME_STEP
else:
    from egress_width_ifc import egress_width
    from test_egress_volume_ifc import SPACE, guid
    from test_egress_volume_ifc import STEP as VOLUME_STEP


STEP = (
    VOLUME_STEP.partition("#20=")[0]
    .replace("EgressVolume", "EgressWidth")
    .replace("6000.,4000.", "1200.,300.")
    + f"#40=IFCRELAGGREGATES('{guid(40)}',$,$,$,#1,(#10));\n"
    + "ENDSEC;\nEND-ISO-10303-21;\n"
)
ENTRY = {"widthConfirmed": True, "errorUm": 0}


@unittest.skipUnless(
    importlib.util.find_spec("ifcopenshell"), "optional IFC dependency"
)
class EgressWidth(unittest.TestCase):
    def setUp(self):
        import ifcopenshell

        ifcopenshell.get_log()
        self.model = ifcopenshell.file.from_string(STEP)
        self.assertFalse(ifcopenshell.get_log())
        self.space = self.model.by_guid(SPACE)
        self.trace = {"existing": True}

    def measure(self, **changes):
        return egress_width(self.space, dict(ENTRY, **changes), self.trace)

    def rejected(self, entry=ENTRY):
        with self.assertRaises(ValueError):
            egress_width(self.space, entry, self.trace)
        self.assertEqual(self.trace, {"existing": True})

    def test_local_width_after_rotation(self):
        m = self.model
        expected = {"clearWidthUm": {"value": 1200000, "error": 1}}
        self.assertEqual(self.measure(), expected)
        m[16].Axis, m[16].RefDirection = m[7], m[8]
        self.assertEqual(self.measure(), expected)
        self.assertEqual(
            self.trace["boundsMm"][SPACE],
            ["2850", "3150", "1400", "2600", "500", "3100"],
        )
        self.assertTrue(self.trace["existing"])
        json.dumps(self.trace)
        m[13].Position = m[16]
        m[15].RelativePlacement = m[4]
        self.assertEqual(self.measure(), expected)

    def test_precision_rounding_and_face_error(self):
        m = self.model
        m[14].XDim = 1200.0006
        m[2].Precision = 0.0004
        self.assertEqual(
            self.measure(errorUm=100)["clearWidthUm"], {"value": 1200001, "error": 202}
        )
        self.assertEqual(self.trace["errorUm"], 100)
        m[5].Prefix = None
        m[14].XDim = 1.2
        m[2].Precision = 1e-6
        self.assertEqual(self.measure()["clearWidthUm"], {"value": 1200000, "error": 3})
        m[17].Coordinates = (float(2**35), 0.0, 0.0)
        self.assertGreater(self.measure()["clearWidthUm"]["error"], 3)

    def test_manifest(self):
        for key, value in ENTRY.items():
            self.rejected({key: value})
        for bad in (1, False, "true", None):
            self.rejected(dict(ENTRY, widthConfirmed=bad))
        for bad in (True, -1, 1.0, "1", None, 150000):
            self.rejected(dict(ENTRY, errorUm=bad))
        for key in ("clearWidthUm", "widthUm"):
            self.rejected({**ENTRY, key: {"value": 42, "error": 0}})

    def test_nonfinite_step_geometry(self):
        import ifcopenshell

        for token in ("1200.", "3000.", "2600.", "1.E-6"):
            with self.subTest(token=token):
                model = ifcopenshell.file.from_string(STEP.replace(token, "1.E+309"))
                self.space = model.by_guid(SPACE)
                self.rejected()

    def test_invalid_role_and_geometry(self):
        m = self.model
        for n, field, bad in (
            (10, "ObjectType", "EgressVolume"),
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
        m.create_entity("IfcAnnotation", GlobalId=SPACE)
        self.rejected()

    def test_no_parts_or_other_geometry(self):
        m = self.model
        child = m.create_entity("IfcSpace", GlobalId=guid(20))
        for kind in ("IfcRelNests", "IfcRelAggregates"):
            rel = m.create_entity(
                kind, RelatingObject=self.space, RelatedObjects=[child]
            )
            self.rejected()
            m.remove(rel)
        m.create_entity(
            "IfcRelContainedInSpatialStructure",
            RelatingStructure=self.space,
            RelatedElements=[m.create_entity("IfcBuildingElementProxy")],
        )
        self.rejected()


if __name__ == "__main__":
    unittest.main()
