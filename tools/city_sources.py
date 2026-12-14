"""Collect Oregon's incorporated-place roster and discover public municipal publications."""

import csv
import hashlib
import json
import re
import threading
import time
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path
from urllib.parse import urldefrag, urlsplit
from zipfile import ZipFile

import requests
from fetch import CACHE
from city_browser import quarantine
from lxml import etree, html

from metro import DATA, PIN

ROOT = CACHE / "cities"
GAZ = (
    "https://www2.census.gov/geo/docs/maps-data/data/gazetteer/2025_Gazetteer/2025_gaz_place_41.txt"
)
STATE = "https://sos.oregon.gov/blue-book/government/_api/web/GetList('/blue-book/government/Lists/Cities')/items?$top=500"
PSU = "https://docs.google.com/spreadsheets/d/1KRuLdBGxhg3YVKBtut5cQlXAafpfYg8WRx5GHtG5b4g/export?format=xlsx"
CATALOG = "https://huggingface.co/api/datasets/endomorphosis/american_municipal_law/revision/" + PIN
INDEX = Path("audit/cities.csv")


def clean(s):
    return " ".join(s.split())


def norm(s):
    return clean(s).replace("Mt. ", "Mount ")


def directory():
    with ZipFile(ROOT / "psu.xlsx") as z:
        sheet = etree.fromstring(z.read("xl/worksheets/sheet2.xml"))
        strings = [
            "".join(r.itertext())
            for r in etree.fromstring(z.read("xl/sharedStrings.xml")).iter("{*}si")
        ]
        links = {
            r.get("Id"): r.get("Target")
            for r in etree.fromstring(z.read("xl/worksheets/_rels/sheet2.xml.rels"))
        }
        urls = {
            a.get("ref"): links[
                a.get("{http://schemas.openxmlformats.org/officeDocument/2006/relationships}id")
            ]
            for a in sheet.iter("{*}hyperlink")
        }
        for row in sheet.iter("{*}row"):
            vals = {
                c.get("r")[0]: urls.get(c.get("r"), strings[int(c.findtext("{*}v"))])
                for c in row.iter("{*}c")
                if c.findtext("{*}v") and c.get("t") == "s"
            }
            if "A" in vals and vals["A"] != "City":
                yield norm(vals["A"]), (vals.get("C", ""), vals.get("D", ""))


def https(url):
    if not url or not "." in url or "@" in url:
        return ""
    if url.startswith("http:"):
        url = "https:" + url[5:]
    if not url.startswith("https://"):
        url = "https://" + url
    return urldefrag(url)[0].strip()


def roster():
    lookup = dict(directory())
    state = {
        norm(r["Title"]): r["City"]["Url"]
        for r in json.load((ROOT / "state").open())["d"]["results"]
    }
    gaz = {
        norm(re.sub(" (city|town)$", "", r["NAME"])): r["ANSICODE"].lstrip("0")
        for r in csv.DictReader((CACHE / "metro/gaz").open(), delimiter="|")
        if r["LSAD"] in ("25", "43")
    }
    assert len(gaz) == 241 and set(gaz) == set(lookup) == set(state)
    for name, gnis in sorted(gaz.items()):
        landing, code = lookup[name]
        profile = state[name]
        site = ""
        p = ROOT / "bluepages" / profile.rsplit("/", 1)[-1]
        if p.exists():
            d = html.parse(str(p))
            hrefs = d.xpath(
                '//h2[normalize-space(.)="Contact"]/following-sibling::p[1]/a[starts-with(@href,"http")]/@href'
            )
            if hrefs:
                site = hrefs[0]
        if "oregoncities.us" in landing:
            landing = ""
        if name == "North Bend" or name == "Yoncalla" and "yamhill" in code:
            code = ""
        website = https(site or landing)
        directory_code = https(code)
        if quarantine(name, website):
            website = ""
        if quarantine(name, directory_code):
            directory_code = ""
        if name == "The Dalles":
            directory_code = "https://ecode360.com/TH5023"
        if name == "Sisters":
            directory_code = "https://ecode360.com/SI4643"
        if name == "Huntington":
            website = "https://www.cityofhuntingtonor.gov/"
        yield dict(
            city=name,
            gnis=gnis,
            slug=re.sub("[^a-z0-9]+", "-", name.lower()).strip("-"),
            book=re.sub("[^A-Za-z0-9]", "", name),
            profile=profile,
            website=website,
            directory_code=directory_code,
        )


