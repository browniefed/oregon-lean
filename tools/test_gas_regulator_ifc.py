"""Direct tests for reviewed IFC4 gas regulator discharge clearances."""

import importlib.util
import unittest
from copy import deepcopy

if __package__:
    from .gas_regulator_ifc import gas_regulator
else:
    from gas_regulator_ifc import gas_regulator


def guid(number):
    return f"{number:022d}"


VALVE, DISCHARGE, WINDOW, DOOR, NEAR, FAR, SPARE = range(30, 37)
PSET, DEFINITION, PROPERTY = 40, 41, 42
GROUP, ASSIGN = 50, 51
MEMBERS = (VALVE, DISCHARGE, WINDOW, DOOR, NEAR, FAR)
ENTRY = {
    "edition": "2023 ORSC",
    "recordRef": "PRIVATE-REG-1",
    "source": "PRIVATE-PROJECT",
    "scopeConfirmed": True,
    "exceptionsCleared": True,
    "recordConfirmed": True,
    "inventoryConfirmed": True,
    "group": guid(GROUP),
    "discharge": guid(DISCHARGE),
    "openings": [guid(DOOR), guid(WINDOW)],
    "hazards": [guid(FAR), guid(NEAR)],
    "surveyConfirmed": True,
    "distanceErrorUm": 25,
}


def box(number, kind, tail, at, size):
    """Centred rectangular profile extruded upward from the local origin."""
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
#{number}={kind}('{guid(number)}',$,'Survey',$,$,#{place},#{shape},$,{tail});"""


STEP = f"""ISO-10303-21;
HEADER;
FILE_DESCRIPTION(('ViewDefinition [DesignTransferView]'),'2;1');
FILE_NAME('gas-regulator.ifc','2026-12-29T00:00:00',('Oregon Lean'),('Oregon Lean'),'Oregon Lean','Oregon Lean','');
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
{box(VALVE, "IFCVALVE", ".PRESSUREREDUCING.", (-1800, 500, 2200), (300, 300, 200))}
{box(DISCHARGE, "IFCPIPESEGMENT", ".RIGIDSEGMENT.", (0, 0, 3000), (200, 100, 100))}
{box(WINDOW, "IFCWINDOW", "1000.,1200.,.WINDOW.,.SINGLE_PANEL.,$", (1000, 500, 1000), (1200, 100, 1000))}
{box(DOOR, "IFCDOOR", "2000.,1000.,.DOOR.,.SINGLE_SWING_LEFT.,$", (-1400, 0, 0), (1000, 200, 2000))}
{box(NEAR, "IFCAIRTERMINAL", ".GRILLE.", (500, 500, 4300), (200, 100, 100))}
{box(FAR, "IFCAIRTERMINAL", ".GRILLE.", (0, 0, 1500), (200, 100, 100))}
#{SPARE}=IFCVALVE('{guid(SPARE)}',$,'Other valve',$,$,#9,$,$,.PRESSUREREDUCING.);
#22=IFCRELCONTAINEDINSPATIALSTRUCTURE('{guid(22)}',$,$,$,(#{VALVE},#{DISCHARGE},#{WINDOW},#{DOOR},#{NEAR},#{FAR},#{SPARE}),#20);
#{PROPERTY}=IFCPROPERTYSINGLEVALUE('RecordRef',$,IFCIDENTIFIER('PRIVATE-REG-1'),$);
#{PSET}=IFCPROPERTYSET('{guid(PSET)}',$,'OregonGasRegulator',$,(#{PROPERTY}));
#{DEFINITION}=IFCRELDEFINESBYPROPERTIES('{guid(DEFINITION)}',$,$,$,(#{VALVE}),#{PSET});
#{GROUP}=IFCGROUP('{guid(GROUP)}',$,'Discharge survey',$,'GasRegulator');
#{ASSIGN}=IFCRELASSIGNSTOGROUP('{guid(ASSIGN)}',$,$,$,(#{VALVE},#{DISCHARGE},#{WINDOW},#{DOOR},#{NEAR},#{FAR}),$,#{GROUP});
ENDSEC;
END-ISO-10303-21;
"""


