import unittest
from collections import Counter

from city_browser import quarantine
from local_todo import OUTPUT, render, rows


class LocalTodoTest(unittest.TestCase):
    def test_queue_matches_evidence(self):
        self.assertEqual(OUTPUT.read_bytes(), render())
        entries = list(rows("local-todo.csv"))
        places = {r["place"]: r for r in entries}
        self.assertEqual(len(places), len(entries))
        expected = {"city/" + r["slug"] for r in rows("cities.csv")}
        expected.update("county/" + r["slug"] for r in rows("counties.csv"))
        self.assertEqual(set(places), expected)
        for item in entries:
            self.assertTrue(item["next_step"] and item["lead_url"])
            self.assertIsNone(quarantine(item["name"], item["lead_url"]))
        self.assertEqual({r["name"] for r in entries if r["place"].startswith("city/")
                          and r["task"] == "obtain_code"},
                         {r["city"] for r in rows("expansion-remaining.csv")})
        for column, source in [
            ("publisher_exceptions", "publisher-exceptions.csv"),
            ("expansion_web_gaps", "expansion-web-gaps.csv"),
            ("expansion_unmatched", "expansion-unmatched.csv"),
            ("expansion_ambiguous", "expansion-ambiguous.csv"),
        ]:
            self.assertEqual(sum(int(r[column]) for r in entries), sum(1 for _ in rows(source)))
        self.assertEqual(Counter(r["scope"] for r in entries if r["place"].startswith("city/")),
                         Counter(r["scope"] for r in rows("city-code-coverage.csv")))

    def test_publisher_observations_are_not_imported_bodies(self):
        places = {r["place"]: r for r in rows("local-todo.csv")}
        self.assertEqual(places["city/hillsboro"]["task"], "verify_recovery")
        self.assertEqual(places["city/hillsboro"]["pending_bodies"], "0")
        self.assertEqual(places["city/hillsboro"]["recovered"], "507")
        self.assertEqual(places["city/hillsboro"]["body_observed"], "507")
        self.assertEqual(places["city/happy-valley"]["task"], "inspect_documents")
        self.assertEqual(places["city/happy-valley"]["missing_bodies"], "0")
