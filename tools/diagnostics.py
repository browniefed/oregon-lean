"""Review queues for high-specificity textual patterns. Never modify the publication."""

import csv
import json
import re
from collections import defaultdict

from audit import ARCHIVE, CITY, METRO, OUT, ROOT, RULES, jurisdiction, safe

LO = r"(?:not less than|at least|no fewer than|a minimum of)"
HI = r"(?:not more than|at most|no more than|a maximum of)"
UNITS = r"(?:business days?|calendar days?|days?|hours?|months?|years?|feet|inches|square feet|percent|dollars?)"
BOUNDS = re.compile(
    rf"\b{LO}\s+(\d{{1,7}})\s+({UNITS}),?\s+(?:but|and|nor)\s+{HI}\s+(\d{{1,7}})\s+\2\b", re.I
)
TERM = r'["“]([\w -]{2,70})["”]'
ALIAS = re.compile(TERM + r"\s+(?:means|has the same meaning as)\s+" + TERM + r"\s*[.;]", re.I)
EXCEPTION = re.compile(
    r"\bexcept (?:as (?:provided|specified|defined) (?:in|by)|under|for)\s*$", re.I
)
DEFINE = re.compile(
    r"\b(?:as defined (?:in|by)|has the meaning given (?:in|by)|definitions? (?:in|of))\s*$", re.I
)
FEES = re.compile(r"\b(?:fees?|surcharges?|assessments?|fines?)\b", re.I)


def body(r):
    text = re.split(
        "Statutory/Other Authority:|Statutes/Other Implemented:|History:", r["text"], maxsplit=1
    )[0]
    text = re.sub(r"(?m)^\s*Page \d+ of \d+\s*$", " ", text)
    text = re.sub(r"\s+", " ", text).strip()
    text = text.removeprefix(r["citation"][4:]).lstrip().removeprefix(r["heading"]).strip()
    return re.sub(r"\s+", " ", text)


def versions():
    editions = []
    for book in ["AdministrativeRules", "OctoberRules"]:
        entries = defaultdict(list)
        for p in sorted((ROOT / book).glob("*.jsonl")):
            with p.open() as f:
                for l in f:
                    r = json.loads(l)
                    entries[r["citation"]].append((body(r), r["source"], r["kind"], r["heading"]))
        editions.append(entries)
    jan, october = editions
    for key in sorted(jan.keys() & october.keys()):
        a, b = jan[key], october[key]
        x, y = a[0][0], b[0][0]
        if a[0][3].startswith("Page "):
            x = x.removeprefix(b[0][3]).strip()
        if len(a) != 1 or len(b) != 1:
            status = "multiple versions"
        elif "missing_body" in (a[0][2], b[0][2]) or not x or not y:
            status = "check body"
        elif x == y:
            continue
        else:
            status = "text differs"
        i = next(
            (i for i, (left, right) in enumerate(zip(x, y)) if left != right), min(len(x), len(y))
        )
        yield [
            key,
            status,
            len(a),
            len(b),
            i,
            safe(x[max(0, i - 55) : i + 95]),
            safe(y[max(0, i - 55) : i + 95]),
            a[0][1],
            b[0][1],
        ]


def restricted(book):
    return book in ARCHIVE or book not in (METRO | CITY | RULES | {"Statutes"})


def textual(r):
    text = r["text"]
    for m in BOUNDS.finditer(text):
        if int(m[1]) > int(m[3]):
            yield "inverted_bounds", m.start(), m[0]
    for m in ALIAS.finditer(text):
        if m[1].casefold() == m[2].casefold():
            yield "circular_definition", m.start(), m[0]


def findings():
    aliases = defaultdict(set)
    with (OUT / "amendments.csv").open() as f:
        for r in csv.DictReader(f):
            if r["event"] == "formerly":
                aliases[r["target"]].add(r["source"])
            if r["event"] == "renumbered":
                aliases[r["source"]].add(r["target"])
    for p in sorted(ROOT.glob("*/*.jsonl")):
        book = p.parent.name
        if restricted(book):
            continue
        with p.open() as f:
            for line, raw in enumerate(f, 1):
                r = json.loads(raw)
                if r["kind"] in ("history", "missing_body", "link", "heading", "section_candidate"):
                    continue
                for finding, start, match in textual(r):
                    yield [
                        finding,
                        jurisdiction(book),
                        book,
                        r["citation"],
                        "",
                        "",
                        safe(match),
                        r["source"],
                        p,
                        line,
                        start,
                    ]
    multiple = set()
    with (OUT / "review.csv").open() as f:
        for row in csv.DictReader(f):
            book = row["book"]
            if restricted(book):
                continue
            category = row["category"]
            key = row["target"]
            text = row["context"]
            prefix = text.partition(row["as_printed"])[0]
            prefix = re.sub(r"(?:ORS|OAR|PCC|(?:city code )?section|§)\s*$", "", prefix, flags=re.I)
            reason = ""
            if category == "historical_marker" and key in aliases:
                reason = "historical_number"
            if category == "no_match":
                if EXCEPTION.search(prefix):
                    reason = "exception_target"
                elif DEFINE.search(prefix):
                    reason = "definition_target"
                elif FEES.search(text):
                    reason = "fee_or_penalty_context"
                elif key in aliases:
                    reason = "possible_renumbering"
            if not reason:
                continue
            k = book, row["source"], key, reason
            if k in multiple:
                continue
            multiple.add(k)
            yield [
                reason,
                jurisdiction(book),
                book,
                row["source"],
                key,
                " | ".join(sorted(aliases.get(key, ()))),
                text,
                row["source_url"],
                "",
                "",
                row["record_offset"],
            ]


def enriched():
    with open("tools/oar-agencies.csv") as f:
        agencies = {r["chapter"]: r["agency"] for r in csv.DictReader(f)}
    for row in findings():
        reason, place, book, key = row[:4]
        edition = {
            "Statutes": "2025 ORS",
            "AdministrativeRules": "January 2026 official compilation",
            "OctoberRules": "October 2026 secondary snapshot",
        }.get(book, "December 2026 collection, verify edition")
        office = place + " local government"
        if book in RULES:
            office = agencies.get(key[4:7], "Oregon agency to verify")
        if book == "Statutes":
            office = "Oregon Legislative Counsel"
        confidence = "low" if reason == "fee_or_penalty_context" else "medium"
        yield [*row, edition, office, confidence]


def write(name, header, rows):
    with (OUT / (name + ".csv")).open("w") as f:
        w = csv.writer(f, lineterminator="\n")
        w.writerow(header.split())
        w.writerows(rows)


if __name__ == "__main__":
    write(
        "rule-changes",
        "citation review january_count october_count first_difference january_excerpt october_excerpt january_url october_url",
        versions(),
    )
    write(
        "findings",
        "review jurisdiction book source target numbering_leads excerpt url file line offset edition review_office confidence",
        enriched(),
    )
