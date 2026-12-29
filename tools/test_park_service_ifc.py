"""Exercise fixed lot service ratings with IFC4 occurrence evidence."""

import importlib.util
import unittest

if __package__:
    from .park_service_ifc import service_current
else:
    from park_service_ifc import service_current


STEP = """ISO-10303-21;
HEADER;
FILE_DESCRIPTION(('ViewDefinition [DesignTransferView]'),'2;1');
FILE_NAME('service.ifc','2026-12-28T00:00:00',('Oregon Lean'),('Oregon Lean'),'Oregon Lean','Oregon Lean','');
FILE_SCHEMA(('IFC4'));
ENDSEC;
DATA;
#1=IFCPROTECTIVEDEVICE('0000000000000000000001',$,$,$,$,$,$,$,.CIRCUITBREAKER.);
#2=IFCSITE('0000000000000000000002',$,$,$,$,$,$,$,.ELEMENT.,$,$,$,$,$);
#3=IFCRELCONTAINEDINSPATIALSTRUCTURE('0000000000000000000003',$,$,$,(#1),#2);
#4=IFCPROJECT('0000000000000000000004',$,$,$,$,$,$,$,#5);
#5=IFCUNITASSIGNMENT((#6,#7));
#6=IFCSIUNIT(*,.ELECTRICCURRENTUNIT.,$,.AMPERE.);
#7=IFCSIUNIT(*,.LENGTHUNIT.,$,.METRE.);
#8=IFCPROPERTYSET('0000000000000000000008',$,'Pset_ElectricalDeviceCommon',$,(#9));
#9=IFCPROPERTYSINGLEVALUE('RatedCurrent',$,IFCELECTRICCURRENTMEASURE(125.),$);
#10=IFCRELDEFINESBYPROPERTIES('0000000000000000000010',$,$,$,(#1),#8);
#11=IFCPROPERTYSET('0000000000000000000011',$,'Other',$,(#12));
#12=IFCPROPERTYSINGLEVALUE('Reference',$,IFCLABEL('Main'),$);
ENDSEC;
END-ISO-10303-21;
"""


