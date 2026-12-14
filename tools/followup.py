"""Produce current review queues and check page coverage without the private OCR cache."""
import argparse
import json
from collections import Counter
import re
from itertools import zip_longest

import audit
import page_review
from index_law import edges
from triage import AUDIT, ROOT, MOUNT_ANGEL, csv_bytes, rows


def check_ocr():
    reviews = rows(AUDIT / "page-review.csv")
    for r, source in zip_longest(reviews, page_review.sources()):
        if r is None or source is None:
            raise ValueError("OCR report length differs from the source inventory")
        doc, i, digest, scope, excluded, _ = source
        triples, common = int(r["triples"]), int(r["common"])
        confidence = int(r["confidence"])
        percent = common * 100 // max(1, triples)
        if (r["document"] != doc["document"] or int(r["page"]) != i or
                doc["sha256"] != r["pdf_sha256"] or r["city"] != doc["city"] or
                digest != r["reference_sha256"] or scope != r["scope"] or
                not re.fullmatch(r"[0-9a-f]{64}", r["ocr_sha256"]) or
                not 0 <= confidence <= 100 or not 0 <= common <= triples or
                percent != int(r["percent"]) or (excluded and common) or
                page_review.review_flag(triples, confidence, percent, excluded) != r["review"]):
            raise ValueError(r)


def missing():
    """Re-use core citation extraction and the original book's jurisdiction."""
    books = {p.stem: list(map(json.loads, p.read_text().splitlines()))
             for p in sorted((ROOT / "Metro/Recovered").glob("*.jsonl"))}
    targets = Counter()
    for book, records in books.items():
        targets.update((audit.scope(book, r["citation"]), r["citation"]) for r in records)
    for book, r in audit.rows():
        if r["kind"] not in {"heading", "link", "missing_body", "history", "section_candidate"}:
            targets[audit.scope(book, r["citation"]), r["citation"]] += 1
    for book, records in books.items():
        for r in records:
            for scope, key, pos, caution in edges(book, r):
                count = targets[scope, key]
                if count == 1 and not caution:
                    continue
                route = "unmatched" if not count else "ambiguous" if count > 1 else "check_number"
                yield [book, r["document"], r["citation"], pos, scope, key, count, route, caution, r["source"]]


def penalty_labels():
    """Eugene's imported labels are penalty rows. Keep section text separate."""
    source = ROOT / "Metro/Recovered/CityEugene.jsonl"
    articles = {r["citation"]: r for r in map(json.loads, source.read_text().splitlines())}
    table = articles["4.990"]
    text = " ".join(table["text"].split())
    for gap in rows(AUDIT / "city-code-gaps.csv"):
        if gap["book"] != "CityEugene":
            continue
        key = gap["citation"]
        label = " ".join(gap["issue_or_heading"].split())
        if not label.startswith(key + " ") or text.count(label) != 1:
            raise ValueError(f"Check § 4.990 penalty evidence for {key}")
        yield [gap["document"], key, label, text.index(label), table["source"],
               articles.get(key, {}).get("source", "")]


