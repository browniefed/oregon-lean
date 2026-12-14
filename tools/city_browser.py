"""Check Oregon city entry points and hand browser challenges to a human."""

import argparse
import asyncio
import csv
import hashlib
import json
import re
from collections import Counter, defaultdict
from datetime import datetime, timezone
from pathlib import Path
from urllib.parse import urlsplit

OUT = Path(".sources/city-browser")
# Keep these leads in the audit, but do not reopen unrelated destinations.
QUARANTINE = {
    ("Clatskanie", "https://www.cityofclatskanie.com/"): "unrelated_redirect",
    (
        "Haines",
        "https://library.municode.com/or/hines/codes/code_of_ordinances",
    ): "wrong_jurisdiction",
    (
        "Huntington",
        "https://library.municode.com/wv/huntington/codes/code_of_ordinances",
    ): "wrong_jurisdiction",
    (
        "The Dalles",
        "https://dallascityhall.com/government/Pages/city-codes.aspx",
    ): "wrong_jurisdiction",
    (
        "The Dalles",
        "https://codelibrary.amlegal.com/codes/dallas/latest/overview",
    ): "wrong_jurisdiction",
    ("Unity", "https://www.bakercountyor.gov/"): "county_source",
    ("Unity", "https://ecode360.com/BA6896/home"): "county_source",
}


def quarantine(city, url):
    parts = urlsplit(url)
    host = (parts.hostname or "").lower()
    if host in {"dallascityhall.com", "www.dallascityhall.com"} or (
            host == "codelibrary.amlegal.com" and parts.path.lower().startswith("/codes/dallas/")):
        return "wrong_jurisdiction"
    if city == "Clatskanie" and host in {"cityofclatskanie.com", "www.cityofclatskanie.com"}:
        return "unrelated_redirect"
    if host == "library.municode.com" and re.match(r"^/(?!or/)[a-z]{2}/", parts.path.lower()):
        return "wrong_jurisdiction"
    return QUARANTINE.get((city, url))


CHALLENGE = re.compile(
    r"\b(?:verify (?:that )?you(?:'re| are) (?:a )?human|confirm you(?:'re| are) (?:a )?human"
    r"|checking (?:your browser|if (?:the )?site connection is secure)|are you (?:a )?robot"
    r"|complete (?:the |a )?(?:security check|captcha)|press (?:and|&) hold to confirm"
    r"|performing security verification|i am not a robot|i'm not a robot)\b",
    re.IGNORECASE,
)
TITLE = re.compile(
    r"captcha|just a moment|attention required.*cloudflare|human verification|security verification|robot check",
    re.IGNORECASE,
)
DENIED = re.compile(
    r"access denied|request (?:rejected|blocked)|sorry, you have been blocked|403 forbidden",
    re.IGNORECASE,
)


def rows(name):
    with Path(f"audit/{name}.csv").open() as f:
        yield from csv.DictReader(f)


def inventory():
    """One visit per entry URL plus one sample per other blocked city host."""
    sources = defaultdict(list)
    for row in rows("city-sources"):
        sources[row["slug"]].append(row)
    extras = json.loads(Path("tools/city-links.json").read_text())
    for city in rows("cities"):
        name = city["city"]
        urls = {}
        for url in [city["directory_code"], city["website"]]:
            if url:
                urls[url] = "entry"
        for url, _ in extras.get(name, []):
            urls.setdefault(url, "curated")
        hosts = {urlsplit(url).hostname for url in urls}
        for row in sources[city["slug"]]:
            url = row["url"]
            host = urlsplit(url).hostname
            if quarantine(name, url):
                continue
            if row["http"] in {"403", "406", "465", "503"} and host not in hosts:
                urls[url] = "sample"
                hosts.add(host)
        if not urls:
            # Keep a profile separate from dedicated municipal sources.
            urls[city["profile"]] = "state_profile"
        for url, kind in urls.items():
            if quarantine(name, url):
                continue
            parsed = urlsplit(url)
            if (
                parsed.scheme == "https"
                and parsed.hostname
                and not parsed.username
                and not parsed.password
            ):
                yield name, url, kind
            else:
                yield name, url, "manual_url"


