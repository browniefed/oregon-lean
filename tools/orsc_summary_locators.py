"""Page locators only for Oregon's marked 2023 residential adoption summary."""

import argparse
import csv
import hashlib
import io
import re
from pathlib import Path

URL = "https://www.oregon.gov/bcd/codes-stand/Documents/23orsc-summaryofamendments.pdf"
PDF_SHA256 = "69405088f0b32dedceac5009331d8f27439ce6f1ad6de9838b8b9797f0619b17"
ROOT = Path(__file__).resolve().parents[1]
CACHE = ROOT / ".sources/next/files" / f"{hashlib.sha256(URL.encode()).hexdigest()}.pdf"
SNAPSHOT = ROOT / "audit/orsc-2023-summary.csv"
SNAPSHOT_SHA256 = "56edd7a9fd1a6632dc6018aaea667969c6ca52bc25accb8aad6f9cc4bafc902e"
FIELDS = ("identifier", "kind", "page", "marker", "related")
NUMBER = r"[A-Z]{1,2}\d{3,4}(?:\.\d+)*(?:\(\d+\))?"
HEADING = re.compile(
    rf"^(?:(SECTION|TABLE|FIGURE) )?({NUMBER})(?: +({NUMBER}))?(?=$|[\s—])"
)
DIVISION = re.compile(r"^(?:CHAPTER \d+|APPENDIX [A-Z]{2})\b")


def labels(spans):
    # The summary also has bold editorial callouts in Arial. A bare
    # subsection is accepted only in the typeface used for the body.
    first = next((s for s in spans if s["text"].strip()), None)
    if not first or "Bold" not in first["font"]:
        return
    line = " ".join("".join(s["text"] for s in spans).split())
    group = DIVISION.match(line)
    if group:
        identifier = group.group()
        yield identifier, identifier.split()[0].lower(), "heading", ""
        return
    match = HEADING.match(line)
    if not match:
        return
    lead, identifier, related = match.groups()
    if not lead and first["font"] != "TimesNewRomanPS-BoldMT":
        return
    kind = lead.lower() if lead else "subsection"
    if related:
        # Keep both sides. Their order does not establish which one applies.
        yield identifier, kind, "paired", related
        yield related, kind, "paired", identifier
    else:
        continued = kind in ("table", "figure") and "continued" in line.lower()
        yield identifier, kind, "continuation" if continued else "heading", ""


def generate(pdf):
    raw = pdf.read_bytes()
    if hashlib.sha256(raw).hexdigest() != PDF_SHA256:
        raise ValueError(
            "Review the changed Oregon residential summary before regeneration"
        )
    import fitz

    out = io.StringIO()
    writer = csv.writer(out, lineterminator="\n")
    writer.writerow(FIELDS)
    with fitz.open(stream=raw, filetype="pdf") as doc:
        for ordinal, page in enumerate(doc, 1):
            flags = fitz.TEXTFLAGS_DICT & ~fitz.TEXT_PRESERVE_IMAGES
            for block in page.get_text("dict", flags=flags)["blocks"]:
                for line in block.get("lines", ()):
                    for ident, kind, marker, related in labels(line["spans"]):
                        writer.writerow((ident, kind, ordinal, marker, related))
    return out.getvalue().encode("ascii")


def decode(raw):
    if hashlib.sha256(raw).hexdigest() != SNAPSHOT_SHA256:
        raise ValueError("Recheck the 2023 residential summary locations")
    return csv.DictReader(io.StringIO(raw.decode("ascii")))


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("pdf", type=Path, nargs="?", default=CACHE)
    parser.add_argument("--write", action="store_true")
    args = parser.parse_args()
    data = generate(args.pdf)
    if args.write:
        SNAPSHOT.write_bytes(data)
    elif data != SNAPSHOT.read_bytes():
        raise SystemExit("The summary locations differ from the snapshot")
    print(len(data.splitlines()) - 1, "locations", hashlib.sha256(data).hexdigest())
