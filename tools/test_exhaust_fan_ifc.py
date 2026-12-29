"""IFC4 fixtures for a reviewed, directly contained exhaust fan."""

import importlib.util
import json
import unittest
from fractions import Fraction

if __package__:
    from .exhaust_fan_ifc import fan_ratings
else:
    from exhaust_fan_ifc import fan_ratings


def guid(n):
    return f"{n:022d}"


ENTRY = {"servedSpace": guid(10), "serviceConfirmed": True, "flowErrorMilliCfm": 7}
STEP = f"""ISO-10303-21;
HEADER;
FILE_DESCRIPTION(('ViewDefinition [DesignTransferView]'),'2;1');
FILE_NAME('fan.ifc','2026-12-28T00:00:00',('Oregon Lean'),('Oregon Lean'),'Oregon Lean','Oregon Lean','');
FILE_SCHEMA(('IFC4'));
ENDSEC;
DATA;
#1=IFCPROJECT('{guid(1)}',$,'Local exhaust',$,$,$,$,(#2),#3);
#2=IFCGEOMETRICREPRESENTATIONCONTEXT($,'Model',3,1.E-6,#4,$);
#3=IFCUNITASSIGNMENT((#5,#19));
#4=IFCAXIS2PLACEMENT3D(#6,$,$);
#5=IFCSIUNIT(*,.LENGTHUNIT.,.MILLI.,.METRE.);
#6=IFCCARTESIANPOINT((0.,0.,0.));
#10=IFCSPACE('{guid(10)}',$,'Bath',$,$,$,$,$,.ELEMENT.,.NOTDEFINED.,$);
#11=IFCSPACE('{guid(11)}',$,'Other',$,$,$,$,$,.ELEMENT.,.NOTDEFINED.,$);
#12=IFCRELAGGREGATES('{guid(12)}',$,$,$,#1,(#10,#11));
#15=IFCSIUNIT(*,.LENGTHUNIT.,$,.METRE.);
#16=IFCSIUNIT(*,.TIMEUNIT.,$,.SECOND.);
#17=IFCDERIVEDUNITELEMENT(#15,3);
#18=IFCDERIVEDUNITELEMENT(#16,-1);
#19=IFCDERIVEDUNIT((#17,#18),.VOLUMETRICFLOWRATEUNIT.,$);
#20=IFCFAN('{guid(20)}',$,'Local fan',$,$,$,$,$,.TUBEAXIAL.);
#21=IFCRELCONTAINEDINSPATIALSTRUCTURE('{guid(21)}',$,$,$,(#20),#10);
#22=IFCPROPERTYSET('{guid(22)}',$,'Pset_OregonFanRatings',$,(#23));
#23=IFCPROPERTYSINGLEVALUE('RatedFlowRate',$,IFCVOLUMETRICFLOWRATEMEASURE(0.025),$);
#24=IFCRELDEFINESBYPROPERTIES('{guid(24)}',$,$,$,(#20),#22);
#25=IFCPROPERTYSET('{guid(25)}',$,'Other',$,(#26));
#26=IFCPROPERTYSINGLEVALUE('Reference',$,IFCLABEL('F1'),$);
#27=IFCRELDEFINESBYPROPERTIES('{guid(27)}',$,$,$,(#20),#25);
ENDSEC;
END-ISO-10303-21;
"""


