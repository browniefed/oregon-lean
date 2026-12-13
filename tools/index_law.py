"""Build an offline, contentless search index. Keep the original files authoritative."""

import csv
import json
import os
import sqlite3
import tempfile
from pathlib import Path

from pdftext import digest

from audit import CITY, OUT, ROOT, ambiguity, references, scope, target_key


def places():
    mapping = {key: "city/portland" for key in CITY}
    mapping.update(
        GreshamSections="city/gresham",
        FederalHousing="federal",
        FederalHousingRules="federal",
        MetroRegional="district/metro",
        TriMetCode="district/trimet",
        CleanWater="district/clean-water-services",
    )
    for kind in ("city", "county"):
        with (OUT / ("cities.csv" if kind == "city" else "counties.csv")).open() as fh:
            for r in csv.DictReader(fh):
                for field in ("code_book", "publication_book", "archive_book", "transport_book"):
                    if r[field]:
                        mapping[r[field]] = kind + "/" + r["slug"]
    return mapping


def edges(book, row):
    if row["kind"] in ("heading", "missing_body", "link", "history", "section_candidate"):
        return
    for k, m in references(book, row["text"]):
        n = m[1]
        target = target_key(k, n)
        if target != row["citation"]:
            yield scope(book, target), target, m.start(1), (
                ambiguity(book, row["kind"], row["text"], m) if not k else ""
            )


def evidence(db, track):
    """Versioned audit lookups. Preserve original row order and every occurrence."""
    db.execute("CREATE TABLE evidence(topic TEXT, key TEXT, book TEXT, data TEXT)")
    for topic, key in [
        ("ors-timeline", "citation"),
        ("ors-numbering", "citation"),
        ("commencements", "chapter"),
        ("commencement-gaps", "chapter"),
        ("findings", "target"),
        ("amendments", "source"),
        ("unmatched", "target"),
    ]:
        path = OUT / (topic + ".csv")
        track(path)
        with path.open() as f:
            for i, row in enumerate(csv.DictReader(f), 1):
                if topic == "unmatched":
                    row["unmatchedRow"] = i
                if topic == "amendments":
                    row["amendmentRow"] = i
                db.execute(
                    "INSERT INTO evidence VALUES(?,?,?,?)",
                    (
                        topic,
                        row[key],
                        row.get("book", ""),
                        json.dumps(row, ensure_ascii=False, separators=(",", ":")),
                    ),
                )
    db.execute("CREATE INDEX evidence_lookup ON evidence(topic,key)")


def collections(mapping, track):
    for manifest in sorted(ROOT.glob("*/manifest.json")):
        track(manifest)
        info = json.loads(manifest.read_text())
        yield info["book"], mapping.get(info["book"], "oregon"), [
            (manifest.parent / part["file"], part["sha256"]) for part in info["chunks"]
        ]
    coverage = OUT / "city-code-coverage.csv"
    track(coverage)
    with coverage.open() as f:
        for row in csv.DictReader(f):
            if row["supplement_sha256"]:
                slug = row["slug"]
                path = Path("Metro/Expansion/Books") / (slug + ".jsonl")
                yield row["book"], "city/" + slug, [(path, row["supplement_sha256"])]

    register = OUT / "recovery.csv"
    track(register)
    with register.open() as f:
        for row in csv.DictReader(f):
            original = row["original_book"]
            if mapping[original] != row["place"]:
                raise ValueError(original)
            path = Path("Metro/Recovered") / (original + ".jsonl")
            yield "Recovered/" + original, row["place"], [(path, row["file_sha256"])]


def build(db):
    db.executescript(
        """
        PRAGMA journal_mode=OFF;
        PRAGMA synchronous=OFF;
        PRAGMA cache_size=-80000;
        CREATE TABLE inputs(file TEXT PRIMARY KEY, size INTEGER, updated INTEGER);
        CREATE TABLE entries(id INTEGER PRIMARY KEY, place TEXT, book TEXT, scope TEXT,
          citation TEXT, heading TEXT, kind TEXT, source TEXT, file TEXT, line INTEGER, pos INTEGER);
        CREATE TABLE refs(origin INTEGER, scope TEXT, target TEXT, start INTEGER, caution TEXT);
        CREATE VIRTUAL TABLE words USING fts5(heading, body, content='');
    """
    )

    def track(p):
        stat = p.stat()
        db.execute("INSERT INTO inputs VALUES(?,?,?)", (str(p), stat.st_size, stat.st_mtime_ns))

    evidence(db, track)
    mapping = places()
    track(OUT / "cities.csv")
    track(OUT / "counties.csv")
    count = 0
    for book, place, chunks in collections(mapping, track):
        before = count
        for path, expected in chunks:
            track(path)
            if digest(path) != expected:
                raise ValueError(path)
            pos = 0
            with path.open("rb") as f:
                for i, raw in enumerate(f, 1):
                    row = json.loads(raw)
                    count += 1
                    key = row["citation"]
                    db.execute(
                        "INSERT INTO entries VALUES(?,?,?,?,?,?,?,?,?,?,?)",
                        (
                            count,
                            place,
                            book,
                            scope(book.removeprefix("Recovered/"), key),
                            key,
                            row["heading"],
                            row["kind"],
                            row["source"],
                            str(path),
                            i,
                            pos,
                        ),
                    )
                    db.execute(
                        "INSERT INTO words(rowid,heading,body) VALUES(?,?,?)",
                        (count, row["heading"], row["text"]),
                    )
                    db.executemany(
                        "INSERT INTO refs VALUES(?,?,?,?,?)",
                        ((count, *e) for e in edges(book.removeprefix("Recovered/"), row)),
                    )
                    pos += len(raw)
        if count - before > 3000:
            print(book, count, flush=True)
    db.executescript(
        """
      CREATE INDEX lookup ON entries(citation,place);
      CREATE INDEX filtered ON entries(book);
      CREATE INDEX outgoing ON refs(origin);
      CREATE INDEX incoming ON refs(target,scope);
      PRAGMA user_version=3;
    """
    )
    db.commit()
    print(
        count,
        "records,",
        db.execute("SELECT count(*) FROM refs").fetchone()[0],
        "reference candidates",
    )


if __name__ == "__main__":
    directory = Path(".sources")
    directory.mkdir(exist_ok=True)
    with tempfile.NamedTemporaryFile(dir=directory, delete=False) as file:
        tmp = Path(file.name)
    try:
        db = sqlite3.connect(tmp)
        try:
            build(db)
        finally:
            db.close()
        os.replace(tmp, directory / "law.sqlite")
    finally:
        tmp.unlink(missing_ok=True)
