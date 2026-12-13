"""Cross-edition, jurisdiction, geometry and dependency regressions. No network."""

import csv
import json
import unittest
from collections import Counter
from pathlib import Path
from unittest.mock import patch

from events import special_dates
from law import query
from lineage import number_paths
from parcel import LOT_FIELDS, oregon_parcel
from pdftext import digest
from refresh import chapters, delta, inventory, validate_statutes, zoning_jobs


def version(key, effect="allow", depends=(), **overrides):
    rule = dict(
        citation=key,
        authority="example",
        effect=effect,
        firstDay="2020-01-01",
        endExclusive=None,
        applies=True,
        exceptionApplies=False,
        precedenceChecked=True,
        displacedBy=None,
    )
    return dict(
        rule=dict(rule, **overrides), enacted=True, grandfathered=False, reliesOn=list(depends)
    )


def evidence(subject, citation, verified=True):
    return dict(
        subject=subject, link=dict(relation="delegation", citation=citation, satisfied=verified)
    )


def review(versions, links=()):
    return query(
        dict(action="authorityReview", day="2026-01-01", versions=versions, evidence=links)
    )["result"]


class AuthorityTests(unittest.TestCase):
    def test_graph(self):
        a = version("A", depends=["B"])
        b = version("B", depends=["A"])
        ab = evidence("A", "B")
        self.assertEqual(review([a]), "requiresLegalReview")
        self.assertEqual(review([a], [ab]), "permitted")
        self.assertEqual(review([a], [ab, evidence("A", "B", None)]), "requiresLegalReview")
        self.assertEqual(review([a], [evidence("C", "B")]), "requiresLegalReview")
        self.assertEqual(review([a, b], [ab, evidence("B", "A")]), "requiresLegalReview")
        self.assertEqual(
            review([a, version("B", endExclusive="2026-01-01")], [ab]), "requiresLegalReview"
        )
        self.assertEqual(review([a, version("B")], [ab]), "permitted")

    def test_precedence(self):
        grant = version("A")
        deny = version("B", "deny")
        overridden = version("B", "deny", displacedBy="A")
        self.assertEqual(review([grant, deny]), "conflictingAuthorities")
        self.assertEqual(review([grant, overridden]), "permitted")
        self.assertEqual(review([version("C"), overridden]), "requiresLegalReview")
        self.assertEqual(review([grant, grant]), "requiresLegalReview")
        self.assertEqual(review([grant, version("A", endExclusive="2026-01-01")]), "permitted")
        self.assertEqual(
            review([grant, version("B", "deny", exceptionApplies=None)]), "requiresLegalReview"
        )

    def test_constraints(self):
        def w(a, b):
            return dict(citation="test", earliest=a, latest=b)

        q = dict(action="constraintSet", base=[w(0, 10), w(7, 15)], exception=[w(0, 7)])
        self.assertEqual(query(q)["witness"], 7)
        self.assertEqual(query(dict(q, exception=[w(2, 6)]))["status"], "unreachable_exception")
        self.assertEqual(query(dict(q, base=[w(0, 3), w(4, 8)]))["status"], "incompatible_base")
        with self.assertRaises(ValueError):
            query(dict(q, base=[]))


