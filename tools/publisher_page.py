"""Recheck a single public Municode page against the committed fingerprints."""

import argparse
import json
from collections import Counter
from pathlib import Path

import publisher_review as review
from city_browser import classify
from publisher_comparison import SPACES, fingerprint


def compare(page, url, rows):
    root, parent = url.split("?nodeId=")
    if page.url.split("?")[0] != root:
        raise ValueError("Publisher redirected to another collection")
    city = root.split("/or/")[1].split("/")[0].replace("_", " ")
    if not page.title().lower().endswith(f"| {city}, or | municode library"):
        raise ValueError("Confirm the publisher and jurisdiction")
    parts = page.locator("div.chunk[id^='c_']").evaluate_all("""nodes => nodes.map(el => [
        el.id.slice(2), el.querySelector('.chunk-title')?.innerText || '',
        el.querySelector('.chunk-content-wrapper')?.innerText || ''
    ])""")
    nodes = {key: (heading, text) for key, heading, text in parts}
    if len(nodes) != len(parts):
        raise ValueError("Repeated publisher IDs")
    for r in rows:
        key = r["document"]
        if not key.startswith(parent + "_"):
            continue
        heading, body = nodes.get(key, ("", ""))
        clean = SPACES.sub(" ", body).strip(" ")
        digest = fingerprint(clean) if clean else ""
        if not heading:
            result = "id_unconfirmed"
        elif review.heading_hash(heading) != r["expected"]:
            result = "heading_differs"
        elif not digest:
            result = "heading_only"
        elif not r["body"]:
            result = "new_body"
        elif digest == r["body"]:
            result = "same_text"
        else:
            result = "different_text"
        yield {
            "document": key,
            "citation": r["citation"],
            "source": url,
            "status": result,
            "heading": review.heading_hash(heading),
            "body": digest,
            "characters": len(clean),
        }


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("book")
    parser.add_argument("citation")
    parser.add_argument("--chrome", action="store_true")
    args = parser.parse_args()
    rows = [
        r for r in map(json.loads, review.INDEX.read_text().splitlines()) if r["book"] == args.book
    ]
    targets = [r for r in rows if r["citation"] == args.citation]
    if len(targets) != 1 or not targets[0]["source"]:
        parser.error("Select a unique book and citation with publisher evidence")
    row = targets[0]
    root = review.base(
        "Oregon City" if row["book"] == "OregonCity" else row["book"].removeprefix("City")
    )
    url = root + row["document"].rsplit("_", 1)[0]
    from playwright.sync_api import sync_playwright

    with sync_playwright() as pw:
        browser = pw.chromium.launch(channel="chrome" if args.chrome else None, headless=False)
        page = browser.new_page(accept_downloads=False)
        response = page.goto(url, wait_until="domcontentloaded")
        if not response or response.status == 429:
            parser.error(
                "Publisher unavailable or rate limited. Stop and check the retry interval."
            )
        page.wait_for_timeout(2500)
        state = classify(response.status, page.title(), page.locator("body").inner_text())
        if state == "challenge":
            input("Complete the check in the browser, then press Return. ")
        elif state in ("denied", "http_error", "rate_limited"):
            parser.error(f"Stopping on {state}")
        page.locator("div.chunk[id^='c_']").first.wait_for(state="attached")
        results = list(compare(page, url, rows))
        browser.close()
    if not results:
        parser.error("No matching records")
    out = Path("dist/publisher-recheck.jsonl")
    out.parent.mkdir(exist_ok=True)
    out.write_text("".join(json.dumps(r) + "\n" for r in results))
    print(out, Counter(r["status"] for r in results))


if __name__ == "__main__":
    main()
