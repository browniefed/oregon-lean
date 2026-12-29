"""IFC4 occurrence fixtures for reviewed building cost schedules."""

import importlib.util
import unittest
from copy import deepcopy

if __package__:
    from .access_cost_ifc import travel_costs
else:
    from access_cost_ifc import travel_costs


def guid(number):
    return f"{number:022d}"


def cost_item(n, role, dollars, building=10):
    return f"""#{n}=IFCCOSTITEM('{guid(n)}',$,'{role}',$,$,$,$,(#{n + 1}),$);
#{n + 1}=IFCCOSTVALUE($,$,IFCMONETARYMEASURE({dollars}),$,$,$,$,$,$,$);
#{n + 2}=IFCRELASSIGNSTOCONTROL('{guid(n + 2)}',$,$,$,(#{building}),$,#{n});
"""


ENTRY = {
    "costScheduleConfirmed": True,
    "costItems": {
        "currentCents": guid(20),
        "pathCents": guid(30),
        "claimedBasisCents": guid(40),
    },
}
STEP = f"""ISO-10303-21;
HEADER;
FILE_DESCRIPTION(('ViewDefinition [DesignTransferView]'),'2;1');
FILE_NAME('cost.ifc','2026-12-28T00:00:00',('Oregon Lean'),('Oregon Lean'),'Oregon Lean','Oregon Lean','');
FILE_SCHEMA(('IFC4'));
ENDSEC;
DATA;
#1=IFCPROJECT('{guid(1)}',$,'Cost review',$,$,$,$,(#2),#3);
#2=IFCGEOMETRICREPRESENTATIONCONTEXT($,'Model',3,1.E-6,#4,$);
#3=IFCUNITASSIGNMENT((#5,#7));
#4=IFCAXIS2PLACEMENT3D(#6,$,$);
#5=IFCSIUNIT(*,.LENGTHUNIT.,.MILLI.,.METRE.);
#6=IFCCARTESIANPOINT((0.,0.,0.));
#7=IFCMONETARYUNIT('USD');
#10=IFCBUILDING('{guid(10)}',$,'Building',$,$,$,$,$,.ELEMENT.,$,$,$);
#11=IFCRELAGGREGATES('{guid(11)}',$,$,$,#1,(#10));
{cost_item(20, "currentCents", "123456.78")}
{cost_item(30, "pathCents", "0.29")}
{cost_item(40, "claimedBasisCents", "0.")}
ENDSEC;
END-ISO-10303-21;
"""


