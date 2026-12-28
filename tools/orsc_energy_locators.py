"""Locate 2026 ORSC Chapter 11 identifiers by PDF page, without copying the chapter.

The snapshot holds identifiers, their kind, a PDF page ordinal and one marker.
It holds no titles, body text, requirements, values or table contents.

Known limitations:

* Pages are 1-based PDF ordinals.
* A heading row gives the page where the heading is printed. Nothing records
  where a section's text or a table's body ends, and a table that runs over a
  page break without a repeated heading has no continuation row.
* Cross-references are one row per identifier, kind and page however often
  the page cites it, and they carry no position within the page.
* A cited range such as "N1105 through N1108" yields its two endpoints only.
* Only N11 identifiers are kept. Citations of other chapters, standards,
  numbered exceptions, list items, footnotes and Equation 11-1 are left out,
  as are the chapter and part headings and the defined terms of N1103.
* The chapter has no figure headings and cites no figures. The kind is still
  recognized so that a revised printing fails loudly instead of losing one.
* UNRESOLVED lists citations whose target has no heading in this chapter.
  They are reported as printed and are not corrected or redirected.
"""

import argparse
import csv
import hashlib
import io
import re
from pathlib import Path

URL = "https://www.oregon.gov/bcd/codes-stand/Documents/26orsc-ch11.pdf"
PDF_SHA256 = "3ff17ae228ed49c7d3063193a6ab44ad60b8345ab1d1516127716323f21130a4"
PDF_PAGES = 30
ROOT = Path(__file__).resolve().parents[1]
# The source cache names each file by the SHA-256 of its URL.
CACHE = ROOT / ".sources/next/files" / f"{hashlib.sha256(URL.encode()).hexdigest()}.pdf"
SNAPSHOT = ROOT / "audit/orsc-2026-energy.csv"
SNAPSHOT_SHA256 = "c539912a584bc41a8dde41c75bc0b9e1f1a44c976a50e17f10f427f186a1bb01"
FIELDS = ["identifier", "kind", "page", "marker"]
KINDS = ("section", "subsection", "table", "figure")
MARKERS = ("heading", "continuation", "cross-reference")
UNRESOLVED = {
    ("N1101.1(1)", "table", 19),
    ("N1109.3", "table", 18),
    ("N1109.5.5", "subsection", 17),
    ("N1110.4.2(1)", "table", 23),
}

IDENTIFIER = r"N11\d\d(?:\.\d+)*(?:\(\d+\))?"
TOKEN = re.compile(rf"(?<![A-Za-z0-9.]){IDENTIFIER}")
HEADING = re.compile(rf"(?:(SECTION|TABLE|FIGURE)\s+)?({IDENTIFIER})(?![\d(])")
LEAD = re.compile(r"\b(section|table|figure)s?\s+$", re.IGNORECASE)
JOIN = re.compile(r"\s*(?:,|,?\s*\b(?:and|or|through))\s*")
MASK = "\x00"


def kind_of(word, identifier):
    word = word.lower()
    plain = "(" not in identifier
    if word == "section" and plain:
        return "subsection" if "." in identifier else "section"
    if word in {"table", "figure"} and "." in identifier:
        return word
    raise ValueError(f"Review the kind of {word} {identifier} before regeneration")


def heading(line):
    """Return the identifier, kind and matched prefix of a heading line."""
    spans = [s for s in line["spans"] if s["text"].strip()]
    if not spans or "Bold" not in spans[0]["font"]:
        return None
    text = "".join(s["text"] for s in line["spans"])
    match = HEADING.match(text.lstrip())
    if not match:
        return None
    word, identifier = match.groups()
    if word is None:
        # A numbered subsection heading runs into its text on the same line.
        word = "section"
        if "." not in identifier:
            raise ValueError(f"Review bare heading {identifier} before regeneration")
    elif word == "SECTION" and "." in identifier:
        raise ValueError(f"Review section heading {identifier} before regeneration")
    marker = "continuation" if "continued" in text.lower() else "heading"
    if marker == "continuation" and word == "section":
        raise ValueError(f"Review continued section {identifier} before regeneration")
    return identifier, kind_of(word, identifier), marker, match.group(0)


