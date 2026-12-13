"""One review record per original citation occurrence. Never rewrite the source."""
import argparse
import csv
import hashlib
import io
import json
import re
from itertools import zip_longest
from collections import Counter, defaultdict
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
AUDIT = ROOT / "audit"
LOCUS = ROOT / "supplements/locus"
INPUTS = {
    "core": AUDIT / "unmatched.csv",
    "variants": AUDIT / "review.csv",
    "unmatched": AUDIT / "expansion-unmatched.csv",
    "ambiguous": AUDIT / "expansion-ambiguous.csv",
    "locus": LOCUS / "unmatched.csv",
}


def rows(path):
    with path.open(encoding="utf-8", newline="") as f:
        yield from csv.DictReader(f)


def csv_bytes(header, data):
    out = io.StringIO()
    w = csv.writer(out, lineterminator="\n")
    w.writerow(header.split())
    w.writerows(data)
    return out.getvalue().encode()


def stamp(row):
    return hashlib.sha256(json.dumps(row, sort_keys=True, ensure_ascii=False).encode()).hexdigest()[:24]


def occurrence(row):
    return tuple(row[k] for k in ("book", "source", "target", "file", "line", "record_offset"))


def inputs(dataset):
    for i, r in enumerate(rows(INPUTS[dataset]), 1):
        # The other review categories already have occurrence-level core records.
        if dataset != "variants" or r["category"] in {"multiple_records", "historical_marker"}:
            yield i, r


def variants():
    numbers = {r["citation"]: r for r in rows(AUDIT / "ors-numbering.csv")}
    windows = Counter(r["citation"] for r in rows(AUDIT / "ors-print-versions.csv"))
    repeals = defaultdict(list)
    for r in rows(AUDIT / "ors-timeline.csv"):
        if r["event"] == "repealed":
            repeals[r["citation"]].append(r["chapter"])
    for i, r in inputs("variants"):
        target = r["target"]
        route, detail = r["category"], ""
        if route == "historical_marker" and target in numbers:
            route = "numbering_" + numbers[target]["status"]
            detail = numbers[target]["path"]
        elif route == "multiple_records" and target in windows:
            route = "dated_print_variant"
            detail = f"{windows[target]} alternatives in ors-print-versions.csv"
        if target in repeals:
            if route == "historical_marker":
                route = "repeal_event"
            detail = " | ".join(filter(None, [detail] + repeals[target]))
        yield i, r, route, detail, ""


def core():
    numbers = {r["citation"]: r for r in rows(AUDIT / "ors-numbering.csv")}
    editions = {r["citation"]: r["edition_with_identifier"] for r in rows(AUDIT / "rule-editions.csv")}
    repeals = defaultdict(list)
    for r in rows(AUDIT / "ors-timeline.csv"):
        if r["event"] == "repealed":
            repeals[r["citation"]].append(r["chapter"])
    pdf = defaultdict(set)
    for r in rows(AUDIT / "publication-leads.csv"):
        pdf[int(r["unmatchedRow"])].add((r["match"], r["document"], r["start"]))
    reporters = {occurrence(r) for r in rows(AUDIT / "reporter-leads.csv")}
    alerts = {int(r["unmatchedRow"]): r["findings"] for r in rows(AUDIT / "citation-leads.csv")}
    recovered = defaultdict(list)
    for path in sorted((ROOT / "Metro/Recovered").glob("*.jsonl")):
        for r in map(json.loads, path.read_text().splitlines()):
            recovered[path.stem, r["citation"]].append(r["document"])
    books = {}
    for file in ("cities", "counties"):
        for place in rows(AUDIT / (file + ".csv")):
            for field in ("code_book", "archive_book", "transport_book", "publication_book"):
                if place[field]:
                    books[place[field]] = place["code_book"]
    for i, r in enumerate(rows(INPUTS["core"]), 1):
        key = r["target"]
        route = r["category"]
        leads = []
        matches = recovered.get((books.get(r["book"]), key))
        if matches:
            leads.append(("publisher_body" if len(matches) == 1 else "publisher_duplicates",
                          "|".join(matches)))
        if key in numbers:
            n = numbers[key]
            leads.append(("numbering_" + n["status"], n["path"]))
        if key in repeals:
            leads.append(("repeal_event", " | ".join(repeals[key])))
        if key in editions:
            leads.append(("rule_edition", editions[key]))
        if i in pdf:
            leads.append(("pdf_candidate" if len(pdf[i]) == 1 else "pdf_multiple", str(len(pdf[i]))))
        if occurrence(r) in reporters:
            leads.append(("reporter_candidate", "reporter-leads.csv"))
        if leads:
            route = leads[0][0]
        elif route == "no_match" and r["basis"].endswith("ocr"):
            route = "check_scan"
        yield i, r, route, "; ".join(k + "=" + v for k, v in leads), alerts.get(i, "")


