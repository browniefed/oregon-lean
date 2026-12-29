"""Test direct parking sign inventories and absolute panel elevations."""

import importlib.util
import json
import unittest
from pathlib import Path

if __package__:
    from .parking_sign_ifc import sign_panels
else:
    from parking_sign_ifc import sign_panels


MODEL = Path(__file__).parent / "fixtures/building/ada.ifc"


@unittest.skipUnless(
    importlib.util.find_spec("ifcopenshell"), "optional IFC dependency"
)
class ParkingSigns(unittest.TestCase):
    def setUp(self):
        import ifcopenshell

        m = self.model = ifcopenshell.open(str(MODEL))
        self.space = m[10]
        m[100].Name = "R7-8"
        m[110].Name = "R7-8P"
        m[117].Coordinates = (-2500.0, -3100.0, 1000.0)
        self.link = m.create_entity(
            "IfcRelContainedInSpatialStructure",
            GlobalId="0000000000000000000901",
            RelatingStructure=self.space,
            RelatedElements=[m[100], m[110], m[120]],
        )
        self.ids = {"R7-8": m[100].GlobalId, "R7-8P": m[110].GlobalId}
        self.entry = {
            "signPanelsConfirmed": True,
            "signPanels": self.ids,
            "signErrorUm": 25,
        }
        self.trace = {"existing": True}

    def measure(self, **changes):
        return sign_panels(self.space, dict(self.entry, **changes), self.trace)

    def rejected(self, **changes):
        with self.assertRaises(ValueError):
            self.measure(**changes)
        self.assertEqual(self.trace, {"existing": True})

    def test_pair_and_trace(self):
        expected = {
            "basePanel": True,
            "vanPanel": True,
            "chairPanel": False,
            "baseBottomUm": 1524000,
            "vanTopUm": 1400000,
            "signErrorUm": 26,
        }
        self.assertEqual(self.measure(), expected)
        self.assertEqual(self.trace, {"existing": True, "signPanels": self.ids})
        json.dumps(self.trace)
        self.link.RelatedElements = list(reversed(self.link.RelatedElements))
        self.assertEqual(self.measure(), expected)
        # Preserve the readings even when the order is reversed.
        self.model[113].Depth = 600.0
        self.assertEqual(self.measure()["vanTopUm"], 1600000)

    def test_world_frame_and_solid_offset(self):
        m = self.model
        m[17].Coordinates = (0.0, 100.0, 250.0)
        m[16].Axis, m[16].RefDirection = m[7], m[8]
        m[105].PlacementRelTo = m[115].PlacementRelTo = m[15]
        m[113].Position = m[126]  # Additional -100 mm in the solid frame.
        result = self.measure()
        self.assertEqual(result["vanTopUm"], 1550000)
        self.assertEqual(result["baseBottomUm"], 1774000)

    def test_metres_and_precision(self):
        m = self.model
        m[5].Prefix = None
        m[107].Coordinates = (0.0, 0.0, 1.524)
        m[117].Coordinates = (0.0, 0.0, 1.0)
        m[113].Depth = 0.4
        m[2].Precision = 0.0000025
        result = self.measure(signErrorUm=0)
        self.assertEqual(result["baseBottomUm"], 1524000)
        self.assertEqual(result["vanTopUm"], 1400000)
        self.assertEqual(result["signErrorUm"], 3)

    def test_precision_and_conversion_add_to_survey_error(self):
        self.model[2].Precision = 0.001
        # One micrometre of declared precision plus conversion uncertainty.
        self.assertEqual(self.measure()["signErrorUm"], 27)
        self.model[107].Coordinates = (0.0, 0.0, float(2**44))
        self.assertGreater(self.measure()["signErrorUm"], 27)

    def test_present_and_absent_subsets(self):
        m = self.model
        chair = m.create_entity(
            "IfcBuildingElementProxy",
            GlobalId="0000000000000000000130",
            Name="OR7-8c",
            ObjectType="ParkingSign",
            ObjectPlacement=m[125],
            Representation=m[121],
            PredefinedType="USERDEFINED",
        )
        for mask in range(8):
            with self.subTest(mask=mask):
                panels = [
                    obj
                    for bit, obj in enumerate((m[100], m[110], chair))
                    if mask & (1 << bit)
                ]
                self.link.RelatedElements = [m[30], *panels]
                result = self.measure(signPanels={p.Name: p.GlobalId for p in panels})
                expected = {
                    "basePanel": bool(mask & 1),
                    "vanPanel": bool(mask & 2),
                    "chairPanel": bool(mask & 4),
                }
                if mask & 3 == 3:
                    expected.update(
                        baseBottomUm=1524000, vanTopUm=1400000, signErrorUm=26
                    )
                self.assertEqual(result, expected)

    def test_manifest(self):
        for key in list(self.entry):
            original = self.entry.pop(key)
            self.rejected()
            self.entry[key] = original
        for value in (None, False, 1, "true"):
            self.rejected(signPanelsConfirmed=value)
        for value in (None, True, -1, 1.0, "0"):
            self.rejected(signErrorUm=value)
        base, van = self.ids.values()
        for ids in (
            None,
            [],
            {},
            {"R7-8": base},
            {"R7-8": van, "R7-8P": base},
            {"R7-8": base, "R7-8P": base},
            {"R7-8": [], "R7-8P": van},
            {**self.ids, "other": self.model[30].GlobalId},
            {**self.ids, "OR7-8c": self.model[30].GlobalId},
        ):
            with self.subTest(ids=ids):
                self.rejected(signPanels=ids)
        self.rejected(vanTopUm=0)
        self.rejected(basePanel=True)

    def test_wrong_subject_and_roles(self):
        m = self.model
        for obj in (m[40], m[100]):
            with self.assertRaises(ValueError):
                sign_panels(obj, self.entry, {})
        for field, value in (
            ("Name", "R7-8"),
            ("Name", "Unknown"),
            ("ObjectType", "Other"),
            ("PredefinedType", "NOTDEFINED"),
        ):
            original = getattr(m[110], field)
            setattr(m[110], field, value)
            self.rejected()
            setattr(m[110], field, original)
        m[120].ObjectType = "ParkingSign"
        self.rejected()

    def test_duplicate_ids_and_ambiguous_containment(self):
        m = self.model
        self.link.RelatedElements = [m[100], m[110], m[100]]
        self.rejected()
        self.link.RelatedElements = [m[100], m[110]]
        for kind in (
            "IfcRelContainedInSpatialStructure",
            "IfcRelReferencedInSpatialStructure",
        ):
            link = m.create_entity(
                kind, RelatingStructure=m[20], RelatedElements=[m[100]]
            )
            self.rejected()
            m.remove(link)
        m[30].GlobalId = m[100].GlobalId
        self.rejected()

    def test_non_direct_panels(self):
        m = self.model
        self.link.RelatingStructure = m[20]
        self.rejected()
        m.create_entity(
            "IfcRelReferencedInSpatialStructure",
            RelatingStructure=self.space,
            RelatedElements=[m[100]],
        )
        self.rejected(signPanels={})

    def test_invalid_elevations(self):
        m = self.model
        for point, z in ((107, -1.0), (107, 0.0001), (117, -401.0), (117, 0.0001)):
            original = m[point].Coordinates
            m[point].Coordinates = (0.0, 0.0, z)
            self.rejected()
            m[point].Coordinates = original
        m[107].Coordinates = (0.0, 0.0, 0.0)
        m[117].Coordinates = (0.0, 0.0, -400.0)
        result = self.measure()
        self.assertEqual((result["baseBottomUm"], result["vanTopUm"]), (0, 0))

    def test_unsupported_directions(self):
        m = self.model
        m[116].Axis, m[116].RefDirection = m[7], m[8]
        m[8].DirectionRatios = (1.0, 1.0, 0.0)
        self.rejected()
        m[8].DirectionRatios = (1.0, 0.0, 0.0)
        m[7].DirectionRatios = (0.0, 0.0, -1.0)
        self.rejected()

    def test_unsupported_geometry_even_without_a_pair(self):
        m = self.model
        self.link.RelatedElements = [m[110]]
        m[110].Name = "OR7-8c"
        self.entry["signPanels"] = {"OR7-8c": m[110].GlobalId}
        for number, field, value in (
            (110, "Representation", None),
            (112, "Items", [m[103], m[113]]),
            (113, "ExtrudedDirection", m[8]),
            (113, "Depth", 0.0),
            (114, "ProfileType", "CURVE"),
            (115, "PlacementRelTo", m[115]),
            (116, "Axis", m[8]),
            (116, "RefDirection", m[8]),
            (2, "Precision", None),
            (5, "Prefix", "CENTI"),
            (6, "Coordinates", (0.0, 0.0, 50.0)),
        ):
            with self.subTest(field=field):
                original = getattr(m[number], field)
                setattr(m[number], field, value)
                self.rejected()
                setattr(m[number], field, original)


if __name__ == "__main__":
    unittest.main()
