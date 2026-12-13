"""Index historical land-use publications independently of municipal section numbers."""

import csv
import re
import sys
from collections import defaultdict

from catalog import counties, municipalities
from generate import BOOKS, CONTROL, SOURCES, clean, generate, record
from pdftext import digest
from scans import pages
from scholarsbank import STORE, attachments, files, get, restricted, selected, source

NAMES = {
    "St Helens": "St. Helens",
    "Saint Helens": "St. Helens",
    "St Paul": "St. Paul",
    "Mt. Angel": "Mount Angel",
    "Mt Angel": "Mount Angel",
    "Milwaukie development code": "Milwaukie",
}
STUDY = re.compile(
    r"\b(?:draft|proposed|analysis|alternatives|proposal|study|effect|assessment|recommended|summary|evaluation|recommendations|workshop|workbook|guidebook|background|review of)\b",
    re.I,
)


def location(item):
    name = re.split(r"\s*:\s*|\s+Notice of", item["name"], flags=re.I)[0].strip()
    if " County " in name:
        name = name.split(" County ")[0] + " County"
    return NAMES.get(name, name)


def eligible(item):
    if restricted(item):
        return "rights_link"
    if STUDY.search(item["name"]):
        return "context_link"
    if not (STORE / attachments(item)[0]).exists():
        return "notice_link" if "notice of adopted" in item["name"].lower() else "missing_metadata"
    return ""


def usable(p, x):
    if not p.exists() or p.stat().st_size != x["sizeBytes"]:
        return ""
    t = CONTROL.sub(" ", p.read_text(errors="replace")).strip()
    if len(re.findall("[a-zA-Z]", t)) < 150 or re.match(r"<(!doctype html|html)", t, re.I):
        return ""
    return t


def fallback():
    for i in selected():
        if eligible(i):
            continue
        texts = list(files(i, "TEXT"))
        if any(usable(STORE / source(x, "txt")[0], x) for x in texts):
            continue
        for x in files(i, "ORIGINAL"):
            if x["name"].lower().endswith(".pdf"):
                get(source(x, "pdf"))


def publication(item, book, writer):
    title = clean(item["name"])
    key = "UO " + item["handle"]
    date = next((x["value"] for x in item["metadata"].get("dc.date.issued", [])), "")
    heading = title + (" — " + date if date else "")
    url = "https://scholarsbank.uoregon.edu/items/" + item["uuid"]
    status = eligible(item) if book else "unassigned"
    parts = []
    expected = 0
    if not status:
        expected = len(list(files(item, "ORIGINAL")))
        for x in files(item, "TEXT"):
            path, src = source(x, "txt")
            p = STORE / path
            t = usable(p, x)
            if not t:
                continue
            parts.append(t)
            SOURCES[src] = digest(p)
        status = (
            ("text" if len(parts) == expected else "check_attachments") if parts else "missing_text"
        )
        if not parts:
            for x in files(item, "ORIGINAL"):
                path, src = source(x, "pdf")
                p = STORE / path
                if not p.exists() or p.stat().st_size != x["sizeBytes"]:
                    continue
                pdf = list(pages(p))
                t = CONTROL.sub(" ", "\f".join(s for s, _ in pdf))
                if len(re.findall("[a-zA-Z]", t)) < 150:
                    continue
                parts.append(t)
                SOURCES[src] = digest(p)
                status = "pdf_or_ocr_review"
    text = "\f".join(parts)
    writer.writerow(
        [
            location(item),
            book,
            key if book else "",
            date,
            title,
            status,
            len(parts),
            expected or "",
            len(text),
            url,
        ]
    )
    if book:
        return record(key, heading, url, text or heading, "planning_archive" if parts else "link")


def main():
    books = {r["city"]: r["archive_book"] for r in municipalities()}
    books.update({r["county"]: r["archive_book"] for r in counties()})
    grouped = defaultdict(list)
    for item in selected():
        grouped[books.get(location(item), "")].append(item)
    with open("audit/planning-documents.csv", "w") as out:
        w = csv.writer(out, lineterminator="\n")
        w.writerow("place book citation issued title status texts originals characters url".split())
        for book, items in sorted(grouped.items()):
            entries = sorted(items, key=lambda i: i["handle"])
            if not book:
                for item in entries:
                    publication(item, "", w)
            else:
                BOOKS[book] = lambda b=book, batch=entries: (publication(i, b, w) for i in batch)
                generate(book)


if __name__ == "__main__":
    if "--fallback" in sys.argv:
        fallback()
    else:
        main()
