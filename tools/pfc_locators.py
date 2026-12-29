"""Locate provisions in Portland's draft-marked fire code exhibit by PDF page.

The snapshot holds an identifier, its kind, a page, one marker and a status.
It holds no titles, body text, requirements, values or table contents.

The source is Exhibit B to Portland Ordinance 192231 as the city's records
system serves it. Every page of that file carries a DRAFT watermark, so every
row has the status review-only. A row says where the file prints a heading.
It does not say that the provision is in force, that the exhibit is the text
the council passed, or what the provision requires. Confirm each one against
the integrated edition before relying on it.

Known limitations:

* Pages are 1-based PDF ordinals. Each equals the page number printed at the
  foot of that page, which is checked on every read.
* A row gives the page where a heading is printed. Nothing records where the
  text of a provision ends or whether it runs onto the next page.
* The exhibit prints amended provisions only. A missing identifier means that
  the exhibit does not print it and nothing more.
* A not-adopted row is a heading that prints the words "Not adopted" in the
  parenthesis after its number. Any other heading is a heading row, which
  does not mean that the provision is adopted.
* Pointers to the Portland City Code printed in such a parenthesis, and the
  boxed notes on statutes, rules and city code, are left out.
* Citations in body text are left out. The numbers there are bare and may
  belong to this code or to another one.
* Defined terms carry no identifier and are left out.
* The "[A]" prefix on some headings and the red print of local wording are
  not recorded. The file prints no legend for either.
* Three headings are printed irregularly and are named in BARE, WORDED and
  RESTATED.
"""

import argparse
import collections
import csv
import hashlib
import io
import re
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
ORDINANCE = "Portland Ordinance 192231"
URL = "https://efiles.portlandoregon.gov/record/18133808/file/document/"
# The one reviewed printing: its SHA-256 and its page count.
PDF_SHA256 = "3de8f70a3da7562f4582adb70f194db375a3f29bb8e25bd7dda1a0637db41ac3"
PAGES = 31
SNAPSHOT = ROOT / "audit/pfc-2026-locations.csv"
SNAPSHOT_SHA256 = "fa60ce9ca0ecabb1d99ad6c087f4e5952ecbc965da2a536ee666a18d3e54839e"
FIELDS = ["identifier", "kind", "page", "marker", "status"]
KINDS = ("chapter", "appendix", "section", "subsection", "table")
MARKERS = ("heading", "not-adopted")
# The only status a draft-marked printing can support.
STATUS = "review-only"
# A section heading printed without the word SECTION.
BARE = {"507"}
# A subsection heading printed with the word SECTION.
WORDED = {"1207.10"}
# A section number printed a second time with no dash, by page.
RESTATED = {(23, "1207")}

Row = collections.namedtuple("Row", FIELDS)

ROOT_NUMBER = r"[A-Z]?\d{3,4}"
NUMBER = rf"{ROOT_NUMBER}(?:\.\d+)+[A-E]?"
IDENTIFIER = {
    "chapter": r"CHAPTER \d+",
    "appendix": r"APPENDIX [A-Z]",
    "section": ROOT_NUMBER,
    "subsection": NUMBER,
    "table": NUMBER,
}
DASH = r"\s*[\u2014-]"
DIVISION = re.compile(r"(CHAPTER) (\d+)\b|(APPENDIX) ([A-Z])\b")
TABLE = re.compile(rf"TABLE ({NUMBER}){DASH}")
SECTION = re.compile(rf"SECTION\s+({ROOT_NUMBER}(?:\.\d+)*)(?![\d.])({DASH})?")
BARE_SECTION = re.compile(rf"({ROOT_NUMBER}){DASH}")
SUBSECTION = re.compile(rf"(?:\[?[A-Z]\]\s*)?({NUMBER})(?![\d.])(?=\s*[A-Z(])")
NOT_ADOPTED = re.compile(r"\s*\(Not\s+adopted\b")
MENTION = re.compile(r"not\s+adopted", re.IGNORECASE)
LIKE = re.compile(rf"(?:\[?[A-Z]\]\s*)?(?:SECTION|TABLE)?\s*{ROOT_NUMBER}(?![\d,])")
DIVISION_SIZE = 16
CODE_SIZE = 12
WATERMARK_GREY = 0.753
WATERMARK_OPACITY = 0.502
WATERMARK_LETTERS = 5


