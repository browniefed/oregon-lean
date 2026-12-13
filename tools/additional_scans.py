"""OCR copies of PDFs for which the first extraction found no body."""

import csv
import json
import os

from authorities import cached as authority
from city_sources import ROOT, cached
from discover import info
from pdftext import digest
from plan_scans import scan

dest = ROOT / "newscans"
dest.mkdir(exist_ok=True)


def sources():
    for r in csv.DictReader(open("audit/county-sources.csv")):
        if r["status"] == "unreadable":
            yield cached(r["url"])
    for urls in json.load(open("tools/city-supplements.json")).values():
        for url in urls:
            if info(url).get("status") == "pdf":
                yield cached(url)
    for r in csv.DictReader(open("audit/authorities.csv")):
        if r["issue"] == "unreadable":
            yield authority(r["url"])


for p in sources():
    path = dest / (digest(p) + ".pdf")
    if not path.exists():
        os.link(p, path)
scan(sorted(dest.glob("*.pdf"), key=lambda p: p.stat().st_size))
