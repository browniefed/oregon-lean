"""Direct unit tests for IFC4 PV array and roof plan envelope extraction."""

import importlib.util
import unittest
from copy import deepcopy

if __package__:
    from .pv_path_ifc import pv_path
else:
    from pv_path_ifc import pv_path


def guid(number):
    return f"{number:022d}"


PROJECT, BUILDING = 1, 20
PANEL, ARRAY_PLAN, ROOF_PLAN, SPARE_PLAN, OTHER_PANEL = 30, 31, 32, 33, 34
PSET, REL_PSET, PROP_REF = 40, 41, 42
GROUP, ASSIGN = 50, 51
CONTAIN, AGG_PROJECT = 60, 70
# Per plan: placement, point, frame, shape, representation, solid, profile.
ARRAY_PLACE, ARRAY_POINT, ARRAY_FRAME = 100, 101, 102
ARRAY_SHAPE, ARRAY_REP, ARRAY_SOLID, ARRAY_PROFILE = 103, 104, 105, 106
ROOF_PLACE, ROOF_POINT, ROOF_FRAME = 110, 111, 112
ROOF_SHAPE, ROOF_REP, ROOF_SOLID, ROOF_PROFILE = 113, 114, 115, 116

ENTRY = {
    "edition": "2023 ORSC",
    "recordRef": "PRIVATE-PVP-0",
    "source": "PRIVATE-PROJECT",
    "scopeConfirmed": True,
    "exceptionsCleared": True,
    "recordConfirmed": True,
    "inventoryConfirmed": True,
    "group": guid(GROUP),
    "arrayPlan": guid(ARRAY_PLAN),
    "roofPlan": guid(ROOF_PLAN),
    "plansConfirmed": True,
    "dimensionErrorUm": 500,
}

PRIVATE = (
    "PRIVATE-PVP-0",
    "PRIVATE-PROJECT",
    guid(PANEL),
    guid(ARRAY_PLAN),
    guid(ROOF_PLAN),
    guid(GROUP),
    guid(ASSIGN),
)


def plan(number, kind, place, point, frame, shape, rep, solid, profile, at, size):
    """One envelope as dist/specialty-shapes.py body() and position() write it."""
    width, depth, height = size
    x, y, z = at
    return f"""#{point}=IFCCARTESIANPOINT(({x}.,{y}.,{z}.));
#{frame}=IFCAXIS2PLACEMENT3D(#{point},$,$);
#{place}=IFCLOCALPLACEMENT(#9,#{frame});
#{profile}=IFCRECTANGLEPROFILEDEF(.AREA.,$,$,{width}.,{depth}.);
#{solid}=IFCEXTRUDEDAREASOLID(#{profile},#4,#7,{height}.);
#{rep}=IFCSHAPEREPRESENTATION(#2,'Body','SweptSolid',(#{solid}));
#{shape}=IFCPRODUCTDEFINITIONSHAPE($,$,(#{rep}));
#{number}=IFCBUILDINGELEMENTPROXY('{guid(number)}',$,'Plan',$,'{kind}',#{place},#{shape},$,.USERDEFINED.);"""


