"""The snapshot and parser checks run offline. The PDF checks need fitz and the cache."""

import collections
import hashlib
import importlib.util
import os
import re
import tempfile
import unittest
from pathlib import Path

import orsc_2026_locators as locators
from building_inventory import inventory

CHAPTER_1 = "26orsc-ch01"
PDF = Path(os.environ.get("ORSC_2026_CH01_PDF", locators.cache(CHAPTER_1)))
HAVE_PDF = bool(importlib.util.find_spec("fitz")) and PDF.is_file()
DASH = "\u2014"


def line(y, *spans, x=36):
    """Build one text line in the shape PyMuPDF reports."""
    return {
        "bbox": (x, y, 500, y + 10),
        "spans": [
            {"text": text, "size": size, "font": font, "color": colour}
            for text, size, font, colour in spans
        ],
    }


def bold(y, text, size=9, colour=0, **place):
    return line(y, (text, size, "Arial-BoldMT", colour), **place)


def plain(y, text, size=9, **place):
    return line(y, (text, size, "ArialMT", 0), **place)


class Snapshot(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.raw = locators.SNAPSHOT.read_bytes()
        cls.rows = locators.decode(cls.raw)

    def test_pinned_bytes(self):
        self.assertEqual(hashlib.sha256(self.raw).hexdigest(), locators.SNAPSHOT_SHA256)
        self.assertEqual(locators.encode(self.rows), self.raw)
        self.assertEqual(locators.load(), self.rows)
        for document, (digest, pages) in locators.DOCUMENTS.items():
            self.assertRegex(document, r"^26orsc-(?!ch11)[a-z0-9-]+$")
            self.assertRegex(digest, r"^[0-9a-f]{64}$")
            self.assertGreater(pages, 0)
            self.assertEqual(
                locators.cache(document).stem,
                hashlib.sha256(locators.url(document).encode()).hexdigest(),
            )
        self.assertEqual(
            locators.url(CHAPTER_1),
            "https://www.oregon.gov/bcd/codes-stand/Documents/26orsc-ch01.pdf",
        )

    def test_rows_hold_locators_only(self):
        # Six closed columns leave no room for a title, a value or body text.
        lines = self.raw.decode("ascii").splitlines()
        self.assertEqual(lines[0], ",".join(locators.FIELDS))
        shape = re.compile(
            rf"({'|'.join(locators.DOCUMENTS)}),{locators.IDENTIFIER},"
            rf"({'|'.join(locators.KINDS)}),[1-9]\d?,"
            rf"({'|'.join(locators.MARKERS)}),({'|'.join(locators.MARKINGS)})"
        )
        for text in lines[1:]:
            self.assertTrue(shape.fullmatch(text), text)
        lead = {
            "chapter": "CHAPTER ",
            "part": "PART ",
            "appendix": "APPENDIX ",
            "statute": "ORS ",
            "rule": "OAR ",
        }
        for row in self.rows:
            self.assertLessEqual(row.page, locators.DOCUMENTS[row.document][1])
            if row.kind in lead:
                self.assertTrue(row.identifier.startswith(lead[row.kind]), row)
            else:
                self.assertRegex(row.identifier, rf"^{locators.NUMBER}$")
                self.assertEqual("." not in row.identifier, row.kind == "section")
                if "(" in row.identifier:
                    self.assertEqual(row.kind, "table")

    def test_structure(self):
        self.assertEqual(locators.problems(self.rows), [])
        self.assertEqual({r.document for r in self.rows}, {CHAPTER_1})
        counts = collections.Counter((r.kind, r.marker) for r in self.rows)
        self.assertEqual(
            counts,
            {
                ("chapter", "heading"): 1,
                ("part", "heading"): 2,
                ("section", "heading"): 18,
                ("subsection", "heading"): 120,
                ("statute", "reprint"): 8,
                ("rule", "reprint"): 4,
                ("chapter", "cross-reference"): 3,
                ("appendix", "cross-reference"): 38,
                ("section", "cross-reference"): 15,
                ("subsection", "cross-reference"): 20,
                ("table", "cross-reference"): 2,
            },
        )
        sections = [
            r.identifier
            for r in self.rows
            if r.kind == "section" and r.marker == "heading"
        ]
        self.assertEqual(sections, [f"R{n}" for n in range(101, 119)])
        self.assertEqual(
            collections.Counter(r.marking for r in self.rows),
            {"": 207, "purple": 18, "blue": 6},
        )

    def test_headings_follow_code_order(self):
        def key(identifier):
            return [int(n) for n in re.findall(r"\d+", identifier)]

        headings = [
            r for r in self.rows if r.kind == "subsection" and r.marker == "heading"
        ]
        order = [key(r.identifier) for r in headings]
        self.assertEqual(order, sorted(order))
        numbers = collections.defaultdict(set)
        for row in headings:
            parent, _, last = row.identifier.rpartition(".")
            numbers[parent].add(int(last))
        for parent, found in numbers.items():
            self.assertEqual(found, set(range(1, len(found) + 1)), parent)
        # R103 is reserved; R111 and R114 are printed without subsections.
        bare = {f"R{n}" for n in range(101, 119)} - {p for p in numbers if "." not in p}
        self.assertEqual(bare, {"R103", "R111", "R114"})
        for document, identifier in locators.PLAIN:
            self.assertTrue(
                locators.find(identifier, "subsection", "heading", self.rows)
            )
            self.assertIn(document, locators.DOCUMENTS)

    def test_examples(self):
        rows = set(self.rows)
        for values in (
            ("CHAPTER 1", "chapter", 1, "heading", ""),
            ("PART 2", "part", 6, "heading", ""),
            ("R101.2.1", "subsection", 1, "heading", "blue"),
            ("R102.6.2", "subsection", 5, "heading", "purple"),
            ("R104.2.2.6.2", "subsection", 6, "heading", "purple"),
            ("R104.2.2.6.2", "subsection", 6, "cross-reference", ""),
            ("R109.1.7", "subsection", 13, "heading", "blue"),
            ("R113.4", "subsection", 16, "heading", ""),
            ("R118.1", "subsection", 17, "heading", ""),
            ("N1102.5", "table", 5, "cross-reference", ""),
            ("N1102.3(1)", "table", 13, "cross-reference", ""),
            ("M2105.28", "subsection", 12, "cross-reference", ""),
            ("BF102", "section", 8, "cross-reference", ""),
            ("CHAPTER 11", "chapter", 13, "cross-reference", ""),
            ("APPENDIX BA", "appendix", 3, "cross-reference", ""),
            ("ORS 455.320", "statute", 3, "reprint", ""),
            ("OAR 918-480-0140", "rule", 14, "reprint", ""),
        ):
            self.assertIn(locators.Row(CHAPTER_1, *values), rows)
        self.assertFalse([r for r in self.rows if r.kind == "figure"])
        # Chapters of the administrative rules are not chapters of this code.
        self.assertFalse(locators.find("CHAPTER 918", rows=self.rows))

    def test_lookup(self):
        found = locators.find("R110")
        self.assertEqual(
            [(r.page, r.marker) for r in found],
            [(5, "cross-reference"), (14, "heading")],
        )
        self.assertEqual(locators.find("R110", marker="heading"), found[1:])
        self.assertEqual(locators.find("R110", kind="table"), [])
        self.assertEqual(
            locators.link(found[1]),
            "https://www.oregon.gov/bcd/codes-stand/Documents/26orsc-ch01.pdf#page=14",
        )

    def test_matches_the_inventory(self):
        # The inventory reads the stored chapter text by a separate route.
        listed = inventory(
            {"action": "buildingInventory", "discipline": "residential", "prefix": "R1"}
        )["locators"]
        earlier = {
            (r["identifier"], r["page"])
            for r in listed
            if r["source"] == f"BCD {CHAPTER_1}" and r["marker"] == "heading"
        }
        headings = {
            (r.identifier, r.page)
            for r in self.rows
            if r.marker == "heading" and r.kind in {"section", "subsection"}
        }
        self.assertEqual(len(earlier), 138)
        self.assertEqual(earlier, headings)
        refs = [
            (r["page"], r["marker"])
            for r in listed
            if r["source"] == f"BCD {CHAPTER_1}" and r["identifier"] == "R110"
        ]
        self.assertEqual(refs, [(5, "cross-reference"), (14, "heading")])
        row = next(
            r
            for r in listed
            if r["source"] == f"BCD {CHAPTER_1}"
            and r["identifier"] == "R109.1.7"
            and r["marker"] == "heading"
        )
        self.assertEqual((row["marking"], row["scope"]), ("blue", "partial"))
        self.assertIn("summaryPosting", row["rules"])
        self.assertEqual(len(row["rules"]), 11)
        for ref in listed:
            if ref.get("marker") == "cross-reference" and ref["identifier"] == "R109.1.7":
                self.assertEqual(ref["rules"], [])

    def test_problems_are_reported(self):
        def broken(change):
            rows = list(self.rows)
            change(rows)
            return locators.problems(rows)

        def row(*values):
            return locators.Row(CHAPTER_1, *values)

        self.assertTrue(broken(lambda rows: rows.append(rows[0])))
        self.assertTrue(broken(lambda rows: rows.remove(self.rows[2])))
        self.assertTrue(broken(lambda rows: rows.reverse()))
        for extra in (
            row("R118.9", "subsection", 17, "cross-reference", ""),
            row("R118.1.1.1", "subsection", 17, "heading", ""),
            row("R118.2", "subsection", 17, "cross-reference", "blue"),
            row("R118.2", "subsection", 17, "heading", "red"),
            row("R118.2", "subsection", 17, "reprint", ""),
            row("ORS 455.410", "statute", 17, "heading", ""),
            row("Moved buildings", "subsection", 17, "heading", ""),
        ):
            self.assertTrue(broken(lambda rows, extra=extra: rows.append(extra)), extra)
        # A citation of another chapter needs no heading here.
        self.assertFalse(
            broken(lambda rows: rows.append(row("R302.1", "subsection", 17, *MARK)))
        )
        with self.assertRaisesRegex(ValueError, "columns"):
            locators.decode(b"identifier,page\nR101,1\n")


MARK = ("cross-reference", "")


class Parser(unittest.TestCase):
    def test_lead_word_names_the_kind(self):
        text = (
            "see Section R102.2, R109, or N1110. Tables  N1102.3(1) and R301.2 "
            "then Sections R105 through R108 and Figure R301.2(1), with Section "
            "BF102, Chapter 3, OAR Chapter 918, ORS chapter 447 and Appendix BA."
        )
        self.assertEqual(
            list(locators.references(text)),
            [
                ("R102.2", "subsection"),
                ("R109", "section"),
                ("N1110", "section"),
                ("N1102.3(1)", "table"),
                ("R301.2", "table"),
                ("R105", "section"),
                ("R108", "section"),
                ("R301.2(1)", "figure"),
                ("BF102", "section"),
                ("CHAPTER 3", "chapter"),
                ("APPENDIX BA", "appendix"),
            ],
        )
        # Other codes, other standards and statutes are not identifiers here.
        outside = "Section 508.5, Table 2-1, ORS 455.010 and OAR 166-150-0020"
        self.assertEqual(list(locators.references(outside)), [])

    def test_unclear_citations_stop_generation(self):
        for text in (
            "R105.6 at one",
            "ASTM E2190",
            "Section R105.3 applies. R105.4 also",
            f"Section R105.3 and {locators.MASK} R105.4",
            "Section N1102.3(1)",
            "Chapters 3 through 10",
            "Appendices BA and BE",
        ):
            with self.assertRaises(ValueError, msg=text):
                list(locators.references(text))

    def test_headings(self):
        blue, purple = 0x0033CC, 0x6600CC
        cases = (
            (bold(1, f"SECTION R101{DASH}X"), ("R101", "section", "", True)),
            (bold(1, f"PART 2{DASH}X"), ("PART 2", "part", "", True)),
            (
                bold(1, "R101.2 Xy. Zz", colour=blue),
                ("R101.2", "subsection", "blue", True),
            ),
            (plain(1, "R113.3 Xy. Zz"), ("R113.3", "subsection", "", False)),
            (
                line(
                    1,
                    ("R102.5 ", 9, "Arial-BoldMT", purple),
                    ("Xy. ", 9, "Arial-BoldMT", 0),
                ),
                ("R102.5", "subsection", "purple", True),
            ),
            (
                bold(1, "R101.2 Xy.", colour=0x7030A0),
                ("R101.2", "subsection", "purple", True),
            ),
        )
        for given, expected in cases:
            self.assertEqual(locators.heading(given)[:4], expected)
        for given in (
            plain(1, "R102.4.3. Xy"),
            plain(1, "R110 for xy"),
            plain(1, "R109.1.4, the xy"),
            bold(1, "Exception: Xy"),
            bold(1, "R101.2 Xy.", size=8),
        ):
            self.assertIsNone(locators.heading(given))
        for given in (
            plain(1, f"SECTION R101{DASH}X"),
            bold(1, "R101.2 Xy.", colour=0xC00000),
            line(1, ("R10", 9, "Arial-BoldMT", 0), ("1.2 Xy.", 9, "Arial-BoldMT", 0)),
        ):
            with self.assertRaises(ValueError):
                locators.heading(given)

    def test_pages(self):
        pages = [
            [
                # Lines arrive out of reading order and are sorted by position.
                plain(60, "Xy in Section R101.2 and Table R301.2(1), or in OAR"),
                bold(40, "R101.1 Xy. See Section R101 and Appendix BA."),
                bold(30, f"SECTION R101{DASH}X", x=200),
                bold(20, f"PART 1{DASH}X"),
                bold(12, "1 ", size=26),
                bold(10, "CHAPTER ", size=11),
                plain(5, "Chapter 1 of Xy, see Section R999", size=10),
                bold(50, "R101.2 Xy. Zz", colour=0x0033CC),
                plain(70, "Chapter 918, and in Chapter 11."),
                bold(80, "ORS 455.320 xy", size=8, x=72),
                plain(84, "Xy Section R202 and Chapter 4", size=8, x=72),
                bold(90, "455.320 Xy", size=8, x=72),
                bold(99, "Page 1 of 2", size=8),
            ],
            [
                bold(10, "OAR 918-480-0140 xy", size=8),
                bold(20, "918-480-0140 Xy", size=8),
                plain(30, "R101.3 Xy. Zz"),
            ],
        ]
        with self.assertRaisesRegex(ValueError, "weight"):
            locators.locate(pages, CHAPTER_1)
        pages[1][2] = bold(30, "R101.3 Xy. Zz", colour=0x6600CC)
        found = locators.locate(pages, CHAPTER_1)
        self.assertEqual(
            [tuple(r)[1:] for r in found],
            [
                ("CHAPTER 1", "chapter", 1, "heading", ""),
                ("PART 1", "part", 1, "heading", ""),
                ("R101", "section", 1, "heading", ""),
                ("R101.1", "subsection", 1, "heading", ""),
                ("R101.2", "subsection", 1, "heading", "blue"),
                ("ORS 455.320", "statute", 1, "reprint", ""),
                ("R101", "section", 1, *MARK),
                ("R101.2", "subsection", 1, *MARK),
                ("R301.2(1)", "table", 1, *MARK),
                ("CHAPTER 11", "chapter", 1, *MARK),
                ("APPENDIX BA", "appendix", 1, *MARK),
                ("OAR 918-480-0140", "rule", 2, "reprint", ""),
                ("R101.3", "subsection", 2, "heading", "purple"),
            ],
        )
        self.assertEqual(locators.problems(found), [])
        self.assertEqual(locators.decode(locators.encode(found)), found)
        pages[1][1] = bold(20, "918-480-0005 Xy", size=8)
        with self.assertRaisesRegex(ValueError, "reprint"):
            locators.locate(pages, CHAPTER_1)
        with self.assertRaisesRegex(ValueError, "chapter heading"):
            locators.locate([[bold(10, "CHAPTER ", size=11)]], CHAPTER_1)

    def test_other_printings_are_refused(self):
        with tempfile.TemporaryDirectory() as folder:
            path = Path(folder) / "unreviewed.pdf"
            path.write_bytes(b"other printing")
            with self.assertRaisesRegex(ValueError, "reviewed"):
                locators.generate({CHAPTER_1: path})


@unittest.skipUnless(HAVE_PDF, "needs fitz and the cached 26orsc-ch01.pdf")
class Source(unittest.TestCase):
    # Identifiers printed only inside a reprinted rule, outside the code text.
    OUTSIDE = ((14, "R202"),)

    @classmethod
    def setUpClass(cls):
        import fitz

        cls.rows = locators.load()
        with fitz.open(PDF) as book:
            cls.pages = [page.get_text() for page in book]

    def test_snapshot_is_reproducible(self):
        self.assertEqual(
            locators.generate({CHAPTER_1: PDF}), locators.SNAPSHOT.read_bytes()
        )

    def test_every_printed_identifier_is_indexed(self):
        # Plain text extraction is a second route that ignores fonts and layout.
        self.assertEqual(len(self.pages), locators.DOCUMENTS[CHAPTER_1][1])
        indexed = collections.defaultdict(set)
        for row in self.rows:
            if re.fullmatch(locators.NUMBER, row.identifier):
                indexed[row.page].add(row.identifier)
        for page, text in enumerate(self.pages, 1):
            printed = set(locators.TOKEN.findall(text))
            outside = {i for p, i in self.OUTSIDE if p == page}
            self.assertEqual(printed - indexed[page], outside, page)
            self.assertFalse(indexed[page] - printed, page)

    def test_headings_match_plain_text(self):
        numbered = re.compile(r"^([A-Z]\d{3}(?:\.\d+)+) [A-Z]", re.MULTILINE)
        titled = re.compile(rf"^SECTION ([A-Z]\d{{3}}){DASH}", re.MULTILINE)
        found = collections.Counter()
        for page, text in enumerate(self.pages, 1):
            for identifier in numbered.findall(text):
                found[identifier, "subsection", page] += 1
            for identifier in titled.findall(text):
                found[identifier, "section", page] += 1
            if page > 1:
                # PDF ordinals equal the printed page numbers.
                self.assertIn(f"Page {page} of {len(self.pages)}", text)
        expected = collections.Counter(
            (r.identifier, r.kind, r.page)
            for r in self.rows
            if r.marker == "heading" and r.kind in {"section", "subsection"}
        )
        self.assertEqual(found, expected)

    def test_reprints_match_plain_text(self):
        for row in self.rows:
            if row.marker == "reprint":
                number = row.identifier.split()[1]
                text = self.pages[row.page - 1]
                self.assertRegex(text, rf"(?m)^{re.escape(row.identifier)}\b")
                self.assertRegex(text, rf"(?m)^{re.escape(number)} ")


if __name__ == "__main__":
    unittest.main()
