"""Capture a fresh Sisters eCode360 edition with optional Playwright, one chapter at a time."""
import json
import re

from sisters import BASE, CACHE, captured, validate

# The contents list and displayed sections are separate elements with the same GUID.
READ = r"""() => {
  const rows = [...document.querySelectorAll('#toc [data-guid][data-full-title]')].map(el => {
    const id = el.dataset.guid, body = document.getElementById(id + '_content')
    return {id, title: el.dataset.fullTitle, type: el.dataset.codeContentType,
      range: el.innerText, text: body?.innerText,
      media: [...(body?.querySelectorAll('img, a[href*="attachment"]') || [])].map(m => m.href || m.src)}
  })
  const sections = [...document.querySelectorAll('.contentTitle[id]')].map(e => e.id).filter(id => /^\d+$/.test(id))
  const other = [...document.querySelectorAll('.content[id$="_content"]:not(.section_content)')]
    .map(e => [e.id, e.innerText])
  return {title: document.title, url: location.href, rows, sections, other}
}"""


def capture(browser):
    tab = browser.new_page(accept_downloads=False)

    def visit(key):
        url = BASE + key
        response = tab.goto(url)
        tab.wait_for_timeout(1200)
        if not response or response.status != 200 or tab.url != url or not tab.title().endswith(" - City of Sisters, OR"):
            raise ValueError(f"Check publisher access at {url} before resuming")
        return tab.evaluate(READ)

    def save(name, data):
        (CACHE / (name + ".json")).write_text(json.dumps(data, ensure_ascii=False))

    root = visit("SI4643")
    if "Includes legislation through 06-10-2026." not in tab.locator("body").inner_text():
        raise ValueError("Review legislation date before refreshing Sisters")
    titles = [[r["id"], r["title"], r["range"]] for r in root["rows"]]
    if not titles or titles[0][0] != "51442664" or titles[-1][0] != "51438730":
        raise ValueError("Check charter and development code links")
    save("titles", titles)
    queue = [k for k, name, _ in titles if not re.match(r"Title (?:7|14|SR|CRT|OL):", name)]
    seen = set()
    for key in queue:
        if key in seen or not re.fullmatch(r"\d+", key):
            raise ValueError(key)
        seen.add(key)
        data = visit(key)
        if key in ("51442664", "51438732"):
            text = dict(data["other"])[key + "_content"]
            save("extra" + key, dict(title=data["title"], url=data["url"], text=text))
        save(key, data)
        queue.extend(r["id"] for r in data["rows"] if r["type"] in ("article", "subarticle")
                     and "(RESERVED)" not in r["title"].upper())
    validate(list(captured()))


if __name__ == "__main__":
    from playwright.sync_api import sync_playwright

    CACHE.mkdir(parents=True, exist_ok=True)
    with sync_playwright() as pw:
        capture(pw.chromium.launch(headless=False))
