"""Trace missing municipal bodies without merging publications or deciding legal effect."""

import csv
import json
import re
from collections import Counter, defaultdict
from pathlib import Path

from audit import LOCAL_CODE, ROOT

LOCUS = Path("supplements/locus")
OUT = LOCUS / "review"
TABLES = {
    "CitySalem": "Doc CD_COMPARATIVE_TABLELE",
    "CityLebanon": "Doc COCOTADILI",
    "CityOntario": "Doc COCOTADILI",
}
START = {
    "CitySalem": re.compile(r"^Ord\. No\. (\d+(?:-\d+)?[A-Z]?)\b"),
    "CityLebanon": re.compile(r"^(\d{4}) "),
    "CityOntario": re.compile(r"^(\d{4}(?:-\d{4})?) "),
}
NUMBER = {
    "CitySalem": r"\d{1,3}[A-Z]?\.\d{3,4}",
    "CityLebanon": r"\d{1,2}\.\d{2}\.\d{3}",
    "CityOntario": r"\d{1,2}-\d{1,2}-\d{1,3}(?:\.\d+)?[A-Z]?",
}
ORD = re.compile(r"\bOrd\.\s+(?:No\.\s+)?(\d+(?:-\d+)?[A-Z]?)(?![\w-])")
DATE = re.compile(r"^ *(\d\d?- *\d\d?-(?:20\d\d|\d\d))\b")
CITE = re.compile(r"^(?:(?:Sec\.|Section|§+)\s*)?\d+[A-Za-z]?(?:[.-]\d+[A-Za-z]?)+", re.I)


def table(path):
    with path.open() as f:
        yield from csv.DictReader(f)


def entries(root, book):
    for path in sorted((root / book).glob("*.jsonl")):
        with path.open() as f:
            for i, line in enumerate(f, 1):
                yield path, i, json.loads(line)


def title(s):
    return re.sub("[^a-z0-9]+", "", CITE.sub("", s).casefold())


def in_range(key, first, last):
    # The section suffix must be numeric, in a single chapter. Only compare
    # known missing keys. Do not fabricate intermediate section numbers.
    pieces = [re.fullmatch(r"(.+[.-])(\d+)", k) for k in (key, first, last)]
    if not all(pieces) or len({m[1] for m in pieces}) != 1:
        return False
    n, lo, hi = [int(m[2]) for m in pieces]
    return lo <= n <= hi


def legislation(book, text, keys):
    """Keep the table locator and ordinance label, including continuation lines."""
    number = NUMBER[book]
    pattern = re.compile(rf"(?<![\w.-])({number})(?:\s*—\s*({number}))?(?![\w.-])")
    ordinance = None
    for i, line in enumerate(text.splitlines(), 1):
        m = START[book].match(line)
        if m:
            ordinance = m[1]
            start = i
            date = DATE.match(line[m.end() :])
            stamp = date[1].replace(" ", "") if date else ""
            line = line[m.end() + (date.end() if date else 0) :]
        elif book == "CitySalem" and line.startswith(("Ord.", "Res.")):
            ordinance = None
        if not ordinance:
            continue
        for ref in pattern.finditer(line):
            a, b = ref[1], ref[2]
            hits = (k for k in keys if in_range(k, a, b)) if b else ([a] if a in keys else [])
            for key in hits:
                yield key, dict(
                    table=TABLES[book],
                    ordinance=ordinance,
                    date=stamp,
                    firstLine=start,
                    mentionLine=i,
                    printed=ref[0],
                    range=bool(b),
                )


def archive_text(archive):
    with Path(archive["file"]).open() as f:
        row = json.loads(next(l for i, l in enumerate(f, 1) if i == int(archive["line"])))
    assert row["citation"] == archive["document"] and row["source"] == archive["url"]
    return row["text"]


def archive_comparison(archive, text, candidate):
    body = text[int(archive["start"]) : int(archive["stop"])]
    assert archive["number"] in body[:60]
    info = dict(
        document=archive["document"],
        edition=archive["edition"],
        url=archive["url"],
        start=int(archive["start"]),
        stop=int(archive["stop"]),
    )
    if candidate:
        # Literal content comparison after removing an ordinance footer and
        # collapsing whitespace. Keep numbers, case, punctuation and negations.
        source = " ".join(body.partition("\n")[2].split())
        value = " ".join(re.sub(r"\s*\(Ord\. [^\n]*\)\s*$", "", candidate["text"]).split())
        info["sameBody"] = bool(len(value) >= 40 and source == value)
    return info


