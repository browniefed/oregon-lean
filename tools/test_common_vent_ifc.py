"""Direct unit tests for IFC4 common vent appliance and storey counting."""

import importlib.util
import unittest
from copy import deepcopy

if __package__:
    from .common_vent_ifc import common_vent
else:
    from common_vent_ifc import common_vent


def guid(number):
    return f"{number:022d}"


PROJECT = 1
BUILDING = 21
STOREY1, STOREY2, STOREY3 = 22, 23, 24
AGG_STOREYS = 25
DUCT = 30
PSET_DUCT, REL_PSET_DUCT, PROP_REF = 31, 32, 33
APP1, APP2, APP3 = 40, 41, 42
ASSIGN = 45
CONTAIN1, CONTAIN2, CONTAIN_DUCT = 50, 51, 52
SPACE1, AGG_SPACE1 = 60, 61
DUCT_OTHER = 70
PSET_OTHER, REL_PSET_OTHER, PROP_REF_OTHER = 71, 72, 73
APP_OTHER1, APP_OTHER2 = 74, 75
ASSIGN_OTHER = 76
CONTAIN_OTHER = 77
AGG_PROJECT = 80

ENTRY = {
    "edition": "2023 ORSC",
    "recordRef": "PRIVATE-CV-0",
    "source": "PRIVATE-PROJECT",
    "scopeConfirmed": True,
    "exceptionsCleared": True,
    "recordConfirmed": True,
    "inventoryConfirmed": True,
    "appliances": [guid(APP1), guid(APP2)],
    "appliancesConfirmed": True,
}