# Pin these investigations to a specific occurrence, never to a bare printed number.
MOUNT_ANGEL = {
    ("Expansion 1b0f6b63b1ebb2e4", "2927", "92.06"):
        ("repealed_chapter_lead", "Check Ord. 717 and former 92.06 against 97.07(B)."),
    ("Expansion 2250f3b9d49a8b00", "1044", "1-13"):
        ("legacy_unmapped", "Compare the 1993 edition and the history of 10.18 including its example."),
    ("Expansion fdf197e31340f7df", "66", "33.33"):
        ("same_ordinance_lead", "Check original Ord. 715 and amendments to 33.12 against 33.08."),
}


def local(dataset):
    legacy = {(r["document"], r["offset"]): r for r in rows(AUDIT / "mount-angel-crosswalk.csv")}
    sections = defaultdict(set)
    for r in rows(AUDIT / "expansion-sections.csv"):
        sections[r["city"], r["number"]].add(r["document"])
    kinds = {(r["city"], r["document"]): r["kind"] for r in rows(AUDIT / "expansion-sources.csv")}
    for i, r in enumerate(rows(INPUTS[dataset]), 1):
        city, doc, target = r["city"], r["document"], r["target"]
        kind = kinds[city, doc]
        route, detail = "no_local_match", ""
        cross = legacy.get((doc, r["offset"])) if city == "Mount Angel" else None
        if cross and cross["prior"] == target:
            detail = cross["disposition"]
            if detail.startswith("Repealed"):
                route = "legacy_repeal"
            elif (city, detail) in sections:
                route = "legacy_section"
            else:
                route = "legacy_table_review"
        elif dataset == "ambiguous":
            docs = sections[city, target]
            route = "multiple_documents" if len(docs) > 1 else "repeated_in_document"
            detail = f"{r['candidates']} ranges in {len(docs)} documents"
        elif city == "Mount Angel" and (doc, r["offset"], target) in MOUNT_ANGEL:
            route, detail = MOUNT_ANGEL[doc, r["offset"], target]
        elif city == "Mount Angel" and re.search(r"1993 Code,\s*§\s*" + re.escape(target) + r"\b", r["context"]):
            route = "legacy_unmapped"
        elif kind.endswith("ocr"):
            route = "check_scan"
        elif kind == "planning_archive":
            route = "check_historical_edition"
        yield i, r, route, detail, ""


def locus():
    for i, r in enumerate(rows(INPUTS["locus"]), 1):
        # Preserve secondary material and attribution under supplements/locus.
        prior = r["excerpt"].partition(r["as_printed"])[0]
        state = re.search(r"\bO\.?R\.?S\.?\s*§?\s*$", prior, re.I)
        yield i, r, "check_ors_context" if state else "check_secondary_edition", "", ""


def outputs():
    totals = Counter()
    for dataset in INPUTS:
        generators = {"core": core, "variants": variants, "locus": locus}
        records = generators[dataset]() if dataset in generators else local(dataset)
        def classify():
            for i, row, route, detail, alert in records:
                totals[dataset, route] += 1
                place = row.get("book") or row.get("city") or row.get("place")
                yield dataset, i, stamp(row), place, row["target"], route, detail, alert
        path = (LOCUS / "review" if dataset == "locus" else AUDIT) / ("triage-" + dataset + ".csv")
        yield path, csv_bytes("dataset source_row fingerprint book_or_place target route evidence alert", classify())
    yield AUDIT / "triage-summary.csv", csv_bytes("dataset route occurrences", (
        (k, v, count) for (k, v), count in sorted(totals.items())))


def lookup(q):
    dataset = q["dataset"]
    if dataset not in INPUTS:
        raise ValueError("Expected core, variants, unmatched, ambiguous or locus")
    name = "triage-" + dataset + ".csv"
    path = (LOCUS / "review" if dataset == "locus" else AUDIT) / name
    keys = {"target", "route", "book_or_place", "fingerprint"}
    filters = {k: q[k] for k in keys if k in q}
    if not filters or q.keys() - keys - {"dataset", "action", "limit", "offset"}:
        raise ValueError("Filter by target, route, book_or_place or fingerprint")
    limit, offset = q.get("limit", 20), q.get("offset", 0)
    if type(limit) != int or type(offset) != int or not 1 <= limit <= 200 or offset < 0:
        raise ValueError("Invalid page")
    found = []
    for pair, r in zip_longest(inputs(dataset), rows(path)):
        if pair is None or r is None or pair[0] != int(r["source_row"]):
            raise ValueError("Regenerate citation triage")
        _, raw = pair
        if all(r[k] == v for k, v in filters.items()):
            if offset:
                offset -= 1
                continue
            if stamp(raw) != r["fingerprint"]:
                raise ValueError("Regenerate citation triage")
            found.append(dict(r, original=raw))
            if len(found) > limit:
                break
    return dict(items=found[:limit], nextOffset=q.get("offset", 0) + limit if len(found) > limit else None,
                warning="Review candidates only. Check original wording, scope and edition.")


if __name__ == "__main__":
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument("--check", action="store_true")
    args = p.parse_args()
    for path, data in outputs():
        if not path.exists() or path.read_bytes() != data:
            if args.check:
                raise SystemExit(f"Stale triage file {path}")
            path.write_bytes(data)
