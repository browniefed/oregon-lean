"""Check one published directory per local code gap. Follow no embedded links."""

import csv
import hashlib
import re
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path
from urllib.parse import urljoin, urlsplit

import requests
from local_evidence import rows
from lxml import html

KEYWORDS = re.compile(
    r"\b(?:codes?|ordinances?|municipal|zoning|land use|charter|resolutions?)\b", re.I
)


def inspect(row):
    url = row["source"].split("|")[0]
    result = dict(place=row["place"], url=url, status="unavailable", http="", sha256="", links=0)
    if not url or urlsplit(url).scheme != "https":
        return dict(result, status="manual_source"), []
    if urlsplit(url).hostname == "sos.oregon.gov":
        return dict(result, status="state_profile_only"), []
    try:
        with requests.get(url, timeout=(8, 18), stream=True) as response:
            result["http"] = response.status_code
            if response.status_code != 200:
                return result, []
            data = bytearray()
            for block in response.iter_content(65536):
                data.extend(block)
                if len(data) > 16 * 1024 * 1024:
                    return dict(result, status="over_limit"), []
            result["sha256"] = hashlib.sha256(data).hexdigest()
            if data.startswith(b"%PDF-"):
                return dict(result, status="pdf"), []
            if b"<html" not in data[:6000].lower():
                return dict(result, status="inspect_response"), []
            doc = html.fromstring(bytes(data))
            leads = set()
            for a in doc.xpath("//a[@href]"):
                text = " ".join(a.text_content().split())
                target = urljoin(response.url, a.get("href")).split("#")[0]
                u = urlsplit(target)
                if u.scheme != "https" or u.username or u.password or not u.hostname:
                    continue
                if KEYWORDS.search(text) or re.search(
                    r"(?:municode|codepublishing|municipalcodeonline|municipal\.codes|amlegal|ecode360)",
                    u.hostname,
                ):
                    leads.add(target)
            return dict(
                result, status="linked_sources" if leads else "inspect_page", links=len(leads)
            ), sorted(leads)
    except (requests.RequestException, ValueError, html.etree.Error):
        return result, []


def main():
    out = Path("dist/local-review")
    out.mkdir(parents=True, exist_ok=True)
    gaps = [
        r
        for r in rows("jurisdiction-review")
        if r["review"] in ("dedicated_code_needed", "secondary_only", "title_review")
    ]
    with ThreadPoolExecutor(4) as pool, (out / "directories.csv").open("w") as f, (
        out / "links.csv"
    ).open("w") as g:
        writer = csv.DictWriter(
            f, fieldnames="place url status http sha256 links".split(), lineterminator="\n"
        )
        writer.writeheader()
        links = csv.writer(g, lineterminator="\n")
        links.writerow(["place", "directory", "candidate"])
        for row, targets in pool.map(inspect, gaps):
            writer.writerow(row)
            for target in targets:
                links.writerow([row["place"], row["url"], target])


if __name__ == "__main__":
    main()
