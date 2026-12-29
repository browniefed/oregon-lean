"""IFC4 building quantities and bedroom schedules for house ventilation inputs."""

import importlib.util
import unittest
from copy import deepcopy
from fractions import Fraction
from math import ulp

if __package__:
    from .house_air_ifc import house_inputs
else:
    from house_air_ifc import house_inputs


def guid(number):
    return f"{number:022d}"


STEP = f"""ISO-10303-21;
HEADER;
FILE_DESCRIPTION(('ViewDefinition [DesignTransferView]'),'2;1');
FILE_NAME('house.ifc','2026-12-28T00:00:00',('Oregon Lean'),('Oregon Lean'),'Oregon Lean','Oregon Lean','');
FILE_SCHEMA(('IFC4'));
ENDSEC;
DATA;
#1=IFCPROJECT('{guid(1)}',$,'House',$,$,$,$,(#2),#3);
#2=IFCGEOMETRICREPRESENTATIONCONTEXT($,'Model',3,1.E-6,#4,$);
#3=IFCUNITASSIGNMENT((#5,#7));
#4=IFCAXIS2PLACEMENT3D(#6,$,$);
#5=IFCSIUNIT(*,.LENGTHUNIT.,.MILLI.,.METRE.);
#6=IFCCARTESIANPOINT((0.,0.,0.));
#7=IFCSIUNIT(*,.AREAUNIT.,$,.SQUARE_METRE.);
#10=IFCBUILDING('{guid(10)}',$,'Building',$,$,$,$,$,.ELEMENT.,$,$,$);
#11=IFCRELAGGREGATES('{guid(11)}',$,$,$,#1,(#10));
#12=IFCBUILDINGSTOREY('{guid(12)}',$,'Main',$,$,$,$,$,.ELEMENT.,0.);
#13=IFCSPACE('{guid(13)}',$,'A',$,'Bedroom',$,$,$,.ELEMENT.,.USERDEFINED.,$);
#14=IFCSPACE('{guid(14)}',$,'B',$,'Bedroom',$,$,$,.ELEMENT.,.USERDEFINED.,$);
#15=IFCSPACE('{guid(15)}',$,'Bedroom',$,'Hall',$,$,$,.ELEMENT.,.USERDEFINED.,$);
#16=IFCRELAGGREGATES('{guid(16)}',$,$,$,#10,(#12,#13));
#17=IFCRELAGGREGATES('{guid(17)}',$,$,$,#12,(#14,#15));
#20=IFCELEMENTQUANTITY('{guid(20)}',$,'Qto_BuildingBaseQuantities',$,'BaseQuantities',(#21,#22));
#21=IFCQUANTITYAREA('GrossFloorArea',$,$,92.90304,$);
#22=IFCQUANTITYAREA('NetFloorArea',$,$,80.,$);
#23=IFCRELDEFINESBYPROPERTIES('{guid(23)}',$,$,$,(#10),#20);
ENDSEC;
END-ISO-10303-21;
"""

ENTRY = {
    "bedroomsConfirmed": True,
    "bedrooms": [guid(14), guid(13)],
    "areaBasisConfirmed": True,
    "areaErrorMilliFt2": 7,
}


