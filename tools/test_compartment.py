"""Public JSON checks for adult wheelchair compartment size under ADA §604.8.1.1."""

import json
import unittest

from law import query

WIDTH, DEPTH = "adaCompartmentWidth", "adaCompartmentDepth"
MET, FAIL = "conditionMet", "conditionFailed"
MISSING, REVIEW = "missingEvidence", "requiresReview"


def reading(value, error=0):
    return {"value": value, "error": error}


def fact(rule, **review):
    return {
        "rule": rule,
        "subject": "PRIVATE-SUBJECT",
        "evidenceRef": "PRIVATE-EVIDENCE",
        "edition": "2010 ADA",
        "unit": "determination",
        "scopeConfirmed": True,
        "exceptionsCleared": True,
        "coverageConfirmed": True,
        "accessibleToiletReview": {
            "recordRef": "PRIVATE-RECORD",
            "recordConfirmed": True,
            "inventoryConfirmed": True,
            "adultWheelchair": True,
            "exceptionOrAlternate": False,
            "wheelchairCompartment": True,
            "unitBasis": "US",
            **review,
        },
    }


class Compartment(unittest.TestCase):
    def check_cases(self, cases):
        facts = [f for f, _ in cases]
        rows = query({"action": "building", "facts": facts})["findings"]
        self.assertEqual(len(rows), len(cases))
        for (f, expected), row in zip(cases, rows):
            with self.subTest(fact=f):
                self.assertEqual(row["status"], expected, row.get("reason"))

    def test_closed_minima(self):
        cases = []
        # DOJ p. 169 gives separate inch and metric minima.
        for basis, width, wall, floor in (
            ("US", 60 * 25400, 56 * 25400, 59 * 25400),
            ("SI", 1525000, 1420000, 1500000),
        ):
            for rule, field, limit, extra in (
                (WIDTH, "compartmentWidthUm", width, {}),
                (DEPTH, "compartmentDepthUm", wall, {"mounting": "wallHung"}),
                (DEPTH, "compartmentDepthUm", floor, {"mounting": "floorMounted"}),
            ):
                for delta, error, expected in (
                    (-2, 1, FAIL),
                    (-1, 0, FAIL),
                    (-1, 1, REVIEW),
                    (0, 0, MET),
                    (0, 1, REVIEW),
                    (1, 1, MET),
                    (1, 0, MET),
                ):
                    record = {field: reading(limit + delta, error), **extra}
                    cases.append((fact(rule, unitBasis=basis, **record), expected))
        self.check_cases(cases)

    def test_use_inspection_and_coverage(self):
        cases = []
        for rule in (WIDTH, DEPTH):
            record = {
                "compartmentWidthUm": reading(1600000),
                "compartmentDepthUm": reading(1600000),
                "mounting": "floorMounted",
            }
            base = fact(rule, **record)
            cases.append((base, MET))
            for key in (
                "accessibleToiletReview",
                "coverageConfirmed",
                "scopeConfirmed",
                "exceptionsCleared",
                "edition",
                "evidenceRef",
                "unit",
            ):
                cases.append(({k: v for k, v in base.items() if k != key}, MISSING))
            cases.append((dict(base, coverageConfirmed=False), MISSING))
            cases.append((dict(base, exceptionsCleared=False), REVIEW))
            cases.append((dict(base, subject=" "), MISSING))
            for key in (
                "recordRef",
                "recordConfirmed",
                "inventoryConfirmed",
                "unitBasis",
                "adultWheelchair",
                "exceptionOrAlternate",
                "wheelchairCompartment",
            ):
                f = fact(rule, **record)
                del f["accessibleToiletReview"][key]
                cases.append((f, MISSING))
            for changes, expected in (
                ({"recordRef": " "}, MISSING),
                ({"recordConfirmed": False}, MISSING),
                ({"inventoryConfirmed": False}, MISSING),
                ({"unitBasis": "unknown"}, REVIEW),
                ({"adultWheelchair": False}, REVIEW),
                ({"wheelchairCompartment": False}, REVIEW),
                ({"exceptionOrAlternate": True}, REVIEW),
                ({"mounting": "unknown"}, MET if rule == WIDTH else REVIEW),
            ):
                cases.append((fact(rule, **dict(record, **changes)), expected))
            del record["mounting"]
            cases.append((fact(rule, **record), MET if rule == WIDTH else MISSING))
        self.check_cases(cases)

    def test_fixture_clearance_cannot_supply_compartment_readings(self):
        clearance = {
            "clearanceWidthUm": reading(1600000),
            "clearanceDepthUm": reading(1600000),
            "mounting": "wallHung",
        }
        self.check_cases(
            [
                (fact("adaToiletClearance", **clearance), MET),
                (
                    fact(WIDTH, **clearance, compartmentDepthUm=reading(1600000)),
                    MISSING,
                ),
                (
                    fact(DEPTH, **clearance, compartmentWidthUm=reading(1600000)),
                    MISSING,
                ),
            ]
        )

    def test_provision_and_example(self):
        result = query(
            {"action": "buildingInventory", "rule": DEPTH, "prefix": "604.8.1.1"}
        )
        heading, figure = result["locators"]
        self.assertEqual((heading["page"], heading["rules"]), (169, [WIDTH, DEPTH]))
        self.assertEqual((figure["page"], figure["rules"]), (170, []))
        self.assertEqual([row["rule"] for row in result["checks"]], [DEPTH])
        (example,) = result["ifcExamples"]
        self.assertEqual(example["model"], "compartment-geometry.ifc")
        self.assertEqual(example["outcomes"], [MET, FAIL])

    def test_public_exports(self):
        facts = [
            fact(WIDTH, compartmentWidthUm=reading(1524123, 11), mounting="PRIVATE"),
            fact(
                DEPTH, compartmentDepthUm=reading(1456789, 22), mounting="floorMounted"
            ),
            fact(DEPTH, compartmentDepthUm=reading(1600000), mounting="PRIVATE"),
            fact(WIDTH, unitBasis="PRIVATE", compartmentWidthUm=reading(1600000)),
            fact(DEPTH, mounting="wallHung"),
        ]
        for action in ("buildingReport", "buildingNotice"):
            with self.subTest(action=action):
                report = query({"action": action, "facts": facts})
                rows = report["findings"]
                self.assertEqual([r["rule"] for r in rows], [f["rule"] for f in facts])
                self.assertEqual(
                    [r["status"] for r in rows], [MET, FAIL, REVIEW, REVIEW, MISSING]
                )
                self.assertEqual({r["citation"] for r in rows}, {"604.8.1.1"})
                encoded = json.dumps(report, ensure_ascii=False)
                for hidden in (
                    "PRIVATE",
                    "recordRef",
                    "evidenceRef",
                    "accessibleToiletReview",
                    "1600000",
                ):
                    self.assertNotIn(hidden, encoded)
                if action == "buildingNotice":
                    self.assertNotRegex(
                        encoded, r"1524\.?123|1456\.?789|comparisons|unitBasis|±| mm"
                    )
                else:
                    self.assertEqual(rows[1]["target"], "1498.622 mm")
                    self.assertEqual(rows[1]["change"], "Increase by 41.833 mm")
                    self.assertNotIn("target", rows[0])
                    for row, key, minimum in (
                        (rows[0], "compartmentWidthUm", 1524000),
                        (rows[1], "compartmentDepthUm", 1498600),
                    ):
                        self.assertEqual(set(row["comparisons"]), {key})
                        comparison = row["comparisons"][key]
                        self.assertEqual(comparison["minimum"], minimum)
                        self.assertEqual(
                            comparison["reading"],
                            facts[row["item"] - 1]["accessibleToiletReview"][key],
                        )
