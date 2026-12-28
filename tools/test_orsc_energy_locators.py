"""The snapshot checks run offline. The PDF checks need fitz and the cached chapter."""

import collections
import hashlib
import importlib.util
import os
import re
import tempfile
import unittest
from pathlib import Path

import orsc_energy_locators as locators

PDF = Path(os.environ.get("ORSC_ENERGY_PDF", locators.CACHE))
HAVE_PDF = bool(importlib.util.find_spec("fitz")) and PDF.is_file()


class Snapshot(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.raw = locators.SNAPSHOT.read_bytes()
        cls.rows = locators.decode(cls.raw)

    def test_pinned_bytes(self):
        self.assertEqual(hashlib.sha256(self.raw).hexdigest(), locators.SNAPSHOT_SHA256)
        self.assertEqual(locators.encode(self.rows), self.raw)
        self.assertEqual(
            locators.CACHE.stem, hashlib.sha256(locators.URL.encode()).hexdigest()
        )

    def test_rows_hold_locators_only(self):
        # Four closed columns leave no room for a title, a value or body text.
        lines = self.raw.decode("ascii").splitlines()
        self.assertEqual(lines[0], ",".join(locators.FIELDS))
        shape = re.compile(
            rf"({locators.IDENTIFIER}),({'|'.join(locators.KINDS)}),"
            rf"([1-9]\d?),({'|'.join(locators.MARKERS)})"
        )
        for line in lines[1:]:
            self.assertTrue(shape.fullmatch(line), line)
        for identifier, kind, page, _ in self.rows:
            self.assertLessEqual(page, locators.PDF_PAGES)
            self.assertEqual(
                "(" in identifier, kind == "table" and identifier[-1] == ")"
            )
            self.assertEqual("." not in identifier, kind == "section")

    def test_structure(self):
        self.assertEqual(locators.problems(self.rows), [])
        counts = collections.Counter((kind, marker) for _, kind, _, marker in self.rows)
        self.assertEqual(
            counts,
            {
                ("section", "heading"): 16,
                ("subsection", "heading"): 124,
                ("table", "heading"): 12,
                ("table", "continuation"): 4,
                ("section", "cross-reference"): 25,
                ("subsection", "cross-reference"): 84,
                ("table", "cross-reference"): 36,
            },
        )
        sections = [r[0] for r in self.rows if r[1] == "section" and r[3] == "heading"]
        self.assertEqual(sections, [f"N11{n:02}" for n in range(1, 17)])

    def test_headings_follow_code_order(self):
        def key(identifier):
            return [int(n) for n in re.findall(r"\d+", identifier)]

        for kind in ("subsection", "table"):
            order = [key(r[0]) for r in self.rows if r[1] == kind and r[3] == "heading"]
            self.assertEqual(order, sorted(order), kind)
        numbers = collections.defaultdict(set)
        for identifier, kind, _, marker in self.rows:
            if kind == "subsection" and marker == "heading":
                parent, _, last = identifier.rpartition(".")
                numbers[parent].add(int(last))
        for parent, found in numbers.items():
            self.assertEqual(found, set(range(1, len(found) + 1)), parent)

    def test_examples(self):
        rows = set(self.rows)
        for row in (
            ("N1101", "section", 1, "heading"),
            ("N1102.5", "subsection", 4, "heading"),
            ("N1102.5", "table", 4, "heading"),
            ("N1104.2.9.1.1", "subsection", 11, "heading"),
            ("N1110.5.2(1)", "table", 19, "heading"),
            ("N1110.5.2(1)", "table", 22, "continuation"),
            ("N1114.3(1)", "table", 27, "continuation"),
            ("N1105.3", "subsection", 1, "cross-reference"),
            ("N1116.1", "subsection", 30, "heading"),
        ):
            self.assertIn(row, rows)
        continued = [r[2] for r in self.rows if r[3] == "continuation"]
        self.assertEqual(continued, [20, 21, 22, 27])
        self.assertFalse([r for r in self.rows if r[1] == "figure"])

    def test_problems_are_reported(self):
        def broken(change):
            rows = list(self.rows)
            change(rows)
            return locators.problems(rows)

        self.assertTrue(broken(lambda rows: rows.append(rows[0])))
        self.assertTrue(broken(lambda rows: rows.pop(0)))
        self.assertTrue(broken(lambda rows: rows.reverse()))
        self.assertTrue(
            broken(
                lambda rows: rows.append(
                    ("N1116.9", "subsection", 30, "cross-reference")
                )
            )
        )
        self.assertTrue(
            broken(
                lambda rows: rows.append(("N1116.1(1)", "table", 30, "continuation"))
            )
        )
        with self.assertRaisesRegex(ValueError, "columns"):
            locators.decode(b"identifier,page\nN1101,1\n")


class Citations(unittest.TestCase):
    def test_lead_word_names_the_kind(self):
        text = (
            "see Section N1102.2, N1109, or N1110. Tables  N1102.3(1) and N1102.3(2) "
            "then Sections N1105 through N1108 and Table N1102.5, or Figure N1104.5(1)."
        )
        self.assertEqual(
            list(locators.references(text)),
            [
                ("N1102.2", "subsection"),
                ("N1109", "section"),
                ("N1110", "section"),
                ("N1102.3(1)", "table"),
                ("N1102.3(2)", "table"),
                ("N1105", "section"),
                ("N1108", "section"),
                ("N1102.5", "table"),
                ("N1104.5(1)", "figure"),
            ],
        )
        self.assertEqual(list(locators.references("Section R806.5 and ASTM E2190")), [])

    def test_unclear_citations_stop_generation(self):
        for text in (
            "N1105.6 at one",
            "Section N1105.3 applies. N1105.4 also",
            f"Section N1105.3 and {locators.MASK} N1105.4",
            "Section N1102.3(1)",
            "Table N1102",
        ):
            with self.assertRaises(ValueError, msg=text):
                list(locators.references(text))

    def test_other_printings_are_refused(self):
        with tempfile.TemporaryDirectory() as folder:
            path = Path(folder) / "unreviewed.pdf"
            path.write_bytes(b"other printing")
            with self.assertRaisesRegex(ValueError, "reviewed"):
                locators.generate(path)


@unittest.skipUnless(HAVE_PDF, "needs fitz and the cached 26orsc-ch11.pdf")
class Source(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        import fitz

        cls.rows = locators.decode(locators.SNAPSHOT.read_bytes())
        with fitz.open(PDF) as book:
            cls.pages = [page.get_text() for page in book]

    def test_snapshot_is_reproducible(self):
        self.assertEqual(locators.generate(PDF), locators.SNAPSHOT.read_bytes())

    def test_every_printed_identifier_is_indexed(self):
        # Plain text extraction is a second route that ignores fonts and layout.
        self.assertEqual(len(self.pages), locators.PDF_PAGES)
        indexed = collections.defaultdict(set)
        for identifier, _, page, _ in self.rows:
            indexed[page].add(identifier)
        for page, text in enumerate(self.pages, 1):
            printed = set(locators.TOKEN.findall(text))
            self.assertEqual(indexed[page], printed, page)

    def test_headings_match_plain_text(self):
        numbered = re.compile(rf"^({locators.IDENTIFIER}) [A-Z]", re.MULTILINE)
        titled = re.compile(
            rf"^(SECTION|TABLE|FIGURE) ({locators.IDENTIFIER})(?![\d(])", re.MULTILINE
        )
        found = collections.Counter()
        for page, text in enumerate(self.pages, 1):
            for identifier in numbered.findall(text):
                found[identifier, "subsection", page] += 1
            for word, identifier in titled.findall(text):
                found[identifier, word.lower(), page] += 1
        expected = collections.Counter(
            (identifier, kind, page)
            for identifier, kind, page, marker in self.rows
            if marker != "cross-reference"
        )
        self.assertEqual(found, expected)
        for identifier, kind, page, marker in self.rows:
            if kind == "table" and marker != "cross-reference":
                line = re.search(
                    rf"^TABLE {re.escape(identifier)}(?!\d).*$",
                    self.pages[page - 1],
                    re.MULTILINE,
                )
                self.assertEqual("continued" in line.group(0), marker == "continuation")


if __name__ == "__main__":
    unittest.main()
