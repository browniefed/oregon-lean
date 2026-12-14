"""Supplement missing city bodies. Verify against immutable publisher evidence offline."""
import argparse
import csv
import datetime
import hashlib
import json
from collections import Counter, defaultdict
from pathlib import Path

from expansion import compact, csvtext
from publisher_comparison import fingerprint
from publisher_review import INDEX, gaps, heading_hash

AUDIT = Path("audit")
DATA = Path("Metro/Recovered")
ATTEMPTS = AUDIT / "recovery-attempts.csv"
OUTCOMES = {"not_rendered", "empty_body", "has_children", "heading_change", "body_change"}


def attempts(index):
    result = {}
    if ATTEMPTS.exists():
        with ATTEMPTS.open() as f:
            for r in csv.DictReader(f):
                key = r["book"], r["document"]
                if (key in result or r["outcome"] not in OUTCOMES or
                        not valid_source(index[key], r["source"])):
                    raise ValueError(f"Check publisher observation for {key}")
                result[key] = (r["source"], r["outcome"])
    return result



def inventory():
    with (AUDIT / "jurisdictions.csv").open() as f:
        return {r["codeBook"]: r["place"] for r in csv.DictReader(f) if r["codeBook"]}


EUGENE = "https://eugene.municipal.codes/EC/"


def evidence():
    index = {(r["book"], r["document"]): r for r in map(json.loads, INDEX.read_text().splitlines())
            if r["status"] in ("body_observed", "heading_only")}
    # The scraped Eugene labels describe the penalty table, not section headings.
    # Require published article titles and hashes in a separate evidence register.
    articles = list(csv.DictReader((AUDIT / "eugene-articles.csv").read_text().splitlines()))
    urls = {r["source"] for r in articles}
    for r in articles:
        key = r["citation"]
        if ("CityEugene", key) in index or r["source"] != EUGENE + key or r["captured_from"] not in urls:
            raise ValueError("Duplicate or unexpected Eugene source")
        index["CityEugene", key] = dict(book="CityEugene", document=key, citation=key,
            expected=heading_hash(r["heading"]), source=r["source"], body=r["sha256"],
            status="publisher_article")
    return index


def chapter(row):
    root = row["source"].split("?")[0]
    return (row["source"] if row["body"] else
            root + "?nodeId=" + row["document"].rsplit("_", 1)[0])


def direct(row):
    return row["source"].split("?")[0] + "?nodeId=" + row["document"]


def valid_source(row, url):
    return url == chapter(row) or (not row["body"] and url == direct(row))


def validate(row, record):
    if (record["document"] != row["document"] or record["citation"] != row["citation"]
            or not valid_source(row, record["source"]) or
            not record["source"].startswith(EUGENE if row["book"] == "CityEugene"
                                             else "https://library.municode.com/or/")
            or heading_hash(record["heading"]) != row["expected"] or not record["text"].strip()):
        raise ValueError("Publisher, ID, heading or text mismatch")
    if datetime.date.fromisoformat(record["capturedOn"]).isoformat() != record["capturedOn"]:
        raise ValueError("Invalid capture date")
    digest = fingerprint(record["text"])
    if digest != record["bodySha256"] or (row["body"] and row["body"] != digest):
        raise ValueError("Publisher text differs from saved fingerprint")
    if row["status"] == "publisher_article":
        if (record["kind"] != "publisher_article" or
                not record["text"].startswith(record["citation"] + "\n" + record["heading"] + "\n")):
            raise ValueError("Wrong article header")
    elif record["kind"] != ("publisher_match" if row["body"] else "publisher_capture"):
        raise ValueError("Inconsistent publisher evidence")


def read_books(index):
    for path in sorted(DATA.glob("*.jsonl")):
        book = path.stem
        records = list(map(json.loads, path.read_text().splitlines()))
        seen = set()
        for r in records:
            key = (book, r["document"])
            validate(index[key], r)
            if key in seen:
                raise ValueError(f"Duplicate publisher ID {key}")
            seen.add(key)
        if not records or path.read_text() != encode(records):
            raise ValueError(path)
        yield book, records


def encode(records):
    return "".join(compact(r) + "\n" for r in sorted(records, key=lambda r: (r["citation"], r["document"])))


def import_cache(cache, captured_on=None):
    index = evidence()
    wanted = defaultdict(list)
    for row in index.values():
        if row["status"] == "publisher_article":
            continue
        wanted[chapter(row)].append(row)
        if not row["body"] and direct(row) != chapter(row):
            wanted[direct(row)].append(row)
    books = defaultdict(dict)
    for book, records in read_books(index):
        books[book].update((r["document"], r) for r in records)
    observations = attempts(index)
    skipped = Counter()
    conflicts = []
    for path in sorted(cache.glob("*.json")):
        capture = json.loads(path.read_text())
        url = capture["requested"]
        captured = capture.get("capturedOn") or captured_on
        if not captured:
            raise ValueError(f"Provide --captured-on for the legacy capture {path}")
        city = url.split("/")[4].replace("_", " ")
        if (url not in wanted or capture["url"] != url or
                not capture["title"].lower().endswith(f"| {city}, or | municode library")):
            raise ValueError(f"Confirm publisher and place for {url}")
        nodes = {k.removeprefix("_"): (h, t.strip()) for k, h, t in capture["nodes"]}
        if len(nodes) != len(capture["nodes"]):
            raise ValueError("Ambiguous publisher ID")
        if not any(r["document"] in nodes or any(k.startswith(r["document"] + "_")
                                              for k in nodes) for r in wanted[url]):
            print("No requested IDs on page", url)
        for row in wanted[url]:
            book, key = row["book"], row["document"]
            heading, body = nodes.get(key, ("", ""))
            if not body:
                if key in books[book]:
                    continue
                state = "not_rendered" if key not in nodes else "empty_body"
                if any(k.startswith(key + "_") for k in nodes):
                    state = "has_children"
                observations[book, key] = (url, state)
                skipped[state] += 1
                continue
            record = dict(citation=row["citation"], heading=heading, source=url, text=body,
                          kind="publisher_match" if row["body"] else "publisher_capture",
                          document=key, bodySha256=fingerprint(body), capturedOn=captured)
            try:
                validate(row, record)
                old = books[book].get(key)
                if old and old["bodySha256"] != record["bodySha256"]:
                    raise ValueError("Change since earlier recovery")
            except ValueError as error:
                observations[book, key] = (url, "heading_change" if heading_hash(heading) != row["expected"]
                                            else "body_change")
                conflicts.append([book, key, url, str(error), record["bodySha256"]])
                continue
            books[book].setdefault(key, record)
            observations.pop((book, key), None)
    if not books:
        raise ValueError("No recoveries to write")
    DATA.mkdir(exist_ok=True)
    for book, records in books.items():
        if records:
            path = DATA / (book + ".jsonl")
            data = encode(records.values())
            if not path.exists() or path.read_bytes() != data.encode():
                path.write_text(data)
    ATTEMPTS.write_text(csvtext("book document source outcome", (
        (book, key, url, result)
        for (book, key), (url, result) in sorted(observations.items()))))
    (cache / "conflicts.csv").write_text(csvtext("book document source reason digest", conflicts))
    print("Held for review", len(conflicts), skipped)


