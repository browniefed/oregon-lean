"""The snapshot and parser checks run offline. The PDF checks need fitz and the PDF."""

import collections
import csv
import hashlib
import importlib.util
import os
import re
import tempfile
import unittest
from pathlib import Path

import pfc_locators as locators

PDF = Path(os.environ.get("PFC_2026_EXHIBIT_B_PDF", locators.cache()))
HAVE_PDF = bool(importlib.util.find_spec("fitz")) and PDF.is_file()
ACCESS = locators.ROOT / "audit/pfc-2026-access.csv"
DASH = "\u2014"
RED = 0xFF0000
REVIEW = "review-only"


def line(y, *spans, x=72):
    """Build one text line in the shape PyMuPDF reports."""
    return {
        "bbox": (x, y, 540, y + 12),
        "spans": [
            {"text": text, "size": size, "font": font, "color": colour}
            for text, size, font, colour in spans
        ],
    }


def bold(y, text, size=12, colour=0, **place):
    return line(y, (text, size, "Aptos-Bold", colour), **place)


def plain(y, text, size=12, **place):
    return line(y, (text, size, "Aptos", 0), **place)


def parted(y, number, note, rest="Xy. "):
    """A heading whose parenthesis is printed as its own red span."""
    return line(
        y,
        (number, 12, "Aptos-Bold", 0),
        (note, 12, "Aptos-Bold", RED),
        (rest, 12, "Aptos-Bold", 0),
        ("Zz zz", 12, "Aptos", 0),
    )


def letter(grey=0.753, opacity=0.502):
    return {"fill": (grey, grey, grey), "fill_opacity": opacity}


class Inventory(unittest.TestCase):
    def test_disambiguate_exhibit_and_access_checks(self):
        from building_inventory import inventory

        name = "Portland 2026 Exhibit B headings"
        result = inventory({"discipline": "fire", "prefix": "D103.4"})
        self.assertEqual(result["locatorCounts"][name], 198)
        matches = [r for r in result["locators"] if r["source"] == name]
        self.assertEqual({r["kind"] for r in matches}, {"table", "subsection"})
        for r in matches:
            self.assertEqual(r["status"], "review-only")
            self.assertEqual(r["scope"], "review")
            self.assertEqual(r["rules"], [])
        self.assertTrue(any(r.get("rules") for r in result["locators"]))
        self.assertNotIn(name, inventory({"discipline": "electrical"})["sources"])


