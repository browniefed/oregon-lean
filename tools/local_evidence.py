"""Trace municipal publication candidates and all local collection gaps without merging editions."""

import csv
import json
import re
from collections import Counter, defaultdict
from pathlib import Path

from archive_sections import candidates

ROOT = Path("Portland/Corpus")
OUT = Path("audit")


def rows(name):
    with (OUT / (name + ".csv")).open() as f:
        yield from csv.DictReader(f)


def roster():
    for kind, name in [("city", "cities"), ("county", "counties")]:
        for r in rows(name):
            yield kind + "/" + r["slug"], r[kind], r


def irrigon_sections(text, title):
    pattern = re.compile(
        r"(?m)^[ \t]*("
        + re.escape(title)
        + r"-\d+[A-Z]?-\d+[A-Z]?)[ \t]*:\s*([A-Z][A-Z \t,;/&()’'–.-]{2,100})"
    )
    hits = [m for m in pattern.finditer(text) if len(re.findall("[A-Z]", m[2])) >= 3]
    for m, end in zip(hits, [m.start() for m in hits[1:]] + [len(text)]):
        body = text[m.end() : end].strip()
        if len(body) >= 75 and not re.search(r"(?:[.]{4}|…{2,})", body[:90]):
            yield (m.start(), end, m[1], "title_heading")


def publication_rows():
    repeated = defaultdict(dict)
    for r in rows("city-headings"):
        if r["decision"] == "indexed":
            repeated[r["city"], r["publication"]][r["number"]] = (int(r["start"]), int(r["stop"]))
    for place, name, info in roster():
        for book in [info["publication_book"], "CityIrrigon" if place == "city/irrigon" else ""]:
            if not book:
                continue
            yield from document_ranges(place, name, book, repeated)


def document_ranges(place, name, book, repeated):
    for path in sorted((ROOT / book).glob("*.jsonl")):
        with path.open() as f:
            for line, raw in enumerate(f, 1):
                doc = json.loads(raw)
                if doc["kind"] not in ("local_pdf", "local_ocr", "pdf"):
                    continue
                text = doc["text"]
                known = repeated[name, doc["citation"]]
                hits = [(a, b, n, "repeated_heading") for n, (a, b) in known.items()]
                if book == "CityIrrigon":
                    hits.extend(irrigon_sections(text, doc["citation"].split()[1]))
                for number, heading, a, b in (() if book == "CityIrrigon" else candidates(text)):
                    if number in known or not re.search(r"[A-Za-z]{3}", heading):
                        continue
                    # Dot leaders, bare references and numeric lists are weak evidence.
                    if re.search(r"\.{3}|\b(?:pursuant to|as provided in)\b", heading, re.I):
                        continue
                    hits.append((a, b, number, "printed_heading"))
                for start, stop, number, method in sorted(hits):
                    if not (0 <= start < stop <= len(text) and number in text[start : start + 40]):
                        raise ValueError((path, line, number))
                    yield dict(
                        place=place,
                        book=book,
                        document=doc["citation"],
                        number=number,
                        method=method,
                        kind=doc["kind"],
                        start=start,
                        stop=stop,
                        file=str(path),
                        line=line,
                        url=doc["source"],
                    )


def write(name, items):
    with (OUT / (name + ".csv")).open("w") as out:
        w = csv.DictWriter(out, fieldnames=list(items[0]), lineterminator="\n")
        w.writeheader()
        w.writerows(items)


def coverage(items):
    publications = Counter(r["place"] for r in items)
    archive = Counter(r["place"] for r in rows("historical-sections"))
    zones = Counter(r["type"] + "/" + r["slug"] for r in rows("zoning"))
    secondary = json.loads(Path("supplements/locus/collection.json").read_text())["books"]
    county_links = json.loads(Path("tools/county-links.json").read_text())
    for place, name, r in roster():
        code = int(r["code_text"])
        missing = int(r["missing_body"])
        gap = "missing_bodies" if missing else ""
        if r["code_book"] == "CityIrrigon":
            gap = "title_review"
        if not code:
            gap = "secondary_only" if place in secondary else "dedicated_code_needed"
        links = (
            county_links.get(name, [])
            if place.startswith("county/")
            else [r["directory_code"], r["website"], r["profile"]]
        )
        yield dict(
            place=place,
            name=name,
            codeBook=r["code_book"],
            codeRecords=code,
            missingBodies=missing,
            publicationBook=r["publication_book"],
            publications=int(r["publication_text"]),
            publicationRanges=publications[place],
            archiveBook=r["archive_book"],
            archiveRanges=archive[place],
            locusBook=secondary.get(place, ""),
            zoneLabels=zones[place],
            review=gap,
            source="|".join(u for u in links if u),
        )


def publication_leads(items):
    """Match local numbers only within their source jurisdiction, never across cities."""
    books = {}
    for place, name, r in roster():
        for field in ("code_book", "publication_book", "archive_book", "transport_book"):
            if r[field]:
                books[r[field]] = place
    lookup = defaultdict(list)
    for row in items:
        lookup[row["place"], row["number"]].append(row)
    for index, source in enumerate(rows("unmatched"), 1):
        place = books.get(source["book"])
        if not place:
            continue
        target = source["target"]
        key = target
        hits = lookup.get((place, key))
        if not hits and re.fullmatch(r"\d+(?:-\d+[A-Z]?){2,3}", key) and key[-1].isalpha():
            key = key[:-1]
            hits = lookup.get((place, key))
        for r in hits or []:
            yield dict(
                unmatchedRow=index,
                place=place,
                book=source["book"],
                source=source["source"],
                target=target,
                match="exact_number" if key == target else "possible_parent",
                number=key,
                document=r["document"],
                method=r["method"],
                sourceKind=r["kind"],
                start=r["start"],
                stop=r["stop"],
                url=r["url"],
            )


def main():
    items = list(publication_rows())
    write("publication-sections", items)
    write("publication-leads", list(publication_leads(items)))
    with Path("Metro/Publications.jsonl").open("w") as out:
        for r in items:
            out.write(
                json.dumps(
                    {
                        k: r[k]
                        for k in (
                            "place",
                            "document",
                            "number",
                            "method",
                            "kind",
                            "start",
                            "stop",
                            "url",
                        )
                    },
                    separators=(",", ":"),
                )
                + "\n"
            )
    places = list(coverage(items))
    write("jurisdictions", places)
    write("jurisdiction-review", [r for r in places if r["review"]])
    print(
        len(items),
        len(set(r["place"] for r in items)),
        Counter(r["method"] for r in items),
        Counter(r["review"] for r in places),
    )


if __name__ == "__main__":
    main()
