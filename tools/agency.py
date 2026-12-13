"""Oregon BCD appeal decisions, interpretations, approved alternatives and district materials."""

import json

import requests
from authorities import BASE, fetch, links, parallel

URL = "https://www.oregon.gov/bcd/codes-stand/_api/web/GetList('/bcd/codes-stand/Lists/listAlternateMethodsInterpsAppeals')/items?$top=5000"
WATER = "https://cleanwaterservices.org/development/dnc/view-the-standards/"
FIRE = "https://www.oregon.gov/osfm/about-us/Rulemaking%20Documents/OSFM_6-2025.pdf"


def agency():
    for r in json.load(open(BASE / "bcd.json"))["d"]["results"]:
        x = r["Title_x0020_of_x0020_document"]
        if not x or not x["Url"].lower().endswith(".pdf"):
            continue
        category = r["Type_x0020_of_x0020_document"]
        yield "BuildingAppeals", "BCD " + category + " " + str(r["Title"]), x[
            "Description"
        ] or category, x["Url"].replace("http://", "https://"), URL
    yield "BuildingStandards", "OSFM 6-2025", "Oregon fire code rule filing", FIRE, ""
    for u, label, title in links(WATER):
        if (
            u.startswith("https://cleanwaterservices.org/")
            and u.endswith(".pdf")
            and "Full-Text-Standards" in u
        ):
            yield "CleanWater", "CWS Design and Construction Standards", label or title[
                :100
            ], u, WATER


if __name__ == "__main__":
    r = requests.get(URL, headers={"Accept": "application/json;odata=verbose"}, timeout=60)
    r.raise_for_status()
    assert "__next" not in r.json()["d"]
    (BASE / "bcd.json").write_bytes(r.content)
    fetch(WATER)
    parallel([r[3] for r in agency()], 2)
