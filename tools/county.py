"""Clackamas County and Gresham source indexes."""

import re
from urllib.parse import urljoin

from fetch import CACHE, batch, get
from generate import clean
from lxml import html

CL = "https://www.clackamas.us"
GRESHAM = "https://www.greshamoregon.gov/globalassets/government/city-codes-and-policies/gresham-revised-code/gresham-revised-code.pdf"


def county_links():
    for path, base in [("clackamas", "/code"), ("zdo", "/planning/zdo")]:
        index = get(("metro/" + path, CL + base))
        for a in html.parse(str(index)).xpath("//article//a[@href]"):
            title = clean(a.text_content())
            if path == "clackamas" and title.startswith(("Forward", "Title ", "Appendix ")):
                key = (
                    "CCC " + title.split(":")[0]
                    if title.startswith("Appendix")
                    else "CCC " + " ".join(title.split()[:2])
                )
            elif path == "zdo" and re.fullmatch(r"\d+[A-Z]?|(?:Map|Figure) \d+", title):
                key = "ZDO " + title
            else:
                continue
            url = urljoin(CL, a.get("href"))
            name = key.replace(" ", "_") + (".pdf" if "drupal/" in url else ".html")
            yield "metro/county/" + name, key, title, url


if __name__ == "__main__":
    batch([("metro/gresham.pdf", GRESHAM)] + [(p, u) for p, k, t, u in county_links()])


def plan_links():
    d = html.parse(str(CACHE / "metro/county/CCC_Title_13.html"))
    for n, a in enumerate(d.xpath('//article//a[contains(@href,"drupal/")]'), 1):
        yield "metro/plan/" + str(n) + ".pdf", "CCC Plan " + str(n), clean(a.text_content()), a.get(
            "href"
        )


if __name__ == "__main__":
    batch([(p, u) for p, k, t, u in plan_links()], 3)
