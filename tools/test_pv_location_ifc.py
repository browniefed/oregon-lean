"""Direct tests for reviewed IFC4 rooftop photovoltaic equipment clearances."""

import importlib.util
import unittest
from copy import deepcopy

if __package__:
    from .pv_location_ifc import pv_location
else:
    from pv_location_ifc import pv_location


def guid(number):
    return f"{number:022d}"


PANEL, ENVELOPE, NEAR, FAR, SPARE = 30, 31, 32, 33, 34
PSET, DEFINITION, PROPERTY = 40, 41, 42
GROUP, ASSIGN = 50, 51
ENTRY = {
    "edition": "2023 ORSC",
    "recordRef": "PRIVATE-PV-1",
    "source": "PRIVATE-PROJECT",
    "scopeConfirmed": True,
    "exceptionsCleared": True,
    "recordConfirmed": True,
    "inventoryConfirmed": True,
    "group": guid(GROUP),
    "envelope": guid(ENVELOPE),
    "equipment": [guid(FAR), guid(NEAR)],
    "equipmentConfirmed": True,
    "clearanceErrorUm": 25,
}


def box(number, kind, role, predefined, at, size):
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
#{number}={kind}('{guid(number)}',$,'Survey',$,{role},#{place},#{shape},$,{predefined});"""


STEP = f"""ISO-10303-21;
HEADER;
FILE_DESCRIPTION(('ViewDefinition [DesignTransferView]'),'2;1');
FILE_NAME('pv-location.ifc','2026-12-29T00:00:00',('Oregon Lean'),('Oregon Lean'),'Oregon Lean','Oregon Lean','');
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
{box(PANEL, "IFCSOLARDEVICE", "$", ".SOLARPANEL.", (0, 0, 3200), (1800, 900, 50))}
{box(ENVELOPE, "IFCBUILDINGELEMENTPROXY", "'PvEnvelope'", ".USERDEFINED.", (0, 0, 3000), (2000, 1200, 100))}
{box(NEAR, "IFCUNITARYEQUIPMENT", "$", ".ROOFTOPUNIT.", (1500, 1100, 4000), (400, 200, 300))}
{box(FAR, "IFCUNITARYEQUIPMENT", "$", "$", (-2100, 0, 3000), (600, 300, 500))}
#{SPARE}=IFCSOLARDEVICE('{guid(SPARE)}',$,'Other panel',$,$,#9,$,$,.SOLARPANEL.);
#22=IFCRELCONTAINEDINSPATIALSTRUCTURE('{guid(22)}',$,$,$,(#{PANEL},#{ENVELOPE},#{NEAR},#{FAR},#{SPARE}),#20);
#{PROPERTY}=IFCPROPERTYSINGLEVALUE('RecordRef',$,IFCIDENTIFIER('PRIVATE-PV-1'),$);
#{PSET}=IFCPROPERTYSET('{guid(PSET)}',$,'OregonPvLocation',$,(#{PROPERTY}));
#{DEFINITION}=IFCRELDEFINESBYPROPERTIES('{guid(DEFINITION)}',$,$,$,(#{PANEL}),#{PSET});
#{GROUP}=IFCGROUP('{guid(GROUP)}',$,'PV location',$,'PvLocation');
#{ASSIGN}=IFCRELASSIGNSTOGROUP('{guid(ASSIGN)}',$,$,$,(#{PANEL},#{ENVELOPE},#{NEAR},#{FAR}),$,#{GROUP});
ENDSEC;
END-ISO-10303-21;
"""


