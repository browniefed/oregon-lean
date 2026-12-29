"""Oregon installation and park code page locators. Keep their scopes separate."""

import argparse
import csv
import hashlib
import io
import json
import re
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
MANIFEST = ROOT / "Portland/Corpus/BuildingStandards/manifest.json"
SNAPSHOT = ROOT / "audit/manufactured-oregon.csv"
SNAPSHOT_SHA256 = "78ed89d54c2b053cd4ec38514ce10a83dc14e4415b3ef0cad395b5ac0c7bafd6"
BASE = "https://www.oregon.gov/bcd/codes-stand/Documents/"
INSTALL = "2010 OMDISC"
PARK = "2002 OMD&P"
BOOKS = {
    INSTALL: (
        BASE + "md-2010omdisc-codebook.pdf",
        "a22f1a6d5766cacecfdf18f2aa1d1ca13f8613fc57218f92c08b5c8450ce498c",
        5,
        69,
        4,
    ),
    PARK: (
        BASE + "md-2002-mdparks-code.pdf",
        "41c106977cfb13674e90c3d90e61a26577ee2af227d8290e718d4595bc0dd544",
        282,
        305,
        141,
    ),
}
FIELDS = ("edition", "identifier", "kind", "page", "printedPage")
HEADING = re.compile(
    r"^(?:(Table|Figure|TABLE) )?((?:[1-9]|1[01])-(?:[A-Z]|\d+(?:[.-]\d+)*(?:\([a-z]\))?))(?=[ .]|$)"
)


def cached(url):
    return (
        ROOT / ".sources/next/files" / f"{hashlib.sha256(url.encode()).hexdigest()}.pdf"
    )


def validate_sources():
    manifest = json.loads(MANIFEST.read_text())["sources"]
    for url, digest, *_ in BOOKS.values():
        if manifest.get(url) != digest:
            raise ValueError("Review the changed manufactured dwelling source manifest")


def headings(edition, pdf):
    _, digest, start, end, offset = BOOKS[edition]
    raw = pdf.read_bytes()
    if hashlib.sha256(raw).hexdigest() != digest:
        raise ValueError(f"Recheck the {edition} PDF")
    import fitz

    seen = set()
    with fitz.open(stream=raw, filetype="pdf") as doc:
        for page in range(start, end + 1):
            flags = fitz.TEXTFLAGS_DICT & ~fitz.TEXT_PRESERVE_IMAGES
            for block in doc[page - 1].get_text("dict", flags=flags)["blocks"]:
                for line in block.get("lines", ()):
                    spans = line["spans"]
                    first = next((s for s in spans if s["text"].strip()), None)
                    if not first or "Bold" not in first["font"]:
                        continue
                    text = " ".join("".join(s["text"] for s in spans).split())
                    match = HEADING.match(text)
                    if not match:
                        continue
                    label, number = match.groups()
                    if edition == PARK:
                        # The first ten labels are a contents list. Page 289
                        # also contains a bold reference to a later table.
                        if page == 282 and "." not in number and not text.endswith("."):
                            continue
                        if label and label != "TABLE":
                            continue
                    kind = (
                        label.lower()
                        if label
                        else (
                            "section"
                            if "." not in number and number != "8-3-2"
                            else "subsection"
                        )
                    )
                    key = (number, kind)
                    if key in seen:
                        raise ValueError(f"Duplicate heading {edition} {key}")
                    seen.add(key)
                    yield edition, number, kind, page, page - offset


def generate(installation, park):
    validate_sources()
    out = io.StringIO()
    writer = csv.writer(out, lineterminator="\n")
    writer.writerow(FIELDS)
    writer.writerows(headings(INSTALL, installation))
    writer.writerows(headings(PARK, park))
    return out.getvalue().encode("ascii")


def decode(raw):
    validate_sources()
    if hashlib.sha256(raw).hexdigest() != SNAPSHOT_SHA256:
        raise ValueError("Recheck the manufactured dwelling inventory")
    return csv.DictReader(io.StringIO(raw.decode("ascii")))


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--installation", type=Path, default=cached(BOOKS[INSTALL][0]))
    parser.add_argument("--park", type=Path, default=cached(BOOKS[PARK][0]))
    parser.add_argument("--write", action="store_true")
    args = parser.parse_args()
    data = generate(args.installation, args.park)
    if args.write:
        SNAPSHOT.write_bytes(data)
    elif data != SNAPSHOT.read_bytes():
        raise SystemExit("The manufactured dwelling inventory has changed")
    print(len(data.splitlines()) - 1, "locations", hashlib.sha256(data).hexdigest())