def check_exceptions():
    """Bind the second review to the original IDs without changing their status."""
    from publisher_review import gaps, heading_hash

    original = {(r["book"], r["document"]): r for r in gaps()}
    eugene = {r["citation"]: r for r in rows(AUDIT / "eugene-articles.csv")}
    indexed = {r["document"]: r for r in rows(AUDIT / "city-code-index.csv")
               if r["book"] == "CityCannonBeach"}
    children = {}
    for link in rows(AUDIT / "cannon-beach-contents.csv"):
        child, parent = link["document"], link["parent"]
        entry = indexed[child]
        if (child in children or link["source"] != "https://ecode360.com/" + parent
                or entry["location"] != "https://ecode360.com/" + child
                or (entry["kind"] != "heading" and
                    not link["heading"].startswith("§ " + entry["citation"] + ":"))):
            raise ValueError(link)
        children[child] = parent
    if Counter(children.values()) != {"43509586": 28, "43509640": 20, "45285142": 8}:
        raise ValueError("Recheck Cannon Beach tables of contents")
    manifest = ROOT / "Portland/Corpus/Clackamas/manifest.json"
    files = json.loads(manifest.read_text())["sources"]
    for first, later in zip_longest(rows(AUDIT / "publisher-exceptions.csv"),
                                    rows(AUDIT / "exception-review.csv")):
        if not first or not later or any(first[k] != later[k] for k in ("book", "document", "citation")):
            raise ValueError("Reconcile publisher exception IDs")
        book, doc = later["book"], later["document"]
        gap = original[book, doc]
        status, url = later["observation"], later["source"]
        evidence = later["next_heading_or_sha256"]
        if not url.startswith("https://"):
            raise ValueError(later)
        if status in ("graphic", "cover"):
            if url != gap["source"] or files[url] != evidence:
                raise ValueError(later)
        elif status in ("empty_node", "subheading", "listing", "adjacent_heading"):
            if heading_hash(later["detail"]) != heading_hash(gap["issue_or_heading"]):
                raise ValueError(later)
            if status == "empty_node":
                if not url.startswith("https://library.municode.com/or/"):
                    raise ValueError(later)
            elif not url.endswith("/" + doc) or not evidence.startswith("0-0-0-"):
                raise ValueError(later)
            if status == "subheading" and not evidence.split(" ", 1)[1].startswith(later["citation"] + "-"):
                raise ValueError(later)
        elif book == "CityEugene":
            if (status != "article_captured" or url != eugene[doc]["source"]
                    or url != "https://eugene.municipal.codes/EC/" + doc):
                raise ValueError(later)
        elif book == "CityCannonBeach":
            if (doc not in children.values() or status not in ("chapter_index", "article_index")
                    or url != "https://ecode360.com/" + doc):
                raise ValueError(later)
        elif status in ("numbered_parent", "chapter_index", "challenge"):
            if url != "https://ecode360.com/" + doc:
                raise ValueError(later)
        elif status not in ("navigation_failed", "needs_source_check", "heading_differs"):
            raise ValueError(later)


def interventions():
    for r in rows(AUDIT / "local-todo.csv"):
        if r["scope"] == "missing":
            yield ["obtain_source", r["place"], r["name"], r["next_step"], r["lead_url"]]
    for r in rows(AUDIT / "expansion-files.csv"):
        if r["status"] == "confirm-adoption":
            yield ["adoption", r["city"], r["file"], "Check signed text or independent adoption record.", r["download"]]
    for r in rows(AUDIT / "commencement-gaps.csv"):
        yield ["date", "Oregon", r["chapter"], r["issue"], r["url"]]
    for r in rows(AUDIT / "portland-map-review.csv"):
        yield ["map", "Portland", r["field"] + "/" + r["code"], r["status"], r["source"]]
    for r in rows(AUDIT / "page-review.csv"):
        if r["review"] in ("short_or_image", "compare_image"):
            yield ["page", r["city"], r["document"] + " p." + r["page"], r["review"],
                   "audit/issuer-files.csv" if r["document"].startswith(("Lakeside/", "Pendleton/"))
                   else "audit/expansion-files.csv"]
    for r in rows(AUDIT / "expansion-unmatched.csv"):
        key = r["document"], r["offset"], r["target"]
        if r["city"] == "Mount Angel" and key in MOUNT_ANGEL:
            yield ["intent", r["city"], r["target"], MOUNT_ANGEL[key][1], r["source"]]


def outputs():
    check_ocr()
    check_exceptions()
    yield "eugene-penalties.csv", csv_bytes(
        "document citation label normalized_offset table_source section_source", penalty_labels())
    yield "intervention.csv", csv_bytes("review jurisdiction item question source", interventions())
    header = "book document citation offset scope target candidates route caution source"
    citations = list(missing())
    yield "recovered-citations.csv", csv_bytes(header, citations)
    yield "recovered-unmatched.csv", csv_bytes(header, (r for r in citations if r[7] == "unmatched"))


if __name__ == "__main__":
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument("--check", action="store_true")
    args = p.parse_args()
    for name, content in outputs():
        path = AUDIT / name
        if not path.exists() or path.read_bytes() != content:
            if args.check:
                raise SystemExit(f"Stale {path}")
            path.write_bytes(content)