def cached(url):
    return ROOT / "pages" / hashlib.sha256(url.encode()).hexdigest()


lock = threading.Lock()
hosts = {}


def download(url):
    path = cached(url)
    meta = path.with_suffix(".json")
    if meta.exists():
        return json.loads(meta.read_text())
    host = urlsplit(url).hostname
    with lock:
        gate = hosts.setdefault(host, threading.Lock())
    with gate:
        time.sleep(0.3)
        result = dict(url=url, status="unavailable", final=url)
        try:
            with requests.get(url, timeout=(7, 30), stream=True) as resp:
                result.update(final=resp.url, code=resp.status_code)
                resp.raise_for_status()
                with path.open("wb") as f:
                    for chunk in resp.iter_content(65536):
                        f.write(chunk)
                        if f.tell() > 125_000_000:
                            raise ValueError("file too large")
                with path.open("rb") as f:
                    prefix = f.read(512)
                if b"%PDF-" in prefix:
                    result["status"] = "pdf"
                elif b"<" in prefix and path.stat().st_size < 16_000_000:
                    d = html.parse(str(path))
                    title = clean(" ".join(d.xpath("//title/text()")))[:220]
                    result.update(title=title, status="html")
                    if re.search(
                        "just a moment|404|not found|suspended|access denied|request rejected|captcha|domain for sale",
                        title,
                        re.I,
                    ):
                        result["status"] = "unavailable"
                else:
                    result["status"] = "unsupported"
        except (OSError, ValueError, requests.RequestException, etree.Error) as exc:
            result["error"] = str(exc)[:170]
        meta.write_text(json.dumps(result))
        return result


def fetch_web(urls):
    (ROOT / "pages").mkdir(parents=True, exist_ok=True)
    jobs = sorted(
        {u for u in urls if u.startswith("https://")},
        key=lambda u: hashlib.sha256(u.encode()).hexdigest(),
    )
    print(len(jobs), "publications or pages", flush=True)
    with ThreadPoolExecutor(9) as pool:
        for i, r in enumerate(pool.map(download, jobs)):
            if i % 100 == 0:
                print(i, r["status"], flush=True)


def start():
    rows = list(roster())
    print(
        len(rows),
        sum(bool(r["website"]) for r in rows),
        sum(bool(r["directory_code"]) for r in rows),
        flush=True,
    )
    fetch_web(r[k] for r in rows for k in ("website", "directory_code"))


def bootstrap():
    from fetch import batch

    ROOT.mkdir(parents=True, exist_ok=True)
    p = ROOT / "state"
    if not p.exists():
        r = requests.get(STATE, headers={"Accept": "application/json;odata=verbose"}, timeout=60)
        r.raise_for_status()
        assert len(r.json()["d"]["results"]) == 241
        p.write_bytes(r.content)
    batch([("cities/psu.xlsx", PSU), ("metro/gaz", GAZ), ("metro/endomorphosis.json", CATALOG)])
    batch([("cities/bluepages/" + r["profile"].split("/")[-1], r["profile"]) for r in roster()])
    ids = {r["gnis"] for r in roster()}
    files = []
    for entry in json.loads((CACHE / "metro/endomorphosis.json").read_text())["siblings"]:
        path = entry["rfilename"]
        match = re.fullmatch(
            r"american_law/((?:data(?:_[23])?/)?(?:metadata/)?(\d+)(?:_html.parquet|\.json))", path
        )
        if match and match[2] in ids:
            files.append(("metro/" + path, DATA + match[1]))
    batch(files)


if __name__ == "__main__":
    bootstrap()
    start()
