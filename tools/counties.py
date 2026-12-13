"""Import county codes using the Census identifier and county-published documents."""

import csv
import json
import re
import shutil
import subprocess
import sys
from pathlib import Path
from urllib.parse import unquote, urljoin, urlsplit

from city_sources import cached, fetch_web
from codes import config
from discover import info
from fetch import CACHE, batch
from generate import BOOKS, CONTROL, SOURCES, clean, generate, record
from lxml import html
from pdftext import digest
from scans import pages

import metro

GAZ = "https://www2.census.gov/geo/docs/maps-data/data/gazetteer/2025_Gazetteer/2025_gaz_counties_41.txt"
ROOT = CACHE / "next"
LEADS = json.loads(Path("tools/county-links.json").read_text())


def ids():
    return {
        r["NAME"]: r["ANSICODE"].lstrip("0")
        for r in csv.DictReader((ROOT / "gaz").open(), delimiter="|")
    }


def discover():
    for place, links in LEADS.items():
        known = set()
        for url in links:
            if info(url).get("status") == "html" and place != "Clackamas County":
                for a in html.parse(str(cached(url))).xpath("//a[@href]"):
                    u = (
                        urljoin(info(url)["final"], a.get("href"))
                        .split("#")[0]
                        .replace("http://", "https://", 1)
                    )
                    if not u.startswith("https://") or u in known:
                        continue
                    label = clean(a.text_content())
                    domain = urlsplit(u).hostname or ""
                    if not (
                        domain.removeprefix("www.")
                        == (urlsplit(info(url)["final"]).hostname or "").removeprefix("www.")
                        or domain.endswith((".amazonaws.com", ".wixstatic.com", "filesusr.com"))
                    ):
                        continue
                    if not re.search(r"\.pdf|/download|/documentcenter/view|/media/\d+", u, re.I):
                        continue
                    topic = label + " " + unquote(u.rsplit("/", 1)[1]).replace("_", " ")
                    if not (
                        place == "Wallowa County" and label.startswith("Article ")
                    ) and re.search(
                        "applica|packet|staff report|map|meeting|fee|guide|forms?|template|agenda|minutes|summary|draft|faq|proposal|notice|flyer|request",
                        topic,
                        re.I,
                    ):
                        continue
                    if not (
                        re.search(
                            r"\b(?:ord(?:inance)?s?|chapters?|titles?|charter|code|articles?|zoning|regulations?|subdivision|UCDC|provisions|comprehensive plan)\b",
                            topic,
                            re.I,
                        )
                        or place == "Baker County"
                        and "/zoning/" in u.lower()
                        or "code-of-ordinances" in url
                    ):
                        continue
                    known.add(u)
                    yield place, u, label[:200], url
        for u in links:
            if u not in known:
                yield place, u, unquote(u.split("/")[-1])[:200], ""


def acquire():
    batch([("next/gaz", GAZ)])
    numbers = set(ids().values())
    files = [
        r["rfilename"] for r in json.load(open(CACHE / "metro/endomorphosis.json"))["siblings"]
    ]
    batch(
        [
            ("metro/" + p, metro.DATA + p.split("/", 1)[1])
            for p in files
            if p.startswith("american_law/")
            and p.split("/")[-1].split("_")[0].split(".")[0] in numbers
            and p.endswith(("_html.parquet", ".json"))
        ]
    )
    fetch_web(u for links in LEADS.values() for u in links)
    fetch_web(u for _, u, _, _ in discover())


def partition(place, book, gnis, writer):
    cfg = config({"gnis": gnis})
    if not cfg:
        return
    if place in ("Marion County", "Polk County", "Clackamas County"):
        reason = {
            "Marion County": "Archive points to Banff, Alberta",
            "Polk County": "General compliance page",
            "Clackamas County": "Dedicated official reader",
        }[place]
        writer.writerow(
            [
                place,
                gnis,
                book,
                "",
                reason,
                "",
                metro.DATA + cfg[1] + "/" + gnis + "_html.parquet",
                "",
            ]
        )
        return
    for row in metro.city(book, cfg, place):
        m = re.search(r"(?m)^Source: (https?://\S+)", row["text"])
        if m:
            url = m[1].replace("http://", "https://")
            if re.search(
                r"application|fee schedule|dwelling info|code enforcement|subdivision information|redline|staff report|proposed|meeting agenda",
                row["heading"],
                re.I,
            ):
                writer.writerow(
                    [
                        place,
                        gnis,
                        book,
                        "",
                        "Supporting document excluded",
                        row["heading"][:120],
                        url,
                        "",
                    ]
                )
                continue
            if urlsplit(url).query and "signature" in url.lower():
                continue
            row["source"] = url
            if row["heading"].lower() == "download":
                row["heading"] = clean(row["text"].split("\n", 2)[-1])[:110]
        writer.writerow(
            [
                place,
                gnis,
                book,
                row["citation"],
                row["kind"],
                row["heading"][:140],
                row["source"],
                "",
            ]
        )
        yield row