def cache():
    """The source cache names each file by the SHA-256 of its URL."""
    name = hashlib.sha256(URL.encode()).hexdigest()
    return ROOT / ".sources/next/files" / f"{name}.pdf"


def shape(line):
    """Return the text of a line with the first printed span's size and weight."""
    spans = [s for s in line["spans"] if s["text"].strip()]
    text = "".join(s["text"] for s in line["spans"])
    if not spans:
        return text, None, False
    return text, round(spans[0]["size"]), "Bold" in spans[0]["font"]


def heading(line, page=0):
    """Return identifier, kind and marker for a heading line, or None."""
    text, size, bold = shape(line)
    text = text.strip()
    if not bold:
        return None
    if size == DIVISION_SIZE:
        match = DIVISION.match(text)
        if not match:
            return None
        word, number = (g for g in match.groups() if g)
        return f"{word} {number}", word.lower(), "heading"
    if size != CODE_SIZE:
        return None
    found = None
    match = TABLE.match(text)
    if match:
        found = match.group(1), "table"
    match = found is None and SECTION.match(text)
    if match:
        number, dash = match.groups()
        if "." in number:
            if number not in WORDED:
                raise ValueError(f"Review the worded subsection {number}")
            found = number, "subsection"
        elif dash:
            found = number, "section"
        elif (page, number) in RESTATED:
            return None
        else:
            raise ValueError(f"Review the undashed section {number}")
    match = found is None and BARE_SECTION.match(text)
    if match:
        if match.group(1) not in BARE:
            raise ValueError(f"Review the bare section {match.group(1)}")
        found = match.group(1), "section"
    match = found is None and SUBSECTION.match(text)
    if match:
        marker = "not-adopted" if NOT_ADOPTED.match(text, match.end()) else "heading"
        return match.group(1), "subsection", marker
    if found is None:
        if LIKE.match(text):
            raise ValueError(f"Review a heading-like line on page {page}")
        return None
    return (*found, "heading")


def locate(pages):
    """Index pages given as lists of PyMuPDF text lines in any order."""
    found = []
    for page_no, lines in enumerate(pages, 1):
        lines = sorted(lines, key=lambda line: (line["bbox"][1], line["bbox"][0]))
        printed = [text.strip() for text, _, _ in map(shape, lines) if text.strip()]
        if not printed or printed[-1] != str(page_no):
            raise ValueError(f"Review the printed number of page {page_no}")
        marked = 0
        for line in lines:
            label = heading(line, page_no)
            if label:
                found.append(Row(label[0], label[1], page_no, label[2], STATUS))
                marked += label[2] == "not-adopted"
        # Every use of the words must be one that a heading row records.
        if len(MENTION.findall(" ".join(printed))) != marked:
            raise ValueError(f"Review the words not adopted on page {page_no}")
    return found


def home(row):
    """Name the chapter or appendix heading that a section number belongs under."""
    root = row.identifier.partition(".")[0]
    if root[0].isdigit():
        return f"CHAPTER {int(root) // 100}"
    return f"APPENDIX {root[0]}"


