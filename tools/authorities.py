"""Source index and dated snapshots for official decisions and additional authorities."""

import csv
import hashlib
import json
import re
import sys
import threading
import time
from concurrent.futures import ProcessPoolExecutor, ThreadPoolExecutor
from pathlib import Path
from urllib.parse import unquote, urljoin

import requests
from generate import BOOKS, CONTROL, SOURCES, blocks, clean, generate, record
from lxml import html
from pdftext import digest
from scans import pages

BASE = Path(".sources/next")
STORE = BASE / "files"
INDEX = Path("audit/authorities.csv")
LUBA = "https://www.oregon.gov/luba/Pages/{}-Opinions.aspx"
BCD = "https://www.oregon.gov/bcd/codes-stand/Pages/"
OJD = "https://www.courts.oregon.gov/publications/{}/Pages/default.aspx"
TRIMET = "https://www.trimet.org/about/code.htm"
METRO = "https://www.oregonmetro.gov/"
USC = "https://uscode.house.gov/us/usc/t42/s{}/"


def cached(u):
    return STORE / (
        hashlib.sha256(u.encode()).hexdigest() + (".pdf" if ".pdf" in u.lower() else ".html")
    )


CLIENT = threading.local()


def fetch(u):
    p = cached(u)
    if p.exists():
        return p
    if not hasattr(CLIENT, "http"):
        CLIENT.http = requests.Session()
    STORE.mkdir(exist_ok=True, parents=True)
    for i in range(2):
        time.sleep(0.25 + 2 * i)
        try:
            r = CLIENT.http.get(u, timeout=(10, 45))
            if r.status_code == 429:
                raise RuntimeError("Publisher asked to pause. Retry later.")
            if r.status_code in (403, 404):
                break
            r.raise_for_status()
            if p.suffix == ".pdf" and not r.content.startswith(b"%PDF"):
                break
            tmp = p.with_suffix(".part")
            tmp.write_bytes(r.content)
            tmp.replace(p)
            return p
        except requests.RequestException:
            pass
    print("unavailable", u, flush=True)


def parallel(urls, n=4):
    with ThreadPoolExecutor(n) as pool:
        for i, _ in enumerate(pool.map(fetch, dict.fromkeys(urls))):
            if i % 50 == 0:
                print(i, flush=True)


def links(u):
    path = cached(u)
    if not path.exists():
        return
    for a in html.parse(str(path)).xpath("//a[@href]"):
        link = urljoin(u, a.get("href")).split("#")[0].replace("http://", "https://", 1)
        yield link, clean(a.text_content()), clean(a.getparent().text_content())


def luba():
    for y in range(2026, 1999, -1):
        parent = LUBA.format(y)
        for url, label, title in links(parent):
            if re.search("/luba/docs/opinions/.*[.]pdf$", url, re.I):
                yield "LandAppeals", "LUBA " + (label or url.split("/")[-1][:-4]), title[
                    :320
                ], url, parent


def other():
    for url, label, title in links(TRIMET):
        if "/code/" in url and url.endswith(".pdf"):
            yield "TriMetCode", "TriMet " + url.split("TriMet_Code_")[-1][:-4].replace(
                "_", " "
            ), label or title[:100], url, TRIMET
    for k in ["adopted-codes", "appeal-decisions", "code-interps", "alternate-methods"]:
        parent = BCD + k + ".aspx"
        for url, label, title in links(parent):
            if "/bcd/" in url.lower() and url.lower().endswith(".pdf"):
                yield (
                    "BuildingAppeals" if k == "appeal-decisions" else "BuildingStandards"
                ), "BCD " + unquote(url.rsplit("/", 1)[1][:-4]), label or title[:160], url, parent
    for k in ["metro-code", "resources/urban-growth-management-functional-plan"]:
        parent = METRO + k
        for url, label, title in links(parent):
            if url.lower().endswith(".pdf") and (
                "functional-plan" in url or "administrative-rules" in url
            ):
                yield "MetroRegional", "Metro " + url.split("/")[-1][:-4], label or title[
                    :200
                ], url, parent
    for n in list(range(3601, 3620)) + [
        3631,
        1981,
        1982,
        1983,
        12131,
        12132,
        12133,
        12134,
        12181,
        12182,
        12183,
        12184,
        12185,
        12186,
        12187,
        12188,
        12189,
    ]:
        yield "FederalHousing", f"42 USC {n}", f"42 USC {n}", USC.format(n), ""


