"""Regressions for version evidence, local scope, legal screens and update deltas."""

import unittest
from unittest.mock import patch

from definitions import trace
from events import extract
from law import query
from refresh import delta, identity, inventory
from reporter_leads import one_digit


class Extensions(unittest.TestCase):
    def test_exceptions(self):
        facts = dict(
            localDwellingRentControl=True,
            lowIncomeContract=False,
            qualifyingConversion=False,
            disasterLoss=True,
            temporary=True,
            supplyRestored=False,
        )

        def check(**values):
            return query(dict(action="rentControl", facts=dict(facts, **values)))["result"]

        self.assertEqual(check(), "conditionallyPermitted")
        self.assertEqual(check(supplyRestored=True), "prohibited")
        self.assertEqual(check(supplyRestored=None), "insufficientInformation")
        self.assertEqual(check(qualifyingConversion=True), "requiresLegalReview")

    def test_operative(self):
        q = dict(action="commencement", chapter="Or Laws 2025 c.387")
        self.assertEqual(query(dict(q, day="2025-08-31"))["status"], "before_effective_date")
        self.assertEqual(query(dict(q, day="2025-09-01"))["status"], "effective_date_reached")
        for ch in ("Or Laws 2025S1 c.1", "Or Laws 2009 c.634"):
            flagged = query(dict(q, chapter=ch, day="2026-12-01"))
            self.assertEqual(flagged["status"], "unknown")
            self.assertTrue(flagged["review"])
        self.assertFalse(list(extract("Effective date February 31, 2025")))
        self.assertFalse(list(extract("This agreement has an effective date January 1, 2025")))

    def test_windows(self):
        a = dict(citation="A", earliest=5, latest=10)
        b = dict(citation="B", earliest=10, latest=11)
        run = lambda r: query(dict(action="windows", a=a, b=r))
        self.assertFalse(run(b)["incompatible"])
        self.assertTrue(run(dict(b, earliest=11))["incompatible"])
        self.assertTrue(run(dict(b, earliest=12))["emptySecond"])

    def test_pending(self):
        rule = dict(
            citation="Example",
            authority="city",
            firstDay="2026-01-01",
            endExclusive=None,
            applies=True,
            exceptionApplies=False,
            displacedBy=None,
            precedenceChecked=True,
            effect="allow",
        )
        version = dict(rule=rule, enacted=True, grandfathered=False, reliesOn=["Example 2"])

        def result(**changes):
            return query(dict(action="asOf", day="2026-01-01", versions=[dict(version, **changes)]))

        self.assertEqual(result()["result"], "permitted")
        self.assertEqual(result(enacted=False)["result"], "insufficientInformation")
        self.assertEqual(result(grandfathered=True)["result"], "insufficientInformation")
        self.assertEqual(result(reliesOn=["Example"])["result"], "insufficientInformation")

        def dep(status):
            link = dict(relation="delegation", citation="Example 2", satisfied=status)
            return query(dict(action="dependent", day="2026-01-01", version=version, links=[link]))[
                "result"
            ]

        self.assertEqual(dep(None), "requiresLegalReview")
        self.assertEqual(dep(True), "permitted")

    def test_archive(self):
        result = query(
            dict(action="historicalSection", place="county/deschutes", number="18.04.010")
        )
        self.assertIn("Deschutes County Zoning Ordinance", result["items"][0]["text"])
        self.assertEqual(result["items"][0]["edition"], "2008-02")
        self.assertTrue(query(dict(action="term", term="Tenant", citation="ORS 90.100"))["items"])

    def test_cycle(self):
        k = ("shared", "ORS 1.001", "tenant")
        index = {
            k: [dict(book="Statutes", target="ORS 1.002")],
            ("shared", "ORS 1.002", "tenant"): [dict(book="Statutes", target="ORS 1.001")],
        }
        self.assertEqual(trace(index, k), "cycle_candidate")
        self.assertEqual(trace({}, k), "definition_not_located")

    def test_volume(self):
        self.assertTrue(one_digit("15", "115"))
        self.assertTrue(one_digit("119", "115"))
        self.assertFalse(one_digit("115", "115"))
        self.assertFalse(one_digit("51", "115"))

    def test_change(self):
        row = dict(citation="PCC 1", text="A", source="url")
        diff = list(
            delta(
                "CityCode",
                inventory([row]),
                inventory([dict(row, text="B"), dict(row, citation="PCC 2")]),
            )
        )
        self.assertEqual([r["change"] for r in diff], ["edited", "added"])
        self.assertEqual(
            list(delta("CityCode", inventory([row]), inventory([])))[0]["change"], "removed"
        )
        old = dict(book="Statutes", source="ORS 1.001", target="ORS 2.001", source_url="url")
        self.assertEqual(identity(old), identity(dict(old, record_offset=1)))
        self.assertNotEqual(identity(old), identity(dict(old, target="ORS 3.001")))

    def test_ambiguous_site(self):
        with patch(
            "parcel.lookup",
            return_value=dict(
                status="review",
                layers=dict(
                    zoning=dict(features=[dict(ZONE="R5", UNINC="N"), dict(ZONE="R7", UNINC="N")])
                ),
            ),
        ):
            result = query(
                dict(
                    action="site",
                    live=True,
                    location=dict(parcel="X"),
                    confirmedPortlandZone="R5",
                    proposal=dict(zone="R5"),
                )
            )
            self.assertEqual(result["checks"], [])


if __name__ == "__main__":
    unittest.main()
