"""Direct unit tests for IFC4 solar ready junction box extraction."""

import importlib.util
import unittest
from copy import deepcopy

if __package__:
    from .solar_ready_ifc import solar_ready
else:
    from solar_ready_ifc import solar_ready


def guid(number):
    return f"{number:022d}"


PROJECT, BUILDING = 1, 20
PANEL, PANEL_BOX, ATTIC_BOX, SPARE_BOX, OTHER_PANEL = 30, 31, 32, 33, 34
PSET, REL_PSET, PROP_REF = 40, 41, 42
GROUP, ASSIGN = 50, 51
CONTAIN, AGG_PROJECT = 60, 70
# Per box: placement, point, frame, shape, representation, solid, profile.
PANEL_PLACE, PANEL_POINT, PANEL_FRAME = 100, 101, 102
PANEL_SHAPE, PANEL_REP, PANEL_SOLID, PANEL_PROFILE = 103, 104, 105, 106
ATTIC_PLACE, ATTIC_POINT, ATTIC_FRAME = 110, 111, 112
ATTIC_SHAPE, ATTIC_REP, ATTIC_SOLID, ATTIC_PROFILE = 113, 114, 115, 116

ENTRY = {
    "edition": "2023 ORSC",
    "recordRef": "PRIVATE-SRZ-0",
    "source": "PRIVATE-PROJECT",
    "scopeConfirmed": True,
    "exceptionsCleared": True,
    "recordConfirmed": True,
    "inventoryConfirmed": True,
    "group": guid(GROUP),
    "panelBox": guid(PANEL_BOX),
    "atticBox": guid(ATTIC_BOX),
    "groupConfirmed": True,
    "dimensionErrorUm": 500,
}

PRIVATE = (
    "PRIVATE-SRZ-0",
    "PRIVATE-PROJECT",
    guid(PANEL),
    guid(PANEL_BOX),
    guid(ATTIC_BOX),
    guid(GROUP),
    guid(ASSIGN),
)


def box(number, kind, place, point, frame, shape, rep, solid, profile, at, size):
    """One junction box as dist/specialty-shapes.py body() and position() write it."""
    width, depth, height = size
    x, y, z = at
    return f"""#{point}=IFCCARTESIANPOINT(({x}.,{y}.,{z}.));
#{frame}=IFCAXIS2PLACEMENT3D(#{point},$,$);
#{place}=IFCLOCALPLACEMENT(#9,#{frame});
#{profile}=IFCRECTANGLEPROFILEDEF(.AREA.,$,$,{width}.,{depth}.);
#{solid}=IFCEXTRUDEDAREASOLID(#{profile},#4,#7,{height}.);
#{rep}=IFCSHAPEREPRESENTATION(#2,'Body','SweptSolid',(#{solid}));
#{shape}=IFCPRODUCTDEFINITIONSHAPE($,$,(#{rep}));
#{number}=IFCJUNCTIONBOX('{guid(number)}',$,'Box',$,'{kind}',#{place},#{shape},$,.USERDEFINED.);"""


