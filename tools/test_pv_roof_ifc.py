"""Direct tests for reviewed IFC4 roof framing spacing beneath a PV panel."""

import importlib.util
import unittest
from copy import deepcopy

if __package__:
    from .pv_roof_ifc import pv_roof
else:
    from pv_roof_ifc import pv_roof


def guid(number):
    return f"{number:022d}"


PANEL, FIRST, SECOND, THIRD, SPARE, OTHER = 30, 31, 32, 33, 34, 35
PSET, DEFINITION, PROPERTY = 40, 41, 42
GROUP, ASSIGN = 50, 51
RAFTERS = (FIRST, SECOND, THIRD)
ENTRY = {
    "edition": "2023 ORSC",
    "recordRef": "PRIVATE-PV-1",
    "source": "PRIVATE-PROJECT",
    "scopeConfirmed": True,
    "exceptionsCleared": True,
    "recordConfirmed": True,
    "inventoryConfirmed": True,
    "group": guid(GROUP),
    "rafters": [guid(THIRD), guid(FIRST), guid(SECOND)],
    "framingConfirmed": True,
    "spacingErrorUm": 25,
}


def box(number, kind, predefined, at, size=(50, 5000, 200)):
    """Use the same centred rectangular extrusion and placement as specialty-shapes."""
    x, y, z = at
    width, depth, height = size
    point, frame, place, profile, solid, rep, shape = range(
        10 * number, 10 * number + 7
    )
    return f"""#{point}=IFCCARTESIANPOINT(({x}.,{y}.,{z}.));
#{frame}=IFCAXIS2PLACEMENT3D(#{point},$,$);
#{place}=IFCLOCALPLACEMENT(#9,#{frame});
#{profile}=IFCRECTANGLEPROFILEDEF(.AREA.,$,$,{width}.,{depth}.);
#{solid}=IFCEXTRUDEDAREASOLID(#{profile},#4,#7,{height}.);
#{rep}=IFCSHAPEREPRESENTATION(#2,'Body','SweptSolid',(#{solid}));
#{shape}=IFCPRODUCTDEFINITIONSHAPE($,$,(#{rep}));
#{number}={kind}('{guid(number)}',$,'Survey',$,$,#{place},#{shape},$,{predefined});"""


STEP = f"""ISO-10303-21;
HEADER;
FILE_DESCRIPTION(('ViewDefinition [DesignTransferView]'),'2;1');
FILE_NAME('pv-roof.ifc','2026-12-29T00:00:00',('Oregon Lean'),('Oregon Lean'),'Oregon Lean','Oregon Lean','');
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
#10=IFCDIRECTION((1.,0.,0.));
#20=IFCBUILDING('{guid(20)}',$,'House',$,$,#9,$,$,.ELEMENT.,$,$,$);
#21=IFCRELAGGREGATES('{guid(21)}',$,$,$,#1,(#20));
{box(PANEL, "IFCSOLARDEVICE", ".SOLARPANEL.", (500, 0, 3300), (1800, 900, 50))}
{box(FIRST, "IFCMEMBER", ".RAFTER.", (0, 0, 3000))}
{box(SECOND, "IFCMEMBER", ".RAFTER.", (400, 0, 3000))}
{box(THIRD, "IFCMEMBER", ".RAFTER.", (1010, 0, 3000))}
{box(SPARE, "IFCMEMBER", ".RAFTER.", (2000, 0, 3000))}
#{OTHER}=IFCSOLARDEVICE('{guid(OTHER)}',$,'Other panel',$,$,#9,$,$,.SOLARPANEL.);
#22=IFCRELCONTAINEDINSPATIALSTRUCTURE('{guid(22)}',$,$,$,(#{PANEL},#{FIRST},#{SECOND},#{THIRD},#{SPARE},#{OTHER}),#20);
#{PROPERTY}=IFCPROPERTYSINGLEVALUE('RecordRef',$,IFCIDENTIFIER('PRIVATE-PV-1'),$);
#{PSET}=IFCPROPERTYSET('{guid(PSET)}',$,'OregonPvRoof',$,(#{PROPERTY}));
#{DEFINITION}=IFCRELDEFINESBYPROPERTIES('{guid(DEFINITION)}',$,$,$,(#{PANEL}),#{PSET});
#{GROUP}=IFCGROUP('{guid(GROUP)}',$,'PV roof',$,'PvRoof');
#{ASSIGN}=IFCRELASSIGNSTOGROUP('{guid(ASSIGN)}',$,$,$,(#{PANEL},#{FIRST},#{SECOND},#{THIRD}),$,#{GROUP});
ENDSEC;
END-ISO-10303-21;
"""