def classify(status, title, body, widget=False):
    if status == 429 or re.search(
        r"you are being rate limited|too many requests", body[:200], re.IGNORECASE
    ):
        return "rate_limited"
    if re.search(
        r"not found|\b404\b|custom404|internal server error|bad gateway", title, re.IGNORECASE
    ):
        return "http_error"
    if "requested content cannot be found" in body.lower() or "Initializing application..." in body:
        return "inspect"
    if CHALLENGE.search(body[:1800]) or (widget and len(body) < 800):
        return "challenge"
    if DENIED.search(title + " " + body[:300]):
        return "denied"
    if TITLE.search(title):
        return "challenge"
    if status in (401, 403, 406, 465):
        return "denied"
    if status >= 400:
        return "http_error"
    if not status or len(body.strip()) < 40:
        return "inspect"
    return "loaded"


def path_for(city, url):
    key = hashlib.sha256((city + "\n" + url).encode()).hexdigest()
    return OUT / (key + ".json")


def save(job, state, http=0, links=()):
    city, url, kind = job
    result = {
        "city": city,
        "url": url,
        "kind": kind,
        "state": state,
        "http": http,
        "checked": datetime.now(timezone.utc).isoformat(),
        "links": links,
    }
    path = path_for(city, url)
    temp = path.with_suffix(".tmp")
    temp.write_text(json.dumps(result, indent=2) + "\n")
    temp.replace(path)
    print(city, state, http, url, flush=True)


def read(job):
    path = path_for(*job[:2])
    return json.loads(path.read_text()) if path.exists() else {"state": "pending"}


async def inspect(page, status):
    data = await page.evaluate("""() => ({
        title: document.title,
        body: (document.body?.innerText || '').slice(0, 2000),
        widget: [...document.querySelectorAll('iframe')].some(f =>
            /recaptcha.*anchor|hcaptcha|challenges.cloudflare.com|captcha challenge/i.test(f.src+' '+f.title)
            && f.getBoundingClientRect().width > 100 && f.getBoundingClientRect().height > 40),
        links: [...document.links].filter(a =>
            /\\b(?:codes?|ordinances?|zoning|land use|charter|resolutions?)\\b/i.test(a.textContent)
            || /municode|codepublishing|municipalcodeonline|municipal\\.codes|amlegal|ecode360/.test(a.hostname))
            .filter(a => a.protocol === 'https:' && !a.username && !a.password)
            .map(a => a.origin + a.pathname)
    })""")
    state = classify(status, data["title"], data["body"], data["widget"])
    return state, sorted(set(data["links"])) if state == "loaded" else []


async def navigate(page, job):
    # Observe top-level responses including a reload after manual verification.
    def response(r):
        if r.request.is_navigation_request() and r.frame == page.main_frame:
            page.http = r.status

    page.http = 0
    page.on("response", response)
    await page.goto(job[1], wait_until="domcontentloaded", timeout=22000)
    await asyncio.sleep(1.5)
    state, links = await inspect(page, page.http)
    if state in ("challenge", "inspect"):
        await asyncio.sleep(3)
        state, links = await inspect(page, page.http)
    return state, links


async def scan(browser, jobs, error):
    locks = defaultdict(asyncio.Lock)
    limited = set()
    slots = asyncio.Semaphore(4)
    context = await browser.new_context(accept_downloads=False)

    async def visit(job):
        host = urlsplit(job[1]).hostname
        async with locks[host], slots:
            if host in limited:
                save(job, "deferred")
                return
            page = await context.new_page()
            try:
                state, links = await navigate(page, job)
                if state == "rate_limited":
                    limited.add(host)
                save(job, state, page.http, links)
            except error:
                save(job, "navigation_error", getattr(page, "http", 0))
            finally:
                await page.close()

    await asyncio.gather(*(visit(job) for job in jobs))


