"""Publisher section and page references only. No book text or adoption inference."""

import argparse
import csv
import hashlib
import io
import re
from pathlib import Path
from typing import NamedTuple

ROOT = Path(__file__).resolve().parents[1]
CACHE = ROOT / "dist/building-contents"
SNAPSHOT = ROOT / "audit/building-contents.csv"
DIGEST = "bd47eac3ea501a5017cf126d1dcfd50de5ec611592dd8eba49be13b4cbdd11a7"
BASE = "https://shop.iccsafe.org/media/wysiwyg/material/"


class Book(NamedTuple):
    discipline: str
    edition: str
    first: int
    last: int
    sections: int
    digest: str


BOOKS = {
    "5102L25": Book(
        "structural",
        "2025 OSSC",
        10,
        15,
        440,
        "3a8d445ee82e17638423fd4e528f69bb874ce9557a596e5cd120992911a3ef5e",
    ),
    "5110L23": Book(
        "residential",
        "2023 ORSC",
        8,
        13,
        277,
        "1a37bb596e97e804ff160d580a54e792b7a09f62c84cdc15f6e8fd230e0c9208",
    ),
    "5130L25": Book(
        "mechanical",
        "2025 OMSC",
        6,
        8,
        245,
        "e108d0fb74a26d698abb0060173412caae3896f8f46d5a91643ae5c0988ad3fc",
    ),
    "5141L25": Book(
        "fire",
        "2025 OFC",
        14,
        20,
        506,
        "6d0cad413e74e1a9ba889e6bb5be4e432fe545bf0f008c1311c6b148209127fb",
    ),
    "5145F26": Book(
        "fire",
        "2026 PFC",
        7,
        13,
        507,
        "07c938a9a1d7c116fb59a7cd6d9ce754de59cd3eaed656a6e32815a8cd2a4dc1",
    ),
    "9033S17": Book(
        "accessibility",
        "ICC A117.1-2017 first printing",
        10,
        11,
        87,
        "4204bc9bf1b29e2bd627ef224fd614bdcd0307ea226e21da22d9ea17b41b539e",
    ),
    "9033S175thptg": Book(
        "accessibility",
        "ICC A117.1-2017 fifth printing",
        11,
        12,
        87,
        "16dab4aece9ab6c96200f164856b5be940f35b6d6fbaa625d4f556239b4cda86",
    ),
}

SECTION = re.compile(r"^((?:[A-Z]-)?[A-Z]{0,3}\d{3,4})(?:\s|$)")
PAGE = re.compile(r"\.\s*((?:[A-Z\d]{1,3}-)?\d+)$")


def extract(sku, raw):
    book = BOOKS[sku]
    if hashlib.sha256(raw).hexdigest() != book.digest:
        raise ValueError(f"Check the publisher revision for {sku}")
    import fitz

    rows = []
    seen = set()
    with fitz.open(stream=raw, filetype="pdf") as pdf:
        for page in range(book.first, book.last + 1):
            pending = None
            for line in pdf[page - 1].get_text().splitlines():
                line = line.strip()
                if re.match(r"202[356] (OREGON|PORTLAND)", line):
                    continue
                # A stray 410 precedes the chapter 15 page leader. The
                # section entry occurs on PDF page 10, printed page 106.
                if sku == "5102L25" and page == 12 and re.match(r"410\s+\.", line):
                    continue
                start = SECTION.match(line)
                if start:
                    if pending or start[1] in seen:
                        raise ValueError(f"Ambiguous section in {sku}, page {page}")
                    pending = start[1]
                    reserved = False
                if pending:
                    reserved |= bool(re.search(r"\breserved\b", line, re.IGNORECASE))
                    end = PAGE.search(line)
                    if end:
                        rows.append(
                            (
                                sku,
                                pending,
                                page,
                                end[1],
                                "reserved" if reserved else "section",
                            )
                        )
                        seen.add(pending)
                        pending = None
            if pending:
                raise ValueError(f"Missing page for {sku} {pending}")
    if len(rows) != book.sections:
        raise ValueError(f"Reconcile {sku} section count")
    return rows


def generate(folder):
    buf = io.StringIO()
    writer = csv.writer(buf, lineterminator="\n")
    writer.writerow(("sku", "identifier", "page", "printedPage", "kind"))
    for sku in BOOKS:
        writer.writerows(extract(sku, (folder / f"{sku}-TOC.pdf").read_bytes()))
    return buf.getvalue().encode("ascii")


def read(raw):
    if hashlib.sha256(raw).hexdigest() != DIGEST:
        raise ValueError("Unexpected publisher contents snapshot")
    return csv.DictReader(io.StringIO(raw.decode("ascii")))


def lookup(selected, prefix):
    """Keep page pointers separate from the provision and IFC registers."""
    books = {
        sku: {
            "discipline": b.discipline,
            "edition": b.edition,
            "sections": b.sections,
            "url": BASE + sku + "-TOC.pdf",
            "sha256": b.digest,
        }
        for sku, b in BOOKS.items()
        if b.discipline in selected
    }
    result = {
        "books": books,
        "notice": "Publisher section starts only. Confirm adoption, printing, exceptions and operative text independently.",
    }
    if prefix is not None:
        key = prefix.strip().upper()
        result["matches"] = []
        for row in read(SNAPSHOT.read_bytes()):
            section = row["identifier"]
            if row["sku"] in books and (
                section.startswith(key)
                or key.startswith((section + ".", section + "("))
            ):
                result["matches"].append(dict(row, page=int(row["page"])))
    return result


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("folder", type=Path, nargs="?", default=CACHE)
    parser.add_argument("--write", action="store_true")
    args = parser.parse_args()
    data = generate(args.folder)
    read(data)
    if args.write:
        SNAPSHOT.write_bytes(data)
    elif data != SNAPSHOT.read_bytes():
        raise SystemExit("Publisher contents snapshot differs")
    print(sum(book.sections for book in BOOKS.values()), "section references verified")
