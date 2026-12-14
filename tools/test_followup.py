import datetime
import json
import sqlite3
import unittest
from collections import Counter
from contextlib import closing

import edition
import followup
import page_review
import recovery
import triage
import watch_sources
from law import DB, query
from page_review import measure, grams


class FollowupTests(unittest.TestCase):
    def test_recovered_text_bound_to_heading_and_city(self):
        index = recovery.evidence()
        total = 0
        with closing(sqlite3.connect(DB.as_uri() + "?mode=ro", uri=True)) as db:
            for book, records in recovery.read_books(index):
                place = recovery.inventory()[book]
                contents = db.execute(
                    "SELECT place,citation,kind,source,scope FROM entries WHERE book=? ORDER BY id",
                    ("Recovered/" + book,)).fetchall()
                self.assertEqual(contents, [(place, r["citation"], r["kind"], r["source"], book)
                                            for r in records])
                total += sum((book, r["document"]) != ("CityEugene", "4.990") for r in records)
                r = records[0]
                for field in ("heading", "source", "text", "document"):
                    with self.assertRaises(ValueError):
                        recovery.validate(index[book, r["document"]], dict(r, **{field: r[field]+"X"}))
        pending = list(triage.rows(triage.AUDIT / "recovery-pending.csv"))
        self.assertEqual(total + len(pending), 10695)
        self.assertEqual(total + sum(r["issue"] == "missing_body" for r in pending), 10669)
        self.assertTrue(all(r["source"] and r["jurisdiction_lead"] for r in pending))
        parents = {(r["book"], r["document"]) for r in pending if r["outcome"] == "has_children"}
        children = list(triage.rows(triage.AUDIT / "recovery-children.csv"))
        self.assertTrue(all((r["book"], r["parent"]) in parents for r in children))
        self.assertTrue(any(r["book"] == "CityKeizer" and r["parent_citation"] == "1.102"
                            and r["citation"] == "1.102.01" for r in children))
        items = query(dict(action="lookup", place="city/hillsboro", citation="2.04.010"))["items"]
        recovered, = [r for r in items if r["book"] == "Recovered/Hillsboro"]
        self.assertEqual(recovered["kind"], "publisher_match")
        self.assertTrue(recovered["provenance"]["document"].endswith("2.04.010ADOF"))
        self.assertTrue(any(r["kind"] == "missing_body" for r in items))

    def test_issuer_replacements(self):
        for slug, prefix, citation, marker in [
            ("lakeside", "https://www.cityoflakeside.org/media/", "10.01", "Lakeside City Code"),
            ("pendleton", "https://cityofpendletonor.civicweb.net/", "3.10", "Middle Housing Options"),
        ]:
            result = query(dict(action="lookup", place="city/" + slug, citation=citation))
            item, = result["items"]
            self.assertEqual(item["kind"], "section_candidate")
            self.assertTrue(item["source"].startswith(prefix))
            self.assertIn(marker, item["text"])
        observed = list(triage.rows(triage.AUDIT / "exception-review.csv"))
        self.assertEqual(len(observed), 221)
        challenges = {r["document"] for r in observed if r["observation"] == "challenge"}
        self.assertFalse(challenges)

    def test_penalty_rows_are_not_articles(self):
        followup.check_exceptions()
        penalties = list(followup.penalty_labels())
        self.assertEqual(len(penalties), 68)
        self.assertTrue(all(r[-1] == recovery.EUGENE + r[1] for r in penalties))
        pending = list(triage.rows(triage.AUDIT / "recovery-pending.csv"))
        self.assertFalse(any(r["book"] == "CityEugene" for r in pending))
        self.assertEqual(Counter(r["outcome"] for r in pending if r["book"] == "CityCannonBeach"),
                         {"indexed_children": 3})
        self.assertEqual(list(triage.rows(triage.AUDIT / "eugene-penalties.csv"))[0]["citation"], "4.080")

    def test_fuller_road(self):
        facts = dict(applicableEditionAndLocation=True, sectorOneOrTwo=False, curbToCurbInches=5401,
                     crossSection="D", nearestIntersectionInches=1200, alignmentSatisfiedOrInfeasible=True)

        def check(**changes):
            return query(dict(action="fullerRoad", facts=dict(facts, **changes)))

        self.assertEqual(check()["status"], "listed_checks_met")
        self.assertEqual(check(curbToCurbInches=5400)["status"], "threshold_not_exceeded")
        self.assertEqual(check(nearestIntersectionInches=1199)["status"], "check_failed")
        self.assertEqual(check(crossSection="C")["status"], "check_failed")
        self.assertEqual(check(alignmentSatisfiedOrInfeasible=None)["status"], "missing_connection_facts")
        for sector in (True, None):
            self.assertIsNone(check(sectorOneOrTwo=sector)["connectionRequiredUnderF2"])

    def test_recovered_citation_export(self):
        review = list(triage.rows(triage.AUDIT / "recovered-citations.csv"))
        unmatched = list(triage.rows(triage.AUDIT / "recovered-unmatched.csv"))
        self.assertEqual(unmatched, [r for r in review if r["route"] == "unmatched"])
        self.assertTrue(all(int(r["candidates"]) == 0 for r in unmatched))
        self.assertTrue(unmatched)
        records = {(path.stem, r["document"]): r for path in recovery.DATA.glob("*.jsonl")
                   for r in map(json.loads, path.read_text().splitlines())}
        for r in review:
            original = records[r["book"], r["document"]]
            self.assertEqual(original["source"], r["source"])
            self.assertEqual(original["citation"], r["citation"])
            self.assertTrue(0 <= int(r["offset"]) < len(original["text"]))

    def test_ocr_page_coverage_and_routing(self):
        followup.check_ocr()
        review = list(triage.rows(page_review.OUTPUT))
        self.assertEqual(len(review), sum(int(d["pages"]) for d in page_review.files()))
        pages = [r for r in triage.rows(triage.AUDIT / "intervention.csv") if r["review"] == "page"]
        expected = [r for r in review if r["review"] in {"short_or_image", "compare_image"}]
        self.assertEqual(Counter(r["item"] for r in pages),
                         Counter(r["document"] + " p." + r["page"] for r in expected))

    def test_ocr_thresholds(self):
        a = " ".join(map(str, range(25)))
        self.assertEqual(measure(a, 100, grams(a), False)[-1], "higher_overlap")
        self.assertEqual(measure(a, 55, grams(a), False)[-1], "compare_image")
        self.assertEqual(measure(a, 99, set(), False)[-1], "compare_image")
        self.assertEqual(measure("", 0, set(), False)[-1], "short_or_image")
        self.assertEqual(measure(a, 90, set(), True)[-1], "outside_selection")

    def test_triage_preserves_every_occurrence(self):
        for path, content in triage.outputs():
            self.assertEqual(path.read_bytes(), content, path)
        for dataset, path in triage.INPUTS.items():
            summary = triage.rows(triage.AUDIT / "triage-summary.csv")
            self.assertEqual(sum(int(r["occurrences"]) for r in summary if r["dataset"] == dataset),
                             sum(1 for _ in triage.inputs(dataset)))
        sample = query(dict(action="citationTriage", dataset="variants",
                            route="numbering_text_candidate", limit=1))["items"][0]
        self.assertEqual(sample["original"]["category"], "historical_marker")
        self.assertTrue(sample["evidence"].startswith(sample["target"] + " | "))
        q = dict(action="citationTriage", dataset="unmatched", book_or_place="Mount Angel")
        unmapped, = query(dict(q, route="legacy_unmapped"))["items"]
        self.assertEqual(unmapped["original"]["target"], "1-13")
        self.assertEqual(query(dict(q, route="legacy_section", limit=1))["nextOffset"], 1)
        self.assertEqual(len(query(dict(q, route="legacy_repeal"))["items"]), 3)
        self.assertIn("collection", query(dict(action="citationTriage", dataset="locus",
                                                target="192.410")))
        with self.assertRaises(ValueError):
            query(dict(q, dataset="../unmatched"))

    def test_mount_angel_investigations(self):
        sources = triage.ROOT / "Metro/Expansion/Sources/mount-angel.jsonl"
        docs = {r["citation"]: r for r in map(json.loads, sources.read_text().splitlines())}
        dispositions = {r["ordinance"]: r["disposition"]
                        for r in triage.rows(triage.AUDIT / "mount-angel-ordinances.csv")}
        self.assertIn("repeals Ch. 92", dispositions["717"])
        self.assertIn("Ch. 33", dispositions["715"])
        self.assertIn("Unnecessary noise", docs["Expansion 938c8d9d3f25ca18"]["text"])
        self.assertIn("ISSUANCE OF UNIFORM CITATION", docs["Expansion 6caf55609f7f32c4"]["heading"])
        for (doc, pos, target), (route, lead) in triage.MOUNT_ANGEL.items():
            self.assertTrue(docs[doc]["text"][int(pos):].replace("\xa0", " ").startswith("§ " + target))
            item, = query(dict(action="citationTriage", dataset="unmatched",
                               book_or_place="Mount Angel", target=target))["items"]
            self.assertEqual((item["route"], item["evidence"]), (route, lead))

    def test_print_windows_are_disjoint_and_contiguous(self):
        grouped = {}
        for row in triage.rows(triage.AUDIT / "ors-print-versions.csv"):
            grouped.setdefault(row["citation"], []).append(row)
        for key, rows in grouped.items():
            self.assertEqual(rows[0]["from_inclusive"], "", key)
            self.assertEqual(rows[-1]["until_exclusive"], "", key)
            for a, b in zip(rows, rows[1:]):
                self.assertTrue(a["until_exclusive"])
                self.assertEqual(a["until_exclusive"], b["from_inclusive"])
                self.assertLess(a["from_inclusive"], b["from_inclusive"])

    def test_print_transitions_in_both_orders(self):
        def version(key, day):
            return query(dict(action="printVersion", citation=key, day=day))
        for key, before, on, after in [
            ("ORS 105.136", "2027-09-27", "2027-09-28", "2027-09-29"),
            ("ORS 137.838", "2026-06-30", "2026-07-01", "2026-07-02"),
            ("ORS 497.061", "2029-12-31", "2030-01-01", "2030-01-02"),
        ]:
            texts = [version(key, d)["selected"]["text"] for d in (before, on, after)]
            self.assertNotEqual(texts[0], texts[1])
            self.assertEqual(texts[1], texts[2])
        later = version("ORS 238A.005", "2026-12-01")
        self.assertEqual(later["status"], "check_later_legislation")
        self.assertTrue(later["laterChanges"])
        self.assertIsNone(version("ORS 105.136", "2025-12-31")["selected"])
        self.assertIsNone(version("ORS 187.110", "2030-01-01")["selected"])
        self.assertIsNone(version("ORS 90.394", "2026-01-01")["selected"])
        with self.assertRaises(ValueError):
            version("ORS 105.136", "2026-02-29")
        note = dict(kind="text", text="The text that is operative until June 1, 2026, is set forth")
        self.assertFalse(edition.branches([note, dict(kind="text", text="Other")], {"2026-06-01"}))

    def test_monitor_coverage(self):
        inventory = watch_sources.inventory()
        observed = {url for (url, _), books in inventory.items()
                    if any(b.startswith("Expansion/") for b in books)}
        self.assertTrue(observed)
        self.assertTrue(all(watch_sources.eligible(url) for url in observed))
        for day in (datetime.date(2026, 1, 1), datetime.date(2026, 1, 2)):
            sample = {url for url, *_ in watch_sources.sample(inventory, day)}
            for chapter in ("090", "227"):
                self.assertIn("https://www.oregonlegislature.gov/bills_laws/ors/ors"
                              + chapter + ".html", sample)

    def test_lean_applications(self):
        def check(action, **facts):
            return query(dict(action=action, facts=facts))
        fee = dict(covered=True, unpaidThroughDayFour=True, agreementComplete=True,
                   proposedCents=600, marketFlatCents=10000, periodicRentCents=100000,
                   method="daily", eligibleDays=6, alreadyChargedFlat=False)
        self.assertEqual(check("lateFee", **fee)["result"], "conditionallyPermitted")
        for change in (dict(proposedCents=601), dict(method="flat", alreadyChargedFlat=True),
                       dict(method="fiveDay", proposedCents=10001), dict(eligibleDays=0)):
            self.assertEqual(check("lateFee", **dict(fee, **change))["result"], "prohibited")
        self.assertEqual(check("lateFee", **dict(fee, marketFlatCents=None))["result"],
                         "insufficientInformation")
        notice = dict(covered=True, weekly=False, rentalDay=8, noticePeriod=10, unit="days",
                      writtenWithRequiredContents=True, unpaidRent=True, assistanceNotice=True)
        self.assertEqual(check("nonpaymentNotice", **notice)["result"], "conditionallyPermitted")
        for change in (dict(unpaidRent=False), dict(assistanceNotice=False), dict(rentalDay=7)):
            self.assertEqual(check("nonpaymentNotice", **dict(notice, **change))["result"], "prohibited")
        self.assertEqual(check("nonpaymentNotice", **dict(notice, weekly=True))["result"],
                         "requiresLegalReview")
        clock = dict(ordinaryCityClockConfirmed=True, expeditedDivision=True,
                     qualifyingAffordable=True, approvedExtensionDays=0, elapsedDays=63)
        self.assertEqual(check("permitClock", **clock)["status"], "last_day")
        self.assertIsNone(check("permitClock", **dict(clock, expeditedDivision=None))["days"])
        self.assertIsNone(check("permitClock", **dict(clock, approvedExtensionDays=246))["days"])
        self.assertEqual(check("permitClock", **dict(clock, expeditedDivision=False,
                                                     approvedExtensionDays=10))["days"], 110)
