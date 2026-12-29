"""Independent IFC4 fixture for reviewed gross area and direct storeys."""

import importlib.util
import unittest
from copy import deepcopy

if __package__:
    from .simple_energy_ifc import simple_energy
else:
    from simple_energy_ifc import simple_energy


def guid(number):
    return f"{number:022d}"


STEP = f"""ISO-10303-21;
HEADER;
FILE_DESCRIPTION(('ViewDefinition [DesignTransferView]'),'2;1');
FILE_NAME('energy.ifc','2026-12-28T00:00:00',('Oregon Lean'),('Oregon Lean'),'Oregon Lean','Oregon Lean','');
FILE_SCHEMA(('IFC4'));
ENDSEC;
DATA;
#1=IFCPROJECT('{guid(1)}',$,'Energy',$,$,$,$,(#2),#3);
#2=IFCGEOMETRICREPRESENTATIONCONTEXT($,'Model',3,1.E-6,#4,$);
#3=IFCUNITASSIGNMENT((#5,#7));
#4=IFCAXIS2PLACEMENT3D(#6,$,$);
#5=IFCSIUNIT(*,.LENGTHUNIT.,$,.METRE.);
#6=IFCCARTESIANPOINT((0.,0.,0.));
#7=IFCSIUNIT(*,.AREAUNIT.,$,.SQUARE_METRE.);
#10=IFCBUILDING('{guid(10)}',$,'Office',$,$,$,$,$,.ELEMENT.,$,$,$);
#11=IFCRELAGGREGATES('{guid(11)}',$,$,$,#1,(#10));
#12=IFCBUILDINGSTOREY('{guid(12)}',$,'Lower',$,$,$,$,$,.ELEMENT.,-3.);
#13=IFCBUILDINGSTOREY('{guid(13)}',$,'Upper',$,$,$,$,$,.ELEMENT.,0.);
#14=IFCRELAGGREGATES('{guid(14)}',$,$,$,#10,(#12,#13));
#15=IFCSPACE('{guid(15)}',$,'Lobby',$,$,$,$,$,.ELEMENT.,.INTERNAL.,$);
#16=IFCRELAGGREGATES('{guid(16)}',$,$,$,#13,(#15));
#20=IFCELEMENTQUANTITY('{guid(20)}',$,'Qto_BuildingBaseQuantities',$,'BaseQuantities',(#21,#22));
#21=IFCQUANTITYAREA('GrossFloorArea',$,$,185.80608,$);
#22=IFCQUANTITYAREA('NetFloorArea',$,$,150.,$);
#23=IFCRELDEFINESBYPROPERTIES('{guid(23)}',$,$,$,(#10),#20);
ENDSEC;
END-ISO-10303-21;
"""

ENTRY = {
    "areaBasisConfirmed": True,
    "areaErrorMilliFt2": 4,
    "storeysConfirmed": True,
    "storeys": [guid(13), guid(12)],
}


