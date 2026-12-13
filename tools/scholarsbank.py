"""Oregon municipal historical publications from the University of Oregon."""

import json
import re
import sys
import time
from concurrent.futures import ThreadPoolExecutor

import requests
from city_sources import ROOT

BASE = "https://scholarsbank.uoregon.edu/server/api"
COLLECTION = "648c1146-3e19-4a74-b274-1352d2c92a98"
STORE = ROOT / "uoarchive"


def get(job):
    path, url = job
    dest = STORE / path
    if dest.exists():
        return dest
    dest.parent.mkdir(exist_ok=True, parents=True)
    for n in range(3):
        time.sleep([1.25, 12, 60][n])
        try:
            r = requests.get(url, timeout=(12, 80))
            if r.status_code == 429:
                time.sleep(max(90, int(r.headers.get("Retry-After", 0))))
                continue
            if r.status_code in (403, 404, 401):
                break
            r.raise_for_status()
            if dest.suffix == ".json":
                r.json()
            if dest.suffix == ".txt" and "text/html" in r.headers.get("Content-Type", ""):
                break
            dest.write_bytes(r.content)
            return dest
        except (ValueError, requests.RequestException):
            pass
    print("Unavailable", url, flush=True)


def batch(jobs):
    jobs = list(dict.fromkeys(jobs))
    with ThreadPoolExecutor(4) as pool:
        for n, _ in enumerate(pool.map(get, jobs)):
            if n % 100 == 0:
                print(n, len(jobs), flush=True)


def search(n):
    return f"index/{n}.json", f"{BASE}/discover/search/objects?scope={COLLECTION}&size=100&page={n}"


def index():
    p = get(search(0))
    total = json.loads(p.read_text())["_embedded"]["searchResult"]["page"]["totalPages"]
    print("Search pages", total, flush=True)
    batch(search(i) for i in range(total))


def items():
    seen = set()
    for p in sorted((STORE / "index").glob("*.json")) + sorted((STORE / "counties").glob("*.json")):
        for obj in json.loads(p.read_text())["_embedded"]["searchResult"]["_embedded"]["objects"]:
            item = obj["_embedded"]["indexableObject"]
            if item["type"] == "item" and item["uuid"] not in seen:
                seen.add(item["uuid"])
                yield item


COUNTY_COLLECTION = "e1ad1708-dcf0-4528-bdc6-6f808d3215a2"


def countyindex():
    def job(n):
        return (
            f"counties/{n}.json",
            f"{BASE}/discover/search/objects?scope={COUNTY_COLLECTION}&size=100&page={n}",
        )

    p = get(job(0))
    batch(
        job(i)
        for i in range(json.loads(p.read_text())["_embedded"]["searchResult"]["page"]["totalPages"])
    )


def selected():
    for item in items():
        if re.search(
            r"\b(?:notice of adopted amendment|ordinances?|codes?|zoning|charter|comprehensive plan|land use regulations|development regulations|development standards|design standards|urban growth boundary|land division|transportation system plan|urban renewal plan)\b",
            item["name"],
            re.I,
        ):
            yield item


def restricted(item):
    return any("BY-NC-ND" in r["value"] for r in item["metadata"].get("dc.rights", []))


def attachments(item):
    return (
        "bundle/" + item["uuid"] + ".json",
        BASE + "/core/items/" + item["uuid"] + "/bundles?embed=bitstreams",
    )


def files(item, kind):
    p = STORE / attachments(item)[0]
    if not p.exists():
        return
    for b in json.loads(p.read_text())["_embedded"]["bundles"]:
        if b["name"] == kind:
            for x in b["_embedded"]["bitstreams"]["_embedded"]["bitstreams"]:
                yield x


def source(x, ext):
    return "content/" + x["uuid"] + "." + ext, BASE + "/core/bitstreams/" + x["uuid"] + "/content"


def collect(item):
    if not get(attachments(item)):
        return
    texts = list(files(item, "TEXT"))
    for x in texts:
        if x["sizeBytes"] > 0:
            get(source(x, "txt"))


def collect_all():
    from catalog import municipalities, present
    from planning import location

    all_items = list(selected())
    # Give priority to cities represented solely by notices in this archive.
    notices_only = {r["city"] for r in municipalities() if not present(r["code_book"])}
    notices_only.difference_update(
        location(i) for i in all_items if "notice of adopted" not in i["name"].lower()
    )
    jobs = sorted(
        (
            i
            for i in all_items
            if not restricted(i)
            and (
                "--notices" in sys.argv
                or "notice of adopted" not in i["name"].lower()
                or location(i) in notices_only
            )
        ),
        key=lambda i: (
            "Notice of Adopted" in i["name"],
            not bool(re.search("zoning|code|ordinance", i["name"], re.I)),
            i["uuid"],
        ),
    )
    print("Publications", len(jobs), flush=True)
    with ThreadPoolExecutor(2) as pool:
        for n, _ in enumerate(pool.map(collect, jobs)):
            if n % 100 == 0:
                print(n, len(jobs), flush=True)


if __name__ == "__main__":
    index()
    countyindex()
    collect_all()
