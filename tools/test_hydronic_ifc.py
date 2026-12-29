"""Direct unit tests for IFC4 hydronic pipe segment service extraction."""

import importlib.util
import json
import unittest
from copy import deepcopy

if __package__:
    from .hydronic_ifc import hydronic
else:
    from hydronic_ifc import hydronic


def guid(number):
    return f"{number:022d}"


PROJECT = 1
BUILDING = 20
PIPE, PEER, OTHER_PIPE = 30, 31, 32
PSET, REL_PSET, PROP_REF = 40, 41, 42
PSET_OTHER, REL_PSET_OTHER, PROP_REF_OTHER = 45, 46, 47
SYSTEM, ASSIGN = 50, 51
SYSTEM_OTHER, ASSIGN_OTHER = 55, 56
CONTAIN = 60
AGG_PROJECT = 70

ENTRY = {
    "edition": "2023 ORSC",
    "recordRef": "PRIVATE-HYD-0",
    "source": "PRIVATE-PROJECT",
    "scopeConfirmed": True,
    "exceptionsCleared": True,
    "recordConfirmed": True,
    "inventoryConfirmed": True,
    "system": guid(SYSTEM),
    "systemConfirmed": True,
}

PRIVATE = ("PRIVATE-HYD-0", "PRIVATE-PROJECT", guid(PIPE), guid(SYSTEM), guid(ASSIGN))

STEP = f"""ISO-10303-21;
HEADER;
FILE_DESCRIPTION(('ViewDefinition [DesignTransferView]'),'2;1');
FILE_NAME('hydronic.ifc','2026-12-29T00:00:00',('Oregon Lean'),('Oregon Lean'),'Oregon Lean','Oregon Lean','');
FILE_SCHEMA(('IFC4'));
ENDSEC;
DATA;
#{PROJECT}=IFCPROJECT('{guid(PROJECT)}',$,'Hydronic survey',$,$,$,$,(#2),#3);
#2=IFCGEOMETRICREPRESENTATIONCONTEXT($,'Model',3,1.E-6,#4,$);
#3=IFCUNITASSIGNMENT((#5));
#4=IFCAXIS2PLACEMENT3D(#6,$,$);
#5=IFCSIUNIT(*,.LENGTHUNIT.,.MILLI.,.METRE.);
#6=IFCCARTESIANPOINT((0.,0.,0.));
#9=IFCLOCALPLACEMENT($,#4);
#{BUILDING}=IFCBUILDING('{guid(BUILDING)}',$,'House',$,$,#9,$,$,.ELEMENT.,$,$,$);
#{AGG_PROJECT}=IFCRELAGGREGATES('{guid(AGG_PROJECT)}',$,$,$,#{PROJECT},(#{BUILDING}));
#{PIPE}=IFCPIPESEGMENT('{guid(PIPE)}',$,'Supply',$,$,#9,$,$,.RIGIDSEGMENT.);
#{PEER}=IFCPIPESEGMENT('{guid(PEER)}',$,'Return',$,$,#9,$,$,.FLEXIBLESEGMENT.);
#{OTHER_PIPE}=IFCPIPESEGMENT('{guid(OTHER_PIPE)}',$,'Loop',$,$,#9,$,$,.FLEXIBLESEGMENT.);
#{CONTAIN}=IFCRELCONTAINEDINSPATIALSTRUCTURE('{guid(CONTAIN)}',$,$,$,(#{PIPE},#{PEER},#{OTHER_PIPE}),#{BUILDING});
#{PROP_REF}=IFCPROPERTYSINGLEVALUE('RecordRef',$,IFCIDENTIFIER('PRIVATE-HYD-0'),$);
#{PSET}=IFCPROPERTYSET('{guid(PSET)}',$,'OregonHydronic',$,(#{PROP_REF}));
#{REL_PSET}=IFCRELDEFINESBYPROPERTIES('{guid(REL_PSET)}',$,$,$,(#{PIPE}),#{PSET});
#{PROP_REF_OTHER}=IFCPROPERTYSINGLEVALUE('RecordRef',$,IFCIDENTIFIER('PRIVATE-HYD-1'),$);
#{PSET_OTHER}=IFCPROPERTYSET('{guid(PSET_OTHER)}',$,'OregonHydronic',$,(#{PROP_REF_OTHER}));
#{REL_PSET_OTHER}=IFCRELDEFINESBYPROPERTIES('{guid(REL_PSET_OTHER)}',$,$,$,(#{OTHER_PIPE}),#{PSET_OTHER});
#{SYSTEM}=IFCDISTRIBUTIONSYSTEM('{guid(SYSTEM)}',$,'Hydronic',$,'Hydronic',$,.HEATING.);
#{ASSIGN}=IFCRELASSIGNSTOGROUP('{guid(ASSIGN)}',$,$,$,(#{PIPE},#{PEER}),$,#{SYSTEM});
#{SYSTEM_OTHER}=IFCDISTRIBUTIONSYSTEM('{guid(SYSTEM_OTHER)}',$,'GroundLoop',$,'GroundSourceLoop',$,.USERDEFINED.);
#{ASSIGN_OTHER}=IFCRELASSIGNSTOGROUP('{guid(ASSIGN_OTHER)}',$,$,$,(#{OTHER_PIPE}),.PRODUCT.,#{SYSTEM_OTHER});
ENDSEC;
END-ISO-10303-21;
"""