class EvidenceTests(unittest.TestCase):
    def test_release_inventory(self):
        inventory = query(dict(action="snapshot"))
        self.assertEqual(inventory["indexSchema"], 2)
        self.assertEqual(inventory["jurisdictions"], 277)
        for file in inventory["reviewFiles"].values():
            self.assertEqual(digest(Path(file["path"])), file["sha256"])
        r = query(dict(action="publicationSection", place="city/irrigon", number="10-2A-1"))
        self.assertEqual(r["items"][0]["document"], "Title 10")
        t = query(dict(action="lookup", place="city/irrigon", citation="Title 3"))
        self.assertEqual([i["kind"] for i in t["items"]], ["link"])

    def test_local(self):
        rows = query(dict(action="publicationSection", place="city/adams", number="1.2.100"))[
            "items"
        ]
        self.assertEqual(rows[0]["sourceKind"], "local_pdf")
        self.assertTrue(rows[0]["text"].startswith("1.2.100"))
        self.assertEqual(
            query(dict(action="publicationSection", place="county/adams", number="1.2.100"))[
                "items"
            ],
            [],
        )
        with Path("audit/jurisdictions.csv").open() as f:
            roster = list(csv.DictReader(f))
        self.assertEqual(len({r["place"] for r in roster}), 277)
        self.assertEqual(sum(int(r["missingBodies"]) for r in roster), 10685)
        for place in ["city/beaverton", "county/harney", "city/happy-valley"]:
            result = query(dict(action="jurisdiction", place=place))
            self.assertEqual(result["coverage"]["place"], place)
            self.assertEqual(int(result["coverage"]["zoneLabels"]), len(result["zoning"]))

    def test_oregon_lots(self):
        with self.assertRaises(ValueError):
            query(dict(action="oregonParcel", longitude=-123, latitude=44))
        lot = dict(
            attributes=dict(county_name="Benton", maptaxlot="ABC", owner_address="omit"),
            geometry=dict(rings=[[[-123, 44], [-123, 45], [-122, 45], [-123, 44]]]),
        )
        with patch("parcel.query", return_value=[lot]) as remote, patch(
            "parcel.intersections",
            return_value={"stateZoning": dict(features=[dict(ownerName="Corvallis")])},
        ) as joins:
            result = query(dict(action="oregonParcel", longitude=-123, latitude=44, live=True))
            self.assertEqual(
                [r["place"] for r in result["jurisdictionLeads"]],
                ["city/corvallis", "county/benton"],
            )
            self.assertEqual(set(result["lot"]), set(LOT_FIELDS))
            self.assertNotIn("owner", remote.call_args.kwargs["outFields"])
            self.assertEqual(joins.call_args.args[1], "esriGeometryPolygon")
            for candidates, status in [
                ([], "no_lot_reported"),
                ([lot, lot], "ambiguous"),
                ([dict(lot, geometry=None)], "incomplete_lot"),
            ]:
                remote.return_value = candidates
                self.assertEqual(oregon_parcel(-123, 44)["status"], status)
            remote.side_effect = ValueError()
            self.assertEqual(oregon_parcel(-123, 44)["status"], "unavailable")
            joins.assert_called_once()

    def test_history(self):
        q = dict(action="timeline", citation="ORS 90.600", day="2025-08-31")
        r = query(q)
        change = next(a for a in r["items"] if a["chapter"] == "Or Laws 2025 c.387")
        self.assertEqual(change["dateStatus"], "before_effective_date")
        self.assertEqual(change["chapterDate"], "2025-09-01")
        self.assertTrue(r["chapters"][change["chapter"]]["dates"])
        self.assertEqual(
            query(dict(q, citation="ORS 21.210"))["numbering"][0]["status"], "multiple_successors"
        )
        self.assertEqual(number_paths("a", {"a": {"b"}, "b": {"a"}}, Counter())[0], "cycle")
        self.assertEqual(number_paths("a", {"a": {"b"}}, Counter(a=1))[0], "possible_reuse")

    def test_proclamations(self):
        def act(chapter):
            return query(
                dict(action="commencement", chapter="Or Laws " + chapter, day="2020-12-03")
            )

        self.assertEqual(act("2021 c.2")["status"], "effective_date_reached")
        self.assertEqual(act("2007 c.3")["status"], "unknown")
        split = act("2009 c.634")
        self.assertEqual(split["status"], "unknown")
        self.assertEqual(
            [r["date"] for r in split["evidence"] if r["event"] == "section_effective_date"],
            ["2009-06-23", "2009-06-25"],
        )
        self.assertFalse(
            list(special_dates("If approved, full force and effect on December 5, 2024."))
        )

    def test_publication_leads(self):
        r = query(dict(action="citationReview", book="CityIrrigon", target="1-1-3"))
        lead = r["items"][0]["publicationLeads"][0]
        self.assertEqual((lead["place"], lead["match"]), ("city/irrigon", "exact_number"))
        self.assertTrue(
            query(
                dict(
                    action="publicationSection",
                    place=lead["place"],
                    number=lead["number"],
                    document=lead["document"],
                )
            )["items"]
        )

    def test_citation_review(self):
        r = query(
            dict(
                action="citationReview",
                target="OAR 105-010-0000",
                book="AdministrativeRules",
                limit=1,
            )
        )
        self.assertEqual(r["items"][0]["unmatchedRow"], 2)
        self.assertEqual(r["items"][0]["findings"][0]["review"], "definition_target")
        with self.assertRaises(ValueError):
            query(dict(action="citationReview", target="1.01.010"))

    def test_reordered_duplicate_numbers(self):
        a = dict(citation="PCC 33.575", source="one")
        b = dict(citation="PCC 33.575", source="two")
        old = inventory([a, b])
        self.assertFalse(list(delta("Zoning", old, inventory([b, a]))))
        self.assertEqual(list(delta("Zoning", old, inventory([a])))[0]["change"], "edited")
        self.assertEqual(list(delta("Zoning", old, inventory([a, b, b])))[0]["change"], "edited")

    def test_refresh(self):
        self.assertEqual(len(chapters()), 689)
        with self.assertRaises(ValueError):
            validate_statutes([], [])
        with self.assertRaises(ValueError):
            list(zoning_jobs(Path("Portland/Corpus")))
        manifest = json.loads(Path("Portland/Corpus/Statutes/manifest.json").read_text())
        records = [dict(source=url, kind="history") for url in manifest["sources"]]
        validate_statutes(records, records)
        with self.assertRaises(ValueError):
            validate_statutes([dict(records[1], kind="text")], records)


if __name__ == "__main__":
    unittest.main()