@unittest.skipUnless(
    importlib.util.find_spec("ifcopenshell"), "optional IFC dependency"
)
class HouseAir(unittest.TestCase):
    def setUp(self):
        import ifcopenshell

        ifcopenshell.get_log()
        self.model = ifcopenshell.file.from_string(STEP)
        self.assertFalse(ifcopenshell.get_log())
        self.entry = deepcopy(ENTRY)
        self.trace = {"existing": True}

    def read(self):
        return house_inputs(self.model[10], self.entry, self.trace)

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

    def test_reviewed_inputs(self):
        self.assertEqual(
            self.read(),
            {"areaMilliFt2": {"value": 1_000_000, "error": 8}, "bedroomCount": 2},
        )
        self.assertTrue(self.trace["existing"])
        self.assertEqual(self.trace["areaDefinition"], guid(20))
        self.assertEqual(self.trace["areaStep"], 21)
        self.assertEqual(self.trace["bedrooms"], [guid(13), guid(14)])
        self.assertEqual(self.entry, ENTRY)

    def test_outward_rounding(self):
        self.entry["areaErrorMilliFt2"] = 0
        for metres in (1.0, 185.80608, 1234567890123.456):
            self.model[21].AreaValue = metres
            area = self.read()["areaMilliFt2"]
            self.assertIs(type(area["value"]), int)
            self.assertIs(type(area["error"]), int)
            # One square foot is exactly 0.09290304 square metres.
            scale = Fraction(1000, 1) / Fraction("0.09290304")
            self.assertEqual(area["value"], round(Fraction(str(metres)) * scale))
            for sign in (-1, 1):
                endpoint = Fraction(metres) + sign * Fraction(ulp(metres)) / 2
                self.assertLessEqual(
                    abs(endpoint * scale - area["value"]), area["error"]
                )

    def test_zero_bedrooms_and_other_building(self):
        model = self.model
        other = model.create_entity("IfcBuilding", GlobalId=guid(30))
        model[16].RelatedObjects = [model[12]]
        model[17].RelatedObjects = [model[15]]
        model.create_entity(
            "IfcRelAggregates",
            RelatingObject=other,
            RelatedObjects=[model[13], model[14]],
        )
        self.rejected()
        self.entry["bedrooms"] = []
        self.assertEqual(self.read()["bedroomCount"], 0)

    def test_review_fields_and_overrides(self):
        for key in ENTRY:
            self.entry = dict(ENTRY)
            del self.entry[key]
            self.rejected()
        for key, values in (
            ("areaBasisConfirmed", (False, 1, "true")),
            ("bedroomsConfirmed", (False, 1, "true")),
            ("areaErrorMilliFt2", (True, -1, 1.5, "1", None)),
            (
                "bedrooms",
                (
                    None,
                    {},
                    guid(13),
                    [None],
                    [[]],
                    [],
                    [guid(13)],
                    [guid(13), guid(13), guid(14)],
                    [guid(13), guid(15)],
                ),
            ),
            ("bedroomCount", (2,)),
            ("areaMilliFt2", ({"value": 1_000_000, "error": 0},)),
            ("GrossFloorArea", (1,)),
        ):
            for value in values:
                with self.subTest(key=key, value=value):
                    self.entry = {**ENTRY, key: value}
                    self.rejected()

    def test_subject_and_ids(self):
        for subject in (None, self.model[1], self.model[13]):
            with self.assertRaises(ValueError):
                house_inputs(subject, self.entry, self.trace)
        duplicate = self.model.create_entity("IfcSite")
        for number in (10, 12, 13, 20):
            duplicate.GlobalId = guid(number)
            self.rejected()
        duplicate.GlobalId = guid(30)
        self.model[13].GlobalId = self.entry["bedrooms"][1] = "invalid"
        self.rejected()

    def test_project_area_only(self):
        model = self.model
        model[21].Unit = model[7]
        self.rejected()
        model[21].Unit = None
        model[7].Prefix = "MILLI"
        self.rejected()
        model[7].Prefix = None
        model[7].Name = "METRE"
        self.rejected()
        model[7].Name = "SQUARE_METRE"
        for units in ([model[5]], [model[7], model[7]]):
            model[3].Units = units
            self.rejected()
        model[3].Units = [model[7]]
        model.create_entity("IfcProject", UnitsInContext=model[3])
        self.rejected()

    def test_occurrence_quantity(self):
        model = self.model
        for value in (0.0, -1.0):
            model[21].AreaValue = value
            self.rejected()
        model[21].AreaValue = 92.90304
        length = model.create_entity(
            "IfcQuantityLength", Name="GrossFloorArea", LengthValue=1.0
        )
        for quantities in ([model[22]], [length], [model[21], model[21]]):
            model[20].Quantities = quantities
            self.rejected()
        model[20].Quantities = [model[21]]
        model[23].RelatedObjects = [model[10], model[12]]
        self.rejected()
        model[23].RelatedObjects = [model[10]]
        model.create_entity(
            "IfcRelDefinesByProperties",
            RelatedObjects=[model[10]],
            RelatingPropertyDefinition=model[20],
        )
        self.rejected()

    def test_competing_sources(self):
        model = self.model
        extra = model.create_entity(
            "IfcPropertySet",
            Name="Other",
            HasProperties=[
                model.create_entity("IfcPropertySingleValue", Name=" grossfloorarea ")
            ],
        )
        model.create_entity(
            "IfcRelDefinesByProperties",
            RelatedObjects=[model[10]],
            RelatingPropertyDefinition=extra,
        )
        self.rejected()
        extra.HasProperties[0].Name = "Reference"
        extra.Name = model[20].Name
        self.rejected()
        extra.Name = "Other"
        model.create_entity(
            "IfcRelDefinesByType",
            RelatedObjects=[model[10]],
            RelatingType=model.create_entity("IfcTypeObject"),
        )
        self.rejected()

    def test_grouped_occurrence_and_nested_duplicate(self):
        import ifcopenshell

        grouped = STEP.replace(
            ",(#10),#20);", ",(#10),IFCPROPERTYSETDEFINITIONSET((#20,#24)));"
        ).replace(
            "ENDSEC;\nEND-",
            f"""#24=IFCELEMENTQUANTITY('{guid(24)}',$,'Other',$,$,(#25));
#25=IFCPHYSICALCOMPLEXQUANTITY('Schedule',$,(#26),'Areas',$,$);
#26=IFCQUANTITYAREA('Porch',$,$,1.,$);
ENDSEC;
END-""",
        )
        self.model = ifcopenshell.file.from_string(grouped)
        self.assertEqual(self.read()["areaMilliFt2"]["value"], 1_000_000)
        self.model[26].Name = "GrossFloorArea"
        self.rejected()

    def test_cross_building_links(self):
        model = self.model
        other = model.create_entity("IfcBuilding", GlobalId=guid(30))
        for kind in (
            "IfcRelContainedInSpatialStructure",
            "IfcRelReferencedInSpatialStructure",
        ):
            link = model.create_entity(
                kind, RelatingStructure=other, RelatedElements=[model[13]]
            )
            self.rejected()
            model.remove(link)
        model.create_entity(
            "IfcRelContainedInSpatialStructure",
            RelatingStructure=model[13],
            RelatedElements=[model.create_entity("IfcFan", GlobalId=guid(31))],
        )
        self.assertEqual(self.read()["bedroomCount"], 2)

    def test_room_classification(self):
        model = self.model
        model[13].ObjectType = " bedroom "
        self.entry["bedrooms"] = [guid(14)]
        self.rejected()
        model[13].ObjectType = "Bedroom"
        self.entry["bedrooms"] = [guid(14), guid(13)]
        model.create_entity(
            "IfcRelDefinesByType",
            RelatedObjects=[model[13]],
            RelatingType=model.create_entity("IfcSpaceType"),
        )
        self.rejected()

    def test_repeated_or_ambiguous_links(self):
        model = self.model
        model[17].RelatedObjects = [model[14], model[14]]
        self.rejected()
        model[17].RelatedObjects = [model[14], model[15]]
        other = model.create_entity("IfcBuilding", GlobalId=guid(30))
        for parent, child in (
            (other, 12),
            (other, 14),
            (model[10], 14),
            (model[12], 14),
        ):
            link = model.create_entity(
                "IfcRelAggregates", RelatingObject=parent, RelatedObjects=[model[child]]
            )
            self.rejected()
            model.remove(link)
        for kind in ("IfcRelNests", "IfcRelAggregates"):
            link = model.create_entity(
                kind, RelatingObject=model[15], RelatedObjects=[model[13]]
            )
            self.rejected()
            model.remove(link)
        model[16].RelatedObjects = [model[12]]
        self.entry["bedrooms"] = [guid(14)]
        model.create_entity(
            "IfcRelContainedInSpatialStructure",
            RelatingStructure=model[10],
            RelatedElements=[model[13]],
        )
        self.rejected()


if __name__ == "__main__":
    unittest.main()
