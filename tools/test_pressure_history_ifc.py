"""Verify the recorded pressure ratings read from one IFC4 vessel or boiler."""

import importlib.util
import unittest

from pressure_history_ifc import pressure_history

VESSEL = "0000000000000000000022"
BOILER = "0000000000000000000040"
RATINGS = "0000000000000000000031"

STEP = """ISO-10303-21;
HEADER;
FILE_DESCRIPTION(('ViewDefinition [DesignTransferView]'),'2;1');
FILE_NAME('pressure-history.ifc','2026-12-29T00:00:00',('Test'),('Test'),'Test','Test','');
FILE_SCHEMA(('IFC4'));
ENDSEC;
DATA;
#1=IFCPROJECT('0000000000000000000001',$,'Synthetic survey',$,$,$,$,$,$);
#10=IFCDIMENSIONALEXPONENTS(-1,1,-2,0,0,0,0);
#11=IFCSIUNIT(*,.PRESSUREUNIT.,$,.PASCAL.);
#12=IFCMEASUREWITHUNIT(IFCPRESSUREMEASURE(6894.757293168),#11);
#13=IFCCONVERSIONBASEDUNIT(#10,.PRESSUREUNIT.,'psi',#12);
#14=IFCSIUNIT(*,.PRESSUREUNIT.,.KILO.,.PASCAL.);
#15=IFCSIUNIT(*,.PRESSUREUNIT.,.MEGA.,.PASCAL.);
#22=IFCTANK('0000000000000000000022',$,'Vessel',$,$,$,$,$,.PRESSUREVESSEL.);
#23=IFCPROPERTYSINGLEVALUE('RecordRef',$,IFCIDENTIFIER('PRIVATE-RECORD'),$);
#24=IFCPROPERTYSINGLEVALUE('PreviousMawp',$,IFCPRESSUREMEASURE(150.),#13);
#25=IFCPROPERTYSINGLEVALUE('PreviousMawpError',$,IFCPRESSUREMEASURE(0.),#13);
#26=IFCPROPERTYSINGLEVALUE('RevisedMawp',$,IFCPRESSUREMEASURE(125.),#13);
#27=IFCPROPERTYSINGLEVALUE('RevisedMawpError',$,IFCPRESSUREMEASURE(0.5),#13);
#28=IFCPROPERTYSINGLEVALUE('InspectionPressure',$,IFCPRESSUREMEASURE(1000.),#14);
#29=IFCPROPERTYSINGLEVALUE('InspectionPressureError',$,IFCPRESSUREMEASURE(1.),#14);
#31=IFCPROPERTYSET('0000000000000000000031',$,'OregonPressureRatings',$,(#23,#24,#25,#26,#27,#28,#29));
#32=IFCRELDEFINESBYPROPERTIES('0000000000000000000032',$,$,$,(#22),#31);
#40=IFCBOILER('0000000000000000000040',$,'Boiler',$,$,$,$,$,.STEAM.);
ENDSEC;
END-ISO-10303-21;
"""


