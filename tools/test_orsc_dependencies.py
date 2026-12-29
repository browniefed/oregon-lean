"""Check the 2026 ORSC Chapter 11 dependency inventory.

The inventory lists what the chapter expressly cites outside itself: other ORSC
chapters and sections, other codes, standards, programs and legal authorities.
Each row is a citation only. The snapshot checks run offline. The PDF check
needs fitz and the cached chapter.
"""

import csv
import hashlib
import importlib.util
import io
import os
import re
import unittest
from pathlib import Path

import orsc_energy_locators as locators
from building_inventory import inventory

INVENTORY = locators.ROOT / "audit/orsc-2026-dependencies.csv"
FIELDS = ["identifier", "kind", "page", "reference", "category"]
CATEGORIES = {
    "orsc",
    "oregon-code",
    "model-code",
    "standard",
    "handbook",
    "certification",
    "program",
    "data-source",
    "federal-regulation",
    "state-statute",
}
# A citation is a short label. Sentence punctuation has no place in one.
REFERENCE = re.compile(r"[A-Za-z0-9][A-Za-z0-9 ./()-]{2,79}")
# Another ORSC provision is cited by chapter number or by lettered section.
ORSC = re.compile(r"Chapter [1-9]\d?|Section [A-MO-Z]\d{3,4}(?:\.\d+)*")
# An edition suffix such as E96-16 or 380-2019 is not printed in the chapter.
EDITION = re.compile(r"[-/:](?:19|20)\d\d\b")
PDF = Path(os.environ.get("ORSC_ENERGY_PDF", locators.CACHE))
HAVE_PDF = bool(importlib.util.find_spec("fitz")) and PDF.is_file()


def load():
    raw = INVENTORY.read_bytes()
    reader = csv.DictReader(io.StringIO(raw.decode("ascii")))
    if reader.fieldnames != FIELDS:
        raise ValueError("Unexpected ORSC dependency columns")
    return raw, list(reader)


class Inventory(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.raw, cls.rows = load()
        snapshot = locators.decode(locators.SNAPSHOT.read_bytes())
        cls.headings = {
            (identifier, kind): page
            for identifier, kind, page, marker in snapshot
            if marker == "heading"
        }
        cls.order = list(cls.headings)
        cls.found = {
            (r["identifier"], r["kind"], int(r["page"]), r["reference"]): r["category"]
            for r in cls.rows
        }

    def test_inventory_links(self):
        result = inventory({"discipline": "residential", "prefix": "N11"})
        seen = []
        for row in result["locators"]:
            if row["source"] != "ORSC 2026 Chapter 11":
                continue
            if row["marker"] != "heading":
                self.assertEqual(row["dependencies"], [])
            for dep in row["dependencies"]:
                seen.append(
                    (
                        row["identifier"],
                        row["kind"],
                        dep["page"],
                        dep["reference"],
                        dep["category"],
                    )
                )
        self.assertCountEqual(
            seen, [(*key, category) for key, category in self.found.items()]
        )

    def test_format(self):
        self.assertTrue(self.rows)
        out = io.StringIO()
        writer = csv.DictWriter(out, FIELDS, lineterminator="\n")
        writer.writeheader()
        writer.writerows(self.rows)
        self.assertEqual(out.getvalue().encode("ascii"), self.raw)
        for row in self.rows:
            self.assertRegex(row["page"], r"\A[1-9]\d?\Z", row)
            self.assertLessEqual(int(row["page"]), locators.PDF_PAGES, row)
            self.assertIn(row["category"], CATEGORIES, row)
            self.assertTrue(REFERENCE.fullmatch(row["reference"]), row)
            self.assertEqual(" ".join(row["reference"].split()), row["reference"])

    def test_each_reference_once_per_heading_and_page(self):
        self.assertEqual(len(self.found), len(self.rows))

    def test_rows_link_to_headings(self):
        for row in self.rows:
            key = (row["identifier"], row["kind"])
            self.assertIn(key, self.headings, row)
            # A reference sits on the heading's page or a later one.
            self.assertGreaterEqual(int(row["page"]), self.headings[key], row)

    def test_rows_follow_page_then_heading_order(self):
        keys = [
            (int(r["page"]), self.order.index((r["identifier"], r["kind"])))
            for r in self.rows
        ]
        self.assertEqual(keys, sorted(keys))

    def test_no_internal_references_or_inferred_editions(self):
        for row in self.rows:
            self.assertIsNone(re.search(r"N11\d\d", row["reference"]), row)
            self.assertNotIn("Chapter 11", row["reference"], row)
            self.assertIsNone(EDITION.search(row["reference"]), row)

    def test_categories_match_citation_form(self):
        for row in self.rows:
            reference, category = row["reference"], row["category"]
            self.assertEqual(bool(ORSC.fullmatch(reference)), category == "orsc", row)
            self.assertEqual(
                " CFR " in reference, category == "federal-regulation", row
            )
            self.assertEqual(reference.startswith("ORS "), category == "state-statute")

    def test_same_reference_keeps_one_category(self):
        seen = {}
        for row in self.rows:
            self.assertEqual(
                seen.setdefault(row["reference"], row["category"]), row["category"], row
            )

    def test_critical_examples(self):
        expected = {
            ("N1105.5", "subsection", 16, "Section R1006"): "orsc",
            ("N1108.1.1", "subsection", 17, "Plumbing Code"): "oregon-code",
            ("N1104.9.1", "subsection", 14, "Section R305"): "orsc",
            ("N1104.9.2", "subsection", 14, "Chapter 4"): "orsc",
            ("N1105.3.1", "subsection", 14, "ANSI/RESNET/ICC 380"): "standard",
            ("N1109.2", "subsection", 17, "RESNET/ICC 301"): "standard",
            ("N1104.4.3", "subsection", 11, "NFRC 400"): "standard",
            ("N1114.1", "subsection", 25, "NFRC 100"): "standard",
            ("N1113.1", "subsection", 24, "ASTM E2190"): "standard",
            ("N1110.5.2(1)", "table", 20, "Section M1505.4.3"): "orsc",
            ("N1110.5.2(1)", "table", 22, "10 CFR 430.32"): "federal-regulation",
            ("N1115.3", "subsection", 29, "ORS 455.525(4)"): "state-statute",
        }
        for key, category in expected.items():
            self.assertEqual(self.found.get(key), category, key)

    def test_page_may_differ_from_heading_page(self):
        # The simulated performance table is headed on one page and cites on later ones.
        key = ("N1110.5.2(1)", "table")
        pages = {page for i, k, page, _ in self.found if (i, k) == key}
        self.assertGreater(min(pages), self.headings[key])
        self.assertGreater(len(pages), 1)


@unittest.skipUnless(HAVE_PDF, "needs fitz and the cached chapter")
class Chapter(unittest.TestCase):
    def test_each_reference_is_printed_on_its_page(self):
        import fitz

        raw = PDF.read_bytes()
        self.assertEqual(hashlib.sha256(raw).hexdigest(), locators.PDF_SHA256)
        with fitz.open(stream=raw, filetype="pdf") as book:
            pages = [page.get_text() for page in book]
        _, rows = load()
        for row in rows:
            text = pages[int(row["page"]) - 1]
            for word in row["reference"].split():
                self.assertIn(word, text, row)


if __name__ == "__main__":
    unittest.main()
