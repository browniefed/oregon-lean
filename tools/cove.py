"""Cove, Union County. The same-name secondary partition repeats Shady Cove."""
import csv
import hashlib
import json
from pathlib import Path

from generate import BOOKS, OUT, SOURCES, generate, record

BOOK = "CityCove"
GNIS = "2410249"
REGISTER = Path("audit/cove-files.csv")
DIRECTORY = "https://cityofcove.org/city-ordinances/"


def documents():
    with REGISTER.open() as f:
        return list(csv.DictReader(f))


def digest(raw):
    return hashlib.sha256(raw).hexdigest()


def source_text(row):
    path = Path(".sources/cove") / row["source"].split("/")[-1]
    if digest(path.read_bytes()) != row["sha256"]:
        raise ValueError(path)
    if row["kind"] == "pdf":
        import pymupdf
        with pymupdf.open(path) as pdf:
            return "\n\f\n".join(page.get_text().strip() for page in pdf).strip()
    folder = Path(".sources/page-review") / row["sha256"]
    return "\n\f\n".join(json.loads((folder / f"{n}.json").read_text())["text"]
                        for n in range(1, int(row["pages"]) + 1)).strip()


def inventory(r):
    return [BOOK, GNIS, "", r["sha256"][:16], r["citation"], r["kind"], r["source"]]


def publish(writer):
    def build():
        for r in documents():
            text = source_text(r)
            if digest(text.encode()) != r["text_sha256"]:
                raise ValueError(r["source"])
            SOURCES[r["source"]] = r["sha256"]
            writer.writerow(inventory(r))
            yield record(r["citation"], r["heading"], r["source"], text, r["kind"])
    BOOKS[BOOK] = build
    generate(BOOK)


def verify():
    docs = documents()
    folder = OUT / BOOK
    manifest = json.loads((folder / "manifest.json").read_text())
    entries = []
    for path in sorted(folder.glob("*.jsonl")):
        with path.open(encoding="utf-8") as f:
            entries.extend(map(json.loads, f))
    with open("audit/city-code-index.csv") as f:
        actual = [r for r in csv.reader(f) if r[0] == BOOK]
    if (len(entries) != len(docs) or len({r["source"] for r in docs}) != 12
            or manifest["sources"] != {r["source"]: r["sha256"] for r in docs}
            or actual != [inventory(r) for r in docs]):
        raise ValueError("Reconcile Cove publisher, book and inventory")
    for r, d in zip(sorted(docs, key=lambda r: r["citation"]), entries):
        if (not r["source"].startswith("https://cityofcove.org/wp-content/uploads/")
                or r["directory"] != DIRECTORY or digest(d["text"].encode()) != r["text_sha256"]
                or any(d[k] != r[k] for k in ("citation", "source", "heading", "kind"))
                or "shady cove" in d["text"].lower()):
            raise ValueError(r)
