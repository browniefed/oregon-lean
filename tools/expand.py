"""Supplement the main Oregon corpus without consolidating or silently replacing editions."""

import csv
import re
import sqlite3
import sys
from collections import Counter
from pathlib import Path
from urllib.parse import unquote

from fetch import get
from generate import BOOKS, SOURCES, blocks, clean, generate, record
from index_sessions import groups
from lxml import html
from pdftext import digest
from scans import pages
from sessions import chapters, inventory

from oregon import ADMISSION, BASE, docs, listurl

RULES_URL = "https://huggingface.co/datasets/tocqueville-civic-library/tocqueville/resolve/53aa5868e37f7d201602c5ed3776ca427ab608c3/laws/sqlite/us-or.sqlite"
REPORT = Path("audit")


def october():
    path = get(("state/or.sqlite", RULES_URL))
    SOURCES[RULES_URL] = digest(path)
    if SOURCES[RULES_URL] != "608634a1d6d0bc6c0d42cb1127ec2bf5edd159d65e97f91c0f1d3d9df9b4beac":
        raise ValueError("Check October publication version")
    with sqlite3.connect("file:" + str(path) + "?mode=ro", uri=True) as db, (
        REPORT / "october-rule-gaps.csv"
    ).open("w") as f:
        w = csv.writer(f, lineterminator="\n")
        w.writerow(["printed", "heading", "source", "reason"])
        for cite, name, url, body, status in db.execute(
            "select cite,heading,source_url,text,status from nodes where code_id='us-or/oar' and level='rule' order by ord"
        ):
            kind = "secondary" if status == "in force" else "history"
            if body.lower().startswith(
                ("text available via filing", "text in orms", "placeholder")
            ):
                w.writerow([cite, name, url, body.splitlines()[0]])
                kind = "missing_body"
            yield record(cite.split(" (printed ")[0], name or cite, url, body, kind)


def admission():
    p = BASE / "admission"
    SOURCES[ADMISSION] = digest(p)
    yield record(
        "Or Admission Acts",
        "Oregon Admission Acts",
        ADMISSION,
        blocks(html.parse(str(p)).xpath('//*[@id="WebPartWPQ2"]')[0]),
    )


COURTS = {
    "2026_UTCR.pdf": "UTCR 2026",
    "ORAP_2026-FullPermanentAndTempAmendments-Eff_2026-10-16.pdf": "ORAP 2026-10-16",
    "OregonCodeJudicialConduct2026.pdf": "Or CJC 2026",
    "TAX-RegularDivisionRules_2026.pdf": "TCR 2026",
    "TAX-MagistrateDivisionRules_2026.pdf": "TCR-MD 2026",
}


def publications(book):
    keys = ["eolist"] if book == "ExecutiveOrders" else ["appeals", "courtlist", "other", "utlist"]
    with (REPORT / (book + "-sources.csv")).open("w") as f:
        w = csv.writer(f, lineterminator="\n")
        w.writerow(
            ["citation", "source", "pages", "ocr_pages", "unread_pages", "blank_pages", "issue"]
        )
        for k in keys:
            SOURCES[listurl(k)] = digest(BASE / k)
            for name, url, title in docs(k):
                base = unquote(url.split("/")[-1])
                key = COURTS.get(base)
                if base.endswith("_SLR_2026.pdf"):
                    key = "SLR 2026 " + base.split("_SLR")[0]
                if k == "eolist":
                    m = re.search(r"(\d{2})[-_ ]?(\d{2})", base)
                    key = "Or EO " + (m[1] + "-" + m[2] if m else base.removesuffix(".pdf"))
                elif (book == "CourtRules") != bool(key):
                    continue
                key = key or "OJD " + name.removesuffix(".pdf")
                path = BASE / "pdf" / name
                if not path.exists():
                    w.writerow([key, url, 0, 0, 0, 0, "missing publication"])
                    continue
                SOURCES[url] = digest(path)
                try:
                    parts = list(pages(path))
                except Exception as exc:
                    w.writerow([key, url, 0, 0, 0, 0, str(exc)])
                    continue
                body = "\f".join(x for x, _ in parts)
                how = Counter(method for _, method in parts)
                w.writerow(
                    [
                        key,
                        url,
                        len(parts),
                        how["ocr"],
                        how["scan"],
                        sum(not x.strip() for x, _ in parts),
                        "" if body.strip() else "no text",
                    ]
                )
                if body.strip():
                    yield record(key, title, url, body, "ocr" if how["ocr"] else "pdf")


def archive():
    counts = Counter()
    counts[2026, "Regular"] = 142
    for year, name, n, key, path, url in groups():
        SOURCES[url] = digest(BASE / path)
    with (REPORT / "session-issues.csv").open("w") as f, (REPORT / "session-chapters.csv").open(
        "w"
    ) as index:
        w = csv.writer(f, lineterminator="\n")
        w.writerow(["session", "chapter", "source", "issue"])
        catalog = csv.writer(index, lineterminator="\n")
        catalog.writerow(["session", "chapter", "citation", "url", "sha256", "characters"])
        for year, name, key, n, path, url in chapters():
            cite = f"Or Laws {year} c.{n}" if name == "Regular" else f"Or Laws {key} c.{n}"
            p = BASE / path if year != 2026 else BASE.parent / "laws" / f"2026-{n}.pdf"
            if not p.is_file():
                w.writerow([key, n, url, "missing chapter"])
                catalog.writerow([key, n, cite, url, "", 0])
                continue
            if year != 2026:
                SOURCES[url] = digest(p)
            if path.endswith(".pdf"):
                body = "\f".join(t for t, _ in pages(p))
            else:
                body = blocks(html.parse(str(p)).xpath("//body")[0])
            heading = f"Oregon Laws {year} {name} chapter {n}"
            catalog.writerow([key, n, cite, url, digest(p), len(body)])
            if not re.search(
                r"\b(?:CHAPTER|CHAP\.|CH\.)\s*0*" + str(n) + r"\b", clean(body)[:1000], re.I
            ):
                w.writerow([key, n, url, "check chapter heading " + clean(body)[:80]])
                if len(body.strip()) < 100:
                    continue
            if year == 2026:
                continue
            counts[year, name] += 1
            yield record(cite, heading, url, body, "archive")
    with (REPORT / "sessions.csv").open("w") as f:
        w = csv.writer(f, lineterminator="\n")
        w.writerow(["year", "session", "listed_chapters", "indexed_chapters", "chapter_text_gap"])
        for y, s, n in inventory():
            w.writerow([y, s, n, counts[y, s], n - counts[y, s]])


if __name__ == "__main__":
    books = {"OctoberRules": october, "AdmissionActs": admission, "SessionArchive": archive}
    for book in ["ExecutiveOrders", "CourtRules", "CourtArchive"]:
        books[book] = lambda b=book: publications(b)
    BOOKS.update(books)
    for book in sys.argv[1:] or books:
        generate(book)