async def review(browser, jobs, error):
    # Keep the same temporary browser session for the whole queue. The user
    # can close just the active tab to defer an item or the window to stop.
    context = await browser.new_context(accept_downloads=False)
    guide = await context.new_page()
    await guide.set_content("""<title>Oregon city review</title>
        <main style="font:20px system-ui;max-width:38em;margin:12vh auto">
        <h1>Oregon city review</h1>
        <p>Complete the verification on the next tab. After the page loads,
        the next city opens automatically.</p>
        <p>Close the city tab to skip it. Close this window to stop.
        Unfinished pages stay in the queue.</p><p id="progress"></p></main>""")
    limited = set()
    # Some directory entries point different cities to the exact same page.
    # Ask once for access without assuming which city the text belongs to.
    by_url = defaultdict(list)
    for job in jobs:
        by_url[job[1]].append(job)
    for i, (url, group) in enumerate(by_url.items(), 1):
        job = group[0]
        if not browser.is_connected() or guide.is_closed():
            break
        host = urlsplit(url).hostname
        if host in limited:
            continue
        cities = " / ".join(item[0] for item in group)
        label = f"{i} of {len(by_url)} — {cities} — {host}"
        print("Opening", label, flush=True)
        await guide.locator("#progress").evaluate("(p, s) => p.textContent = s", label)
        page = await context.new_page()
        try:
            await page.bring_to_front()
            state, links = await navigate(page, job)
            if state == "challenge":
                print("Waiting for manual verification", job[0], job[1], flush=True)
                # Never click the widget or collect verification tokens.
                while not page.is_closed() and not guide.is_closed():
                    await asyncio.sleep(2)
                    try:
                        state, links = await inspect(page, page.http)
                    except error:  # Main frame may be reloading.
                        continue
                    if state == "loaded":
                        await asyncio.sleep(2)
                        state, links = await inspect(page, page.http)
                    if state in ("loaded", "rate_limited", "denied", "http_error"):
                        break
            if state == "rate_limited":
                limited.add(host)
            if state in ("loaded", "rate_limited", "denied", "http_error") and not page.is_closed():
                for item in group:
                    save(item, state, page.http, links)
            else:
                print("Still pending", job[0], state, flush=True)
        except error:
            print("Still pending", job[0], flush=True)
        finally:
            if not page.is_closed() and browser.is_connected():
                await page.close()


def report(jobs):
    results = []
    leads = []
    cities = defaultdict(set)
    for city, url, _ in jobs:
        cities[url].add(city)
    for job in jobs:
        result = read(job)
        results.append(
            (
                job[0],
                job[1],
                job[2],
                result["state"],
                result.get("http", ""),
                result.get("checked", ""),
                " | ".join(sorted(cities[job[1]] - {job[0]})),
            )
        )
        if len(cities[job[1]]) == 1:
            leads.extend((job[0], job[1], url) for url in result.get("links", []) if url != job[1])
    header = ["city", "url", "kind", "state", "http", "checked", "shared_with"]
    challenges = [r for r in results if r[3] == "challenge"]
    for name, fields, data in [
        ("report", header, results),
        ("challenges", header, challenges),
        ("links", ["city", "source", "candidate"], leads),
    ]:
        with (OUT / (name + ".csv")).open("w", newline="") as f:
            writer = csv.writer(f)
            writer.writerow(fields)
            writer.writerows(data)
    print(len({r[0] for r in results}), "cities", dict(Counter(r[3] for r in results)))
    for row in challenges:
        print(row[0], row[1])


async def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("mode", choices=["scan", "review", "status"])
    parser.add_argument("--city", help="Exact city name")
    parser.add_argument("--refresh", action="store_true", help="Recheck saved results for one city")
    parser.add_argument("--chrome", action="store_true", help="Use installed Google Chrome")
    args = parser.parse_args()
    if args.refresh and (args.mode != "scan" or not args.city):
        parser.error("--refresh requires scan --city NAME")
    OUT.mkdir(parents=True, exist_ok=True)
    jobs = list(inventory())
    selected = [j for j in jobs if not args.city or j[0].casefold() == args.city.casefold()]
    if not selected:
        parser.error("No matching city")
    queue = []
    for job in selected:
        state = read(job)["state"]
        hold = quarantine(*job[:2])
        if hold:
            if args.mode != "status" and state != hold:
                save(job, hold)
            continue
        if args.mode == "scan" and (state == "pending" or args.refresh):
            if job[2] == "manual_url":
                save(job, job[2])
            else:
                queue.append(job)
        elif args.mode == "review" and state == "challenge":
            queue.append(job)
    if queue:
        from playwright.async_api import Error, async_playwright

        async with async_playwright() as pw:
            browser = await pw.chromium.launch(
                channel="chrome" if args.chrome else None, headless=args.mode == "scan"
            )
            try:
                if args.mode == "scan":
                    await scan(browser, queue, Error)
                else:
                    await review(browser, queue, Error)
            finally:
                await browser.close()
    report(jobs)


if __name__ == "__main__":
    asyncio.run(main())