@unittest.skipUnless(
    importlib.util.find_spec("ifcopenshell"), "optional IFC dependency"
)
class PvLocation(unittest.TestCase):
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
        return pv_location(self.model[PANEL], self.entry, self.trace)

    def clearance(self, value, error=25):
        result = self.measure()
        self.assertEqual(
            result,
            {"hasEquipment": True, "clearanceUm": {"value": value, "error": error}},
        )
        self.assertIs(result["hasEquipment"], True)
        for n in result["clearanceUm"].values():
            self.assertIs(type(n), int)
            self.assertGreaterEqual(n, 0)

    def rejected(self):
        before = deepcopy(self.trace)
        with self.assertRaises(ValueError) as caught:
            self.measure()
        self.assertEqual(self.trace, before)
        for text in (ENTRY["recordRef"], ENTRY["source"], guid(PANEL), guid(NEAR)):
            self.assertNotIn(text, str(caught.exception))

    def cases(self, mutations):
        for label, mutate in mutations.items():
            with self.subTest(label):
                self.reset()
                mutate()
                self.rejected()

    def members(self, *numbers):
        self.model[ASSIGN].RelatedObjects = [self.model[n] for n in numbers]

    def inventory(self, *units):
        self.members(PANEL, ENVELOPE, *units)
        self.entry["equipment"] = [guid(n) for n in units]

    def move(self, number, x, y, z=0):
        self.model[10 * number].Coordinates = (float(x), float(y), float(z))

    def set(self, number, **attributes):
        for name, value in attributes.items():
            setattr(self.model[number], name, value)

    def create(self, kind, number, **attributes):
        return self.model.create_entity(kind, GlobalId=guid(number), **attributes)

    def test_schema_minimum_diagonal_and_trace(self):
        import ifcopenshell.validate

        logger = ifcopenshell.validate.json_logger()
        ifcopenshell.validate.validate(self.model, logger)
        self.assertEqual(logger.statements, [])
        # The envelope adds attachments beyond the panel. Its corner is 300
        # by 400 mm away in plan, despite a larger vertical separation.
        self.clearance(500000)
        self.assertEqual(
            self.trace,
            {
                "existing": True,
                "assignment": guid(ASSIGN),
                "group": guid(GROUP),
                "envelope": guid(ENVELOPE),
                "equipment": [guid(FAR), guid(NEAR)],
                "boxesUm": {
                    guid(PANEL): [
                        ["-900000", "-450000", "3200000"],
                        ["900000", "450000", "3250000"],
                    ],
                    guid(ENVELOPE): [
                        ["-1000000", "-600000", "3000000"],
                        ["1000000", "600000", "3100000"],
                    ],
                    guid(NEAR): [
                        ["1300000", "1000000", "4000000"],
                        ["1700000", "1200000", "4300000"],
                    ],
                    guid(FAR): [
                        ["-2400000", "-150000", "3000000"],
                        ["-1800000", "150000", "3500000"],
                    ],
                },
            },
        )
        self.members(FAR, NEAR, ENVELOPE, PANEL)
        self.set(ASSIGN, RelatedObjectsType="PRODUCT")
        self.entry["equipment"].reverse()
        self.clearance(500000)
        self.inventory(FAR)
        self.clearance(800000)

    def test_explicit_empty_inventory_still_requires_valid_panel_and_envelope(self):
        self.inventory()
        result = self.measure()
        self.assertEqual(result, {"hasEquipment": False})
        self.assertIs(result["hasEquipment"], False)
        self.assertEqual(self.trace["equipment"], [])
        self.assertEqual(set(self.trace["boxesUm"]), {guid(PANEL), guid(ENVELOPE)})
        self.move(PANEL, 101, 0)
        self.rejected()
        self.move(PANEL, 0, 0)
        self.set(ENVELOPE, Representation=None)
        self.rejected()

    def test_plan_edge_contact_overlap_and_separation(self):
        self.inventory(NEAR)
        self.entry["clearanceErrorUm"] = 0
        for x, y, value in (
            (0, 0, 0),
            (1200, 0, 0),
            (-1200, -700, 0),
            (-1201, 0, 1000),
            (0, 1000, 300000),
            (0, -711, 11000),
            (-1500, -1100, 500000),
            (10000, 0, 8800000),
        ):
            with self.subTest(x=x, y=y):
                self.move(NEAR, x, y, -10000)
                self.clearance(value, 0)

    def test_combined_error_and_rounding_after_minimum(self):
        self.move(NEAR, 1201, 701)
        self.clearance(1414, 26)
        self.move(NEAR, 1200.0005, 0)
        self.clearance(0, 26)
        self.move(NEAR, 1201.4149, 0)
        self.move(FAR, -1301.414, 0)
        self.clearance(1414, 25)
        self.entry["clearanceErrorUm"] = 10**15
        self.clearance(1414, 10**15)

    def test_units_rotations_and_relative_placement(self):
        self.set(5, Prefix=None)
        self.clearance(500000000)
        self.reset()
        self.inventory(NEAR)
        self.set(10 * NEAR + 1, Axis=self.model[7], RefDirection=self.model[8])
        self.set(10 * NEAR + 2, PlacementRelTo=self.model[PANEL].ObjectPlacement)
        self.move(PANEL, 100, -150, 3000)
        self.move(NEAR, 1300, 950)
        # Rotated half-extents 100, 200 at world (1400, 800).
        self.clearance(300000)

    def test_containment_on_all_sides_including_coincident_edges(self):
        for x, y in ((100, 150), (-100, -150)):
            self.move(PANEL, x, y)
            self.clearance(500000)
        for x, y in ((100.001, 0), (-101, 0), (0, 151), (0, -151)):
            with self.subTest(x=x, y=y):
                self.move(PANEL, x, y)
                self.rejected()

    def test_manifest_is_closed_and_typed(self):
        for key in (
            "group",
            "envelope",
            "equipment",
            "equipmentConfirmed",
            "clearanceErrorUm",
        ):
            with self.subTest(missing=key):
                self.entry = deepcopy(ENTRY)
                del self.entry[key]
                self.rejected()
        for key, values in {
            "scopeConfirmed": (1,),
            "equipmentConfirmed": (False, 1, "true"),
            "clearanceErrorUm": (True, -1, 25.0, "25", None),
            "group": (guid(PANEL), None),
            "envelope": (guid(NEAR), ENVELOPE),
            "equipment": (
                None,
                guid(NEAR),
                tuple(ENTRY["equipment"]),
                [],
                [guid(NEAR)],
                [guid(FAR), guid(FAR)],
                [guid(NEAR), guid(PANEL)],
                [guid(NEAR), guid(SPARE)],
                [guid(NEAR), FAR],
                [[guid(NEAR)]],
            ),
            "clearanceUm": (0,),
            "hasEquipment": (True,),
            "compliant": (False,),
        }.items():
            for value in values:
                with self.subTest(key=key, value=value):
                    self.entry = dict(ENTRY, **{key: value})
                    self.rejected()
        for entry, trace in ((None, {}), ([], {}), (ENTRY, [])):
            with self.assertRaises(ValueError):
                pv_location(self.model[PANEL], entry, trace)

    def test_identity_and_classification(self):
        self.cases(
            {
                "collector": lambda: self.set(PANEL, PredefinedType="SOLARCOLLECTOR"),
                "envelope role": lambda: self.set(ENVELOPE, ObjectType="PVEnvelope"),
                "envelope type": lambda: self.set(
                    ENVELOPE, PredefinedType="NOTDEFINED"
                ),
                "second solar panel": lambda: self.inventory(NEAR, SPARE),
                "wrong group role": lambda: self.set(GROUP, ObjectType="PvLocation "),
                "malformed assignment id": lambda: self.set(ASSIGN, GlobalId="bad"),
                "malformed panel id": lambda: self.set(PANEL, GlobalId="bad"),
            }
        )
        for n in (PANEL, ENVELOPE, NEAR, FAR, GROUP, ASSIGN, PSET, DEFINITION):
            with self.subTest(duplicate=n):
                self.reset()
                self.set(SPARE, GlobalId=guid(n))
                self.rejected()
        for n in (PANEL, ENVELOPE, NEAR, FAR):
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
                    DEFINITION, RelatedObjects=[self.model[PANEL], self.model[SPARE]]
                ),
                "empty": lambda: self.set(PSET, HasProperties=[]),
                "duplicate": lambda: extra_record(PANEL, "OregonPvLocation"),
                "alias": lambda: extra_record(PANEL, " oregonpvlocation "),
                "group": lambda: extra_record(GROUP, "OregonPvLocation"),
                "equipment": lambda: extra_record(FAR, "OregonPvLocation"),
                "envelope": lambda: extra_record(ENVELOPE, "OregonPvLocation"),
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
            group = self.create("IfcSystem", 900, ObjectType="PvLocation")
            self.entry["group"] = group.GlobalId
            self.set(ASSIGN, RelatingGroup=group)

        self.cases(
            {
                "unassigned": lambda: self.model.remove(self.model[ASSIGN]),
                "missing envelope": lambda: self.members(PANEL, NEAR, FAR),
                "repeated member": lambda: self.members(
                    PANEL, ENVELOPE, FAR, NEAR, FAR
                ),
                "unlisted": lambda: self.members(PANEL, ENVELOPE, NEAR, FAR, SPARE),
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
        for n in (PANEL, ENVELOPE, NEAR, FAR, GROUP):
            with self.subTest(other_group=n):
                self.reset()
                assign(n, self.create("IfcGroup", 901))
                self.rejected()

    def test_reject_invalid_boxes_even_when_farther_or_overlapping(self):
        self.cases(
            {
                "missing body": lambda: self.set(PANEL, Representation=None),
                "missing placement": lambda: self.set(ENVELOPE, ObjectPlacement=None),
                "non-body": lambda: self.set(
                    10 * FAR + 5, RepresentationIdentifier="Axis"
                ),
                "non-positive": lambda: self.set(10 * NEAR + 3, XDim=0.0),
                "unresolved faces": lambda: self.set(10 * FAR + 4, Depth=1e-06),
                "circular": lambda: self.set(
                    10 * NEAR + 2, PlacementRelTo=self.model[NEAR].ObjectPlacement
                ),
                "skew": lambda: self.set(
                    10 * ENVELOPE + 1,
                    Axis=self.model[7],
                    RefDirection=self.model.createIfcDirection((0.6, 0.8, 0.0)),
                ),
                "unsupported units": lambda: self.set(5, Prefix="CENTI"),
                "no precision": lambda: self.set(2, Precision=None),
                "two solids": lambda: self.set(
                    10 * ENVELOPE + 5, Items=[self.model[314], self.model[304]]
                ),
            }
        )
        self.move(FAR, 0, 0)
        self.set(NEAR, Representation=None)
        self.rejected()


if __name__ == "__main__":
    unittest.main()