STEP = f"""ISO-10303-21;
HEADER;
FILE_DESCRIPTION(('ViewDefinition [DesignTransferView]'),'2;1');
FILE_NAME('solar-ready.ifc','2026-12-29T00:00:00',('Oregon Lean'),('Oregon Lean'),'Oregon Lean','Oregon Lean','');
FILE_SCHEMA(('IFC4'));
ENDSEC;
DATA;
#{PROJECT}=IFCPROJECT('{guid(PROJECT)}',$,'Solar ready survey',$,$,$,$,(#2),#3);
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
#{PANEL}=IFCELECTRICDISTRIBUTIONBOARD('{guid(PANEL)}',$,'Panel',$,$,#9,$,$,.DISTRIBUTIONBOARD.);
#{OTHER_PANEL}=IFCELECTRICDISTRIBUTIONBOARD('{guid(OTHER_PANEL)}',$,'Subpanel',$,$,#9,$,$,.DISTRIBUTIONBOARD.);
{box(PANEL_BOX, "PanelBox", PANEL_PLACE, PANEL_POINT, PANEL_FRAME, PANEL_SHAPE, PANEL_REP, PANEL_SOLID, PANEL_PROFILE, (500, 0, 1200), (102, 54, 40))}
{box(ATTIC_BOX, "AtticBox", ATTIC_PLACE, ATTIC_POINT, ATTIC_FRAME, ATTIC_SHAPE, ATTIC_REP, ATTIC_SOLID, ATTIC_PROFILE, (500, 0, 2700), (120, 119, 60))}
#{SPARE_BOX}=IFCJUNCTIONBOX('{guid(SPARE_BOX)}',$,'Spare',$,$,#9,$,$,.POWER.);
#{CONTAIN}=IFCRELCONTAINEDINSPATIALSTRUCTURE('{guid(CONTAIN)}',$,$,$,(#{PANEL},#{OTHER_PANEL},#{PANEL_BOX},#{ATTIC_BOX},#{SPARE_BOX}),#{BUILDING});
#{PROP_REF}=IFCPROPERTYSINGLEVALUE('RecordRef',$,IFCIDENTIFIER('PRIVATE-SRZ-0'),$);
#{PSET}=IFCPROPERTYSET('{guid(PSET)}',$,'OregonSolarReady',$,(#{PROP_REF}));
#{REL_PSET}=IFCRELDEFINESBYPROPERTIES('{guid(REL_PSET)}',$,$,$,(#{PANEL}),#{PSET});
#{GROUP}=IFCGROUP('{guid(GROUP)}',$,'Solar ready',$,'SolarReady');
#{ASSIGN}=IFCRELASSIGNSTOGROUP('{guid(ASSIGN)}',$,$,$,(#{PANEL},#{PANEL_BOX},#{ATTIC_BOX}),$,#{GROUP});
ENDSEC;
END-ISO-10303-21;
"""

RESULT = {
    "panelXUm": {"value": 102000, "error": 500},
    "panelYUm": {"value": 54000, "error": 500},
    "atticXUm": {"value": 120000, "error": 500},
    "atticYUm": {"value": 119000, "error": 500},
}


