import unittest
from collections import Counter

import city_identity as ci
import cove
import sisters
from audit import scope
from city_browser import inventory, quarantine
from law import query


class CityIdentityTests(unittest.TestCase):
    def test_sisters_publisher(self):
        sisters.verify()
        self.assertEqual(scope("CitySisters", "Charter 2"), "CitySisters")
        self.assertEqual(scope("CitySisters", "Charter 2-101"), "shared")
        for key, kind, marker in [
            ("Charter 2", "text", "Deschutes County, Oregon"),
            ("Charter 42", "history", "Intentionally deleted"),
            ("1.05.010", "text", "city of Sisters, Oregon"),
            ("2.15.2700", "text", "Short-Term Rentals"),
            ("3.2.700", "history", "Repealed by Ord."),
            ("3.4.1100", "history", "Reserved"),
        ]:
            item, = query(dict(action="lookup", place="city/sisters", citation=key))["items"]
            self.assertEqual(item["kind"], kind)
            self.assertIn(marker, item["text"])
        with self.assertRaises(ValueError):
            sisters.section("1", "Chapter 1.05", "", "51442796", "1.05.010", "Definitions", "")

    def test_oregon_places(self):
        cities = ci.identities()
        self.assertEqual(len(cities), 241)
        self.assertTrue(all(r["geoid"].startswith("41") for r in cities))
        rows = list(ci.read(ci.COVERAGE))
        self.assertEqual(Counter(r["evidence"] for r in rows),
                         {"name_and_oregon_marker": 227, "parent_document": 4,
                          "publisher_review": 1, "no_code": 9})
        self.assertEqual({r["city"] for r in rows if r["evidence"] == "publisher_review"},
                         {"Nehalem"})
        self.assertEqual(len(list(ci.read(ci.FLAGS))), 4)

    def test_wrong_publishers(self):
        for name, url in [
            ("The Dalles", "https://dallascityhall.com/departments/city-attorney/articles/pdf/85%20CCT.pdf"),
            ("The Dalles", "https://codelibrary.amlegal.com/codes/dallas/latest/overview"),
            ("Huntington", "https://library.municode.com/wv/huntington/codes/code_of_ordinances"),
            ("Unity", "https://www.bakercountyor.gov/commissioners/pdfs/2001-01_Coordination_Ordinance.pdf"),
            ("Haines", "https://library.municode.com/or/hines/codes/code_of_ordinances"),
        ]:
            with self.assertRaises(ValueError):
                ci.check_source(name, url)
        self.assertFalse(any(quarantine(city, url) for city, url, _ in inventory()))
        self.assertIsNone(ci.check_source("Unity", "https://www.bakercountyor.gov/planning/unity/ordinances/Ordinance_No_16.pdf"))

    def test_city_and_county_lookup(self):
        cove.verify()
        self.assertIsNone(ci.markers("Cove").search("The Shady Cove City Code"))
        for slug, key in [("cove", "10.01"), ("the-dalles", "Publication 55f71bf8895cb55f"),
                          ("haines", "Publication 022ca433d20878e0"), ("unity", "Publication 3573496d8a08237c")]:
            self.assertFalse(query(dict(action="lookup", place="city/" + slug, citation=key))["items"])
        for place, key, marker in [("city/cove", "Charter 2020", "Union County, Oregon"),
                                   ("city/shady-cove", "10.01", "Shady Cove City Code"),
                                   ("county/baker", "Publication 022ca433d20878e0", "BAKER COUNTY")]:
            item, = query(dict(action="lookup", place=place, citation=key))["items"]
            self.assertIn(marker, item["text"])
        item = query(dict(action="jurisdiction", place="city/cove"))
        self.assertEqual(item["cityIdentity"]["geoid"], "4116250")
        self.assertIsNone(query(dict(action="jurisdiction", place="county/baker"))["cityIdentity"])