@unittest.skipUnless(
    importlib.util.find_spec("ifcopenshell"), "optional IFC dependency"
)
class AccessCost(unittest.TestCase):
    def setUp(self):
        import ifcopenshell

        ifcopenshell.get_log()
        self.model = ifcopenshell.file.from_string(STEP)
        self.assertFalse(ifcopenshell.get_log())
        self.entry = deepcopy(ENTRY)
        self.trace = {"existing": True}

    def read(self):
        return travel_costs(self.model[10], self.entry, self.trace)

    def rejected(self):
        before = deepcopy(self.trace)
        with self.assertRaises(ValueError) as error:
            self.read()
        self.assertEqual(self.trace, before)
        self.assertNotIn(guid(20), str(error.exception))
        self.assertNotIn("123456.78", str(error.exception))

    def test_schema(self):
        import ifcopenshell.validate

        logger = ifcopenshell.validate.json_logger()
        ifcopenshell.validate.validate(
            self.model, logger, express_rules=bool(importlib.util.find_spec("pytest"))
        )
        self.assertEqual(logger.statements, [])

    def test_exact_decimal_cents_and_trace(self):
        costs = self.read()
        self.assertEqual(
            costs, {"currentCents": 12345678, "pathCents": 29, "claimedBasisCents": 0}
        )
        self.assertTrue(all(type(value) is int for value in costs.values()))
        self.assertEqual(
            self.trace,
            {"existing": True, "costCurrency": "USD", "costItems": ENTRY["costItems"]},
        )
        self.assertEqual(self.entry, ENTRY)

    def test_optional_prior_must_match_inventory(self):
        import ifcopenshell

        self.entry["costItems"]["priorCents"] = guid(50)
        self.rejected()
        extra = cost_item(50, "priorCents", "17.01")
        self.model = ifcopenshell.file.from_string(
            STEP.replace("ENDSEC;\nEND-", extra + "ENDSEC;\nEND-")
        )
        self.assertEqual(self.read()["priorCents"], 1701)
        del self.entry["costItems"]["priorCents"]
        self.rejected()
        for name in ("currentCents", "other"):
            self.model[50].Name = name
            self.rejected()

    def test_another_building_has_its_own_inventory(self):
        model = self.model
        other = model.create_entity("IfcBuilding", GlobalId=guid(60))
        item = model.create_entity(
            "IfcCostItem", GlobalId=guid(70), Name="currentCents"
        )
        model.create_entity(
            "IfcRelAssignsToControl", RelatedObjects=[other], RelatingControl=item
        )
        self.assertEqual(self.read()["currentCents"], 12345678)
        self.entry["costItems"]["currentCents"] = item.GlobalId
        self.rejected()

    def test_review_and_roles(self):
        del self.entry["costScheduleConfirmed"]
        self.rejected()
        for value in (False, 1, "true", None):
            self.entry["costScheduleConfirmed"] = value
            self.rejected()
        self.entry["costScheduleConfirmed"] = True
        for items in (None, [], {}, {"other": guid(40)}, {"currentCents": guid(20)}):
            self.entry["costItems"] = items
            self.rejected()
        for key, value in (
            ("other", guid(50)),
            ("pathCents", guid(20)),
            ("pathCents", guid(1)),
            ("pathCents", "unknown"),
            ("priorCents", []),
        ):
            self.entry["costItems"] = {**ENTRY["costItems"], key: value}
            self.rejected()
        self.entry = dict(ENTRY, currentCents=10)
        self.rejected()

    def test_subject_and_global_ids(self):
        model = self.model
        for subject in (None, model[1], model[20]):
            with self.assertRaises(ValueError):
                travel_costs(subject, self.entry, self.trace)
        for name in (None, "pathCents", "CurrentCents"):
            model[20].Name = name
            self.rejected()
        model[20].Name = "currentCents"
        model[20].GlobalId = self.entry["costItems"]["currentCents"] = "invalid"
        self.rejected()
        model[20].GlobalId = self.entry["costItems"]["currentCents"] = guid(20)
        duplicate = model.create_entity("IfcSite", GlobalId=guid(20))
        self.rejected()
        duplicate.GlobalId = guid(10)
        self.rejected()

    def test_assignment_is_unique_direct_and_exclusive(self):
        model = self.model
        other = model.create_entity("IfcBuilding", GlobalId=guid(60))
        for subjects in ([other], [model[10], other], [model[10], model[10]]):
            model[22].RelatedObjects = subjects
            self.rejected()
        model[22].RelatedObjects = [model[10]]
        extra = model.create_entity(
            "IfcRelAssignsToControl", RelatedObjects=[other], RelatingControl=model[20]
        )
        self.rejected()
        extra.RelatedObjects = [model[10]]
        self.rejected()
        model.remove(extra)
        model.remove(model[22])
        self.rejected()

    def test_project_currency(self):
        model = self.model
        for currency in ("EUR", "usd", ""):
            model[7].Currency = currency
            self.rejected()
        model[7].Currency = "USD"
        other = model.create_entity("IfcMonetaryUnit", Currency="USD")
        for units in ([model[5]], [model[7], other]):
            model[3].Units = units
            self.rejected()
        model[3].Units = [model[7]]
        model.create_entity("IfcProject", UnitsInContext=model[3])
        self.rejected()

    def test_only_whole_nonnegative_monetary_cents(self):
        model = self.model
        for amount in (
            None,
            model.create_entity("IfcReal", 1.0),
            model.create_entity("IfcInteger", 1),
            model.create_entity("IfcMeasureWithUnit", UnitComponent=model[7]),
            *(
                model.create_entity("IfcMonetaryMeasure", n)
                for n in (-0.01, 0.001, 1.005, 1.0000000000000002, 2**46)
            ),
        ):
            with self.subTest(amount=amount):
                model[41].AppliedValue = amount
                self.rejected()

    def test_no_arithmetic_or_qualifications(self):
        model = self.model
        for field, value in (
            ("UnitBasis", model.create_entity("IfcMeasureWithUnit")),
            ("ApplicableDate", "2026-12-28"),
            ("FixedUntilDate", "2027-01-01"),
            ("Category", "*"),
            ("Condition", "estimate"),
            ("ArithmeticOperator", "ADD"),
            ("Components", [model[31]]),
        ):
            with self.subTest(field=field):
                setattr(model[21], field, value)
                self.rejected()
                setattr(model[21], field, None)

    def test_lump_sum_occurrence_only(self):
        model = self.model
        item = model[20]
        for values in (None, [], [model[21], model[31]]):
            item.CostValues = values
            self.rejected()
        item.CostValues = [model[21]]
        item.CostQuantities = [model.create_entity("IfcQuantityCount", CountValue=1.0)]
        self.rejected()
        item.CostQuantities = None
        for relation in ("IfcRelNests", "IfcRelAggregates", "IfcRelDefinesByObject"):
            link = model.create_entity(
                relation, RelatingObject=item, RelatedObjects=[model[30]]
            )
            self.rejected()
            model.remove(link)
        model.create_entity(
            "IfcRelDefinesByType",
            RelatedObjects=[item],
            RelatingType=model.create_entity("IfcTypeObject"),
        )
        self.rejected()


if __name__ == "__main__":
    unittest.main()
