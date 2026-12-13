"""Visit public chapter pages one at a time. Stop on a challenge, denial or rate limit."""
import argparse
import csv
import datetime
import hashlib
import json
from collections import Counter
from pathlib import Path

from city_browser import classify
from recovery import AUDIT, chapter, direct, evidence


def targets(book, include_headings, pending=False, individual=False):
    if pending:
        with (AUDIT / 'recovery-pending.csv').open() as f:
            todo = {(r["book"], r["document"]) for r in csv.DictReader(f)
                    if not individual or r["outcome"] in {"not_rendered", "empty_body"}}
    counts = Counter()
    for r in evidence().values():
        if r["status"] == "publisher_article":
            continue
        if pending and (r["book"], r["document"]) not in todo:
            continue
        if (book is None or book == r["book"]) and (include_headings or r["body"]):
            counts[direct(r) if individual else chapter(r)] += 1
    return [url for url, _ in counts.most_common()]


def main():
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument("--book")
    p.add_argument("--cache", type=Path, default=Path(".sources/recovery"))
    p.add_argument("--include-headings", action="store_true")
    p.add_argument("--pending", action="store_true", help="Only chapters with outstanding document IDs")
    p.add_argument("--direct", action="store_true", help="Visit missing section IDs when parents omitted them")
    p.add_argument("--limit", type=int, default=1)
    p.add_argument("--chrome", action="store_true")
    args = p.parse_args()
    if args.direct:
        args.pending = args.include_headings = True
    if args.limit < 1:
        p.error("Use a positive chapter count")
    args.cache.mkdir(parents=True, exist_ok=True)
    from playwright.sync_api import TimeoutError, sync_playwright

    with sync_playwright() as pw:
        b = pw.chromium.launch(channel="chrome" if args.chrome else None, headless=False,
                               args=["--start-minimized"])
        page = b.new_page(accept_downloads=False)
        stopped = []
        def observe(response):
            if response.status == 429:
                stopped.append(response.headers.get("retry-after", "check publisher"))
        page.on("response", observe)
        count = 0
        for url in targets(args.book, args.include_headings, args.pending, args.direct):
            dest = args.cache / (hashlib.sha256(url.encode()).hexdigest() + ".json")
            if dest.exists():
                continue
            if stopped:
                p.error(f"Rate limited. Retry interval {stopped}")
            if not url.startswith("https://library.municode.com/or/"):
                p.error("Unexpected publisher")
            res = page.goto(url, wait_until="domcontentloaded")
            page.wait_for_timeout(2200)
            state = classify(res.status if res else 0, page.title(), page.locator("body").inner_text())
            if stopped or not res or res.status != 200 or state in (
                "challenge", "denied", "rate_limited", "http_error"
            ):
                p.error(f"Stopped at {url} ({state}, retry {stopped})")
            print("Opening", url, flush=True)
            try:
                page.locator("div.chunk[id^='c_']").first.wait_for(state="attached", timeout=20000)
            except TimeoutError:
                body = page.locator("body").inner_text()
                state = classify(res.status, page.title(), body)
                p.error(f"No code at {url} ({state}, retry {stopped}). Check publisher before resuming.")
            doc = page.evaluate("""()=>({title:document.title,url:location.href,
                nodes:[...document.querySelectorAll("div.chunk[id^='c_']")].map(el=>[
                  el.id.slice(2),el.querySelector('.chunk-title')?.innerText||'',
                  el.querySelector('.chunk-content-wrapper')?.innerText||''])})""")
            if stopped or doc["url"] != url or not doc["nodes"]:
                p.error(f"Check publisher response for {url} before resuming")
            doc["capturedOn"] = datetime.datetime.now(datetime.timezone.utc).date().isoformat()
            dest.write_text(json.dumps(dict(doc, requested=url)))
            print(count + 1, "pages saved,", len(doc["nodes"]), "nodes", flush=True)
            count += 1
            if count == args.limit:
                break
            page.wait_for_timeout(1150)
        b.close()


if __name__ == "__main__":
    main()
