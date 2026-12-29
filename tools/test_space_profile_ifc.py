"""One-space measurements on buildingSMART, Revit and adversarial IFC4 models."""

import importlib.util
import json
import os
import unittest
from pathlib import Path

if __package__:
    from .building_ifc import extract, review
    from .space_profile_ifc import space_profile
else:
    from building_ifc import extract, review
    from space_profile_ifc import space_profile


REFERENCE = Path(__file__).parent / "fixtures/ifc-reference/Building-Architecture.ifc"
REVIT = os.environ.get("IFC_REVIT_SAMPLE")
STEP = """ISO-10303-21;
HEADER;
FILE_DESCRIPTION(('ViewDefinition [ReferenceView]'),'2;1');
FILE_NAME('space.ifc','2026-12-28T00:00:00',('Oregon Lean'),('Oregon Lean'),'Oregon Lean','Oregon Lean','');
FILE_SCHEMA(('IFC4'));
ENDSEC;
DATA;
#1=IFCPROJECT('0000000000000000000001',$,'Project',$,$,$,$,(#2),#3);
#2=IFCGEOMETRICREPRESENTATIONCONTEXT($,'Model',3,1.E-6,#4,$);
#3=IFCUNITASSIGNMENT((#5,#18,#19));
#4=IFCAXIS2PLACEMENT3D(#6,$,$);
#5=IFCSIUNIT(*,.LENGTHUNIT.,.MILLI.,.METRE.);
#6=IFCCARTESIANPOINT((0.,0.,0.));
#7=IFCDIRECTION((0.,0.,1.));
#8=IFCDIRECTION((3.,4.,0.));
#9=IFCGEOMETRICREPRESENTATIONSUBCONTEXT('Body','Model',*,*,*,*,#2,$,.MODEL_VIEW.,$);
#10=IFCSPACE('0000000000000000000010',$,'Room',$,$,#15,#11,$,.ELEMENT.,.SPACE.,$);
#11=IFCPRODUCTDEFINITIONSHAPE($,$,(#12));
#12=IFCSHAPEREPRESENTATION(#9,'Body','SweptSolid',(#13));
#13=IFCEXTRUDEDAREASOLID(#14,$,#7,2500.);
#14=IFCARBITRARYCLOSEDPROFILEDEF(.AREA.,$,#16);
#15=IFCLOCALPLACEMENT($,#20);
#16=IFCINDEXEDPOLYCURVE(#17,$,.F.);
#17=IFCCARTESIANPOINTLIST2D(((0.,0.),(4000.,0.),(4000.,3000.),(0.,3000.),(0.,0.)));
#18=IFCSIUNIT(*,.AREAUNIT.,$,.SQUARE_METRE.);
#19=IFCSIUNIT(*,.VOLUMEUNIT.,$,.CUBIC_METRE.);
#20=IFCAXIS2PLACEMENT3D(#6,#7,#8);
#21=IFCQUANTITYAREA('GrossFloorArea',$,$,12.,$);
#22=IFCQUANTITYLENGTH('Height',$,$,2500.,$);
#23=IFCQUANTITYVOLUME('GrossVolume',$,$,30.,$);
#24=IFCELEMENTQUANTITY('0000000000000000000024',$,'Qto_SpaceBaseQuantities',$,$,(#21,#22,#23));
#25=IFCRELDEFINESBYPROPERTIES('0000000000000000000025',$,$,$,(#10),#24);
ENDSEC;
END-ISO-10303-21;
"""


