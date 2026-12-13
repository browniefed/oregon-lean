"""Offline integrity checks against the checked-in snapshot. No download cache needed."""

import csv
import json
from collections import Counter, defaultdict
from pathlib import Path

from check_local import check_local, table
from pdftext import digest

from audit import OUT, ROOT, VENDOR, jurisdiction, located_rows, scope


def verify():
    tables = {p.parent.name for p in ROOT.glob("*/manifest.json")}
    session_sources = {}
    for name in tables:
        path = ROOT / name / "manifest.json"
        book = json.loads(path.read_text())
        assert book["book"] == name
        if name in ("SessionArchive", "SessionLaws"):
            session_sources.update(book["sources"])
        assert digest(path) in (ROOT / (name + ".lean")).read_text()
        assert sorted(p.name for p in path.parent.glob("*.jsonl")) == [
            c["file"] for c in book["chunks"]
        ]
    check_local()
    other = defaultdict(list)
    for r in csv.DictReader((OUT / "document-numbers.csv").open()):
        other[(r["file"], int(r["line"]))].append(
            (r["book"], r["source"], int(r["record_offset"]), r["as_printed"])
        )
    refs = defaultdict(list)
    faults = {r["id"]: r for r in csv.DictReader(VENDOR.open())}
    counted = Counter()
    for r in csv.DictReader((OUT / "unmatched.csv").open()):
        if r["book"] == "lean-us-law":
            entry = faults[r["upstream_id"]]
            assert r["category"] == "upstream_" + entry["kind"]
            assert Path(r["file"]).exists(), r["file"]
            counted["upstream"] += 1
        else:
            refs[(r["file"], int(r["line"]))].append(r)
            counted["snapshot"] += 1
    totals = json.loads((OUT / "unmatched-summary.json").read_text())
    assert counted["snapshot"] == totals["snapshot"] and counted["upstream"] == totals["upstream"]
    assert sum(counted.values()) == totals["total"]
    evidence = Counter()
    for r in table("county-sources"):
        if r["citation"]:
            evidence[(r["book"], r["citation"], r["url"], r["status"])] += 1
    for r in table("opinions"):
        evidence[
            (r["book"], r["citation"], r["source"], "opinion" if int(r["characters"]) else "link")
        ] += 1
    for r in table("authorities"):
        evidence[(r["book"], r["citation"], r["url"], r["kind"])] += 1
    evidence_books = {k[0] for k in evidence}
    changes = defaultdict(list)
    for r in table("amendments"):
        changes[r["file"], int(r["line"])].append((r["source"], int(r["offset"]), r["printed"]))
    traces = defaultdict(list)
    for report, key, position, content in [
        ("commencements", "chapter", "offset", "printed"),
        ("defined-terms", "citation", "offset", "term"),
        ("definition-links", "citation", "offset", "term"),
        ("historical-sections", "document", "start", "number"),
    ]:
        for r in table(report):
            traces[(r["file"], int(r["line"]))].append(
                (
                    r[key],
                    int(r[position]),
                    r[content],
                    int(r.get("stop", 0)),
                    r.get("url") or r.get("source"),
                )
            )
    available = set()
    absent = set()
    appeals = 0
    chapter_urls = {}
    n = 0
    for book, row, p, num in located_rows():
        n += 1
        if book in evidence_books or book.startswith("CountyCode"):
            key = (book, row["citation"], row["source"], row["kind"])
            assert evidence[key] > 0, key
            evidence[key] -= 1
        for src, start, printed in changes.pop((str(p), num), []):
            assert src == row["citation"] and row["text"].startswith(printed, start)

        for key, start, printed, stop, url in traces.pop((str(p), num), []):
            assert key == row["citation"] and url == row["source"], (key, url)
            if stop:
                assert (
                    0 <= start < stop <= len(row["text"])
                    and printed in row["text"][start : start + 60]
                ), (p, key, start)
            else:
                assert row["text"].startswith(printed, start), (p, key, start)
        if row["citation"].startswith("Or Laws "):
            assert row["citation"] not in chapter_urls
            chapter_urls[row["citation"]] = row["source"]
        if row["kind"] not in ("heading", "missing_body", "link"):
            available.add((scope(book, row["citation"]), row["citation"]))
        for name, citation, offset, printed in other.pop((str(p), num), []):
            assert (
                name == book
                and row["citation"] == citation
                and row["text"].startswith(printed, offset)
            )
        for r in refs.pop((str(p), num), []):
            assert (
                book == r["book"]
                and r["source_url"] == row["source"]
                and r["source"] == row["citation"]
            )
            assert jurisdiction(book) == r["jurisdiction"]
            assert row["text"].startswith(r["as_printed"], int(r["record_offset"]))
            absent.add((scope(book, r["target"]), r["target"]))
            if r["source"] == "PCC 29.60.070" and r["target"] == "PCC 22.20.030":
                appeals += 1
    assert not +evidence and not changes and not traces
    assert appeals == 2 and not refs and not other
    assert not absent.intersection(available), sorted(absent.intersection(available))[:10]
    assert len({j for j, c in available if c == "1.01.010"}) >= 2
    assert ("Hillsboro", "2.04.010") not in available
    assert ("Beaverton", "1.01.010") in available
    assert ("Clackamas", "1.01.090") in available
    chapters = list(csv.DictReader((OUT / "session-chapters.csv").open()))
    inventory = list(csv.DictReader((OUT / "sessions.csv").open()))
    assert (
        len(inventory) == 40
        and len(chapters) == sum(int(r["listed_chapters"]) for r in inventory) == 12448
    )
    assert len({(x["session"], x["chapter"]) for x in chapters}) == len(chapters)
    assert sum(int(r["indexed_chapters"]) for r in inventory) == sum(
        ("shared", r["citation"]) in available for r in chapters
    )
    for r in chapters:
        if r["citation"] in chapter_urls:
            assert r["url"] == chapter_urls[r["citation"]], r
            assert session_sources[r["url"]] == r["sha256"] and int(r["characters"]) > 0
    dated = defaultdict(set)
    for item in table("commencements"):
        if item["event"] == "effective_date":
            dated[item["chapter"]].add(item["date"])
    flagged = {r["chapter"]: r for r in table("commencement-gaps")}
    assert set(dated) | set(flagged) == chapter_urls.keys()
    for key, item in flagged.items():
        assert item["url"] == chapter_urls[key]
        assert item["printed_dates"] == "|".join(sorted(dated[key]))
        assert (len(dated[key]) == 1) == (item["issue"] == "review_following_note")
    assert all(len(ds) == 1 or key in flagged for key, ds in dated.items())
    assert len(chapter_urls) == len(chapters), "Missing chapter texts"
    print(len(tables), "books,", n, "records,", sum(counted.values()), "review rows checked")


if __name__ == "__main__":
    verify()
