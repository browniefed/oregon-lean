"""Direct unit tests for IFC4 solar loop and relief setting extraction."""

import importlib.util
import json
import unittest
from copy import deepcopy

if __package__:
    from .solar_loop_ifc import solar_loop
else:
    from solar_loop_ifc import solar_loop


def guid(number):
    return f"{number:022d}"


PROJECT = 1
BUILDING = 20
COLLECTOR, VALVE, PUMP = 30, 31, 32
OTHER_COLLECTOR, OTHER_VALVE = 35, 36
PSET, REL_PSET, PROP_REF = 40, 41, 42
SETTING, REL_SETTING, SET_REF, SET_PA, SET_ERR = 45, 46, 47, 48, 49
SYSTEM, ASSIGN, ASSIGN_PUMP = 50, 51, 52
SYSTEM_OTHER, ASSIGN_OTHER = 55, 56
CONTAIN = 60
AGG_PROJECT = 70
PSET_OTHER, REL_PSET_OTHER, PROP_REF_OTHER = 80, 81, 82
SETTING_OTHER, REL_SETTING_OTHER = 85, 86
SET_REF_OTHER, SET_PA_OTHER, SET_ERR_OTHER = 87, 88, 89

ENTRY = {
    "edition": "2023 ORSC",
    "recordRef": "PRIVATE-SOL-0",
    "source": "PRIVATE-PROJECT",
    "scopeConfirmed": True,
    "exceptionsCleared": True,
    "recordConfirmed": True,
    "inventoryConfirmed": True,
    "system": guid(SYSTEM),
    "valve": guid(VALVE),
    "loopConfirmed": True,
}

PRIVATE = (
    "PRIVATE-SOL-0",
    "PRIVATE-PROJECT",
    guid(COLLECTOR),
    guid(VALVE),
    guid(SYSTEM),
    guid(ASSIGN),
    guid(SETTING),
)