# Array plan spans x -1000..5000, y 1250..4750; roof plan x -3000..9000,
# y -1000..7000, in millimetres.
STEP = f"""ISO-10303-21;
HEADER;
FILE_DESCRIPTION(('ViewDefinition [DesignTransferView]'),'2;1');
FILE_NAME('pv-path.ifc','2026-12-29T00:00:00',('Oregon Lean'),('Oregon Lean'),'Oregon Lean','Oregon Lean','');
FILE_SCHEMA(('IFC4'));
ENDSEC;
DATA;
#{PROJECT}=IFCPROJECT('{guid(PROJECT)}',$,'PV path survey',$,$,$,$,(#2),#3);
#2=IFCGEOMETRICREPRESENTATIONCONTEXT($,'Model',3,1.E-6,#4,$);
#3=IFCUNITASSIGNMENT((#5));
#4=IFCAXIS2PLACEMENT3D(#6,$,$);
#5=IFCSIUNIT(*,.LENGTHUNIT.,.MILLI.,.METRE.);
#6=IFCCARTESIANPOINT((0.,0.,0.));
#7=IFCDIRECTION((0.,0.,1.));
#8=IFCDIRECTION((0.,1.,0.));
#9=IFCLOCALPLACEMENT($,#4);
#{BUILDING}=IFCBUILDING('{guid(BUILDING)}',$,'House',$,$,#9,$,$,.ELEMENT.,$,$,$);
#{AGG_PROJECT}=IFCRELAGGREGATES('{guid(AGG_PROJECT)}',$,$,$,#{PROJECT},(#{BUILDING}));
#{PANEL}=IFCSOLARDEVICE('{guid(PANEL)}',$,'Array',$,$,#9,$,$,.SOLARPANEL.);
#{OTHER_PANEL}=IFCSOLARDEVICE('{guid(OTHER_PANEL)}',$,'Shed array',$,$,#9,$,$,.SOLARPANEL.);
{plan(ARRAY_PLAN, "ArrayPlan", ARRAY_PLACE, ARRAY_POINT, ARRAY_FRAME, ARRAY_SHAPE, ARRAY_REP, ARRAY_SOLID, ARRAY_PROFILE, (2000, 3000, 3000), (6000, 3500, 10))}
{plan(ROOF_PLAN, "RoofPlan", ROOF_PLACE, ROOF_POINT, ROOF_FRAME, ROOF_SHAPE, ROOF_REP, ROOF_SOLID, ROOF_PROFILE, (3000, 3000, 2990), (12000, 8000, 10))}
#{SPARE_PLAN}=IFCBUILDINGELEMENTPROXY('{guid(SPARE_PLAN)}',$,'Spare',$,$,#9,$,$,.ELEMENT.);
#{CONTAIN}=IFCRELCONTAINEDINSPATIALSTRUCTURE('{guid(CONTAIN)}',$,$,$,(#{PANEL},#{OTHER_PANEL},#{ARRAY_PLAN},#{ROOF_PLAN},#{SPARE_PLAN}),#{BUILDING});
#{PROP_REF}=IFCPROPERTYSINGLEVALUE('RecordRef',$,IFCIDENTIFIER('PRIVATE-PVP-0'),$);
#{PSET}=IFCPROPERTYSET('{guid(PSET)}',$,'OregonPvPath',$,(#{PROP_REF}));
#{REL_PSET}=IFCRELDEFINESBYPROPERTIES('{guid(REL_PSET)}',$,$,$,(#{PANEL}),#{PSET});
#{GROUP}=IFCGROUP('{guid(GROUP)}',$,'PV path',$,'PvPath');
#{ASSIGN}=IFCRELASSIGNSTOGROUP('{guid(ASSIGN)}',$,$,$,(#{PANEL},#{ARRAY_PLAN},#{ROOF_PLAN}),$,#{GROUP});
ENDSEC;
END-ISO-10303-21;
"""

RESULT = {
    "arrayXUm": {"value": 6000000, "error": 500},
    "arrayYUm": {"value": 3500000, "error": 500},
    "roofXUm": {"value": 12000000, "error": 500},
    "roofYUm": {"value": 8000000, "error": 500},
}


def values(array_x, array_y, roof_x=12000000, roof_y=8000000, error=500):
    sizes = (array_x, array_y, roof_x, roof_y)
    return {key: {"value": n, "error": error} for key, n in zip(RESULT, sizes)}