@unittest.skipUnless(
    importlib.util.find_spec("ifcopenshell"), "optional IFC dependency"
)
class Hydronic(unittest.TestCase):
    def setUp(self):
        self.reset()

    def reset(self):
        import ifcopenshell

        ifcopenshell.get_log()
        self.model = ifcopenshell.file.from_string(STEP)
        self.assertFalse(ifcopenshell.get_log())
        self.entry = deepcopy(ENTRY)
        self.trace = {"existing": True}

    def run_adapter(self, pipe=PIPE, entry=None, trace=None):
        return hydronic(
            self.model[pipe] if isinstance(pipe, int) else pipe,
            self.entry if entry is None else entry,
            self.trace if trace is None else trace,
        )

    def rejected(self, pipe=PIPE, entry=None, trace=None):
        target_trace = self.trace if trace is None else trace
        before = deepcopy(target_trace) if isinstance(target_trace, dict) else None
        with self.assertRaises(ValueError) as caught:
            self.run_adapter(pipe=pipe, entry=entry, trace=trace)
        if isinstance(target_trace, dict):
            self.assertEqual(target_trace, before)
        exc = caught.exception
        while exc is not None:
            for text in PRIVATE:
                self.assertNotIn(text, str(exc))
            exc = exc.__cause__ or exc.__context__

    def relate(self, kind, number, **attributes):
        return self.model.create_entity(kind, GlobalId=guid(number), **attributes)

    def add_pset(self, obj, name, ref, number=910):
        prop = self.model.createIfcPropertySingleValue(
            "RecordRef", None, self.model.createIfcIdentifier(ref), None
        )
        definition = self.model.createIfcPropertySet(
            guid(number), None, name, None, [prop]
        )
        rel = self.model.createIfcRelDefinesByProperties(
            guid(number + 1), None, None, None, [obj], definition
        )
        return definition, rel, prop

    def test_schema_validation_all_services_and_segment_kinds(self):
        import ifcopenshell.validate

        express = bool(importlib.util.find_spec("pytest"))
        for segment_kind in ("RIGIDSEGMENT", "FLEXIBLESEGMENT"):
            for predefined, obj_type, service in (
                ("HEATING", "Hydronic", "hydronic"),
                ("HEATING", "FloorHeating", "floor"),
                ("USERDEFINED", "GroundSourceLoop", "ground"),
            ):
                with self.subTest(
                    segment_kind=segment_kind,
                    predefined=predefined,
                    obj_type=obj_type,
                ):
                    self.reset()
                    self.model[PIPE].PredefinedType = segment_kind
                    self.model[SYSTEM].PredefinedType = predefined
                    self.model[SYSTEM].ObjectType = obj_type
                    logger = ifcopenshell.validate.json_logger()
                    ifcopenshell.validate.validate(
                        self.model, logger, express_rules=express
                    )
                    self.assertEqual(logger.statements, [])
                    result = self.run_adapter()
                    self.assertEqual(result, {"service": service})
                    self.assertEqual(list(result), ["service"])
                    self.assertEqual(
                        self.trace,
                        {
                            "existing": True,
                            "system": guid(SYSTEM),
                            "assignment": guid(ASSIGN),
                            "service": service,
                        },
                    )
                    json.dumps(self.trace)

    def test_second_system_and_shared_system_members(self):
        # Independent ground-source loop pipe in the same model.
        entry = {
            **self.entry,
            "recordRef": "PRIVATE-HYD-1",
            "system": guid(SYSTEM_OTHER),
        }
        trace = {}
        self.assertEqual(
            self.run_adapter(pipe=OTHER_PIPE, entry=entry, trace=trace),
            {"service": "ground"},
        )
        self.assertEqual(
            trace,
            {
                "system": guid(SYSTEM_OTHER),
                "assignment": guid(ASSIGN_OTHER),
                "service": "ground",
            },
        )

        # Peer segment in the same system with its own OregonHydronic PSet.
        self.add_pset(self.model[PEER], "OregonHydronic", "PRIVATE-HYD-2", number=900)
        peer_trace = {}
        self.assertEqual(
            self.run_adapter(
                pipe=PEER,
                entry={**self.entry, "recordRef": "PRIVATE-HYD-2"},
                trace=peer_trace,
            ),
            {"service": "hydronic"},
        )
        self.assertEqual(peer_trace["system"], guid(SYSTEM))

        # System with a second unweighted link for a separate segment is allowed.
        extra = self.relate("IfcPipeSegment", 905, PredefinedType="RIGIDSEGMENT")
        self.relate(
            "IfcRelAssignsToGroup",
            906,
            RelatedObjects=(extra,),
            RelatingGroup=self.model[SYSTEM],
        )
        self.assertEqual(self.run_adapter(), {"service": "hydronic"})

    def test_optional_context_spatial_and_port_relations(self):
        # Minimal manifest with only system + systemConfirmed is accepted.
        minimal = {"system": guid(SYSTEM), "systemConfirmed": True}
        self.assertEqual(self.run_adapter(entry=minimal), {"service": "hydronic"})

        # Partial review_context with False booleans is accepted.
        partial = {
            "edition": "2023 ORSC",
            "scopeConfirmed": False,
            "system": guid(SYSTEM),
            "systemConfirmed": True,
        }
        self.assertEqual(self.run_adapter(entry=partial), {"service": "hydronic"})

        # Uncontained pipe and IfcRelServicesBuildings on system are accepted.
        self.model.remove(self.model[CONTAIN])
        self.relate(
            "IfcRelServicesBuildings",
            900,
            RelatingSystem=self.model[SYSTEM],
            RelatedBuildings=(self.model[BUILDING],),
        )
        self.assertEqual(self.run_adapter(), {"service": "hydronic"})

        # Nested IfcDistributionPort (unassigned or assigned to same system) is accepted.
        port = self.relate("IfcDistributionPort", 901)
        self.relate(
            "IfcRelNests",
            902,
            RelatingObject=self.model[PIPE],
            RelatedObjects=(port,),
        )
        self.assertEqual(self.run_adapter(), {"service": "hydronic"})
        self.relate(
            "IfcRelAssignsToGroup",
            903,
            RelatedObjects=(port,),
            RelatingGroup=self.model[SYSTEM],
        )
        self.assertEqual(self.run_adapter(), {"service": "hydronic"})

    def test_non_ifc4_schema_rejected(self):
        import ifcopenshell

        for schema, kind in (("IFC2X3", "IfcFlowSegment"), ("IFC4X3", "IfcPipeSegment")):
            with self.subTest(schema=schema):
                model = ifcopenshell.file(schema=schema)
                pipe = model.create_entity(kind, GlobalId=guid(PIPE))
                self.rejected(pipe=pipe)

    def test_malformed_manifest_and_arguments(self):
        base = deepcopy(self.entry)
        mutations = {
            "unconfirmed": {"systemConfirmed": False},
            "truthy int confirm": {"systemConfirmed": 1},
            "text confirm": {"systemConfirmed": "true"},
            "none confirm": {"systemConfirmed": None},
            "none system": {"system": None},
            "int system": {"system": SYSTEM},
            "list system": {"system": [guid(SYSTEM)]},
            "empty system": {"system": ""},
            "padded system": {"system": guid(SYSTEM) + " "},
            "wrong system": {"system": guid(SYSTEM_OTHER)},
            "pipe guid as system": {"system": guid(PIPE)},
            "assign guid as system": {"system": guid(ASSIGN)},
            "extra service override": {"service": "hydronic"},
            "extra note": {"note": "manufacturer approved"},
            "extra group": {"group": guid(SYSTEM)},
            "bad context bool str": {"recordConfirmed": "yes"},
            "bad context bool int": {"scopeConfirmed": 1},
            "bad recordRef": {"recordRef": None},
            "bad edition": {"edition": 2023},
            "bad source": {"source": 42},
        }
        for label, change in mutations.items():
            with self.subTest(label):
                self.entry = {**base, **change}
                self.rejected()
        for missing in ("system", "systemConfirmed"):
            with self.subTest(missing=missing):
                self.entry = {k: v for k, v in base.items() if k != missing}
                self.rejected()
        for bad_entry in (None, [], "entry", 1):
            with self.subTest(bad_entry=bad_entry):
                self.rejected(entry=bad_entry)
        for bad_trace in (None, [], "trace", 1):
            with self.subTest(bad_trace=bad_trace), self.assertRaises(ValueError):
                hydronic(self.model[PIPE], base, bad_trace)
        for bad_product in (None, "pipe", object()):
            with self.subTest(bad_product=bad_product):
                self.rejected(pipe=bad_product)

    def test_invalid_product_class_and_predefined_type(self):
        for kind in ("CULVERT", "GUTTER", "SPOOL", "USERDEFINED", "NOTDEFINED", None):
            with self.subTest(predefined=kind):
                self.reset()
                self.model[PIPE].PredefinedType = kind
                self.rejected()

        for label, make in (
            (
                "pipe fitting",
                lambda: self.relate("IfcPipeFitting", 950, PredefinedType="BEND"),
            ),
            (
                "duct segment",
                lambda: self.relate(
                    "IfcDuctSegment", 950, PredefinedType="RIGIDSEGMENT"
                ),
            ),
            ("flow segment", lambda: self.relate("IfcFlowSegment", 950)),
            (
                "boiler",
                lambda: self.relate("IfcBoiler", 950, PredefinedType="WATER"),
            ),
            (
                "proxy",
                lambda: self.relate(
                    "IfcBuildingElementProxy",
                    950,
                    ObjectType="HydronicPipe",
                    PredefinedType="USERDEFINED",
                ),
            ),
        ):
            with self.subTest(product_class=label):
                self.reset()
                other = make()
                self.add_pset(other, "OregonHydronic", "PRIVATE-HYD-0", number=951)
                self.model[ASSIGN].RelatedObjects = (other,)
                self.rejected(pipe=other)

    def test_occurrence_pset_requirements(self):
        # Missing OregonHydronic PSet (incomplete).
        self.model.remove(self.model[REL_PSET])
        self.rejected()

        # Wrong PSet name or case/whitespace mismatch.
        for bad_name in ("OregonOther", "oregonhydronic", "OregonHydronic ", ""):
            with self.subTest(bad_name=bad_name):
                self.reset()
                self.model[PSET].Name = bad_name
                self.rejected()

        # Duplicate OregonHydronic PSet on the same pipe.
        self.reset()
        self.add_pset(self.model[PIPE], "OregonHydronic", "PRIVATE-HYD-0", number=910)
        self.rejected()

        # Case-colliding near-miss PSet alongside OregonHydronic.
        self.reset()
        self.add_pset(self.model[PIPE], "oregonhydronic", "PRIVATE-HYD-0", number=910)
        self.rejected()

        # IfcElementQuantity named OregonHydronic instead of IfcPropertySet.
        self.reset()
        self.model.remove(self.model[REL_PSET])
        qty = self.model.create_entity("IfcQuantityCount", Name="Count", CountValue=1.0)
        qset = self.relate(
            "IfcElementQuantity", 912, Name="OregonHydronic", Quantities=(qty,)
        )
        self.relate(
            "IfcRelDefinesByProperties",
            913,
            RelatedObjects=(self.model[PIPE],),
            RelatingPropertyDefinition=qset,
        )
        self.rejected()

        # Empty HasProperties on OregonHydronic.
        self.reset()
        self.model[PSET].HasProperties = ()
        self.rejected()

        # Shared OregonHydronic PSet via RelatedObjects.
        self.reset()
        self.model[REL_PSET].RelatedObjects = (self.model[PIPE], self.model[PEER])
        self.rejected()

        # Shared OregonHydronic PSet via a second IfcRelDefinesByProperties.
        self.reset()
        self.relate(
            "IfcRelDefinesByProperties",
            914,
            RelatedObjects=(self.model[PEER],),
            RelatingPropertyDefinition=self.model[PSET],
        )
        self.rejected()

        # Shared property entity between two PSets.
        self.reset()
        self.model[PSET_OTHER].HasProperties = (self.model[PROP_REF],)
        self.rejected()

        # OregonHydronic wrapped in IfcPropertySetDefinitionSet.
        import ifcopenshell

        wrapped_step = STEP.replace(
            f"#{REL_PSET}=IFCRELDEFINESBYPROPERTIES('{guid(REL_PSET)}',$,$,$,(#{PIPE}),#{PSET});",
            f"#{REL_PSET}=IFCRELDEFINESBYPROPERTIES('{guid(REL_PSET)}',$,$,$,(#{PIPE}),IFCPROPERTYSETDEFINITIONSET((#{PSET})));",
        )
        self.model = ifcopenshell.file.from_string(wrapped_step)
        self.entry = deepcopy(ENTRY)
        self.trace = {"existing": True}
        self.rejected()

        # OregonHydronic placed on the system in addition to the pipe.
        self.reset()
        self.add_pset(self.model[SYSTEM], "OregonHydronic", "PRIVATE-HYD-0", number=916)
        self.rejected()

        # OregonHydronic placed only on the system (missing from pipe).
        self.reset()
        self.model[REL_PSET].RelatedObjects = (self.model[SYSTEM],)
        self.rejected()

        # OregonHydronic also referenced by a type's HasPropertySets.
        self.reset()
        self.relate(
            "IfcPipeSegmentType",
            918,
            PredefinedType="RIGIDSEGMENT",
            HasPropertySets=(self.model[PSET],),
        )
        self.rejected()

    def test_invalid_system_classifications(self):
        for predefined, obj_type in (
            ("HEATING", None),
            ("HEATING", ""),
            ("HEATING", "hydronic"),
            ("HEATING", "Hydronic "),
            ("HEATING", "floor"),
            ("HEATING", "FloorHeating "),
            ("HEATING", "GroundSourceLoop"),
            ("HEATING", "Steam"),
            ("USERDEFINED", None),
            ("USERDEFINED", "Hydronic"),
            ("USERDEFINED", "FloorHeating"),
            ("USERDEFINED", "groundsourceloop"),
            ("USERDEFINED", "GroundSource"),
            ("NOTDEFINED", "Hydronic"),
            ("NOTDEFINED", "GroundSourceLoop"),
            (None, "Hydronic"),
            ("DOMESTICHOTWATER", "Hydronic"),
            ("CHILLEDWATER", "Hydronic"),
            ("REFRIGERATION", None),
            ("VENTILATION", "Hydronic"),
        ):
            with self.subTest(predefined=predefined, obj_type=obj_type):
                self.reset()
                self.model[SYSTEM].PredefinedType = predefined
                self.model[SYSTEM].ObjectType = obj_type
                self.rejected()

    def test_conflicting_grouping_and_ambiguous_membership(self):
        # Ungrouped pipe (incomplete).
        self.model[ASSIGN].RelatedObjects = (self.model[PEER],)
        self.rejected()

        # No assignment entity at all.
        self.reset()
        self.model.remove(self.model[ASSIGN])
        self.rejected()

        # Pipe assigned to a second conflicting distribution system or any extra group.
        for label, kind, fields in (
            (
                "floor heating system",
                "IfcDistributionSystem",
                {"PredefinedType": "HEATING", "ObjectType": "FloorHeating"},
            ),
            (
                "ground loop system",
                "IfcDistributionSystem",
                {"PredefinedType": "USERDEFINED", "ObjectType": "GroundSourceLoop"},
            ),
            (
                "same hydronic system kind",
                "IfcDistributionSystem",
                {"PredefinedType": "HEATING", "ObjectType": "Hydronic"},
            ),
            (
                "domestic water system",
                "IfcDistributionSystem",
                {"PredefinedType": "DOMESTICCOLDWATER"},
            ),
            ("plain IfcSystem", "IfcSystem", {"ObjectType": "Hydronic"}),
            ("plain IfcGroup", "IfcGroup", {"ObjectType": "Hydronic"}),
            ("unrelated IfcGroup", "IfcGroup", {}),
            ("IfcZone", "IfcZone", {"ObjectType": "HeatingZone"}),
            ("IfcBuildingSystem", "IfcBuildingSystem", {"PredefinedType": "NOTDEFINED"}),
            (
                "IfcDistributionCircuit",
                "IfcDistributionCircuit",
                {"PredefinedType": "HEATING", "ObjectType": "Hydronic"},
            ),
        ):
            with self.subTest(extra_group=label):
                self.reset()
                other = self.relate(kind, 920, **fields)
                self.relate(
                    "IfcRelAssignsToGroup",
                    921,
                    RelatedObjects=(self.model[PIPE],),
                    RelatingGroup=other,
                )
                self.rejected()

        # Pipe assigned twice to the same system via two IfcRelAssignsToGroup links.
        self.reset()
        self.relate(
            "IfcRelAssignsToGroup",
            922,
            RelatedObjects=(self.model[PIPE],),
            RelatingGroup=self.model[SYSTEM],
        )
        self.rejected()

        # Pipe listed twice in the same RelatedObjects tuple.
        self.reset()
        self.model[ASSIGN].RelatedObjects = (self.model[PIPE], self.model[PIPE])
        self.rejected()

        # Duplicate peer member in RelatedObjects.
        self.reset()
        self.model[ASSIGN].RelatedObjects = (
            self.model[PIPE],
            self.model[PEER],
            self.model[PEER],
        )
        self.rejected()

        # Wrong group class instead of exact IfcDistributionSystem.
        for label, kind, fields in (
            (
                "circuit",
                "IfcDistributionCircuit",
                {"PredefinedType": "HEATING", "ObjectType": "Hydronic"},
            ),
            ("system", "IfcSystem", {"ObjectType": "Hydronic"}),
            ("group", "IfcGroup", {"ObjectType": "Hydronic"}),
            ("zone", "IfcZone", {"ObjectType": "Hydronic"}),
            ("building system", "IfcBuildingSystem", {"ObjectType": "Hydronic"}),
        ):
            with self.subTest(wrong_group_class=label):
                self.reset()
                self.model.remove(self.model[ASSIGN])
                self.model.remove(self.model[SYSTEM])
                wrong = self.relate(kind, SYSTEM, **fields)
                self.relate(
                    "IfcRelAssignsToGroup",
                    ASSIGN,
                    RelatedObjects=(self.model[PIPE],),
                    RelatingGroup=wrong,
                )
                self.rejected()

        # Weighted IfcRelAssignsToGroupByFactor on pipe's link or sibling link.
        self.reset()
        self.model.remove(self.model[ASSIGN])
        self.relate(
            "IfcRelAssignsToGroupByFactor",
            ASSIGN,
            RelatedObjects=(self.model[PIPE],),
            RelatingGroup=self.model[SYSTEM],
            Factor=1.0,
        )
        self.rejected()

        self.reset()
        self.relate(
            "IfcRelAssignsToGroupByFactor",
            923,
            RelatedObjects=(self.model[PEER],),
            RelatingGroup=self.model[SYSTEM],
            Factor=0.5,
        )
        self.rejected()

        # Contradictory RelatedObjectsType.
        for bad_type in (
            "ACTOR",
            "PROCESS",
            "GROUP",
            "CONTROL",
            "RESOURCE",
            "PROJECT",
            "NOTDEFINED",
        ):
            with self.subTest(related_objects_type=bad_type):
                self.reset()
                self.model[ASSIGN].RelatedObjectsType = bad_type
                self.rejected()

        # System grouped into a parent group or parent distribution system.
        for kind, fields in (
            ("IfcDistributionSystem", {"PredefinedType": "HEATING", "ObjectType": "FloorHeating"}),
            ("IfcGroup", {}),
        ):
            with self.subTest(parent_group=kind):
                self.reset()
                parent = self.relate(kind, 924, **fields)
                self.relate(
                    "IfcRelAssignsToGroup",
                    925,
                    RelatedObjects=(self.model[SYSTEM],),
                    RelatingGroup=parent,
                )
                self.rejected()

        # System containing a nested sub-group or sub-system.
        for kind in ("IfcGroup", "IfcDistributionSystem"):
            with self.subTest(sub_group=kind):
                self.reset()
                sub = self.relate(kind, 926)
                self.model[ASSIGN].RelatedObjects = (self.model[PIPE], sub)
                self.rejected()

        # Port on pipe assigned to a conflicting group/system (nested or HasPorts).
        for via in ("nests", "has_ports"):
            with self.subTest(port_via=via):
                self.reset()
                port = self.relate("IfcDistributionPort", 927)
                if via == "nests":
                    self.relate(
                        "IfcRelNests",
                        928,
                        RelatingObject=self.model[PIPE],
                        RelatedObjects=(port,),
                    )
                else:
                    self.relate(
                        "IfcRelConnectsPortToElement",
                        928,
                        RelatingPort=port,
                        RelatedElement=self.model[PIPE],
                    )
                self.relate(
                    "IfcRelAssignsToGroup",
                    929,
                    RelatedObjects=(port,),
                    RelatingGroup=self.model[SYSTEM_OTHER],
                )
                self.rejected()

    def test_occurrence_types_declarations_and_decomposition(self):
        # Occurrence type on pipe (even with matching PredefinedType).
        style = self.relate(
            "IfcPipeSegmentType", 940, PredefinedType="RIGIDSEGMENT"
        )
        self.relate(
            "IfcRelDefinesByType",
            941,
            RelatedObjects=(self.model[PIPE],),
            RelatingType=style,
        )
        self.rejected()

        # Occurrence type on system.
        self.reset()
        sys_type = self.relate("IfcTypeObject", 940, Name="SystemType")
        self.relate(
            "IfcRelDefinesByType",
            941,
            RelatedObjects=(self.model[SYSTEM],),
            RelatingType=sys_type,
        )
        self.rejected()

        # IfcRelDefinesByObject on pipe or system.
        for target in (PIPE, SYSTEM):
            with self.subTest(declared=target):
                self.reset()
                self.relate(
                    "IfcRelDefinesByObject",
                    942,
                    RelatedObjects=(self.model[target],),
                    RelatingObject=self.model[PEER],
                )
                self.rejected()

        # Decomposition (Decomposes / IsDecomposedBy) on pipe and system.
        for target in (PIPE, SYSTEM):
            with self.subTest(decomposes=target):
                self.reset()
                self.relate(
                    "IfcRelAggregates",
                    943,
                    RelatingObject=self.model[PEER],
                    RelatedObjects=(self.model[target],),
                )
                self.rejected()
            with self.subTest(decomposed_by=target):
                self.reset()
                self.relate(
                    "IfcRelAggregates",
                    943,
                    RelatingObject=self.model[target],
                    RelatedObjects=(self.model[PEER],),
                )
                self.rejected()

        # Nesting on pipe (Nests or non-port IsNestedBy) and on system.
        self.reset()
        self.relate(
            "IfcRelNests",
            944,
            RelatingObject=self.model[PEER],
            RelatedObjects=(self.model[PIPE],),
        )
        self.rejected()

        self.reset()
        self.relate(
            "IfcRelNests",
            944,
            RelatingObject=self.model[PIPE],
            RelatedObjects=(self.model[PEER],),
        )
        self.rejected()

        for rel_args in (
            {"RelatingObject": self.model[SYSTEM_OTHER], "RelatedObjects": (self.model[SYSTEM],)},
            {"RelatingObject": self.model[SYSTEM], "RelatedObjects": (self.model[SYSTEM_OTHER],)},
        ):
            with self.subTest(system_nest=rel_args):
                self.reset()
                self.relate("IfcRelNests", 944, **rel_args)
                self.rejected()

        # Opening void on pipe.
        self.reset()
        opening = self.relate("IfcOpeningElement", 945)
        self.relate(
            "IfcRelVoidsElement",
            946,
            RelatingBuildingElement=self.model[PIPE],
            RelatedOpeningElement=opening,
        )
        self.rejected()

    def test_no_manufacturer_or_label_inference(self):
        # Manufacturer metadata, material, document, and conflicting names/labels
        # must not add legal fields or override the verified IfcDistributionSystem.
        pipe = self.model[PIPE]
        pipe.Name = "GroundSourceLoop PEX-a"
        pipe.Description = "Manufacturer approved for FloorHeating per instructions"
        pipe.ObjectType = "FloorHeating"
        pipe.Tag = "GSL-APPROVED"
        self.model[SYSTEM].Name = "FloorHeating"
        self.model[SYSTEM].Description = "GroundSourceLoop manufacturer compliant"

        mfg_props = (
            self.model.createIfcPropertySingleValue(
                "Manufacturer", None, self.model.createIfcLabel("Acme Hydronics"), None
            ),
            self.model.createIfcPropertySingleValue(
                "ModelLabel", None, self.model.createIfcLabel("GroundLoop-Pro"), None
            ),
        )
        mfg_pset = self.relate(
            "IfcPropertySet",
            960,
            Name="Pset_ManufacturerTypeInformation",
            HasProperties=mfg_props,
        )
        self.relate(
            "IfcRelDefinesByProperties",
            961,
            RelatedObjects=(pipe,),
            RelatingPropertyDefinition=mfg_pset,
        )
        material = self.model.create_entity("IfcMaterial", Name="PEX-a Oxygen Barrier")
        self.relate(
            "IfcRelAssociatesMaterial",
            962,
            RelatedObjects=(pipe,),
            RelatingMaterial=material,
        )
        doc = self.model.create_entity(
            "IfcDocumentReference",
            Identification="MFG-INSTALL-1",
            Name="ManufacturerInstructions",
        )
        self.relate(
            "IfcRelAssociatesDocument",
            963,
            RelatedObjects=(pipe,),
            RelatingDocument=doc,
        )

        result = self.run_adapter()
        self.assertEqual(result, {"service": "hydronic"})
        self.assertEqual(list(result), ["service"])

        # Removing or invalidating the system must still be rejected despite all
        # manufacturer properties, labels, material, and documents.
        self.model[SYSTEM].ObjectType = None
        self.rejected()

        self.model.remove(self.model[ASSIGN])
        self.rejected()

    def test_duplicate_and_malformed_global_ids(self):
        for target in (PIPE, PSET, REL_PSET, SYSTEM, ASSIGN):
            with self.subTest(duplicate=target):
                self.reset()
                self.model[target].GlobalId = guid(PROJECT)
                if target == SYSTEM:
                    self.entry["system"] = guid(PROJECT)
                self.rejected()

        for target in (PIPE, PSET, REL_PSET, SYSTEM, ASSIGN):
            with self.subTest(malformed=target):
                self.reset()
                self.model[target].GlobalId = "not-a-valid-ifc-guid!"
                if target == SYSTEM:
                    self.entry["system"] = "not-a-valid-ifc-guid!"
                self.rejected()


if __name__ == "__main__":
    unittest.main()
