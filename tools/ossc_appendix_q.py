"""Locators only for Oregon's 2025 OSSC Appendix Q sheet. Local adoption is never presumed."""

import argparse
import csv
import hashlib
import io
import re
from pathlib import Path

URL = "https://www.oregon.gov/bcd/codes-stand/Documents/25ossc-appq.pdf"
LISTING = "https://www.oregon.gov/bcd/codes-stand/pages/commercial-structures.aspx"
PDF_SHA256 = "7fb9506c74f232aa6eddddb4bfb680b69bd25d42081009c85163f89ea6829ae5"
ROOT = Path(__file__).resolve().parents[1]
CACHE = ROOT / ".sources/next/files" / f"{hashlib.sha256(URL.encode()).hexdigest()}.pdf"
SOURCE = "BCD 25ossc-appq"
DISCIPLINE = "structural"
EDITION = "2025 OSSC"
FIELDS = ("identifier", "kind", "page", "marker")

# Reviewed against a 110 dpi render of the pinned one-page sheet on 2026-12-28.
# Each row below was matched by eye to a heading, label or numbered condition.
# The sheet has no printed page number. The notice under the title conditions
# use on fire service approval and municipal adoption, so no row is statewide.
REVIEWED = "2026-12-28"
LOCATIONS = (
    ("APPENDIX Q", "appendix", 1, "heading"),
    ("APPENDIX Q", "appendix", 1, "adoption-notice"),
    ("APPENDIX Q", "appendix", 1, "user-note"),
    ("Q101", "section", 1, "heading"),
    ("Q101.1", "subsection", 1, "heading"),
    ("Q101.2", "subsection", 1, "heading"),
    *((f"Q101.2 item {n}", "item", 1, "numbered") for n in range(1, 11)),
)
SNAPSHOT_SHA256 = "7d74bc8aed3471665e3739b7a838e19d87ab2b13d7da23d72fbe7c3d667c076f"
GAP = (
    "Not adopted statewide. No local fire service approval or municipal adoption "
    "is indexed. Obtain the adopting local instrument and its conditions before "
    "any use, then verify the provision text against the official sheet."
)

TITLE = re.compile(r"^Appendix Q\b")
SECTION = re.compile(r"^SECTION\s+(Q\d{3})—")
SUBSECTION = re.compile(r"^(Q\d{3}\.\d+)\s")
ITEM = re.compile(r"^(\d{1,2})\.\s")


def encode(locations):
    out = io.StringIO()
    writer = csv.writer(out, lineterminator="\n")
    writer.writerow(FIELDS)
    writer.writerows(locations)
    return out.getvalue().encode("ascii")


def decode(raw):
    if hashlib.sha256(raw).hexdigest() != SNAPSHOT_SHA256:
        raise ValueError("Recheck the Appendix Q locations against the official sheet")
    return csv.DictReader(io.StringIO(raw.decode("ascii")))


def labels(spans, left, subsection):
    """Classify one line by typeface and position. Only identifiers leave this function."""
    first = next((s for s in spans if s["text"].strip()), None)
    if not first:
        return
    font, size = first["font"], first["size"]
    line = " ".join("".join(s["text"] for s in spans).split())
    if "Bold" in font:
        if size > 14 and TITLE.match(line):
            yield "APPENDIX Q", "appendix", "heading"
        elif line.startswith("User note:"):
            yield "APPENDIX Q", "appendix", "user-note"
        elif SECTION.match(line):
            yield SECTION.match(line).group(1), "section", "heading"
        elif SUBSECTION.match(line):
            yield SUBSECTION.match(line).group(1), "subsection", "heading"
    elif "Italic" in font:
        # The only italic line opening with the appendix name is the notice.
        if TITLE.match(line):
            yield "APPENDIX Q", "appendix", "adoption-notice"
    elif subsection and 72 < left < 90 and ITEM.match(line):
        # Wrapped lines of a condition are indented further and carry no number.
        yield f"{subsection} item {ITEM.match(line).group(1)}", "item", "numbered"


def generate(pdf):
    raw = pdf.read_bytes()
    if hashlib.sha256(raw).hexdigest() != PDF_SHA256:
        raise ValueError(
            "Review the changed Oregon Appendix Q sheet before regeneration"
        )
    import fitz

    found = []
    with fitz.open(stream=raw, filetype="pdf") as doc:
        for ordinal, page in enumerate(doc, 1):
            flags = fitz.TEXTFLAGS_DICT & ~fitz.TEXT_PRESERVE_IMAGES
            lines = [
                line
                for block in page.get_text("dict", flags=flags)["blocks"]
                for line in block.get("lines", ())
            ]
            # Word stores the boxed note after the body. Restore reading order.
            lines.sort(key=lambda line: (line["bbox"][1], line["bbox"][0]))
            subsection = None
            for line in lines:
                for ident, kind, marker in labels(
                    line["spans"], line["bbox"][0], subsection
                ):
                    if kind == "subsection":
                        subsection = ident
                    found.append((ident, kind, ordinal, marker))
    return encode(found)


def catalog(sources, index, topics):
    """Append review-only entries. Nothing here shows that any municipality adopted the appendix."""
    rows = list(decode(encode(LOCATIONS)))
    sources[SOURCE] = URL
    for row in rows:
        topics[len(index)] = {
            "kind": row["kind"],
            "marker": row["marker"],
            "edition": EDITION,
            "sha256": PDF_SHA256,
            "verified": REVIEWED,
            "statewide": False,
            # None means unknown for every jurisdiction, not a negative finding.
            "localAdoption": None,
            "rules": [],
            "gap": GAP,
        }
        index.append(
            (DISCIPLINE, SOURCE, row["identifier"], "local-election", int(row["page"]))
        )


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("pdf", type=Path, nargs="?", default=CACHE)
    parser.add_argument("--render", type=Path, help="write a page image for review")
    args = parser.parse_args()
    data = generate(args.pdf)
    if data != encode(LOCATIONS):
        raise SystemExit("The Appendix Q locations differ from the reviewed list")
    if args.render:
        import fitz

        with fitz.open(args.pdf) as doc:
            doc[0].get_pixmap(dpi=110).save(args.render)
    print(len(LOCATIONS), "locations", hashlib.sha256(data).hexdigest())
