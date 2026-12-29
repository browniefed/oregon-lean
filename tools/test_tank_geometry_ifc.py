"""Direct tests of the 2026 OPSC tank survey, independent of Lean dispatch."""

import hashlib
import importlib.util
import json
import unittest
from fractions import Fraction
from pathlib import Path

from building_ifc import DISCIPLINES, box, rotate
from tank_geometry_ifc import CONFIRMATIONS, _reading, measure

MODEL = Path(__file__).parent / "fixtures" / "building" / "tank-geometry.ifc"
A, UPPER, LOWER, CONTROLS, B, UPPER_B, LOWER_B, CONTROLS_B = (
    f"{n:022}" for n in range(20, 91, 10)
)
RULES = ["tankUpperStrap", "tankLowerStrap", "tankControlGap"]


class SurveyCase(unittest.TestCase):
    def setUp(self):
        self.manifest = json.loads(MODEL.with_suffix(".json").read_text())
        self.entries = self.manifest["tankGeometry"]
        self.products = {A: None, B: None}
        self.boxes = {}

    def rejected(self, problem, *, entry=None, boxes=None, surveyed=True):
        facts, details = measure(
            {A: self.entries[A] if entry is None else entry},
            self.products,
            self.boxes if boxes is None else boxes,
            surveyed,
        )
        self.assertIn(problem, details[A]["problem"])
        self.assertEqual([f["rule"] for f in facts], RULES)
        for fact in facts:
            self.assertIs(fact["coverageConfirmed"], False)
            self.assertEqual(fact["plumbingSafetyReview"], {})
            self.assertIsNone(fact["uncertainty"])
        return facts


class TankManifest(SurveyCase):
    def test_interface(self):
        self.assertEqual(measure({}, {}, {}, True), ([], {}))
        with self.assertRaisesRegex(ValueError, "unknown tank"):
            measure({"unknown": {}}, self.products, {}, True)
        with self.assertRaisesRegex(ValueError, "tank records"):
            measure({A: []}, self.products, {}, True)
        self.assertEqual(
            self.manifest["sha256"], hashlib.sha256(MODEL.read_bytes()).hexdigest()
        )
        self.assertIs(self.manifest["coverageConfirmed"], True)
        self.assertEqual(set(self.manifest["disciplines"]), DISCIPLINES)

    def test_required_evidence(self):
        for surveyed in (False, 1, None):
            self.rejected("complete model", surveyed=surveyed)
        entry = self.entries[A]
        for key in entry:
            with self.subTest(missing=key):
                self.rejected(
                    "verify"
                    if key not in ("upperStrap", "lowerStrap", "controls")
                    else "distinct",
                    entry={k: v for k, v in entry.items() if k != key},
                )
        for key in CONFIRMATIONS:
            for value in (False, 1, "true"):
                with self.subTest(key=key, value=value):
                    self.rejected(key, entry={**entry, key: value})
        facts = self.rejected("scopeConfirmed", entry=dict(entry, scopeConfirmed=[]))
        self.assertIsNone(facts[0]["scopeConfirmed"])
        for key, value in (
            ("edition", "2023 OPSC"),
            ("service", "instantaneous"),
            ("restraint", "anchor"),
            ("recordRef", " "),
            ("source", []),
            ("unitBasis", "mm"),
            ("dwelling", "unknown"),
            ("seismicCategory", "D3"),
        ):
            with self.subTest(key=key):
                self.rejected("tank survey", entry={**entry, key: value})

    def test_measurement_boundary(self):
        entry = self.entries[A]
        for key in (
            *entry["errors"],
            "uncertainty",
            "resistanceVerified",
            "baseOffset",
        ):
            with self.subTest(key=key):
                self.rejected("unsupported", entry={**entry, key: 1})
        for errors in (
            [],
            {},
            {"upperUm": 500},
            {**entry["errors"], "other": 0},
            {**entry["errors"], "tankHeightUm": -1},
            {**entry["errors"], "upperUm": 0.5},
            {**entry["errors"], "controlsGapUm": True},
        ):
            with self.subTest(errors=errors):
                self.rejected("absolute errors", entry=dict(entry, errors=errors))

    def test_unique_assignments(self):
        for key in (A, LOWER, CONTROLS, [], " "):
            self.rejected("distinct", entry=dict(self.entries[A], upperStrap=key))
        for role in ("upperStrap", "lowerStrap", "controls"):
            with self.subTest(role=role):
                entries = {
                    A: self.entries[A],
                    B: {**self.entries[B], role: self.entries[A][role]},
                }
                facts, details = measure(entries, self.products, {}, True)
                self.assertTrue(
                    all("one tank" in d["problem"] for d in details.values())
                )
                self.assertFalse(any(f["coverageConfirmed"] for f in facts))

    def test_outward_rounding(self):
        for lo, hi, center, radius in (
            (1, 1, 1, 0),
            (Fraction(3, 2), Fraction(3, 2), 1, 1),
            (2, 5, 3, 2),
            (Fraction(7, 4), Fraction(9, 2), 3, 2),
            (10**20, 10**20 + 3, 10**20 + 1, 2),
        ):
            with self.subTest(lo=lo, hi=hi):
                self.assertEqual(
                    _reading(lo, hi, 7), {"value": center, "error": radius + 7}
                )


