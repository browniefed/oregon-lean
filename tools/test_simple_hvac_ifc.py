"""IFC4 supply equipment, controlled zone membership and occurrence design flow."""

import importlib.util
import unittest
from copy import deepcopy
from fractions import Fraction

if __package__:
    from .simple_hvac_ifc import simple_hvac
else:
    from simple_hvac_ifc import simple_hvac


def guid(n):
    return f"{n:022d}"


ENTRY = {
    "system": guid(21),
    "zones": [guid(28), guid(22)],
    "zonesConfirmed": True,
    "flowErrorMilliCfm": 7,
}
STEP = f"""ISO-10303-21;
HEADER;
FILE_DESCRIPTION(('ViewDefinition [DesignTransferView]'),'2;1');
FILE_NAME('hvac.ifc','2026-12-28T00:00:00',('Oregon Lean'),('Oregon Lean'),'Oregon Lean','Oregon Lean','');
FILE_SCHEMA(('IFC4'));
ENDSEC;
DATA;
#1=IFCPROJECT('{guid(1)}',$,'Supply',$,$,$,$,(#2),#3);
#2=IFCGEOMETRICREPRESENTATIONCONTEXT($,'Model',3,1.E-6,#4,$);
#3=IFCUNITASSIGNMENT((#5,#19));
#4=IFCAXIS2PLACEMENT3D(#6,$,$);
#5=IFCSIUNIT(*,.LENGTHUNIT.,$,.METRE.);
#6=IFCCARTESIANPOINT((0.,0.,0.));
#16=IFCSIUNIT(*,.TIMEUNIT.,$,.SECOND.);
#17=IFCDERIVEDUNITELEMENT(#5,3);
#18=IFCDERIVEDUNITELEMENT(#16,-1);
#19=IFCDERIVEDUNIT((#17,#18),.VOLUMETRICFLOWRATEUNIT.,$);
#20=IFCUNITARYEQUIPMENT('{guid(20)}',$,'RTU',$,$,$,$,$,.ROOFTOPUNIT.);
#21=IFCDISTRIBUTIONSYSTEM('{guid(21)}',$,'Supply',$,$,$,.AIRCONDITIONING.);
#22=IFCZONE('{guid(22)}',$,'Zone 1',$,$,$);
#23=IFCRELASSIGNSTOGROUP('{guid(23)}',$,$,$,(#20,#22,#28),$,#21);
#24=IFCPROPERTYSET('{guid(24)}',$,'OregonSupplyDesign',$,(#25));
#25=IFCPROPERTYSINGLEVALUE('DesignFlowRate',$,IFCVOLUMETRICFLOWRATEMEASURE(0.4719474432),$);
#26=IFCRELDEFINESBYPROPERTIES('{guid(26)}',$,$,$,(#20),#24);
#28=IFCZONE('{guid(28)}',$,'Zone 2',$,$,$);
#30=IFCPROPERTYSET('{guid(30)}',$,'Other',$,(#31));
#31=IFCPROPERTYSINGLEVALUE('RecordRef',$,IFCIDENTIFIER('RTU-1'),$);
#32=IFCRELDEFINESBYPROPERTIES('{guid(32)}',$,$,$,(#20),#30);
ENDSEC;
END-ISO-10303-21;
"""


