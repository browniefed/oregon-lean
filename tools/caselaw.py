"""Historical Oregon appellate decisions from the Caselaw Access Project."""

import csv
import json
import re
import sys
import zipfile
from concurrent.futures import ThreadPoolExecutor

from fetch import CACHE, get
from generate import BOOKS, CONTROL, SOURCES, clean, generate, record
from lxml import html
from pdftext import digest

SERIES = {"or": "OregonReports", "or-app": "OregonAppeals"}


def volumes(series):
    link = "https://static.case.law/" + series + "/"
    p = get(("next/cap/" + series + ".html", link))
    for u in html.parse(str(p)).xpath("//a/@href"):
        if u.startswith(link) and re.fullmatch(r"[0-9]+[.]zip", u[len(link) :]):
            yield "next/cap/" + series + "/" + u.split("/")[-1], u


def opinions(series, w):
    for path, u in volumes(series):
        p = CACHE / path
        if not p.exists():
            raise ValueError(u)
        SOURCES[u] = digest(p)
        with zipfile.ZipFile(p) as z:
            for n in z.namelist():
                if not n.startswith("json/") or not n.endswith(".json"):
                    continue
                d = json.loads(z.read(n))
                if d["jurisdiction"]["name_long"] != "Oregon":
                    print("Excluded jurisdiction", d["id"], d["jurisdiction"]["name_long"])
                    continue
                key = next(
                    (x["cite"] for x in d["citations"] if x["type"] == "official"),
                    "CAP " + str(d["id"]),
                )
                key = clean(key).replace("Or. App.", "Or App").replace("Or.", "Or")
                url = u[:-4] + "/cases/" + n[5:]
                parts = [o["text"] for o in d["casebody"].get("opinions", []) if o.get("text")]
                title = clean(
                    (d["name_abbreviation"] or d["name"])
                    + " ("
                    + (d["decision_date"] or "undated")
                    + ")"
                )
                text = CONTROL.sub(" ", "\n\n".join(parts)).strip()
                w.writerow(
                    [
                        SERIES[series],
                        key,
                        d["id"],
                        d["decision_date"],
                        d["docket_number"],
                        title,
                        len(text),
                        url,
                    ]
                )
                yield record(key, title, url, text or title, "opinion" if text else "link")


if __name__ == "__main__":
    if "--fetch" in sys.argv:
        jobs = [j for k in SERIES for j in volumes(k)]
        print(len(jobs), flush=True)
        with ThreadPoolExecutor(5) as pool:
            for i, p in enumerate(pool.map(get, jobs)):
                if i % 50 == 0:
                    print(i, flush=True)
    else:
        with open("audit/opinions.csv", "w") as out:
            w = csv.writer(out, lineterminator="\n")
            w.writerow("book citation cap_id decided docket title characters source".split())
            for series, name in SERIES.items():
                BOOKS[name] = lambda: opinions(series, w)
                generate(name)
