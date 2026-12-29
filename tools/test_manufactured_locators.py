"""Offline Oregon installation and park scope checks."""

import importlib.util
import unittest
from collections import Counter

import manufactured_locators as md
from building_inventory import inventory

PDFS = [md.cached(md.BOOKS[e][0]) for e in (md.INSTALL, md.PARK)]


class Manufactured(unittest.TestCase):
    def test_identifiers(self):
        rows = list(md.decode(md.SNAPSHOT.read_bytes()))
        self.assertEqual(tuple(rows[0]), md.FIELDS)
        self.assertEqual(
            len({(r["edition"], r["identifier"], r["kind"]) for r in rows}), 426
        )
        self.assertEqual(
            Counter(r["edition"] for r in rows), {md.INSTALL: 364, md.PARK: 62}
        )
        for r in rows:
            self.assertRegex(
                r["identifier"], r"^\d+-(?:[A-Z]|\d+(?:[.-]\d+)*(?:\([a-z]\))?)$"
            )
            _, _, start, end, offset = md.BOOKS[r["edition"]]
            self.assertTrue(start <= int(r["page"]) <= end)
            self.assertEqual(int(r["page"]) - offset, int(r["printedPage"]))
            if r["edition"] == md.PARK:
                self.assertTrue(r["identifier"].startswith("10-"))
        self.assertEqual(
            {
                int(r["identifier"].split("-")[0])
                for r in rows
                if r["edition"] == md.INSTALL
            },
            set(range(1, 12)),
        )

    def test_program_scope(self):
        def search(prefix):
            return inventory({"discipline": "manufactured", "prefix": prefix})[
                "locators"
            ]

        report = inventory({"discipline": "manufactured"})
        self.assertFalse(report["complete"])
        self.assertEqual(
            {e["authority"] for e in report["editions"]},
            {"OAR 918-500-0510", "OAR 918-600-0010", "ORS 446.095"},
        )
        self.assertTrue(
            all(e["authority"] in report["sources"] for e in report["editions"])
        )
        both = [r for r in search("10-2") if r["identifier"] == "10-2"]
        self.assertEqual(
            [(r["source"], r["page"]) for r in both], [(md.INSTALL, 65), (md.PARK, 283)]
        )
        self.assertEqual(
            [(r["kind"], r["page"]) for r in search("11-2.3")],
            [("subsection", 67), ("table", 69)],
        )
        self.assertEqual(search("8-3-2")[0]["page"], 61)
        self.assertFalse(search("8-2.2"))
        self.assertEqual([r["page"] for r in search("10-C")], [303])
        self.assertTrue(
            all(
                r["gap"]
                and r["sha256"] == md.BOOKS[r["source"]][1]
                and r["scope"] == "review"
                for r in both
            )
        )

    def test_hashes(self):
        with self.assertRaises(ValueError):
            md.decode(md.SNAPSHOT.read_bytes() + b"\n")
        with self.assertRaises(ValueError):
            md.generate(md.SNAPSHOT, md.SNAPSHOT)

    @unittest.skipUnless(
        all(p.is_file() for p in PDFS) and importlib.util.find_spec("fitz"),
        "Optional BCD PDFs and PyMuPDF",
    )
    def test_regenerate(self):
        self.assertEqual(md.generate(*PDFS), md.SNAPSHOT.read_bytes())
