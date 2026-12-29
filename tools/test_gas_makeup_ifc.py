"""Direct tests for the reviewed IFC4 gas makeup air duct diameter."""

import importlib.util
import unittest
from copy import deepcopy

if __package__:
    from .gas_makeup_ifc import gas_makeup
    from .test_gas_regulator_ifc import guid
else:
    from gas_makeup_ifc import gas_makeup
    from test_gas_regulator_ifc import guid


FAN, DUCT, SPARE = 30, 31, 32
PSET, DEFINITION, PROPERTY = 40, 41, 42
GROUP, ASSIGN = 50, 51
PROFILE, SOLID, BODY, SHAPE = 60, 61, 62, 63
ENTRY = {
    "edition": "2023 ORSC",
    "recordRef": "PRIVATE-MAKEUP-1",
    "source": "PRIVATE-PROJECT",
    "scopeConfirmed": True,
    "exceptionsCleared": True,
    "recordConfirmed": True,
    "inventoryConfirmed": True,
    "group": guid(GROUP),
    "duct": guid(DUCT),
    "surveyConfirmed": True,
    "dimensionErrorUm": 10,
}

STEP = f"""ISO-10303-21;
HEADER;
FILE_DESCRIPTION(('ViewDefinition [DesignTransferView]'),'2;1');
FILE_NAME('gas-makeup.ifc','2026-12-29T00:00:00',('Oregon Lean'),('Oregon Lean'),'Oregon Lean','Oregon Lean','');
FILE_SCHEMA(('IFC4'));
ENDSEC;
DATA;
#1=IFCPROJECT('{guid(1)}',$,'Synthetic building surveys',$,$,$,$,(#2),#3);
#2=IFCGEOMETRICREPRESENTATIONCONTEXT($,'Model',3,1.E-6,#4,$);
#3=IFCUNITASSIGNMENT((#5));
#4=IFCAXIS2PLACEMENT3D(#6,$,$);
#5=IFCSIUNIT(*,.LENGTHUNIT.,.MILLI.,.METRE.);
#6=IFCCARTESIANPOINT((0.,0.,0.));
#7=IFCDIRECTION((0.,0.,1.));
#9=IFCLOCALPLACEMENT($,#4);
#20=IFCBUILDING('{guid(20)}',$,'House',$,$,#9,$,$,.ELEMENT.,$,$,$);
#21=IFCRELAGGREGATES('{guid(21)}',$,$,$,#1,(#20));
#{PROFILE}=IFCCIRCLEPROFILEDEF(.AREA.,$,$,80.);
#{SOLID}=IFCEXTRUDEDAREASOLID(#{PROFILE},#4,#7,1200.);
#{BODY}=IFCSHAPEREPRESENTATION(#2,'Body','SweptSolid',(#{SOLID}));
#{SHAPE}=IFCPRODUCTDEFINITIONSHAPE($,$,(#{BODY}));
#{FAN}=IFCFAN('{guid(FAN)}',$,'Exhaust',$,'IndividualExhaust',#9,$,$,.USERDEFINED.);
#{DUCT}=IFCDUCTSEGMENT('{guid(DUCT)}',$,'Clear air',$,'MakeupAir',#9,#{SHAPE},$,.RIGIDSEGMENT.);
#{SPARE}=IFCDUCTSEGMENT('{guid(SPARE)}',$,'Other duct',$,'MakeupAir',#9,$,$,.RIGIDSEGMENT.);
#22=IFCRELCONTAINEDINSPATIALSTRUCTURE('{guid(22)}',$,$,$,(#{FAN},#{DUCT},#{SPARE}),#20);
#{PROPERTY}=IFCPROPERTYSINGLEVALUE('RecordRef',$,IFCIDENTIFIER('{ENTRY["recordRef"]}'),$);
#{PSET}=IFCPROPERTYSET('{guid(PSET)}',$,'OregonGasMakeup',$,(#{PROPERTY}));
#{DEFINITION}=IFCRELDEFINESBYPROPERTIES('{guid(DEFINITION)}',$,$,$,(#{FAN}),#{PSET});
#{GROUP}=IFCGROUP('{guid(GROUP)}',$,'Air survey',$,'GasMakeup');
#{ASSIGN}=IFCRELASSIGNSTOGROUP('{guid(ASSIGN)}',$,$,$,(#{FAN},#{DUCT}),$,#{GROUP});
ENDSEC;
END-ISO-10303-21;
"""