@unittest.skipUnless(
    importlib.util.find_spec("ifcopenshell"), "optional IFC dependency"
)
class GasRegulator(unittest.TestCase):
    def setUp(self):
        self.reset()

    def reset(self):
        import ifcopenshell

        ifcopenshell.get_log()
        self.model = ifcopenshell.file.from_string(STEP)
        self.assertFalse(ifcopenshell.get_log())
        self.entry = deepcopy(ENTRY)
        self.trace = {"existing": True}

    def measure(self):
        return gas_regulator(self.model[VALVE], self.entry, self.trace)

    def readings(self, below, hazard, below_error=26, hazard_error=26):
        expected = {"hasBelow": below is not None, "hasHazard": hazard is not None}
        if below is not None:
            expected["belowUm"] = {"value": below, "error": below_error}
        if hazard is not None:
            expected["hazardUm"] = {"value": hazard, "error": hazard_error}
        result = self.measure()
        self.assertEqual(result, expected)
        self.assertIs(result["hasBelow"], below is not None)
        self.assertIs(result["hasHazard"], hazard is not None)
        for key in ("belowUm", "hazardUm"):
            for n in result.get(key, {}).values():
                self.assertIs(type(n), int)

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

    def members(self, *numbers):
        self.model[ASSIGN].RelatedObjects = [self.model[n] for n in numbers]

    def inventory(self, openings, hazards):
        self.members(VALVE, DISCHARGE, *openings, *hazards)
        self.entry["openings"] = list(map(guid, openings))
        self.entry["hazards"] = list(map(guid, hazards))

    def move(self, number, x, y, z):
        self.model[10 * number].Coordinates = (float(x), float(y), float(z))

    def set(self, number, **attributes):
        for name, value in attributes.items():
            setattr(self.model[number], name, value)

    def create(self, kind, number, **attributes):
        return self.model.create_entity(kind, GlobalId=guid(number), **attributes)

    def test_schema_independent_minima_and_trace(self):
        import ifcopenshell.validate

        logger = ifcopenshell.validate.json_logger()
        ifcopenshell.validate.validate(self.model, logger)
        self.assertEqual(logger.statements, [])
        # Window gaps are 300 and 400 mm in plan. The nearer terminal adds
        # 1200 mm vertically. The other terminal overlaps in plan but is lower.
        self.readings(500000, 1300000)
        self.assertIs(self.trace["existing"], True)
        self.assertEqual(self.trace["assignment"], guid(ASSIGN))
        self.assertEqual(self.trace["nearestOpening"], guid(WINDOW))
        self.assertEqual(self.trace["nearestHazard"], guid(NEAR))
        for key in ("group", "discharge", "openings", "hazards"):
            self.assertEqual(self.trace[key], ENTRY[key])
        self.assertEqual(set(self.trace["boxesUm"]), set(map(guid, MEMBERS[1:])))
        self.assertEqual(
            self.trace["boxesUm"][guid(DISCHARGE)],
            [["-100000", "-50000", "3000000"], ["100000", "50000", "3100000"]],
        )
        self.members(*reversed(MEMBERS))
        self.set(ASSIGN, RelatedObjectsType="PRODUCT")
        self.entry["openings"].reverse()
        self.entry["hazards"].reverse()
        self.readings(500000, 1300000)
        self.inventory([DOOR], [FAR])
        self.readings(800000, 1400000)
        self.assertEqual(self.trace["nearestOpening"], guid(DOOR))
        self.assertEqual(self.trace["nearestHazard"], guid(FAR))

    def test_empty_survey_still_requires_discharge_geometry(self):
        self.inventory([], [])
        self.readings(None, None)
        self.assertEqual(set(self.trace["boxesUm"]), {guid(DISCHARGE)})
        self.assertNotIn("nearestOpening", self.trace)
        self.assertNotIn("nearestHazard", self.trace)
        self.set(DISCHARGE, Representation=None)
        self.rejected()

    def test_empty_category_is_distinct_from_contact(self):
        self.inventory([WINDOW], [])
        self.readings(500000, None)
        self.inventory([], [NEAR])
        self.readings(None, 1300000)
        self.inventory([DOOR], [FAR])
        self.move(DOOR, -600, 0, 0)
        self.move(FAR, 0, 0, 3100)
        self.readings(0, 0)
        self.move(DOOR, 0, 0, 0)
        self.move(FAR, 0, 0, 3000)
        self.readings(0, 0)

    def test_below_requires_strict_vertical_separation_with_error(self):
        # The farther door must also be wholly below. A usable window and
        # hazard cannot establish a complete survey if the door is uncertain.
        for z in (999.975, 999.99, 1000, 1001, 1050, 3200):
            with self.subTest(door_base=z):
                self.move(DOOR, -1400, 0, z)
                self.rejected()
        self.move(DOOR, -1400, 0, 999.9)
        self.readings(500000, 1300000)
        self.entry["distanceErrorUm"] = 0
        self.move(WINDOW, 1000, 500, 2000)
        self.rejected()
        # The gap is smaller than the combined model precision alone.
        self.move(WINDOW, 1000, 500, 1999.999997)
        self.rejected()
        self.move(WINDOW, 1000, 500, 1999)
        self.readings(500000, 1300000, 1, 1)

    def test_rounding_is_per_minimum_and_preserves_combined_error(self):
        self.move(WINDOW, 701, 101, 1000)
        self.readings(1414, 1300000)
        self.move(NEAR, 201, 101, 3101)
        self.readings(1414, 1732)
        # Each box adds just over 0.002 µm of uncertainty. A fractional
        # remainder of 0.999 µm now needs another whole µm of error.
        self.move(WINDOW, 701.414999, 0, 1000)
        self.readings(1414, 1732, 27, 26)
        self.move(NEAR, 0, 0, 3101.732999)
        self.readings(1414, 1732, 27, 27)
        # A farther fractional distance with the same integer part must
        # not widen the interval for an exact nearer distance.
        self.move(DOOR, -601.414, 0, 0)
        self.move(FAR, 0, 0, 2898.268)
        for openings, hazards in (
            ([DOOR, WINDOW], [FAR, NEAR]),
            ([WINDOW, DOOR], [NEAR, FAR]),
        ):
            self.inventory(openings, hazards)
            self.readings(1414, 1732)
            self.assertEqual(self.trace["nearestOpening"], guid(DOOR))
            self.assertEqual(self.trace["nearestHazard"], guid(FAR))
        self.move(WINDOW, 700.0005, 0, 1000)
        self.readings(0, 1732)

    def test_units_rotation_and_relative_placement(self):
        self.set(5, Prefix=None)
        self.readings(500000000, 1300000000, 30, 30)
        self.reset()
        self.set(10 * NEAR + 1, Axis=self.model[7], RefDirection=self.model[8])
        self.set(10 * NEAR + 2, PlacementRelTo=self.model[DISCHARGE].ObjectPlacement)
        # The terminal's rotated half-extents are 50 and 100 mm.
        self.move(NEAR, -450, -550, 1300)
        self.readings(500000, 1300000)

    def test_closed_typed_manifest_and_complete_inventory(self):
        for key in (
            "group",
            "discharge",
            "openings",
            "hazards",
            "surveyConfirmed",
            "distanceErrorUm",
        ):
            with self.subTest(missing=key):
                self.entry = deepcopy(ENTRY)
                del self.entry[key]
                self.rejected()
        for key, values in {
            "scopeConfirmed": (1,),
            "surveyConfirmed": (False, 1, "true"),
            "distanceErrorUm": (True, -1, 25.0, "25", None),
            "group": (guid(VALVE), None),
            "discharge": (guid(NEAR), guid(VALVE), DISCHARGE),
            "openings": (
                None,
                guid(DOOR),
                tuple(ENTRY["openings"]),
                [],
                [guid(DOOR)],
                [guid(DOOR), guid(DOOR)],
                [guid(DOOR), guid(NEAR)],
                [guid(DOOR), WINDOW],
                [[guid(WINDOW)]],
            ),
            "hazards": (
                None,
                guid(NEAR),
                tuple(ENTRY["hazards"]),
                [],
                [guid(FAR)],
                [guid(NEAR), guid(NEAR)],
                [guid(NEAR), guid(DISCHARGE)],
                [guid(NEAR), guid(SPARE)],
                [guid(NEAR), FAR],
                [[guid(NEAR)]],
            ),
            "hasBelow": (True,),
            "hasHazard": (True,),
            "belowUm": (0,),
            "hazardUm": (0,),
            "compliant": (False,),
        }.items():
            for value in values:
                with self.subTest(key=key, value=value):
                    self.entry = dict(ENTRY, **{key: value})
                    self.rejected()
        for entry, trace in ((None, {}), ([], {}), (ENTRY, [])):
            self.assertEqual(gas_regulator(self.model[VALVE], entry, trace), {})

    def test_conflicting_roles_types_and_identifiers(self):
        self.cases(
            {
                "relief valve": lambda: self.set(
                    VALVE, PredefinedType="PRESSURERELIEF"
                ),
                "flexible pipe": lambda: self.set(
                    DISCHARGE, PredefinedType="FLEXIBLESEGMENT"
                ),
                "diffuser": lambda: self.set(FAR, PredefinedType="DIFFUSER"),
                "swapped receptors": lambda: self.inventory(
                    [NEAR, DOOR], [WINDOW, FAR]
                ),
                "wrong discharge": lambda: self.entry.update(
                    discharge=guid(NEAR), hazards=[guid(DISCHARGE), guid(FAR)]
                ),
                "second valve": lambda: self.inventory([WINDOW], [SPARE]),
                "wrong group role": lambda: self.set(GROUP, ObjectType="GasRegulator "),
                "malformed assignment": lambda: self.set(ASSIGN, GlobalId="bad"),
                "malformed subject": lambda: self.set(VALVE, GlobalId="bad"),
            }
        )
        for n in (*MEMBERS, GROUP, ASSIGN, PSET, DEFINITION):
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
                    RelatingType=self.create(obj.is_a() + "Type", 901),
                )
                self.rejected()

    def test_individual_survey(self):
        def extra_record(n, name="OregonGasRegulator"):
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
                    DEFINITION, RelatedObjects=[self.model[VALVE], self.model[SPARE]]
                ),
                "empty": lambda: self.set(PSET, HasProperties=[]),
                "duplicate": lambda: extra_record(VALVE),
                "alias": lambda: extra_record(VALVE, " oregongasregulator "),
                "group": lambda: extra_record(GROUP),
                "discharge": lambda: extra_record(DISCHARGE),
                "opening": lambda: extra_record(DOOR),
                "hazard": lambda: extra_record(FAR),
            }
        )

    def test_single_exclusive_group_assignment(self):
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
            group = self.create("IfcSystem", 900, ObjectType="GasRegulator")
            self.entry["group"] = group.GlobalId
            self.set(ASSIGN, RelatingGroup=group)

        self.cases(
            {
                "unassigned": lambda: self.model.remove(self.model[ASSIGN]),
                "missing discharge": lambda: self.members(
                    VALVE, WINDOW, DOOR, NEAR, FAR
                ),
                "missing opening": lambda: self.members(
                    VALVE, DISCHARGE, DOOR, NEAR, FAR
                ),
                "missing hazard": lambda: self.members(*MEMBERS[:-1]),
                "repeated member": lambda: self.members(*MEMBERS, NEAR),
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

    def test_invalid_geometry_even_for_farther_receptors(self):
        self.cases(
            {
                "missing body": lambda: self.set(DISCHARGE, Representation=None),
                "missing placement": lambda: self.set(DISCHARGE, ObjectPlacement=None),
                "non-body": lambda: self.set(
                    10 * FAR + 5, RepresentationIdentifier="Axis"
                ),
                "door height conflict": lambda: self.set(DOOR, OverallHeight=1900.0),
                "window width conflict": lambda: self.set(WINDOW, OverallWidth=1199.0),
                "non-positive": lambda: self.set(10 * NEAR + 3, XDim=0.0),
                "unresolved faces": lambda: self.set(10 * FAR + 4, Depth=1e-06),
                "circular": lambda: self.set(
                    10 * NEAR + 2, PlacementRelTo=self.model[NEAR].ObjectPlacement
                ),
                "skew": lambda: self.set(
                    10 * DISCHARGE + 1,
                    Axis=self.model[7],
                    RefDirection=self.model.createIfcDirection((0.6, 0.8, 0.0)),
                ),
                "unsupported units": lambda: self.set(5, Prefix="CENTI"),
                "no precision": lambda: self.set(2, Precision=None),
                "two solids": lambda: self.set(
                    10 * DISCHARGE + 5, Items=[self.model[314], self.model[304]]
                ),
            }
        )
        self.move(NEAR, 0, 0, 3000)
        self.set(FAR, Representation=None)
        self.rejected()


if __name__ == "__main__":
    unittest.main()
