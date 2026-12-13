"""Offline regressions for browser evidence and publisher comparisons."""

import json
import unittest
from collections import Counter

import city_access
import city_browser
import publisher_comparison as comparison
import publisher_review as publisher


class PublisherTest(unittest.TestCase):
    def test_redirects_and_errors(self):
        url = "https://library.municode.com/or/hines/codes/code_of_ordinances"
        page = {
            "title": "Hines, OR",
            "body": "City of Hines, Oregon Municipal Code and Ordinances",
            "challenge": False,
        }
        self.assertEqual(city_access.assess("Haines", url, page), "wrong_jurisdiction")
        self.assertEqual(city_access.assess("Hines", url, page), "loaded")
        self.assertEqual(city_access.assess("Albany", url, page), "inspect")
        self.assertEqual(
            city_browser.classify(403, "Access denied", "You are being rate limited"),
            "rate_limited",
        )
        self.assertEqual(
            city_browser.classify(404, "Not found", "Page not found", True), "http_error"
        )

    def test_same_number_different_places(self):
        rows = list(map(json.loads, publisher.INDEX.read_text().splitlines()))
        counts = Counter((r["book"], r["citation"]) for r in rows)
        self.assertEqual(counts["CityToledo", "17.24.020"], 2)
        self.assertEqual(
            sum(r["status"] == "body_observed" for r in rows if r["book"] == "Hillsboro"), 507
        )
        self.assertEqual(
            sum(int(r[1]) for r in publisher.queue(rows)),
            sum(r["status"] == "heading_only" for r in rows),
        )
        altered = [dict(r) for r in rows]
        entry = next(r for r in altered if r["book"] == "Hillsboro" and r["source"])
        entry["source"] = entry["source"].replace("/hillsboro/", "/salem/")
        with self.assertRaises(AssertionError):
            publisher.verify(altered)

    def test_no_promotion_from_heading_or_conflict(self):
        row = {"source": "source", "expected": "a", "heading": "a", "characters": 0}
        self.assertEqual(publisher.classify(row), "heading_only")
        row.update(heading="b", characters=100)
        self.assertEqual(publisher.classify(row), "heading_differs")
        self.assertEqual(comparison.classify(True, "a", "a"), "ambiguous")
        self.assertEqual(comparison.classify(False, "", ""), "unavailable")
        self.assertEqual(comparison.fingerprint(" a\n b\xa0"), comparison.fingerprint("a b"))
        self.assertNotEqual(comparison.fingerprint("a b."), comparison.fingerprint("a b"))

    def test_publisher_links_and_text(self):
        self.assertEqual(sum(city_access.verify().values()), 153)
        self.assertEqual(sum(publisher.verify().values()), 10711)
        self.assertEqual(sum(comparison.verify().values()), 4145)