@unittest.skipUnless(
    importlib.util.find_spec("ifcopenshell"), "optional IFC dependency"
)
class ParkService(unittest.TestCase):
    def setUp(self):
        import ifcopenshell

        self.model = ifcopenshell.file.from_string(STEP)
        self.entry = {
            "lot": self.model[2].GlobalId,
            "fixedServiceRatingConfirmed": True,
        }

    def rejected(self, product):
        trace = {}
        with self.assertRaises(ValueError) as error:
            service_current(product, self.entry, trace)
        self.assertEqual(trace, {})
        self.assertNotIn(self.model[1].GlobalId, str(error.exception))
        self.assertNotIn(self.model[2].GlobalId, str(error.exception))

    def test_whole_amperes_and_private_trace(self):
        model = self.model
        trace = {"existing": True}
        for amps in (1, 63, 125, 400):
            model[9].NominalValue = model.create_entity(
                "IfcElectricCurrentMeasure", amps
            )
            result = service_current(model[1], self.entry, trace)
            self.assertIs(type(result), int)
            self.assertEqual(result, amps)
            self.assertEqual(
                trace,
                {
                    "existing": True,
                    "ratingSource": "Pset_ElectricalDeviceCommon.RatedCurrent",
                    "ratingUnit": "AMPERE",
                    "ratedAmps": amps,
                },
            )

    def test_confirmation_and_lot_required(self):
        for key, values in (
            ("fixedServiceRatingConfirmed", (1, False, None, "true")),
            ("lot", ("", "other", None, True)),
        ):
            original = self.entry.pop(key)
            self.rejected(self.model[1])
            for value in values:
                self.entry[key] = value
                self.rejected(self.model[1])
            self.entry[key] = original

    def test_direct_unique_site(self):
        model = self.model
        building = model.create_entity("IfcBuilding", GlobalId=model[2].GlobalId)
        model[3].RelatingStructure = building
        self.rejected(model[1])
        model[3].RelatingStructure = model[2]
        duplicate = model.create_entity("IfcSite", GlobalId=model[2].GlobalId)
        self.rejected(model[1])
        duplicate.GlobalId = "0000000000000000000013"
        other = model.create_entity(
            "IfcRelContainedInSpatialStructure",
            RelatedElements=[model[1]],
            RelatingStructure=duplicate,
        )
        self.rejected(model[1])
        model.remove(other)
        model.remove(model[3])
        self.rejected(model[1])

    def test_breaker_occurrence_only(self):
        import ifcopenshell

        model = self.model
        self.rejected(None)
        self.rejected(model[2])
        newer = ifcopenshell.file(schema="IFC4X3")
        self.rejected(
            newer.create_entity("IfcProtectiveDevice", PredefinedType="CIRCUITBREAKER")
        )
        for kind in (None, "FUSEDISCONNECTOR", "USERDEFINED", "NOTDEFINED"):
            model[1].PredefinedType = kind
            self.rejected(model[1])
        model[1].PredefinedType = "CIRCUITBREAKER"
        kind = model.create_entity(
            "IfcProtectiveDeviceType", HasPropertySets=[model[8]]
        )
        model.create_entity(
            "IfcRelDefinesByType", RelatedObjects=[model[1]], RelatingType=kind
        )
        self.rejected(model[1])
        model.remove(model[10])
        self.rejected(model[1])

    def test_trip_unit(self):
        model = self.model
        trip = model.create_entity("IfcProtectiveDeviceTrippingUnit")
        link = model.create_entity(
            "IfcRelNests", RelatingObject=model[1], RelatedObjects=[trip]
        )
        self.rejected(model[1])
        model.remove(link)
        model.create_entity(
            "IfcRelFlowControlElements",
            RelatingFlowElement=model[1],
            RelatedControlElements=[trip],
        )
        self.rejected(model[1])

    def test_project_amperes_only(self):
        model = self.model
        for unit in (model[6], model[7]):
            model[9].Unit = unit
            self.rejected(model[1])
        model[9].Unit = None
        for prefix in ("KILO", "MILLI"):
            model[6].Prefix = prefix
            self.rejected(model[1])
        model[6].Prefix = None
        model[6].Name = "VOLT"
        self.rejected(model[1])
        model[6].Name = "AMPERE"
        other = model.create_entity(
            "IfcSIUnit", UnitType="ELECTRICCURRENTUNIT", Name="AMPERE"
        )
        for units in ([model[7]], [model[6], other]):
            model[5].Units = units
            self.rejected(model[1])
        model[5].Units = [model[6]]
        model.create_entity("IfcProject", UnitsInContext=model[5])
        self.rejected(model[1])

    def test_measure_and_sign(self):
        model = self.model
        for value in (
            None,
            model.create_entity("IfcLabel", "125"),
            model.create_entity("IfcInteger", 125),
            model.create_entity("IfcReal", 125.0),
            model.create_entity("IfcElectricVoltageMeasure", 125.0),
            *(
                model.create_entity("IfcElectricCurrentMeasure", a)
                for a in (0, -1, 0.5, 125.0000000001, 2**53)
            ),
        ):
            with self.subTest(value=value):
                model[9].NominalValue = value
                self.rejected(model[1])

    def test_missing_and_duplicate_rating(self):
        model = self.model
        model[8].Name = "Other"
        self.rejected(model[1])
        model[8].Name = "Pset_ElectricalDeviceCommon"
        for props in ([model[12]], [model[9], model[9]]):
            model[8].HasProperties = props
            self.rejected(model[1])
        model[8].HasProperties = [model[9], model[12]]
        for name in ("RatedCurrent", "rated current ", "LongTimeCurrentSetValue"):
            model[12].Name = name
            self.rejected(model[1])

    def test_grouped_sets_and_competing_evidence(self):
        import ifcopenshell

        model = ifcopenshell.file.from_string(
            STEP.replace("(#1),#8", "(#1),IFCPROPERTYSETDEFINITIONSET((#8,#11))")
        )
        self.assertEqual(service_current(model[1], self.entry, {}), 125)
        for name in (
            "Pset_ElectricalDeviceCommon",
            "pset_electricaldevicecommon ",
            "Pset_ProtectiveDeviceOccurrence",
        ):
            model[11].Name = name
            self.rejected(model[1])
        model[11].Name = "Other"
        for name in (
            "RatedCurrent",
            "TripSetting",
            "NominalCurrents",
            "Adjustable",
            "ServiceCapacity",
        ):
            model[12].Name = name
            self.rejected(model[1])
        model[12].Name = "Reference"
        model[12].NominalValue = model[9].NominalValue
        self.rejected(model[1])

    def test_nested_property_and_quantity(self):
        model = self.model
        group = model.create_entity(
            "IfcComplexProperty",
            Name="Info",
            UsageName="Panel",
            HasProperties=[model[12]],
        )
        model[8].HasProperties = [model[9], group]
        self.assertEqual(service_current(model[1], self.entry, {}), 125)
        model[12].Name = "InstantaneousCurrentSetValue"
        self.rejected(model[1])
        model[12].Name = "Reference"
        group.HasProperties = [
            model.create_entity(
                "IfcPropertyListValue",
                Name="Options",
                ListValues=[model[9].NominalValue],
            )
        ]
        self.rejected(model[1])
        model[8].HasProperties = [model[9]]
        quantity = model.create_entity(
            "IfcQuantityCount", Name="RatedCurrent", CountValue=125.0
        )
        schedule = model.create_entity("IfcElementQuantity", Quantities=[quantity])
        model.create_entity(
            "IfcRelDefinesByProperties",
            RelatedObjects=[model[1]],
            RelatingPropertyDefinition=schedule,
        )
        self.rejected(model[1])


if __name__ == "__main__":
    unittest.main()
