"""Direct tests for reviewed IFC4 gas pipe material and footprint evidence."""

import importlib.util
import unittest
from copy import deepcopy

if __package__:
    from .gas_pipe_ifc import gas_pipe
    from .test_gas_regulator_ifc import box, guid
else:
    from gas_pipe_ifc import gas_pipe
    from test_gas_regulator_ifc import box, guid


PIPE, BASE, FLOOR, SPARE = range(30, 34)
MEMBERS = (PIPE, BASE, FLOOR)
PSET, DEFINITION, PROPERTY = 40, 41, 42
GROUP, ASSIGN = 50, 51
MATERIAL, ASSOCIATION = 60, 61
ENTRY = {
    "edition": "2023 ORSC",
    "recordRef": "PRIVATE-PIPE-1",
    "source": "PRIVATE-PROJECT",
    "scopeConfirmed": True,
    "exceptionsCleared": True,
    "recordConfirmed": True,
    "inventoryConfirmed": True,
    "group": guid(GROUP),
    "footprints": [guid(FLOOR), guid(BASE)],
    "materialClass": "plastic",
    "surveyConfirmed": True,
    "positionErrorUm": 25,
}


STEP = f"""ISO-10303-21;
HEADER;
FILE_DESCRIPTION(('ViewDefinition [DesignTransferView]'),'2;1');
FILE_NAME('gas-pipe.ifc','2026-12-29T00:00:00',('Oregon Lean'),('Oregon Lean'),'Oregon Lean','Oregon Lean','');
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
#8=IFCDIRECTION((0.,1.,0.));
#9=IFCLOCALPLACEMENT($,#4);
#20=IFCBUILDING('{guid(20)}',$,'House',$,$,#9,$,$,.ELEMENT.,$,$,$);
#21=IFCRELAGGREGATES('{guid(21)}',$,$,$,#1,(#20));
{box(PIPE, "IFCPIPESEGMENT", ".RIGIDSEGMENT.", (0, 0, -500), (2000, 100, 100))}
{box(BASE, "IFCSLAB", ".BASESLAB.", (1400, 540, 0), (1000, 1000, 200))}
{box(FLOOR, "IFCSLAB", ".FLOOR.", (-2000, 0, 500), (1000, 1000, 150))}
#{SPARE}=IFCPIPESEGMENT('{guid(SPARE)}',$,'Other pipe',$,$,#9,$,$,.RIGIDSEGMENT.);
#22=IFCRELCONTAINEDINSPATIALSTRUCTURE('{guid(22)}',$,$,$,(#{PIPE},#{BASE},#{FLOOR},#{SPARE}),#20);
#{PROPERTY}=IFCPROPERTYSINGLEVALUE('RecordRef',$,IFCIDENTIFIER('PRIVATE-PIPE-1'),$);
#{PSET}=IFCPROPERTYSET('{guid(PSET)}',$,'OregonGasPipe',$,(#{PROPERTY}));
#{DEFINITION}=IFCRELDEFINESBYPROPERTIES('{guid(DEFINITION)}',$,$,$,(#{PIPE}),#{PSET});
#{GROUP}=IFCGROUP('{guid(GROUP)}',$,'Pipe survey',$,'GasPipe');
#{ASSIGN}=IFCRELASSIGNSTOGROUP('{guid(ASSIGN)}',$,$,$,(#{PIPE},#{BASE},#{FLOOR}),$,#{GROUP});
#{MATERIAL}=IFCMATERIAL('Surveyed material',$,'plastic');
#{ASSOCIATION}=IFCRELASSOCIATESMATERIAL('{guid(ASSOCIATION)}',$,$,$,(#{PIPE}),#{MATERIAL});
ENDSEC;
END-ISO-10303-21;
"""