def outputs():
    places = inventory()
    index = evidence()
    rows, entries, recovered = [], [], set()
    original = {(r["book"], r["document"]): r for r in gaps()}
    for book, records in read_books(index):
        place = places[book]
        kind, slug = place.split("/")
        digest = hashlib.sha256(encode(records).encode()).hexdigest()
        filled = sum((book, r["document"]) in original for r in records)
        rows.append([place, book, len(records), filled,
                     sum(r["kind"] == "publisher_match" for r in records), digest])
        first, last = compact(records[0]["citation"]), compact(records[-1]["citation"])
        entries.append(f'  -- {digest}\n  (.{kind} "{slug}", (⟨"Recovered/{book}", '
                       f'#[⟨{first}, {last}, {len(records)}, include_str "Recovered/{book}.jsonl"⟩]⟩ : Book))')
        recovered.update((book, r["document"]) for r in records)
    if not entries:
        raise ValueError("Missing recovery data")
    yield AUDIT / "recovery.csv", csvtext("place original_book records filled_gaps matching_prior_sha256 file_sha256", rows)
    observations = attempts(index)
    if recovered - original.keys() != {("CityEugene", "4.990")}:
        raise ValueError("Expected Eugene 4.990 as the only supplemental table")
    recovered.intersection_update(original)
    with (AUDIT / "jurisdictions.csv").open() as f:
        leads = {r["codeBook"]: r["source"].split("|")[0] for r in csv.DictReader(f)}
    missing_bodies = set()
    parents = {k for k, (_, outcome) in observations.items()
               if outcome == "has_children" and k not in recovered}
    children = []
    for prefix in ("city-code", "municipal", "county"):
        with (AUDIT / (prefix + "-index.csv")).open() as f:
            for row in csv.DictReader(f):
                if row["kind"] == "missing_body":
                    missing_bodies.add((row["book"], row["document"]))
                parent = row["book"], row["document"].rpartition("_")[0]
                if parent in parents:
                    children.append([*parent, index[parent]["citation"], row["document"],
                                     row["citation"], row["kind"], observations[parent][0]])
    if not recovered <= missing_bodies or not missing_bodies <= original.keys():
        raise ValueError("Publisher supplement differs from the missing body inventory")
    pending = []
    with (AUDIT / "cannon-beach-contents.csv").open() as f:
        contents = {("CityCannonBeach", r["parent"]) for r in csv.DictReader(f)}
    for r in map(json.loads, INDEX.read_text().splitlines()):
        key = r["book"], r["document"]
        if key in recovered:
            continue
        if key in index:
            source, outcome = observations.get(key, (chapter(r), "unvisited"))
        else:
            source, outcome = r["source"] or original[key]["source"], "publisher_exception"
        if key in contents:
            outcome = "indexed_children"
        issue = "missing_body" if key in missing_bodies else original[key]["issue_or_heading"]
        pending.append([*key, r["citation"], r["status"], source, outcome, issue, leads[key[0]]])
    yield AUDIT / "recovery-pending.csv", csvtext(
        "book document citation status source outcome issue jurisdiction_lead", pending)
    yield AUDIT / "recovery-children.csv", csvtext(
        "book parent parent_citation document citation kind source", sorted(children))
    yield Path("Metro/Recovered.lean"), '''-- Generated by tools/recovery.py
import Portland.Corpus.Model

namespace Metro.Recovered
open Portland.Corpus

def books : Array (Jurisdiction × Book) := #[
''' + ",\n".join(entries) + '''
]

def attach (c : Collection) : Collection := Id.run do
  let some (_, book) := books.find? (·.1 == c.jurisdiction) | return c
  return {c with books := c.books.push book}

end Metro.Recovered
'''


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    mode = parser.add_mutually_exclusive_group()
    mode.add_argument("--check", action="store_true")
    mode.add_argument("--import-cache", type=Path)
    parser.add_argument("--captured-on", help="UTC date for legacy captures that lack a timestamp")
    args = parser.parse_args()
    if args.import_cache:
        import_cache(args.import_cache, args.captured_on)
    for path, data in outputs():
        if not path.exists() or path.read_bytes() != data.encode():
            if args.check:
                raise SystemExit(f"Regenerate {path} with python tools/recovery.py")
            path.write_text(data)