@unittest.skipUnless(
    importlib.util.find_spec("ifcopenshell"), "optional IFC dependency"
)
class SimpleHvac(unittest.TestCase):
    def setUp(self):
        import ifcopenshell

        self.model = ifcopenshell.file.from_string(STEP)
        self.entry = deepcopy(ENTRY)
        self.trace = {"existing": True}

    def read(self, **changes):
        return simple_hvac(self.model[20], dict(self.entry, **changes), self.trace)

    def rejected(self, **changes):
        before = deepcopy(self.trace)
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

    def test_reviewed_inventory_and_trace(self):
        result = self.read(recordRef="RTU-1", inventoryConfirmed=True)
        self.assertEqual(
            result, {"zoneCount": 2, "designMilliCfm": {"value": 1_000_000, "error": 8}}
        )
        self.assertIs(type(result["zoneCount"]), int)
        self.assertEqual(self.entry, ENTRY)
        self.assertEqual(
            self.trace,
            {
                "existing": True,
                "system": guid(21),
                "zones": [guid(22), guid(28)],
                "flowDefinition": guid(24),
                "flowPropertyStepId": 25,
                "flowUnitStepId": 19,
                "designFlowM3PerS": 0.4719474432,
                "flowErrorMilliCfm": 7,
                "flowRoundingMilliCfm": 1,
            },
        )

    def test_single_zone_and_split_membership(self):
        m = self.model
        m[20].PredefinedType = "AIRHANDLER"
        m[21].PredefinedType = "VENTILATION"
        m[23].RelatedObjects = [m[20], m[22]]
        self.assertEqual(self.read(zones=[guid(22)])["zoneCount"], 1)
        link = m.create_entity(
            "IfcRelAssignsToGroup",
            GlobalId=guid(40),
            RelatedObjects=[m[28]],
            RelatingGroup=m[21],
        )
        self.assertEqual(self.read()["zoneCount"], 2)
        link.RelatedObjects = [m[22], m[28]]
        self.rejected()

    def test_required_review_no_supplied_readings(self):
        for key in ENTRY:
            self.entry = dict(ENTRY)
            del self.entry[key]
            self.rejected()
        self.entry = dict(ENTRY)
        for key, values in (
            ("system", (None, guid(22), [guid(21)])),
            ("zonesConfirmed", (False, 1, "true", None)),
            ("flowErrorMilliCfm", (True, False, -1, 0.1, None, "0")),
            (
                "zones",
                (
                    None,
                    (),
                    [],
                    guid(22),
                    [guid(22)],
                    [guid(22), guid(21)],
                    ENTRY["zones"] + [guid(22)],
                    ENTRY["zones"] + [guid(33)],
                ),
            ),
        ):
            for value in values:
                with self.subTest(key=key, value=value):
                    self.rejected(**{key: value})
        for key in (
            "zoneCount",
            "designMilliCfm",
            "DesignFlowRate",
            "flowMilliCfm",
            "designFlowM3PerS",
            "reading",
            "readings",
            "value",
            "error",
        ):
            self.rejected(**{key: 1})

    def test_equipment_and_unique_identities(self):
        import ifcopenshell

        m = self.model
        other = ifcopenshell.file(schema="IFC4X3").create_entity(
            "IfcUnitaryEquipment", PredefinedType="AIRHANDLER"
        )
        for obj in (None, other, m[21], m[22], m[25]):
            with self.assertRaises(ValueError):
                simple_hvac(obj, ENTRY, self.trace)
        for n in (20, 21, 22, 24, 28):
            m[30].GlobalId = guid(n)
            self.rejected()
        m[30].GlobalId = guid(30)
        m[20].GlobalId = "invalid"
        self.rejected()
        m[20].GlobalId = guid(20)
        for kind in ("NOTDEFINED", "SPLITSYSTEM", "AIRCONDITIONINGUNIT", None):
            m[20].PredefinedType = kind
            self.rejected()

    def test_missing_duplicate_or_ambiguous_members(self):
        m = self.model
        link = m[23]
        for ids in ((20,), (22, 28), (20, 20, 22, 28), (20, 22, 28, 28)):
            link.RelatedObjects = [m[n] for n in ids]
            self.rejected()
        link.RelatedObjects = [m[20]]
        self.rejected(zones=[])
        for kind in ("IfcUnitaryEquipment", "IfcGroup", "IfcSpace", "IfcSpatialZone"):
            other = m.create_entity(kind, GlobalId=guid(41))
            link.RelatedObjects = [m[20], m[22], m[28], other]
            self.rejected()
            m.remove(other)
        m.remove(link)
        self.rejected()

    def test_conflicting_systems_and_nested_zones(self):
        m = self.model
        m[21].PredefinedType = "ELECTRICAL"
        self.rejected()
        m[21].PredefinedType = "AIRCONDITIONING"
        other = m.create_entity("IfcDistributionSystem", GlobalId=guid(40))
        link = m.create_entity(
            "IfcRelAssignsToGroup",
            GlobalId=guid(41),
            RelatedObjects=[m[20]],
            RelatingGroup=other,
        )
        for n in (20, 21, 22):
            link.RelatedObjects = [m[n]]
            self.rejected()
        link.RelatingGroup = m[28]
        self.rejected()
        link.RelatedObjects = [m.create_entity("IfcSpace", GlobalId=guid(42))]
        self.assertEqual(self.read()["zoneCount"], 2)

    def test_project_si_flow_unit_only(self):
        m = self.model
        m[25].Unit = m[19]
        self.rejected()
        m[25].Unit = None
        for units in ([m[5]], [m[5], m[19], m[19]]):
            m[3].Units = units
            self.rejected()
        m[3].Units = [m[5], m[19]]
        m[5].Prefix = "MILLI"
        self.rejected()
        m[5].Prefix = None
        m[18].Exponent = 1
        self.rejected()

    def test_missing_competing_or_inherited_flow(self):
        m = self.model
        for name in ("OregonSupplyDesign", " oregonsupplydesign "):
            m[30].Name = name
            self.rejected()
        m[30].Name = "Other"
        for name in (
            "DesignFlowRate",
            " designflowrate ",
            "DesignMilliCfm",
            "ZoneCount",
        ):
            m[31].Name = name
            self.rejected()
        m[30].HasProperties = [
            m.create_entity("IfcComplexProperty", Name="Nested", HasProperties=[m[31]])
        ]
        m[31].Name = "DesignFlowRate"
        self.rejected()
        m[31].Name = "RecordRef"
        self.assertEqual(self.read()["zoneCount"], 2)
        kind = m.create_entity("IfcUnitaryEquipmentType", HasPropertySets=[m[24]])
        link = m.create_entity(
            "IfcRelDefinesByType", RelatingType=kind, RelatedObjects=[m[20]]
        )
        self.rejected()
        m.remove(link)
        self.rejected()
        m.remove(m[26])
        self.rejected()

    def test_shared_repeated_or_indirect_flow(self):
        m = self.model
        for obj in (m[20], m[21]):
            m[26].RelatedObjects = [m[20], obj]
            self.rejected()
        m[26].RelatedObjects = [m[20]]
        link = m.create_entity(
            "IfcRelDefinesByProperties",
            RelatedObjects=[m[21]],
            RelatingPropertyDefinition=m[24],
        )
        self.rejected()
        m.remove(link)
        m[24].HasProperties = [m[25], m[25]]
        self.rejected()
        m[24].HasProperties = [m[25]]
        m.create_entity("IfcPropertySet", Name="Other", HasProperties=[m[25]])
        self.rejected()

    def test_grouped_definitions_and_duplicates(self):
        import ifcopenshell

        step = STEP.split("#32=")[0] + "ENDSEC;\nEND-ISO-10303-21;\n"
        step = step.replace("(#20),#24", "(#20),IFCPROPERTYSETDEFINITIONSET((#24,#30))")
        self.model = ifcopenshell.file.from_string(step)
        self.assertEqual(self.read()["designMilliCfm"]["value"], 1_000_000)
        self.model = ifcopenshell.file.from_string(step.replace("#24,#30", "#24,#24"))
        self.rejected()

    def test_positive_single_volumetric_measure(self):
        import ifcopenshell

        for literal in ("0.", "-1.", "'0.25'", ".T.", "1.E999", "1.E-900"):
            self.model = ifcopenshell.file.from_string(
                STEP.replace("0.4719474432", literal)
            )
            self.rejected()
        m = self.model
        for value in (
            None,
            m.create_entity("IfcReal", 1.0),
            m.create_entity("IfcVolumeMeasure", 1.0),
        ):
            m[25].NominalValue = value
            self.rejected()
        m[24].HasProperties = [
            m.create_entity("IfcPropertyBoundedValue", Name="DesignFlowRate")
        ]
        self.rejected()

    def test_conversion_includes_parse_rounding_and_review_error(self):
        import ifcopenshell

        for literal, expected in (
            ("0.47194744319999999", 1_000_000),
            ("0.47194744320000001", 1_000_000),
            ("1.", 2_118_880),
            ("1000000000000.00004", None),
        ):
            self.model = ifcopenshell.file.from_string(
                STEP.replace("0.4719474432", literal)
            )
            exact = Fraction(literal) * 1000 / Fraction("0.0004719474432")
            for error in (0, 15):
                result = self.read(flowErrorMilliCfm=error)["designMilliCfm"]
                self.assertIs(type(result["value"]), int)
                self.assertIs(type(result["error"]), int)
                self.assertGreaterEqual(
                    result["error"], abs(result["value"] - exact) + error
                )
                if expected is None:
                    self.assertGreater(result["error"], error + 1)
                else:
                    self.assertEqual(result, {"value": expected, "error": error + 1})


if __name__ == "__main__":
    unittest.main()
