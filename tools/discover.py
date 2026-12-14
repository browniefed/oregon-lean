"""Follow links labeled as codes, charters or ordinances on public city sites."""

import json
import re
from urllib.parse import unquote, urldefrag, urljoin, urlsplit

from city_browser import quarantine
from city_sources import ROOT, cached, clean, fetch_web, roster
from lxml import html

METRO_SITES = {"portland", "gresham"}
PUBLISHERS = (
    "ecode360.com",
    "codepublishing.com",
    "municipal.codes",
    "library.municode.com",
    "amlegal.com",
    "qcode.us",
)
DOCUMENTS = (
    "civicplus.com",
    "squarespace.com",
    "squarespace-cdn.com",
    "revize.com",
    "filesusr.com",
    "mccmeetings.blob.core.usgovcloudapi.net",
    "civicweb.net",
    "documentcloud.org",
    "amazonaws.com",
    "storage.googleapis.com",
    "civiclive.com",
    "municipalcms.com",
)
LEGAL = re.compile(
    r"\b(?:ordinances?|ord\.?\s*#?\d|charter|comprehensive plan|development regulations|codes?|zoning|resolutions?)\b",
    re.I,
)
SKIP = re.compile(
    r"\b(?:meetings?|boards?|committee|agenda|minutes|enforcement|violations?|complaints?|bids?|employment|applications?|forms?|news|events?|map|packets?|courts?|report a|federal|state of oregon|zoning permit|building permits?|police department|subscription|requests?)\b",
    re.I,
)


def info(u):
    p = cached(u).with_suffix(".json")
    return json.loads(p.read_text()) if p.exists() else {}


def textname(url):
    return unquote(urlsplit(url).path.split("/")[-1]).replace("_", " ").replace("-", " ")


def host(url):
    return (urlsplit(url).hostname or "").removeprefix("www.")


def links(url):
    src = info(url)
    if src.get("status") != "html":
        return
    page = html.parse(str(cached(url)))
    origin = src["final"]
    for a in page.xpath("//a[@href]"):
        label = clean(a.text_content() or a.get("title", ""))
        u = urldefrag(urljoin(origin, a.get("href").strip()))[0].replace("http://", "https://", 1)
        if not u.startswith("https://") or u == origin or len(u) > 800:
            continue
        public = host(u)
        if (
            not public
            or "." not in public
            or "@" in u.split("/")[2]
            or re.fullmatch("[0-9.]+", public)
        ):
            continue
        if re.search(r"\.(jpg|png|gif|mp4|zip|pptx?|xlsx?|mp3|docx?|svg)$", u, re.I):
            continue
        if not (
            public == host(origin)
            or public.endswith("." + host(origin))
            or any(public == h or public.endswith("." + h) for h in (*PUBLISHERS, *DOCUMENTS))
        ):
            continue
        title = (label + " " + textname(u)).strip()
        if SKIP.search(label) or not title:
            continue
        if LEGAL.search(title) or re.search(
            r"^(?:title|chapter|article|ord\.?|ch\.?)\s*(?:[0-9IVX]+)\b", label, re.I
        ):
            yield u, label[:250]
        elif re.search(r"\.pdf(?:\?|$)|/DocumentCenter/View/", u, re.I) and LEGAL.search(
            unquote(origin)
        ):
            yield u, label[:250]


def roots(r):
    urls = {r["website"]: "homepage", r["directory_code"]: "directory"}
    if r["city"] == "North Bend":
        urls.pop(r["directory_code"], None)
    for u, label in extra().get(r["city"], []):
        if quarantine(r["city"], u):
            continue
        urls[u] = label
    return {u: ("", label) for u, label in urls.items() if u}


def extra():
    try:
        return json.loads(open("tools/city-links.json").read())
    except FileNotFoundError:
        return {}


def discover(depth=2):
    pool = {r["city"]: roots(r) for r in roster() if r["slug"] not in METRO_SITES}
    fetch_web([u for sources in pool.values() for u in sources])
    for level in range(depth):
        added = []
        for name, urls in pool.items():
            for u in list(urls):
                if host(u).endswith(PUBLISHERS):
                    continue
                for child, title in links(u):
                    if child in urls or quarantine(name, child):
                        continue
                    urls[child] = (u, title)
                    added.append(child)
        (ROOT / "discovered.json").write_text(json.dumps(pool, indent=1))
        print("Round", level + 1, len(added), flush=True)
        fetch_web(
            u
            for urls in pool.values()
            for u, (parent, label) in urls.items()
            if priority(u, parent, label)
        )
    return pool


def priority(url, parent, title):
    # The oldest individual ordinances and fiscal resolutions are indexed by URL.
    if re.search(
        r"zoning|land use|development code|comprehensive plan|housing|annexation|charter",
        title + " " + textname(url),
        re.I,
    ):
        return True
    if re.search(r"/council/ordinances$", parent):
        return title.isdecimal() and int(title) >= 5900
    if re.search(r"resolut|/res/|\bRES\d", parent.split("/")[-1] + " " + title + " " + url, re.I):
        return bool(re.search(r"202[3456]|\bRES7[45]\d\d", url + " " + title, re.I))
    return True


if __name__ == "__main__":
    discover()
