"""Independent inventory and regeneration checks for the DOJ chapter index."""

import importlib.util
import os
import unittest
from collections import Counter
from pathlib import Path

import ada_locators as ada
from building_inventory import inventory

PDF = Path(os.environ.get("ADA_2010_PDF", ada.CACHE))


class Chapters(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.raw = ada.SNAPSHOT.read_bytes()
        cls.entries = list(ada.decode(cls.raw))

    def test_identifiers_only(self):
        self.assertEqual(tuple(self.entries[0]), ada.FIELDS)
        self.assertEqual(
            Counter(r["kind"] for r in self.entries),
            {"section": 119, "subsection": 1020, "table": 18, "figure": 140},
        )
        self.assertEqual(
            Counter(r["marker"] for r in self.entries),
            {"heading": 1289, "repeat": 4, "exception-1": 2, "exception-2": 2},
        )
        parents = set()
        previous = 41
        for row in self.entries:
            n = row["identifier"]
            self.assertRegex(n, r"^\d{3,4}(?:\.\d+)*$")
            self.assertTrue(previous <= int(row["page"]) <= 256)
            previous = int(row["page"])
            if row["kind"] == "subsection":
                self.assertIn(n.rsplit(".", 1)[0], parents)
            if row["kind"] in ("section", "subsection"):
                parents.add(n)
        self.assertEqual(len(parents), 1138)
        self.assertEqual(
            {int(n.split(".")[0]) // 100 for n in parents}, set(range(1, 11))
        )

    def test_inventory(self):
        def search(prefix):
            return inventory({"discipline": "accessibility", "prefix": prefix})[
                "locators"
            ]

        entries = search("208.2")
        self.assertEqual(sum(r["identifier"] == "208.2" for r in entries), 2)
        table = next(r for r in entries if r["kind"] == "table")
        self.assertEqual((table["scope"], table["rules"]), ("review", []))
        self.assertIn("adaCount", entries[0]["rules"])
        self.assertTrue(
            all(
                r["sha256"] == ada.PDF_SHA256 and int(r["printedPage"]) == r["page"] - 4
                for r in entries
            )
        )
        self.assertEqual(
            [(r["kind"], r["page"]) for r in search("405.2")],
            [("subsection", 131), ("table", 132)],
        )
        self.assertEqual(
            [r["marker"] for r in search("1003.3.2") if r["kind"] == "figure"],
            ["heading", "exception-1", "exception-2"],
        )
        self.assertEqual([r["identifier"] for r in search("241")], ["241", "241"])

    def test_changes_blocked(self):
        with self.assertRaises(ValueError):
            ada.decode(self.raw + b"\n")
        with self.assertRaises(ValueError):
            ada.generate(ada.SNAPSHOT)

    @unittest.skipUnless(
        PDF.is_file() and importlib.util.find_spec("fitz"),
        "Optional DOJ source and PyMuPDF",
    )
    def test_pdf(self):
        self.assertEqual(ada.generate(PDF), self.raw)