@unittest.skipUnless(
    importlib.util.find_spec("ifcopenshell"), "optional IFC dependency"
)
class PressureHistory(unittest.TestCase):
    def setUp(self):
        import ifcopenshell

        self.model = ifcopenshell.file.from_string(STEP)
        self.subject = VESSEL
        self.entry = {
            "edition": "2024 OBPVSC",
            "recordRef": "PRIVATE-RECORD",
            "source": "PRIVATE-PROJECT",
            "scopeConfirmed": True,
            "exceptionsCleared": True,
            "recordConfirmed": True,
            "inventoryConfirmed": True,
            "ratingsConfirmed": True,
        }

    def measure(self):
        self.trace = {}
        return pressure_history(
            self.model.by_guid(self.subject), self.entry, self.trace
        )

    def rejected(self):
        with self.assertRaises(ValueError):
            self.measure()

    def keep(self, *numbers):
        self.model[31].HasProperties = tuple(self.model[n] for n in (23, *numbers))

    def record(self, number, value, unit=13):
        prop = self.model[number]
        prop.NominalValue = self.model.create_entity("IfcPressureMeasure", value)
        prop.Unit = self.model[unit] if unit else None

    def relate(self, kind, number, **attributes):
        return self.model.create_entity(kind, GlobalId=f"{number:022d}", **attributes)

    def test_reading(self):
        self.assertEqual(
            self.measure(),
            {
                "equipmentKind": "vessel",
                "previousMawpMilliPsi": {"value": 150000, "error": 0},
                "revisedMawpMilliPsi": {"value": 125000, "error": 500},
                "inspectionPressureMilliPsi": {"value": 145038, "error": 146},
            },
        )
        self.assertEqual(
            self.trace,
            {
                "equipment": VESSEL,
                "equipmentKind": "vessel",
                "definition": RATINGS,
                "readings": {
                    "PreviousMawp": {"value": 150.0, "error": 0.0, "unit": "psi"},
                    "RevisedMawp": {"value": 125.0, "error": 0.5, "unit": "psi"},
                    "InspectionPressure": {
                        "value": 1000.0,
                        "error": 1.0,
                        "unit": "kPa",
                    },
                },
            },
        )

    def test_equipment_kind(self):
        self.model[32].RelatedObjects = (self.model[40],)
        self.subject = BOILER
        for kind in ("STEAM", "WATER"):
            self.model[40].PredefinedType = kind
            self.assertEqual(self.measure()["equipmentKind"], "boiler")
        for kind in ("USERDEFINED", "NOTDEFINED", None):
            self.model[40].PredefinedType = kind
            self.rejected()
        self.model[32].RelatedObjects = (self.model[22],)
        self.subject = VESSEL
        for kind in ("STORAGE", "EXPANSION", "VESSEL", None):
            self.model[22].PredefinedType = kind
            self.rejected()

    def test_other_class_rejected(self):
        self.relate("IfcValve", 60, PredefinedType="PRESSURERELIEF")
        self.model[32].RelatedObjects = (self.model.by_guid(f"{60:022d}"),)
        self.subject = f"{60:022d}"
        self.rejected()

    def test_optional_pairs(self):
        self.keep()
        self.assertEqual(self.measure(), {"equipmentKind": "vessel"})
        self.assertEqual(self.trace["readings"], {})
        self.keep(26, 27)
        self.assertEqual(
            self.measure(),
            {
                "equipmentKind": "vessel",
                "revisedMawpMilliPsi": {"value": 125000, "error": 500},
            },
        )
        self.keep(28, 29)
        self.assertEqual(set(self.measure()), {"equipmentKind", "inspectionPressureMilliPsi"})

    def test_unpaired_rejected(self):
        for numbers in ((24,), (25,), (24, 27), (26, 27, 28), (24, 25, 29)):
            self.keep(*numbers)
            self.rejected()

    def test_exact_psi_adds_no_uncertainty(self):
        for value, error, expected in (
            (150.0, 0.0, {"value": 150000, "error": 0}),
            (150.5, 0.25, {"value": 150500, "error": 250}),
            (15.0, 1.0, {"value": 15000, "error": 1000}),
        ):
            self.record(24, value)
            self.record(25, error)
            self.assertEqual(self.measure()["previousMawpMilliPsi"], expected)

    def test_inexact_psi_is_widened(self):
        self.record(24, 150.3)
        self.assertEqual(
            self.measure()["previousMawpMilliPsi"], {"value": 150300, "error": 1}
        )
        self.record(25, 0.1)
        self.assertEqual(
            self.measure()["previousMawpMilliPsi"], {"value": 150300, "error": 101}
        )
        self.record(24, 150.0004)
        self.record(25, 0.0)
        self.assertEqual(
            self.measure()["previousMawpMilliPsi"], {"value": 150000, "error": 1}
        )

    def test_si_units(self):
        for unit, value, milli in (
            (11, 1034213.5939752541, 150000),
            (14, 1034.2135939752541, 150000),
            (15, 1.0342135939752541, 150000),
            (15, 1.0, 145038),
        ):
            self.record(24, value, unit)
            self.record(25, 0.0, unit)
            self.assertEqual(
                self.measure()["previousMawpMilliPsi"], {"value": milli, "error": 1}
            )
        self.assertEqual(self.trace["readings"]["PreviousMawp"]["unit"], "MPa")
        self.record(24, 1000.0, 14)
        self.record(25, 10.0, 14)
        self.assertEqual(
            self.measure()["previousMawpMilliPsi"], {"value": 145038, "error": 1451}
        )

    def test_bounds_contain_the_recorded_interval(self):
        from fractions import Fraction

        from pressure_history_ifc import PSI_PASCALS

        for value, error in ((1000.0, 1.0), (862.5, 0.7), (1034.2, 0.0), (7.0, 6.9)):
            self.record(28, value, 14)
            self.record(29, error, 14)
            got = self.measure()["inspectionPressureMilliPsi"]
            scale = 1000000 / PSI_PASCALS
            low = (Fraction(value) - Fraction(error)) * scale
            high = (Fraction(value) + Fraction(error)) * scale
            self.assertLessEqual(got["value"] - got["error"], low)
            self.assertGreaterEqual(got["value"] + got["error"], high)
            self.assertLess(got["error"] - Fraction(error) * scale, 2)

    def test_unit_must_be_explicit(self):
        self.model.create_entity(
            "IfcUnitAssignment", Units=(self.model[13],)
        )
        self.model[1].UnitsInContext = self.model.by_type("IfcUnitAssignment")[0]
        self.record(24, 150.0, None)
        self.rejected()
        self.record(24, 150.0)
        self.record(25, 0.0, None)
        self.rejected()

    def test_pair_shares_one_unit(self):
        self.record(25, 0.0, 14)
        self.rejected()

    def test_unsupported_units(self):
        cases = (
            ("IfcSIUnit", {"UnitType": "PRESSUREUNIT", "Prefix": "HECTO", "Name": "PASCAL"}),
            ("IfcSIUnit", {"UnitType": "FORCEUNIT", "Name": "NEWTON"}),
            ("IfcSIUnit", {"UnitType": "PRESSUREUNIT", "Name": "NEWTON"}),
            ("IfcContextDependentUnit", {
                "Dimensions": self.model[10], "UnitType": "PRESSUREUNIT", "Name": "psi",
            }),
            ("IfcConversionBasedUnitWithOffset", {
                "Dimensions": self.model[10],
                "UnitType": "PRESSUREUNIT",
                "Name": "psi",
                "ConversionFactor": self.model[12],
                "ConversionOffset": 0.0,
            }),
        )
        for kind, attributes in cases:
            unit = self.model.create_entity(kind, **attributes)
            for number in (24, 25):
                self.model[number].Unit = unit
            self.rejected()

    def test_psi_conversion_is_validated(self):
        def factor(value, kind="IfcPressureMeasure", base=11):
            self.model[12].ValueComponent = self.model.create_entity(kind, value)
            self.model[12].UnitComponent = self.model[base]

        for value, base in (
            (6894.757, 11),
            (6894.7573, 11),
            (6894.757293168361, 11),
            (6.894757293168, 14),
            (0.006894757293168, 15),
        ):
            factor(value, base=base)
            self.assertEqual(
                self.measure()["previousMawpMilliPsi"], {"value": 150000, "error": 0}
            )
        for kind in ("IfcReal", "IfcRatioMeasure"):
            factor(6894.757293168, kind)
            self.measure()
        for value, base in (
            (6894.76, 11),
            (6895.0, 11),
            (6894.0, 11),
            (1.0, 11),
            (6894.757, 14),
            (100000.0, 11),
            (101325.0, 11),
            (-6894.757, 11),
        ):
            factor(value, base=base)
            self.rejected()
        factor(6894.757293168, "IfcLengthMeasure")
        self.rejected()
        factor(6894.757293168)
        self.measure()
        self.model[12].UnitComponent = self.model.create_entity(
            "IfcSIUnit", UnitType="FORCEUNIT", Name="NEWTON"
        )
        self.rejected()

    def test_psi_declaration(self):
        self.model[13].Name = "pound-force per square inch"
        self.measure()
        for name in ("PSI", "psig", "psia", "bar", "", None):
            self.model[13].Name = name
            self.rejected()
        self.model[13].Name = "psi"
        self.model[13].UnitType = "FORCEUNIT"
        self.rejected()
        self.model[13].UnitType = "PRESSUREUNIT"
        self.model[13].Dimensions = self.model.create_entity(
            "IfcDimensionalExponents", 1, 0, 0, 0, 0, 0, 0
        )
        self.rejected()

    def test_malformed_values(self):
        for value in (0.0, -150.0):
            self.record(24, value)
            self.rejected()
        self.record(24, 150.0)
        for error in (-0.5, 150.0, 200.0):
            self.record(25, error)
            self.rejected()
        self.record(25, 0.0)
        for kind, value in (
            ("IfcReal", 150.0),
            ("IfcPositiveLengthMeasure", 150.0),
            ("IfcInteger", 150),
            ("IfcLabel", "150"),
        ):
            self.model[24].NominalValue = self.model.create_entity(kind, value)
            self.rejected()
        self.model[24].NominalValue = None
        self.rejected()

    def test_record_ref(self):
        self.entry["recordRef"] = "PRIVATE-OTHER"
        self.rejected()
        for value in ("", None, 7):
            self.entry["recordRef"] = value
            self.rejected()
        del self.entry["recordRef"]
        self.rejected()
        self.entry["recordRef"] = "PRIVATE-RECORD"
        self.measure()
        self.model[23].NominalValue = self.model.create_entity(
            "IfcLabel", "PRIVATE-RECORD"
        )
        self.rejected()
        self.model[23].NominalValue = self.model.create_entity(
            "IfcIdentifier", "PRIVATE-RECORD"
        )
        self.model[23].Unit = self.model[13]
        self.rejected()
        self.model[23].Unit = None
        self.keep(24, 25)
        self.model[31].HasProperties = self.model[31].HasProperties[1:]
        self.rejected()

    def test_manifest(self):
        for value in (False, None, 1, "true"):
            self.entry["ratingsConfirmed"] = value
            self.rejected()
        del self.entry["ratingsConfirmed"]
        self.rejected()
        self.entry["ratingsConfirmed"] = True
        for extra in (
            "previousMawpMilliPsi",
            "revisedMawpMilliPsi",
            "inspectionPressureMilliPsi",
            "equipmentKind",
            "PreviousMawp",
            "note",
        ):
            self.entry[extra] = {"value": 150000, "error": 0}
            self.rejected()
            del self.entry[extra]
        # A malformed context field is no longer review context, so it is an extra.
        self.entry["scopeConfirmed"] = "yes"
        self.rejected()
        self.entry = [self.entry]
        self.rejected()

    def test_unsupported_properties(self):
        extra = self.model.create_entity(
            "IfcPropertySingleValue",
            Name="DesignPressure",
            NominalValue=self.model.create_entity("IfcPressureMeasure", 150.0),
            Unit=self.model[13],
        )
        self.model[31].HasProperties = (*self.model[31].HasProperties, extra)
        self.rejected()

    def test_repeated_and_shared_properties(self):
        again = self.model.create_entity(
            "IfcPropertySingleValue",
            Name="PreviousMawp",
            NominalValue=self.model.create_entity("IfcPressureMeasure", 160.0),
            Unit=self.model[13],
        )
        properties = self.model[31].HasProperties
        self.model[31].HasProperties = (*properties, again)
        self.rejected()
        self.model[31].HasProperties = properties
        self.measure()
        self.relate("IfcPropertySet", 61, Name="Other", HasProperties=(self.model[24],))
        self.rejected()

    def test_property_kind(self):
        bounded = self.model.create_entity(
            "IfcPropertyBoundedValue",
            Name="PreviousMawp",
            UpperBoundValue=self.model.create_entity("IfcPressureMeasure", 150.0),
            Unit=self.model[13],
        )
        self.model[31].HasProperties = (
            self.model[23], bounded, *self.model[31].HasProperties[2:]
        )
        self.rejected()

    def test_second_rating_set(self):
        other = self.relate(
            "IfcPropertySet",
            61,
            Name="OregonPressureRatings",
            HasProperties=(
                self.model.create_entity(
                    "IfcPropertySingleValue",
                    Name="RecordRef",
                    NominalValue=self.model.create_entity(
                        "IfcIdentifier", "PRIVATE-RECORD"
                    ),
                ),
            ),
        )
        self.relate(
            "IfcRelDefinesByProperties",
            62,
            RelatedObjects=(self.model[22],),
            RelatingPropertyDefinition=other,
        )
        self.rejected()

    def test_missing_rating_set(self):
        self.model[31].Name = "OregonPressureRating"
        self.rejected()
        self.model[31].Name = "OregonPressureRatings"
        self.model[32].RelatedObjects = (self.model[40],)
        self.rejected()

    def test_shared_rating_set(self):
        self.model[32].RelatedObjects = (self.model[22], self.model[40])
        self.rejected()
        self.model[32].RelatedObjects = (self.model[22],)
        self.relate(
            "IfcRelDefinesByProperties",
            62,
            RelatedObjects=(self.model[40],),
            RelatingPropertyDefinition=self.model[31],
        )
        self.rejected()

    def test_competing_occurrence_property(self):
        other = self.relate(
            "IfcPropertySet",
            61,
            Name="Pset_Other",
            HasProperties=(
                self.model.create_entity(
                    "IfcPropertySingleValue",
                    Name="RevisedMawp",
                    NominalValue=self.model.create_entity("IfcPressureMeasure", 99.0),
                    Unit=self.model[13],
                ),
            ),
        )
        link = self.relate(
            "IfcRelDefinesByProperties",
            62,
            RelatedObjects=(self.model[22],),
            RelatingPropertyDefinition=other,
        )
        self.rejected()
        other.HasProperties[0].Name = "NominalCapacity"
        self.measure()
        other.HasProperties[0].Name = "InspectionPressureError"
        self.rejected()
        self.model.remove(link)
        self.measure()

    def test_type_agreement_and_overrides(self):
        kind = self.relate("IfcTankType", 63, PredefinedType="PRESSUREVESSEL")
        link = self.relate(
            "IfcRelDefinesByType",
            64,
            RelatedObjects=(self.model[22],),
            RelatingType=kind,
        )
        self.assertEqual(self.measure()["equipmentKind"], "vessel")
        kind.PredefinedType = "STORAGE"
        self.rejected()
        kind.PredefinedType = "PRESSUREVESSEL"
        default = self.relate(
            "IfcPropertySet",
            65,
            Name="Pset_Defaults",
            HasProperties=(
                self.model.create_entity(
                    "IfcPropertySingleValue",
                    Name="PreviousMawp",
                    NominalValue=self.model.create_entity("IfcPressureMeasure", 99.0),
                    Unit=self.model[13],
                ),
            ),
        )
        kind.HasPropertySets = (default,)
        self.rejected()
        default.HasProperties[0].Name = "Material"
        self.measure()
        default.Name = "OregonPressureRatings"
        self.rejected()
        default.Name = "Pset_Defaults"
        self.model.remove(link)
        self.relate(
            "IfcRelDefinesByType",
            66,
            RelatedObjects=(self.model[22],),
            RelatingType=self.relate("IfcBoilerType", 67, PredefinedType="STEAM"),
        )
        self.rejected()

    def test_identifiers(self):
        self.model[31].GlobalId = VESSEL
        self.rejected()
        self.model[31].GlobalId = "short"
        self.rejected()
        self.model[31].GlobalId = RATINGS
        self.model[32].GlobalId = RATINGS
        self.rejected()

    def test_schema(self):
        import ifcopenshell

        self.model = ifcopenshell.file(schema="IFC4X3")
        tank = self.relate("IfcTank", 22, PredefinedType="PRESSUREVESSEL")
        ratings = self.relate(
            "IfcPropertySet",
            31,
            Name="OregonPressureRatings",
            HasProperties=(
                self.model.create_entity(
                    "IfcPropertySingleValue",
                    Name="RecordRef",
                    NominalValue=self.model.create_entity(
                        "IfcIdentifier", "PRIVATE-RECORD"
                    ),
                ),
            ),
        )
        self.relate(
            "IfcRelDefinesByProperties",
            32,
            RelatedObjects=(tank,),
            RelatingPropertyDefinition=ratings,
        )
        self.rejected()

    def test_integer_literal_is_not_a_measure(self):
        import ifcopenshell

        try:
            self.model = ifcopenshell.file.from_string(
                STEP.replace("IFCPRESSUREMEASURE(150.)", "IFCPRESSUREMEASURE(150)")
            )
        except (RuntimeError, ValueError):
            # Some IFC parsers reject the malformed measure at load time.
            return
        value = self.model[24].NominalValue
        if value is not None and type(value.wrappedValue) is float:
            self.assertEqual(self.measure()["previousMawpMilliPsi"]["value"], 150000)
        else:
            self.rejected()


if __name__ == "__main__":
    unittest.main()
