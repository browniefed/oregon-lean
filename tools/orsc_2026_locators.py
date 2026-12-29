"""Locate 2026 ORSC provisions outside Chapter 11 by PDF page, without copying them.

The snapshot holds a document key, an identifier, its kind, a PDF page ordinal,
one marker and the colour class of a heading number. It holds no titles, body
text, requirements, values or table contents.

Oregon's Building Codes Division has published two parts of the enacted 2026
code on its own site: Chapter 1 and Chapter 11. Chapter 11 is indexed by
orsc_energy_locators.py. This module covers Chapter 1, the only other part.
DOCUMENTS takes a further chapter once the division posts one and it has been
reviewed. The integrated book is a publisher edition and is not read here.

Known limitations:

* Pages are 1-based PDF ordinals. They equal the page numbers printed from
  page 2 on.
* A heading row gives the page where the heading is printed. Nothing records
  where the text of a provision ends or whether it runs onto the next page.
* Cross-references are one row per identifier, kind and page however often
  the page cites it, and they carry no position within the page.
* A cited range yields its two endpoints only.
* Cross-references are read from the code text alone. Citations inside the
  cover note and inside the reprinted statutes and rules are left out.
* Only identifiers of this code are kept: chapters, parts, appendices and
  lettered section or table numbers. Sections of other codes, tables of other
  standards, numbered exceptions and list items are left out.
* Statutes and rules cited in the code text are left out. A reprint row marks
  only the page where the division reprints an ORS or OAR section beside the
  code. It names the section and drops any subsection pinpoint.
* The marking column gives the print colour of a heading number, as the
  legend on page 1 uses colour: blue for an Oregon addition and purple for new
  model code language. Two purple shades are printed and both are recorded as
  purple. An empty marking says nothing about the text under the heading.
* Sections printed as reserved or as not adopted are ordinary heading rows.
"""

import argparse
import collections
import csv
import hashlib
import io
import re
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
BASE = "https://www.oregon.gov/bcd/codes-stand/Documents/"
# One reviewed printing per document: its SHA-256 and its page count.
DOCUMENTS = {
    "26orsc-ch01": (
        "b88c55270fcdb3a758b8667965398f1406195c9a1134a7b5e5d9c7e97d32cbd2",
        17,
    ),
}
SNAPSHOT = ROOT / "audit/orsc-2026-provisions.csv"
SNAPSHOT_SHA256 = "ac8da69fa4ad2b6c7fe7e2c07943804727103d78106c74d02e244142bc38aabb"
FIELDS = ["document", "identifier", "kind", "page", "marker", "marking"]
KINDS = (
    "chapter",
    "part",
    "section",
    "subsection",
    "table",
    "figure",
    "appendix",
    "statute",
    "rule",
)
MARKERS = ("heading", "reprint", "cross-reference")
MARKINGS = ("", "blue", "purple")
COLOURS = {0x000000: "", 0x0033CC: "blue", 0x6600CC: "purple", 0x7030A0: "purple"}
# Subsection headings whose number is not printed in bold.
PLAIN = {("26orsc-ch01", "R113.3"), ("26orsc-ch01", "R113.4")}
# Citations of this document's own sections that have no heading in it.
UNRESOLVED = set()

Row = collections.namedtuple("Row", FIELDS)

NUMBER = r"[A-Z]{1,2}\d{3,4}(?:\.\d+)*(?:\(\d+\))?"
IDENTIFIER = (
    rf"(?:{NUMBER}|CHAPTER \d+|PART \d+|APPENDIX [A-Z]{{2}}"
    r"|ORS \d+[A-Z]?\.\d+|OAR \d{3}-\d{3}-\d{4})"
)
TOKEN = re.compile(rf"(?<![A-Za-z0-9.-]){NUMBER}(?![\d-])")
SECTION = re.compile(r"SECTION ([A-Z]{1,2}\d{3,4})\u2014")
SUBSECTION = re.compile(r"([A-Z]{1,2}\d{3,4}(?:\.\d+)+) (?=[A-Z])")
PART = re.compile(r"PART (\d+)\u2014")
LAW = re.compile(r"(ORS|OAR) (\d+[A-Z]?\.\d+|\d{3}-\d{3}-\d{4})(?![\d-])")
LEAD = re.compile(r"\b(section|table|figure)s?\s+$", re.IGNORECASE)
JOIN = re.compile(r"\s*(?:,|,?\s*\b(?:and|or|through))\s*")
CHAPTER = re.compile(r"\b(?<!OAR )(?<!ORS )(chapters?)\s+(\d+)", re.IGNORECASE)
APPENDIX = re.compile(r"\b(appendix|appendices)\s+([A-Z]{2})\b", re.IGNORECASE)
MASK = "\x00"
CODE_SIZE = 9
NOTE_SIZE = 8


def url(document):
    return f"{BASE}{document}.pdf"


def cache(document):
    """The source cache names each file by the SHA-256 of its URL."""
    name = hashlib.sha256(url(document).encode()).hexdigest()
    return ROOT / ".sources/next/files" / f"{name}.pdf"