@unittest.skipUnless(
    importlib.util.find_spec("ifcopenshell"), "optional IFC dependency"
)
class TankGeometry(SurveyCase):
    def setUp(self):
        super().setUp()
        import ifcopenshell

        ifcopenshell.get_log()
        self.model = ifcopenshell.open(str(MODEL))
        self.assertFalse(ifcopenshell.get_log())
        self.assertEqual(self.model.schema, "IFC4")
        (project,) = self.model.by_type("IfcProject")
        (unit,) = project.UnitsInContext.Units
        self.assertEqual((unit.Name, unit.Prefix), ("METRE", "MILLI"))
        (context,) = project.RepresentationContexts
        self.context = context
        self.products = {p.GlobalId: p for p in self.model.by_type("IfcProduct")}
        self.boxes = {
            p.GlobalId: box(p, 1000, context) for p in self.model.by_type("IfcElement")
        }

    @unittest.skipUnless(importlib.util.find_spec("pytest"), "EXPRESS needs pytest")
    def test_express(self):
        import ifcopenshell.validate

        logger = ifcopenshell.validate.json_logger()
        ifcopenshell.validate.validate(self.model, logger, express_rules=True)
        self.assertEqual(logger.statements, [])

    def test_fixture(self):
        facts, details = measure(self.entries, self.products, self.boxes, True)
        self.assertEqual(len(facts), 6)
        self.assertEqual(set(details), {A, B})
        # A satisfies all three checks. B's straps lie in the middle third
        # and its control clearance is short, even with survey uncertainty.
        for guid, group, basis, dwelling, category, base, upper, lower, gap in (
            (
                A,
                facts[:3],
                "US",
                "oneOrTwoFamily",
                "D1",
                150000,
                1200000,
                360000,
                140000,
            ),
            (B, facts[3:], "SI", "townhouse", "C", -100000, 900000, 600000, 80000),
        ):
            self.assertEqual([f["rule"] for f in group], RULES)
            entry = self.entries[guid]
            for fact in group:
                self.assertEqual(fact["subject"], guid)
                self.assertEqual(fact["unit"], "determination")
                self.assertEqual(fact["edition"], "2026 OPSC")
                self.assertEqual(fact["evidenceRef"], entry["source"])
                self.assertIs(fact["coverageConfirmed"], True)
                self.assertIs(fact["scopeConfirmed"], True)
                self.assertIs(fact["exceptionsCleared"], True)
                self.assertEqual(
                    fact["plumbingSafetyReview"],
                    {
                        "recordRef": entry["recordRef"],
                        "recordConfirmed": True,
                        "inventoryConfirmed": True,
                        "service": "storageHeater",
                        "restraint": "straps",
                        "dwelling": dwelling,
                        "seismicCategory": category,
                        "unitBasis": basis,
                        "tankHeightUm": {"value": 1500000, "error": 1000},
                        "upperUm": {"value": upper, "error": 20500},
                        "lowerUm": {"value": lower, "error": 20500},
                        "controlsGapUm": {"value": gap, "error": 1000},
                    },
                )
            trace = details[guid]
            self.assertEqual(trace["tankBaseUm"], str(base))
            self.assertEqual(trace["tankTopUm"], str(base + 1500000))
            self.assertEqual(
                trace["edgesAboveBaseUm"]["controls"][1], str(lower - 20000 - gap)
            )
            self.assertEqual(trace["references"]["controls"], entry["controls"])
        json.dumps([facts, details])

    def test_fractional_edges(self):
        half = Fraction(1, 2)
        x, y, z, t, w, d, h = self.boxes[LOWER]
        self.boxes[LOWER] = (x, y, z + half, t, w, d, h + half)
        self.boxes[A] = (*self.boxes[A][:6], 1500000 + half)
        facts, details = measure(self.entries, self.products, self.boxes, True)
        record = facts[0]["plumbingSafetyReview"]
        self.assertEqual(record["tankHeightUm"], {"value": 1500000, "error": 1001})
        self.assertEqual(record["lowerUm"], {"value": 360000, "error": 20501})
        self.assertEqual(record["controlsGapUm"], {"value": 140000, "error": 1001})
        self.assertEqual(details[A]["lowerUm"], "1440003/4")
        self.assertEqual(details[A]["controlsGapUm"], "280001/2")

    def test_roles(self):
        for key in (A, UPPER, LOWER, CONTROLS):
            with self.subTest(missing=key):
                self.rejected(
                    "measurable",
                    boxes={k: v for k, v in self.boxes.items() if k != key},
                )
            obj = self.products[key]
            original = obj.ObjectType
            obj.ObjectType = "Unrelated"
            self.rejected("identity and role")
            obj.ObjectType = original
        self.rejected("measurable", entry=dict(self.entries[A], controls="missing"))
        self.rejected(
            "identity and role",
            entry=dict(self.entries[A], upperStrap=LOWER, lowerStrap=UPPER),
        )
        self.rejected(
            "relative to its tank", entry=dict(self.entries[A], upperStrap=UPPER_B)
        )
        self.products[A].PredefinedType = "EXPANSION"
        facts, details = measure(self.entries, self.products, self.boxes, True)
        self.assertIn("identity and role", details[A]["problem"])
        self.assertNotIn("problem", details[B])
        self.assertEqual(
            [f["coverageConfirmed"] for f in facts], [False] * 3 + [True] * 3
        )

    def test_cut_solid(self):
        opening = self.model.create_entity("IfcOpeningElement", GlobalId=f"{101:022}")
        self.model.create_entity(
            "IfcRelVoidsElement",
            GlobalId=f"{102:022}",
            RelatingBuildingElement=self.products[CONTROLS],
            RelatedOpeningElement=opening,
        )
        self.rejected("uncut")

    def test_placement(self):
        for key, index, value, problem in (
            (A, 6, 600000, "vertical tank"),
            (A, 3, False, "exact upright"),
            (UPPER, 4, 599999, "full-width"),
            (UPPER, 2, 1650000, "full contact"),
            (UPPER, 2, 530000, "ordered"),
            (LOWER, 2, 349999, "ordered"),
            (LOWER, 1, 752999, "full contact"),
            (LOWER, 1, 753001, "full contact"),
            (LOWER, 6, 0, "exact upright"),
            (CONTROLS, 0, 710001, "full contact"),
            (CONTROLS, 1, 225000, "full contact"),
            (CONTROLS, 2, 149999, "full contact"),
            (CONTROLS, 5, 50000.0, "exact upright"),
        ):
            with self.subTest(key=key, index=index, value=value):
                changed = list(self.boxes[key])
                changed[index] = value
                self.rejected(problem, boxes={**self.boxes, key: changed})
        self.rejected("competing", boxes={**self.boxes, B: self.boxes[A]})
        obstruction = (550000, 753000, 400000, 0, 10000, 6000, 10000)
        self.rejected("competing", boxes={**self.boxes, CONTROLS_B: obstruction})

    def place(self, tank, relative, local, size, kind=("IfcController", "HeaterControls")):
        """Add an unreviewed solid at tank-local millimetres, placed from the
        tank itself or from the building with the tank's orientation."""
        new = self.model.create_entity
        origin = self.products[tank].ObjectPlacement
        x, y, z = local
        w, d, h = size
        if relative:
            parent, axes = origin, (None, None)
        else:
            frame = origin.RelativePlacement
            parent, axes = origin.PlacementRelTo, (frame.Axis, frame.RefDirection)
            ox, oy, oz = (v / 1000 for v in self.boxes[tank][:3])
            x, y = rotate(x, y, self.boxes[tank][3])
            x, y, z = x + ox, y + oy, z + oz
        point = new("IfcCartesianPoint", Coordinates=(float(x), float(y), float(z)))
        body = self.products[tank].Representation.Representations[0].Items[0]
        solid = new(
            "IfcExtrudedAreaSolid",
            SweptArea=new(
                "IfcRectangleProfileDef",
                ProfileType="AREA",
                XDim=float(w),
                YDim=float(d),
            ),
            Position=body.Position,
            ExtrudedDirection=body.ExtrudedDirection,
            Depth=float(h),
        )
        shape = new(
            "IfcShapeRepresentation",
            ContextOfItems=self.context,
            RepresentationIdentifier="Body",
            RepresentationType="SweptSolid",
            Items=[solid],
        )
        guid = f"{900 + len(self.products):022}"
        obj = new(
            kind[0],
            GlobalId=guid,
            ObjectType=kind[1],
            ObjectPlacement=new(
                "IfcLocalPlacement",
                PlacementRelTo=parent,
                RelativePlacement=new("IfcAxis2Placement3D", point, *axes),
            ),
            Representation=new("IfcProductDefinitionShape", Representations=[shape]),
            PredefinedType="USERDEFINED",
        )
        self.products[guid] = obj
        self.boxes[guid] = box(obj, 1000, self.context)
        return guid

    def survey(self, tank):
        facts, details = measure(
            {tank: self.entries[tank]}, self.products, self.boxes, True
        )
        return facts, details[tank]

    def test_unreviewed_side_geometry(self):
        strap = ("IfcDiscreteAccessory", "LowerHeaterStrap")
        proxy = ("IfcBuildingElementProxy", "Unlabelled")
        # Tank-local centre and size in millimetres; tanks are 600 x 500.
        # z0 puts the solid across each tank's lower strap band.
        for label, (x, y, dz), size, kind in (
            ("-Y flush", (0, -275, 0), (180, 50, 120), None),
            ("+X flush", (325, 0, 0), (50, 180, 120), None),
            ("-X flush", (-325, 0, 0), (50, 180, 120), None),
            ("+Y beside reviewed controls", (-200, 275, 0), (100, 50, 120), None),
            ("-Y gapped inside projection", (0, -300, 0), (180, 50, 120), None),
            ("+X gapped inside projection", (350, 0, 0), (50, 180, 120), None),
            ("corner contact", (325, -275, 0), (50, 50, 120), None),
            ("below the controls", (-325, 0, -250), (50, 180, 20), None),
            ("unlabelled proxy", (0, -275, 0), (180, 50, 120), proxy),
            ("strap on -Y", (0, -253, 0), (600, 6, 40), strap),
            ("strap on +X", (303, 0, 400), (6, 500, 40), strap),
            ("strap ring", (0, 0, 400), (612, 512, 40), strap),
        ):
            for tank, z0 in ((A, 300), (B, 540)):
                for relative in (True, False):
                    with self.subTest(label, tank=tank, relative=relative):
                        args = [tank, relative, (x, y, z0 + dz), size]
                        guid = self.place(*args, *([kind] if kind else []))
                        problem = "placed relative" if relative else "competing"
                        facts, trace = self.survey(tank)
                        self.assertIn(problem, trace["problem"])
                        for fact in facts:
                            self.assertIs(fact["coverageConfirmed"], False)
                            self.assertEqual(fact["plumbingSafetyReview"], {})
                        del self.products[guid], self.boxes[guid]

    def test_benign_surroundings(self):
        baseline = {tank: self.survey(tank) for tank in (A, B)}
        for label, local, size in (
            ("-Y at the projection", (0, -325, 300), (180, 50, 120)),
            ("+X at the projection", (375, 0, 300), (50, 180, 120)),
            ("-X at the projection", (-375, 0, 300), (50, 180, 120)),
            ("+Y beyond the parts", (0, 325, 300), (180, 50, 120)),
            ("floor", (0, 0, -100), (2000, 2000, 100)),
            ("flue on top", (0, 0, 1500), (100, 100, 300)),
        ):
            for tank in (A, B):
                with self.subTest(label, tank=tank):
                    guid = self.place(tank, False, local, size)
                    self.assertEqual(self.survey(tank), baseline[tank])
                    del self.products[guid], self.boxes[guid]
                    # The same solid placed from the tank joins its assembly.
                    guid = self.place(tank, True, local, size)
                    self.assertIn("placed relative", self.survey(tank)[1]["problem"])
                    del self.products[guid], self.boxes[guid]
        for label, local, size in (
            ("floor into the base", (0, 0, -99), (2000, 2000, 100)),
            ("flue into the top", (0, 0, 1499), (100, 100, 300)),
            ("-Y just inside the projection", (0, -324, 300), (180, 50, 120)),
        ):
            for tank in (A, B):
                with self.subTest(label, tank=tank):
                    guid = self.place(tank, False, local, size)
                    self.assertIn("competing", self.survey(tank)[1]["problem"])
                    del self.products[guid], self.boxes[guid]
        # Each fixture tank and its parts are the other's adjacent unit.
        facts, details = measure(self.entries, self.products, self.boxes, True)
        self.assertTrue(all(f["coverageConfirmed"] for f in facts))
        self.assertFalse(any("problem" in d for d in details.values()))

    def test_touching_controls(self):
        x, y, z, t, w, d, h = self.boxes[LOWER]
        self.boxes[LOWER] = (x, y, z - 140000, t, w, d, h)
        facts, _ = measure(self.entries, self.products, self.boxes, True)
        self.assertEqual(
            facts[2]["plumbingSafetyReview"]["controlsGapUm"],
            {"value": 0, "error": 1000},
        )


if __name__ == "__main__":
    unittest.main()
