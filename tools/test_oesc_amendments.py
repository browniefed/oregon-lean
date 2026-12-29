"""Keep delayed provisions, omitted subparts and amendment sunsets separate."""

import hashlib
import unittest
from pathlib import Path

from building_inventory import inventory, locators, records
from oesc_amendments import SHA256, URL, annotations, interim_amendments, link_interim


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


class Interim(unittest.TestCase):
    def setUp(self):
        (self.row,) = inventory({"discipline": "electrical", "prefix": "TIAs"})[
            "locators"
        ]

    def test_reject_unverified_links(self):
        docs = {
            r["tia"]: r
            for r in self.row["interimAmendments"] + self.row["comparisonDocuments"]
        }
        for tia, update in [
            ("26-3", {"source": docs["26-3"]["url"] + "#page=2"}),
            ("26-3", {"source": docs["26-3"]["url"] + ".draft#page=1"}),
            ("26-3", {"sha256": "0" * 64}),
            ("26-3", {"provision": "430.1320"}),
            ("26-3", {"provision": "680.21(C)"}),
            ("26-4", {}),
            ("26-6", {}),
            ("26-9", {}),
        ]:
            doc = docs[tia]
            check = {
                "rule": "motorProtectionConverter",
                "source": doc["url"] + "#page=1",
                "provision": doc["publisherReference"],
                "sha256": doc["sha256"],
                "next": "review",
            }
            check.update(update)
            with self.subTest(tia=tia, update=update), self.assertRaises(ValueError):
                link_interim(self.row, [check], {}, [], {})

    def test_references(self):
        listed = {r["tia"]: r for r in self.row["interimAmendments"]}
        self.assertEqual(list(listed), [f"26-{n}" for n in [1, 2, 3, 4, 5, 7, 9]])
        self.assertEqual(len(self.row["rules"]), 19)
        self.assertEqual(
            {k for k, doc in listed.items() if doc.get("rules")},
            {"26-1", "26-2", "26-3", "26-5", "26-7"},
        )
        self.assertEqual(
            set(self.row["rules"]),
            {key for doc in listed.values() for key in doc.get("rules", [])},
        )
        self.assertEqual(self.row["sha256"], SHA256)
        self.assertEqual(listed["26-4"]["oregonReference"], "500.30 505.30")
        self.assertEqual(listed["26-4"]["publisherReference"], "500.30(A)")
        (comparison,) = self.row["comparisonDocuments"]
        self.assertEqual(comparison["tia"], "26-6")
        self.assertEqual(comparison["publisherReference"], "505.30(A)")
        self.assertFalse(comparison["oregonReference"])
        self.assertEqual(listed["26-9"]["oregonReference"], "Table 510.10(A)(1)")
        self.assertEqual(listed["26-9"]["publisherReference"], "Table 501.10(A)(1)")
        self.assertEqual(listed["26-9"]["pages"], 2)
        self.assertEqual(listed["26-9"]["publisherEffective"], "2026-09-09")
        with self.assertRaises(ValueError):
            interim_amendments(b"changed")

    def test_cached_revisions(self):
        folder = Path(__file__).resolve().parents[1] / ".sources/next/files"
        checked = 0
        for r in self.row["interimAmendments"] + self.row["comparisonDocuments"]:
            self.assertEqual(
                r["url"],
                "https://docinfofiles.nfpa.org/files/AboutTheCodes/70/TIA_70_"
                + r["tia"].replace("-", "_")
                + ".pdf",
            )
            path = folder / (hashlib.sha256(r["url"].encode()).hexdigest() + ".pdf")
            if path.is_file():
                self.assertEqual(
                    hashlib.sha256(path.read_bytes()).hexdigest(), r["sha256"]
                )
                checked += 1
        if not checked:
            self.skipTest("No local NFPA amendment documents")