@unittest.skipUnless(
    importlib.util.find_spec("ifcopenshell"), "optional IFC dependency"
)
class GasMakeup(unittest.TestCase):
    def setUp(self):
        self.reset()

    def reset(self, step=STEP):
        import ifcopenshell

        ifcopenshell.get_log()
        self.model = ifcopenshell.file.from_string(step)
        self.assertFalse(ifcopenshell.get_log())
        self.entry = dict(ENTRY)
        self.trace = {"existing": True}

    def measure(self):
        return gas_makeup(self.model[FAN], self.entry, self.trace)

    def reading(self, value=160000, error=11):
        result = self.measure()
        self.assertEqual(result, {"diameterUm": {"value": value, "error": error}})
        for number in result["diameterUm"].values():
            self.assertIs(type(number), int)
        self.assertIs(self.trace["existing"], True)

    def rejected(self):
        before = deepcopy(self.trace)
        self.assertEqual(self.measure(), {})
        self.assertEqual(self.trace, before)

    def cases(self, mutations):
        for label, mutate in mutations.items():
            with self.subTest(label):
                self.reset()
                mutate()
                self.rejected()

    def set(self, number, **attributes):
        for name, value in attributes.items():
            setattr(self.model[number], name, value)

    def create(self, kind, number, **attributes):
        return self.model.create_entity(kind, GlobalId=guid(number), **attributes)

    def members(self, *numbers):
        self.set(ASSIGN, RelatedObjects=[self.model[n] for n in numbers])

    def test_schema_clear_diameter_and_trace(self):
        import ifcopenshell.validate

        logger = ifcopenshell.validate.json_logger()
        ifcopenshell.validate.validate(self.model, logger)
        self.assertEqual(logger.statements, [])
        self.reading()
        for key in ("group", "duct"):
            self.assertEqual(self.trace[key], ENTRY[key])
        self.assertEqual(self.trace["assignment"], guid(ASSIGN))
        self.assertEqual(self.trace["radiusUm"], "80000")
        self.members(DUCT, FAN)
        self.set(ASSIGN, RelatedObjectsType="PRODUCT")
        self.set(DUCT, Name="Nominal diameter 200 mm")
        self.set(SOLID, Depth=500.0)
        self.reading()
        self.set(PROFILE, Radius=76.2)
        self.reading(152400)
        self.assertEqual(self.trace["radiusUm"], "76200")

    def test_rigid_placements_preserve_diameter(self):
        m = self.model
        frame = m.createIfcAxis2Placement3D(
            m.createIfcCartesianPoint((50.0, 200.0, 800.0)),
            m.createIfcDirection((0.0, 1.0, 0.0)),
            m.createIfcDirection((1.0, 0.0, 0.0)),
        )
        self.set(DUCT, ObjectPlacement=m.createIfcLocalPlacement(m[9], frame))
        self.set(
            PROFILE,
            Position=m.createIfcAxis2Placement2D(
                m.createIfcCartesianPoint((10.0, -2.0)),
                m.createIfcDirection((0.0, -1.0)),
            ),
        )
        self.set(7, DirectionRatios=(0.0, 0.0, -1.0))
        self.reading()
        frame.RefDirection = frame.Axis
        self.rejected()

    def test_units_precision_and_outward_rounding(self):
        self.entry["dimensionErrorUm"] = 0
        self.reading(error=1)
        self.set(5, Prefix=None)
        self.set(PROFILE, Radius=0.08)
        # One micrometre per end plus nonzero conversion error.
        self.reading(error=3)
        self.set(2, Precision=1e-9)
        self.reading(error=1)
        self.reset()
        # Fractional micrometres in the diameter and model precision must
        # both fit inside the error bound, even with a whole-number survey.
        self.set(2, Precision=0.0002)
        self.set(PROFILE, Radius=80.00045)
        self.reading(160000, 12)
        self.set(PROFILE, Radius=80.00055)
        self.reading(160001, 11)

    def test_closed_typed_review(self):
        for key in (
            "group",
            "duct",
            "surveyConfirmed",
            "dimensionErrorUm",
            "recordRef",
        ):
            with self.subTest(missing=key):
                self.entry = dict(ENTRY)
                del self.entry[key]
                self.rejected()
        for key, values in {
            "scopeConfirmed": (1,),
            "recordRef": ("OTHER", None),
            "surveyConfirmed": (False, 1, "true"),
            "dimensionErrorUm": (True, -1, 10.0, "10", None, 2**53),
            "group": (guid(FAN), GROUP, None),
            "duct": (guid(FAN), guid(SPARE), DUCT, [guid(DUCT)], None),
            "diameterUm": (160000, {"value": 160000, "error": 0}),
            "compliant": (True,),
        }.items():
            for value in values:
                with self.subTest(key=key, value=value):
                    self.entry = dict(ENTRY, **{key: value})
                    self.rejected()
        for entry, trace in ((None, {}), ([], {}), (ENTRY, [])):
            self.assertEqual(gas_makeup(self.model[FAN], entry, trace), {})
            self.assertFalse(trace)

    def test_exact_roles_and_unique_identities(self):
        for old, new in (
            ("('IFC4')", "('IFC4X3_ADD2')"),
            ("IFCFAN(", "IFCUNITARYEQUIPMENT("),
            ("IFCDUCTSEGMENT(", "IFCPIPESEGMENT("),
            ("IFCGROUP(", "IFCSYSTEM("),
        ):
            with self.subTest(replacement=new):
                self.reset(STEP.replace(old, new))
                self.rejected()
        self.cases(
            {
                "fan role": lambda: self.set(FAN, ObjectType="IndividualExhaust "),
                "fan type": lambda: self.set(FAN, PredefinedType="NOTDEFINED"),
                "duct role": lambda: self.set(DUCT, ObjectType="MakeupAir "),
                "flexible": lambda: self.set(DUCT, PredefinedType="FLEXIBLESEGMENT"),
                "group role": lambda: self.set(GROUP, ObjectType="GasMakeup "),
                "bad fan id": lambda: self.set(FAN, GlobalId="bad"),
                "bad link id": lambda: self.set(ASSIGN, GlobalId="bad"),
            }
        )
        for n in (FAN, DUCT, GROUP, ASSIGN, PSET, DEFINITION):
            with self.subTest(duplicate=n):
                self.reset()
                self.set(SPARE, GlobalId=guid(n))
                self.rejected()

    def test_untyped_members_without_parts_or_voids(self):
        for n in (FAN, DUCT):
            with self.subTest(typed=n):
                self.reset()
                obj = self.model[n]
                self.create(
                    "IfcRelDefinesByType",
                    900,
                    RelatedObjects=[obj],
                    RelatingType=self.create(
                        obj.is_a() + "Type", 901, PredefinedType=obj.PredefinedType
                    ),
                )
                self.rejected()
            with self.subTest(parts=n):
                self.reset()
                self.create(
                    "IfcRelAggregates",
                    900,
                    RelatingObject=self.model[n],
                    RelatedObjects=[self.model[SPARE]],
                )
                self.rejected()
            with self.subTest(void=n):
                self.reset()
                self.create(
                    "IfcRelVoidsElement",
                    900,
                    RelatingBuildingElement=self.model[n],
                    RelatedOpeningElement=self.create("IfcOpeningElement", 901),
                )
                self.rejected()

    def test_one_local_fan_record(self):
        def extra_record(n, name="OregonGasMakeup"):
            mark = self.model.createIfcPropertySingleValue(
                "RecordRef", None, self.model.createIfcIdentifier(ENTRY["recordRef"])
            )
            self.create(
                "IfcRelDefinesByProperties",
                901,
                RelatedObjects=[self.model[n]],
                RelatingPropertyDefinition=self.create(
                    "IfcPropertySet", 900, Name=name, HasProperties=[mark]
                ),
            )

        self.cases(
            {
                "absent": lambda: self.model.remove(self.model[DEFINITION]),
                "shared": lambda: self.set(
                    DEFINITION, RelatedObjects=[self.model[FAN], self.model[SPARE]]
                ),
                "duplicate": lambda: extra_record(FAN),
                "alias": lambda: extra_record(FAN, " oregongasmakeup "),
                "on duct": lambda: extra_record(DUCT),
                "on group": lambda: extra_record(GROUP),
                "wrong set": lambda: self.set(PSET, Name="OregonMakeup"),
                "wrong property": lambda: self.set(PROPERTY, Name="RecordREF"),
                "wrong type": lambda: self.set(
                    PROPERTY, NominalValue=self.model.createIfcLabel(ENTRY["recordRef"])
                ),
                "unit": lambda: self.set(PROPERTY, Unit=self.model[5]),
                "no value": lambda: self.set(PROPERTY, NominalValue=None),
                "property alias": lambda: self.set(
                    PSET,
                    HasProperties=[
                        self.model[PROPERTY],
                        self.model.createIfcPropertySingleValue(" recordref "),
                    ],
                ),
                "duplicate property": lambda: self.set(
                    PSET,
                    HasProperties=[
                        self.model[PROPERTY],
                        self.model.createIfcPropertySingleValue("RecordRef"),
                    ],
                ),
            }
        )

    def test_exclusive_pair(self):
        def assign(n, group):
            self.create(
                "IfcRelAssignsToGroup",
                900,
                RelatedObjects=[self.model[n]],
                RelatingGroup=group,
            )

        self.cases(
            {
                "absent": lambda: self.model.remove(self.model[ASSIGN]),
                "missing fan": lambda: self.members(DUCT),
                "missing duct": lambda: self.members(FAN),
                "repeated duct": lambda: self.members(FAN, DUCT, DUCT),
                "extra duct": lambda: self.members(FAN, DUCT, SPARE),
                "non-product": lambda: self.set(ASSIGN, RelatedObjectsType="ACTOR"),
                "second assignment": lambda: assign(SPARE, self.model[GROUP]),
            }
        )
        for n in (FAN, DUCT, GROUP):
            with self.subTest(other_group=n):
                self.reset()
                assign(n, self.create("IfcGroup", 901))
                self.rejected()
        self.reset()
        self.set(SPARE, Representation=self.model[SHAPE])
        self.set(DUCT, Representation=None)
        self.members(FAN, SPARE)
        self.rejected()
        self.entry["duct"] = guid(SPARE)
        self.reading()

    def test_project_units_and_context(self):
        self.cases(
            {
                "missing units": lambda: self.set(1, UnitsInContext=None),
                "two lengths": lambda: self.set(
                    3,
                    Units=[
                        self.model[5],
                        self.model.createIfcSIUnit(None, "LENGTHUNIT", None, "METRE"),
                    ],
                ),
                "centimetres": lambda: self.set(5, Prefix="CENTI"),
                "2D": lambda: self.set(2, CoordinateSpaceDimension=2),
                "no precision": lambda: self.set(2, Precision=None),
                "zero precision": lambda: self.set(2, Precision=0.0),
                "negative precision": lambda: self.set(2, Precision=-1e-6),
                "unresolved diameter": lambda: self.set(2, Precision=40.0),
                "foreign context": lambda: self.set(
                    BODY,
                    ContextOfItems=self.model.createIfcGeometricRepresentationContext(
                        None, "Model", 3, 1e-6, self.model[4]
                    ),
                ),
            }
        )

    def test_single_solid_circle_of_clear_air(self):
        self.cases(
            {
                "no body": lambda: self.set(DUCT, Representation=None),
                "no placement": lambda: self.set(DUCT, ObjectPlacement=None),
                "placement cycle": lambda: self.set(9, PlacementRelTo=self.model[9]),
                "non-body": lambda: self.set(BODY, RepresentationIdentifier="Axis"),
                "wrong type": lambda: self.set(BODY, RepresentationType="Brep"),
                "two bodies": lambda: self.set(
                    SHAPE, Representations=[self.model[BODY], self.model[BODY]]
                ),
                "two solids": lambda: self.set(
                    BODY, Items=[self.model[SOLID], self.model[SOLID]]
                ),
                "curve": lambda: self.set(PROFILE, ProfileType="CURVE"),
                "rectangle": lambda: self.set(
                    SOLID,
                    SweptArea=self.model.createIfcRectangleProfileDef(
                        "AREA", None, None, 160.0, 160.0
                    ),
                ),
                "hollow wall": lambda: self.set(
                    SOLID,
                    SweptArea=self.model.createIfcCircleHollowProfileDef(
                        "AREA", None, None, 80.0, 1.0
                    ),
                ),
                "oblique": lambda: self.set(7, DirectionRatios=(1.0, 0.0, 1.0)),
                "zero axis": lambda: self.set(7, DirectionRatios=(0.0, 0.0, 0.0)),
                "zero radius": lambda: self.set(PROFILE, Radius=0.0),
                "negative radius": lambda: self.set(PROFILE, Radius=-80.0),
                "submicrometre diameter": lambda: self.set(PROFILE, Radius=0.0004),
                "unsafe diameter": lambda: self.set(PROFILE, Radius=1e13),
                "zero depth": lambda: self.set(SOLID, Depth=0.0),
                "negative depth": lambda: self.set(SOLID, Depth=-1200.0),
            }
        )

    def test_unshared_geometry(self):
        self.cases(
            {
                "shape": lambda: self.set(SPARE, Representation=self.model[SHAPE]),
                "body": lambda: self.model.createIfcRepresentationMap(
                    self.model[4], self.model[BODY]
                ),
                "solid": lambda: self.model.createIfcShapeRepresentation(
                    self.model[2], "Body", "SweptSolid", [self.model[SOLID]]
                ),
                "profile": lambda: self.model.createIfcExtrudedAreaSolid(
                    self.model[PROFILE], self.model[4], self.model[7], 100.0
                ),
            }
        )

    def test_mapped_duct_body(self):
        m = self.model
        mapping = m.createIfcRepresentationMap(m[4], m[BODY])
        target = m.createIfcCartesianTransformationOperator3D(None, None, m[6], 2.0)
        item = m.createIfcMappedItem(mapping, target)
        body = m.createIfcShapeRepresentation(
            m[2], "Body", "MappedRepresentation", [item]
        )
        self.set(SHAPE, Representations=[body])
        self.rejected()


if __name__ == "__main__":
    unittest.main()
