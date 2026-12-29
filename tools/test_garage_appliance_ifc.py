"""Direct tests for reviewed IFC4 garage appliance and ignition heights."""

import importlib.util
import unittest
from copy import deepcopy

if __package__:
    from .garage_appliance_ifc import garage_appliance
    from .test_gas_regulator_ifc import box, guid
else:
    from garage_appliance_ifc import garage_appliance
    from test_gas_regulator_ifc import box, guid


APPLIANCE, FLOOR, IGNITION, SPARE = range(30, 34)
MEMBERS = (APPLIANCE, FLOOR, IGNITION)
PSET, DEFINITION, PROPERTY = 40, 41, 42
GROUP, ASSIGN = 50, 51
ENTRY = {
    "edition": "2023 ORSC",
    "recordRef": "PRIVATE-GARAGE-1",
    "source": "PRIVATE-PROJECT",
    "scopeConfirmed": True,
    "exceptionsCleared": True,
    "recordConfirmed": True,
    "inventoryConfirmed": True,
    "group": guid(GROUP),
    "floor": guid(FLOOR),
    "ignition": guid(IGNITION),
    "surveyConfirmed": True,
    "positionErrorUm": 25,
}


def user_box(number, kind, role, at, size):
    return box(number, kind, ".USERDEFINED.", at, size).replace(
        "'Survey',$,$,", f"'Survey',$,'{role}',"
    )


FURNACE = user_box(
    APPLIANCE, "IFCUNITARYEQUIPMENT", "GasFurnace", (0, 0, 1500), (800, 600, 1000)
)
BOILER = box(APPLIANCE, "IFCBOILER", ".WATER.", (0, 0, 1500), (800, 600, 1000))
STEP = f"""ISO-10303-21;
HEADER;
FILE_DESCRIPTION(('ViewDefinition [DesignTransferView]'),'2;1');
FILE_NAME('garage-appliance.ifc','2026-12-29T00:00:00',('Oregon Lean'),('Oregon Lean'),'Oregon Lean','Oregon Lean','');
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
#20=IFCBUILDING('{guid(20)}',$,'Garage',$,$,#9,$,$,.ELEMENT.,$,$,$);
#21=IFCRELAGGREGATES('{guid(21)}',$,$,$,#1,(#20));
{FURNACE}
{box(FLOOR, "IFCSLAB", ".FLOOR.", (0, 0, 1000), (2000, 1600, 200))}
{user_box(IGNITION, "IFCBUILDINGELEMENTPROXY", "IgnitionSource", (100, 50, 1675), (100, 80, 50))}
#{SPARE}=IFCBOILER('{guid(SPARE)}',$,'Other appliance',$,$,#9,$,$,.WATER.);
#22=IFCRELCONTAINEDINSPATIALSTRUCTURE('{guid(22)}',$,$,$,(#{APPLIANCE},#{FLOOR},#{IGNITION},#{SPARE}),#20);
#{PROPERTY}=IFCPROPERTYSINGLEVALUE('RecordRef',$,IFCIDENTIFIER('PRIVATE-GARAGE-1'),$);
#{PSET}=IFCPROPERTYSET('{guid(PSET)}',$,'OregonGarageAppliance',$,(#{PROPERTY}));
#{DEFINITION}=IFCRELDEFINESBYPROPERTIES('{guid(DEFINITION)}',$,$,$,(#{APPLIANCE}),#{PSET});
#{GROUP}=IFCGROUP('{guid(GROUP)}',$,'Garage survey',$,'GarageAppliance');
#{ASSIGN}=IFCRELASSIGNSTOGROUP('{guid(ASSIGN)}',$,$,$,(#{APPLIANCE},#{FLOOR},#{IGNITION}),$,#{GROUP});
ENDSEC;
END-ISO-10303-21;
"""