STEP = f"""ISO-10303-21;
HEADER;
FILE_DESCRIPTION(('ViewDefinition [DesignTransferView]'),'2;1');
FILE_NAME('solar-loop.ifc','2026-12-29T00:00:00',('Oregon Lean'),('Oregon Lean'),'Oregon Lean','Oregon Lean','');
FILE_SCHEMA(('IFC4'));
ENDSEC;
DATA;
#{PROJECT}=IFCPROJECT('{guid(PROJECT)}',$,'Solar loop survey',$,$,$,$,(#2),#3);
#2=IFCGEOMETRICREPRESENTATIONCONTEXT($,'Model',3,1.E-6,#4,$);
#3=IFCUNITASSIGNMENT((#5));
#4=IFCAXIS2PLACEMENT3D(#6,$,$);
#5=IFCSIUNIT(*,.LENGTHUNIT.,.MILLI.,.METRE.);
#6=IFCCARTESIANPOINT((0.,0.,0.));
#9=IFCLOCALPLACEMENT($,#4);
#{BUILDING}=IFCBUILDING('{guid(BUILDING)}',$,'House',$,$,#9,$,$,.ELEMENT.,$,$,$);
#{AGG_PROJECT}=IFCRELAGGREGATES('{guid(AGG_PROJECT)}',$,$,$,#{PROJECT},(#{BUILDING}));
#{COLLECTOR}=IFCSOLARDEVICE('{guid(COLLECTOR)}',$,'Collector',$,$,#9,$,$,.SOLARCOLLECTOR.);
#{VALVE}=IFCVALVE('{guid(VALVE)}',$,'Relief',$,$,#9,$,$,.PRESSURERELIEF.);
#{PUMP}=IFCPUMP('{guid(PUMP)}',$,'Circulator',$,$,#9,$,$,.CIRCULATOR.);
#{OTHER_COLLECTOR}=IFCSOLARDEVICE('{guid(OTHER_COLLECTOR)}',$,'Collector B',$,$,#9,$,$,.SOLARCOLLECTOR.);
#{OTHER_VALVE}=IFCVALVE('{guid(OTHER_VALVE)}',$,'Relief B',$,$,#9,$,$,.PRESSURERELIEF.);
#{CONTAIN}=IFCRELCONTAINEDINSPATIALSTRUCTURE('{guid(CONTAIN)}',$,$,$,(#{COLLECTOR},#{VALVE},#{PUMP},#{OTHER_COLLECTOR},#{OTHER_VALVE}),#{BUILDING});
#{PROP_REF}=IFCPROPERTYSINGLEVALUE('RecordRef',$,IFCIDENTIFIER('PRIVATE-SOL-0'),$);
#{PSET}=IFCPROPERTYSET('{guid(PSET)}',$,'OregonSolarLoop',$,(#{PROP_REF}));
#{REL_PSET}=IFCRELDEFINESBYPROPERTIES('{guid(REL_PSET)}',$,$,$,(#{COLLECTOR}),#{PSET});
#{SET_REF}=IFCPROPERTYSINGLEVALUE('RecordRef',$,IFCIDENTIFIER('PRIVATE-SOL-0'),$);
#{SET_PA}=IFCPROPERTYSINGLEVALUE('SettingPa',$,IFCINTEGER(1034214),$);
#{SET_ERR}=IFCPROPERTYSINGLEVALUE('SettingPaError',$,IFCINTEGER(6895),$);
#{SETTING}=IFCPROPERTYSET('{guid(SETTING)}',$,'OregonReliefSetting',$,(#{SET_REF},#{SET_PA},#{SET_ERR}));
#{REL_SETTING}=IFCRELDEFINESBYPROPERTIES('{guid(REL_SETTING)}',$,$,$,(#{VALVE}),#{SETTING});
#{SYSTEM}=IFCDISTRIBUTIONSYSTEM('{guid(SYSTEM)}',$,'Solar',$,'DirectSolarLoop',$,.HEATING.);
#{ASSIGN}=IFCRELASSIGNSTOGROUP('{guid(ASSIGN)}',$,$,$,(#{COLLECTOR},#{VALVE}),$,#{SYSTEM});
#{ASSIGN_PUMP}=IFCRELASSIGNSTOGROUP('{guid(ASSIGN_PUMP)}',$,$,$,(#{PUMP}),$,#{SYSTEM});
#{PROP_REF_OTHER}=IFCPROPERTYSINGLEVALUE('RecordRef',$,IFCIDENTIFIER('PRIVATE-SOL-1'),$);
#{PSET_OTHER}=IFCPROPERTYSET('{guid(PSET_OTHER)}',$,'OregonSolarLoop',$,(#{PROP_REF_OTHER}));
#{REL_PSET_OTHER}=IFCRELDEFINESBYPROPERTIES('{guid(REL_PSET_OTHER)}',$,$,$,(#{OTHER_COLLECTOR}),#{PSET_OTHER});
#{SET_REF_OTHER}=IFCPROPERTYSINGLEVALUE('RecordRef',$,IFCIDENTIFIER('PRIVATE-SOL-1'),$);
#{SET_PA_OTHER}=IFCPROPERTYSINGLEVALUE('SettingPa',$,IFCINTEGER(0),$);
#{SET_ERR_OTHER}=IFCPROPERTYSINGLEVALUE('SettingPaError',$,IFCINTEGER(0),$);
#{SETTING_OTHER}=IFCPROPERTYSET('{guid(SETTING_OTHER)}',$,'OregonReliefSetting',$,(#{SET_REF_OTHER},#{SET_PA_OTHER},#{SET_ERR_OTHER}));
#{REL_SETTING_OTHER}=IFCRELDEFINESBYPROPERTIES('{guid(REL_SETTING_OTHER)}',$,$,$,(#{OTHER_VALVE}),#{SETTING_OTHER});
#{SYSTEM_OTHER}=IFCDISTRIBUTIONSYSTEM('{guid(SYSTEM_OTHER)}',$,'Solar B',$,'IndirectSolarLoop',$,.HEATING.);
#{ASSIGN_OTHER}=IFCRELASSIGNSTOGROUP('{guid(ASSIGN_OTHER)}',$,$,$,(#{OTHER_VALVE},#{OTHER_COLLECTOR}),.PRODUCT.,#{SYSTEM_OTHER});
ENDSEC;
END-ISO-10303-21;
"""

RESULT = {"indirect": False, "settingPa": {"value": 1034214, "error": 6895}}


