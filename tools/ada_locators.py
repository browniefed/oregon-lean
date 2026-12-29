"""Citation and page index for Chapters 1–10 of the DOJ 2010 ADA Standards."""

import argparse
import csv
import hashlib
import io
import re
from pathlib import Path

URL = "https://www.ada.gov/assets/pdfs/2010-design-standards.pdf"
PDF_SHA256 = "7925d75c58cde5551da73e451986b9fbfe35a9398d10a4e14be58314a8d86389"
ROOT = Path(__file__).resolve().parents[1]
CACHE = ROOT / ".sources/next/files" / f"{hashlib.sha256(URL.encode()).hexdigest()}.pdf"
SNAPSHOT = ROOT / "audit/ada-2010-chapters.csv"
SNAPSHOT_SHA256 = "59cfe3a324d203f07203082d605c7d04259b1c89c4eeb7ebee923310b1236c1e"
FIELDS = ("identifier", "kind", "page", "marker")
HEADING = re.compile(
    r"^(?:(Table|Figure) )?([1-9]\d{2,3}(?:\.\d+)*)(?: \(Exception (\d+)\))?(?= |$)"
)


def headings(doc):
    import fitz

    seen = set()
    for page in range(41, 257):
        flags = fitz.TEXTFLAGS_DICT & ~fitz.TEXT_PRESERVE_IMAGES
        for block in doc[page - 1].get_text("dict", flags=flags)["blocks"]:
            for line in block.get("lines", ()):
                spans = line["spans"]
                first = next((s for s in spans if s["text"].strip()), None)
                if not first or first["font"] != "Arial,Bold":
                    continue
                text = " ".join("".join(s["text"] for s in spans).split())
                # Ignore internal page numbers and the DOJ page footers.
                if text.isdigit() or "2010 Standards" in text:
                    continue
                match = HEADING.match(text)
                if not match:
                    continue
                label, number, exception = match.groups()
                kind = (
                    label.lower()
                    if label
                    else ("subsection" if "." in number else "section")
                )
                key = (kind, number)
                if exception:
                    marker = f"exception-{exception}"
                elif key in seen:
                    # Page 106 really prints 241 twice. Don't invent a 241.1.
                    marker = "repeat"
                else:
                    marker = "heading"
                seen.add(key)
                yield number, kind, page, marker


def generate(pdf):
    raw = pdf.read_bytes()
    if hashlib.sha256(raw).hexdigest() != PDF_SHA256:
        raise ValueError("Review the changed DOJ PDF before regeneration")
    import fitz

    with fitz.open(stream=raw, filetype="pdf") as doc:
        entries = list(headings(doc))
        sections = {(n, p) for n, k, p, _ in entries if k == "section"}
        toc = {
            (t.split()[0], p)
            for level, t, p in doc.get_toc()
            if level == 4 and 41 <= p <= 256
        }
        if sections != toc:
            raise ValueError("Section pages disagree with the DOJ bookmarks")
        captions = {n for n, k, _, _ in entries if k == "figure"}
        listing = " ".join(doc[i].get_text() for i in range(273, 279))
        if captions != set(re.findall(r"Figure\s+(\d+(?:\.\d+)*)", listing)):
            raise ValueError("Captions disagree with the DOJ list of figures")
    out = io.StringIO()
    writer = csv.writer(out, lineterminator="\n")
    writer.writerow(FIELDS)
    writer.writerows(entries)
    return out.getvalue().encode("ascii")


def decode(raw):
    if hashlib.sha256(raw).hexdigest() != SNAPSHOT_SHA256:
        raise ValueError("Recheck the DOJ accessibility locations")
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
        raise SystemExit("The DOJ locations differ from the snapshot")
    print(len(data.splitlines()) - 1, "locations", hashlib.sha256(data).hexdigest())