def kind_of(word, identifier):
    word = word.lower()
    if word == "section" and "(" not in identifier:
        return "subsection" if "." in identifier else "section"
    if word in {"table", "figure"}:
        return word
    raise ValueError(f"Review the kind of {word} {identifier} before regeneration")


def shape(line):
    """Return the text of a line with the first printed span's size and weight."""
    spans = [s for s in line["spans"] if s["text"].strip()]
    text = "".join(s["text"] for s in line["spans"])
    if not spans:
        return text, None, False
    return text, round(spans[0]["size"]), "Bold" in spans[0]["font"]


def marking(line, identifier):
    """Name the colour of the span that prints a heading number."""
    for span in line["spans"]:
        if identifier in span["text"]:
            if span["color"] not in COLOURS:
                raise ValueError(f"Review the colour of {identifier}")
            return COLOURS[span["color"]]
    raise ValueError(f"Review the split heading {identifier} before regeneration")


def heading(line):
    """Return identifier, kind, marking, bold flag and matched prefix, or None."""
    text, size, bold = shape(line)
    if size != CODE_SIZE:
        return None
    stripped = text.lstrip()
    for pattern, kind in ((SECTION, "section"), (PART, "part")):
        match = pattern.match(stripped)
        if match:
            if not bold:
                raise ValueError(f"Review plain {kind} heading {match.group(1)}")
            identifier = match.group(1)
            colour = marking(line, identifier)
            if kind == "part":
                identifier = f"PART {identifier}"
            return identifier, kind, colour, bold, match.group(0)
    match = SUBSECTION.match(stripped)
    if match:
        identifier = match.group(1)
        return identifier, "subsection", marking(line, identifier), bold, match.group(0)
    return None


def references(text):
    """Yield each cited identifier of this code with the kind its lead word names."""
    kind_word = None
    last = None
    for match in TOKEN.finditer(text):
        lead = LEAD.search(text, 0, match.start())
        if lead:
            kind_word = lead.group(1)
        elif last is None or not JOIN.fullmatch(text, last, match.start()):
            raise ValueError(
                f"Review unlabelled identifier {match.group(0)} before regeneration"
            )
        last = match.end()
        yield match.group(0), kind_of(kind_word, match.group(0))
    for pattern, kind in ((CHAPTER, "chapter"), (APPENDIX, "appendix")):
        for match in pattern.finditer(text):
            word, number = match.groups()
            if word.lower() != kind:
                raise ValueError(f"Review the {kind} list at {number}")
            yield f"{kind.upper()} {number}", kind


def reprints(notes):
    """Yield the position and the statute or rule each reprint box names.

    Notes are the bold small-print lines of a page as text and position. A box
    opens with a line that starts with the full citation. The next such line
    starts with the bare number of the same section.
    """
    for (text, y), (after, _) in zip(notes, notes[1:] + [("", None)]):
        match = LAW.match(text.lstrip())
        if not match:
            continue
        series, number = match.groups()
        if not after.lstrip().startswith(number):
            raise ValueError(f"Review the reprint of {series} {number}")
        yield y, f"{series} {number}", "statute" if series == "ORS" else "rule", ""


def locate(pages, document):
    """Index pages given as lists of PyMuPDF text lines in any order."""
    found = []
    for page_no, lines in enumerate(pages, 1):
        lines = sorted(lines, key=lambda line: (line["bbox"][1], line["bbox"][0]))
        shapes = [shape(line) for line in lines]
        structure = []
        parts = []
        for index, line in enumerate(lines):
            text, size, bold = shapes[index]
            if bold and text.strip() == "CHAPTER":
                number = shapes[index + 1][0].strip() if index + 1 < len(lines) else ""
                if not number.isdigit():
                    raise ValueError("Review the chapter heading before regeneration")
                structure.append((line["bbox"][1], f"CHAPTER {number}", "chapter", ""))
            if size != CODE_SIZE:
                continue
            label = heading(line)
            if label:
                identifier, kind, colour, bold, prefix = label
                if kind == "subsection" and bold == ((document, identifier) in PLAIN):
                    raise ValueError(f"Review the weight of heading {identifier}")
                structure.append((line["bbox"][1], identifier, kind, colour))
                # Mask the heading so it cannot join a list cited before it.
                text = text.replace(prefix, MASK, 1)
            parts.append(text)
        structure += reprints(
            [
                (text, line["bbox"][1])
                for line, (text, size, bold) in zip(lines, shapes)
                if bold and size == NOTE_SIZE
            ]
        )
        for _, identifier, kind, colour in sorted(structure, key=lambda r: r[0]):
            marker = "reprint" if kind in {"statute", "rule"} else "heading"
            found.append(Row(document, identifier, kind, page_no, marker, colour))
        seen = set()
        # Collapse line ends so that a wrapped citation reads as one phrase.
        for identifier, kind in references(" ".join(" ".join(parts).split())):
            if (identifier, kind) not in seen:
                seen.add((identifier, kind))
                found.append(
                    Row(document, identifier, kind, page_no, "cross-reference", "")
                )
    return found


