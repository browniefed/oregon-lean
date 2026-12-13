"""City and county transportation plans published in ODOT's TPOD library."""

import csv
import json
import re
import sys
from collections import Counter, defaultdict
from concurrent.futures import ThreadPoolExecutor
from urllib.parse import quote

import requests
from catalog import counties, municipalities
from city_sources import ROOT
from fetch import get
from generate import BOOKS, CONTROL, SOURCES, generate, record
from pdftext import digest
from scans import pages

LIBRARY = "https://www.oregon.gov/odot/Planning/_api/web/GetList('/odot/Planning/TPOD')/items?$top=4000&$select=FileRef,FileLeafRef,Title"


def inventory():
    p = ROOT / "odot2"
    if not p.exists():
        r = requests.get(LIBRARY, headers={"Accept": "application/json;odata=verbose"}, timeout=80)
        r.raise_for_status()
        assert "__next" not in r.json()["d"]
        p.write_bytes(r.content)
    for i in sorted(json.loads(p.read_text())["d"]["results"], key=lambda a: a["FileRef"]):
        if not re.search("/tsp/(city|county)/.*[.]pdf$", i["FileRef"], re.I):
            continue
        name = i["FileLeafRef"]
        assert "/" not in name
        yield name, "https://www.oregon.gov" + quote(i["FileRef"])


def acquire():
    jobs = sorted(inventory(), key=lambda t: ("_te_" not in t[0].lower(), t[0]))
    with ThreadPoolExecutor(3) as pool:
        for i, _ in enumerate(pool.map(get, [("cities/transport/" + n, u) for n, u in jobs])):
            if i % 20 == 0:
                print(i, len(jobs), flush=True)


def match(name, places):
    normalized = name.lower().replace("-", "_").replace("_mt_", "_mount_")
    for k, v in [
        ("green_horn", "greenhorn"),
        ("lagrande", "la_grande"),
        ("lapine", "la_pine"),
        ("pendelton", "pendleton"),
        ("prinneville", "prineville"),
        ("gillam", "gilliam"),
    ]:
        normalized = normalized.replace("_" + k + "_", "_" + v + "_")
    for key in sorted(places, key=len, reverse=True):
        if normalized.startswith(key):
            return places[key]
    return ""


def entries(book, jobs, w):
    for name, url in jobs:
        path = ROOT / "transport" / name
        key = sha = ""
        status = "unassigned" if not book else "unavailable"
        counts = Counter()
        if book and path.exists():
            sha = digest(path)
            try:
                parts = list(pages(path))
                counts.update(k for _, k in parts)
                text = CONTROL.sub(" ", "\f".join(t for t, _ in parts))
                if len(re.findall(r"[A-Za-z]", text)) < 120:
                    status = "insufficient text"
                else:
                    status = "check_pages" if counts["scan"] else "text"
                    SOURCES[url] = sha
                    key = "ODOT " + name[:-4]
                    yield record(
                        key,
                        name[:-4].replace("_", " "),
                        url,
                        text,
                        "transport_ocr" if counts["ocr"] else "transport_plan",
                    )
            except (RuntimeError, ValueError, OSError) as exc:
                status = type(exc).__name__
        w.writerow(
            [book, key, name, status, counts["text"], counts["ocr"], counts["scan"], url, sha]
        )


def main():
    places = {
        field + "_of_" + r["slug"].replace("-", "_") + "_": r["transport_book"]
        for field, group in [("city", municipalities()), ("county", counties())]
        for r in group
    }
    grouped = defaultdict(list)
    for n, u in inventory():
        grouped[match(n, places)].append((n, u))
    with open("audit/transportation.csv", "w") as out:
        w = csv.writer(out, lineterminator="\n")
        w.writerow(
            "book citation filename status text_pages ocr_pages image_or_blank_pages url sha256".split()
        )
        for book, jobs in sorted(grouped.items()):
            SOURCES.clear()
            rows = list(entries(book, jobs, w))
            if rows:
                digests = SOURCES.copy()

                def read():
                    SOURCES.update(digests)
                    return rows

                BOOKS[book] = read
                generate(book)


if __name__ == "__main__":
    if "--fetch" in sys.argv:
        acquire()
    else:
        main()