def code_places():
    return {
        r["code_book"]: kind + "/" + r["slug"]
        for kind, name in (("city", "cities"), ("county", "counties"))
        for r in table(Path("audit", name + ".csv"))
        if r["code_book"]
    }


def collect():
    places = code_places()
    keys = defaultdict(set)
    gaps = defaultdict(list)
    for book, place in places.items():
        manifest = json.loads((ROOT / book / "manifest.json").read_text())
        if not manifest["kinds"].get("missing_body"):
            continue
        for path, i, r in entries(ROOT, book):
            if r["kind"] == "missing_body":
                keys[book].add(r["citation"])
                gaps[place, r["citation"]].append((book, str(path), i, r))
    histories = defaultdict(list)
    for a in table(Path("audit/historical-sections.csv")):
        key = a["place"], a["number"]
        if (
            key in gaps
            and title(a["heading"])
            and any(title(row["heading"]) == title(a["heading"]) for *_, row in gaps[key])
        ):
            histories[key].append(a)
    links = defaultdict(list)
    for book, doc in TABLES.items():
        for path, i, r in entries(ROOT, book):
            if r["citation"] == doc:
                for key, link in legislation(book, r["text"], sorted(keys[book])):
                    links[places[book], key].append(
                        dict(link, file=str(path), line=i, url=r["source"])
                    )
    matches = {r["source"]: r for r in table(LOCUS / "body-candidates.csv")}
    bodies = defaultdict(list)
    manifest = json.loads((LOCUS / "collection.json").read_text())
    for place, book in manifest["books"].items():
        for _, _, r in entries(LOCUS / "LocusOR", book):
            m = matches.pop(r["source"], None)
            if not m:
                continue
            key = place, r["citation"]
            assert (m["place"], m["citation"]) == key and r["kind"] == "secondary"
            assert len(r["text"]) >= 40 and any(
                b == m["original_book"] and title(row["heading"]) == title(r["heading"])
                for b, _, _, row in gaps[key]
            )
            bodies[key].append(r)
    assert not matches
    chapters = {r["chapter"]: r["url"] for r in table(Path("tools/lebanon-chapters.csv"))}
    adoptions = list(table(Path("tools/local-adoptions.csv")))
    cached = {}
    for key, originals in sorted(gaps.items()):
        place, citation = key
        sources = bodies[key]
        historical = []
        for a in histories[key]:
            if a["document"] not in cached:
                cached[a["document"]] = archive_text(a)
            historical.append(
                archive_comparison(
                    a, cached[a["document"]], sources[0] if len(sources) == 1 else None
                )
            )
        shared = []
        review = []
        for link in links[key]:
            found = [r["source"] for r in sources if link["ordinance"] in ORD.findall(r["text"])]
            if found:
                shared.append(dict(link, matches=found))
            if link["date"].split("-")[-1] in ("26", "2026") and len(found) < len(sources):
                review.append(
                    dict(link, missing=[r["source"] for r in sources if r["source"] not in found])
                )
        public = chapters.get(citation.rsplit(".", 1)[0], "") if place == "city/lebanon" else ""
        yield dict(
            place=place,
            citation=citation,
            core=[
                dict(book=b, file=p, line=i, heading=r["heading"], url=r["source"])
                for b, p, i, r in originals
            ],
            candidates=[r["source"] for r in sources],
            archive=historical,
            ordinanceOverlap=shared,
            check2026=review,
            chapterUrl=public,
            chapterReview=[
                a
                for a in adoptions
                if a["place"] == place and citation.startswith(a["chapter"] + ".")
            ],
        )


def status(r):
    if len(r["core"]) > 1 or len(r["candidates"]) > 1:
        return "duplicate"
    if r["check2026"]:
        return "check_2026_table"
    if r["chapterReview"]:
        return "chapter_review"
    if r["ordinanceOverlap"]:
        return "ordinance_overlap"
    if r["candidates"]:
        return "heading_match"
    if r["archive"]:
        return "archive_only"
    return "no_match"