def problems(found):
    """Describe every break in the invariants a faithful index must keep."""
    out = []
    first = {}
    place = []
    for row in found:
        key = (row.document, row.identifier, row.kind)
        place.append((list(DOCUMENTS).index(row.document), row.page))
        if (
            row.kind not in KINDS
            or row.marker not in MARKERS
            or row.marking not in MARKINGS
            or not re.fullmatch(IDENTIFIER, row.identifier)
        ):
            out.append(f"unknown value for {row.identifier}")
        elif (row.marker == "reprint") != (row.kind in {"statute", "rule"}):
            out.append(f"marker of {row.identifier} does not fit its kind")
        elif row.marker != "heading":
            if row.marking:
                out.append(f"marking on {row.marker} {row.identifier}")
        else:
            if key in first:
                out.append(f"repeated heading {row.identifier}")
            first[key] = row.page
            if row.kind in {"section", "subsection"}:
                parent = row.identifier.rpartition(".")[0]
                parent_kind = "subsection" if "." in parent else "section"
                known = first.get((row.document, parent, parent_kind), row.page + 1)
                if parent and known > row.page:
                    out.append(f"{row.identifier} precedes its parent {parent}")
    own = {(d, i) for d, i, kind in first if kind == "section"}
    unresolved = {
        (r.document, r.identifier, r.kind, r.page)
        for r in found
        if r.marker == "cross-reference"
        and (r.document, r.identifier.partition(".")[0].partition("(")[0]) in own
        and (r.document, r.identifier, r.kind) not in first
    }
    for document, identifier, kind, page in sorted(unresolved ^ UNRESOLVED):
        out.append(f"unresolved list differs at {kind} {identifier} page {page}")
    if len(set(found)) != len(found):
        out.append("repeated row")
    if place != sorted(place):
        out.append("pages out of order")
    return out


def encode(found):
    out = io.StringIO()
    writer = csv.writer(out, lineterminator="\n")
    writer.writerow(FIELDS)
    writer.writerows(found)
    return out.getvalue().encode("ascii")


def decode(raw):
    reader = csv.DictReader(io.StringIO(raw.decode("ascii")))
    if reader.fieldnames != FIELDS:
        raise ValueError("Unexpected ORSC provision locator columns")
    return [Row(**dict(r, page=int(r["page"]))) for r in reader]


def load():
    """Return the tracked rows after checking the pinned snapshot digest."""
    raw = SNAPSHOT.read_bytes()
    if hashlib.sha256(raw).hexdigest() != SNAPSHOT_SHA256:
        raise ValueError("Recheck the 2026 ORSC provision locators")
    return decode(raw)


def find(identifier, kind=None, marker=None, rows=None):
    """Return the rows for one identifier, optionally of one kind or marker."""
    return [
        row
        for row in (load() if rows is None else rows)
        if row.identifier == identifier
        and kind in (None, row.kind)
        and marker in (None, row.marker)
    ]


def link(row):
    """Return the official address of the page a row points to."""
    return f"{url(row.document)}#page={row.page}"


def read(pdf, document):
    """Return the text lines of each page of one reviewed printing."""
    digest, count = DOCUMENTS[document]
    raw = pdf.read_bytes()
    if hashlib.sha256(raw).hexdigest() != digest:
        raise ValueError(
            f"Expected the reviewed {document}. Check any revised PDF separately."
        )
    import fitz

    flags = fitz.TEXTFLAGS_DICT & ~fitz.TEXT_PRESERVE_IMAGES
    with fitz.open(stream=raw, filetype="pdf") as book:
        if len(book) != count:
            raise ValueError("Unexpected page count")
        return [
            [
                line
                for block in page.get_text("dict", flags=flags)["blocks"]
                for line in block.get("lines", ())
            ]
            for page in book
        ]


def generate(pdfs=None):
    """Index every document. Give a path per document or use the source cache."""
    found = []
    for document in DOCUMENTS:
        pdf = (pdfs or {}).get(document) or cache(document)
        found += locate(read(pdf, document), document)
    errors = problems(found)
    if errors:
        raise ValueError("Review before regeneration: " + "; ".join(errors))
    return encode(found)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    parser.add_argument(
        "pdf",
        nargs="*",
        metavar="document=path",
        help=f"A local copy of a document, one of: {', '.join(DOCUMENTS)}",
    )
    parser.add_argument(
        "--write",
        action="store_true",
        help="Regenerate the tracked identifier snapshot",
    )
    args = parser.parse_args()
    given = {}
    for pair in args.pdf:
        document, _, path = pair.partition("=")
        if document not in DOCUMENTS or not path:
            parser.error(f"Unknown document in {pair}")
        given[document] = Path(path)
    data = generate(given)
    if args.write:
        SNAPSHOT.write_bytes(data)
    elif not SNAPSHOT.is_file() or SNAPSHOT.read_bytes() != data:
        raise SystemExit("ORSC provision locator snapshot differs")
    digest = hashlib.sha256(data).hexdigest()
    if digest != SNAPSHOT_SHA256:
        raise SystemExit(f"Update SNAPSHOT_SHA256 to {digest}")
    print(f"{len(data.splitlines()) - 1} locators, SHA-256 {digest}")