class Snapshot(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.raw = locators.SNAPSHOT.read_bytes()
        cls.rows = locators.decode(cls.raw)

    def test_pinned_bytes(self):
        self.assertEqual(hashlib.sha256(self.raw).hexdigest(), locators.SNAPSHOT_SHA256)
        self.assertEqual(locators.encode(self.rows), self.raw)
        self.assertEqual(locators.load(), self.rows)
        self.assertEqual(
            locators.PDF_SHA256,
            "3de8f70a3da7562f4582adb70f194db375a3f29bb8e25bd7dda1a0637db41ac3",
        )
        self.assertEqual(
            locators.URL,
            "https://efiles.portlandoregon.gov/record/18133808/file/document/",
        )
        self.assertEqual(
            locators.cache().stem, hashlib.sha256(locators.URL.encode()).hexdigest()
        )

    def test_rows_hold_locators_only(self):
        # Five closed columns leave no room for a title, a value or body text.
        lines = self.raw.decode("ascii").splitlines()
        self.assertEqual(lines[0], "identifier,kind,page,marker,status")
        shape = re.compile(
            r"(CHAPTER \d{1,2}|APPENDIX [A-Z]|[A-Z]?\d{3,4}(\.\d{1,2}){0,4}[A-E]?),"
            rf"({'|'.join(locators.KINDS)}),[1-9]\d?,"
            rf"({'|'.join(locators.MARKERS)}),{REVIEW}"
        )
        for text in lines[1:]:
            self.assertTrue(shape.fullmatch(text), text)
        for row in self.rows:
            self.assertLessEqual(row.page, locators.PAGES)
            self.assertRegex(row.identifier, f"^{locators.IDENTIFIER[row.kind]}$")
            self.assertEqual("." in row.identifier, row.kind in {"subsection", "table"})

    def test_every_row_is_review_only(self):
        # The printing is draft-marked, so no row can claim more than a review.
        self.assertEqual(locators.STATUS, REVIEW)
        self.assertEqual({r.status for r in self.rows}, {REVIEW})
        self.assertEqual(locators.FIELDS[-1], "status")
        for word in ("adopted", "enacted", "effective", "in-force", "current"):
            self.assertNotIn(word, locators.STATUS)
            self.assertNotIn(word, locators.FIELDS)
            self.assertNotIn(word, locators.MARKERS[:1])
        self.assertIn("DRAFT watermark", locators.__doc__)

    def test_structure(self):
        self.assertEqual(locators.problems(self.rows), [])
        self.assertEqual(
            collections.Counter((r.kind, r.marker) for r in self.rows),
            {
                ("chapter", "heading"): 19,
                ("appendix", "heading"): 2,
                ("section", "heading"): 39,
                ("subsection", "heading"): 60,
                ("subsection", "not-adopted"): 77,
                ("table", "heading"): 1,
            },
        )
        chapters = [
            int(r.identifier.split()[1]) for r in self.rows if r.kind == "chapter"
        ]
        self.assertEqual(
            chapters,
            [1, 2, 3, 4, 5, 6, 9, 11, 12, 20, 22, 23, 27, 33, 35, 55, 56, 57, 61],
        )
        self.assertEqual(
            [r.identifier for r in self.rows if r.kind == "appendix"],
            ["APPENDIX B", "APPENDIX D"],
        )
        # Every page prints at least one heading.
        self.assertEqual({r.page for r in self.rows}, set(range(1, locators.PAGES + 1)))
        self.assertEqual(len({(r.identifier, r.kind) for r in self.rows}), 198)

    def test_sections_outside_appendix_d(self):
        inside = [
            r
            for r in self.rows
            if "APPENDIX D" in (r.identifier, r.kind != "chapter" and locators.home(r))
        ]
        self.assertEqual(len(inside), 15)
        self.assertEqual({r.page for r in inside}, {28, 29, 30, 31})
        outside = [r for r in self.rows if r not in inside]
        self.assertEqual(len(outside), 183)
        self.assertEqual(max(r.page for r in outside), 28)
        sections = [r.identifier for r in outside if r.kind == "section"]
        self.assertEqual(len(sections), 36)
        self.assertEqual(
            sections[:9],
            [str(n) for n in (101, 102, 103, 104, 105, 109, 112, 113, 114)],
        )
        self.assertEqual(sections[-4:], ["5601", "5701", "6101", "B101"])
        by_chapter = collections.Counter(
            locators.home(r) for r in outside if r.kind == "subsection"
        )
        self.assertEqual(by_chapter["CHAPTER 1"], 95)
        self.assertEqual(by_chapter["CHAPTER 9"], 7)
        # Chapter 2 prints defined terms only, and they carry no identifier.
        self.assertNotIn("CHAPTER 2", by_chapter)
        self.assertTrue(locators.find("202", "section", rows=self.rows))

    def test_not_adopted_rows_are_distinct(self):
        marked = [r for r in self.rows if r.marker == "not-adopted"]
        self.assertEqual({r.kind for r in marked}, {"subsection"})
        self.assertEqual(
            collections.Counter(locators.home(r) for r in marked),
            {
                "CHAPTER 1": 68,
                "CHAPTER 3": 2,
                "CHAPTER 12": 2,
                "CHAPTER 20": 1,
                "CHAPTER 22": 1,
                "CHAPTER 27": 1,
                "CHAPTER 55": 1,
                "CHAPTER 57": 1,
            },
        )
        # A heading is one or the other, never both.
        headings = {r.identifier for r in self.rows if r.marker == "heading"}
        self.assertFalse(headings & {r.identifier for r in marked})
        for identifier, marker in (
            ("105.5A", "not-adopted"),
            ("105.5B", "heading"),
            ("105.5.12", "not-adopted"),
            ("105.5.17", "heading"),
            ("105.6.25", "not-adopted"),
            ("109.1", "not-adopted"),
            ("113.4.1", "not-adopted"),
            # A pointer to the city code alone is not a not-adopted mark.
            ("104.10", "heading"),
            ("901.7", "heading"),
            ("6101.3", "heading"),
        ):
            found = locators.find(identifier, rows=self.rows)
            self.assertEqual([r.marker for r in found], [marker], identifier)

    def test_examples(self):
        rows = set(self.rows)
        for values in (
            ("CHAPTER 1", "chapter", 1, "heading"),
            ("101", "section", 1, "heading"),
            ("103.1", "subsection", 2, "not-adopted"),
            ("105.5E", "subsection", 5, "not-adopted"),
            ("105.5.60", "subsection", 11, "heading"),
            ("105.6", "subsection", 11, "heading"),
            ("507", "section", 18, "heading"),
            ("507.5.1.1", "subsection", 19, "heading"),
            ("903.2.1.2.2", "subsection", 20, "heading"),
            ("CHAPTER 11", "chapter", 22, "heading"),
            ("1207", "section", 23, "heading"),
            ("1207.10", "subsection", 23, "heading"),
            ("1207.10.3", "subsection", 23, "not-adopted"),
            ("3314", "section", 25, "heading"),
            ("CHAPTER 57", "chapter", 26, "heading"),
            ("5701", "section", 27, "heading"),
            ("APPENDIX B", "appendix", 28, "heading"),
            ("B101.1", "subsection", 28, "heading"),
            ("D103.4", "table", 29, "heading"),
            ("D103.4", "subsection", 29, "heading"),
            ("D105.1", "subsection", 31, "heading"),
        ):
            self.assertIn(locators.Row(*values, REVIEW), rows)
        # The irregular headings are each a reviewed case of the tracked rows.
        for number in locators.BARE:
            self.assertTrue(locators.find(number, "section", rows=self.rows))
        for number in locators.WORDED:
            self.assertTrue(locators.find(number, "subsection", rows=self.rows))
        for page, number in locators.RESTATED:
            found = locators.find(number, "section", rows=self.rows)
            self.assertEqual([r.page for r in found], [page])

    def test_lookup(self):
        found = locators.find("D103.4")
        self.assertEqual(
            [(r.kind, r.page) for r in found], [("table", 29), ("subsection", 29)]
        )
        self.assertEqual(locators.find("D103.4", kind="table"), found[:1])
        self.assertEqual(locators.find("105.5.1", marker="heading"), [])
        self.assertEqual(locators.find("105.5.3"), [])
        self.assertEqual(
            locators.link(found[0]),
            "https://efiles.portlandoregon.gov/record/18133808/file/document/#page=29",
        )

    def test_matches_the_access_index(self):
        # The Appendix D index was made by hand. Printed pages equal ordinals.
        with ACCESS.open(newline="") as handle:
            earlier = list(csv.DictReader(handle))
        self.assertEqual(len(earlier), 11)
        for old in earlier:
            self.assertEqual(old["page"], old["printedPage"])
            found = locators.find(old["identifier"], "subsection", rows=self.rows)
            self.assertEqual(len(found), 1, old["identifier"])
            # A topic may sit on the page after the one that prints its heading.
            self.assertIn(int(old["page"]) - found[0].page, (0, 1), old["identifier"])

    def test_problems_are_reported(self):
        def broken(change):
            rows = list(self.rows)
            change(rows)
            return locators.problems(rows)

        def row(*values, status=REVIEW):
            return locators.Row(*values, status)

        self.assertTrue(broken(lambda rows: rows.append(rows[-1])))
        self.assertTrue(broken(lambda rows: rows.remove(self.rows[0])))
        self.assertTrue(broken(lambda rows: rows.reverse()))
        section = self.rows.index(locators.find("D104", rows=self.rows)[0])
        self.assertTrue(broken(lambda rows: rows.pop(section)))
        for extra in (
            row("D105.2", "subsection", 31, "heading", status="adopted"),
            row("D105.2", "subsection", 31, "heading", status=""),
            row("D105.2", "subsection", 31, "amended"),
            row("D105.2", "subsection", 32, "heading"),
            row("D105.2", "subsection", 30, "heading"),
            row("D104.4", "subsection", 31, "heading"),
            row("E105.2", "subsection", 31, "heading"),
            row("D106", "section", 31, "not-adopted"),
            row("D102", "section", 31, "heading"),
            row("APPENDIX C", "appendix", 31, "heading"),
            row("CHAPTER 62", "chapter", 31, "heading"),
            row("D105", "subsection", 31, "heading"),
            row("Aerial access", "subsection", 31, "heading"),
        ):
            self.assertTrue(broken(lambda rows, extra=extra: rows.append(extra)), extra)
        for extra in (
            row("D105.2", "subsection", 31, "not-adopted"),
            row("D105.1", "table", 31, "heading"),
            row("D106", "section", 31, "heading"),
            row("APPENDIX E", "appendix", 31, "heading"),
        ):
            self.assertFalse(
                broken(lambda rows, extra=extra: rows.append(extra)), extra
            )
        with self.assertRaisesRegex(ValueError, "columns"):
            locators.decode(b"identifier,page\n101,1\n")


class Parser(unittest.TestCase):
    def test_headings(self):
        cases = (
            (bold(1, "CHAPTER 9 XY ZZ ", size=16), ("CHAPTER 9", "chapter")),
            (bold(1, "CHAPTER 11 XY ", size=16, colour=RED), ("CHAPTER 11", "chapter")),
            (bold(1, "APPENDIX B XY ", size=16), ("APPENDIX B", "appendix")),
            (bold(1, f"SECTION 101{DASH}XY ZZ "), ("101", "section")),
            (bold(1, "SECTION 102-XY"), ("102", "section")),
            (bold(1, f"SECTION 403 {DASH}XY"), ("403", "section")),
            (bold(1, "SECTION 3314- XY ", colour=RED), ("3314", "section")),
            (bold(1, f"SECTION D103{DASH}XY"), ("D103", "section")),
            (bold(1, f"507{DASH}XY ZZ"), ("507", "section")),
            (bold(1, "SECTION 1207.10 XY ZZ. "), ("1207.10", "subsection")),
            (bold(1, f"TABLE D103.4{DASH}XY ZZ", x=19), ("D103.4", "table")),
            (bold(1, "[A] 101.1 Xy. "), ("101.1", "subsection")),
            (bold(1, "A] 105.6 Xy zz. "), ("105.6", "subsection")),
            (bold(1, "105.5B Xy, zz. "), ("105.5B", "subsection")),
            (bold(1, "507.5.1.1 Xy zz. ", x=108), ("507.5.1.1", "subsection")),
            (bold(1, "901.4.8 Xy.  ", colour=RED), ("901.4.8", "subsection")),
            (parted(1, "104.10 ", "(See PCC 31.10.40) "), ("104.10", "subsection")),
            (parted(1, "6101.3 ", "(PCC 31.30.040)"), ("6101.3", "subsection")),
            (
                bold(1, "606.3.5 (See PCC 31.20.120)", colour=RED),
                ("606.3.5", "subsection"),
            ),
        )
        for given, expected in cases:
            self.assertEqual(locators.heading(given), (*expected, "heading"))
        for given, number in (
            (parted(1, "105.5A ", "(Not adopted)"), "105.5A"),
            (parted(1, "105.5.1 ", "(Not adopted)", " Xy. "), "105.5.1"),
            (parted(1, "[A] 103.1 (Not adopted. ", "See PCC 31.10", ") Xy. "), "103.1"),
            (parted(1, "105.5.12 ", "(Not adopted. See 105.5.26)"), "105.5.12"),
            (parted(1, "[A] 105.6.25", "(Not adopted)", "  Xy. "), "105.6.25"),
            (bold(1, "2001.3 (Not  adopted) Xy. "), "2001.3"),
        ):
            self.assertEqual(
                locators.heading(given), (number, "subsection", "not-adopted")
            )
        for given in (
            plain(1, "105.6.1 through 105.6.25 for xy"),
            plain(1, "480.123 and 480.124."),
            plain(1, "D103.4. "),
            plain(1, f"SECTION 101{DASH}XY"),
            bold(1, "31.40.020", colour=RED),
            bold(1, "Exception: "),
            bold(1, "ORS 476.990, 479.990, 480.990 and "),
            bold(1, "PCC 31.10.040 ", colour=RED),
            bold(1, "XY ZZ ", size=16),
            bold(1, "XY ZZ. ", colour=RED),
            bold(1, "AMENDMENTS TO THE 2025 XY", size=14),
            bold(1, "CHAPTER 9 XY", size=14),
        ):
            self.assertIsNone(locators.heading(given))
        self.assertIsNone(locators.heading(bold(1, "SECTION 1207 XY "), 23))
        for given in (
            bold(1, "SECTION 1207 XY "),
            bold(1, "SECTION 1207.1 XY "),
            bold(1, f"606{DASH}XY"),
            bold(1, "105.5.1. Xy"),
            bold(1, "105.5.1, 105.5.2"),
            bold(1, "TABLE D103.4 XY"),
            bold(1, "[A] 105 Xy"),
            bold(1, "D103 xy"),
        ):
            with self.assertRaises(ValueError):
                locators.heading(given)

    def test_pages(self):
        pages = [
            [
                # Lines arrive out of reading order and are sorted by position.
                plain(90, "Xy in Sections 105.1.1 through 105.6.25 and Chapter 2."),
                parted(80, "[A] 105.1 ", "(Not adopted)"),
                bold(70, f"SECTION 105{DASH}XY"),
                bold(60, "CHAPTER 1 XY ZZ ", size=16),
                bold(40, "AMENDMENTS TO THE 2025 XY", size=14, x=112),
                bold(100, "ORS 476.030 ", x=86),
                plain(700, "1 ", x=534),
                plain(110, "105.6.1 through 105.6.25 for xy"),
                plain(720, " "),
            ],
            [
                bold(60, "105.5.1 Xy. "),
                bold(70, "APPENDIX D XY ZZ ", size=16),
                bold(80, f"SECTION D103{DASH}XY"),
                bold(90, f"TABLE D103.4{DASH}XY", x=19),
                bold(100, "D103.4 Xy. "),
                plain(700, "2 ", x=527),
            ],
        ]
        found = locators.locate(pages)
        self.assertEqual(
            [tuple(r) for r in found],
            [
                ("CHAPTER 1", "chapter", 1, "heading", REVIEW),
                ("105", "section", 1, "heading", REVIEW),
                ("105.1", "subsection", 1, "not-adopted", REVIEW),
                ("105.5.1", "subsection", 2, "heading", REVIEW),
                ("APPENDIX D", "appendix", 2, "heading", REVIEW),
                ("D103", "section", 2, "heading", REVIEW),
                ("D103.4", "table", 2, "heading", REVIEW),
                ("D103.4", "subsection", 2, "heading", REVIEW),
            ],
        )
        self.assertEqual(locators.problems(found), [])
        self.assertEqual(locators.decode(locators.encode(found)), found)
        self.assertEqual(locators.encode(found).count(b"\n"), 9)

    def test_unclear_pages_stop_generation(self):
        def page(*lines, number="1 "):
            return [[*lines, plain(700, number, x=534)]]

        self.assertEqual(locators.locate(page(bold(60, "105.5.1 Xy. ")))[0].page, 1)
        # The words outside a heading parenthesis need a review.
        for lines in (
            (bold(60, "105.5.1 Xy. "), plain(70, "Zz is not adopted here.")),
            (plain(60, "Xy (Not"), plain(70, "adopted) zz")),
            (bold(60, "105.5.1 Xy (Not adopted). "),),
            (parted(60, "105.5.1 ", "(Not adopted)"), plain(70, "Not adopted.")),
        ):
            with self.assertRaisesRegex(ValueError, "not adopted"):
                locators.locate(page(*lines))
        # A page whose printed number differs from its ordinal needs a review.
        for number in ("2 ", "i ", "Page 1 "):
            with self.assertRaisesRegex(ValueError, "printed number"):
                locators.locate(page(bold(60, "105.5.1 Xy. "), number=number))
        with self.assertRaisesRegex(ValueError, "printed number"):
            locators.locate([[]])
        with self.assertRaisesRegex(ValueError, "page 1"):
            locators.locate(page(bold(60, "105 Xy")))

    def test_watermark(self):
        self.assertTrue(locators.watermarked([letter()] * 5))
        rules = [{"fill": (0.0, 0.0, 0.0), "fill_opacity": 1.0}, {"fill": None}]
        self.assertTrue(locators.watermarked([*rules, *[letter()] * 5, {}]))
        for drawings in (
            [],
            rules,
            [letter()] * 4,
            [letter()] * 6,
            [letter(opacity=1.0)] * 5,
            [letter(grey=0.0)] * 5,
            [{"fill": (0.753, 0.0, 0.0), "fill_opacity": 0.502}] * 5,
        ):
            self.assertFalse(locators.watermarked(drawings))

    def test_other_printings_are_refused(self):
        with tempfile.TemporaryDirectory() as folder:
            path = Path(folder) / "unreviewed.pdf"
            path.write_bytes(b"other printing")
            with self.assertRaisesRegex(ValueError, "reviewed"):
                locators.generate(path)


@unittest.skipUnless(HAVE_PDF, "needs fitz and a copy of Exhibit B")
class Source(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.pages = locators.read(PDF)

    def test_snapshot_is_reproducible(self):
        self.assertEqual(locators.generate(PDF), locators.SNAPSHOT.read_bytes())

    def test_gate_motion_deletion(self):
        # The PDF text layer still contains both deleted alternatives.
        import fitz

        with fitz.open(PDF) as book:
            page = book[29]
            lines = [
                mark["rect"]
                for mark in page.get_drawings()
                if mark["type"] == "f" and 0 < mark["rect"].height < 1
            ]
            for term, removed in (("horizontal swing", False), ("horizontal slide", False),
                                  ("vertical lift", True), ("vertical pivot", True)):
                (rect,) = page.search_for(term)
                center = (rect.y0 + rect.y1) / 2
                self.assertEqual(any(
                    line.x0 <= rect.x0 + 1 and line.x1 >= rect.x1 - 1
                    and abs(line.y0 - center) < 2 for line in lines
                ), removed, term)

    def test_every_page_is_draft_marked_and_numbered(self):
        import fitz

        self.assertEqual(len(self.pages), locators.PAGES)
        with fitz.open(PDF) as book:
            for page in book:
                self.assertTrue(locators.watermarked(page.get_drawings()), page.number)
        for number, lines in enumerate(self.pages, 1):
            last = max(
                (item for item in lines if locators.shape(item)[0].strip()),
                key=lambda item: (item["bbox"][1], item["bbox"][0]),
            )
            self.assertEqual(locators.shape(last)[0].strip(), str(number))

    def test_no_numbered_bold_line_is_missed(self):
        # Every bold line that opens with a code number is a row or reviewed.
        rows = locators.locate(self.pages)
        opener = re.compile(
            rf"(?:\[?[A-Z]\]\s*)?(?:SECTION |TABLE )?({locators.ROOT_NUMBER})\b"
        )
        for number, lines in enumerate(self.pages, 1):
            here = {r.identifier.partition(".")[0] for r in rows if r.page == number}
            for item in lines:
                text, size, strong = locators.shape(item)
                match = opener.match(text.strip())
                if strong and size == locators.CODE_SIZE and match:
                    self.assertIn(match.group(1), here, number)

    def test_not_adopted_count_matches_the_print(self):
        rows = locators.locate(self.pages)
        for number, lines in enumerate(self.pages, 1):
            lines = sorted(lines, key=lambda item: (item["bbox"][1], item["bbox"][0]))
            text = " ".join(locators.shape(item)[0] for item in lines)
            marked = [r for r in rows if r.page == number and r.marker == "not-adopted"]
            self.assertEqual(len(locators.MENTION.findall(text)), len(marked), number)


if __name__ == "__main__":
    unittest.main()
