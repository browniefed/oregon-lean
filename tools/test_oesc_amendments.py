"""Keep delayed provisions, omitted subparts and amendment sunsets separate."""

import unittest

from building_inventory import inventory, locators, records
from oesc_amendments import SHA256, URL, annotations


class Oesc(unittest.TestCase):
    def setUp(self):
        (row,) = (
            r
            for r in records("BuildingStandards", "000")
            if r["citation"] == "BCD 26oesc-table1-E"
        )
        self.headings = list(locators(row["citation"], row["text"]))
        self.notes = annotations(row["source"], SHA256, self.headings)

    def test_pin(self):
        self.assertEqual(len(self.notes), 36)
        for url, digest, headings in [
            (URL + "-draft", SHA256, self.headings),
            (URL, "changed", self.headings),
            (URL, SHA256, [pair for pair in self.headings if pair[0] != "230.46"]),
        ]:
            with self.assertRaises(ValueError):
                annotations(url, digest, headings)

    def test_partial_omissions(self):
        self.assertEqual(
            self.notes["110.24(B)", 3]["notAdopted"], ["110.24(B) exception"]
        )
        self.assertEqual(
            self.notes["210.12(C)", 5]["notAdopted"], ["210.12(C)(5)", "210.12(C)(6)"]
        )
        self.assertEqual(self.notes["230.70(A)", 7]["notAdopted"], ["230.70(A)(1)"])
        self.assertNotIn(("230.70(B)", 7), self.notes)

    def test_delays(self):
        for section, page in [("215.18", 6), ("230.67", 7)]:
            entry = self.notes[section, page]
            self.assertEqual(entry["startsOn"], "2027-10-01")
            self.assertEqual(
                entry["delayed"], [section + "(" + k + ")" for k in "ABCE"]
            )
            self.assertEqual(entry["notAdopted"], [section + "(D)"])
            self.assertNotIn("startsOn", self.notes[section + "(D)", page])
        self.assertEqual(self.notes["230.46", 7]["startsOn"], "2027-10-01")

    def test_sunsets(self):
        until = {
            s: v["endsBefore"] for (s, _), v in self.notes.items() if "endsBefore" in v
        }
        self.assertEqual(
            until,
            {
                **{
                    s: "2027-10-01"
                    for s in ["406.9(A)(1)(c)", "406.9(B)(1)(d)", "551.71(A)"]
                },
                **{
                    s: "2028-10-01"
                    for s in [
                        "230.62(C)",
                        "230.71",
                        "230.71(A)",
                        "230.71(B)",
                        "230.71(C)",
                        "408.36",
                    ]
                },
            },
        )
        self.assertEqual(self.notes["230.62(C)", 7]["expires"], "230.62(C) exception")
        self.assertEqual(self.notes["230.71(B)", 8]["notAdopted"], ["230.71(B)"])

    def test_links(self):
        for prefix in ("408.36", "230.71", "625.54", "110.24(B)"):
            data = inventory({"discipline": "electrical", "prefix": prefix})
            self.assertTrue(data["locators"])
            for row in data["locators"]:
                self.assertEqual(
                    row["amendment"], self.notes[row["identifier"], row["page"]]
                )
                self.assertEqual(row["sha256"], SHA256)
                self.assertTrue(row["gap"])
                self.assertEqual(
                    row["scope"], "partial" if row["rules"] else "source-locator"
                )