@unittest.skipUnless(
    importlib.util.find_spec("ifcopenshell"), "optional IFC dependency"
)
class SolarReady(unittest.TestCase):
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
        return solar_ready(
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

    def accepted(self, mutations, result=RESULT):
        for label, mutate in mutations.items():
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

    def add_pset(self, obj, number=910, name="OregonSolarReady"):
        prop = self.model.createIfcPropertySingleValue(
            "RecordRef", None, self.model.createIfcIdentifier("PRIVATE-SRZ-0"), None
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

    def test_schema_validation_measurements_and_trace(self):
        import ifcopenshell.validate

        logger = ifcopenshell.validate.json_logger()
        ifcopenshell.validate.validate(self.model, logger)
        self.assertEqual(logger.statements, [])
        survey = self.run_adapter()
        self.assertEqual(survey, RESULT)
        self.assertEqual(list(survey), ["panelXUm", "panelYUm", "atticXUm", "atticYUm"])
        for point in survey.values():
            self.assertEqual(list(point), ["value", "error"])
            self.assertTrue(all(type(n) is int and n >= 0 for n in point.values()))
        self.assertEqual(
            self.trace,
            {
                "existing": True,
                "group": guid(GROUP),
                "assignment": guid(ASSIGN),
                "panelBox": guid(PANEL_BOX),
                "atticBox": guid(ATTIC_BOX),
                "boxesUm": {
                    guid(PANEL_BOX): [
                        ["449000", "-27000", "1200000"],
                        ["551000", "27000", "1240000"],
                    ],
                    guid(ATTIC_BOX): [
                        ["440000", "-59500", "2700000"],
                        ["560000", "59500", "2760000"],
                    ],
                },
            },
        )

    def test_junction_box_enumeration_has_no_junctionbox(self):
        import ifcopenshell

        schema = ifcopenshell.ifcopenshell_wrapper.schema_by_name("IFC4")
        self.assertEqual(
            schema.declaration_by_name("IfcJunctionBoxTypeEnum").enumeration_items(),
            ("DATA", "POWER", "USERDEFINED", "NOTDEFINED"),
        )
        self.assertIn(
            "DISTRIBUTIONBOARD",
            schema.declaration_by_name(
                "IfcElectricDistributionBoardTypeEnum"
            ).enumeration_items(),
        )

    def test_accepted_variations(self):
        self.accepted(
            {
                "member order": lambda: self.members(ATTIC_BOX, PANEL, PANEL_BOX),
                "explicit product kind": lambda: self.set(
                    ASSIGN, RelatedObjectsType="PRODUCT"
                ),
                "no solid position": lambda: self.set(PANEL_SOLID, Position=None),
                "unrelated group elsewhere": lambda: self.assign(
                    900, SPARE_BOX, group=self.relate("IfcGroup", 901)
                ),
            }
        )
        self.reset()
        self.entry["dimensionErrorUm"] = 0
        self.assertEqual(
            self.run_adapter(),
            {key: dict(point, error=0) for key, point in RESULT.items()},
        )

    def test_cross_section_follows_the_profile_not_the_placement(self):
        def turn_placement():
            self.set(
                PANEL_FRAME,
                Axis=self.model[7],
                RefDirection=self.model[8],
            )

        def lay_down():
            self.set(
                ATTIC_FRAME,
                Axis=self.direction(1.0, 0.0, 0.0),
                RefDirection=self.direction(0.0, 0.0, 1.0),
            )

        def turn_profile():
            self.set(
                PANEL_PROFILE,
                Position=self.model.createIfcAxis2Placement2D(
                    self.model.createIfcCartesianPoint((5.0, 5.0)),
                    self.direction(0.0, 1.0),
                ),
            )

        self.accepted(
            {
                "turned placement": turn_placement,
                "extrusion laid horizontal": lay_down,
                "turned and offset profile": turn_profile,
                "downward extrusion": lambda: self.set(
                    PANEL_SOLID, ExtrudedDirection=self.direction(0.0, 0.0, -1.0)
                ),
            }
        )

    def test_metre_units_and_fractional_millimetres(self):
        self.reset(
            STEP.replace(".MILLI.,.METRE.", "$,.METRE.")
            .replace("102.,54.", "0.1016,0.0541")
            .replace("120.,119.", "0.12,0.119")
            .replace("#7,40.)", "#7,0.04)")
            .replace("#7,60.)", "#7,0.06)")
        )
        survey = self.run_adapter()
        self.assertEqual(survey["panelXUm"], {"value": 101600, "error": 500})
        self.assertEqual(survey["panelYUm"], {"value": 54100, "error": 500})
        self.assertEqual(survey["atticXUm"], {"value": 120000, "error": 500})
        self.reset()
        self.set(PANEL_PROFILE, XDim=101.6, YDim=53.975)
        survey = self.run_adapter()
        self.assertEqual(survey["panelXUm"]["value"], 101600)
        self.assertEqual(survey["panelYUm"]["value"], 53975)

    def test_non_ifc4_schema_rejected(self):
        import ifcopenshell

        model = ifcopenshell.file(schema="IFC4X3")
        panel = model.create_entity(
            "IfcElectricDistributionBoard",
            GlobalId=guid(PANEL),
            PredefinedType="DISTRIBUTIONBOARD",
        )
        self.rejected(panel=panel)

    def test_malformed_manifest_and_arguments(self):
        def change(**changes):
            return lambda: self.entry.update(changes)

        def drop(key):
            return lambda: self.entry.pop(key)

        self.cases(
            {
                "unconfirmed": change(groupConfirmed=False),
                "truthy confirmation": change(groupConfirmed=1),
                "missing confirmation": drop("groupConfirmed"),
                "missing group": drop("group"),
                "missing panel box": drop("panelBox"),
                "missing attic box": drop("atticBox"),
                "missing error": drop("dimensionErrorUm"),
                "wrong group": change(group=guid(PANEL)),
                "non-string group": change(group=GROUP),
                "swapped boxes": change(
                    panelBox=guid(ATTIC_BOX), atticBox=guid(PANEL_BOX)
                ),
                "same box twice": change(atticBox=guid(PANEL_BOX)),
                "non-string box": change(panelBox=None),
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
            solar_ready(None, self.entry, self.trace)

    def test_panel_identity_and_survey_set(self):
        def typed(number):
            def mutate():
                kind = (
                    "IfcElectricDistributionBoardType"
                    if number == PANEL
                    else "IfcJunctionBoxType"
                )
                self.relate(
                    "IfcRelDefinesByType",
                    921,
                    RelatedObjects=[self.model[number]],
                    RelatingType=self.relate(
                        kind,
                        920,
                        PredefinedType=(
                            "DISTRIBUTIONBOARD" if number == PANEL else "USERDEFINED"
                        ),
                    ),
                )

            return mutate

        def shared_pset():
            self.model[REL_PSET].RelatedObjects = [
                self.model[PANEL],
                self.model[OTHER_PANEL],
            ]

        def empty_pset():
            self.model.remove(self.model[REL_PSET])

        self.cases(
            {
                "switchboard": lambda: self.set(PANEL, PredefinedType="SWITCHBOARD"),
                "consumer unit": lambda: self.set(PANEL, PredefinedType="CONSUMERUNIT"),
                "no predefined type": lambda: self.set(PANEL, PredefinedType=None),
                "typed panel": typed(PANEL),
                "duplicate panel id": lambda: self.set(
                    OTHER_PANEL, GlobalId=guid(PANEL)
                ),
                "malformed panel id": lambda: self.set(PANEL, GlobalId="panel"),
                "shared survey set": shared_pset,
                "missing survey set": empty_pset,
                "second survey set": lambda: self.add_pset(self.model[PANEL]),
                "aggregated panel": lambda: self.relate(
                    "IfcRelAggregates",
                    930,
                    RelatingObject=self.model[PANEL],
                    RelatedObjects=[self.model[SPARE_BOX]],
                ),
                "typed box": typed(ATTIC_BOX),
            }
        )
        self.reset()
        self.rejected(panel=OTHER_PANEL)
        self.rejected(panel=PANEL_BOX)
        self.rejected(panel=GROUP)

    def test_box_identity(self):
        self.cases(
            {
                "power box": lambda: self.set(PANEL_BOX, PredefinedType="POWER"),
                "data box": lambda: self.set(ATTIC_BOX, PredefinedType="DATA"),
                "undefined box": lambda: self.set(
                    PANEL_BOX, PredefinedType="NOTDEFINED"
                ),
                "no predefined type": lambda: self.set(ATTIC_BOX, PredefinedType=None),
                "two panel boxes": lambda: self.set(ATTIC_BOX, ObjectType="PanelBox"),
                "two attic boxes": lambda: self.set(PANEL_BOX, ObjectType="AtticBox"),
                "unnamed box": lambda: self.set(PANEL_BOX, ObjectType=None),
                "case differs": lambda: self.set(ATTIC_BOX, ObjectType="atticbox"),
                "padded name": lambda: self.set(ATTIC_BOX, ObjectType="AtticBox "),
                "duplicate box id": lambda: self.set(
                    SPARE_BOX, GlobalId=guid(ATTIC_BOX)
                ),
                "box carries the survey": lambda: self.add_pset(self.model[PANEL_BOX]),
                "box is another class": lambda: self.members(
                    PANEL, PANEL_BOX, OTHER_PANEL
                ),
                "box is a group": lambda: self.members(
                    PANEL,
                    PANEL_BOX,
                    self.relate("IfcGroup", 940, ObjectType="AtticBox").id(),
                ),
            }
        )

    def test_group_classification_and_structure(self):
        def as_system():
            system = self.relate(
                "IfcDistributionSystem",
                950,
                ObjectType="SolarReady",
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
                "other group kind": lambda: self.set(GROUP, ObjectType="SolarZone"),
                "case differs": lambda: self.set(GROUP, ObjectType="solarready"),
                "name is not the kind": lambda: self.set(
                    GROUP, ObjectType=None, Name="SolarReady"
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
            self.members(PANEL, PANEL_BOX)
            self.assign(962, ATTIC_BOX)

        def weighted():
            self.model.remove(self.model[ASSIGN])
            self.assign(
                ASSIGN,
                PANEL,
                PANEL_BOX,
                ATTIC_BOX,
                kind="IfcRelAssignsToGroupByFactor",
                Factor=1.0,
            )

        def unassigned():
            self.model.remove(self.model[ASSIGN])

        self.cases(
            {
                "no assignment": unassigned,
                "panel only": lambda: self.members(PANEL),
                "one box": lambda: self.members(PANEL, PANEL_BOX),
                "third box": lambda: self.members(
                    PANEL, PANEL_BOX, ATTIC_BOX, SPARE_BOX
                ),
                "repeated box": lambda: self.members(PANEL, PANEL_BOX, PANEL_BOX),
                "repeated panel": lambda: self.members(PANEL, PANEL, ATTIC_BOX),
                "second panel": lambda: self.members(
                    PANEL, PANEL_BOX, ATTIC_BOX, OTHER_PANEL
                ),
                "split assignment": split,
                "bystander assignment": lambda: self.assign(963, SPARE_BOX),
                "second solar ready group": lambda: self.assign(
                    964,
                    PANEL,
                    PANEL_BOX,
                    ATTIC_BOX,
                    group=self.relate("IfcGroup", 965, ObjectType="SolarReady"),
                ),
                "panel in another group": other_group(PANEL),
                "panel box in another group": other_group(PANEL_BOX),
                "attic box in another group": other_group(ATTIC_BOX),
                "weighted assignment": weighted,
                "non-product assignment": lambda: self.set(
                    ASSIGN, RelatedObjectsType="ACTOR"
                ),
            }
        )

    def test_unsupported_geometry(self):
        def second_solid():
            self.model[ATTIC_REP].Items = [
                self.model[ATTIC_SOLID],
                self.model[PANEL_SOLID],
            ]

        def second_representation():
            self.model[PANEL_SHAPE].Representations = [
                self.model[PANEL_REP],
                self.model[ATTIC_REP],
            ]

        def circle():
            self.model[PANEL_SOLID].SweptArea = self.model.createIfcCircleProfileDef(
                "AREA", None, None, 50.0
            )

        def rounded():
            self.model[
                PANEL_SOLID
            ].SweptArea = self.model.createIfcRoundedRectangleProfileDef(
                "AREA", None, None, 102.0, 54.0, 5.0
            )

        def subcontext():
            self.model[
                PANEL_REP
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
                ATTIC_FRAME,
                Axis=self.model[7],
                RefDirection=self.direction(0.6, 0.8, 0.0),
            )

        def grid_placement():
            self.model[PANEL_BOX].ObjectPlacement = None

        def mapped():
            self.set(PANEL_REP, RepresentationType="MappedRepresentation")

        self.cases(
            {
                "no representation": lambda: self.set(PANEL_BOX, Representation=None),
                "no placement": grid_placement,
                "two solids": second_solid,
                "two representations": second_representation,
                "circular profile": circle,
                "rounded profile": rounded,
                "curve profile": lambda: self.set(PANEL_PROFILE, ProfileType="CURVE"),
                "axis representation": lambda: self.set(
                    ATTIC_REP, RepresentationIdentifier="Axis"
                ),
                "mapped representation": mapped,
                "brep representation": lambda: self.set(
                    ATTIC_REP, RepresentationType="Brep"
                ),
                "subcontext": subcontext,
                "oblique extrusion": lambda: self.set(
                    PANEL_SOLID, ExtrudedDirection=self.direction(1.0, 0.0, 0.0)
                ),
                "skew extrusion": lambda: self.set(
                    PANEL_SOLID, ExtrudedDirection=self.direction(0.0, 0.6, 0.8)
                ),
                "skew placement": skew_placement,
                "sub-micrometre width": lambda: self.set(PANEL_PROFILE, XDim=101.60005),
                "sub-micrometre depth": lambda: self.set(
                    ATTIC_PROFILE, YDim=0.12345678
                ),
                "thin extrusion": lambda: self.set(ATTIC_SOLID, Depth=1e-06),
                "imprecise context": lambda: self.set(2, Precision=None),
                "centimetre units": lambda: self.set(5, Prefix="CENTI"),
            }
        )

    def test_no_sizing_or_compliance_inference(self):
        self.set(PANEL_PROFILE, XDim=1.0, YDim=1.0)
        self.set(ATTIC_PROFILE, XDim=5000.0, YDim=2.0)
        self.entry["dimensionErrorUm"] = 10**9
        survey = self.run_adapter()
        self.assertEqual(
            survey,
            {
                "panelXUm": {"value": 1000, "error": 10**9},
                "panelYUm": {"value": 1000, "error": 10**9},
                "atticXUm": {"value": 5000000, "error": 10**9},
                "atticYUm": {"value": 2000, "error": 10**9},
            },
        )
        text = repr((survey, self.trace)).casefold()
        for word in ("compl", "pass", "fail", "verdict", "adequate", "violat"):
            self.assertNotIn(word, text)


if __name__ == "__main__":
    unittest.main()
