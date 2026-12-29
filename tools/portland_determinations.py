"""Review-only Portland Building Official Determination index.

Run with --fetch to populate missing private sources, --write to regenerate the
CSV, or no flags to verify it from the cache. Queries need only the audit CSV.
"""

import argparse
import csv
import hashlib
import io
import re
import time
from collections import defaultdict
from pathlib import Path
from urllib.parse import urljoin

if __package__:
    from .manufactured_locators import cached
else:
    from manufactured_locators import cached

ROOT = Path(__file__).resolve().parents[1]
CACHE = ROOT / ".sources/next/portland-determinations"
INDEX = ROOT / "audit/portland-determinations.csv"
INDEX_SHA256 = "92b621b4942815f9bb2d645fd0da54552262bde45deefd135764b3cdb59d9c20"
SOURCE = "https://www.portland.gov/ppd/code-policy/building-official-determinations"
FIELDS = ("identifier", "topic", "url", "documentUrl", "sha256")
NOTICE = (
    "Review only. Confirm the determination's current status, applicable code "
    "edition and project-specific conditions with Portland Permitting & Development."
)


def html_path(url):
    return CACHE / (hashlib.sha256(url.encode()).hexdigest() + ".html")


def read_source(url, path, fetch):
    if fetch and not path.exists():
        import requests

        if not url.startswith("https://www.portland.gov/"):
            raise ValueError(f"Unexpected source URL {url}")
        time.sleep(1)
        response = requests.get(url, timeout=45)
        response.raise_for_status()
        data = response.content
        if path.suffix == ".pdf":
            if not data.startswith(b"%PDF-"):
                raise ValueError(f"Expected a PDF at {url}")
        elif "text/html" not in response.headers.get("Content-Type", ""):
            raise ValueError(f"Expected HTML at {url}")
        path.parent.mkdir(parents=True, exist_ok=True)
        path.write_bytes(data)
        return data
    return path.read_bytes()


def page(url, fetch):
    from lxml import html

    data = read_source(url, html_path(url), fetch)
    return html.fromstring(data, parser=html.HTMLParser(encoding="utf-8"))


def listings(tree):
    # Prefer the article's full titles. The sidebar repeats most entries, often
    # under shorter names, and omits some (including 16-02 and 25-02).
    records = {}
    for xpath in ("//main//article//a[@href]", "//main//a[@href]"):
        for link in tree.xpath(xpath):
            label = " ".join(link.text_content().split())
            if not label.startswith("BOD "):
                continue
            match = re.fullmatch(r"(BOD \d\d-\d\d):? (.+)", label)
            if not match:
                raise ValueError(f"Check the listing {label}")
            identifier, topic = match.groups()
            url = urljoin(SOURCE, link.get("href"))
            if records.setdefault(identifier, (topic, url))[1] != url:
                raise ValueError(f"Conflicting page URLs for {identifier}")
    if not records:
        raise ValueError("No Portland determinations found")
    return records


def document_url(tree, identifier, url):
    number = identifier.split()[1]
    title = tree.xpath("normalize-space(//h1)")
    if not title.startswith(f"Building Official Determination {number}:"):
        raise ValueError(f"Check the page heading for {identifier} at {url}")
    # Some pages also link forms, state interpretations or other determinations.
    links = {
        urljoin(url, a.get("href"))
        for a in tree.xpath("//article//a[@href]")
        if a.get("href").endswith(("/download", ".pdf"))
        and re.match(rf"{identifier}\b", " ".join(a.text_content().split()))
    }
    if len(links) != 1:
        raise ValueError(f"Expected one document for {identifier} at {url}")
    return links.pop()


def verified_hash(identifier, raw):
    import fitz

    with fitz.open(stream=raw, filetype="pdf") as doc:
        heading = " ".join(doc[0].get_text().split())
        if not re.match(rf"^(?:Page 1 of \d+ )?{identifier}:", heading):
            raise ValueError(f"Check the first-page PDF heading for {identifier}")
    return hashlib.sha256(raw).hexdigest()


def generate(fetch=False):
    out = io.StringIO()
    writer = csv.writer(out, lineterminator="\n")
    writer.writerow(FIELDS)
    for identifier, (topic, url) in listings(page(SOURCE, fetch)).items():
        pdf = document_url(page(url, fetch), identifier, url)
        digest = verified_hash(identifier, read_source(pdf, cached(pdf), fetch))
        writer.writerow((identifier, topic, url, pdf, digest))
    return out.getvalue().encode("utf-8")


def determinations(request) -> dict:
    search = request.get("search")
    if search is not None and not isinstance(search, str):
        raise ValueError("Search must be text")
    terms = (search or "").casefold().split()
    raw = INDEX.read_bytes()
    if hashlib.sha256(raw).hexdigest() != INDEX_SHA256:
        raise ValueError("Recheck the Portland determination index")
    rows = list(csv.DictReader(io.StringIO(raw.decode("utf-8"))))
    linked = defaultdict(list)
    with (ROOT / "audit/building-checks.csv").open(encoding="utf-8") as source:
        for check in csv.DictReader(source):
            if check["status"] == "experimental" and check["sha256"]:
                key = (check["source"].split("#")[0], check["sha256"])
                linked[key].append(check["rule"])
    records = []
    for row in rows:
        text = f"{row['identifier']} {row['topic']}".casefold()
        if all(term in text for term in terms):
            matches = linked[(row["documentUrl"], row["sha256"])]
            records.append(
                {**row, "status": "reviewOnly", "experimentalChecks": sorted(matches)}
            )
    return {
        "status": "reviewOnly",
        "notice": NOTICE,
        "source": {"url": SOURCE, "records": len(rows), "indexSha256": INDEX_SHA256},
        "search": search,
        "count": len(records),
        "records": records,
    }


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--fetch", action="store_true")
    parser.add_argument("--write", action="store_true")
    args = parser.parse_args()
    data = generate(fetch=args.fetch)
    if args.write:
        INDEX.write_bytes(data)
    elif data != INDEX.read_bytes() or hashlib.sha256(data).hexdigest() != INDEX_SHA256:
        raise SystemExit("The Portland determination index has changed")
    print(
        len(data.splitlines()) - 1, "determinations", hashlib.sha256(data).hexdigest()
    )