@unittest.skipUnless(
    importlib.util.find_spec("ifcopenshell"), "optional IFC dependency"
)
class PvPath(unittest.TestCase):
    def setUp(self):
        self.reset()

    def reset(self, step=STEP):
        import ifcopenshell

        ifcopenshell.get_log()
        self.model = ifcopenshell.file.from_string(step)
        self.assertFalse(ifcopenshell.get_log())
        self.entry = deepcopy(ENTRY)
        self.trace = {"existing": True}

    def run_adapter(self, panel=PANEL, entry=None, trace=None):
        return pv_path(
            self.model[panel] if isinstance(panel, int) else panel,
            self.entry if entry is None else entry,
            self.trace if trace is None else trace,
        )

    def rejected(self, panel=PANEL, entry=None, trace=None):
        target = self.trace if trace is None else trace
        before = deepcopy(target) if isinstance(target, dict) else None
        with self.assertRaises(ValueError) as caught:
            self.run_adapter(panel=panel, entry=entry, trace=trace)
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

    def accepted(self, mutations):
        for label, (mutate, result) in mutations.items():
            with self.subTest(label):
                self.reset()
                mutate()
                self.assertEqual(self.run_adapter(), result)

    def relate(self, kind, number, **attributes):
        return self.model.create_entity(kind, GlobalId=guid(number), **attributes)

    def assign(self, number, *members, group=GROUP, kind="IfcRelAssignsToGroup", **kw):
        return self.relate(
            kind,
            number,
            RelatedObjects=[self.model[m] for m in members],
            RelatingGroup=self.model[group] if isinstance(group, int) else group,
            **kw,
        )

    def add_pset(self, obj, number=910, name="OregonPvPath"):
        prop = self.model.createIfcPropertySingleValue(
            "RecordRef", None, self.model.createIfcIdentifier("PRIVATE-PVP-0"), None
        )
        definition = self.model.createIfcPropertySet(
            guid(number), None, name, None, [prop]
        )
        self.model.createIfcRelDefinesByProperties(
            guid(number + 1), None, None, None, [obj], definition
        )
        return definition

    def members(self, *numbers):
        self.model[ASSIGN].RelatedObjects = [self.model[n] for n in numbers]

    def set(self, number, **attributes):
        for name, value in attributes.items():
            setattr(self.model[number], name, value)

    def direction(self, *ratios):
        return self.model.createIfcDirection(ratios)

    def move(self, point, *coordinates):
        return lambda: self.set(point, Coordinates=coordinates)

    def test_schema_validation_measurements_and_trace(self):
        import ifcopenshell.validate

        logger = ifcopenshell.validate.json_logger()
        ifcopenshell.validate.validate(self.model, logger)
        self.assertEqual(logger.statements, [])
        survey = self.run_adapter()
        self.assertEqual(survey, RESULT)
        self.assertEqual(list(survey), ["arrayXUm", "arrayYUm", "roofXUm", "roofYUm"])
        for point in survey.values():
            self.assertEqual(list(point), ["value", "error"])
            self.assertTrue(all(type(n) is int and n >= 0 for n in point.values()))
        self.assertEqual(
            self.trace,
            {
                "existing": True,
                "group": guid(GROUP),
                "assignment": guid(ASSIGN),
                "arrayPlan": guid(ARRAY_PLAN),
                "roofPlan": guid(ROOF_PLAN),
                "plansUm": {
                    guid(ARRAY_PLAN): [
                        ["-1000000", "1250000", "3000000"],
                        ["5000000", "4750000", "3010000"],
                    ],
                    guid(ROOF_PLAN): [
                        ["-3000000", "-1000000", "2990000"],
                        ["9000000", "7000000", "3000000"],
                    ],
                },
            },
        )

    def test_enumerations_carry_the_expected_values(self):
        import ifcopenshell

        schema = ifcopenshell.ifcopenshell_wrapper.schema_by_name("IFC4")
        self.assertIn(
            "SOLARPANEL",
            schema.declaration_by_name("IfcSolarDeviceTypeEnum").enumeration_items(),
        )
        self.assertIn(
            "USERDEFINED",
            schema.declaration_by_name(
                "IfcBuildingElementProxyTypeEnum"
            ).enumeration_items(),
        )

    def test_accepted_variations(self):
        self.accepted(
            {
                "member order": (
                    lambda: self.members(ROOF_PLAN, PANEL, ARRAY_PLAN),
                    RESULT,
                ),
                "explicit product kind": (
                    lambda: self.set(ASSIGN, RelatedObjectsType="PRODUCT"),
                    RESULT,
                ),
                "no solid position": (
                    lambda: self.set(ARRAY_SOLID, Position=None),
                    RESULT,
                ),
                "unrelated group elsewhere": (
                    lambda: self.assign(
                        900, SPARE_PLAN, group=self.relate("IfcGroup", 901)
                    ),
                    RESULT,
                ),
                "plans at unrelated heights": (
                    self.move(ROOF_POINT, 3000.0, 3000.0, -50000.0),
                    RESULT,
                ),
            }
        )
        self.reset()
        self.entry["dimensionErrorUm"] = 0
        self.assertEqual(
            self.run_adapter(),
            {key: dict(point, error=0) for key, point in RESULT.items()},
        )

    def test_dimensions_follow_the_world_axes(self):
        def turn_placement():
            # Local X onto world Y: the array now spans x 250..3750, y 0..6000.
            self.set(ARRAY_FRAME, Axis=self.model[7], RefDirection=self.model[8])

        def turn_profile():
            self.set(
                ARRAY_PROFILE,
                Position=self.model.createIfcAxis2Placement2D(
                    self.model.createIfcCartesianPoint((5.0, 5.0)),
                    self.direction(0.0, 1.0),
                ),
            )

        def turn_both():
            turn_placement()
            turn_profile()

        def turn_roof():
            # Roof becomes 8000 by 12000 about (3000, 3000): still encloses.
            self.set(ROOF_FRAME, Axis=self.model[7], RefDirection=self.model[8])

        def flipped():
            self.set(
                ARRAY_FRAME,
                Axis=self.direction(0.0, 0.0, -1.0),
                RefDirection=self.direction(-1.0, 0.0, 0.0),
            )

        self.accepted(
            {
                "turned placement": (turn_placement, values(3500000, 6000000)),
                "turned and offset profile": (turn_profile, values(3500000, 6000000)),
                "placement and profile both turned": (turn_both, RESULT),
                "turned roof": (
                    turn_roof,
                    values(6000000, 3500000, 8000000, 12000000),
                ),
                "inverted placement": (flipped, RESULT),
                "downward extrusion": (
                    lambda: self.set(
                        ARRAY_SOLID, ExtrudedDirection=self.direction(0.0, 0.0, -1.0)
                    ),
                    RESULT,
                ),
            }
        )

    def test_metre_units_and_fractional_millimetres(self):
        self.reset(
            STEP.replace(".MILLI.,.METRE.", "$,.METRE.")
            .replace("2000.,3000.,3000.", "2.,3.,3.")
            .replace("3000.,3000.,2990.", "3.,3.,2.99")
            .replace("6000.,3500.", "6.0002,3.5")
            .replace("12000.,8000.", "12.,8.")
            .replace("#7,10.)", "#7,0.01)")
        )
        self.assertEqual(self.run_adapter(), values(6000200, 3500000))
        self.reset()
        self.set(ARRAY_PROFILE, XDim=5999.6, YDim=3499.975)
        self.assertEqual(self.run_adapter(), values(5999600, 3499975))

    def test_plan_containment(self):
        # Fixture slack on each side: x 2000 and 4000, y 2250 and 2250 mm.
        self.accepted(
            {
                "flush low x": (self.move(ARRAY_POINT, 0.0, 3000.0, 3000.0), RESULT),
                "flush high x": (
                    self.move(ARRAY_POINT, 6000.0, 3000.0, 3000.0),
                    RESULT,
                ),
                "flush low y": (self.move(ARRAY_POINT, 2000.0, 750.0, 3000.0), RESULT),
                "flush high y": (
                    self.move(ARRAY_POINT, 2000.0, 5250.0, 3000.0),
                    RESULT,
                ),
                "array fills the roof": (
                    lambda: (
                        self.set(ARRAY_PROFILE, XDim=12000.0, YDim=8000.0),
                        self.set(ARRAY_POINT, Coordinates=(3000.0, 3000.0, 3000.0)),
                    ),
                    values(12000000, 8000000),
                ),
            }
        )
        self.cases(
            {
                "past low x": self.move(ARRAY_POINT, -0.001, 3000.0, 3000.0),
                "past high x": self.move(ARRAY_POINT, 6000.001, 3000.0, 3000.0),
                "past low y": self.move(ARRAY_POINT, 2000.0, 749.999, 3000.0),
                "past high y": self.move(ARRAY_POINT, 2000.0, 5250.001, 3000.0),
                "array clear of the roof": self.move(
                    ARRAY_POINT, 50000.0, 3000.0, 3000.0
                ),
                "array wider than the roof": lambda: self.set(
                    ARRAY_PROFILE, XDim=13000.0
                ),
                "array deeper than the roof": lambda: self.set(
                    ARRAY_PROFILE, YDim=9000.0
                ),
                "roof moved away": self.move(ROOF_POINT, 3000.0, 20000.0, 2990.0),
                "roof shrunk inside the array": lambda: self.set(
                    ROOF_PROFILE, XDim=4000.0, YDim=2000.0
                ),
                "turned array overhangs": lambda: (
                    self.set(ARRAY_POINT, Coordinates=(2000.0, 4500.0, 3000.0)),
                    self.set(
                        ARRAY_FRAME, Axis=self.model[7], RefDirection=self.model[8]
                    ),
                ),
                "roles swapped in the model": lambda: (
                    self.set(ARRAY_PLAN, ObjectType="RoofPlan"),
                    self.set(ROOF_PLAN, ObjectType="ArrayPlan"),
                    self.entry.update(
                        arrayPlan=guid(ROOF_PLAN), roofPlan=guid(ARRAY_PLAN)
                    ),
                ),
            }
        )

    def test_non_ifc4_schema_rejected(self):
        import ifcopenshell

        model = ifcopenshell.file(schema="IFC4X3")
        panel = model.create_entity(
            "IfcSolarDevice", GlobalId=guid(PANEL), PredefinedType="SOLARPANEL"
        )
        self.rejected(panel=panel)

    def test_malformed_manifest_and_arguments(self):
        def change(**changes):
            return lambda: self.entry.update(changes)

        def drop(key):
            return lambda: self.entry.pop(key)

        self.cases(
            {
                "unconfirmed": change(plansConfirmed=False),
                "truthy confirmation": change(plansConfirmed=1),
                "missing confirmation": drop("plansConfirmed"),
                "missing group": drop("group"),
                "missing array plan": drop("arrayPlan"),
                "missing roof plan": drop("roofPlan"),
                "missing error": drop("dimensionErrorUm"),
                "wrong group": change(group=guid(PANEL)),
                "non-string group": change(group=GROUP),
                "swapped plans": change(
                    arrayPlan=guid(ROOF_PLAN), roofPlan=guid(ARRAY_PLAN)
                ),
                "same plan twice": change(roofPlan=guid(ARRAY_PLAN)),
                "non-string plan": change(arrayPlan=None),
                "negative error": change(dimensionErrorUm=-1),
                "float error": change(dimensionErrorUm=500.0),
                "boolean error": change(dimensionErrorUm=True),
                "text error": change(dimensionErrorUm="500"),
                "extra key": change(panel=guid(PANEL)),
                "verdict key": change(compliant=True),
                "malformed review context": change(scopeConfirmed="yes"),
            }
        )
        self.reset()
        for entry in ([], "entry", 5):
            with self.subTest(entry=entry):
                self.rejected(entry=entry)
        for trace in ([], "trace", 5):
            with self.subTest(trace=trace):
                self.rejected(trace=trace)
        with self.assertRaises((ValueError, AttributeError)):
            pv_path(None, self.entry, self.trace)

    def test_panel_identity_and_survey_set(self):
        def typed(number):
            def mutate():
                panel = number == PANEL
                self.relate(
                    "IfcRelDefinesByType",
                    921,
                    RelatedObjects=[self.model[number]],
                    RelatingType=self.relate(
                        "IfcSolarDeviceType"
                        if panel
                        else "IfcBuildingElementProxyType",
                        920,
                        PredefinedType="SOLARPANEL" if panel else "USERDEFINED",
                    ),
                )

            return mutate

        def shared_pset():
            self.model[REL_PSET].RelatedObjects = [
                self.model[PANEL],
                self.model[OTHER_PANEL],
            ]

        self.cases(
            {
                "solar collector": lambda: self.set(
                    PANEL, PredefinedType="SOLARCOLLECTOR"
                ),
                "user defined device": lambda: self.set(
                    PANEL, PredefinedType="USERDEFINED", ObjectType="SOLARPANEL"
                ),
                "no predefined type": lambda: self.set(PANEL, PredefinedType=None),
                "typed panel": typed(PANEL),
                "duplicate panel id": lambda: self.set(
                    OTHER_PANEL, GlobalId=guid(PANEL)
                ),
                "malformed panel id": lambda: self.set(PANEL, GlobalId="panel"),
                "shared survey set": shared_pset,
                "missing survey set": lambda: self.model.remove(self.model[REL_PSET]),
                "second survey set": lambda: self.add_pset(self.model[PANEL]),
                "aggregated panel": lambda: self.relate(
                    "IfcRelAggregates",
                    930,
                    RelatingObject=self.model[PANEL],
                    RelatedObjects=[self.model[SPARE_PLAN]],
                ),
                "typed plan": typed(ROOF_PLAN),
            }
        )
        self.reset()
        self.rejected(panel=OTHER_PANEL)
        self.rejected(panel=ARRAY_PLAN)
        self.rejected(panel=GROUP)

    def test_plan_identity(self):
        def as_roof():
            roof = self.relate(
                "IfcRoof",
                940,
                ObjectType="RoofPlan",
                ObjectPlacement=self.model[ROOF_PLACE],
                Representation=self.model[ROOF_SHAPE],
                PredefinedType="USERDEFINED",
            )
            self.model[ROOF_PLAN].Representation = None
            self.model[ASSIGN].RelatedObjects = [
                self.model[PANEL],
                self.model[ARRAY_PLAN],
                roof,
            ]
            self.entry["roofPlan"] = roof.GlobalId

        def opening():
            void = self.relate("IfcOpeningElement", 941)
            self.relate(
                "IfcRelVoidsElement",
                942,
                RelatingBuildingElement=self.model[ROOF_PLAN],
                RelatedOpeningElement=void,
            )

        self.cases(
            {
                "element proxy": lambda: self.set(ARRAY_PLAN, PredefinedType="ELEMENT"),
                "void provision": lambda: self.set(
                    ROOF_PLAN, PredefinedType="PROVISIONFORVOID"
                ),
                "undefined proxy": lambda: self.set(
                    ARRAY_PLAN, PredefinedType="NOTDEFINED"
                ),
                "no predefined type": lambda: self.set(ROOF_PLAN, PredefinedType=None),
                "two array plans": lambda: self.set(ROOF_PLAN, ObjectType="ArrayPlan"),
                "two roof plans": lambda: self.set(ARRAY_PLAN, ObjectType="RoofPlan"),
                "unnamed plan": lambda: self.set(ARRAY_PLAN, ObjectType=None),
                "case differs": lambda: self.set(ROOF_PLAN, ObjectType="roofplan"),
                "padded name": lambda: self.set(ROOF_PLAN, ObjectType="RoofPlan "),
                "name is not the kind": lambda: self.set(
                    ARRAY_PLAN, ObjectType=None, Name="ArrayPlan"
                ),
                "duplicate plan id": lambda: self.set(
                    SPARE_PLAN, GlobalId=guid(ROOF_PLAN)
                ),
                "plan carries the survey": lambda: self.add_pset(
                    self.model[ARRAY_PLAN]
                ),
                "plan is another class": lambda: self.members(
                    PANEL, ARRAY_PLAN, OTHER_PANEL
                ),
                "plan is a modelled roof": as_roof,
                "voided plan": opening,
                "plan is a group": lambda: self.members(
                    PANEL,
                    ARRAY_PLAN,
                    self.relate("IfcGroup", 943, ObjectType="RoofPlan").id(),
                ),
            }
        )

    def test_group_classification_and_structure(self):
        def as_system():
            system = self.relate(
                "IfcDistributionSystem",
                950,
                ObjectType="PvPath",
                PredefinedType="ELECTRICAL",
            )
            self.model[ASSIGN].RelatingGroup = system
            self.entry["group"] = system.GlobalId

        def nested():
            self.relate(
                "IfcRelNests",
                951,
                RelatingObject=self.relate("IfcGroup", 952),
                RelatedObjects=[self.model[GROUP]],
            )

        def aggregated():
            self.relate(
                "IfcRelAggregates",
                953,
                RelatingObject=self.model[GROUP],
                RelatedObjects=[self.relate("IfcGroup", 954)],
            )

        self.cases(
            {
                "unnamed group": lambda: self.set(GROUP, ObjectType=None),
                "other group kind": lambda: self.set(GROUP, ObjectType="PvArray"),
                "case differs": lambda: self.set(GROUP, ObjectType="pvpath"),
                "name is not the kind": lambda: self.set(
                    GROUP, ObjectType=None, Name="PvPath"
                ),
                "distribution system": as_system,
                "nested group": nested,
                "aggregating group": aggregated,
                "group in a group": lambda: self.assign(
                    955, GROUP, group=self.relate("IfcGroup", 956)
                ),
                "group carries the survey": lambda: self.add_pset(self.model[GROUP]),
                "duplicate group id": lambda: self.relate("IfcGroup", GROUP),
                "duplicate assignment id": lambda: self.set(
                    REL_PSET, GlobalId=guid(ASSIGN)
                ),
            }
        )

    def test_assignment_ambiguity(self):
        def other_group(*members):
            return lambda: self.assign(
                960, *members, group=self.relate("IfcGroup", 961, ObjectType="Spare")
            )

        def split():
            self.members(PANEL, ARRAY_PLAN)
            self.assign(962, ROOF_PLAN)

        def weighted():
            self.model.remove(self.model[ASSIGN])
            self.assign(
                ASSIGN,
                PANEL,
                ARRAY_PLAN,
                ROOF_PLAN,
                kind="IfcRelAssignsToGroupByFactor",
                Factor=1.0,
            )

        self.cases(
            {
                "no assignment": lambda: self.model.remove(self.model[ASSIGN]),
                "panel only": lambda: self.members(PANEL),
                "one plan": lambda: self.members(PANEL, ARRAY_PLAN),
                "third plan": lambda: self.members(
                    PANEL, ARRAY_PLAN, ROOF_PLAN, SPARE_PLAN
                ),
                "repeated plan": lambda: self.members(PANEL, ARRAY_PLAN, ARRAY_PLAN),
                "repeated panel": lambda: self.members(PANEL, PANEL, ROOF_PLAN),
                "second panel": lambda: self.members(
                    PANEL, ARRAY_PLAN, ROOF_PLAN, OTHER_PANEL
                ),
                "split assignment": split,
                "bystander assignment": lambda: self.assign(963, SPARE_PLAN),
                "second PV path group": lambda: self.assign(
                    964,
                    PANEL,
                    ARRAY_PLAN,
                    ROOF_PLAN,
                    group=self.relate("IfcGroup", 965, ObjectType="PvPath"),
                ),
                "panel in another group": other_group(PANEL),
                "array plan in another group": other_group(ARRAY_PLAN),
                "roof plan in another group": other_group(ROOF_PLAN),
                "weighted assignment": weighted,
                "non-product assignment": lambda: self.set(
                    ASSIGN, RelatedObjectsType="ACTOR"
                ),
            }
        )

    def test_unsupported_geometry(self):
        def second_solid():
            self.model[ROOF_REP].Items = [
                self.model[ROOF_SOLID],
                self.model[ARRAY_SOLID],
            ]

        def second_representation():
            self.model[ARRAY_SHAPE].Representations = [
                self.model[ARRAY_REP],
                self.model[ROOF_REP],
            ]

        def circle():
            self.model[ARRAY_SOLID].SweptArea = self.model.createIfcCircleProfileDef(
                "AREA", None, None, 1000.0
            )

        def rounded():
            self.model[
                ARRAY_SOLID
            ].SweptArea = self.model.createIfcRoundedRectangleProfileDef(
                "AREA", None, None, 6000.0, 3500.0, 5.0
            )

        def subcontext():
            self.model[
                ARRAY_REP
            ].ContextOfItems = self.model.createIfcGeometricRepresentationSubContext(
                "Body",
                "Model",
                None,
                None,
                None,
                None,
                self.model[2],
                None,
                "MODEL_VIEW",
                None,
            )

        def skew_placement():
            self.set(
                ROOF_FRAME,
                Axis=self.model[7],
                RefDirection=self.direction(0.6, 0.8, 0.0),
            )

        def lay_down(frame):
            return lambda: self.set(
                frame,
                Axis=self.direction(1.0, 0.0, 0.0),
                RefDirection=self.direction(0.0, 0.0, 1.0),
            )

        def stand_up():
            # Local Y onto world Z, keeping the plan inside the roof.
            self.set(
                ARRAY_FRAME,
                Axis=self.direction(0.0, -1.0, 0.0),
                RefDirection=self.direction(1.0, 0.0, 0.0),
            )

        self.cases(
            {
                "no representation": lambda: self.set(ARRAY_PLAN, Representation=None),
                "no placement": lambda: self.set(ARRAY_PLAN, ObjectPlacement=None),
                "two solids": second_solid,
                "two representations": second_representation,
                "circular profile": circle,
                "rounded profile": rounded,
                "curve profile": lambda: self.set(ARRAY_PROFILE, ProfileType="CURVE"),
                "axis representation": lambda: self.set(
                    ROOF_REP, RepresentationIdentifier="Axis"
                ),
                "footprint representation": lambda: self.set(
                    ROOF_REP, RepresentationIdentifier="FootPrint"
                ),
                "mapped representation": lambda: self.set(
                    ARRAY_REP, RepresentationType="MappedRepresentation"
                ),
                "brep representation": lambda: self.set(
                    ROOF_REP, RepresentationType="Brep"
                ),
                "subcontext": subcontext,
                "oblique extrusion": lambda: self.set(
                    ARRAY_SOLID, ExtrudedDirection=self.direction(1.0, 0.0, 0.0)
                ),
                "skew extrusion": lambda: self.set(
                    ARRAY_SOLID, ExtrudedDirection=self.direction(0.0, 0.6, 0.8)
                ),
                "skew placement": skew_placement,
                "array laid on its side": lay_down(ARRAY_FRAME),
                "roof laid on its side": lay_down(ROOF_FRAME),
                "array stood on edge": stand_up,
                "sub-micrometre width": lambda: self.set(
                    ARRAY_PROFILE, XDim=5999.60005
                ),
                "sub-micrometre depth": lambda: self.set(
                    ROOF_PROFILE, YDim=8000.00045678
                ),
                "thin extrusion": lambda: self.set(ROOF_SOLID, Depth=1e-06),
                "zero width": lambda: self.set(ARRAY_PROFILE, XDim=0.0),
                "imprecise context": lambda: self.set(2, Precision=None),
                "centimetre units": lambda: self.set(5, Prefix="CENTI"),
            }
        )

    def test_no_sizing_or_compliance_inference(self):
        # A sliver of array on a huge roof and an array covering all of a tiny
        # roof are both simply measured.
        self.set(ARRAY_PROFILE, XDim=1.0, YDim=1.0)
        self.set(ROOF_PROFILE, XDim=500000.0, YDim=20.0)
        self.entry["dimensionErrorUm"] = 10**9
        survey = self.run_adapter()
        self.assertEqual(survey, values(1000, 1000, 500000000, 20000, 10**9))
        text = repr((survey, self.trace)).casefold()
        for word in ("compl", "pass", "fail", "verdict", "adequate", "violat"):
            self.assertNotIn(word, text)
        self.reset()
        self.set(ARRAY_PROFILE, XDim=12000.0, YDim=8000.0)
        self.set(ARRAY_POINT, Coordinates=(3000.0, 3000.0, 3000.0))
        self.assertEqual(self.run_adapter(), values(12000000, 8000000))


if __name__ == "__main__":
    unittest.main()
