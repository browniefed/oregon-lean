"""Verify the surveyed grade datum, roof features and the maximum dimension."""

import importlib.util
import json
import unittest
from pathlib import Path

from aerial_height_ifc import roof_height

MODEL = Path(__file__).parent / "fixtures/building/aerial.ifc"


@unittest.skipUnless(
    importlib.util.find_spec("ifcopenshell"), "optional IFC dependency"
)
class Height(unittest.TestCase):
    def setUp(self):
        import ifcopenshell

        packet = json.loads(MODEL.with_suffix(".json").read_text())
        guid, self.entry = next(iter(packet["aerialReviews"].items()))
        self.model = ifcopenshell.open(str(MODEL))
        self.building = self.model.by_guid(guid)
        self.markers = [self.model.by_guid(i) for i in self.entry["heightSurveys"]]

    def measure(self):
        return roof_height(self.building, self.entry, {})

    def test_maximum(self):
        self.assertEqual(self.measure(), {"value": 10000000, "error": 251})
        self.entry["heightSurveys"].reverse()
        self.assertEqual(self.measure()["value"], 10000000)
        self.model[5].Prefix = None
        self.assertEqual(self.measure()["value"], 10000000000)

    def test_incomplete(self):
        for key in ("heightErrorUm", "heightSurveys", "gradeAndFeaturesConfirmed"):
            original = self.entry.pop(key)
            with self.assertRaises(ValueError):
                self.measure()
            self.entry[key] = original
        for value in (-1, True, 0.1):
            self.entry["heightErrorUm"] = value
            with self.assertRaises(ValueError):
                self.measure()

    def test_inventory(self):
        ids = self.entry["heightSurveys"]
        for invalid in (ids[:-1], ids + [ids[0]], ids[1:] + ["other"]):
            self.entry["heightSurveys"] = invalid
            with self.assertRaises(ValueError):
                self.measure()
        self.entry["heightSurveys"] = ids
        self.markers[0].Name = "Ridge"
        with self.assertRaises(ValueError):
            self.measure()

    def test_common_datum_and_vertical(self):
        line = self.markers[-1].Representation.Representations[0].Items[0]
        a, _ = line.Points
        for change in (
            (2000.0, 0.0, -999.0),
            (2100.0, 0.0, -1000.0),
            (2000.0, 0.0, 9200.0),
        ):
            a.Coordinates = change
            with self.assertRaises(ValueError):
                self.measure()

    def test_context(self):
        self.model[2].Precision = None
        with self.assertRaises(ValueError):
            self.measure()