@unittest.skipUnless(
    importlib.util.find_spec("ifcopenshell"), "optional IFC dependency"
)
class PvRoof(unittest.TestCase):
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
        return pv_roof(self.model[PANEL], self.entry, self.trace)

    def spacing(self, value, error=25):
        result = self.measure()
        self.assertEqual(result, {"framingUm": {"value": value, "error": error}})
        for n in result["framingUm"].values():
            self.assertIs(type(n), int)

    def rejected(self):
        before = deepcopy(self.trace)
        with self.assertRaises(ValueError) as caught:
            self.measure()
        self.assertEqual(self.trace, before)
        for text in (ENTRY["recordRef"], ENTRY["source"], guid(PANEL), guid(FIRST)):
            self.assertNotIn(text, str(caught.exception))

    def cases(self, mutations):
        for label, mutate in mutations.items():
            with self.subTest(label):
                self.reset()
                mutate()
                self.rejected()

    def members(self, *numbers):
        self.model[ASSIGN].RelatedObjects = [self.model[n] for n in numbers]

    def inventory(self, *rafters):
        self.members(PANEL, *rafters)
        self.entry["rafters"] = [guid(n) for n in rafters]

    def move(self, number, x, y=0, z=3000):
        self.model[10 * number].Coordinates = (float(x), float(y), float(z))

    def turn(self, number, axis=7, ref=8):
        self.set(10 * number + 1, Axis=self.model[axis], RefDirection=self.model[ref])

    def set(self, number, **attributes):
        for name, value in attributes.items():
            setattr(self.model[number], name, value)

    def create(self, kind, number, **attributes):
        return self.model.create_entity(kind, GlobalId=guid(number), **attributes)

    def test_schema_maximum_adjacent_spacing_and_trace(self):
        import ifcopenshell.validate

        logger = ifcopenshell.validate.json_logger()
        ifcopenshell.validate.validate(self.model, logger)
        self.assertEqual(logger.statements, [])
        self.spacing(610000)
        self.assertEqual(
            self.trace,
            {
                "existing": True,
                "assignment": guid(ASSIGN),
                "group": guid(GROUP),
                "rafters": [guid(THIRD), guid(FIRST), guid(SECOND)],
                "runAxis": "Y",
                "boxesUm": {
                    guid(THIRD): [
                        ["985000", "-2500000", "3000000"],
                        ["1035000", "2500000", "3200000"],
                    ],
                    guid(FIRST): [
                        ["-25000", "-2500000", "3000000"],
                        ["25000", "2500000", "3200000"],
                    ],
                    guid(SECOND): [
                        ["375000", "-2500000", "3000000"],
                        ["425000", "2500000", "3200000"],
                    ],
                },
            },
        )
        self.members(THIRD, SECOND, PANEL, FIRST)
        self.set(ASSIGN, RelatedObjectsType="PRODUCT")
        self.entry["rafters"].reverse()
        self.spacing(610000)
        self.inventory(FIRST, SECOND)
        self.spacing(400000)
        self.inventory(SPARE, FIRST, THIRD, SECOND)
        self.spacing(990000)

    def test_only_adjacent_centrelines_across_the_framing_count(self):
        self.entry["spacingErrorUm"] = 0
        for x, value in (
            (200, 810000),
            (505, 505000),
            (-1000, 1010000),
            (50, 960000),
            (960, 960000),
        ):
            with self.subTest(x=x):
                self.move(SECOND, x)
                self.spacing(value, 0)
        # Neither offsets along the run nor elevations change the measurement.
        self.move(SECOND, 400, 1200, -9000)
        self.spacing(610000, 0)
        # Unequal sections are measured between centrelines, not faces.
        self.set(10 * THIRD + 3, XDim=100.0)
        self.move(THIRD, 1000)
        self.spacing(600000, 0)

    def test_panel_geometry_is_not_read(self):
        self.set(PANEL, Representation=None, ObjectPlacement=None)
        self.spacing(610000)

    def test_combined_error_and_rounding(self):
        self.move(SECOND, 400.0005)
        self.spacing(609999, 26)
        self.move(SECOND, 400.001)
        self.spacing(609999, 25)
        self.set(10 * THIRD + 3, XDim=50.001)
        self.spacing(609999, 25)
        self.move(THIRD, 1010.0005)
        self.spacing(609999, 26)
        self.entry["spacingErrorUm"] = 10**15
        self.spacing(609999, 10**15 + 1)
        self.entry["spacingErrorUm"] = 0
        self.spacing(609999, 1)

    def test_units_rotations_and_relative_placement(self):
        self.set(5, Prefix=None)
        self.spacing(610000000)
        self.reset()
        for n, y in zip(RAFTERS, (0, -700, 300)):
            self.turn(n)
            self.move(n, 0, y)
        self.spacing(700000)
        self.assertEqual(self.trace["runAxis"], "X")
        self.assertEqual(
            self.trace["boxesUm"][guid(SECOND)],
            [["-2500000", "-725000", "3000000"], ["2500000", "-675000", "3200000"]],
        )
        self.reset()
        self.set(10 * SECOND + 2, PlacementRelTo=self.model[THIRD].ObjectPlacement)
        self.move(SECOND, -200, 0, 0)
        self.spacing(810000)
        # A section laid flat keeps the same run and centreline.
        self.reset()
        self.set(10 * SECOND + 3, XDim=200.0)
        self.set(10 * SECOND + 4, Depth=50.0)
        self.spacing(610000)

    def test_parallel_horizontal_unambiguous_long_axes(self):
        def upright(n):
            self.turn(n, 10, 8)

        def all_upright():
            for n in RAFTERS:
                upright(n)

        def swept(n):
            self.set(10 * n + 3, YDim=200.0)
            self.set(10 * n + 4, Depth=5000.0)

        self.cases(
            {
                "crossed": lambda: self.turn(SECOND),
                "one vertical": lambda: upright(THIRD),
                "all vertical": all_upright,
                "swept vertically": lambda: [swept(n) for n in RAFTERS],
                "square plan": lambda: self.set(10 * FIRST + 3, XDim=5000.0),
                "run equals height": lambda: self.set(10 * FIRST + 4, Depth=5000.0),
                "unresolved long axis": lambda: self.set(
                    10 * FIRST + 3, XDim=4999.999999
                ),
                "cube": lambda: (
                    self.set(10 * FIRST + 3, XDim=200.0, YDim=200.0),
                    self.move(FIRST, -1000),
                ),
            }
        )

    def test_common_overlapping_run(self):
        for y in (4999, -4999, 100):
            with self.subTest(y=y):
                self.move(THIRD, 1010, y)
                self.spacing(610000)
        for y in (5000, -5000, 5001, 90000, 4999.999999):
            with self.subTest(y=y):
                self.move(THIRD, 1010, y)
                self.rejected()
        # Each pair overlaps, but no run is common to all three.
        self.reset()
        self.move(FIRST, 0, -3000)
        self.move(THIRD, 1010, 3000)
        self.rejected()

    def test_duplicated_and_overlapping_rafters(self):
        for x in (400, 449.999, 351, 0, 420):
            with self.subTest(x=x):
                self.move(THIRD, x)
                self.rejected()
        for x, value in ((450, 400000), (350, 350000), (-50, 400000)):
            with self.subTest(x=x):
                self.move(THIRD, x)
                self.spacing(value)
        # Stacked duplicates are still coincident across the framing.
        self.move(THIRD, 400, 0, 9000)
        self.rejected()

    def test_manifest_is_closed_and_typed(self):
        for key in ("group", "rafters", "framingConfirmed", "spacingErrorUm"):
            with self.subTest(missing=key):
                self.entry = deepcopy(ENTRY)
                del self.entry[key]
                self.rejected()
        for key, values in {
            "scopeConfirmed": (1,),
            "inventoryConfirmed": (None, 1, "true"),
            "framingConfirmed": (False, 1, "true"),
            "spacingErrorUm": (True, -1, 25.0, "25", None),
            "group": (guid(PANEL), guid(ASSIGN), None),
            "rafters": (
                None,
                guid(FIRST),
                tuple(ENTRY["rafters"]),
                [],
                [guid(FIRST)],
                [guid(FIRST), guid(SECOND)],
                [guid(FIRST), guid(SECOND), guid(SECOND)],
                [guid(FIRST), guid(SECOND), guid(THIRD), guid(THIRD)],
                [guid(FIRST), guid(SECOND), guid(PANEL)],
                [guid(FIRST), guid(SECOND), guid(SPARE)],
                [guid(FIRST), guid(SECOND), guid(THIRD), guid(SPARE)],
                [guid(FIRST), guid(SECOND), THIRD],
                [[guid(FIRST), guid(SECOND), guid(THIRD)]],
            ),
            "framingUm": (0,),
            "assignment": (guid(ASSIGN),),
            "compliant": (False,),
        }.items():
            for value in values:
                with self.subTest(key=key, value=value):
                    self.entry = dict(ENTRY, **{key: value})
                    self.rejected()
        for entry, trace in ((None, {}), ([], {}), (ENTRY, [])):
            with self.assertRaises(ValueError):
                pv_roof(self.model[PANEL], entry, trace)

    def test_review_context_verdicts_are_left_to_the_caller(self):
        # As in the sibling surveys, a typed but unconfirmed context flag is
        # the caller's fact to judge; only framingConfirmed gates this reading.
        for key in ("scopeConfirmed", "inventoryConfirmed", "recordConfirmed"):
            with self.subTest(key):
                self.entry = dict(ENTRY, **{key: False})
                self.spacing(610000)

    def test_fewer_than_two_rafters(self):
        self.inventory(FIRST)
        self.rejected()
        self.inventory()
        self.rejected()

    def test_identity_and_classification(self):
        self.cases(
            {
                "collector": lambda: self.set(PANEL, PredefinedType="SOLARCOLLECTOR"),
                "purlin": lambda: self.set(SECOND, PredefinedType="PURLIN"),
                "unset": lambda: self.set(SECOND, PredefinedType=None),
                "user rafter": lambda: self.set(
                    SECOND, PredefinedType="USERDEFINED", ObjectType="RAFTER"
                ),
                "second solar panel": lambda: self.inventory(FIRST, SECOND, OTHER),
                "wrong group role": lambda: self.set(GROUP, ObjectType="PvRoof "),
                "group role case": lambda: self.set(GROUP, ObjectType="PVRoof"),
                "no group role": lambda: self.set(GROUP, ObjectType=None),
                "malformed assignment id": lambda: self.set(ASSIGN, GlobalId="bad"),
                "malformed group id": lambda: self.set(GROUP, GlobalId="bad"),
                "malformed panel id": lambda: self.set(PANEL, GlobalId="bad"),
                "malformed rafter id": lambda: self.set(SECOND, GlobalId="bad"),
            }
        )
        with self.subTest("beam"):
            self.reset()
            old = self.model[THIRD]
            new = self.create(
                "IfcBeam",
                900,
                ObjectPlacement=old.ObjectPlacement,
                Representation=old.Representation,
                PredefinedType="USERDEFINED",
                ObjectType="RAFTER",
            )
            self.model[ASSIGN].RelatedObjects = [
                self.model[n] for n in (PANEL, FIRST, SECOND)
            ] + [new]
            self.entry["rafters"] = [guid(FIRST), guid(SECOND), new.GlobalId]
            self.rejected()
        for n in (PANEL, FIRST, SECOND, THIRD, GROUP, ASSIGN, PSET, DEFINITION):
            with self.subTest(duplicate=n):
                self.reset()
                self.set(SPARE, GlobalId=guid(n))
                self.rejected()
        for n in (PANEL, FIRST, THIRD):
            with self.subTest(typed=n):
                self.reset()
                obj = self.model[n]
                self.create(
                    "IfcRelDefinesByType",
                    900,
                    RelatedObjects=[obj],
                    RelatingType=self.create(obj.is_a() + "Type", 901),
                )
                self.rejected()
        with self.subTest("aggregated rafter"):
            self.reset()
            self.create(
                "IfcRelAggregates",
                900,
                RelatingObject=self.model[SPARE],
                RelatedObjects=[self.model[SECOND]],
            )
            self.rejected()

    def test_individual_survey(self):
        def extra_record(n, name):
            record = self.create(
                "IfcPropertySet",
                900,
                Name=name,
                HasProperties=[self.model.createIfcPropertySingleValue("Flag")],
            )
            self.create(
                "IfcRelDefinesByProperties",
                901,
                RelatedObjects=[self.model[n]],
                RelatingPropertyDefinition=record,
            )

        self.cases(
            {
                "missing": lambda: self.model.remove(self.model[DEFINITION]),
                "shared": lambda: self.set(
                    DEFINITION, RelatedObjects=[self.model[PANEL], self.model[OTHER]]
                ),
                "empty": lambda: self.set(PSET, HasProperties=[]),
                "duplicate": lambda: extra_record(PANEL, "OregonPvRoof"),
                "alias": lambda: extra_record(PANEL, " oregonpvroof "),
                "group": lambda: extra_record(GROUP, "OregonPvRoof"),
                "rafter": lambda: extra_record(SECOND, "OregonPvRoof"),
            }
        )

    def test_exclusive_dedicated_assignment(self):
        def assign(n, group):
            self.create(
                "IfcRelAssignsToGroup",
                900,
                RelatedObjects=[self.model[n]],
                RelatingGroup=group,
            )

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

        def system():
            group = self.create("IfcSystem", 900, ObjectType="PvRoof")
            self.entry["group"] = group.GlobalId
            self.set(ASSIGN, RelatingGroup=group)

        self.cases(
            {
                "unassigned": lambda: self.model.remove(self.model[ASSIGN]),
                "missing rafter": lambda: self.members(PANEL, FIRST, SECOND),
                "repeated member": lambda: self.members(
                    PANEL, FIRST, SECOND, THIRD, SECOND
                ),
                "unlisted": lambda: self.members(PANEL, FIRST, SECOND, THIRD, SPARE),
                "substituted": lambda: self.members(PANEL, FIRST, SECOND, SPARE),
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
        for n in (PANEL, FIRST, SECOND, THIRD, GROUP):
            with self.subTest(other_group=n):
                self.reset()
                assign(n, self.create("IfcGroup", 901))
                self.rejected()

    def test_reject_invalid_boxes_wherever_they_sit(self):
        self.cases(
            {
                "missing body": lambda: self.set(SECOND, Representation=None),
                "missing placement": lambda: self.set(THIRD, ObjectPlacement=None),
                "non-body": lambda: self.set(
                    10 * FIRST + 5, RepresentationIdentifier="Axis"
                ),
                "non-positive": lambda: self.set(10 * SECOND + 3, XDim=0.0),
                "negative": lambda: self.set(10 * SECOND + 3, YDim=-5000.0),
                "unresolved faces": lambda: self.set(10 * FIRST + 4, Depth=1e-06),
                "circular": lambda: self.set(
                    10 * SECOND + 2, PlacementRelTo=self.model[SECOND].ObjectPlacement
                ),
                "skew": lambda: self.set(
                    10 * THIRD + 1,
                    Axis=self.model[7],
                    RefDirection=self.model.createIfcDirection((0.6, 0.8, 0.0)),
                ),
                "axis without reference": lambda: self.set(
                    10 * THIRD + 1, Axis=self.model[7]
                ),
                "sloped sweep": lambda: self.set(
                    10 * THIRD + 4,
                    ExtrudedDirection=self.model.createIfcDirection((0.0, 0.6, 0.8)),
                ),
                "unsupported units": lambda: self.set(5, Prefix="CENTI"),
                "no precision": lambda: self.set(2, Precision=None),
                "two solids": lambda: self.set(
                    10 * FIRST + 5, Items=[self.model[314], self.model[324]]
                ),
            }
        )
        # An interior rafter that cannot change the maximum is still required.
        self.move(SECOND, 500)
        self.set(SECOND, Representation=None)
        self.rejected()


if __name__ == "__main__":
    unittest.main()
