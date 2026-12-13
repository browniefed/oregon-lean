"""Compare LOCUS candidates with published section fingerprints. Offline."""

import csv
import hashlib
import json
import re
from collections import Counter, defaultdict

from municipal_review import LOCUS, OUT, entries, table
from publisher_review import INDEX

MATCHES = OUT / "publisher-comparison.jsonl"
DIFFERENCES = OUT / "publisher-differences.csv"
# ECMAScript whitespace, matching innerText.trim().replace(/\s+/g, " ").
SPACES = re.compile(
    "[\\t-\\r \\xa0\\u1680\\u2000-\\u200a\\u2028\\u2029\\u202f\\u205f\\u3000\\ufeff]+"
)


def fingerprint(text):
    return hashlib.sha256(SPACES.sub(" ", text).strip(" ").encode()).hexdigest()


def classify(ambiguous, digest, candidate):
    if ambiguous:
        return "ambiguous"
    if not digest:
        return "unavailable"
    return "same_text" if digest == candidate else "different_text"


def compare():
    published = defaultdict(list)
    for row in map(json.loads, INDEX.read_text().splitlines()):
        published[row["book"], row["citation"]].append(row)
    candidates = list(table(LOCUS / "body-candidates.csv"))
    keys = Counter((r["original_book"], r["citation"]) for r in candidates)
    texts = {}
    for book in sorted({b for b, _ in keys}):
        for _, _, record in entries(LOCUS / "LocusOR", book):
            texts[book, record["source"]] = record
    for candidate in candidates:
        book, citation, source = (candidate[k] for k in ("original_book", "citation", "source"))
        text = texts[book, source]
        assert text["kind"] == "secondary" and text["citation"] == citation
        rows = published[book, citation]
        assert rows
        ambiguous = keys[book, citation] != 1 or len(rows) != 1
        digest = ""
        if not ambiguous and rows[0]["status"] == "body_observed":
            digest = rows[0]["body"]
        supplemental = fingerprint(text["text"])
        yield {
            "book": book,
            "citation": citation,
            "source": source,
            "publisher": rows[0]["source"] if len(rows) == 1 else "",
            "ambiguous": ambiguous,
            "published": digest,
            "supplemental": supplemental,
            "status": classify(ambiguous, digest, supplemental),
        }


def differences(rows):
    return [
        [r[k] for k in ("book", "citation", "publisher", "source")]
        for r in rows
        if r["status"] == "different_text"
    ]


def verify():
    rows = list(compare())
    assert rows == list(map(json.loads, MATCHES.read_text().splitlines()))
    with DIFFERENCES.open() as f:
        assert list(csv.reader(f))[1:] == differences(rows)
    return Counter(r["status"] for r in rows)


if __name__ == "__main__":
    records = list(compare())
    MATCHES.write_text("".join(json.dumps(r, separators=(",", ":")) + "\n" for r in records))
    with DIFFERENCES.open("w") as f:
        out = csv.writer(f, lineterminator="\n")
        out.writerow(["book", "citation", "publisher", "source"])
        out.writerows(differences(records))
    print(verify())