STEP = f"""ISO-10303-21;
HEADER;
FILE_DESCRIPTION(('ViewDefinition [DesignTransferView]'),'2;1');
FILE_NAME('common-vent.ifc','2026-12-29T00:00:00',('Oregon Lean'),('Oregon Lean'),'Oregon Lean','Oregon Lean','');
FILE_SCHEMA(('IFC4'));
ENDSEC;
DATA;
#{PROJECT}=IFCPROJECT('{guid(PROJECT)}',$,'Common vent survey',$,$,$,$,(#2),#3);
#2=IFCGEOMETRICREPRESENTATIONCONTEXT($,'Model',3,1.E-6,#4,$);
#3=IFCUNITASSIGNMENT((#5));
#4=IFCAXIS2PLACEMENT3D(#6,$,$);
#5=IFCSIUNIT(*,.LENGTHUNIT.,.MILLI.,.METRE.);
#6=IFCCARTESIANPOINT((0.,0.,0.));
#9=IFCLOCALPLACEMENT($,#4);
#{BUILDING}=IFCBUILDING('{guid(BUILDING)}',$,'House',$,$,#9,$,$,.ELEMENT.,$,$,$);
#{STOREY1}=IFCBUILDINGSTOREY('{guid(STOREY1)}',$,'Level 1',$,$,#9,$,$,.ELEMENT.,0.);
#{STOREY2}=IFCBUILDINGSTOREY('{guid(STOREY2)}',$,'Level 2',$,$,#9,$,$,.ELEMENT.,3000.);
#{STOREY3}=IFCBUILDINGSTOREY('{guid(STOREY3)}',$,'Level 3',$,$,#9,$,$,.ELEMENT.,6000.);
#{AGG_STOREYS}=IFCRELAGGREGATES('{guid(AGG_STOREYS)}',$,$,$,#{BUILDING},(#{STOREY1},#{STOREY2},#{STOREY3}));
#{SPACE1}=IFCSPACE('{guid(SPACE1)}',$,'Utility',$,$,#9,$,$,.ELEMENT.,.INTERNAL.,$);
#{AGG_SPACE1}=IFCRELAGGREGATES('{guid(AGG_SPACE1)}',$,$,$,#{STOREY1},(#{SPACE1}));
#{DUCT}=IFCDUCTSEGMENT('{guid(DUCT)}',$,'CommonVent',$,$,#9,$,$,.RIGIDSEGMENT.);
#{PROP_REF}=IFCPROPERTYSINGLEVALUE('RecordRef',$,IFCIDENTIFIER('PRIVATE-CV-0'),$);
#{PSET_DUCT}=IFCPROPERTYSET('{guid(PSET_DUCT)}',$,'OregonCommonVent',$,(#{PROP_REF}));
#{REL_PSET_DUCT}=IFCRELDEFINESBYPROPERTIES('{guid(REL_PSET_DUCT)}',$,$,$,(#{DUCT}),#{PSET_DUCT});
#{APP1}=IFCUNITARYEQUIPMENT('{guid(APP1)}',$,'Furnace1',$,'GasFurnace',#9,$,$,.USERDEFINED.);
#{APP2}=IFCUNITARYEQUIPMENT('{guid(APP2)}',$,'Furnace2',$,$,#9,$,$,.AIRHANDLER.);
#{APP3}=IFCUNITARYEQUIPMENT('{guid(APP3)}',$,'Furnace3',$,$,#9,$,$,.NOTDEFINED.);
#{ASSIGN}=IFCRELASSIGNSTOPRODUCT('{guid(ASSIGN)}',$,$,$,(#{APP1},#{APP2}),$,#{DUCT});
#{CONTAIN1}=IFCRELCONTAINEDINSPATIALSTRUCTURE('{guid(CONTAIN1)}',$,$,$,(#{APP1},#{APP2}),#{STOREY1});
#{CONTAIN2}=IFCRELCONTAINEDINSPATIALSTRUCTURE('{guid(CONTAIN2)}',$,$,$,(#{APP3}),#{STOREY2});
#{CONTAIN_DUCT}=IFCRELCONTAINEDINSPATIALSTRUCTURE('{guid(CONTAIN_DUCT)}',$,$,$,(#{DUCT}),#{BUILDING});
#{DUCT_OTHER}=IFCDUCTSEGMENT('{guid(DUCT_OTHER)}',$,'OtherVent',$,$,#9,$,$,.RIGIDSEGMENT.);
#{PROP_REF_OTHER}=IFCPROPERTYSINGLEVALUE('RecordRef',$,IFCIDENTIFIER('PRIVATE-CV-1'),$);
#{PSET_OTHER}=IFCPROPERTYSET('{guid(PSET_OTHER)}',$,'OregonCommonVent',$,(#{PROP_REF_OTHER}));
#{REL_PSET_OTHER}=IFCRELDEFINESBYPROPERTIES('{guid(REL_PSET_OTHER)}',$,$,$,(#{DUCT_OTHER}),#{PSET_OTHER});
#{APP_OTHER1}=IFCUNITARYEQUIPMENT('{guid(APP_OTHER1)}',$,'Other1',$,$,#9,$,$,$);
#{APP_OTHER2}=IFCUNITARYEQUIPMENT('{guid(APP_OTHER2)}',$,'Other2',$,$,#9,$,$,.ROOFTOPUNIT.);
#{ASSIGN_OTHER}=IFCRELASSIGNSTOPRODUCT('{guid(ASSIGN_OTHER)}',$,$,$,(#{APP_OTHER1},#{APP_OTHER2}),.PRODUCT.,#{DUCT_OTHER});
#{CONTAIN_OTHER}=IFCRELCONTAINEDINSPATIALSTRUCTURE('{guid(CONTAIN_OTHER)}',$,$,$,(#{APP_OTHER1},#{APP_OTHER2}),#{STOREY2});
#{AGG_PROJECT}=IFCRELAGGREGATES('{guid(AGG_PROJECT)}',$,$,$,#{PROJECT},(#{BUILDING}));
ENDSEC;
END-ISO-10303-21;
"""