@unittest.skipUnless(
    importlib.util.find_spec("ifcopenshell"), "optional IFC dependency"
)
class GarageAppliance(unittest.TestCase):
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
        return garage_appliance(self.model[APPLIANCE], self.entry, self.trace)

    def reading(self, appliance=300000, ignition=475000, own_error=26, source_error=26):
        result = self.measure()
        self.assertEqual(
            result,
            {
                "applianceUm": {"value": appliance, "error": own_error},
                "ignitionUm": {"value": ignition, "error": source_error},
            },
        )
        for point in result.values():
            for number in point.values():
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

    def move(self, number, x, y, z):
        self.set(10 * number, Coordinates=(float(x), float(y), float(z)))

    def members(self, *numbers):
        self.set(ASSIGN, RelatedObjects=[self.model[n] for n in numbers])

    def test_schema_floor_top_to_lower_faces_and_trace(self):
        import ifcopenshell.validate

        logger = ifcopenshell.validate.json_logger()
        ifcopenshell.validate.validate(self.model, logger)
        self.assertEqual(logger.statements, [])
        self.reading()
        for key in ("group", "floor", "ignition"):
            self.assertEqual(self.trace[key], ENTRY[key])
        self.assertEqual(self.trace["assignment"], guid(ASSIGN))
        self.assertEqual(set(self.trace["boxesUm"]), set(map(guid, MEMBERS)))
        self.assertEqual(
            self.trace["boxesUm"][guid(IGNITION)],
            [["50000", "10000", "1675000"], ["150000", "90000", "1725000"]],
        )
        self.members(*reversed(MEMBERS))
        self.set(ASSIGN, RelatedObjectsType="PRODUCT")
        self.set(10 * FLOOR + 4, Depth=250.0)
        self.reading(250000, 425000)
        self.move(APPLIANCE, 0, 0, 1400)
        self.reading(150000, 425000)
        self.move(IGNITION, 0, 0, 1450)
        self.reading(150000, 200000)

    def test_water_boiler_and_base_slab(self):
        self.reset(STEP.replace(FURNACE, BOILER))
        self.reading()
        self.set(FLOOR, PredefinedType="BASESLAB")
        self.reading()
        self.set(APPLIANCE, PredefinedType="STEAM")
        self.rejected()

    def test_world_faces_with_rotation_and_relative_placement(self):
        self.set(10 * APPLIANCE + 1, Axis=self.model[7], RefDirection=self.model[8])
        self.set(
            10 * IGNITION + 2, PlacementRelTo=self.model[APPLIANCE].ObjectPlacement
        )
        # The rotated source fits only when its own axes follow the appliance.
        self.move(IGNITION, 0, 255, 175)
        self.reading()
        self.move(IGNITION, 0, 265, 175)
        self.rejected()
        self.move(IGNITION, 0, 0, 225)
        self.set(
            10 * IGNITION + 4,
            ExtrudedDirection=self.model.createIfcDirection((0.0, 0.0, -1.0)),
        )
        self.reading()

    def test_combined_error_once_per_height_plus_precision_and_rounding(self):
        self.entry["positionErrorUm"] = 0
        self.reading(300000, 475000, 1, 1)
        self.set(5, Prefix=None)
        self.reading(300000000, 475000000, 5, 5)
        self.reset()
        # Two boxes contribute 0.8 µm together before conversion and rounding.
        # Only the 0.75 µm remainder requires an extra whole µm of error.
        self.set(2, Precision=0.0002)
        self.move(APPLIANCE, 0, 0, 1500.00075)
        self.move(IGNITION, 0, 0, 1675.0001)
        self.reading(300000, 475000, 27, 26)
        self.move(APPLIANCE, 0, 0, 1500.0001)
        self.move(IGNITION, 0, 0, 1675.00075)
        self.reading(300000, 475000, 26, 27)

    def test_floor_covers_whole_appliance_and_source_fits_in_plan(self):
        for member, z, limits in (
            (FLOOR, 1000, (600, 500)),
            (IGNITION, 1675, (350, 260)),
        ):
            self.reset()
            for axis, limit in enumerate(limits):
                for sign in (-1, 1):
                    for margin in (0.04, 0.025, 0.01, 0, -1):
                        with self.subTest(
                            member=member, axis=axis, sign=sign, margin=margin
                        ):
                            xy = [0, 0]
                            xy[axis] = sign * (limit - margin)
                            self.move(member, *xy, z)
                            if margin == 0.04:
                                self.reading()
                            else:
                                self.rejected()
            with self.subTest(precision=member):
                self.entry["positionErrorUm"] = 0
                self.move(member, limits[0] - 0.000003, 0, z)
                self.rejected()

    def test_source_fits_vertically(self):
        # The ignition source must clear both ends of the appliance, even
        # when both measured heights are unambiguously above the floor.
        for z in (1499, 1500, 1500.01, 1500.025, 2449.975, 2449.99, 2450, 2451):
            with self.subTest(ignition=z):
                self.move(IGNITION, 0, 0, z)
                self.rejected()
        self.move(IGNITION, 0, 0, 1500.04)
        self.reading(300000, 300040)
        self.move(IGNITION, 0, 0, 2449.96)
        self.reading(300000, 1249960)

    def test_floor_clearance(self):
        for z in (900, 1199, 1199.9999, 1200, 1200.01, 1200.025):
            with self.subTest(appliance=z):
                self.move(APPLIANCE, 0, 0, z)
                self.rejected()
        self.move(APPLIANCE, 0, 0, 1200.04)
        self.reading(40, 475000)
        self.entry["positionErrorUm"] = 0
        self.move(APPLIANCE, 0, 0, 1200.000003)
        self.rejected()

    def test_closed_typed_manifest(self):
        for key in (
            "group",
            "floor",
            "ignition",
            "surveyConfirmed",
            "positionErrorUm",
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
            "positionErrorUm": (True, -1, 25.0, "25", None),
            "group": (guid(APPLIANCE), None, GROUP),
            "floor": (guid(SPARE), guid(IGNITION), FLOOR, None),
            "ignition": (guid(APPLIANCE), guid(FLOOR), [guid(IGNITION)], None),
            "applianceUm": (300000,),
            "ignitionUm": ({"value": 475000, "error": 0},),
            "compliant": (True,),
        }.items():
            for value in values:
                with self.subTest(key=key, value=value):
                    self.entry = dict(ENTRY, **{key: value})
                    self.rejected()
        for entry, trace in ((None, {}), ([], {}), (ENTRY, [])):
            self.assertEqual(garage_appliance(self.model[APPLIANCE], entry, trace), {})
            self.assertFalse(trace)

    def test_exact_ifc4_roles_and_unique_identifiers(self):
        for old, new in (
            ("('IFC4')", "('IFC4X3_ADD2')"),
            ("IFCUNITARYEQUIPMENT", "IFCBUILDINGELEMENTPROXY"),
            ("IFCBUILDINGELEMENTPROXY", "IFCUNITARYEQUIPMENT"),
        ):
            with self.subTest(replacement=new):
                self.reset(STEP.replace(old, new))
                self.rejected()
        self.cases(
            {
                "wrong furnace": lambda: self.set(APPLIANCE, ObjectType="GasFurnace "),
                "unspecified": lambda: self.set(APPLIANCE, PredefinedType=None),
                "roof": lambda: self.set(FLOOR, PredefinedType="ROOF"),
                "wrong source": lambda: self.set(IGNITION, ObjectType="Ignition"),
                "proxy type": lambda: self.set(IGNITION, PredefinedType="NOTDEFINED"),
                "malformed id": lambda: self.set(APPLIANCE, GlobalId="bad"),
                "malformed assignment": lambda: self.set(ASSIGN, GlobalId="bad"),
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
                    RelatingType=self.create(
                        obj.is_a() + "Type", 901, PredefinedType=obj.PredefinedType
                    ),
                )
                self.rejected()

    def test_direct_individual_record_ref(self):
        def extra_record(n, name="OregonGarageAppliance"):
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
                    DEFINITION,
                    RelatedObjects=[self.model[APPLIANCE], self.model[SPARE]],
                ),
                "duplicate": lambda: extra_record(APPLIANCE),
                "alias": lambda: extra_record(APPLIANCE, " oregongarageappliance "),
                "on group": lambda: extra_record(GROUP),
                "on slab": lambda: extra_record(FLOOR),
                "on source": lambda: extra_record(IGNITION),
                "wrong set": lambda: self.set(PSET, Name="OregonAppliance"),
                "wrong name": lambda: self.set(PROPERTY, Name="RecordREF"),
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

    def test_exclusive_group_and_exact_inventory(self):
        def assign(n, group):
            self.create(
                "IfcRelAssignsToGroup",
                900,
                RelatedObjects=[self.model[n]],
                RelatingGroup=group,
            )

        self.cases(
            {
                "wrong role": lambda: self.set(GROUP, ObjectType="GarageAppliance "),
                "unassigned": lambda: self.model.remove(self.model[ASSIGN]),
                "missing appliance": lambda: self.members(FLOOR, IGNITION),
                "missing floor": lambda: self.members(APPLIANCE, IGNITION),
                "missing source": lambda: self.members(APPLIANCE, FLOOR),
                "repeated member": lambda: self.members(*MEMBERS, IGNITION),
                "extra appliance": lambda: self.members(*MEMBERS, SPARE),
                "non-product": lambda: self.set(ASSIGN, RelatedObjectsType="ACTOR"),
                "second assignment": lambda: assign(SPARE, self.model[GROUP]),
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
        for n in (FLOOR, IGNITION):
            with self.subTest(extra=n):
                self.reset()
                member = self.model[n]
                extra = self.create(
                    member.is_a(),
                    900,
                    ObjectType=member.ObjectType,
                    PredefinedType=member.PredefinedType,
                    ObjectPlacement=member.ObjectPlacement,
                    Representation=member.Representation,
                )
                self.members(*MEMBERS, extra.id())
                self.rejected()
        self.reset(STEP.replace("IFCGROUP(", "IFCSYSTEM("))
        self.rejected()
        self.reset(
            STEP.replace(
                "IFCRELASSIGNSTOGROUP(", "IFCRELASSIGNSTOGROUPBYFACTOR("
            ).replace(f"$,#{GROUP});", f"$,#{GROUP},1.);")
        )
        self.rejected()

    def test_exact_geometry_required_for_each_member(self):
        for n in MEMBERS:
            for attribute in ("Representation", "ObjectPlacement"):
                with self.subTest(member=n, missing=attribute):
                    self.reset()
                    self.set(n, **{attribute: None})
                    self.rejected()
        self.cases(
            {
                "non-body": lambda: self.set(
                    10 * FLOOR + 5, RepresentationIdentifier="Axis"
                ),
                "zero width": lambda: self.set(10 * APPLIANCE + 3, XDim=0.0),
                "unresolved faces": lambda: self.set(10 * IGNITION + 4, Depth=1e-06),
                "circular": lambda: self.set(
                    10 * FLOOR + 2, PlacementRelTo=self.model[FLOOR].ObjectPlacement
                ),
                "skew": lambda: self.set(
                    10 * APPLIANCE + 1,
                    Axis=self.model[7],
                    RefDirection=self.model.createIfcDirection((0.6, 0.8, 0.0)),
                ),
                "unsupported units": lambda: self.set(5, Prefix="CENTI"),
                "no precision": lambda: self.set(2, Precision=None),
                "two solids": lambda: self.set(
                    10 * IGNITION + 5, Items=[self.model[324], self.model[304]]
                ),
            }
        )


if __name__ == "__main__":
    unittest.main()
