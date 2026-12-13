"""Compare publisher document IDs and headings with the recorded municipal gaps."""

import csv
import hashlib
import json
import re
import unicodedata
from collections import Counter
from pathlib import Path

AUDIT = Path("audit")
INDEX = AUDIT / "publisher-review.jsonl"
ISSUES = AUDIT / "publisher-exceptions.csv"
QUEUE = AUDIT / "publisher-recheck.csv"
CAPTURES = Path(".sources/municipal-check")


def gaps():
    for name in ("city-code-gaps", "municipal-gaps", "county-gaps"):
        with (AUDIT / f"{name}.csv").open() as f:
            yield from csv.DictReader(f)


def heading_hash(value):
    value = " ".join(unicodedata.normalize("NFC", value).split())
    return hashlib.sha256(value.encode()).hexdigest() if value else ""


def classify(row):
    if not row["source"]:
        return "unchecked"
    if not row["heading"]:
        return "id_unconfirmed"
    if row["heading"] != row["expected"]:
        return "heading_differs"
    return "body_observed" if row["characters"] else "heading_only"


def base(city):
    code = (
        "municipal_code"
        if city in {"Hillsboro", "Toledo", "Newport", "Hines", "Oregon City"}
        else "code_of_ordinances"
    )
    slug = city.lower().replace(" ", "_")
    return f"https://library.municode.com/or/{slug}/codes/{code}?nodeId="


def observations():
    seen = {}
    checked = {}
    for path in sorted(CAPTURES.glob("[0-9]*.json")) + sorted(
        (CAPTURES / "chapters").glob("*.json")
    ):
        doc = json.loads(path.read_text())
        city, prefix = doc["city"], doc["prefix"]
        root = base(city)
        if not (
            doc["path"] + "?nodeId=" == root
            and doc["url"] == root + prefix
            and doc["title"].endswith(f"| {city}, OR | Municode Library")
        ):
            continue
        book = (
            city.replace(" ", "")
            if city in {"Hillsboro", "Sherwood", "Wilsonville", "Oregon City"}
            else "City" + city
        )
        keys = {n[0].removeprefix("_") for n in doc["nodes"]}
        if not any(k.startswith(prefix + "_") for k in keys):
            continue
        if path.parent == CAPTURES:
            checked[book, prefix] = doc["url"]
        for node in doc["nodes"]:
            identifier = node[0].removeprefix("_")
            if not identifier.startswith(prefix + "_") or not node[1]:
                continue
            size, digest = node[2:] if len(node) == 4 else (0, "")
            key = book, identifier
            observation = (heading_hash(node[1]), size, digest, doc["url"])
            old = seen.get(key)
            # A chapter heading can carry a footnote absent from the contents.
            # Compare the body-bearing page literally, including that marker.
            if old and bool(old[1]) == bool(size) and old[:3] != observation[:3]:
                raise ValueError(f"Inconsistent publisher captures for {key}")
            if not old or size:
                seen[key] = observation
    return seen, checked


def build():
    seen, checked = observations()
    if not seen:
        raise ValueError("No publisher observations. Keep the committed snapshot.")
    for gap in gaps():
        book, document = gap["book"], gap["document"]
        fallback = next(
            (
                url
                for (b, prefix), url in checked.items()
                if book == b and document.startswith(prefix + "_")
            ),
            "",
        )
        heading, size, digest, source = seen.get((book, document), ("", 0, "", fallback))
        row = {
            "book": book,
            "document": document,
            "citation": gap["citation"],
            "expected": heading_hash(gap["issue_or_heading"]),
            "heading": heading,
            "characters": size,
            "body": digest,
            "source": source,
        }
        row["status"] = classify(row)
        yield row


def exceptions(rows):
    return [
        [r[k] for k in ("book", "document", "citation", "status", "source")]
        for r in rows
        if r["status"] not in ("body_observed", "heading_only")
    ]


def queue(rows):
    # Parent links are navigation leads, including sections with child items.
    pending = Counter()
    for row in rows:
        if row["status"] != "heading_only":
            continue
        root = row["source"].split("?nodeId=")[0]
        parent = row["document"].rsplit("_", 1)[0]
        pending[row["book"], root + "?nodeId=" + parent] += 1
    return [[book, str(count), url] for (book, url), count in pending.most_common()]


def verify(rows=None):
    if rows is None:
        rows = [json.loads(s) for s in INDEX.read_text().splitlines()]
        with ISSUES.open() as f:
            assert list(csv.reader(f))[1:] == exceptions(rows)
        with QUEUE.open() as f:
            assert list(csv.reader(f))[1:] == queue(rows)
    original = list(gaps())
    assert len(rows) == len(original) == len({(r["book"], r["document"]) for r in rows})
    for gap, row in zip(original, rows):
        assert all(gap[k] == row[k] for k in ("book", "document", "citation"))
        assert row["expected"] == heading_hash(gap["issue_or_heading"])
        assert row["status"] == classify(row)
        assert isinstance(row["characters"], int) and row["characters"] >= 0
        assert bool(row["body"]) == bool(row["characters"])
        assert not row["body"] or row["heading"]
        for k in ("heading", "body"):
            assert not row[k] or re.fullmatch("[a-f0-9]{64}", row[k])
        if row["source"]:
            root = base(
                "Oregon City" if row["book"] == "OregonCity" else row["book"].removeprefix("City")
            )
            assert row["source"].startswith(root)
            parent = row["source"][len(root) :]
            assert parent and row["document"].startswith(parent + "_")
        else:
            assert not row["heading"]
    return Counter(r["status"] for r in rows)


if __name__ == "__main__":
    results = list(build())
    print(verify(results))
    INDEX.write_text("".join(json.dumps(row, separators=(",", ":")) + "\n" for row in results))
    with ISSUES.open("w") as f:
        writer = csv.writer(f, lineterminator="\n")
        writer.writerow(["book", "document", "citation", "status", "source"])
        writer.writerows(exceptions(results))
    with QUEUE.open("w") as f:
        writer = csv.writer(f, lineterminator="\n")
        writer.writerow(["book", "headings", "candidate_parent"])
        writer.writerows(queue(results))