@unittest.skipUnless(
    importlib.util.find_spec("ifcopenshell"), "optional IFC dependency"
)
class ExhaustFan(unittest.TestCase):
    def setUp(self):
        import ifcopenshell

        self.model = ifcopenshell.file.from_string(STEP)
        self.trace = {"existing": True}

    def read(self, **changes):
        return fan_ratings(self.model[20], dict(ENTRY, **changes), self.trace)

    def rejected(self, **changes):
        before = dict(self.trace)
        with self.assertRaises(ValueError):
            self.read(**changes)
        self.assertEqual(self.trace, before)

    def test_schema(self):
        import ifcopenshell.validate

        logger = ifcopenshell.validate.json_logger()
        ifcopenshell.validate.validate(
            self.model, logger, express_rules=bool(importlib.util.find_spec("pytest"))
        )
        self.assertEqual(logger.statements, [])

    def test_rating_and_trace(self):
        self.assertEqual(
            self.read(), {"capacityMilliCfm": {"value": 52972, "error": 8}}
        )
        self.assertEqual(
            self.trace,
            {
                "existing": True,
                "servedSpace": guid(10),
                "flowDefinition": guid(22),
                "flowPropertyStepId": 23,
                "flowUnitStepId": 19,
                "ratedFlowM3PerS": 0.025,
                "flowErrorMilliCfm": 7,
                "flowRoundingMilliCfm": 1,
            },
        )
        json.dumps(self.trace)

    def test_conversion_bounds_cover_source_and_additional_error(self):
        import ifcopenshell

        # One ft³/min is exactly 0.0004719474432 m³/s.
        for literal, expected in (
            ("0.02359737216", 50000),
            ("0.02359737215999999999", 50000),
            ("0.02359737216000000001", 50000),
            ("0.030", 63566),
            ("1.", 2118880),
            ("1000000000000.00004", None),
        ):
            with self.subTest(literal=literal):
                self.model = ifcopenshell.file.from_string(
                    STEP.replace("0.025", literal)
                )
                exact = Fraction(literal) * 1000 / Fraction("0.0004719474432")
                for error in (0, 17):
                    result = self.read(flowErrorMilliCfm=error)["capacityMilliCfm"]
                    self.assertIs(type(result["value"]), int)
                    self.assertIs(type(result["error"]), int)
                    self.assertLessEqual(
                        abs(exact - result["value"]) + error, result["error"]
                    )
                    if expected is not None:
                        self.assertEqual(
                            result, {"value": expected, "error": error + 1}
                        )
                    else:
                        self.assertGreater(result["error"], error + 1)

    def test_review_required_without_overrides(self):
        for key in ENTRY:
            entry = dict(ENTRY)
            del entry[key]
            with self.assertRaises(ValueError):
                fan_ratings(self.model[20], entry, self.trace)
        for value in (True, False, -1, None, 1.0, "0"):
            self.rejected(flowErrorMilliCfm=value)
        for value in (False, "true", 1, None):
            self.rejected(serviceConfirmed=value)
        for value in (guid(11), guid(20), None, [guid(10)]):
            self.rejected(servedSpace=value)
        for key in (
            "capacityMilliCfm",
            "flowMilliCfm",
            "RatedFlowRate",
            "ratedFlowRate",
        ):
            self.rejected(**{key: 1})

    def test_fan_and_unique_identities(self):
        import ifcopenshell

        m = self.model
        other = ifcopenshell.file(schema="IFC4X3").create_entity("IfcFan")
        for subject in (None, m[10], m[23], other):
            with self.assertRaises(ValueError):
                fan_ratings(subject, dict(ENTRY), self.trace)
        for n in (10, 20, 22):
            m[11].GlobalId = guid(n)
            self.rejected()
        m[11].GlobalId = guid(11)
        m[10].GlobalId = "invalid"
        self.rejected(servedSpace="invalid")

    def test_direct_local_containment_only(self):
        m = self.model
        m[21].RelatedElements = [m[20], m[20]]
        self.rejected()
        m[21].RelatedElements = [m[20]]
        m[21].RelatingStructure = m.create_entity("IfcBuilding", GlobalId=guid(31))
        self.rejected(servedSpace=guid(31))
        m[21].RelatingStructure = m[10]
        for kind in (
            "IfcRelContainedInSpatialStructure",
            "IfcRelReferencedInSpatialStructure",
        ):
            link = m.create_entity(
                kind, RelatedElements=[m[20]], RelatingStructure=m[11]
            )
            self.rejected()
            link.RelatingStructure = m[10]
            self.rejected()
            m.remove(link)
        m.remove(m[21])
        self.rejected()

    def test_remote_system_service(self):
        m = self.model
        system = m.create_entity("IfcDistributionSystem")
        m.create_entity(
            "IfcRelAssignsToGroup", RelatedObjects=[m[20]], RelatingGroup=system
        )
        service = m.create_entity(
            "IfcRelServicesBuildings", RelatingSystem=system, RelatedBuildings=[m[11]]
        )
        self.rejected()
        service.RelatedBuildings = [m[10], m[11]]
        self.rejected()

    def test_project_unit_required_once_without_override(self):
        m = self.model
        m[23].Unit = m[19]
        self.rejected()
        m[23].Unit = None
        for units in ([m[5]], [m[5], m[19], m[19]]):
            m[3].Units = units
            self.rejected()
        m[3].Units = [m[5], m[19]]
        m.create_entity("IfcProject", UnitsInContext=m[3])
        self.rejected()

    def test_dimensions_and_prefixes(self):
        m = self.model
        for n, attr, value in (
            (17, "Unit", m[5]),
            (17, "Exponent", 2),
            (18, "Exponent", 1),
            (16, "Prefix", "MILLI"),
            (15, "Name", "SECOND"),
            (19, "Elements", [m[17], m[18], m[18]]),
            (19, "UnitType", "MASSFLOWRATEUNIT"),
            (19, "UserDefinedType", "CFM"),
        ):
            with self.subTest(n=n, attr=attr):
                original = getattr(m[n], attr)
                setattr(m[n], attr, value)
                self.rejected()
                setattr(m[n], attr, original)
        m[15].UnitType, m[15].Name, m[17].Exponent = "VOLUMEUNIT", "CUBIC_METRE", 1
        m[19].Elements = [m[18], m[17]]
        self.assertEqual(self.read()["capacityMilliCfm"]["value"], 52972)

    def test_missing_inherited_and_competing_ratings(self):
        m = self.model
        for name in ("Pset_OregonFanRatings", " pset_oregonfanratings "):
            m[25].Name = name
            self.rejected()
        m[25].Name = "Other"
        for name in ("RatedFlowRate", " ratedflowrate ", "CapacityMilliCfm"):
            m[26].Name = name
            self.rejected()
        m[26].Name = "Reference"
        m[22].HasProperties = [m[23], m[23]]
        self.rejected()
        m[22].HasProperties = [m[23]]
        kind = m.create_entity("IfcFanType", HasPropertySets=[m[22]])
        m.create_entity(
            "IfcRelDefinesByType", RelatingType=kind, RelatedObjects=[m[20]]
        )
        self.rejected()
        m.remove(m[24])
        self.rejected()

    def test_shared_or_repeated_assignment(self):
        m = self.model
        other = m.create_entity("IfcFan", GlobalId=guid(30))
        for subject in (other, m[20]):
            m[24].RelatedObjects = [m[20], subject]
            self.rejected()
        m[24].RelatedObjects = [m[20]]
        link = m.create_entity(
            "IfcRelDefinesByProperties",
            RelatedObjects=[other],
            RelatingPropertyDefinition=m[22],
        )
        self.rejected()
        m.remove(link)
        m.create_entity("IfcPropertySet", Name="Other fan", HasProperties=[m[23]])
        self.rejected()

    def test_grouped_and_nested_sources(self):
        import ifcopenshell

        step = STEP.split("#27=")[0] + "ENDSEC;\nEND-ISO-10303-21;\n"
        step = step.replace("(#20),#22", "(#20),IFCPROPERTYSETDEFINITIONSET((#22,#25))")
        m = self.model = ifcopenshell.file.from_string(step)
        self.assertEqual(self.read()["capacityMilliCfm"]["value"], 52972)
        m[25].HasProperties = [
            m.create_entity("IfcComplexProperty", Name="Detail", HasProperties=[m[26]])
        ]
        m[26].Name = "RatedFlowRate"
        self.rejected()
        self.model = ifcopenshell.file.from_string(step.replace("#22,#25", "#22,#22"))
        self.rejected()

    def test_single_positive_volumetric_measure_only(self):
        m = self.model
        for value in (
            None,
            m.create_entity("IfcReal", 0.025),
            m.create_entity("IfcVolumeMeasure", 0.025),
            m.create_entity("IfcLabel", "0.025"),
            m.create_entity("IfcVolumetricFlowRateMeasure", -0.025),
            m.create_entity("IfcVolumetricFlowRateMeasure", 0.0),
        ):
            m[23].NominalValue = value
            self.rejected()
        m[22].HasProperties = [
            m.create_entity("IfcPropertyBoundedValue", Name="RatedFlowRate")
        ]
        self.rejected()

    def test_malformed_step_readings(self):
        import ifcopenshell

        for literal in ("'0.025'", ".T.", "1.E999", "1.E-900"):
            with self.subTest(literal=literal):
                self.model = ifcopenshell.file.from_string(
                    STEP.replace("0.025", literal)
                )
                self.rejected()


if __name__ == "__main__":
    unittest.main()