@unittest.skipUnless(
    importlib.util.find_spec("ifcopenshell"), "optional IFC dependency"
)
class CommonVent(unittest.TestCase):
    def setUp(self):
        self.reset()
        self.trace = {"existing": True}

    def reset(self):
        import ifcopenshell

        ifcopenshell.get_log()
        self.model = ifcopenshell.file.from_string(STEP)
        self.assertFalse(ifcopenshell.get_log())
        self.entry = deepcopy(ENTRY)

    def run_adapter(self, duct=DUCT, entry=None, trace=None):
        return common_vent(
            self.model[duct] if isinstance(duct, int) else duct,
            self.entry if entry is None else entry,
            self.trace if trace is None else trace,
        )

    def rejected(self, duct=DUCT, entry=None, trace=None):
        target_trace = self.trace if trace is None else trace
        before = deepcopy(target_trace) if isinstance(target_trace, dict) else None
        with self.assertRaises(ValueError):
            self.run_adapter(duct=duct, entry=entry, trace=trace)
        if isinstance(target_trace, dict):
            self.assertEqual(target_trace, before)

    def assign(self, product, *parts, number=900, obj_type=None):
        return self.model.createIfcRelAssignsToProduct(
            guid(number), None, None, None, list(parts), obj_type, product
        )

    def pset(self, obj, name, ref, number=910):
        prop = self.model.createIfcPropertySingleValue(
            "RecordRef", None, self.model.createIfcIdentifier(ref), None
        )
        definition = self.model.createIfcPropertySet(
            guid(number), None, name, None, [prop]
        )
        self.model.createIfcRelDefinesByProperties(
            guid(number + 1), None, None, None, [obj], definition
        )
        return definition

    def test_same_storey_two_appliances(self):
        result = self.run_adapter()
        self.assertEqual(result, {"applianceCount": 2, "storeyCount": 1})
        self.assertEqual(
            self.trace,
            {
                "existing": True,
                "assignment": guid(ASSIGN),
                "building": guid(BUILDING),
                "applianceStoreys": {
                    guid(APP1): guid(STOREY1),
                    guid(APP2): guid(STOREY1),
                },
            },
        )

    def test_multiple_storeys_and_three_appliances(self):
        self.model[ASSIGN].RelatedObjects = [
            self.model[APP1],
            self.model[APP2],
            self.model[APP3],
        ]
        self.entry["appliances"] = [guid(APP3), guid(APP1), guid(APP2)]
        result = self.run_adapter()
        self.assertEqual(result, {"applianceCount": 3, "storeyCount": 2})
        self.assertEqual(
            self.trace["applianceStoreys"],
            {
                guid(APP3): guid(STOREY2),
                guid(APP1): guid(STOREY1),
                guid(APP2): guid(STOREY1),
            },
        )

        # Move APP2 to storey 3 -> 3 appliances across 3 storeys.
        self.model[CONTAIN1].RelatedElements = [self.model[APP1]]
        self.model.createIfcRelContainedInSpatialStructure(
            guid(900), None, None, None, [self.model[APP2]], self.model[STOREY3]
        )
        result = self.run_adapter()
        self.assertEqual(result, {"applianceCount": 3, "storeyCount": 3})

    def test_second_independent_common_vent_in_same_model(self):
        entry = {
            **self.entry,
            "recordRef": "PRIVATE-CV-1",
            "appliances": [guid(APP_OTHER2), guid(APP_OTHER1)],
        }
        trace = {}
        self.assertEqual(
            self.run_adapter(duct=DUCT_OTHER, entry=entry, trace=trace),
            {"applianceCount": 2, "storeyCount": 1},
        )
        self.assertEqual(
            trace,
            {
                "assignment": guid(ASSIGN_OTHER),
                "building": guid(BUILDING),
                "applianceStoreys": {
                    guid(APP_OTHER2): guid(STOREY2),
                    guid(APP_OTHER1): guid(STOREY2),
                },
            },
        )

    def test_separate_containment_and_aggregation_relations(self):
        self.model[CONTAIN1].RelatedElements = [self.model[APP1]]
        self.model.createIfcRelContainedInSpatialStructure(
            guid(900), None, None, None, [self.model[APP2]], self.model[STOREY2]
        )
        self.model[AGG_STOREYS].RelatedObjects = [self.model[STOREY1]]
        self.model.createIfcRelAggregates(
            guid(901), None, None, None, self.model[BUILDING], [self.model[STOREY2]]
        )
        self.assertEqual(
            self.run_adapter(), {"applianceCount": 2, "storeyCount": 2}
        )

    def test_duct_spatial_containment_and_optional_building_composition(self):
        # Duct uncontained and building CompositionType=None are both accepted.
        self.model.remove(self.model[CONTAIN_DUCT])
        self.model[BUILDING].CompositionType = None
        self.entry["scopeConfirmed"] = False
        self.assertEqual(
            self.run_adapter(), {"applianceCount": 2, "storeyCount": 1}
        )
        # Duct contained in a storey is also accepted.
        self.model.createIfcRelContainedInSpatialStructure(
            guid(900), None, None, None, [self.model[DUCT]], self.model[STOREY1]
        )
        self.assertEqual(
            self.run_adapter(), {"applianceCount": 2, "storeyCount": 1}
        )

    def test_malformed_manifest_and_arguments(self):
        base = deepcopy(self.entry)
        mutations = {
            "unconfirmed": {"appliancesConfirmed": False},
            "truthy int": {"appliancesConfirmed": 1},
            "text confirm": {"appliancesConfirmed": "true"},
            "none confirm": {"appliancesConfirmed": None},
            "extra key": {"note": "see drawing"},
            "extra override": {"storeyCount": 1},
            "wrong confirm key": {"assignmentConfirmed": True},
            "none list": {"appliances": None},
            "single string": {"appliances": guid(APP1)},
            "tuple": {"appliances": (guid(APP1), guid(APP2))},
            "empty list": {"appliances": []},
            "one appliance": {"appliances": [guid(APP1)]},
            "duplicate gid": {"appliances": [guid(APP1), guid(APP1)]},
            "non-string item": {"appliances": [guid(APP1), APP2]},
            "empty gid": {"appliances": [guid(APP1), ""]},
            "padded gid": {"appliances": [guid(APP1), guid(APP2) + " "]},
            "bad context bool": {"recordConfirmed": "yes"},
            "bad context int": {"scopeConfirmed": 1},
            "bad record ref": {"recordRef": None},
            "bad edition": {"edition": 2023},
        }
        for label, change in mutations.items():
            with self.subTest(label):
                self.entry = {**base, **change}
                self.rejected()
        for missing in ("appliancesConfirmed", "appliances"):
            with self.subTest(missing=missing):
                self.entry = {k: v for k, v in base.items() if k != missing}
                self.rejected()
        for bad_entry in (None, [], "entry"):
            with self.subTest(bad_entry=bad_entry):
                self.rejected(entry=bad_entry)
        for bad_trace in (None, [], "trace"):
            with self.subTest(bad_trace=bad_trace), self.assertRaises(ValueError):
                common_vent(self.model[DUCT], base, bad_trace)
        with self.assertRaises(ValueError):
            common_vent(None, base, self.trace)

    def test_non_ifc4_schema_rejected(self):
        import ifcopenshell

        m = ifcopenshell.file(schema="IFC2X3")
        duct = m.create_entity("IfcFlowSegment", GlobalId=guid(30))
        with self.assertRaises(ValueError):
            common_vent(duct, self.entry, self.trace)
        self.assertEqual(self.trace, {"existing": True})

    def test_invalid_duct_classification_and_class(self):
        for kind in ("FLEXIBLESEGMENT", "USERDEFINED", "NOTDEFINED", None):
            with self.subTest(kind=kind):
                self.reset()
                self.model[DUCT].PredefinedType = kind
                self.rejected()
        self.reset()
        pipe = self.model.createIfcPipeSegment(
            guid(950), None, "Pipe", None, None, None, None, None, "RIGIDSEGMENT"
        )
        self.pset(pipe, "OregonCommonVent", "PRIVATE-CV-0")
        self.model.remove(self.model[ASSIGN])
        self.assign(pipe, self.model[APP1], self.model[APP2])
        self.rejected(duct=pipe)

    def test_duct_survey_pset_requirements(self):
        # Wrong name.
        self.model[PSET_DUCT].Name = "OregonOtherVent"
        self.rejected()
        # Duplicate occurrence PSet.
        self.reset()
        self.pset(self.model[DUCT], "OregonCommonVent", "PRIVATE-CV-0")
        self.rejected()
        # Shared PSet via RelatedObjects.
        self.reset()
        self.model[REL_PSET_DUCT].RelatedObjects = [
            self.model[DUCT],
            self.model[DUCT_OTHER],
        ]
        self.rejected()
        # Shared property entity between two PSets.
        self.reset()
        self.model[PSET_OTHER].HasProperties = [self.model[PROP_REF]]
        self.rejected()
        # Missing PSet.
        self.reset()
        self.model.remove(self.model[REL_PSET_DUCT])
        self.rejected()

    def test_assembly_omissions_extras_and_conflicts(self):
        # No assignment at all.
        self.model.remove(self.model[ASSIGN])
        self.rejected()

        # Only one appliance assigned.
        self.reset()
        self.model[ASSIGN].RelatedObjects = [self.model[APP1]]
        self.entry["appliances"] = [guid(APP1)]
        self.rejected()

        # Omission: 3rd appliance in IFC assignment missing from manifest.
        self.reset()
        self.model[ASSIGN].RelatedObjects = [
            self.model[APP1],
            self.model[APP2],
            self.model[APP3],
        ]
        self.rejected()

        # Extra appliance in manifest not in IFC assignment.
        self.reset()
        self.entry["appliances"] = [guid(APP1), guid(APP2), guid(APP3)]
        self.rejected()

        # Wrong appliance GUID in manifest.
        for bad in (guid(APP3), guid(APP_OTHER1), guid(DUCT), guid(ASSIGN), guid(999)):
            with self.subTest(bad=bad):
                self.reset()
                self.entry["appliances"] = [guid(APP1), bad]
                self.rejected()

        # Duplicate entity reference inside RelatedObjects.
        self.reset()
        self.model[ASSIGN].RelatedObjects = [self.model[APP1], self.model[APP1]]
        self.rejected()

        # Second IfcRelAssignsToProduct on same duct.
        self.reset()
        self.assign(self.model[DUCT], self.model[APP3], number=900)
        self.rejected()

        # Contradictory RelatedObjectsType.
        for bad_type in ("ACTOR", "PROCESS", "GROUP", "CONTROL", "NOTDEFINED"):
            with self.subTest(bad_type=bad_type):
                self.reset()
                self.model[ASSIGN].RelatedObjectsType = bad_type
                self.rejected()

        # Swapped assignments between two ducts.
        self.reset()
        self.model[ASSIGN].RelatingProduct = self.model[DUCT_OTHER]
        self.model[ASSIGN_OTHER].RelatingProduct = self.model[DUCT]
        self.rejected()

    def test_appliance_exclusivity_and_class(self):
        # Appliance shared by second duct.
        self.assign(self.model[DUCT_OTHER], self.model[APP1], number=900)
        self.rejected()

        # Duplicate assignment of same appliance to same duct.
        self.reset()
        self.assign(self.model[DUCT], self.model[APP1], number=900)
        self.rejected()

        # Appliance itself has an outgoing ReferencedBy assignment.
        self.reset()
        self.assign(self.model[APP1], self.model[APP3], number=900)
        self.rejected()

        # Duct itself assigned to another product.
        self.reset()
        self.assign(self.model[DUCT_OTHER], self.model[DUCT], number=900)
        self.rejected()

        # Appliance carrying OregonCommonVent PSet.
        self.reset()
        self.pset(self.model[APP1], "OregonCommonVent", "PRIVATE-CV-0")
        self.rejected()

        # Non-IfcUnitaryEquipment in RelatedObjects.
        for label, make in (
            (
                "boiler",
                lambda: self.model.createIfcBoiler(
                    guid(960), None, "Boiler", None, None, None, None, None, "WATER"
                ),
            ),
            (
                "sensor",
                lambda: self.model.createIfcSensor(
                    guid(960), None, "Sensor", None, None, None, None, None, "NOTDEFINED"
                ),
            ),
            (
                "task",
                lambda: self.model.createIfcTask(
                    guid(960), None, "Task", None, None, None, None, None, None, False
                ),
            ),
        ):
            with self.subTest(label):
                self.reset()
                other = make()
                if other.is_a("IfcElement"):
                    self.model.createIfcRelContainedInSpatialStructure(
                        guid(961), None, None, None, [other], self.model[STOREY1]
                    )
                self.model[ASSIGN].RelatedObjects = [self.model[APP1], other]
                self.entry["appliances"] = [guid(APP1), guid(960)]
                self.rejected()

    def test_ambiguous_types_declarations_and_links_on_duct_and_appliances(self):
        # Typed duct or appliance.
        for n, make_type in (
            (DUCT, "createIfcDuctSegmentType"),
            (APP1, "createIfcUnitaryEquipmentType"),
        ):
            with self.subTest(typed=n):
                self.reset()
                style = getattr(self.model, make_type)(
                    guid(940),
                    None,
                    "Style",
                    None,
                    None,
                    None,
                    None,
                    None,
                    None,
                    "NOTDEFINED",
                )
                self.model.createIfcRelDefinesByType(
                    guid(941), None, None, None, [self.model[n]], style
                )
                self.rejected()

        # Declared duct or appliance (IfcRelDefinesByObject).
        for n in (DUCT, APP1):
            with self.subTest(declared=n):
                self.reset()
                self.model.createIfcRelDefinesByObject(
                    guid(942), None, None, None, [self.model[n]], self.model[APP3]
                )
                self.rejected()

        # Aggregated, nested, port-connected, element-connected, flow-controlled, or voided.
        for n in (DUCT, APP1):
            with self.subTest(decomposes=n):
                self.reset()
                self.model.createIfcRelAggregates(
                    guid(943), None, None, None, self.model[APP3], [self.model[n]]
                )
                self.rejected()
            with self.subTest(decomposed=n):
                self.reset()
                self.model.createIfcRelAggregates(
                    guid(943), None, None, None, self.model[n], [self.model[APP3]]
                )
                self.rejected()
            with self.subTest(nested_in=n):
                self.reset()
                self.model.createIfcRelNests(
                    guid(944), None, None, None, self.model[APP3], [self.model[n]]
                )
                self.rejected()
            with self.subTest(nests_port=n):
                self.reset()
                port = self.model.createIfcDistributionPort(guid(945))
                self.model.createIfcRelNests(
                    guid(946), None, None, None, self.model[n], [port]
                )
                self.rejected()
            with self.subTest(port_rel=n):
                self.reset()
                port = self.model.createIfcDistributionPort(guid(945))
                self.model.createIfcRelConnectsPortToElement(
                    guid(946), None, None, None, port, self.model[n]
                )
                self.rejected()
            with self.subTest(connects=n):
                self.reset()
                self.model.createIfcRelConnectsElements(
                    guid(947), None, None, None, None, self.model[n], self.model[APP3]
                )
                self.rejected()
            with self.subTest(flow_control=n):
                self.reset()
                ctrl = self.model.createIfcSensor(
                    guid(948), None, "S", None, None, None, None, None, "NOTDEFINED"
                )
                self.model.createIfcRelFlowControlElements(
                    guid(949), None, None, None, [ctrl], self.model[n]
                )
                self.rejected()
            with self.subTest(opening=n):
                self.reset()
                opening = self.model.createIfcOpeningElement(guid(950))
                self.model.createIfcRelVoidsElement(
                    guid(951), None, None, None, self.model[n], opening
                )
                self.rejected()

    def test_appliance_spatial_containment_rejections(self):
        # Uncontained appliance.
        self.model[CONTAIN1].RelatedElements = [self.model[APP1]]
        self.rejected()

        # Contained in two storeys.
        self.reset()
        self.model.createIfcRelContainedInSpatialStructure(
            guid(900), None, None, None, [self.model[APP2]], self.model[STOREY2]
        )
        self.rejected()

        # Referenced in a second spatial structure.
        self.reset()
        self.model.createIfcRelReferencedInSpatialStructure(
            guid(901), None, None, None, [self.model[APP2]], self.model[STOREY2]
        )
        self.rejected()

        # Duplicated in RelatedElements of containment.
        self.reset()
        self.model[CONTAIN1].RelatedElements = [
            self.model[APP1],
            self.model[APP2],
            self.model[APP2],
        ]
        self.rejected()

        # Contained in IfcSpace instead of directly in IfcBuildingStorey.
        self.reset()
        self.model[CONTAIN1].RelatedElements = [self.model[APP1]]
        self.model.createIfcRelContainedInSpatialStructure(
            guid(902), None, None, None, [self.model[APP2]], self.model[SPACE1]
        )
        self.rejected()

        # Contained directly in IfcBuilding instead of IfcBuildingStorey.
        self.reset()
        self.model[CONTAIN1].RelatedElements = [self.model[APP1]]
        self.model.createIfcRelContainedInSpatialStructure(
            guid(903), None, None, None, [self.model[APP2]], self.model[BUILDING]
        )
        self.rejected()

    def test_storey_and_building_aggregation_rejections(self):
        # Partial, complex, or missing CompositionType on storey.
        for comp in ("PARTIAL", "COMPLEX", None):
            with self.subTest(storey_comp=comp):
                self.reset()
                self.model[STOREY1].CompositionType = comp
                self.rejected()

        # Storey decomposed into a sub-storey.
        self.reset()
        sub = self.model.createIfcBuildingStorey(
            guid(920), None, "Sub", None, None, None, None, None, "PARTIAL", None
        )
        self.model.createIfcRelAggregates(
            guid(921), None, None, None, self.model[STOREY1], [sub]
        )
        self.rejected()

        # Storey nested or declared.
        self.reset()
        self.model.createIfcRelNests(
            guid(922), None, None, None, self.model[BUILDING], [self.model[STOREY1]]
        )
        self.rejected()

        # Orphan storey (no Decomposes).
        self.reset()
        self.model[AGG_STOREYS].RelatedObjects = [
            self.model[STOREY2],
            self.model[STOREY3],
        ]
        self.rejected()

        # Storey aggregated twice into building.
        self.reset()
        self.model.createIfcRelAggregates(
            guid(923), None, None, None, self.model[BUILDING], [self.model[STOREY1]]
        )
        self.rejected()

        # Storey listed twice in same IfcRelAggregates.
        self.reset()
        self.model[AGG_STOREYS].RelatedObjects = [
            self.model[STOREY1],
            self.model[STOREY1],
            self.model[STOREY2],
        ]
        self.rejected()

        # Storey aggregated directly into IfcProject instead of IfcBuilding.
        self.reset()
        self.model[AGG_STOREYS].RelatingObject = self.model[PROJECT]
        self.rejected()

        # Storey aggregated directly into IfcSite instead of IfcBuilding.
        self.reset()
        site = self.model.createIfcSite(
            guid(924), None, "Lot", None, None, None, None, None, "ELEMENT"
        )
        self.model[AGG_STOREYS].RelatingObject = site
        self.rejected()

        # Storey aggregated into another storey instead of IfcBuilding.
        self.reset()
        self.model[AGG_STOREYS].RelatedObjects = [self.model[STOREY2]]
        self.model.createIfcRelAggregates(
            guid(925), None, None, None, self.model[STOREY2], [self.model[STOREY1]]
        )
        self.rejected()

        # Building with PARTIAL or COMPLEX CompositionType.
        for comp in ("PARTIAL", "COMPLEX"):
            with self.subTest(building_comp=comp):
                self.reset()
                self.model[BUILDING].CompositionType = comp
                self.rejected()

        # Building decomposed from another building.
        self.reset()
        outer = self.model.createIfcBuilding(
            guid(926), None, "Outer", None, None, None, None, None, "COMPLEX"
        )
        self.model[AGG_PROJECT].RelatingObject = outer
        self.rejected()

        # Building decomposed into a sub-building.
        self.reset()
        inner = self.model.createIfcBuilding(
            guid(927), None, "Wing", None, None, None, None, None, "PARTIAL"
        )
        self.model.createIfcRelAggregates(
            guid(928), None, None, None, self.model[BUILDING], [inner]
        )
        self.rejected()

        # Storey or building declared by another object.
        for n in (STOREY1, BUILDING):
            with self.subTest(declared_spatial=n):
                self.reset()
                self.model.createIfcRelDefinesByObject(
                    guid(929), None, None, None, [self.model[n]], self.model[STOREY3]
                )
                self.rejected()

        # Appliances on storeys of two different buildings.
        self.reset()
        b2 = self.model.createIfcBuilding(
            guid(930), None, "ADU", None, None, None, None, None, "ELEMENT"
        )
        s2 = self.model.createIfcBuildingStorey(
            guid(931), None, "ADU L1", None, None, None, None, None, "ELEMENT", 0.0
        )
        self.model.createIfcRelAggregates(guid(932), None, None, None, b2, [s2])
        self.model[CONTAIN1].RelatedElements = [self.model[APP1]]
        self.model.createIfcRelContainedInSpatialStructure(
            guid(933), None, None, None, [self.model[APP2]], s2
        )
        self.rejected()

    def test_duplicate_and_malformed_global_ids(self):
        for n in (
            DUCT,
            PSET_DUCT,
            REL_PSET_DUCT,
            ASSIGN,
            APP1,
            CONTAIN1,
            STOREY1,
            AGG_STOREYS,
            BUILDING,
        ):
            with self.subTest(duplicate=n):
                self.reset()
                self.model[n].GlobalId = guid(PROJECT)
                if n == APP1:
                    self.entry["appliances"] = [guid(PROJECT), guid(APP2)]
                self.rejected()

        for n in (DUCT, ASSIGN, APP1, STOREY1, BUILDING):
            with self.subTest(malformed=n):
                self.reset()
                self.model[n].GlobalId = "not-a-valid-ifc-guid!"
                if n == APP1:
                    self.entry["appliances"] = ["not-a-valid-ifc-guid!", guid(APP2)]
                self.rejected()


if __name__ == "__main__":
    unittest.main()