def problems(found):
    """Describe every break in the invariants a faithful index must keep."""
    out = []
    seen = set()
    division = section = place = None
    order = []
    for row in found:
        if (
            row.kind not in KINDS
            or row.marker not in MARKERS
            or not re.fullmatch(IDENTIFIER[row.kind], row.identifier)
            or not 1 <= row.page <= PAGES
        ):
            out.append(f"unknown value for {row.identifier}")
            continue
        if row.status != STATUS:
            out.append(f"status of {row.identifier} is not {STATUS}")
        if (row.identifier, row.kind) in seen:
            out.append(f"repeated heading {row.identifier}")
        seen.add((row.identifier, row.kind))
        if row.kind in {"chapter", "appendix"}:
            division, section = row.identifier, None
            number = row.identifier.split()[1]
            place = (1, 0, number) if row.kind == "appendix" else (0, int(number), "")
            order.append((place, 0))
        elif home(row) != division:
            out.append(f"{row.identifier} is outside {home(row)}")
        elif row.kind == "section":
            section = row.identifier
            order.append((place, int(re.sub(r"\D", "", section))))
        elif row.identifier.partition(".")[0] != section:
            out.append(f"{row.identifier} is outside its section")
        if row.marker == "not-adopted" and row.kind != "subsection":
            out.append(f"not-adopted marker on {row.kind} {row.identifier}")
    if order != sorted(order):
        out.append("chapters, appendices or sections out of order")
    pages = [row.page for row in found]
    if pages != sorted(pages):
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
        raise ValueError("Unexpected Portland fire code locator columns")
    return [Row(**dict(r, page=int(r["page"]))) for r in reader]


def load():
    """Return the tracked rows after checking the pinned snapshot digest."""
    raw = SNAPSHOT.read_bytes()
    if hashlib.sha256(raw).hexdigest() != SNAPSHOT_SHA256:
        raise ValueError("Recheck the Portland fire code locators")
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
    """Return the address of the page a row points to in the city's records."""
    return f"{URL}#page={row.page}"


def watermarked(drawings):
    """Say whether a page's drawings include the five grey DRAFT outlines."""
    letters = [
        d
        for d in drawings
        if d.get("fill")
        and all(abs(c - WATERMARK_GREY) < 0.01 for c in d["fill"])
        and abs((d.get("fill_opacity") or 0) - WATERMARK_OPACITY) < 0.01
    ]
    return len(letters) == WATERMARK_LETTERS


def read(pdf):
    """Return the text lines of each page of the reviewed printing."""
    raw = pdf.read_bytes()
    if hashlib.sha256(raw).hexdigest() != PDF_SHA256:
        raise ValueError(
            "Expected the reviewed Exhibit B. Check any revised PDF separately."
        )
    import fitz

    flags = fitz.TEXTFLAGS_DICT & ~fitz.TEXT_PRESERVE_IMAGES
    with fitz.open(stream=raw, filetype="pdf") as book:
        if len(book) != PAGES:
            raise ValueError("Unexpected page count")
        for page in book:
            if not watermarked(page.get_drawings()):
                raise ValueError(
                    f"Review the status: page {page.number + 1} has no draft watermark"
                )
        return [
            [
                line
                for block in page.get_text("dict", flags=flags)["blocks"]
                for line in block.get("lines", ())
            ]
            for page in book
        ]


def generate(pdf=None):
    """Index the exhibit from a given path or from the source cache."""
    found = locate(read(pdf or cache()))
    errors = problems(found)
    if errors:
        raise ValueError("Review before regeneration: " + "; ".join(errors))
    return encode(found)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    parser.add_argument("pdf", nargs="?", type=Path, help="A local copy of Exhibit B")
    parser.add_argument(
        "--write",
        action="store_true",
        help="Regenerate the tracked identifier snapshot",
    )
    args = parser.parse_args()
    data = generate(args.pdf)
    if args.write:
        SNAPSHOT.write_bytes(data)
    elif not SNAPSHOT.is_file() or SNAPSHOT.read_bytes() != data:
        raise SystemExit("Portland fire code locator snapshot differs")
    digest = hashlib.sha256(data).hexdigest()
    if digest != SNAPSHOT_SHA256:
        raise SystemExit(f"Update SNAPSHOT_SHA256 to {digest}")
    print(f"{len(data.splitlines()) - 1} locators, SHA-256 {digest}")
