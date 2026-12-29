"""Verify the reviewed bonding means read from one IFC4 conduit bonding point."""

import importlib.util
import unittest

from hazard_bond_ifc import hazard_bond


def guid(number):
    return f"{number:022d}"


RUN, BUSHING, LOCKNUT, SPARE, BARE, POINT = 10, 11, 12, 13, 14, 20

STEP = """ISO-10303-21;
HEADER;
FILE_DESCRIPTION(('ViewDefinition [DesignTransferView]'),'2;1');
FILE_NAME('hazard-bond.ifc','2026-12-29T00:00:00',('Test'),('Test'),'Test','Test','');
FILE_SCHEMA(('IFC4'));
ENDSEC;
DATA;
#1=IFCPROJECT('0000000000000000000001',$,'Synthetic survey',$,$,$,$,$,$);
#10=IFCCABLECARRIERSEGMENT('0000000000000000000010',$,'Run',$,$,$,$,$,.CONDUITSEGMENT.);
#11=IFCCABLECARRIERFITTING('0000000000000000000011',$,'Bushing',$,'BondMethod',$,$,$,.USERDEFINED.);
#12=IFCCABLECARRIERFITTING('0000000000000000000012',$,'Locknut',$,'BondMethod',$,$,$,.USERDEFINED.);
#13=IFCCABLECARRIERFITTING('0000000000000000000013',$,'Spare',$,'BondMethod',$,$,$,.USERDEFINED.);
#14=IFCCABLECARRIERSEGMENT('0000000000000000000014',$,'Bare run',$,$,$,$,$,.CONDUITSEGMENT.);
#20=IFCGROUP('0000000000000000000020',$,'Point',$,'HazardBond');
#21=IFCRELASSIGNSTOGROUP('0000000000000000000021',$,$,$,(#10,#11,#12),$,#20);
#30=IFCPROPERTYSINGLEVALUE('Present',$,IFCBOOLEAN(.T.),$);
#31=IFCPROPERTYSET('0000000000000000000031',$,'OregonHazardBond',$,(#30));
#32=IFCRELDEFINESBYPROPERTIES('0000000000000000000032',$,$,$,(#10),#31);
#40=IFCPROPERTYSINGLEVALUE('RecordRef',$,IFCIDENTIFIER('PRIVATE-BOND'),$);
#41=IFCPROPERTYSINGLEVALUE('Kind',$,IFCLABEL('bondingBushing'),$);
#42=IFCPROPERTYSINGLEVALUE('Tight',$,IFCBOOLEAN(.T.),$);
#43=IFCPROPERTYSINGLEVALUE('WrenchTight',$,IFCBOOLEAN(.F.),$);
#44=IFCPROPERTYSINGLEVALUE('Listed',$,IFCBOOLEAN(.T.),$);
#45=IFCPROPERTYSET('0000000000000000000045',$,'OregonBondMethod',$,(#40,#41,#42,#43,#44));
#46=IFCRELDEFINESBYPROPERTIES('0000000000000000000046',$,$,$,(#11),#45);
#50=IFCPROPERTYSINGLEVALUE('RecordRef',$,IFCIDENTIFIER('PRIVATE-BOND'),$);
#51=IFCPROPERTYSINGLEVALUE('Kind',$,IFCLABEL('locknut'),$);
#52=IFCPROPERTYSET('0000000000000000000052',$,'OregonBondMethod',$,(#50,#51));
#53=IFCRELDEFINESBYPROPERTIES('0000000000000000000053',$,$,$,(#12),#52);
#60=IFCPROPERTYSINGLEVALUE('RecordRef',$,IFCIDENTIFIER('PRIVATE-BOND'),$);
#61=IFCPROPERTYSINGLEVALUE('Kind',$,IFCLABEL('jumper'),$);
#62=IFCPROPERTYSET('0000000000000000000062',$,'OregonBondMethod',$,(#60,#61));
#63=IFCRELDEFINESBYPROPERTIES('0000000000000000000063',$,$,$,(#13),#62);
#70=IFCPROPERTYSINGLEVALUE('Present',$,IFCBOOLEAN(.T.),$);
#71=IFCPROPERTYSET('0000000000000000000071',$,'OregonHazardBond',$,(#70));
#72=IFCRELDEFINESBYPROPERTIES('0000000000000000000072',$,$,$,(#14),#71);
ENDSEC;
END-ISO-10303-21;
"""

