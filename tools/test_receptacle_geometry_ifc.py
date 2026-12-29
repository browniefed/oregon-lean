"""Direct tests for reviewed dwelling survey bodies and physical outlet inventories."""

import hashlib
import importlib.util
import json
import unittest
from fractions import Fraction
from pathlib import Path

from building_ifc import DISCIPLINES, box
from receptacle_geometry_ifc import measure

MODEL = Path(__file__).parent / "fixtures" / "building" / "receptacle-geometry.ifc"
A, B, EMPTY, DECK, PORCH, BLOCKED, WALL = (f"{i:022}" for i in range(20, 81, 10))
IN_A, IN_B, LOW, HIGH, INACCESSIBLE = (f"{i:022}" for i in (120, 130, 150, 160, 170))


@unittest.skipUnless(
    importlib.util.find_spec("ifcopenshell"), "optional IFC dependency"
)
class ReceptacleGeometry(unittest.TestCase):
    def setUp(self):
        import ifcopenshell

        manifest = json.loads(MODEL.with_suffix(".json").read_text())
        self.assertEqual(
            manifest["sha256"], hashlib.sha256(MODEL.read_bytes()).hexdigest()
        )
        self.assertIs(manifest["coverageConfirmed"], True)
        self.assertEqual(set(manifest["disciplines"]), DISCIPLINES)
        self.entries = manifest["receptacleGeometry"]
        ifcopenshell.get_log()
        self.model = ifcopenshell.open(str(MODEL))
        self.assertFalse(ifcopenshell.get_log())
        self.assertEqual(self.model.schema, "IFC4")
        (project,) = self.model.by_type("IfcProject")
        (unit,) = project.UnitsInContext.Units
        self.assertEqual((unit.Name, unit.Prefix), ("METRE", "MILLI"))
        (self.context,) = project.RepresentationContexts
        self.products = {p.GlobalId: p for p in self.model.by_type("IfcProduct")}
        self.boxes = {
            p.GlobalId: box(p, 1000, self.context)
            for p in self.model.by_type("IfcElement")
        }

    def read(self, entries=None, surveyed=True):
        return measure(
            self.entries if entries is None else entries,
            self.products,
            self.boxes,
            surveyed,
            1000,
            self.context,
        )

    def rejected(self, guid, problem="", entry=None, surveyed=True):
        pair, details = self.read(
            {guid: self.entries[guid] if entry is None else entry}, surveyed
        )
        self.assertIn(problem, details[guid]["problem"])
        self.assertEqual(len(pair), 2)
        for fact in pair:
            self.assertIs(fact["coverageConfirmed"], False)
            self.assertEqual(fact["receptacleReview"], {})
            self.assertIsNone(fact["uncertainty"])
        return pair

    def record(self, guid):
        pair, details = self.read({guid: self.entries[guid]})
        self.assertNotIn("problem", details[guid])
        return pair[0]["receptacleReview"]

    @unittest.skipUnless(importlib.util.find_spec("pytest"), "EXPRESS needs pytest")
    def test_express(self):
        import ifcopenshell.validate

        logger = ifcopenshell.validate.json_logger()
        ifcopenshell.validate.validate(self.model, logger, express_rules=True)
        self.assertEqual(logger.statements, [])

    def test_fixture(self):
        facts, details = self.read()
        self.assertEqual(len(facts), 12)
        self.assertEqual(set(details), set(self.entries))
        self.assertFalse(self.boxes.keys() & self.entries.keys())
        for i, guid in enumerate(sorted(self.entries)):
            pair = facts[2 * i : 2 * i + 2]
            a = self.entries[guid]
            alcove = guid in (A, B, EMPTY)
            rules = (
                ["receptacleAlcove", "receptacleHallway"]
                if alcove
                else ["receptacleOutdoor", "receptacleHeight"]
            )
            self.assertEqual([f["rule"] for f in pair], rules)
            expected = {
                k: a[k]
                for k in (
                    "subject",
                    "recordRef",
                    "recordConfirmed",
                    "inventoryConfirmed",
                    "dwellingUnit",
                )
            }
            if alcove:
                # A is quarter-turned, B's receptacle is counted in the hallway.
                expected.update(
                    adjoins="hallway",
                    returnsToCommonWall=True,
                    hallwayIndependent=guid != B,
                    alcoveReceptacle=guid != EMPTY,
                    alcoveDepthUm={"value": 750000, "error": 500},
                    alcoveLengthUm={"value": 1100000, "error": 1000},
                )
            else:
                expected.update(
                    space=a["space"],
                    grade=a["grade"],
                    areaMm2={"value": 2640000, "error": 2301},
                    gapUm={"value": 50000, "error": 1000},
                    accessibleReceptacle=guid != BLOCKED,
                )
                if guid == PORCH:
                    expected["projectionUm"] = {"value": 1250000, "error": 1500}
                if guid != BLOCKED:
                    expected["receptacleHeightUm"] = {
                        "value": 1200000 if guid == DECK else 2100000,
                        "error": 1500,
                    }
                self.assertEqual(details[guid]["walkingSurfaceUm"], "250000")
            for fact in pair:
                self.assertEqual(fact["subject"], guid)
                self.assertEqual(fact["unit"], "determination")
                self.assertEqual(fact["edition"], "2026 OESC")
                self.assertEqual(fact["evidenceRef"], a["source"])
                for flag in (
                    "scopeConfirmed",
                    "exceptionsCleared",
                    "coverageConfirmed",
                ):
                    self.assertIs(fact[flag], True)
                self.assertEqual(fact["receptacleReview"], expected)
        self.assertEqual(
            details[BLOCKED]["outletCentersAboveBaseUm"], {INACCESSIBLE: "900000"}
        )
        json.dumps([facts, details])

    def test_uncertainty(self):
        # Full spans just above the two customary thresholds still straddle them.
        profile = self.products[A].Representation.Representations[0].Items[0].SweptArea
        profile.XDim, profile.YDim = 914.4005, 609.6005
        self.entries[A]["errors"].update(lengthUm=0, depthUm=2)
        r = self.record(A)
        self.assertEqual(r["alcoveLengthUm"], {"value": 914400, "error": 1})
        self.assertEqual(r["alcoveDepthUm"], {"value": 609600, "error": 3})

        # At 1900000 mm², both dimension errors and their product matter.
        profile = (
            self.products[DECK].Representation.Representations[0].Items[0].SweptArea
        )
        profile.XDim, profile.YDim = 1520.0005, 1250.0
        self.entries[DECK]["errors"].update(lengthUm=1000, depthUm=1000)
        r = self.record(DECK)
        self.assertEqual(r["areaMm2"], {"value": 1900000, "error": 2772})
        self.assertEqual(r["gapUm"], {"value": 25000, "error": 1000})

        # A half-micrometre centre and a fractional wall face widen independent readings.
        x, y, _, t, w, d, h = self.boxes[HIGH]
        self.boxes[HIGH] = (x, y, 250000 + 1981200 - 60000, t, w, d, h + 1)
        x, y, *rest = self.boxes[WALL]
        self.boxes[WALL] = (x, y - 51600 - Fraction(1, 2), *rest)
        self.entries[PORCH]["errors"].update(gapUm=0, receptacleHeightUm=0)
        r = self.record(PORCH)
        self.assertEqual(r["gapUm"], {"value": 101600, "error": 1})
        self.assertEqual(r["projectionUm"], {"value": 1301600, "error": 501})
        self.assertEqual(r["receptacleHeightUm"], {"value": 1981200, "error": 1})

    def test_review_inputs(self):
        for surveyed in (False, 1):
            self.rejected(A, "complete model", surveyed=surveyed)
        for guid in (A, DECK, PORCH, BLOCKED):
            a = self.entries[guid]
            for k in a.keys() - {"subject"}:
                with self.subTest(guid=guid, missing=k):
                    self.rejected(guid, entry={j: v for j, v in a.items() if j != k})
                if a[k] is True:
                    with self.subTest(guid=guid, key=k):
                        self.rejected(guid, entry={**a, k: 1})
            for key in (
                "alcoveReceptacle",
                "areaMm2",
                "gapUm",
                "accessibleReceptacle",
                "receptacleHeightUm",
                "projectionUm",
                "alcoveDepthUm",
                "uncertainty",
            ):
                self.rejected(guid, "unsupported", entry={**a, key: 1})
            for bad in (
                None,
                {},
                {**a["errors"], "foo": 1},
                *({**a["errors"], "locationUm": e} for e in (True, -1, 0.5)),
            ):
                self.rejected(guid, "absolute errors", entry=dict(a, errors=bad))
        for key, value in (
            ("recordRef", " "),
            ("edition", "2023 OESC"),
            ("source", []),
            ("adjoins", "kitchen"),
            ("hallwayIndependent", "yes"),
        ):
            self.rejected(A, entry={**self.entries[A], key: value})
        pair = self.rejected(A, entry=dict(self.entries[A], scopeConfirmed=[]))
        self.assertIsNone(pair[0]["scopeConfirmed"])
        self.entries[DECK].update(space="balcony")
        self.rejected(DECK, "omit grade")
        del self.entries[DECK]["grade"]
        self.assertNotIn("grade", self.record(DECK))
        self.assertNotIn("projectionUm", self.record(DECK))

    def test_physical_inventory(self):
        for ids in ([], [IN_A, IN_A], [WALL], [LOW], [None], "unknown"):
            self.rejected(A, entry=dict(self.entries[A], outlets=ids))
        self.rejected(
            DECK,
            "accessible outlets",
            entry=dict(self.entries[DECK], accessibleOutlets=[HIGH]),
        )
        self.entries[EMPTY]["outlets"] = [IN_A]
        facts, details = self.read()
        for guid in (A, EMPTY):
            self.assertIn("one survey", details[guid]["problem"])
        self.assertEqual(
            {f["subject"] for f in facts if not f["coverageConfirmed"]}, {A, EMPTY}
        )
        self.products[IN_A].PredefinedType = "DATAOUTLET"
        self.rejected(A, "power outlet")
        self.products[IN_A].PredefinedType = "POWEROUTLET"
        self.products[IN_A].ContainedInStructure[0].RelatingStructure = self.products[B]
        self.rejected(A, "contained")
        self.rejected(B, "outside")
        del self.boxes[IN_A]
        self.rejected(EMPTY, "measurable")

    def test_lowest_accessible_center(self):
        # Move the lower physical outlet onto the porch, keeping containment
        # and the complete inventory in agreement with the move.
        outlet = self.products[LOW]
        outlet.ObjectPlacement.PlacementRelTo = self.products[PORCH].ObjectPlacement
        outlet.ObjectPlacement.RelativePlacement.Location.Coordinates = (
            -400.0,
            -500.0,
            1140.0,
        )
        outlet.ContainedInStructure[0].RelatingStructure = self.products[PORCH]
        self.boxes[LOW] = box(outlet, 1000, self.context)
        a = self.entries[PORCH]
        a["outlets"].append(LOW)
        self.assertEqual(self.record(PORCH)["receptacleHeightUm"]["value"], 2100000)
        a["accessibleOutlets"].append(LOW)
        self.assertEqual(self.record(PORCH)["receptacleHeightUm"]["value"], 1200000)

    def test_location_uncertainty(self):
        # For an otherwise empty volume, even an omitted outlet just OUTSIDE
        # the footprint can preclude a reliable absence finding.
        x, y, z, _, w, _, h = box(self.products[EMPTY], 1000, self.context)
        _, _, _, t, ow, od, oh = self.boxes[LOW]
        for margin in (-2000, 0, 2000):
            self.boxes[LOW] = (x + (w + ow) / 2 + margin, y, z + 500000, t, ow, od, oh)
            self.rejected(EMPTY, "boundary")
        self.boxes[LOW] = (x + (w + ow) / 2 + 2001, y, z + 500000, t, ow, od, oh)
        self.assertIs(self.record(EMPTY)["alcoveReceptacle"], False)
        for dz in (2000, h - oh - 2000):
            self.boxes[LOW] = (x, y, z + dz, t, ow, od, oh)
            self.rejected(EMPTY, "boundary")
        self.boxes[LOW] = (x, y, z + 500000, t, ow, od, oh)
        self.rejected(EMPTY, "contained")

    def test_unsupported_shapes_and_roles(self):
        self.products[A].ObjectType = "Hallway"
        self.rejected(A, "survey role")
        self.products[B].Representation.Representations[0].RepresentationType = "Brep"
        self.rejected(B, "unsupported body")
        self.products[EMPTY].ObjectPlacement.RelativePlacement.Axis = self.model.by_id(
            9
        )
        self.rejected(EMPTY, "tilted")
        self.rejected(
            DECK, "dwelling wall", entry=dict(self.entries[DECK], dwellingWall=LOW)
        )
        saved = self.boxes[WALL]
        for index, value in (
            (0, 5000000),
            (1, 4310000),
            (2, 250001),
            (4, 1000000),
            (3, 1),
        ):
            changed = list(saved)
            changed[index] = value
            self.boxes[WALL] = tuple(changed)
            self.rejected(DECK, "full -Y")
        self.boxes[WALL] = saved
        opening = self.model.create_entity("IfcOpeningElement", GlobalId=f"{800:022}")
        self.model.create_entity(
            "IfcRelVoidsElement",
            GlobalId=f"{801:022}",
            RelatingBuildingElement=self.products[WALL],
            RelatedOpeningElement=opening,
        )
        self.rejected(DECK, "uncut")

    def test_competing_wall(self):
        key = f"{802:022}"
        self.products[key] = self.model.create_entity("IfcWall", GlobalId=key)
        # A second face between the declared wall and the deck.
        self.boxes[key] = (0, 4375000, 0, 0, 2000000, 20000, 3000000)
        self.rejected(DECK, "competing wall")
        self.boxes[key] = (0, 0, 0, 0, 2000000, 20000, 3000000)
        self.rejected(B, "competing wall")

    def test_interface(self):
        self.assertEqual(self.read({}), ([], {}))
        with self.assertRaisesRegex(ValueError, "unknown space"):
            self.read({"missing": {}})
        for entry in ([], {}, {"subject": "hvacReplacement"}):
            with self.assertRaisesRegex(ValueError, "alcove or outdoorSpace"):
                self.read({A: entry})
        self.rejected(WALL, "survey role", entry=self.entries[A])


if __name__ == "__main__":
    unittest.main()
