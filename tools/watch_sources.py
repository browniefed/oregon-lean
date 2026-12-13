"""Compare publisher bytes with the captured manifest. Save a review report only."""

import argparse
import csv
import datetime
import hashlib
import json
import re
import time
from collections import Counter
from pathlib import Path
from urllib.parse import urlsplit

import requests

CORE = {
    "https://www.portland.gov/code",
    "https://www.portland.gov/charter",
    "https://www.portland.gov/code/33",
    "https://www.oregonlegislature.gov/bills_laws/Pages/ORS.aspx",
    "https://www.oregonlegislature.gov/bills_laws/ors/ors090.html",
    "https://www.oregonlegislature.gov/bills_laws/ors/ors227.html",
    "https://www.oregonlegislature.gov/bills_laws/ors/ors197A.html",
    "https://www.oregon.gov/bcd/codes-stand/Pages/adopted-codes.aspx",
    "https://www.oregonmetro.gov/metro-code",
    "https://www.trimet.org/about/code.htm",
    "https://www.courts.oregon.gov/publications/sc/Pages/default.aspx",
    "https://www.courts.oregon.gov/publications/coa/Pages/default.aspx",
}


def eligible(url):
    u = urlsplit(url)
    host = u.hostname or ""
    return (
        u.scheme == "https"
        and not u.username
        and not u.password
        and u.port in (None, 443)
        and (
            host.endswith((".gov", ".or.us"))
            or host
            in {
                "www.oregonmetro.gov",
                "www.trimet.org",
                "www.clackamas.us",
                "cleanwaterservices.org",
                "www.greshamoregon.gov",
            }
        )
        and host != "secure.sos.state.or.us"
    )


def inventory():
    result = {}
    for p in sorted(Path("Portland/Corpus").glob("*/manifest.json")):
        book = json.loads(p.read_text())
        if book["book"] in ("SessionArchive", "CourtArchive", "OregonReports", "OregonAppeals"):
            continue
        for url, sha in book["sources"].items():
            if not eligible(url) or not re.fullmatch("[0-9a-f]{64}", sha):
                continue
            result.setdefault((url, sha), set()).add(book["book"])
    for name, url_column, hash_column in (
        ("expansion-files", "download", "sha256"),
        ("expansion-sources", "source", "file_sha256"),
    ):
        with Path(f"audit/{name}.csv").open() as f:
            for row in csv.DictReader(f):
                url, sha = row[url_column], row[hash_column]
                if eligible(url) and re.fullmatch("[0-9a-f]{64}", sha):
                    result.setdefault((url, sha), set()).add("Expansion/" + row["city"])
    return result


def sample(candidates, today, full=False):
    for (url, sha), books in sorted(candidates.items()):
        slot = int(hashlib.sha256(url.encode()).hexdigest(), 16) % 90
        if (
            full
            or url in CORE
            or slot == today.toordinal() % 90
            or url.endswith(f"/{today.year}-Opinions.aspx")
        ):
            yield url, sha, ",".join(sorted(books))


def check(session, url, before):
    try:
        headers = {"Accept": "application/json;odata=verbose"} if "GetList(" in url else {}
        with session.get(
            url, headers=headers, timeout=(8, 30), stream=True, allow_redirects=False
        ) as r:
            if r.status_code != 200:
                return f"http_{r.status_code}", ""
            h = hashlib.sha256()
            size = 0
            for block in r.iter_content(131072):
                size += len(block)
                if size > 80000000:
                    return "over_limit", ""
                h.update(block)
            if not size:
                return "empty", ""
            after = h.hexdigest()
            return ("same" if before == after else "changed"), after
    except requests.RequestException as exc:
        return type(exc).__name__, ""


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--full", action="store_true")
    parser.add_argument("--limit", type=int)
    args = parser.parse_args()
    today = datetime.datetime.now(datetime.timezone.utc).date()
    out = Path("dist/monitor")
    out.mkdir(exist_ok=True, parents=True)
    stats = Counter()
    inventory_all = inventory()
    scheduled = list(sample(inventory_all, today, args.full))
    rate_limited = set()
    with (out / "sources.csv").open("w") as f, requests.Session() as client:
        w = csv.writer(f, lineterminator="\n")
        w.writerow(["checked_utc", "books", "status", "previous_sha256", "observed_sha256", "url"])
        for url, sha, books in scheduled[: args.limit]:
            domain = urlsplit(url).hostname
            if domain in rate_limited:
                status, observed = "paused", ""
            else:
                time.sleep(0.35)
                status, observed = check(client, url, sha)
                if status == "http_429":
                    rate_limited.add(domain)
            stats[status] += 1
            w.writerow([today, books, status, sha, observed, url])
            f.flush()
    summary = dict(
        day=str(today), eligible=len(inventory_all), scheduled=len(scheduled), outcomes=stats
    )
    (out / "summary.json").write_text(json.dumps(summary, indent=2) + "\n")
    print(summary)
    if not stats["same"] + stats["changed"]:
        raise SystemExit("No publisher checks succeeded")


if __name__ == "__main__":
    main()