def references(text):
    """Yield each cited identifier with the kind named by its lead word."""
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


def locate(book):
    found = []
    for page_no, page in enumerate(book, 1):
        parts = []
        for block in page.get_text("dict")["blocks"]:
            for line in block.get("lines", []):
                text = "".join(s["text"] for s in line["spans"])
                label = heading(line)
                if label:
                    identifier, kind, marker, prefix = label
                    found.append((identifier, kind, page_no, marker))
                    # Mask the heading so it cannot join a list cited before it.
                    text = text.replace(prefix, MASK, 1)
                parts.append(text)
        seen = set()
        for identifier, kind in references(" ".join(parts)):
            if (identifier, kind) not in seen:
                seen.add((identifier, kind))
                found.append((identifier, kind, page_no, "cross-reference"))
    return found


def problems(found):
    """Describe every break in the invariants a faithful index must keep."""
    out = []
    first = {}
    for identifier, kind, page, marker in found:
        key = (identifier, kind)
        if kind not in KINDS or marker not in MARKERS:
            out.append(f"unknown kind or marker for {identifier}")
        elif marker == "heading":
            if key in first:
                out.append(f"repeated heading {identifier}")
            first[key] = page
            parent = identifier.partition("(")[0]
            if kind in {"section", "subsection"}:
                parent = identifier.rpartition(".")[0]
            parent_kind = "subsection" if "." in parent else "section"
            if parent and first.get((parent, parent_kind), page + 1) > page:
                out.append(f"{kind} {identifier} precedes its parent {parent}")
        elif marker == "continuation" and first.get(key, page) >= page:
            out.append(f"continuation of {identifier} without an earlier heading")
    unresolved = {
        (identifier, kind, page)
        for identifier, kind, page, marker in found
        if marker == "cross-reference" and (identifier, kind) not in first
    }
    for identifier, kind, page in sorted(unresolved ^ UNRESOLVED):
        out.append(f"unresolved list differs at {kind} {identifier} page {page}")
    if len(set(found)) != len(found):
        out.append("repeated row")
    if [r[2] for r in found] != sorted(r[2] for r in found):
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
        raise ValueError("Unexpected ORSC energy locator columns")
    return [(r["identifier"], r["kind"], int(r["page"]), r["marker"]) for r in reader]


def generate(pdf):
    raw = pdf.read_bytes()
    if hashlib.sha256(raw).hexdigest() != PDF_SHA256:
        raise ValueError(
            "Expected the reviewed 2026 ORSC Chapter 11. Check any revised PDF separately."
        )
    import fitz

    with fitz.open(stream=raw, filetype="pdf") as book:
        if len(book) != PDF_PAGES:
            raise ValueError("Unexpected page count")
        found = locate(book)
    errors = problems(found)
    if errors:
        raise ValueError("Review before regeneration: " + "; ".join(errors))
    return encode(found)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    parser.add_argument("pdf", type=Path, nargs="?", default=CACHE, help=URL)
    parser.add_argument(
        "--write",
        action="store_true",
        help="Regenerate the tracked identifier snapshot",
    )
    args = parser.parse_args()
    data = generate(args.pdf)
    if args.write:
        SNAPSHOT.write_bytes(data)
    elif SNAPSHOT.read_bytes() != data:
        raise SystemExit("ORSC energy locator snapshot differs")
    digest = hashlib.sha256(data).hexdigest()
    if digest != SNAPSHOT_SHA256:
        raise SystemExit(f"Update SNAPSHOT_SHA256 to {digest}")
    print(f"{len(data.splitlines()) - 1} locators, SHA-256 {digest}")
