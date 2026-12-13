"""Check edition separation, evidence offsets, local routing and the Lebanon screen."""

import json
import unittest
from collections import Counter
from pathlib import Path

from law import query
from municipal_review import OUT, code_places, in_range, legislation, status, table

from audit import LOCAL_CODE


class MunicipalTests(unittest.TestCase):
    def test_ranges(self):
        self.assertTrue(in_range("2-3-7", "2-3-1", "2-3-10"))
        self.assertFalse(in_range("2-4-7", "2-3-1", "2-4-10"))
        self.assertFalse(in_range("2-3-1.1", "2-3-1", "2-3-10"))
        self.assertFalse(in_range("2-3-11", "2-3-1", "2-3-10"))
        hits = list(
            legislation(
                "CitySalem",
                "Ord. No. 1-26 2- 9-2026 1 Rpld 7.060\n7.070—7.090\nOrd. No. 2-26 2-23-2026 1 58.001",
                ["7.080", "17.060", "58.001"],
            )
        )
        self.assertEqual(
            [(k, r["ordinance"], r["mentionLine"]) for k, r in hits],
            [("7.080", "1-26", 2), ("58.001", "2-26", 3)],
        )

    def test_coverage(self):
        with (OUT / "evidence.jsonl").open() as f:
            records = [json.loads(line) for line in f]
        self.assertEqual(len({(r["place"], r["citation"]) for r in records}), len(records))
        self.assertEqual(sum(len(r["core"]) for r in records), 10685)
        self.assertEqual(sum(bool(r["candidates"]) for r in records), 4142)
        self.assertEqual(sum(bool(r["archive"]) and not r["candidates"] for r in records), 976)
        self.assertEqual(
            Counter(url for r in records for url in r["candidates"]),
            Counter(r["source"] for r in table(OUT.parent / "body-candidates.csv")),
        )
        cache = {}
        for r in records:
            self.assertEqual(r["status"], status(r))
            for origin in r["core"] + r["ordinanceOverlap"] + r["check2026"]:
                path = origin["file"]
                if path not in cache:
                    with open(path) as f:
                        cache[path] = [json.loads(l) for l in f]
                entry = cache[path][origin["line"] - 1]
                self.assertEqual(entry["source"], origin["url"])
                if "heading" in origin:
                    self.assertEqual(
                        (entry["kind"], entry["citation"], entry["heading"]),
                        ("missing_body", r["citation"], origin["heading"]),
                    )
                else:
                    self.assertEqual(entry["citation"], origin["table"])
                    if origin["table"] + path not in cache:
                        cache[origin["table"] + path] = entry["text"].splitlines()
                    lines = cache[origin["table"] + path]
                    self.assertIn(origin["ordinance"], lines[origin["firstLine"] - 1])
                    self.assertIn(origin["printed"], lines[origin["mentionLine"] - 1])
        leads = {int(r["unmatched_row"]): r for r in table(OUT / "citation-leads.csv")}
        self.assertEqual(len(leads), 1126)
        places = code_places()
        for i, src in enumerate(table(Path("audit/unmatched.csv")), 1):
            if i not in leads:
                continue
            link = leads.pop(i)
            item = records[int(link["evidence_line"]) - 1]
            self.assertEqual(
                (src["category"], src["target"], places[LOCAL_CODE[src["book"]]]),
                ("missing_body", item["citation"], item["place"]),
            )
            self.assertTrue(item["archive"] or item["candidates"])
        self.assertFalse(leads)

    def test_lookup(self):
        def check(city, citation):
            return query(dict(action="municipalReview", place="city/" + city, citation=citation))

        self.assertEqual(check("salem", "47.205")["status"], "duplicate")
        self.assertEqual(len(check("salem", "47.205")["secondary"]), 2)
        self.assertEqual(check("lebanon", "47.205")["status"], "not_indexed")
        self.assertEqual(
            check("lebanon", "2.13.010")["evidence"]["check2026"][0]["ordinance"], "3047"
        )
        self.assertEqual(check("lebanon", "8.10.010")["status"], "chapter_review")
        self.assertEqual(check("lebanon", "16.25.020")["status"], "ordinance_overlap")
        self.assertEqual(check("lebanon", "16.25.020")["collection"]["license"], "CC-BY-NC-4.0")
        self.assertTrue(check("aurora", "16.02.010")["historical"])
        self.assertTrue(check("lebanon", "16.15.010")["evidence"]["archive"][0]["sameBody"])
        with self.assertRaises(ValueError):
            check("unknown", "1.010")

    def test_standing(self):
        def screen(**changes):
            facts = dict(
                formal=True,
                propertySpecific=True,
                applicant=False,
                writtenNoticeRequest=False,
                subjectOwner=False,
                nearbyRollOwner=True,
                otherNoticeEntitlement=False,
            )
            return query(dict(action="lebanonStanding", facts=dict(facts, **changes)))

        self.assertTrue(screen()["standing"])
        self.assertFalse(screen(propertySpecific=False)["standing"])
        self.assertIsNone(screen(propertySpecific=None)["standing"])
        self.assertIsNone(screen(formal=None, applicant=True)["standing"])
        self.assertIsNone(screen(formal=False)["mailNearbyOwnersAndAddresses"])
        self.assertIsNone(screen(nearbyRollOwner=False, otherNoticeEntitlement=None)["standing"])
        self.assertTrue(screen(propertySpecific=False, writtenNoticeRequest=True)["standing"])