@unittest.skipUnless(
    importlib.util.find_spec("ifcopenshell"), "optional IFC dependency"
)
class GasPipe(unittest.TestCase):
    def setUp(self):
        self.reset()

    def reset(self, step=STEP):
        import ifcopenshell

        ifcopenshell.get_log()
        self.model = ifcopenshell.file.from_string(step)
        self.assertFalse(ifcopenshell.get_log())
        self.entry = deepcopy(ENTRY)
        self.trace = {"existing": True}

    def measure(self):
        return gas_pipe(self.model[PIPE], self.entry, self.trace)

    def reading(self, under, material="plastic"):
        result = self.measure()
        self.assertEqual(result, {"pipeMaterial": material, "underFootprint": under})
        self.assertIs(result["underFootprint"], under)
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

    def move(self, number, x, y, z=0):
        self.set(10 * number, Coordinates=(float(x), float(y), float(z)))

    def members(self, *numbers):
        self.set(ASSIGN, RelatedObjects=[self.model[n] for n in numbers])

    def inventory(self, *slabs):
        self.members(PIPE, *slabs)
        self.entry["footprints"] = list(map(guid, slabs))

    def test_schema_outer_envelope_and_complete_trace(self):
        import ifcopenshell.validate

        logger = ifcopenshell.validate.json_logger()
        ifcopenshell.validate.validate(self.model, logger)
        self.assertEqual(logger.statements, [])
        # Only the last 100 mm of the pipe overlaps BASE, and only by
        # 10 mm across its width. The centre line misses both slabs.
        self.reading(True)
        self.assertEqual(self.trace["group"], guid(GROUP))
        self.assertEqual(self.trace["assignment"], guid(ASSIGN))
        self.assertEqual(self.trace["materialAssociation"], guid(ASSOCIATION))
        self.assertCountEqual(self.trace["footprints"], ENTRY["footprints"])
        self.assertEqual(self.trace["overFootprints"], [guid(BASE)])
        self.assertEqual(set(self.trace["boxesUm"]), set(map(guid, MEMBERS)))
        self.assertEqual(
            self.trace["boxesUm"][guid(PIPE)],
            [["-1000000", "-50000", "-500000"], ["1000000", "50000", "-400000"]],
        )
        self.members(*reversed(MEMBERS))
        self.set(ASSIGN, RelatedObjectsType="PRODUCT")
        self.entry["footprints"].reverse()
        self.reading(True)
        # The combined bounding rectangle spans the pipe, but neither
        # footprint does. Moving only the floor must change the answer.
        self.move(BASE, 2000, 0)
        self.reading(False)
        self.assertEqual(self.trace["overFootprints"], [])
        self.move(FLOOR, 0, 0, 500)
        self.reading(True)
        self.assertEqual(self.trace["overFootprints"], [guid(FLOOR)])
        self.move(BASE, 0, 0)
        self.reading(True)
        self.assertCountEqual(self.trace["overFootprints"], ENTRY["footprints"])
        self.move(BASE, 2000, 0)
        self.inventory(BASE)
        self.reading(False)
        self.inventory(FLOOR)
        self.reading(True)

    def test_ifc4_pipe_only(self):
        self.reset(STEP.replace("('IFC4')", "('IFC4X3_ADD2')"))
        self.rejected()
        # A duct can carry the very same RIGIDSEGMENT enumeration.
        self.reset(STEP.replace("IFCPIPESEGMENT", "IFCDUCTSEGMENT", 1))
        self.rejected()

    def test_exact_category_and_independent_review(self):
        for category in ("plastic", "steel", "other"):
            with self.subTest(category=category):
                self.set(MATERIAL, Category=category)
                self.entry["materialClass"] = category
                self.reading(True, category)
                self.entry["materialClass"] = (
                    "other" if category == "steel" else "steel"
                )
                self.rejected()
        self.set(MATERIAL, Name="plastic")
        for category in (None, "", "Plastic", "plastic ", " steel", "copper"):
            with self.subTest(invalid=category):
                self.set(MATERIAL, Category=category)
                self.entry["materialClass"] = "plastic"
                self.rejected()
                self.entry["materialClass"] = category
                self.rejected()

    def test_one_direct_unambiguous_material(self):
        def extra(material):
            self.create(
                "IfcRelAssociatesMaterial",
                900,
                RelatedObjects=[self.model[PIPE]],
                RelatingMaterial=material,
            )

        self.cases(
            {
                "absent": lambda: self.model.remove(self.model[ASSOCIATION]),
                "slab only": lambda: self.set(
                    ASSOCIATION, RelatedObjects=[self.model[BASE]]
                ),
                "shared": lambda: self.set(
                    ASSOCIATION, RelatedObjects=[self.model[PIPE], self.model[SPARE]]
                ),
                "duplicate": lambda: extra(self.model[MATERIAL]),
                "conflict": lambda: extra(
                    self.model.createIfcMaterial("Other", None, "steel")
                ),
                "list": lambda: self.set(
                    ASSOCIATION,
                    RelatingMaterial=self.model.createIfcMaterialList(
                        [self.model[MATERIAL]]
                    ),
                ),
                "composite": lambda: self.model.create_entity(
                    "IfcMaterialRelationship",
                    RelatingMaterial=self.model[MATERIAL],
                    RelatedMaterials=[
                        self.model.createIfcMaterial("Other", None, "steel")
                    ],
                ),
                "malformed id": lambda: self.set(ASSOCIATION, GlobalId="bad"),
            }
        )

    def test_plan_tangency_and_combined_error_on_either_axis(self):
        # At a centre offset of 1500 or 550 mm the faces just touch.
        # A single combined 25 µm bound resolves a 40 µm gap or overlap.
        for sign in (-1, 1):
            for axis, limit in enumerate((1500, 550)):
                for delta in (-0.04, -0.025, -0.01, 0, 0.01, 0.025, 0.04):
                    with self.subTest(axis=axis, sign=sign, delta=delta):
                        at = [0, 0]
                        at[axis] = sign * (limit + delta)
                        self.move(BASE, *at)
                        if abs(delta) <= 0.025:
                            self.rejected()
                        else:
                            self.reading(delta < 0)
        # Definite separation on one axis resolves a near miss on the other.
        self.move(BASE, 1500.04, 549.99)
        self.reading(False)
        self.entry["positionErrorUm"] = 0
        for x, y in (
            (1500, 550),
            (1500, 0),
            (0, 550),
            (0, 549.999997),
            (0, 550.000003),
        ):
            with self.subTest(x=x, y=y):
                self.move(BASE, x, y)
                self.rejected()
        self.move(BASE, 1499.99, 549.99)
        self.reading(True)
        # A conclusive overlap cannot excuse an ambiguous second slab.
        self.entry["footprints"].reverse()
        self.move(FLOOR, -1500, 0, 500)
        self.rejected()

    def test_pipe_wholly_below_every_slab(self):
        # Even the plan-disjoint floor must clear the pipe top at -400 mm.
        for x in (0, -2000):
            for z in (-399.975, -399.99, -400, -450, -800):
                with self.subTest(x=x, z=z):
                    self.move(FLOOR, x, 0, z)
                    self.rejected()
            self.move(FLOOR, x, 0, -399.96)
            self.reading(True)
        self.entry["positionErrorUm"] = 0
        self.move(BASE, 0, 0, -399.999997)
        self.rejected()

    def test_units_rotation_and_relative_placement(self):
        self.move(BASE, 0, 550.01)
        self.rejected()
        self.set(5, Prefix=None)
        self.reading(False)
        self.reset()
        self.set(10 * PIPE + 1, Axis=self.model[7], RefDirection=self.model[8])
        self.reading(False)
        self.move(PIPE, 100, 200, -500)
        self.set(10 * BASE + 2, PlacementRelTo=self.model[PIPE].ObjectPlacement)
        # In the pipe frame this is the same marginal overlap as before.
        self.move(BASE, 1400, 540, 500)
        self.reading(True)

    def test_closed_typed_manifest(self):
        for key in (
            "group",
            "footprints",
            "materialClass",
            "surveyConfirmed",
            "positionErrorUm",
            "recordRef",
        ):
            with self.subTest(missing=key):
                self.entry = deepcopy(ENTRY)
                del self.entry[key]
                self.rejected()
        for key, values in {
            "scopeConfirmed": (1,),
            "recordRef": ("OTHER", None),
            "surveyConfirmed": (False, 1, "true"),
            "positionErrorUm": (True, -1, 25.0, "25", None),
            "materialClass": (None, ["plastic"], 1, "Plastic", "plastic "),
            "group": (guid(PIPE), None, GROUP),
            "footprints": (
                None,
                guid(BASE),
                tuple(ENTRY["footprints"]),
                [],
                [guid(BASE)],
                [guid(BASE), guid(BASE)],
                [guid(BASE), guid(PIPE)],
                [guid(BASE), guid(SPARE)],
                [guid(BASE), FLOOR],
                [[guid(BASE)]],
            ),
            "underFootprint": (True, False),
            "pipeMaterial": ("plastic",),
            "compliant": (False,),
        }.items():
            for value in values:
                with self.subTest(key=key, value=value):
                    self.entry = dict(ENTRY, **{key: value})
                    self.rejected()
        for entry, trace in ((None, {}), ([], {}), (ENTRY, [])):
            self.assertEqual(gas_pipe(self.model[PIPE], entry, trace), {})
            self.assertFalse(trace)

    def test_exact_untyped_roles_and_unique_identifiers(self):
        self.cases(
            {
                "flexible": lambda: self.set(PIPE, PredefinedType="FLEXIBLESEGMENT"),
                "unspecified": lambda: self.set(PIPE, PredefinedType=None),
                "roof": lambda: self.set(FLOOR, PredefinedType="ROOF"),
                "second pipe": lambda: self.inventory(BASE, SPARE),
                "malformed pipe": lambda: self.set(PIPE, GlobalId="bad"),
                "malformed assignment": lambda: self.set(ASSIGN, GlobalId="bad"),
            }
        )
        for n in (*MEMBERS, GROUP, ASSIGN, PSET, DEFINITION, ASSOCIATION):
            with self.subTest(duplicate=n):
                self.reset()
                self.set(SPARE, GlobalId=guid(n))
                self.rejected()
        for n in MEMBERS:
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

    def test_direct_individual_record_ref(self):
        def extra_record(n, name="OregonGasPipe"):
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
                    DEFINITION, RelatedObjects=[self.model[PIPE], self.model[SPARE]]
                ),
                "empty": lambda: self.set(PSET, HasProperties=[]),
                "duplicate": lambda: extra_record(PIPE),
                "alias": lambda: extra_record(PIPE, " oregongaspipe "),
                "on group": lambda: extra_record(GROUP),
                "on slab": lambda: extra_record(FLOOR),
                "wrong name": lambda: self.set(PROPERTY, Name="RecordREF"),
                "wrong type": lambda: self.set(
                    PROPERTY, NominalValue=self.model.createIfcLabel(ENTRY["recordRef"])
                ),
                "unit": lambda: self.set(PROPERTY, Unit=self.model[5]),
                "no value": lambda: self.set(PROPERTY, NominalValue=None),
                "duplicate property": lambda: self.set(
                    PSET,
                    HasProperties=[
                        self.model[PROPERTY],
                        self.model.createIfcPropertySingleValue("RecordRef"),
                    ],
                ),
            }
        )

    def test_single_exclusive_group_and_complete_inventory(self):
        def assign(n, group):
            self.create(
                "IfcRelAssignsToGroup",
                900,
                RelatedObjects=[self.model[n]],
                RelatingGroup=group,
            )

        def system():
            group = self.create("IfcSystem", 900, ObjectType="GasPipe")
            self.entry["group"] = group.GlobalId
            self.set(ASSIGN, RelatingGroup=group)

        def weighted():
            members = self.model[ASSIGN].RelatedObjects
            self.model.remove(self.model[ASSIGN])
            self.create(
                "IfcRelAssignsToGroupByFactor",
                ASSIGN,
                RelatedObjects=members,
                RelatingGroup=self.model[GROUP],
                Factor=1.0,
            )

        self.cases(
            {
                "wrong role": lambda: self.set(GROUP, ObjectType="GasPipe "),
                "unassigned": lambda: self.model.remove(self.model[ASSIGN]),
                "empty inventory": lambda: self.inventory(),
                "missing pipe": lambda: self.members(BASE, FLOOR),
                "missing floor": lambda: self.members(PIPE, BASE),
                "repeated member": lambda: self.members(*MEMBERS, BASE),
                "unlisted": lambda: self.members(*MEMBERS, SPARE),
                "non-product": lambda: self.set(ASSIGN, RelatedObjectsType="ACTOR"),
                "second assignment": lambda: assign(SPARE, self.model[GROUP]),
                "weighted": weighted,
                "system": system,
                "nested": lambda: self.create(
                    "IfcRelNests",
                    900,
                    RelatedObjects=[self.model[GROUP]],
                    RelatingObject=self.create("IfcGroup", 901),
                ),
            }
        )
        for n in (*MEMBERS, GROUP):
            with self.subTest(other_group=n):
                self.reset()
                assign(n, self.create("IfcGroup", 901))
                self.rejected()

    def test_invalid_geometry_including_disjoint_slab(self):
        self.cases(
            {
                "no pipe body": lambda: self.set(PIPE, Representation=None),
                "no pipe placement": lambda: self.set(PIPE, ObjectPlacement=None),
                "no floor body": lambda: self.set(FLOOR, Representation=None),
                "non-body": lambda: self.set(
                    10 * FLOOR + 5, RepresentationIdentifier="Axis"
                ),
                "non-square section": lambda: self.set(10 * PIPE + 3, YDim=101.0),
                "cube": lambda: self.set(10 * PIPE + 3, XDim=100.0),
                "zero width": lambda: self.set(10 * BASE + 3, XDim=0.0),
                "unresolved faces": lambda: self.set(10 * FLOOR + 4, Depth=1e-06),
                "circular": lambda: self.set(
                    10 * FLOOR + 2, PlacementRelTo=self.model[FLOOR].ObjectPlacement
                ),
                "skew": lambda: self.set(
                    10 * PIPE + 1,
                    Axis=self.model[7],
                    RefDirection=self.model.createIfcDirection((0.6, 0.8, 0.0)),
                ),
                "unsupported units": lambda: self.set(5, Prefix="CENTI"),
                "no precision": lambda: self.set(2, Precision=None),
                "two solids": lambda: self.set(
                    10 * PIPE + 5, Items=[self.model[304], self.model[314]]
                ),
            }
        )


if __name__ == "__main__":
    unittest.main()