BUSHED = {"kind": "bondingBushing", "tight": True, "wrenchTight": False, "listed": True}
NUT = {"kind": "locknut"}


@unittest.skipUnless(
    importlib.util.find_spec("ifcopenshell"), "optional IFC dependency"
)
class HazardBond(unittest.TestCase):
    def setUp(self):
        import ifcopenshell

        self.model = ifcopenshell.file.from_string(STEP)
        self.segment = self.model[RUN]
        self.entry = {
            "edition": "2023 OESC",
            "recordRef": "PRIVATE-BOND",
            "source": "PRIVATE-PROJECT",
            "scopeConfirmed": True,
            "exceptionsCleared": True,
            "recordConfirmed": True,
            "inventoryConfirmed": True,
            "groupConfirmed": True,
            "group": guid(POINT),
            "methods": [guid(BUSHING), guid(LOCKNUT)],
        }

    def bare(self, number=90):
        """A second point holding only its own conduit."""
        self.segment = self.model[BARE]
        self.relate("IfcGroup", number, ObjectType="HazardBond")
        self.assign(number + 1, number, BARE)
        self.entry.update(group=guid(number), methods=[])

    def measure(self):
        self.trace = {}
        return hazard_bond(self.segment, self.entry, self.trace)

    def rejected(self):
        with self.assertRaises(ValueError):
            self.measure()

    def relate(self, kind, number, **attributes):
        return self.model.create_entity(kind, GlobalId=guid(number), **attributes)

    def assign(self, number, group, *members):
        return self.relate(
            "IfcRelAssignsToGroup",
            number,
            RelatedObjects=[self.model[m] for m in members],
            RelatingGroup=self.model.by_guid(guid(group)),
        )

    def regroup(self, *members):
        self.model[21].RelatedObjects = [self.model[m] for m in members]

    def survey(self, number, name, target, **values):
        kinds = {str: "IfcLabel", bool: "IfcBoolean"}
        props = [
            self.model.create_entity(
                "IfcPropertySingleValue",
                Name=key,
                NominalValue=self.model.create_entity(
                    "IfcIdentifier" if key == "RecordRef" else kinds[type(value)],
                    value,
                ),
            )
            for key, value in values.items()
        ]
        pset = self.relate("IfcPropertySet", number, Name=name, HasProperties=props)
        self.relate(
            "IfcRelDefinesByProperties",
            number + 1,
            RelatedObjects=[self.model[target]],
            RelatingPropertyDefinition=pset,
        )
        return pset

    def test_reads_each_method_in_manifest_order(self):
        self.assertEqual(self.measure(), {"methods": [BUSHED, NUT]})
        self.assertEqual(self.trace["group"], guid(POINT))
        self.assertEqual(list(self.trace["methods"]), self.entry["methods"])
        self.assertEqual(self.trace["methods"][guid(BUSHING)]["definition"], guid(45))
        self.entry["methods"].reverse()
        self.assertEqual(self.measure(), {"methods": [NUT, BUSHED]})

    def test_point_without_means(self):
        self.bare()
        self.assertEqual(self.measure(), {"methods": []})
        self.assertEqual(self.trace, {"group": guid(90), "methods": {}})

    def test_manifest_keys_are_exact(self):
        for change in (
            {"extra": True},
            {"groupConfirmed": False},
            {"groupConfirmed": 1},
            {"group": guid(99)},
            {"recordRef": "OTHER"},
            {"scopeConfirmed": "yes"},
        ):
            with self.subTest(change):
                saved = dict(self.entry)
                self.entry.update(change)
                self.rejected()
                self.entry = saved
        for key in ("group", "methods", "groupConfirmed"):
            with self.subTest(key):
                saved = dict(self.entry)
                del self.entry[key]
                self.rejected()
                self.entry = saved
        # Review context is judged in Lean, but a record is needed to read one.
        del self.entry["recordRef"]
        with self.assertRaises(KeyError):
            self.measure()

    def test_malformed_method_lists(self):
        both = [guid(BUSHING), guid(LOCKNUT)]
        for methods in (
            None,
            tuple(both),
            {guid(BUSHING): True, guid(LOCKNUT): True},
            ",".join(both),
            [guid(BUSHING), None],
            [guid(BUSHING), BUSHING],
            both + [guid(BUSHING)],
            both + [guid(RUN)],
            [guid(BUSHING)],
            both + [guid(SPARE)],
            both + [guid(99)],
            [],
        ):
            with self.subTest(methods):
                self.entry["methods"] = methods
                self.rejected()

    def test_schema(self):
        import ifcopenshell

        self.model = ifcopenshell.file(schema="IFC4X3")
        self.segment = self.relate(
            "IfcCableCarrierSegment", RUN, PredefinedType="CONDUITSEGMENT"
        )
        self.rejected()

    def test_segment_kind(self):
        self.segment.PredefinedType = "CABLETRAYSEGMENT"
        self.rejected()

    def test_segment_is_not_a_fitting(self):
        self.model[31].Name = "OregonBondMethod"
        self.segment = self.model[BUSHING]
        self.entry["methods"] = [guid(RUN), guid(LOCKNUT)]
        self.rejected()

    def test_segment_needs_one_group(self):
        self.model.remove(self.model[21])
        self.rejected()

    def test_segment_in_second_point(self):
        self.relate("IfcGroup", 80, ObjectType="HazardBond")
        self.assign(81, 80, RUN)
        self.rejected()

    def test_method_in_second_point(self):
        self.relate("IfcGroup", 80, ObjectType="HazardBond")
        self.assign(81, 80, LOCKNUT)
        self.rejected()

    def test_split_group_relation(self):
        self.regroup(RUN, BUSHING)
        self.assign(81, POINT, LOCKNUT)
        self.rejected()

    def test_unrelated_group_is_ignored(self):
        self.relate("IfcGroup", 80, ObjectType="Circuit")
        self.assign(81, 80, RUN, LOCKNUT)
        self.assertEqual(self.measure(), {"methods": [BUSHED, NUT]})

    def test_group_must_be_plain(self):
        self.relate("IfcGroup", 80, ObjectType="Circuit")
        self.assign(81, 80, POINT)
        self.rejected()

    def test_group_subtype(self):
        import ifcopenshell

        self.model = ifcopenshell.file.from_string(
            STEP.replace(
                "#20=IFCGROUP('0000000000000000000020',$,'Point',$,'HazardBond')",
                "#20=IFCDISTRIBUTIONSYSTEM('0000000000000000000020',$,'Point',$,"
                "'HazardBond',$,.EARTHING.)",
            )
        )
        self.segment = self.model[RUN]
        self.rejected()

    def test_repeated_group_member(self):
        self.regroup(RUN, BUSHING, LOCKNUT, LOCKNUT)
        self.rejected()

    def test_unlisted_group_member(self):
        self.regroup(RUN, BUSHING, LOCKNUT, SPARE)
        self.rejected()
        self.entry["methods"].append(guid(SPARE))
        self.assertEqual(self.measure(), {"methods": [BUSHED, NUT, {"kind": "jumper"}]})

    def test_second_conduit_in_group(self):
        self.regroup(RUN, BUSHING, LOCKNUT, BARE)
        self.entry["methods"].append(guid(BARE))
        self.rejected()

    def test_duplicate_identifiers(self):
        for number in (RUN, LOCKNUT, POINT, 21, 45, 46):
            with self.subTest(number):
                self.setUp()
                self.relate("IfcProxy", number)
                self.rejected()

    def test_malformed_identifier(self):
        self.model[POINT].GlobalId = self.entry["group"] = "short"
        self.rejected()

    def test_typed_members(self):
        for kind, target in (
            ("IfcCableCarrierSegmentType", RUN),
            ("IfcCableCarrierFittingType", LOCKNUT),
        ):
            with self.subTest(kind):
                self.setUp()
                style = self.relate(kind, 80, PredefinedType="NOTDEFINED")
                self.relate(
                    "IfcRelDefinesByType",
                    81,
                    RelatedObjects=[self.model[target]],
                    RelatingType=style,
                )
                self.rejected()

    def test_nested_members(self):
        port = self.relate("IfcDistributionPort", 80)
        nest = self.relate(
            "IfcRelNests", 81, RelatingObject=self.model[LOCKNUT], RelatedObjects=[port]
        )
        self.assertEqual(self.measure(), {"methods": [BUSHED, NUT]})
        nest.RelatedObjects = [self.model[SPARE]]
        self.rejected()

    def test_aggregated_member(self):
        self.relate(
            "IfcRelAggregates",
            80,
            RelatingObject=self.model[RUN],
            RelatedObjects=[self.model[SPARE]],
        )
        self.rejected()

    def test_method_class_and_type(self):
        fitting = self.model[LOCKNUT]
        for name, value in (
            ("PredefinedType", "BEND"),
            ("ObjectType", "Locknut"),
            ("ObjectType", None),
        ):
            with self.subTest(name=name, value=value):
                saved = getattr(fitting, name)
                setattr(fitting, name, value)
                self.rejected()
                setattr(fitting, name, saved)
        self.assertEqual(self.measure(), {"methods": [BUSHED, NUT]})

    def test_foreign_surveys(self):
        for name, target in (
            ("OregonHazardBond", LOCKNUT),
            ("OregonBondMethod", RUN),
            ("OregonHazardBond", RUN),
            ("OregonBondMethod", LOCKNUT),
        ):
            with self.subTest(name=name, target=target):
                self.setUp()
                self.survey(80, name, target, RecordRef="PRIVATE-BOND", Kind="other")
                self.rejected()

    def test_shared_surveys(self):
        for relation, other in ((32, BARE), (53, SPARE)):
            with self.subTest(relation):
                self.setUp()
                link = self.model[relation]
                link.RelatedObjects = [*link.RelatedObjects, self.model[other]]
                self.rejected()
        self.setUp()
        self.model[52].HasProperties = [self.model[40], self.model[51]]
        self.rejected()

    def test_missing_surveys(self):
        for relation in (32, 53):
            with self.subTest(relation):
                self.setUp()
                self.model.remove(self.model[relation])
                self.rejected()

    def test_method_record(self):
        for number, value in (
            (50, "IfcIdentifier('OTHER')"),
            (50, "IfcLabel('PRIVATE-BOND')"),
            (51, "IfcIdentifier('locknut')"),
            (51, "IfcBoolean(True)"),
            (42, "IfcLabel('yes')"),
            (43, "IfcLogical(False)"),
            (44, "IfcInteger(1)"),
        ):
            with self.subTest(number=number, value=value):
                self.setUp()
                kind, raw = value.rstrip(")").split("(")
                self.model[number].NominalValue = self.model.create_entity(
                    kind, eval(raw)
                )
                self.rejected()
        for number, name in (
            (51, "Type"),
            (50, "Record"),
            (44, "Rated"),
            (44, "tight"),
        ):
            with self.subTest(number=number, name=name):
                self.setUp()
                self.model[number].Name = name
                self.rejected()
        self.setUp()
        self.model[44].NominalValue = None
        self.rejected()
        self.setUp()
        self.model[44].Unit = self.model.create_entity(
            "IfcSIUnit", UnitType="LENGTHUNIT", Name="METRE"
        )
        self.rejected()

    def test_optional_method_fields(self):
        self.model[45].HasProperties = [self.model[40], self.model[41], self.model[43]]
        self.assertEqual(
            self.measure()["methods"][0],
            {"kind": "bondingBushing", "wrenchTight": False},
        )


if __name__ == "__main__":
    unittest.main()