def pdfs(place, book, gnis, links, writer):
    seen = set()
    for u, label, parent in links:
        kind = info(u).get("status", "unavailable")
        key = ""
        if place == "Sherman County" and kind == "unsupported" and cached(u).exists():
            path = cached(u)
            sha = digest(path)
            if sha in seen:
                kind = "duplicate"
            elif path.read_bytes().startswith(bytes.fromhex("d0cf11e0a1b11ae1")):
                if shutil.which("textutil"):
                    cmd = ["textutil", "-format", "doc", "-convert", "txt", "-stdout", str(path)]
                else:
                    cmd = ["antiword", str(path)]
                text = CONTROL.sub(" ", subprocess.check_output(cmd).decode())
                if "SHERMAN COUNTY" in text[:500] and "LAND DEVELOPMENT ORDINANCE" in text[:500]:
                    kind = "county_doc"
                    SOURCES[u] = sha
                    key = "County document " + sha[:16]
                    seen.add(sha)
                    yield record(key, label, u, text, kind)
        if kind == "pdf":
            p = cached(u)
            sha = digest(p)
            title = (label + " " + unquote(urlsplit(u).path.split("/")[-1])).replace("_", " ")
            if sha in seen:
                kind = "duplicate"
            elif not (place == "Wallowa County" and label.startswith("Article ")) and re.search(
                r"packet|staff report|application|draft|proposed|minutes|meeting|proposal|FAQ|user.s guide|second reading|adoptionof|comprehensive plan|county final|2025update|fee schedule|maps?\b",
                title,
                re.I,
            ):
                kind = "supporting material"
            elif place == "Gilliam County" and sha.startswith("2a73a6b0408d3168"):
                kind = "already in LocalGilliamCounty"
            else:
                try:
                    parts = list(pages(p))
                    text = CONTROL.sub(" ", "\f".join(t for t, _ in parts))
                    if len(text.strip()) < 200:
                        kind = "unreadable"
                    elif not re.search(
                        "ordinance|code|regulation|chapter|zoning|charter|section",
                        text[:7000],
                        re.I,
                    ):
                        kind = "review content"
                    else:
                        kind = "county_ocr" if any(k == "ocr" for t, k in parts) else "county_pdf"
                        SOURCES[u] = sha
                        key = "County document " + sha[:16]
                        seen.add(sha)
                        yield record(key, label or clean(text)[:95], u, text, kind)
                except (ValueError, RuntimeError, OSError):
                    kind = "extraction error"
        writer.writerow([place, gnis, book, key, kind, label[:145], u, parent])


def main():
    byname = ids()
    assert set(byname) == set(LEADS)
    groups = {k: [] for k in LEADS}
    for n, u, label, parent in discover():
        groups[n].append((u, label, parent))
    with open("audit/county-sources.csv", "w") as f, open("audit/county-gaps.csv", "w") as g, open(
        "audit/county-index.csv", "w"
    ) as h:
        w = csv.writer(f, lineterminator="\n")
        w.writerow("county gnis book citation status heading url directory".split())
        metro.gaps = csv.writer(g, lineterminator="\n")
        metro.gaps.writerow("book document citation issue_or_heading source".split())
        metro.inventory = csv.writer(h, lineterminator="\n")
        metro.inventory.writerow(
            "book gnis dataset_updated_utc document citation kind location".split()
        )
        for place, gnis in sorted(byname.items()):
            book = "CountyCode" + place.removesuffix(" County").replace(" ", "")
            SOURCES.clear()
            rows = [*partition(place, book, gnis, w), *pdfs(place, book, gnis, groups[place], w)]
            if not rows:
                continue
            hashes = SOURCES.copy()

            def read():
                SOURCES.update(hashes)
                return rows

            BOOKS[book] = read
            generate(book)


if __name__ == "__main__":
    if "--fetch" in sys.argv:
        acquire()
    else:
        main()
