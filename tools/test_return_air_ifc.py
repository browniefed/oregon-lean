"""Reusable IFC4 return air source and destination dwelling unit survey."""

import importlib.util
import json
import unittest
from copy import deepcopy

if __package__:
    from .return_air_ifc import return_air
else:
    from return_air_ifc import return_air


def guid(number):
    return f"{number:022d}"


GRILLE = 100
HALL, BED, LIVING, KITCHEN = 200, 210, 220, 230
UNIT_A, LINK_A, UNIT_B, LINK_B = 300, 301, 310, 311
SOURCES, SOURCE_LINK, DESTINATIONS, DESTINATION_LINK = 400, 401, 410, 411
ENTRY = {
    "edition": "2023 ORSC",
    "source": "survey.pdf",
    "recordRef": "RA-1",
    "scopeConfirmed": True,
    "pathsConfirmed": True,
    "sources": [guid(LIVING), guid(HALL)],
    "destinations": [guid(BED), guid(HALL)],
}


def space(n, name):
    return f"#{n}=IFCSPACE('{guid(n)}',$,'{name}',$,$,$,$,$,.ELEMENT.,$,$);"


# Unit A holds the hall and the bedroom, unit B the living room and the
# kitchen. The grille draws from the living room and the hall and discharges
# to the bedroom and back to the hall.
STEP = f"""ISO-10303-21;
HEADER;
FILE_DESCRIPTION(('ViewDefinition [DesignTransferView]'),'2;1');
FILE_NAME('return.ifc','2026-12-29T00:00:00',('Oregon Lean'),('Oregon Lean'),'Oregon Lean','Oregon Lean','');
FILE_SCHEMA(('IFC4'));
ENDSEC;
DATA;
#1=IFCPROJECT('{guid(1)}',$,'Return air survey',$,$,$,$,(#2),#3);
#2=IFCGEOMETRICREPRESENTATIONCONTEXT($,'Model',3,1.E-6,#4,$);
#3=IFCUNITASSIGNMENT((#5));
#4=IFCAXIS2PLACEMENT3D(#6,$,$);
#5=IFCSIUNIT(*,.LENGTHUNIT.,.MILLI.,.METRE.);
#6=IFCCARTESIANPOINT((0.,0.,0.));
#10=IFCBUILDING('{guid(10)}',$,'Duplex',$,$,$,$,$,.ELEMENT.,$,$,$);
#11=IFCRELAGGREGATES('{guid(11)}',$,$,$,#1,(#10));
#12=IFCRELAGGREGATES('{guid(12)}',$,$,$,#10,(#{HALL},#{BED},#{LIVING},#{KITCHEN}));
#13=IFCRELCONTAINEDINSPATIALSTRUCTURE('{guid(13)}',$,$,$,(#{GRILLE}),#10);
#{GRILLE}=IFCAIRTERMINAL('{guid(GRILLE)}',$,'Return',$,$,$,$,$,.GRILLE.);
#{GRILLE + 8}=IFCPROPERTYSET('{guid(GRILLE + 8)}',$,'OregonReturnAir',$,(#{GRILLE + 10}));
#{GRILLE + 9}=IFCRELDEFINESBYPROPERTIES('{guid(GRILLE + 9)}',$,$,$,(#{GRILLE}),#{GRILLE + 8});
#{GRILLE + 10}=IFCPROPERTYSINGLEVALUE('RecordRef',$,IFCIDENTIFIER('RA-1'),$);
{space(HALL, "Hall")}
{space(BED, "Bedroom")}
{space(LIVING, "Living")}
{space(KITCHEN, "Kitchen")}
#{UNIT_A}=IFCZONE('{guid(UNIT_A)}',$,'Unit A',$,'DwellingUnit',$);
#{LINK_A}=IFCRELASSIGNSTOGROUP('{guid(LINK_A)}',$,$,$,(#{HALL},#{BED}),$,#{UNIT_A});
#{UNIT_B}=IFCZONE('{guid(UNIT_B)}',$,'Unit B',$,'DwellingUnit',$);
#{LINK_B}=IFCRELASSIGNSTOGROUP('{guid(LINK_B)}',$,$,$,(#{LIVING},#{KITCHEN}),$,#{UNIT_B});
#{SOURCES}=IFCGROUP('{guid(SOURCES)}',$,'Drawn from',$,'ReturnSources');
#{SOURCE_LINK}=IFCRELASSIGNSTOGROUP('{guid(SOURCE_LINK)}',$,$,$,(#{HALL},#{GRILLE},#{LIVING}),$,#{SOURCES});
#{DESTINATIONS}=IFCGROUP('{guid(DESTINATIONS)}',$,'Discharged to',$,'ReturnDestinations');
#{DESTINATION_LINK}=IFCRELASSIGNSTOGROUP('{guid(DESTINATION_LINK)}',$,$,$,(#{GRILLE},#{HALL},#{BED}),$,#{DESTINATIONS});
ENDSEC;
END-ISO-10303-21;
"""