def compare_2026(places):
    # Include previously published numbers even when the newer snapshot
    # has removed the heading or marked it as historical.
    with (OUT / "table-2026.csv").open("w") as f:
        w = csv.writer(f, lineterminator="\n")
        w.writerow(
            "place citation ordinance date printed range mentions_ordinance core_kinds source table file line first_line mention_line".split()
        )
        for book, doc in TABLES.items():
            origin = None
            kinds = defaultdict(set)
            for path, line, row in entries(ROOT, book):
                kinds[row["citation"]].add(row["kind"])
                if row["citation"] == doc:
                    origin = (path, line, row["text"])
            assert origin, (book, doc)
            path, line, text = origin
            records = defaultdict(list)
            for _, _, row in entries(LOCUS / "LocusOR", book):
                if row["kind"] == "secondary":
                    records[row["citation"]].append(row)
            for key, link in legislation(book, text, sorted(records)):
                if link["date"].split("-")[-1] not in ("26", "2026"):
                    continue
                for row in records[key]:
                    w.writerow(
                        [
                            places[book],
                            key,
                            link["ordinance"],
                            link["date"],
                            link["printed"],
                            link["range"],
                            link["ordinance"] in ORD.findall(row["text"]),
                            " | ".join(sorted(kinds[key])),
                            row["source"],
                            doc,
                            path,
                            line,
                            link["firstLine"],
                            link["mentionLine"],
                        ]
                    )


def main():
    OUT.mkdir(exist_ok=True, parents=True)
    index = {}
    with (OUT / "evidence.jsonl").open("w") as data, (OUT / "missing-bodies.csv").open("w") as f, (
        OUT / "edition-alerts.csv"
    ).open("w") as g:
        w = csv.writer(f, lineterminator="\n")
        w.writerow(
            "place citation status core_rows locus_rows archive_rows shared_ordinances check_2026 chapter_url evidence_line".split()
        )
        alerts = csv.writer(g, lineterminator="\n")
        alerts.writerow("place citation status check_2026 chapter_notice evidence_line".split())
        for i, r in enumerate(collect(), 1):
            key = r["place"], r["citation"]
            st = status(r)
            r["status"] = st
            data.write(json.dumps(r, ensure_ascii=False, separators=(",", ":")) + "\n")
            shared = " | ".join(sorted({x["ordinance"] for x in r["ordinanceOverlap"]}))
            check = " | ".join(sorted({x["ordinance"] for x in r["check2026"]}))
            w.writerow(
                [
                    *key,
                    st,
                    len(r["core"]),
                    len(r["candidates"]),
                    len(r["archive"]),
                    shared,
                    check,
                    r["chapterUrl"],
                    i,
                ]
            )
            if st in ("check_2026_table", "duplicate", "chapter_review"):
                alerts.writerow(
                    [*key, st, check, " | ".join(a["ordinance"] for a in r["chapterReview"]), i]
                )
            index[key] = (st, i, bool(r["candidates"] or r["archive"]))
    places = code_places()
    with (OUT / "citation-leads.csv").open("w") as f:
        w = csv.writer(f, lineterminator="\n")
        w.writerow("place source_book source target status unmatched_row evidence_line".split())
        for i, r in enumerate(table(Path("audit/unmatched.csv")), 1):
            if r["category"] != "missing_body":
                continue
            place = places.get(LOCAL_CODE.get(r["book"]))
            pair = index.get((place, r["target"]))
            if pair and pair[2]:
                w.writerow([place, r["book"], r["source"], r["target"], pair[0], i, pair[1]])
    compare_2026(places)
    counts = dict(
        missingRecords=sum(int(r["core_rows"]) for r in table(OUT / "missing-bodies.csv")),
        distinctKeys=len(index),
        withTextLead=sum(v[2] for v in index.values()),
        byStatus=Counter(v[0] for v in index.values()),
        unmatchedWithTextLead=sum(1 for _ in table(OUT / "citation-leads.csv")),
        alerts=sum(1 for _ in table(OUT / "edition-alerts.csv")),
        table2026=Counter(r["mentions_ordinance"] for r in table(OUT / "table-2026.csv")),
    )
    (OUT / "summary.json").write_text(json.dumps(counts, indent=2, sort_keys=True) + "\n")
    print(counts)


if __name__ == "__main__":
    main()