@unittest.skipUnless(
    importlib.util.find_spec("ifcopenshell"), "optional IFC dependency"
)
class SolarLoop(unittest.TestCase):
    def setUp(self):
        self.reset()

    def reset(self):
        import ifcopenshell

        ifcopenshell.get_log()
        self.model = ifcopenshell.file.from_string(STEP)
        self.assertFalse(ifcopenshell.get_log())
        self.entry = deepcopy(ENTRY)
        self.trace = {"existing": True}

    def run_adapter(self, collector=COLLECTOR, entry=None, trace=None):
        return solar_loop(
            self.model[collector] if isinstance(collector, int) else collector,
            self.entry if entry is None else entry,
            self.trace if trace is None else trace,
        )

    def rejected(self, collector=COLLECTOR, entry=None, trace=None):
        target = self.trace if trace is None else trace
        before = deepcopy(target) if isinstance(target, dict) else None
        with self.assertRaises(ValueError) as caught:
            self.run_adapter(collector=collector, entry=entry, trace=trace)
        if isinstance(target, dict):
            self.assertEqual(target, before)
        exc = caught.exception
        while exc is not None:
            for text in PRIVATE:
                self.assertNotIn(text, str(exc))
            exc = exc.__cause__ or exc.__context__

    def cases(self, mutations):
        """Each mutation alone turns the accepted fixture into a rejection."""
        for label, mutate in mutations.items():
            with self.subTest(label):
                self.reset()
                self.assertEqual(self.run_adapter(), RESULT)
                self.trace = {"existing": True}
                mutate()
                self.rejected()

    def relate(self, kind, number, **attributes):
        return self.model.create_entity(kind, GlobalId=guid(number), **attributes)

    def group(self, number, *members, system=SYSTEM, **attributes):
        return self.relate(
            "IfcRelAssignsToGroup",
            number,
            RelatedObjects=members,
            RelatingGroup=self.model[system],
            **attributes,
        )

    def add_pset(self, obj, name, number=910, ref="PRIVATE-SOL-0"):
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

    def value(self, number, kind, value):
        self.model[number].NominalValue = self.model.create_entity(kind, value)

    def test_schema_validation_both_loop_kinds(self):
        import ifcopenshell.validate

        express = bool(importlib.util.find_spec("pytest"))
        for obj_type, indirect in (
            ("DirectSolarLoop", False),
            ("IndirectSolarLoop", True),
        ):
            with self.subTest(obj_type=obj_type):
                self.reset()
                self.model[SYSTEM].ObjectType = obj_type
                logger = ifcopenshell.validate.json_logger()
                ifcopenshell.validate.validate(
                    self.model, logger, express_rules=express
                )
                self.assertEqual(logger.statements, [])
                result = self.run_adapter()
                self.assertEqual(result, {**RESULT, "indirect": indirect})
                self.assertIs(result["indirect"], indirect)
                self.assertEqual(list(result), ["indirect", "settingPa"])
                self.assertEqual(list(result["settingPa"]), ["value", "error"])
                self.assertEqual(
                    self.trace,
                    {
                        "existing": True,
                        "system": guid(SYSTEM),
                        "assignment": guid(ASSIGN),
                        "valve": guid(VALVE),
                        "setting": {
                            "definition": guid(SETTING),
                            "steps": {
                                "RecordRef": SET_REF,
                                "SettingPa": SET_PA,
                                "SettingPaError": SET_ERR,
                            },
                        },
                        "indirect": indirect,
                    },
                )
                json.dumps(self.trace)

    def test_second_loop_zero_setting_and_member_order(self):
        entry = {
            "recordRef": "PRIVATE-SOL-1",
            "system": guid(SYSTEM_OTHER),
            "valve": guid(OTHER_VALVE),
            "loopConfirmed": True,
        }
        trace = {}
        self.assertEqual(
            self.run_adapter(collector=OTHER_COLLECTOR, entry=entry, trace=trace),
            {"indirect": True, "settingPa": {"value": 0, "error": 0}},
        )
        self.assertEqual(trace["assignment"], guid(ASSIGN_OTHER))
        self.assertEqual(trace["valve"], guid(OTHER_VALVE))

    def test_accepted_context_bystanders_and_ports(self):
        partial = {
            "recordRef": "PRIVATE-SOL-0",
            "scopeConfirmed": False,
            "system": guid(SYSTEM),
            "valve": guid(VALVE),
            "loopConfirmed": True,
        }
        self.assertEqual(self.run_adapter(entry=partial), RESULT)

        self.model.remove(self.model[CONTAIN])
        self.relate(
            "IfcRelServicesBuildings",
            900,
            RelatingSystem=self.model[SYSTEM],
            RelatedBuildings=(self.model[BUILDING],),
        )
        # Other relief hardware outside the loop does not matter.
        self.relate("IfcValve", 901, PredefinedType="PRESSURERELIEF")
        # Non-relief valves and other equipment may share the system.
        self.group(
            903,
            self.relate("IfcValve", 902, PredefinedType="ISOLATING"),
            self.relate("IfcTank", 904, PredefinedType="STORAGE"),
        )
        self.assertEqual(self.run_adapter(), RESULT)

        for number, owner in ((905, COLLECTOR), (908, VALVE)):
            port = self.relate("IfcDistributionPort", number)
            self.relate(
                "IfcRelNests",
                number + 1,
                RelatingObject=self.model[owner],
                RelatedObjects=(port,),
            )
            self.assertEqual(self.run_adapter(), RESULT)
            self.group(number + 2, port)
            self.assertEqual(self.run_adapter(), RESULT)

    def test_non_ifc4_schema_rejected(self):
        import ifcopenshell

        for schema, kind in (
            ("IFC2X3", "IfcEnergyConversionDevice"),
            ("IFC4X3", "IfcSolarDevice"),
        ):
            with self.subTest(schema=schema):
                model = ifcopenshell.file(schema=schema)
                self.rejected(
                    collector=model.create_entity(kind, GlobalId=guid(COLLECTOR))
                )

    def test_malformed_manifest_and_arguments(self):
        base = deepcopy(self.entry)
        mutations = {
            "unconfirmed": {"loopConfirmed": False},
            "truthy int confirm": {"loopConfirmed": 1},
            "text confirm": {"loopConfirmed": "true"},
            "none confirm": {"loopConfirmed": None},
            "none system": {"system": None},
            "int system": {"system": SYSTEM},
            "list system": {"system": [guid(SYSTEM)]},
            "empty system": {"system": ""},
            "padded system": {"system": guid(SYSTEM) + " "},
            "wrong system": {"system": guid(SYSTEM_OTHER)},
            "assign guid as system": {"system": guid(ASSIGN)},
            "none valve": {"valve": None},
            "int valve": {"valve": VALVE},
            "list valve": {"valve": [guid(VALVE)]},
            "empty valve": {"valve": ""},
            "wrong valve": {"valve": guid(OTHER_VALVE)},
            "collector as valve": {"valve": guid(COLLECTOR)},
            "extra indirect override": {"indirect": True},
            "extra setting override": {"settingPa": 1},
            "extra note": {"note": "valve protects the collector"},
            "extra collector": {"collector": guid(COLLECTOR)},
            "bad context bool str": {"recordConfirmed": "yes"},
            "bad context bool int": {"scopeConfirmed": 1},
            "none recordRef": {"recordRef": None},
            "wrong recordRef": {"recordRef": "PRIVATE-SOL-1"},
            "empty recordRef": {"recordRef": ""},
            "bad edition": {"edition": 2023},
            "bad source": {"source": 42},
        }
        for label, change in mutations.items():
            with self.subTest(label):
                self.entry = {**base, **change}
                self.rejected()
        for missing in ("system", "valve", "loopConfirmed", "recordRef"):
            with self.subTest(missing=missing):
                self.entry = {k: v for k, v in base.items() if k != missing}
                self.rejected()
        for bad_entry in (None, [], "entry", 1):
            with self.subTest(bad_entry=bad_entry):
                self.rejected(entry=bad_entry)
        for bad_trace in (None, [], "trace", 1):
            with self.subTest(bad_trace=bad_trace), self.assertRaises(ValueError):
                solar_loop(self.model[COLLECTOR], base, bad_trace)
        for bad_product in (None, "collector", object()):
            with self.subTest(bad_product=bad_product):
                self.rejected(collector=bad_product)

    def test_collector_and_valve_identity(self):
        def typed(number, kind):
            def mutate():
                self.relate(
                    "IfcRelDefinesByType",
                    950,
                    RelatedObjects=(self.model[number],),
                    RelatingType=self.relate(kind, 951, PredefinedType="NOTDEFINED"),
                )

            return mutate

        def aggregated(number):
            def mutate():
                self.relate(
                    "IfcRelAggregates",
                    950,
                    RelatingObject=self.model[number],
                    RelatedObjects=(self.model[PUMP],),
                )

            return mutate

        def duplicate(number, other):
            def mutate():
                self.model[other].GlobalId = guid(number)

            return mutate

        def retype(number, kind):
            def mutate():
                self.model[number].PredefinedType = kind

            return mutate

        self.cases(
            {
                "solar panel": retype(COLLECTOR, "SOLARPANEL"),
                "userdefined collector": retype(COLLECTOR, "USERDEFINED"),
                "untyped collector kind": retype(COLLECTOR, None),
                "safety valve": retype(VALVE, "SAFETYCUTOFF"),
                "isolating valve": retype(VALVE, "ISOLATING"),
                "untyped valve kind": retype(VALVE, None),
                "typed collector": typed(COLLECTOR, "IfcSolarDeviceType"),
                "typed valve": typed(VALVE, "IfcValveType"),
                "aggregate collector": aggregated(COLLECTOR),
                "aggregate valve": aggregated(VALVE),
                "duplicate collector id": duplicate(COLLECTOR, PUMP),
                "duplicate valve id": duplicate(VALVE, PUMP),
                "duplicate system id": duplicate(SYSTEM, PUMP),
                "duplicate assignment id": duplicate(ASSIGN, PUMP),
                "malformed collector id": lambda: setattr(
                    self.model[COLLECTOR], "GlobalId", "short"
                ),
            }
        )
        # Subjects of another class are rejected outright.
        for number in (VALVE, PUMP, SYSTEM, BUILDING, OTHER_COLLECTOR):
            with self.subTest(number=number):
                self.reset()
                self.rejected(collector=number)

    def test_occurrence_record_requirements(self):
        def shared(pset, other):
            def mutate():
                rel = self.model[pset]
                rel.RelatedObjects = (*rel.RelatedObjects, self.model[other])

            return mutate

        def rename(pset, name):
            def mutate():
                self.model[pset].Name = name

            return mutate

        def on_type(number, kind, name):
            def mutate():
                self.relate(
                    kind,
                    950,
                    PredefinedType="NOTDEFINED",
                    HasPropertySets=(self.add_pset(self.model[PUMP], name),),
                )

            return mutate

        self.cases(
            {
                "no loop record": lambda: self.model.remove(self.model[REL_PSET]),
                "empty loop record": lambda: setattr(
                    self.model[PSET], "HasProperties", ()
                ),
                "shared loop record": shared(REL_PSET, PUMP),
                "second loop record": lambda: self.add_pset(
                    self.model[COLLECTOR], "OregonSolarLoop"
                ),
                "near loop record": lambda: self.add_pset(
                    self.model[COLLECTOR], " oregonsolarloop "
                ),
                "renamed loop record": rename(PSET, "OregonSolar"),
                "setting on collector": lambda: self.add_pset(
                    self.model[COLLECTOR], "OregonReliefSetting"
                ),
                "no setting": lambda: self.model.remove(self.model[REL_SETTING]),
                "shared setting": shared(REL_SETTING, PUMP),
                "setting shared with other valve": shared(REL_SETTING, OTHER_VALVE),
                "second setting": lambda: self.add_pset(
                    self.model[VALVE], "OregonReliefSetting"
                ),
                "near setting": lambda: self.add_pset(
                    self.model[VALVE], "oregonreliefsetting"
                ),
                "renamed setting": rename(SETTING, "OregonRelief"),
                "loop record on valve": lambda: self.add_pset(
                    self.model[VALVE], "OregonSolarLoop"
                ),
                "shared setting property": lambda: self.model.createIfcPropertySet(
                    guid(950), None, "Other", None, [self.model[SET_PA]]
                ),
                "loop record on system": lambda: self.add_pset(
                    self.model[SYSTEM], "OregonSolarLoop"
                ),
                "setting on system": lambda: self.add_pset(
                    self.model[SYSTEM], "OregonReliefSetting"
                ),
            }
        )

    def test_setting_values(self):
        def prop(name, kind, value):
            return self.model.createIfcPropertySingleValue(
                name, None, self.model.create_entity(kind, value), None
            )

        def extend(*props):
            def mutate():
                pset = self.model[SETTING]
                pset.HasProperties = (*pset.HasProperties, *props)

            return mutate

        def drop(number):
            def mutate():
                pset = self.model[SETTING]
                pset.HasProperties = tuple(
                    p for p in pset.HasProperties if p.id() != number
                )

            return mutate

        unit = self.model.by_type("IfcSIUnit")[0].id()
        self.cases(
            {
                "wrong record": lambda: self.value(
                    SET_REF, "IfcIdentifier", "PRIVATE-SOL-1"
                ),
                "padded record": lambda: self.value(
                    SET_REF, "IfcIdentifier", "PRIVATE-SOL-0 "
                ),
                "label record": lambda: self.value(
                    SET_REF, "IfcLabel", "PRIVATE-SOL-0"
                ),
                "no record": drop(SET_REF),
                "no setting": drop(SET_PA),
                "no error": drop(SET_ERR),
                "negative setting": lambda: self.value(SET_PA, "IfcInteger", -1),
                "negative error": lambda: self.value(SET_ERR, "IfcInteger", -1),
                "real setting": lambda: self.value(SET_PA, "IfcReal", 1034214.0),
                "pressure measure": lambda: self.value(
                    SET_PA, "IfcPressureMeasure", 1034214.0
                ),
                "real error": lambda: self.value(SET_ERR, "IfcReal", 0.0),
                "boolean setting": lambda: self.value(SET_PA, "IfcBoolean", True),
                "text setting": lambda: self.value(SET_PA, "IfcLabel", "150 psi"),
                "null setting": lambda: setattr(
                    self.model[SET_PA], "NominalValue", None
                ),
                "unit on setting": lambda: setattr(
                    self.model[SET_PA], "Unit", self.model[unit]
                ),
                "extra field": lambda: extend(
                    prop("ProtectsCollector", "IfcBoolean", True)
                )(),
                "case duplicate": lambda: extend(prop("settingpa", "IfcInteger", 1))(),
                "exact duplicate": lambda: extend(prop("SettingPa", "IfcInteger", 1))(),
                "psi field": lambda: setattr(self.model[SET_PA], "Name", "SettingPsi"),
            }
        )

    def test_system_classification_and_structure(self):
        def system(**attributes):
            def mutate():
                for name, value in attributes.items():
                    setattr(self.model[SYSTEM], name, value)

            return mutate

        def swap(kind, **attributes):
            def mutate():
                link = self.model[ASSIGN]
                link.RelatingGroup = self.relate(kind, 950, **attributes)

            return mutate

        self.cases(
            {
                "hydronic": system(ObjectType="Hydronic"),
                "no object type": system(ObjectType=None),
                "lower case": system(ObjectType="directsolarloop"),
                "padded": system(ObjectType="DirectSolarLoop "),
                "generic solar": system(ObjectType="SolarLoop"),
                "userdefined": system(PredefinedType="USERDEFINED"),
                "domestic hot water": system(PredefinedType="DOMESTICHOTWATER"),
                "no predefined type": system(PredefinedType=None),
                "plain system": swap("IfcSystem", ObjectType="DirectSolarLoop"),
                "plain group": swap("IfcGroup", ObjectType="DirectSolarLoop"),
                "building system": swap(
                    "IfcBuildingSystem", ObjectType="DirectSolarLoop"
                ),
                "nested system": lambda: self.relate(
                    "IfcRelNests",
                    950,
                    RelatingObject=self.model[SYSTEM],
                    RelatedObjects=(self.model[SYSTEM_OTHER],),
                ),
                "aggregated system": lambda: self.relate(
                    "IfcRelAggregates",
                    950,
                    RelatingObject=self.model[SYSTEM_OTHER],
                    RelatedObjects=(self.model[SYSTEM],),
                ),
                "system in a group": lambda: self.group(
                    950, self.model[SYSTEM], system=SYSTEM_OTHER
                ),
                "group in the system": lambda: self.group(
                    950, self.relate("IfcGroup", 951)
                ),
            }
        )

    def test_assignment_ambiguity(self):
        def members(*numbers):
            def mutate():
                self.model[ASSIGN].RelatedObjects = tuple(
                    self.model[n] for n in numbers
                )

            return mutate

        def relief(number=950):
            return self.relate("IfcValve", number, PredefinedType="PRESSURERELIEF")

        def port_elsewhere(owner):
            def mutate():
                port = self.relate("IfcDistributionPort", 950)
                self.relate(
                    "IfcRelNests",
                    951,
                    RelatingObject=self.model[owner],
                    RelatedObjects=(port,),
                )
                self.group(952, port, system=SYSTEM_OTHER)

            return mutate

        self.cases(
            {
                "collector alone": members(COLLECTOR),
                "valve missing": members(COLLECTOR, PUMP),
                "third member": members(COLLECTOR, VALVE, PUMP),
                "two valves": lambda: self.model[ASSIGN].__setattr__(
                    "RelatedObjects",
                    (self.model[COLLECTOR], self.model[VALVE], relief()),
                ),
                "two collectors": members(COLLECTOR, OTHER_COLLECTOR),
                "collector unassigned": members(VALVE, PUMP),
                "weighted assignment": lambda: setattr(
                    self.model[ASSIGN], "RelatedObjectsType", "NOTDEFINED"
                ),
                "factor assignment": lambda: self.model[ASSIGN].__setattr__(
                    "RelatedObjects", (self.model[COLLECTOR], self.model[COLLECTOR])
                ),
                "collector in second link": lambda: self.group(
                    950, self.model[COLLECTOR]
                ),
                "collector in second system": lambda: self.group(
                    950, self.model[COLLECTOR], system=SYSTEM_OTHER
                ),
                "collector in zone": lambda: self.relate(
                    "IfcRelAssignsToGroup",
                    950,
                    RelatedObjects=(self.model[COLLECTOR],),
                    RelatingGroup=self.relate("IfcGroup", 951),
                ),
                "valve in second link": lambda: self.group(950, self.model[VALVE]),
                "valve in second system": lambda: self.group(
                    950, self.model[VALVE], system=SYSTEM_OTHER
                ),
                "valve split from collector": lambda: (
                    members(COLLECTOR, PUMP)(),
                    self.model[ASSIGN_PUMP].__setattr__(
                        "RelatedObjects", (self.model[VALVE],)
                    ),
                ),
                "second relief valve in system": lambda: self.group(950, relief(951)),
                "second relief valve beside pump": lambda: self.model[
                    ASSIGN_PUMP
                ].__setattr__("RelatedObjects", (self.model[PUMP], relief())),
                "second collector in system": lambda: self.group(
                    950,
                    self.relate("IfcSolarDevice", 951, PredefinedType="SOLARCOLLECTOR"),
                ),
                "other loop joins system": lambda: self.model[ASSIGN_OTHER].__setattr__(
                    "RelatingGroup", self.model[SYSTEM]
                ),
                "setting on a bystander": lambda: self.add_pset(
                    self.model[PUMP], "OregonReliefSetting"
                ),
                "loop record on a bystander": lambda: self.add_pset(
                    self.model[PUMP], "oregonsolarloop"
                ),
                "collector port in other system": port_elsewhere(COLLECTOR),
                "valve port in other system": port_elsewhere(VALVE),
            }
        )

    def test_no_protection_or_compliance_inference(self):
        # Descriptive text, extra sets and connections never change the evidence.
        self.model[VALVE].Name = "Protects collector, listed 150 psi"
        self.model[VALVE].ObjectType = "CollectorRelief"
        self.model[COLLECTOR].Description = "Relief valve compliant"
        self.model[SYSTEM].Description = "IndirectSolarLoop"
        self.model[SYSTEM].Name = "IndirectSolarLoop"
        self.add_pset(self.model[VALVE], "Pset_ValveTypeCommon")
        a = self.relate("IfcDistributionPort", 950)
        b = self.relate("IfcDistributionPort", 951)
        for number, owner, port in ((952, COLLECTOR, a), (953, VALVE, b)):
            self.relate(
                "IfcRelNests",
                number,
                RelatingObject=self.model[owner],
                RelatedObjects=(port,),
            )
        self.relate("IfcRelConnectsPorts", 954, RelatingPort=a, RelatedPort=b)
        result = self.run_adapter()
        self.assertEqual(result, RESULT)
        self.assertEqual(set(result), {"indirect", "settingPa"})
        self.assertEqual(
            set(self.trace),
            {"existing", "system", "assignment", "valve", "setting", "indirect"},
        )


if __name__ == "__main__":
    unittest.main()
