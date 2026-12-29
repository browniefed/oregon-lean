"""Measure IFC4 glazing solids and exercise the Lean skylight share check."""

import importlib.util
import json
import unittest
from pathlib import Path

if __package__:
    from .building_ifc import box, extract, review
    from .law import query
    from .skylight_geometry_ifc import measure
else:
    from building_ifc import box, extract, review
    from law import query
    from skylight_geometry_ifc import measure

MODEL = Path(__file__).parent / "fixtures" / "building" / "skylight-geometry.ifc"
BUILDING, SOUTH, EAST, A, B, DOOR = (str(n).zfill(22) for n in range(10, 61, 10))


@unittest.skipUnless(importlib.util.find_spec("ifcopenshell"), "optional IFC adapter")
class SkylightGeometry(unittest.TestCase):
    def setUp(self):
        import ifcopenshell

        self.model = ifcopenshell.open(str(MODEL))
        self.manifest = json.loads(MODEL.with_suffix(".json").read_text())
        self.entry = self.manifest["skylightGeometry"][BUILDING]

    def read(self, *, surveyed=True, missing=None, **changes):
        products = {obj.GlobalId: obj for obj in self.model.by_type("IfcProduct")}
        boxes = {
            key: box(obj, 1000, self.model[2])
            for key, obj in products.items()
            if obj.is_a("IfcElement") and key != missing
        }
        facts, details = measure(
            {BUILDING: dict(self.entry, **changes)}, products, boxes, surveyed
        )
        (fact,) = facts
        self.assertEqual(fact["subject"], BUILDING)
        self.assertEqual(fact["rule"], "thermalSkyShare26")
        self.assertEqual(fact["unit"], "determination")
        return fact, details[BUILDING]

    def rejected(self, problem, **changes):
        fact, trace = self.read(**changes)
        self.assertIn(problem, trace.get("problem", ""))
        self.assertFalse(fact["coverageConfirmed"])
        self.assertEqual(fact["thermalProductReview"], {})

    def test_inventory(self):
        (fact,), evidence = extract(MODEL, self.manifest)
        trace = evidence["skylightGeometry"][BUILDING]
        self.assertEqual((fact, trace), self.read())
        self.assertTrue(fact["coverageConfirmed"])
        self.assertEqual(
            fact["thermalProductReview"],
            {
                "product": "skylight",
                "areaBasis": "allSkylights",
                "recordRef": self.entry["recordRef"],
                "recordConfirmed": True,
                "inventoryConfirmed": True,
                "newOrAddition": True,
                "glazingMm2": {"value": 1000000, "error": 0},
                "allGlazingMm2": {"value": 10000000, "error": 0},
            },
        )
        # Both of these bodies have a quarter turn about Z.
        self.assertEqual(trace["panes"][EAST]["spansUm"], ["2500000", "2000000"])
        self.assertEqual(trace["panes"][B]["spansUm"], ["800000", "500000"])
        self.assertEqual(trace["opaqueDoors"], [DOOR])
        for options in ({"findings_only": True}, {"qualitative": True}):
            public = json.dumps(review(MODEL, self.manifest, **options))
            for private in ("PRIVATE", BUILDING, SOUTH, EAST, A, B, DOOR):
                self.assertNotIn(private, public)

    def test_model_coverage_and_competing_source(self):
        for fields in ({"coverageConfirmed": False}, {"disciplines": ["architecture"]}):
            (fact,), _ = extract(MODEL, dict(self.manifest, **fields))
            self.assertFalse(fact["coverageConfirmed"])
            self.assertEqual(fact["thermalProductReview"], {})
        self.manifest["thermalProductReviews"] = {
            A: {"checks": ["thermalSkyShare26"], "recordRef": "other"}
        }
        with self.assertRaisesRegex(ValueError, "one source"):
            extract(MODEL, self.manifest)

    def test_lean_share_and_uncertainty(self):
        exact, _ = self.read()
        uncertain, _ = self.read(spanErrorUm=1000)
        record = uncertain["thermalProductReview"]
        # Each upper endpoint includes a 1 mm² cross term per pane.
        self.assertEqual(record["glazingMm2"], {"value": 1000000, "error": 2852})
        self.assertEqual(record["allGlazingMm2"], {"value": 10000000, "error": 11354})
        unreviewed, _ = self.read(netGlazingConfirmed=False)
        malformed, _ = self.read(scopeConfirmed="yes")
        self.model[54].YDim = 501.0
        above, _ = self.read()
        self.model[54].YDim = 490.0
        below, _ = self.read(spanErrorUm=1000)
        facts = [exact, above, below, uncertain, unreviewed, malformed]
        rows = query({"action": "building", "facts": facts})["findings"]
        self.assertEqual(
            [r["status"] for r in rows],
            [
                "conditionMet",
                "conditionFailed",
                "conditionMet",
                "requiresReview",
                "missingEvidence",
                "missingEvidence",
            ],
        )

    def test_sub_millimetre_spans(self):
        # Each roof pane gains 0.4 mm². Round after summing both areas.
        self.model[44].YDim = 750.0005
        self.model[54].YDim = 500.0005
        fact, _ = self.read()
        record = fact["thermalProductReview"]
        self.assertEqual(record["glazingMm2"], {"value": 1000001, "error": 1})
        self.assertEqual(record["allGlazingMm2"], {"value": 10000001, "error": 1})
        fact, _ = self.read(spanErrorUm=1)
        record = fact["thermalProductReview"]
        self.assertEqual(record["glazingMm2"], {"value": 1000001, "error": 4})
        self.assertEqual(record["allGlazingMm2"], {"value": 10000001, "error": 12})

    def test_require_complete_review(self):
        for flag in (
            "scopeConfirmed",
            "exceptionsCleared",
            "inventoryConfirmed",
            "recordConfirmed",
            "newOrAddition",
            "netGlazingConfirmed",
            "noOtherGlazingConfirmed",
        ):
            for value in (False, None, 1):
                with self.subTest(flag=flag, value=value):
                    self.rejected(flag, **{flag: value})
        for problem, changes in [
            ("complete model", {"surveyed": False}),
            ("survey", {"source": "   "}),
            ("survey", {"recordRef": None}),
            ("survey", {"edition": "2023 ORSC"}),
            ("unsupported", {"glazingMm2": 1}),
            ("unsupported", {"allGlazingMm2": 100000000}),
            ("span error", {"spanErrorUm": True}),
            ("span error", {"spanErrorUm": -1}),
            ("span error", {"spanErrorUm": 0.5}),
            ("positive spans", {"spanErrorUm": 500000}),
            ("inventory for windows", {"windows": [SOUTH]}),
            ("inventory for windows", {"windows": [SOUTH, A]}),
            ("inventory for skylights", {"skylights": [B, B]}),
            ("inventory for skylights", {"skylights": [A]}),
            ("inventory for opaqueDoors", {"opaqueDoors": []}),
            ("inventory for opaqueDoors", {"opaqueDoors": [SOUTH]}),
            ("opening solid", {"missing": A}),
            ("opening solid", {"missing": EAST}),
        ]:
            with self.subTest(changes=changes):
                self.rejected(problem, **changes)

    def test_conflicting_geometry(self):
        self.model[40].PredefinedType = "NOTDEFINED"
        self.rejected("classify every window")
        self.model[40].PredefinedType = "WINDOW"
        self.rejected("inventory for windows")
        self.rejected("vertical window", windows=[SOUTH, EAST, A], skylights=[B])
        self.model[40].PredefinedType = "SKYLIGHT"
        self.model[57].Coordinates = self.model[47].Coordinates
        self.rejected("overlapping")
        self.model[12].RelatedElements = self.model[12].RelatedElements[1:]
        self.rejected("containment")

    def test_other_glazing_and_buildings(self):
        for kind in ("IfcPlate", "IfcCurtainWall", "IfcBuildingElementProxy"):
            obj = self.model.create_entity(kind, GlobalId="9".zfill(22))
            self.rejected("other possible glazing", missing=obj.GlobalId)
            self.model.remove(obj)
        self.model.create_entity("IfcBuilding", GlobalId="9".zfill(22))
        self.rejected("single surveyed IfcBuilding")

    def test_conflicting_door_record(self):
        create = self.model.create_entity
        prop = create(
            "IfcPropertySingleValue",
            Name="GlazingAreaFraction",
            NominalValue=create("IfcPositiveRatioMeasure", 0.2),
        )
        pset = create(
            "IfcPropertySet",
            GlobalId="70".zfill(22),
            Name="Pset_DoorCommon",
            HasProperties=[prop],
        )
        create(
            "IfcRelDefinesByProperties",
            GlobalId="71".zfill(22),
            RelatedObjects=[self.model[60]],
            RelatingPropertyDefinition=pset,
        )
        self.rejected("glazing fraction")

    def test_interface(self):
        self.assertEqual(measure({}, {}, {}, True), ([], {}))
        with self.assertRaisesRegex(ValueError, "unknown glazing"):
            measure({BUILDING: {}}, {}, {}, True)
        with self.assertRaisesRegex(ValueError, "geometry record"):
            measure({BUILDING: []}, {BUILDING: None}, {}, True)


if __name__ == "__main__":
    unittest.main()
