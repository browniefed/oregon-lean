"""Offline integrity checks for the jurisdiction and municipal evidence tables."""

import csv
import json
from collections import Counter, defaultdict

from audit import OUT, ROOT, ambiguity, jurisdiction, references, scope


def table(name):
    with (OUT / (name + ".csv")).open() as f:
        yield from csv.DictReader(f)


def check_local():
    cities = list(table("cities"))
    counties = list(table("counties"))
    assert len(cities) == len({r["gnis"] for r in cities}) == 241
    assert len(counties) == 36
    registered = {}
    source = set()
    counts = Counter()
    for kind, roster in [("city", cities), ("county", counties)]:
        assert len(roster) == len({r["slug"] for r in roster})
        for r in roster:
            place = (kind, r["slug"])
            for col in ("code_book", "publication_book", "archive_book", "transport_book"):
                book = r[col]
                if not book:
                    continue
                assert book not in registered and jurisdiction(book) == r[kind] + ", OR"
                registered[book] = place
                assert (ROOT / book / "manifest.json").is_file()
                if r["code_book"] and r["code_book"] != "CityCode":
                    assert scope(book, "1.01.010") == r["code_book"]
            counts[place] = int(r["zone_labels"])
    assert +counts == Counter((r["type"], r["slug"]) for r in table("zoning"))
    for row in table("city-code-index"):
        assert registered[row["book"]][0] == "city"
        source.add((row["book"], row["gnis"]))
    assert source == {
        (r["code_book"], r["gnis"])
        for r in cities
        if r["code_book"].startswith("City") and r["code_book"] != "CityCode"
    }
    documents = defaultdict(dict)
    for r in table("planning-documents"):
        if not r["book"]:
            assert r["status"] == "unassigned"
            continue
        documents[r["book"]][r["citation"]] = (r["url"], r["characters"] != "0")
    for r in table("transportation"):
        if r["citation"]:
            documents[r["book"]][r["citation"]] = (r["url"], True)
    pub = {
        r[k]: r["publication_book"]
        for k, group in [("city", cities), ("county", counties)]
        for r in group
    }
    for r in table("city-sources"):
        if r["citation"] and r["issue"] != "duplicate":
            documents[pub[r["city"]]][r["citation"]] = (r["url"], r["issue"] != "link only")
    positions = defaultdict(list)
    for r in table("city-headings"):
        if r["decision"] == "indexed":
            positions[pub[r["city"]], r["publication"]].append(
                (r["number"], int(r["start"]), int(r["stop"]))
            )
    for book, docs in documents.items():
        assert book in registered
        expected = Counter()
        actual = Counter()
        for path in sorted((ROOT / book).glob("*.jsonl")):
            for line in path.open():
                row = json.loads(line)
                key = row["citation"]
                if row["kind"] == "section_candidate":
                    actual[key, row["source"], row["text"]] += 1
                else:
                    assert docs.pop(key) == (row["source"], row["kind"] != "link")
                    for num, start, stop in positions.pop((book, key), []):
                        expected[num, row["source"], row["text"][start:stop].strip()] += 1
        assert not docs and expected == actual, book
    assert not positions
    assert scope("CityEugene", "1.005") != scope("CityDallas", "1.005")
    assert scope("PlansEugene", "1.005") == scope("CityEugene", "1.005")
    sample = "See 1.02.030, ORS 90.300 and § 12.345. Adopted 2-7-11."
    found = {
        (k, m[1]): ambiguity("CityNewberg", "secondary", sample, m) if not k else ""
        for k, m in references("CityNewberg", sample)
    }
    assert (
        found["", "2-7-11"]
        and found["", "1.02.030"] == found["ORS", "90.300"] == found["", "12.345"] == ""
    )
    assert ("", "90.300") not in found
    print("Local coverage, scope, document keys and PDF offsets checked")


if __name__ == "__main__":
    check_local()