@unittest.skipUnless(
    importlib.util.find_spec("ifcopenshell"), "optional IFC dependency"
)
class SpaceProfile(unittest.TestCase):
    def setUp(self):
        import ifcopenshell

        ifcopenshell.get_log()
        self.model = ifcopenshell.file.from_string(STEP)
        self.assertFalse(ifcopenshell.get_log())
        self.space = self.model[10]

    def test_space_load_pipeline(self):
        manifest = json.loads(REFERENCE.with_name("space-loads.json").read_text())
        for public in ("qualitative", "findings_only"):
            response = review(REFERENCE, manifest, **{public: True})
            self.assertEqual(
                [row["status"] for row in response["findings"]],
                ["conditionFailed", "conditionMet"],
            )
            self.assertNotIn("PRIVATE", json.dumps(response))
            for guid in manifest["exportedSpaceLoads"]:
                self.assertNotIn(guid, json.dumps(response))
        entries = manifest["exportedSpaceLoads"]
        key = min(entries)
        base = entries[key]
        for patch in (
            {"boundaryConfirmed": False},
            {"errorUm": True},
            {"areaMm2": 1},
            {"factorFt2": True},
            {"designLoad": 0},
        ):
            entries[key] = {**base, **patch}
            facts, _ = extract(REFERENCE, manifest)
            self.assertFalse(facts[0]["coverageConfirmed"])
            self.assertNotIn("occupantLoadReview", facts[0])
            self.assertTrue(facts[1]["coverageConfirmed"])
        result = review(REFERENCE, manifest, qualitative=True)
        self.assertEqual(result["findings"][0]["status"], "missingEvidence")
        for patch in (
            {"sha256": "wrong"},
            {"occupantLoadReviews": {}},
            {"exportedSpaceLoads": {}},
            {"exportedSpaceLoads": {"unknown": base}},
        ):
            with self.assertRaises(ValueError):
                extract(REFERENCE, {**manifest, **patch})

    def test_buildingsmart(self):
        import ifcopenshell

        model = ifcopenshell.open(str(REFERENCE))
        self.assertEqual(len(model.by_type("IfcSpace")), 2)
        for guid, area, bound in (
            ("0xY$LvXaDEswJDk_VU74C_", 18495000, 19),
            ("18QhMtUIXBvQktPHXXxs7H", 6080000, 11),
        ):
            room = model.by_guid(guid)
            self.assertTrue(room.IsTypedBy)
            self.assertEqual(
                space_profile(room, 0),
                {
                    "areaMm2": {"value": area, "error": bound},
                    "heightUm": {"value": 2200000, "error": 3},
                    "qtoCompared": False,
                },
            )
            curve = room.Representation.Representations[0].Items[0].SweptArea.OuterCurve
            curve.Points = (*curve.Points, curve.Points[0])
            self.assertEqual(space_profile(room, 0)["areaMm2"]["value"], area)

    @unittest.skipUnless(REVIT, "set IFC_REVIT_SAMPLE to example-project-location.ifc")
    def test_revit(self):
        import ifcopenshell

        model = ifcopenshell.open(REVIT)
        rooms = model.by_type("IfcSpace")
        self.assertEqual(len(rooms), 48)
        for room in rooms:
            with self.subTest(guid=room.GlobalId):
                result = space_profile(room, 0)
                self.assertIs(result["qtoCompared"], True)
                self.assertEqual(result["heightUm"], {"value": 3400000, "error": 21})
                quantities = next(
                    r.RelatingPropertyDefinition.Quantities
                    for r in room.IsDefinedBy
                    if r.RelatingPropertyDefinition.Name == "Qto_SpaceBaseQuantities"
                )
                area = next(
                    q.AreaValue for q in quantities if q.Name == "GrossFloorArea"
                )
                self.assertEqual(result["areaMm2"]["value"], round(area * 10**6))

    def test_precision_rounding_and_survey(self):
        m = self.model
        result = space_profile(self.space, 1000)
        self.assertEqual(result["areaMm2"], {"value": 12000000, "error": 14005})
        self.assertEqual(result["heightUm"], {"value": 2500000, "error": 2001})
        self.assertIs(result["qtoCompared"], True)
        m[5].Prefix = None
        m[22].LengthValue = 2.5
        m[13].Depth = 2.5000006
        m[17].CoordList = [(x / 1000, y / 1000) for x, y in reversed(m[17].CoordList)]
        result = space_profile(self.space, 0)
        self.assertEqual(result["areaMm2"], {"value": 12000000, "error": 15})
        self.assertEqual(result["heightUm"], {"value": 2500001, "error": 3})

    def test_large_local_coordinates(self):
        m = self.model
        # At 2**50 a double's spacing is 1/4 mm. Keep the nominal area
        # translation-invariant while covering numerical conversion.
        m[17].CoordList = [(x + 2**50, y + 2**50) for x, y in m[17].CoordList]
        result = space_profile(self.space, 0)
        self.assertEqual(result["areaMm2"], {"value": 12000000, "error": 7002})

    def test_quantity_units_and_partial_sets(self):
        m = self.model
        m[2].Precision = 0.001
        m[24].Quantities = [m[21]]
        m[21].Unit = m.create_entity(
            "IfcSIUnit", UnitType="AREAUNIT", Prefix="MILLI", Name="SQUARE_METRE"
        )
        m[21].AreaValue = 12000005.0
        result = space_profile(self.space, 0)
        self.assertIs(result["qtoCompared"], True)
        self.assertEqual(result["areaMm2"], {"value": 12000000, "error": 15})
        m[21].Name = "NetFloorArea"
        self.assertIs(space_profile(self.space, 0)["qtoCompared"], False)

    def test_quantity_conflicts(self):
        m = self.model
        for n, key, bad in (
            (21, "AreaValue", 12.0001),
            (22, "LengthValue", 2500.1),
            (23, "VolumeValue", 30.001),
            (21, "Unit", m[5]),
            (19, "Prefix", "MILLI"),
            (24, "Quantities", [m[21], m[21]]),
            (
                24,
                "Quantities",
                [m.create_entity("IfcQuantityArea", Name="Height", AreaValue=2500.0)],
            ),
            (3, "Units", [m[5], m[18], m[18], m[19]]),
        ):
            with self.subTest(key=key):
                original = getattr(m[n], key)
                setattr(m[n], key, bad)
                # A generous reviewer allowance cannot erase a model contradiction.
                with self.assertRaises(ValueError):
                    space_profile(self.space, 10000)
                setattr(m[n], key, original)
        m.create_entity(
            "IfcRelDefinesByProperties",
            RelatedObjects=[self.space],
            RelatingPropertyDefinition=m[24],
        )
        with self.assertRaises(ValueError):
            space_profile(self.space, 0)

    def test_invalid_shape_and_context(self):
        m = self.model
        voids = m.create_entity(
            "IfcArbitraryProfileDefWithVoids",
            ProfileType="AREA",
            OuterCurve=m[16],
            InnerCurves=[m[16]],
        )
        for n, key, bad in (
            (10, "CompositionType", "PARTIAL"),
            (11, "Representations", [m[12], m[12]]),
            (12, "Items", [m[13], m[13]]),
            (12, "RepresentationIdentifier", "Axis"),
            (13, "SweptArea", voids),
            (13, "Depth", 0.0),
            (13, "ExtrudedDirection", m[8]),
            (14, "ProfileType", "CURVE"),
            (15, "PlacementRelTo", m[15]),
            (16, "SelfIntersect", True),
            (16, "Segments", [m.create_entity("IfcArcIndex", (1, 2, 3))]),
            (20, "Axis", m[8]),
            (20, "RefDirection", m[7]),
            (9, "TargetView", "PLAN_VIEW"),
            (9, "ContextIdentifier", "Axis"),
            (
                9,
                "ParentContext",
                m.create_entity(
                    "IfcGeometricRepresentationContext",
                    ContextType="Model",
                    CoordinateSpaceDimension=3,
                    Precision=0.01,
                    WorldCoordinateSystem=m[4],
                ),
            ),
            (2, "Precision", 0.0),
            (5, "Prefix", "CENTI"),
        ):
            with self.subTest(key=key):
                original = getattr(m[n], key)
                setattr(m[n], key, bad)
                with self.assertRaises(ValueError):
                    space_profile(self.space, 0)
                setattr(m[n], key, original)

    def test_space_type_ambiguity(self):
        m = self.model
        kind = m.create_entity("IfcSpaceType")
        m.create_entity(
            "IfcRelDefinesByType", RelatedObjects=[self.space], RelatingType=kind
        )
        self.assertEqual(space_profile(self.space, 0)["areaMm2"]["value"], 12000000)
        kind.RepresentationMaps = [
            m.create_entity(
                "IfcRepresentationMap", MappingOrigin=m[4], MappedRepresentation=m[12]
            )
        ]
        with self.assertRaises(ValueError):
            space_profile(self.space, 0)
        kind.RepresentationMaps = None
        m.create_entity(
            "IfcRelDefinesByType",
            RelatedObjects=[self.space],
            RelatingType=m.create_entity("IfcSpaceType"),
        )
        with self.assertRaises(ValueError):
            space_profile(self.space, 0)

    def test_direction_noise_must_fit_model_precision(self):
        m = self.model
        m[7].DirectionRatios = (1e-14, 0.0, 1.0)
        self.assertEqual(space_profile(self.space, 0)["heightUm"]["value"], 2500000)
        m[2].Precision = 1e-12
        with self.assertRaisesRegex(ValueError, "angular deviation"):
            space_profile(self.space, 0)

    def test_openings_parts_and_identity(self):
        m = self.model
        opening = m.create_entity("IfcOpeningElement")
        for relation in (
            lambda: m.create_entity(
                "IfcRelVoidsElement",
                RelatingBuildingElement=self.space,
                RelatedOpeningElement=opening,
            ),
            lambda: m.create_entity(
                "IfcRelContainedInSpatialStructure",
                RelatingStructure=self.space,
                RelatedElements=[opening],
            ),
            lambda: m.create_entity(
                "IfcRelAggregates", RelatingObject=self.space, RelatedObjects=[opening]
            ),
            lambda: m.create_entity("IfcAnnotation", GlobalId=self.space.GlobalId),
        ):
            link = relation()
            with self.assertRaises(ValueError):
                space_profile(self.space, 0)
            m.remove(link)

    def test_invalid_polygon_without_quantities(self):
        m = self.model
        m.remove(m[25])
        self.assertIs(space_profile(self.space, 0)["qtoCompared"], False)
        for coords in (
            [(0, 0), (4, 0), (4, 3), (0, 3)],
            [(0, 0), (4, 0), (4, 0), (4, 3), (0, 3), (0, 0)],
            [(0, 0), (4, 4), (1, 4), (6, 0), (0, 0)],
            [(0, 0), (6, 0), (6, 4), (3, 0), (0, 4), (0, 0)],
            [(0, 0), (6, 0), (4, 0), (4, 4), (0, 4), (0, 0)],
            [(0, 0), (3, 0), (6, 0), (0, 0)],
            [(0, 0), (6, 0), (6, 4), (3, 0.000001), (0, 4), (0, 0)],
        ):
            with self.subTest(coords=coords):
                m[17].CoordList = [(float(x), float(y)) for x, y in coords]
                with self.assertRaises(ValueError):
                    space_profile(self.space, 0)

    def test_error_contract(self):
        for bad in (True, -1, 1.0, None, "1", 1250000):
            with self.subTest(error=bad), self.assertRaises(ValueError):
                space_profile(self.space, bad)


if __name__ == "__main__":
    unittest.main()
