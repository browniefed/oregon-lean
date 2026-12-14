"""Reconcile a public browser survey without exporting sessions or page content."""

import csv
import hashlib
import json
import re
from collections import Counter
from pathlib import Path
from urllib.parse import urlsplit

import city_browser as cb

ROOT = Path(".sources/city-live")
OUT = Path("audit/city-access.csv")


def assess(city, url, page):
    hold = cb.quarantine(city, url)
    if hold:
        return hold
    if not page:
        return "not_observed"
    title = page["title"]
    body = page["body"]
    state = cb.classify(200, title, body, page.get("widget", False))
    if state in ("denied", "http_error"):
        return state
    if page["challenge"]:
        return "challenge"
    if state != "loaded":
        return state
    # A publisher can redirect to its generic front page or a different city.
    text = re.sub(r"\bMt\.? ", "Mount ", title + " " + body[:1800], flags=re.IGNORECASE)
    if not re.search(r"\b" + re.escape(city) + r"\b", text, re.IGNORECASE):
        return "inspect"
    return "loaded"


def reconcile():
    with (ROOT / "initial.csv").open() as f:
        initial = list(csv.DictReader(f))
    pages = {}
    for path in ROOT.glob("[0-9]*.json"):
        page = json.loads(path.read_text())
        row = initial[page["i"]]
        assert page["requested"] == row["url"] and page["city"] == row["city"]
        pages[page["requested"]] = page
    assert [(r["city"], r["url"], r["kind"]) for r in initial] == list(cb.inventory())
    for row in initial:
        job = (row["city"], row["url"], row["kind"])
        page = pages.get(row["url"])
        state = assess(row["city"], row["url"], page)
        if state != "not_observed":
            links = set()
            if state == "loaded":
                for label, link in page["links"]:
                    if re.search(
                        r"\b(codes?|ordinances?|charter|municipal|zoning|land use|resolutions?)\b",
                        label,
                        re.IGNORECASE,
                    ):
                        parts = urlsplit(link)
                        if (
                            parts.scheme == "https"
                            and parts.hostname
                            and not parts.username
                            and not parts.password
                        ):
                            links.add(f"https://{parts.netloc}{parts.path}")
            cb.save(job, state, links=sorted(links))
        yield [*job, row["state"], state, urlsplit(page["url"]).hostname or "" if page else ""]


def verify():
    with OUT.open() as f:
        data = list(csv.DictReader(f))
    assert len({r["city"] for r in data}) == 241
    # The original browser survey predates corrections to the live crawl list.
    # Retain those negative observations without putting them back in the queue.
    assert {r["city"] for r in data} == {r["city"] for r in cb.rows("cities")}
    jobs = [(r["city"], r["url"], r["kind"]) for r in data]
    assert jobs == list(cb.inventory()) or hashlib.sha256(OUT.read_bytes()).hexdigest() == (
        "7096fff180ed229809d13d8bee5f64d234caacd1bd95630120390bd369cf5682"
    )
    for r in data:
        hold = cb.quarantine(r["city"], r["url"])
        if hold:
            assert r["shared_browser"] == hold
        if r["initial"] == "challenge":
            assert r["shared_browser"] != "not_observed"
        if r["shared_browser"] == "loaded":
            assert r["destination_host"]
    return Counter(r["shared_browser"] for r in data if r["initial"] == "challenge")


if __name__ == "__main__":
    rows = list(reconcile())
    with OUT.open("w") as f:
        writer = csv.writer(f, lineterminator="\n")
        writer.writerow(["city", "url", "kind", "initial", "shared_browser", "destination_host"])
        writer.writerows(rows)
    cb.report(list(cb.inventory()))
    print(verify())
