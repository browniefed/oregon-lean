"""Irrigon's published code titles and register links, kept separate from later ordinances."""

import csv
import json
import re
import sys
from pathlib import Path

import pymupdf
from city_sources import cached, fetch_web
from discover import info
from generate import BOOKS, CONTROL, SOURCES, generate, record
from pdftext import digest
from scans import pages

LINKS = json.loads(Path("tools/irrigon-links.json").read_text())
DIRECTORY = "https://ci.irrigon.or.us/city-code/"
BOOK = "CityIrrigon"


def titles(writer):
    SOURCES[DIRECTORY] = digest(cached(DIRECTORY))
    seen = set()
    checks = []
    for url, (parent, label) in LINKS.items():
        if parent != DIRECTORY:
            continue
        number = re.match(r"TITLE (\d+)\b", label)[1]
        if number in seen:
            raise ValueError("Duplicate Irrigon title")
        seen.add(number)
        key = "Title " + number
        if info(url).get("status") == "pdf":
            path = cached(url)
            SOURCES[url] = digest(path)
            pymupdf.TOOLS.mupdf_warnings(reset=True)
            parts = list(pages(path))
            warnings = pymupdf.TOOLS.mupdf_warnings(reset=True)
            checks.append(
                [
                    key,
                    len(parts),
                    sum(k == "scan" for t, k in parts),
                    "pdf_warnings" if warnings else "verify_edition",
                    SOURCES[url],
                    url,
                ]
            )
            text = CONTROL.sub(" ", "\f".join(s for s, _ in parts))
            if not re.search(rf"\bTITLE\s+{number}\b", text[:1800], re.I):
                raise ValueError("Check the printed title in " + url)
            row = record(key, label, url, text, "pdf")
        else:
            checks.append([key, "", "", "unavailable_" + str(info(url).get("code", "")), "", url])
            row = record(key, label, url, label, "link")
        writer.writerow([BOOK, "2410115", "", number, key, row["kind"], url])
        yield row
    with Path("audit/irrigon-titles.csv").open("w") as f:
        w = csv.writer(f, lineterminator="\n")
        w.writerow(["citation", "pages", "image_or_blank", "review", "sha256", "url"])
        w.writerows(checks)
    if seen != {str(i) for i in range(1, 11)}:
        raise ValueError("Check the Irrigon directory")


def generate_titles(writer):
    BOOKS[BOOK] = lambda: titles(writer)
    generate(BOOK)


def update_index():
    path = Path("audit/city-code-index.csv")
    with path.open() as f:
        rows = [row for row in csv.reader(f) if row[0] != BOOK]
    with path.open("w") as f:
        writer = csv.writer(f, lineterminator="\n")
        writer.writerows(rows)
        generate_titles(writer)


if __name__ == "__main__":
    if "--fetch" in sys.argv:
        fetch_web([*LINKS, *{p for p, label in LINKS.values()}])
    else:
        update_index()
