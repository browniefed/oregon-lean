"""Offline checks of the Oregon residential summary and its inventory links."""

import importlib.util
import os
import tempfile
import unittest
from collections import Counter
from pathlib import Path

import orsc_summary_locators as summary
from building_inventory import inventory

PDF = Path(os.environ.get("ORSC_SUMMARY_PDF", summary.CACHE))


class Summary(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.raw = summary.SNAPSHOT.read_bytes()
        cls.rows = list(summary.decode(cls.raw))

    def test_identifiers_only(self):
        self.assertEqual(tuple(self.rows[0]), summary.FIELDS)
        self.assertEqual(len(self.rows), 1183)
        last = 0
        for row in self.rows:
            self.assertRegex(
                row["identifier"],
                rf"^(?:{summary.NUMBER}|CHAPTER [0-9]+|APPENDIX [A-Z]{{2}})$",
            )
            self.assertRegex(row["related"], rf"^(?:{summary.NUMBER})?$")
            page = int(row["page"])
            self.assertTrue(last <= page <= 206)
            last = page
        self.assertEqual(
            Counter(r["kind"] for r in self.rows),
            {
                "chapter": 24,
                "appendix": 24,
                "section": 187,
                "subsection": 832,
                "table": 60,
                "figure": 56,
            },
        )
        self.assertEqual(
            Counter(r["marker"] for r in self.rows),
            {"heading": 1118, "paired": 58, "continuation": 7},
        )

    def test_pairs(self):
        assigned = Counter()
        for row in self.rows:
            self.assertEqual(bool(row["related"]), row["marker"] == "paired")
            if row["related"]:
                assigned[
                    row["identifier"], row["related"], row["kind"], row["page"]
                ] += 1
        for (a, b, kind, page), count in assigned.items():
            self.assertNotEqual(a, b)
            self.assertEqual(count, assigned[b, a, kind, page])

    def test_inventory(self):
        def search(prefix):
            return [
                r
                for r in inventory({"discipline": "residential", "prefix": prefix})[
                    "locators"
                ]
                if r["source"] == "ORSC 2023 amendment summary"
            ]

        for n, rule in [("2", "homeAtticDeck"), ("3", "homeLining")]:
            route, electrical = search("M1305.1." + n)
            self.assertEqual(
                (route["page"], route["scope"], len(route["rules"])),
                (163, "partial", 8),
            )
            self.assertIn(rule, route["rules"])
            self.assertIn("homeRemoval", route["rules"])
            self.assertEqual(
                (electrical["scope"], electrical["rules"]),
                ("partial", ["homeAtticPower" if n == "2" else "homeUnderfloorPower"]),
            )
        self.assertEqual(
            {r["kind"] for r in search("M1307.3.1")}, {"figure", "subsection"}
        )
        self.assertEqual(search("G2421.4.1")[0]["related"], "G2421.3.1")
        common, masonry = search("M1804.3.2")
        self.assertEqual(
            set(common["rules"]) & set(masonry["rules"]),
            {"commonVentPilot", "commonVentEntry"},
        )
        (row,) = search("N1101.1(2)")
        self.assertEqual(
            (row["scope"], row["page"], len(row["rules"])), ("partial", 146, 3)
        )
        self.assertEqual(row["sha256"], summary.PDF_SHA256)
        self.assertEqual(search("APPENDIX AX")[0]["scope"], "review")

    def test_wrong_source(self):
        with self.assertRaises(ValueError):
            list(summary.decode(self.raw + b"extra"))
        with tempfile.TemporaryDirectory() as tmp:
            path = Path(tmp) / "other.pdf"
            path.write_bytes(b"other")
            with self.assertRaises(ValueError):
                summary.generate(path)

    @unittest.skipUnless(
        importlib.util.find_spec("fitz") and PDF.is_file(),
        "requires reviewed PDF and PyMuPDF",
    )
    def test_regenerate(self):
        self.assertEqual(summary.generate(PDF), self.raw)