@unittest.skipUnless(
    importlib.util.find_spec("ifcopenshell"), "optional IFC dependency"
)
class SimpleEnergy(unittest.TestCase):
    def setUp(self):
        import ifcopenshell

        ifcopenshell.get_log()
        self.model = ifcopenshell.file.from_string(STEP)
        self.assertFalse(ifcopenshell.get_log())
        self.entry = deepcopy(ENTRY)
        self.trace = {"existing": True}

    def read(self):
        return simple_energy(self.model[10], self.entry, self.trace)

    def rejected(self):
        before = deepcopy(self.trace)
        with self.assertRaises(ValueError):
            self.read()
        self.assertEqual(self.trace, before)

    def test_schema(self):
        import ifcopenshell.validate

        logger = ifcopenshell.validate.json_logger()
        ifcopenshell.validate.validate(
            self.model, logger, express_rules=bool(importlib.util.find_spec("pytest"))
        )
        self.assertEqual(logger.statements, [])

    def test_area_and_all_storeys(self):
        result = self.read()
        self.assertEqual(
            result, {"grossMilliFt2": {"value": 2_000_000, "error": 5}, "stories": 2}
        )
        self.assertIs(type(result["stories"]), int)
        self.assertEqual(self.entry, ENTRY)
        self.assertTrue(self.trace["existing"])
        self.assertEqual(self.trace["storeys"], [guid(12), guid(13)])
        self.assertEqual(self.trace["areaDefinition"], guid(20))
        self.assertEqual(self.trace["areaStep"], 21)
        self.assertEqual(self.trace["areaRoundingMilliFt2"], 1)
        self.entry["areaErrorMilliFt2"] = 0
        self.model[21].AreaValue = 1.0
        self.assertEqual(self.read()["grossMilliFt2"], {"value": 10764, "error": 1})

    def test_required_review_and_complete_list(self):
        for key in ENTRY:
            with self.subTest(missing=key):
                self.entry = dict(ENTRY)
                del self.entry[key]
                self.rejected()
        for key, values in (
            ("areaBasisConfirmed", (1, False, "true")),
            ("storeysConfirmed", (1, False, "true")),
            ("areaErrorMilliFt2", (False, -1, 1.5, None, "0")),
            (
                "storeys",
                (
                    None,
                    {},
                    guid(12),
                    (),
                    [],
                    [guid(12)],
                    [guid(12), guid(15)],
                    [guid(12), None],
                    [guid(12), []],
                    [guid(12), guid(13), guid(12)],
                    [guid(12), guid(13), guid(15)],
                ),
            ),
        ):
            for value in values:
                with self.subTest(key=key, value=value):
                    self.entry = {**ENTRY, key: value}
                    self.rejected()

    def test_supplied_readings(self):
        for key in (
            "grossMilliFt2",
            "areaMilliFt2",
            "floorMilliFt2",
            "wallMm2",
            "minimumCurbMilliR",
            "GrossFloorArea",
            "grossFloorArea",
            "stories",
            "storyCount",
            "storeyCount",
            "readings",
            "value",
            "error",
        ):
            with self.subTest(key=key):
                self.entry = {**ENTRY, key: 2 if key == "stories" else {"value": 1}}
                self.rejected()

    def test_empty_or_missing_storeys_even_if_sidecar_agrees(self):
        model = self.model
        model[14].RelatedObjects = [model[13]]
        self.entry["storeys"] = [guid(13)]
        self.rejected()
        model.remove(model[14])
        model.remove(model[16])
        model.remove(model[12])
        model.remove(model[13])
        self.entry["storeys"] = []
        self.rejected()

    def test_split_aggregation_and_distinct_buildings(self):
        model = self.model
        model[14].RelatedObjects = [model[13]]
        link = model.create_entity(
            "IfcRelAggregates",
            GlobalId=guid(30),
            RelatingObject=model[10],
            RelatedObjects=[model[12]],
        )
        self.assertEqual(self.read()["stories"], 2)
        other = model.create_entity(
            "IfcBuilding", GlobalId=guid(31), CompositionType="ELEMENT"
        )
        link.RelatingObject = other
        self.rejected()
        self.entry["storeys"] = [guid(13)]
        self.assertEqual(self.read()["stories"], 1)
        model[14].RelatedObjects = [model[12], model[13]]
        self.entry["storeys"] = ENTRY["storeys"]
        self.rejected()

    def test_nested_or_repeated_levels(self):
        model = self.model
        model[14].RelatedObjects = [model[13], model[12], model[12]]
        self.rejected()
        model[14].RelatedObjects = [model[13]]
        self.entry["storeys"] = [guid(13)]
        for kind in ("IfcRelNests", "IfcRelAggregates"):
            for parent in (13, 15):
                with self.subTest(kind=kind, parent=parent):
                    link = model.create_entity(
                        kind, RelatingObject=model[parent], RelatedObjects=[model[12]]
                    )
                    self.rejected()
                    model.remove(link)

    def test_alternate_spatial_links(self):
        model = self.model
        for kind in (
            "IfcRelContainedInSpatialStructure",
            "IfcRelReferencedInSpatialStructure",
        ):
            with self.subTest(kind=kind):
                link = model.create_entity(
                    kind, RelatingStructure=model[10], RelatedElements=[model[12]]
                )
                self.rejected()
                model.remove(link)
        model[16].RelatingObject = model[10]
        self.rejected()

    def test_simple_building_and_levels(self):
        import ifcopenshell

        model = self.model
        other_schema = ifcopenshell.file.from_string(
            STEP.replace("'IFC4'", "'IFC4X3_ADD2'")
        )
        for subject in (None, model[1], model[12], other_schema[10]):
            with self.assertRaises(ValueError):
                simple_energy(subject, self.entry, self.trace)
        for entry, trace in ((None, {}), (ENTRY, [])):
            with self.assertRaises(ValueError):
                simple_energy(model[10], entry, trace)
        for number in (10, 12):
            for value in ("COMPLEX", "PARTIAL", None):
                model[number].CompositionType = value
                self.rejected()
            model[number].CompositionType = "ELEMENT"
        model[11].RelatingObject = model.create_entity("IfcBuilding", GlobalId=guid(31))
        self.rejected()

    def test_invalid_or_duplicate_evidence_guids(self):
        model = self.model
        for number in (10, 12, 13, 14, 20):
            with self.subTest(number=number):
                model[23].GlobalId = guid(number)
                self.rejected()
        model[23].GlobalId = guid(23)
        model[12].GlobalId = guid(13)
        self.entry["storeys"] = [guid(13)]
        self.rejected()
        model[12].GlobalId = "invalid"
        self.entry["storeys"] = ["invalid", guid(13)]
        self.rejected()

    def test_occurrence_gross_area_only(self):
        model = self.model
        model[20].Quantities = [model[22]]
        self.rejected()
        model[20].Quantities = [model[21], model[22]]
        model[22].Name = "GrossFloorArea"
        self.rejected()
        model[22].Name = "NetFloorArea"
        model[21].Unit = model[7]
        self.rejected()
        model[21].Unit = None
        model[23].RelatedObjects = [model[10], model[12]]
        self.rejected()


if __name__ == "__main__":
    unittest.main()