def acquire():
    parents = (
        [LUBA.format(y) for y in range(2026, 1999, -1)]
        + [OJD.format(k) for k in ["sc", "coa", "tax"]]
        + [
            BCD + k + ".aspx"
            for k in ["adopted-codes", "appeal-decisions", "code-interps", "alternate-methods"]
        ]
        + [
            TRIMET,
            METRO + "metro-code",
            METRO + "resources/urban-growth-management-functional-plan",
        ]
    )
    parallel(parents)
    print("listed", len(list(luba())), len(list(other())), flush=True)
    parallel(
        [r[3] for r in other()]
        + [
            r[3]
            for r in luba()
            if "--all-opinions" in sys.argv or any(str(y) in r[4] for y in [2026, 2025])
        ]
    )


if __name__ == "__main__" and "--fetch" in sys.argv:
    acquire()


def judicial():
    for level in ["sc", "coa", "tax"]:
        u = OJD.format(level)
        for url, _, title in links(u):
            if "OJDRedirect" not in url:
                continue
            match = re.match(r"(\d+ Or(?: App| Tax)? \d+)\b", title)
            key = (
                match[1]
                if match
                else "OJD "
                + re.sub(r"[^a-zA-Z0-9_-]", "", url.split("identifier=")[-1].split(".")[0])
            )
            yield "CourtIndex", key, title[:400] or key, url, u


def opinion_pages(path):
    dest = BASE / "page-cache" / (digest(path) + ".json")
    if dest.exists():
        return json.loads(dest.read_text())
    try:
        parts = list(pages(path))
    except (RuntimeError, ValueError):
        return []
    if parts and all(kind == "text" for _, kind in parts):
        dest.parent.mkdir(exist_ok=True)
        tmp = dest.with_suffix(".tmp")
        tmp.write_text(json.dumps(parts, ensure_ascii=False))
        tmp.replace(dest)
    return parts


def prepare(p):
    return len(opinion_pages(p))


def imported(rows, writer):
    seen = set()
    for book, key, title, url, parent in rows:
        if (key, url) in seen:
            continue
        seen.add((key, url))
        p = cached(url)
        if parent and cached(parent).exists() and parent not in SOURCES:
            SOURCES[parent] = digest(cached(parent))
        if "GetList(" in parent:
            SOURCES[parent] = digest(BASE / "bcd.json")
        text = ""
        size = blank = 0
        kind = "link"
        issue = (
            "index only"
            if book == "CourtIndex"
            or book == "LandAppeals"
            and "--all-opinions" not in sys.argv
            and not any(str(y) in parent for y in (2025, 2026))
            else "unavailable"
        )
        if p.exists():
            SOURCES[url] = digest(p)
            if book == "FederalHousing":
                d = html.parse(str(p))
                sections = d.xpath('//div[@class="statutory-body-container"]')
                if sections:
                    title = clean(d.xpath("//title/text()")[0])
                    assert key.split()[-1] in title
                    text = "\n".join(blocks(el) for el in sections)
                    kind = "federal_text"
                    issue = ""
            elif p.suffix == ".pdf":
                try:
                    extracted = opinion_pages(p) if book == "LandAppeals" else list(pages(p))
                    if extracted:
                        parts = [CONTROL.sub(" ", t).strip() for t, k in extracted]
                        size = len(parts)
                        blank = sum(len(t) < 50 for t in parts)
                        text = "\f".join(parts)
                        if book == "TriMetCode" and "(Repealed by Ordinance" in text:
                            kind = "history"
                            issue = "repeal notice"
                        elif len(text.strip()) < 100:
                            text = ""
                            issue = "unreadable"
                        else:
                            kind = {
                                "LandAppeals": "opinion",
                                "BuildingAppeals": "agency_document",
                                "BuildingStandards": "standards_document",
                                "MetroRegional": "regional_document",
                            }.get(book, "district_document")
                            issue = (
                                "ocr, review images"
                                if any(k == "ocr" for t, k in extracted)
                                else "review page images" if blank else ""
                            )
                except (RuntimeError, ValueError):
                    issue = "pdf error"
        if not text:
            kind = "link"
        writer.writerow(
            [book, key, title, kind, size, blank, issue, url, parent, SOURCES.get(url, "")]
        )
        yield record(key, title or key, url, text or title or key, kind)


def main():
    from collections import defaultdict

    from agency import agency

    groups = defaultdict(list)
    for row in [*luba(), *judicial(), *other(), *agency()]:
        if row[1] == "BCD 4623":
            continue
        groups[row[0]].append(row)
    paths = {cached(r[3]) for r in groups["LandAppeals"] if cached(r[3]).exists()}
    with ProcessPoolExecutor(4) as pool:
        sum(pool.map(prepare, sorted(paths), chunksize=8))
    with INDEX.open("w") as out:
        w = csv.writer(out, lineterminator="\n")
        w.writerow(
            "book citation heading kind pages short_pages issue url directory sha256".split()
        )
        for name, items in sorted(groups.items()):
            BOOKS[name] = lambda batch=items: imported(batch, w)
            generate(name)


if __name__ == "__main__" and "--fetch" not in sys.argv:
    main()
