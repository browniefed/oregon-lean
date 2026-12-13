"""Offline integration tests. Build the Lake libraries and local index first."""

import unittest
from unittest.mock import patch

from diagnostics import textual
from law import query
from parcel import lookup, point

from audit import references, target_key


class Tests(unittest.TestCase):
    def test_local(self):
        b, h = [
            query(dict(action="lookup", place="city/" + place, citation="1.01.010"))["items"][0]
            for place in ["beaverton", "hillsboro"]
        ]
        self.assertNotEqual(b["text"], h["text"])
        self.assertIn("Beaverton", b["text"])
        self.assertEqual(query(dict(action="lookup", citation="PCC 999.999.999"))["items"], [])

    def test_refs(self):
        hits = query(dict(action="references", citation="PCC 29.60.070"))["items"]
        self.assertEqual([r["textMatches"] for r in hits if r["target"] == "PCC 22.20.030"], [0, 0])
        self.assertIn(
            "PCC 29.60.070",
            {
                r["citation"]
                for r in query(dict(action="citedBy", citation="PCC 22.20.030", book="CityCode"))[
                    "items"
                ]
            },
        )
        text = "See 360 Or. 1, 24 C.F.R. § 100.50 and 42 U.S.C. § 3604."
        self.assertEqual(
            {target_key(k, m[1]) for k, m in references("OregonAppeals", text)},
            {"360 Or 1", "24 CFR 100.50", "42 USC 3604"},
        )

    def test_search(self):
        for action in ("search", "definitions"):
            d = query(dict(action=action, term="security deposit", book="Statutes", limit=1))
            self.assertEqual(d["items"][0]["book"], "Statutes")
            self.assertEqual(d["nextOffset"], 1)
        with self.assertRaises(ValueError):
            query(dict(action="lookup", citation="x", limit=10000))
        self.assertTrue(
            any(
                r["event"] == "amended"
                for r in query(dict(action="history", citation="ORS 90.323"))["items"]
            )
        )

    def test_rules(self):
        one = dict(
            citation="A",
            authority="town",
            effect="allow",
            firstDay="2026-01-01",
            endExclusive=None,
            applies=True,
            exceptionApplies=False,
            precedenceChecked=True,
            displacedBy=None,
        )
        two = dict(one, citation="B", authority="state", effect="deny", endExclusive="2026-02-01")

        def run(a, b, day="2026-01-01"):
            return query(dict(action="resolve", rules=[a, b], day=day))["result"]

        self.assertEqual(run(one, two), "conflictingAuthorities")
        self.assertEqual(run(one, two, "2026-02-01"), "permitted")
        self.assertEqual(run(one, dict(two, applies=None)), "insufficientInformation")
        self.assertEqual(run(one, dict(two, exceptionApplies=True)), "permitted")
        self.assertEqual(run(dict(one, displacedBy="B"), two), "prohibited")
        self.assertEqual(run(dict(one, precedenceChecked=False), two), "insufficientInformation")
        self.assertEqual(run(one, dict(two, effect="unsupported")), "requiresLegalReview")
        self.assertIsNone(
            query(dict(action="fairHousing", requiresOrPermits=True, discriminatory=None))[
                "displacedForThisAction"
            ]
        )

    def test_portland(self):
        p = dict(
            zone="R5",
            lotSqFt=5000,
            units=3,
            footprintSqFt=2250,
            heightIn=360,
            frontIn=120,
            sideIn=60,
            rearIn=60,
            garageIn=None,
            qualifyingFrontage=True,
        )
        r = query(dict(action="portland", proposal=p))
        self.assertEqual(r["coverageFortiethsSqFt"], 90000)
        self.assertEqual(r["checks"][1]["result"], "conditionallyPermitted")
        self.assertEqual(r["checks"][-1]["result"], "requiresLegalReview")
        self.assertEqual(
            query(dict(action="portland", proposal=dict(p, footprintSqFt=2251)))["checks"][1][
                "result"
            ],
            "requiresLegalReview",
        )

    def test_review(self):
        hits = lambda text: [k for k, _, _ in textual(dict(text=text))]
        self.assertEqual(hits("At least 10 days but not more than 5 days."), ["inverted_bounds"])
        self.assertEqual(hits("At least 10 days but not more than 5 months."), [])
        self.assertEqual(hits("“Road” means “road”."), ["circular_definition"])

    def test_gis(self):
        with self.assertRaises(ValueError):
            query(dict(action="parcel", address="100"))
        with self.assertRaises(ValueError):
            point(200, 44)
        with patch(
            "parcel.query",
            return_value=[
                dict(attributes=dict(SITEADDR="ONE")),
                dict(attributes=dict(SITEADDR="ONE")),
            ],
        ):
            self.assertEqual(lookup(address="ONE")["status"], "ambiguous")
        with patch("parcel.query", side_effect=ValueError()):
            self.assertEqual(point(-122, 45)["layers"]["zoning"]["status"], "unavailable")