EXPECTED = {
    "sourceUnits": [guid(UNIT_A), guid(UNIT_B)],
    "destinationUnits": [guid(UNIT_A)],
}
PRIVATE = ("survey.pdf", "RA-1", guid(99), guid(HALL), guid(UNIT_A))


@unittest.skipUnless(
    importlib.util.find_spec("ifcopenshell"), "optional IFC dependency"
)
class ReturnAir(unittest.TestCase):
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
        return return_air(self.model[GRILLE], self.entry, self.trace)

    def rejected(self):
        before = deepcopy(self.trace)
        with self.assertRaises(ValueError) as caught:
            self.measure()
        self.assertEqual(self.trace, before)
        # Neither the message nor its cause repeats reviewer or model input.
        exc = caught.exception
        while exc is not None:
            for text in PRIVATE:
                self.assertNotIn(text, str(exc))
            exc = exc.__cause__ or exc.__context__

    def assign(self, number, group, *members):
        return self.model.createIfcRelAssignsToGroup(
            guid(number), None, None, None, list(members), None, group
        )

    def group(self, number, label, kind="IfcGroup"):
        return self.model.create_entity(kind, guid(number), None, "Other", None, label)

    def members(self, link, *numbers):
        self.model[link].RelatedObjects = [self.model[n] for n in numbers]

    def test_schema(self):
        import ifcopenshell.validate

        logger = ifcopenshell.validate.json_logger()
        ifcopenshell.validate.validate(
            self.model, logger, express_rules=bool(importlib.util.find_spec("pytest"))
        )
        self.assertEqual(logger.statements, [])

    def test_units_and_trace(self):
        self.assertEqual(self.measure(), EXPECTED)
        self.assertEqual(
            self.trace,
            {
                "existing": True,
                "sourceGroup": guid(SOURCES),
                "sourceAssignment": guid(SOURCE_LINK),
                "destinationGroup": guid(DESTINATIONS),
                "destinationAssignment": guid(DESTINATION_LINK),
                "dwellingUnits": {
                    guid(HALL): guid(UNIT_A),
                    guid(BED): guid(UNIT_A),
                    guid(LIVING): guid(UNIT_B),
                },
            },
        )
        json.dumps(self.trace)
        # Neither the listed order nor the assignment order matters.
        self.entry["sources"].reverse()
        self.entry["destinations"].reverse()
        self.members(SOURCE_LINK, LIVING, HALL, GRILLE)
        self.assertEqual(self.measure(), EXPECTED)
        # Zones are sorted by identifier, not by the order of their spaces.
        self.model[UNIT_A].GlobalId, self.model[UNIT_B].GlobalId = guid(999), guid(998)
        self.assertEqual(
            self.measure(),
            {"sourceUnits": [guid(998), guid(999)], "destinationUnits": [guid(999)]},
        )

    def test_roles(self):
        def survey(sources, destinations):
            self.reset()
            self.members(SOURCE_LINK, GRILLE, *sources)
            self.members(DESTINATION_LINK, GRILLE, *destinations)
            self.entry["sources"] = [guid(n) for n in sources]
            self.entry["destinations"] = [guid(n) for n in destinations]
            return self.measure()

        a, b = guid(UNIT_A), guid(UNIT_B)
        for sources, destinations, want in (
            # One space is both source and destination.
            ([HALL], [HALL], ([a], [a])),
            # Two spaces of one unit give that unit once.
            ([HALL, BED], [BED], ([a], [a])),
            ([HALL], [LIVING], ([a], [b])),
            ([LIVING, KITCHEN], [HALL, BED], ([b], [a])),
            ([HALL, BED, LIVING, KITCHEN], [KITCHEN, HALL], ([a, b], [a, b])),
        ):
            with self.subTest(sources=sources, destinations=destinations):
                self.assertEqual(
                    survey(sources, destinations),
                    {"sourceUnits": want[0], "destinationUnits": want[1]},
                )

    def test_manifest(self):
        for key in ("pathsConfirmed", "sources", "destinations"):
            with self.subTest(missing=key):
                self.reset()
                del self.entry[key]
                self.rejected()
        lists = [
            [],
            None,
            guid(HALL),
            [None],
            [{}],
            [1],
            tuple(ENTRY["sources"]),
            set(ENTRY["sources"]),
            ENTRY["sources"] + [guid(HALL)],
            ENTRY["sources"] + [guid(GRILLE)],
            ENTRY["sources"] + [guid(KITCHEN)],
            ENTRY["sources"] + [guid(99)],
            [guid(HALL)],
            [guid(HALL), guid(99)],
            [guid(HALL), guid(UNIT_B)],
            [guid(HALL), guid(SOURCES)],
            [guid(HALL), guid(LIVING).lower() + " "],
        ]
        for key, invalid in (
            ("pathsConfirmed", [False, 1, "true", None]),
            ("edition", [None]),
            ("sources", lists),
            ("destinations", [*lists, ENTRY["sources"]]),
            ("sourceUnits", [[guid(UNIT_A)]]),
            ("destinationUnits", [[]]),
            ("group", [guid(SOURCES)]),
            ("sameUnit", [True]),
        ):
            for value in invalid:
                with self.subTest(key=key, value=value):
                    self.reset()
                    self.entry[key] = value
                    self.rejected()
        self.entry = "entry"
        self.rejected()

    def test_swapped_roles(self):
        self.entry["sources"], self.entry["destinations"] = (
            self.entry["destinations"],
            self.entry["sources"],
        )
        self.rejected()
        self.model[SOURCES].ObjectType = "ReturnDestinations"
        self.model[DESTINATIONS].ObjectType = "ReturnSources"
        self.assertEqual(
            self.measure(),
            {
                "sourceUnits": EXPECTED["destinationUnits"],
                "destinationUnits": EXPECTED["sourceUnits"],
            },
        )

    def test_grille(self):
        def typed(m):
            m.createIfcRelDefinesByType(
                guid(710),
                None,
                None,
                None,
                [m[GRILLE]],
                m.createIfcAirTerminalType(guid(711)),
            )

        def shared(m):
            other = m.createIfcAirTerminal(guid(720))
            m[GRILLE + 9].RelatedObjects = [m[GRILLE], other]

        changes = {
            "schema": None,
            "kind": lambda m: setattr(m[GRILLE], "PredefinedType", "DIFFUSER"),
            "no kind": lambda m: setattr(m[GRILLE], "PredefinedType", None),
            "typed": typed,
            "guid": lambda m: setattr(m[GRILLE + 8], "GlobalId", guid(GRILLE)),
            "bad guid": lambda m: setattr(m[GRILLE], "GlobalId", "bad"),
            "part": lambda m: m.createIfcRelAggregates(
                guid(730),
                None,
                None,
                None,
                m[GRILLE],
                [m.createIfcAirTerminal(guid(731))],
            ),
            "no survey": lambda m: m.remove(m[GRILLE + 9]),
            "survey name": lambda m: setattr(
                m[GRILLE + 8], "Name", "OregonDuctProfile"
            ),
            "shared survey": shared,
            "second survey": lambda m: m.createIfcRelDefinesByProperties(
                guid(760),
                None,
                None,
                None,
                [m[GRILLE]],
                m.createIfcPropertySet(guid(761), None, "OregonReturnAir", None, []),
            ),
        }
        import ifcopenshell

        for name, change in changes.items():
            with self.subTest(name=name):
                self.reset()
                if name == "schema":
                    self.model = ifcopenshell.file.from_string(
                        STEP.replace("('IFC4')", "('IFC4X3_ADD2')")
                    )
                else:
                    change(self.model)
                self.rejected()

    def test_wrong_subject(self):
        for n in (HALL, UNIT_A, SOURCES, 10):
            with self.subTest(n=n):
                before = deepcopy(self.trace)
                with self.assertRaises(ValueError):
                    return_air(self.model.by_guid(guid(n)), self.entry, self.trace)
                self.assertEqual(self.trace, before)

    def test_role_groups(self):
        m = lambda: self.model

        def split(link, keep, moved, group):
            self.members(link, *keep)
            self.assign(700, m()[group], m()[moved])

        def relabel(label):
            m()[SOURCES].ObjectType = label

        def reclass(kind):
            m()[SOURCE_LINK].RelatingGroup = self.group(700, "ReturnSources", kind)

        def unlisted_wall():
            m()[SOURCE_LINK].RelatedObjects = [
                *m()[SOURCE_LINK].RelatedObjects,
                m().createIfcWall(guid(700)),
            ]

        changes = {
            "no sources": lambda: m().remove(m()[SOURCE_LINK]),
            "no destinations": lambda: m().remove(m()[DESTINATION_LINK]),
            "grille left out": lambda: self.members(SOURCE_LINK, HALL, LIVING),
            "space left out": lambda: self.members(SOURCE_LINK, GRILLE, HALL),
            "other space": lambda: self.members(SOURCE_LINK, GRILLE, HALL, KITCHEN),
            "unlisted space": lambda: self.members(
                DESTINATION_LINK, GRILLE, HALL, BED, KITCHEN
            ),
            "unlisted wall": unlisted_wall,
            "repeated space": lambda: self.members(
                SOURCE_LINK, GRILLE, HALL, LIVING, HALL
            ),
            "repeated grille": lambda: self.members(
                SOURCE_LINK, GRILLE, HALL, LIVING, GRILLE
            ),
            "split": lambda: split(SOURCE_LINK, (GRILLE, HALL), LIVING, SOURCES),
            "split grille": lambda: split(
                DESTINATION_LINK, (HALL, BED), GRILLE, DESTINATIONS
            ),
            # A second group of the same role is a competing inventory, even
            # when it repeats the first or holds the grille alone.
            "second sources": lambda: self.assign(
                701,
                self.group(700, "ReturnSources"),
                m()[GRILLE],
                m()[HALL],
                m()[LIVING],
            ),
            "second destinations": lambda: self.assign(
                701, self.group(700, "ReturnDestinations"), m()[GRILLE]
            ),
            "loose label": lambda: self.assign(
                701, self.group(700, "return_sources"), m()[GRILLE], m()[KITCHEN]
            ),
            "system": lambda: self.assign(
                701,
                self.group(700, "ReturnSources", "IfcSystem"),
                m()[GRILLE],
                m()[KITCHEN],
            ),
            "one group": lambda: (
                m().remove(m()[DESTINATION_LINK]),
                self.members(SOURCE_LINK, GRILLE, HALL, LIVING, BED),
            ),
            "label case": lambda: relabel("returnsources"),
            "label space": lambda: relabel("Return Sources"),
            "label other": lambda: relabel("Returns"),
            "label none": lambda: relabel(None),
            "same label": lambda: relabel("ReturnDestinations"),
            "group class": lambda: reclass("IfcSystem"),
            "group zone": lambda: reclass("IfcZone"),
            "group guid": lambda: setattr(m()[SOURCES], "GlobalId", guid(DESTINATIONS)),
            "link guid": lambda: setattr(m()[SOURCE_LINK], "GlobalId", guid(KITCHEN)),
            "bad link guid": lambda: setattr(m()[DESTINATION_LINK], "GlobalId", "bad"),
            "nested group": lambda: self.assign(
                701, self.group(700, "Returns"), m()[SOURCES]
            ),
            "aggregated group": lambda: m().createIfcRelAggregates(
                guid(700), None, None, None, m()[SOURCES], [m()[DESTINATIONS]]
            ),
        }
        for name, change in changes.items():
            with self.subTest(name=name):
                self.reset()
                change()
                self.rejected()
        # Unrelated groups and another grille's own paths do not compete.
        self.reset()
        self.assign(701, self.group(700, "Mechanical"), m()[GRILLE], m()[HALL])
        self.assign(
            703, self.group(702, "Return", "IfcDistributionSystem"), m()[GRILLE]
        )
        other = m().createIfcAirTerminal(guid(704))
        self.assign(
            706, self.group(705, "ReturnSources"), other, m()[HALL], m()[KITCHEN]
        )
        self.assign(708, self.group(707, "ReturnDestinations"), other, m()[LIVING])
        self.assertEqual(self.measure(), EXPECTED)

    def test_spaces(self):
        m = lambda: self.model

        def typed():
            m().createIfcRelDefinesByType(
                guid(700),
                None,
                None,
                None,
                [m()[HALL]],
                m().createIfcSpaceType(guid(701)),
            )

        def parts(parent, child):
            m().createIfcRelAggregates(
                guid(700), None, None, None, m()[parent], [m()[child]]
            )

        def wall():
            # A product of another class under a listed identifier.
            m()[BED].GlobalId = guid(790)
            other = m().createIfcWall(guid(BED))
            self.members(DESTINATION_LINK, GRILLE, HALL)
            m()[DESTINATION_LINK].RelatedObjects = [
                *m()[DESTINATION_LINK].RelatedObjects,
                other,
            ]

        changes = {
            "typed": typed,
            "complex": lambda: setattr(m()[HALL], "CompositionType", "COMPLEX"),
            "partial": lambda: setattr(m()[BED], "CompositionType", "PARTIAL"),
            "no composition": lambda: setattr(m()[LIVING], "CompositionType", None),
            "has parts": lambda: parts(HALL, KITCHEN),
            "is a part": lambda: parts(KITCHEN, HALL),
            "nests": lambda: m().createIfcRelNests(
                guid(700), None, None, None, m()[HALL], [m()[KITCHEN]]
            ),
            "duplicate guid": lambda: setattr(m()[KITCHEN], "GlobalId", guid(HALL)),
            "guid of a property set": lambda: setattr(
                m()[GRILLE + 8], "GlobalId", guid(BED)
            ),
            "bad guid": lambda: (
                setattr(m()[HALL], "GlobalId", "bad"),
                self.entry.update(
                    sources=[guid(LIVING), "bad"], destinations=[guid(BED), "bad"]
                ),
            ),
            "wall": wall,
        }
        for name, change in changes.items():
            with self.subTest(name=name):
                self.reset()
                change()
                self.rejected()
        # Spaces under a storey, of any use, are still leaves.
        self.reset()
        storey = m().createIfcBuildingStorey(guid(700))
        m()[12].RelatedObjects = [storey]
        m().createIfcRelAggregates(
            guid(701),
            None,
            None,
            None,
            storey,
            [m()[n] for n in (HALL, BED, LIVING, KITCHEN)],
        )
        m()[HALL].PredefinedType = "INTERNAL"
        self.assertEqual(self.measure(), EXPECTED)

    def test_dwelling_zones(self):
        m = lambda: self.model

        def zone(number, label="DwellingUnit", kind="IfcZone"):
            return self.group(number, label, kind)

        def relabel(label):
            m()[UNIT_B].ObjectType = label

        def reclass(kind, label="DwellingUnit"):
            m()[LINK_B].RelatingGroup = zone(700, label, kind)

        def split():
            self.members(LINK_A, HALL)
            self.assign(700, m()[UNIT_A], m()[BED])

        def add(link, obj):
            m()[link].RelatedObjects = [*m()[link].RelatedObjects, obj]

        changes = {
            "no zone": lambda: m().remove(m()[LINK_A]),
            "space left out": lambda: self.members(LINK_A, BED),
            "two units": lambda: self.assign(701, zone(700), m()[HALL]),
            "both units": lambda: self.members(LINK_B, LIVING, KITCHEN, HALL),
            "same unit twice": lambda: self.assign(700, m()[UNIT_A], m()[HALL]),
            "repeated space": lambda: self.members(LINK_A, HALL, BED, HALL),
            "split": split,
            # A second reading of the unit of a space that is not even listed.
            "sibling in two units": lambda: self.assign(701, zone(700), m()[KITCHEN]),
            "sibling complex": lambda: setattr(
                m()[KITCHEN], "CompositionType", "COMPLEX"
            ),
            "sibling guid": lambda: setattr(m()[KITCHEN], "GlobalId", guid(UNIT_B)),
            "wall in unit": lambda: add(LINK_B, m().createIfcWall(guid(700))),
            "grille in unit": lambda: add(LINK_A, m()[GRILLE]),
            "zone in unit": lambda: add(LINK_A, m()[UNIT_B]),
            "group in unit": lambda: add(LINK_B, m()[DESTINATIONS]),
            "nested unit": lambda: self.assign(701, zone(700, "Building"), m()[UNIT_A]),
            "nested in group": lambda: self.assign(
                701, self.group(700, "Wing"), m()[UNIT_B]
            ),
            "aggregated units": lambda: m().createIfcRelAggregates(
                guid(700), None, None, None, m()[UNIT_A], [m()[UNIT_B]]
            ),
            "label case": lambda: relabel("dwellingunit"),
            "label space": lambda: relabel("Dwelling Unit"),
            "label other": lambda: relabel("Apartment"),
            "label none": lambda: relabel(None),
            "loose second unit": lambda: self.assign(
                701, zone(700, "DWELLING_UNIT"), m()[LIVING]
            ),
            "plain group": lambda: reclass("IfcGroup"),
            "system": lambda: reclass("IfcSystem"),
            "second plain group": lambda: self.assign(
                701, zone(700, kind="IfcGroup"), m()[HALL]
            ),
            "zone guid": lambda: setattr(m()[UNIT_A], "GlobalId", guid(UNIT_B)),
            "bad zone guid": lambda: setattr(m()[UNIT_B], "GlobalId", "bad"),
            "link guid": lambda: setattr(m()[LINK_A], "GlobalId", guid(LINK_B)),
        }
        for name, change in changes.items():
            with self.subTest(name=name):
                self.reset()
                change()
                self.rejected()
        # Zones of another purpose may overlap the units, and the units of
        # other spaces are not read.
        self.reset()
        self.assign(701, zone(700, "Thermal"), m()[HALL], m()[LIVING])
        self.assign(703, self.group(702, "Finishes"), m()[BED])
        attic = m().createIfcSpace(guid(704))
        attic.CompositionType = "COMPLEX"
        loft = zone(705)
        self.assign(706, loft, attic)
        self.assign(707, loft, attic)
        self.assertEqual(self.measure(), EXPECTED)
        # Every source in one unit and every destination in the other.
        self.members(LINK_A, BED)
        self.members(LINK_B, LIVING, KITCHEN, HALL)
        self.assertEqual(
            self.measure(),
            {
                "sourceUnits": [guid(UNIT_B)],
                "destinationUnits": [guid(UNIT_A), guid(UNIT_B)],
            },
        )


if __name__ == "__main__":
    unittest.main()
