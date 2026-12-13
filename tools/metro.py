"""Compile separate municipal snapshots. Identical printed numbers are jurisdiction-local."""

import csv
import json
import re
from datetime import datetime, timezone
from urllib.parse import quote

import duckdb
import pymupdf
from county import GRESHAM, county_links, plan_links
from fetch import CACHE, batch
from generate import BOOKS, SOURCES, blocks, clean, digest, generate, record
from lxml import html
from scans import pages

PIN = "dfc6ba0b3f5c7aa556a8f7888e7471674ecbceda"
DATA = (
    "https://huggingface.co/datasets/endomorphosis/american_municipal_law/resolve/"
    + PIN
    + "/american_law/"
)
# GNIS place identifiers, dataset partition, metadata directory, URL scheme.
CITIES = {
    "Beaverton": (2409808, "data_3", "data_3/", "BC"),
    "HappyValley": (2410698, "data", "", "ecode"),
    "Hillsboro": (2410765, "data_3", None, "muni"),
    "Milwaukie": (2411116, "data", "", "ecode"),
    "LakeOswego": (2411606, "data", "", "ecode"),
    "Tigard": (2412069, "data", "", "ecode"),
    "Fairview": (2410478, "data_2", "data_2/", "ecode"),
    "Cornelius": (2410230, "data_2", "data_2/", "ecode"),
    "ForestGrove": (2410518, "data", "data/", "raw"),
    "Gladstone": (2410593, "data", "", "raw"),
    "WestLinn": (2412224, "data", "", "raw"),
    "OregonCity": (2411332, "data", "", "muni"),
    "Sherwood": (2411889, "data", "", "muni"),
    "Troutdale": (2412098, "data", "", "muni"),
    "Tualatin": (2412103, "data", "", "muni"),
    "Wilsonville": (2412277, "data", "", "muni"),
}
BASE = CACHE / "metro/american_law"


def slug(name):
    return re.sub("([a-z])([A-Z])", r"\1-\2", name).lower()


def source_files():
    for name, (gnis, folder, meta, _) in CITIES.items():
        yield folder + "/" + str(gnis) + "_html.parquet"
        if meta is not None:
            yield meta + "metadata/" + str(gnis) + ".json"


def body(fragment):
    if not fragment:
        return ""
    el = html.fragment_fromstring(fragment, create_parent="div")
    for e in el.xpath(".//style|.//script"):
        e.drop_tree()
    return blocks(el)


def city(name, config=None, place=None):
    gnis, folder, meta, scheme = config or CITIES[name]
    rel = f"{folder}/{gnis}_html.parquet"
    p = BASE / rel
    SOURCES[DATA + rel] = digest(p)
    modified = ""
    rows = duckdb.sql(
        "SELECT doc_id,html_title,html FROM read_parquet(?) ORDER BY doc_order,doc_id",
        params=[str(p)],
    ).fetchall()
    if meta is not None:
        key = f"{meta}metadata/{gnis}.json"
        SOURCES[DATA + key] = digest(BASE / key)
        m = json.loads((BASE / key).read_text())
        assert m["state_code"] == "OR" and re.sub("[^a-z]", "", (place or name).lower()) in re.sub(
            "[^a-z]", "", m["place_name"].lower()
        ), name
        modified = (
            datetime.fromtimestamp(int(m["last_updated"]) / 1000, timezone.utc).date().isoformat()
        )
    for doc, title, markup in rows:
        # The Hillsboro partition ends with a separate collection of miscellaneous city web pages.
        if re.match(r"^\d+-https?-", doc):
            continue
        heading = clean(body(title))
        text = body(markup)
        url = DATA + rel
        if scheme == "ecode" and doc.isdecimal():
            url = "https://ecode360.com/" + doc
        if scheme == "BC":
            url = "https://beaverton.municipal.codes/BC/" + quote(doc.removeprefix("BC_"))
        if scheme == "muni":
            base = "municipal_code" if name == "Hillsboro" else "code_of_ordinances"
            url = (
                "https://library.municode.com/or/"
                + slug(name).replace("-", "_")
                + "/codes/"
                + base
                + "?nodeId="
                + quote(doc)
            )
        m = re.match(
            r"^(?:§+\s*|TMC\s+|Sec\.\s*)?(\d+[A-Za-z]?(?:[.-]\d+[A-Za-z]?){1,3})(?!\w)", heading
        )
        if config:
            m = re.match(
                r"^(?:§+\s*|(?:Sec\.|Section)\s+)?(\d+[A-Za-z]?(?:[.-]\d+[A-Za-z]?){1,5})(?!\w|[.-]\d)",
                heading,
                re.I,
            )
            if place in ("Nehalem", "North Bend", "Madras", "Halfway"):
                source = re.match(r"Source: (https://\S+)", text)
                if not source or "amazonaws.com" in source[1]:
                    gaps.writerow([name, doc, "", "unverified attachment", url])
                    continue
                url = source[1]
                if place in ("North Bend", "Madras"):
                    m = re.search(r"/(\d+\.\d+\.\d+)(?:\?|$)", url)
        key = m[1] if m else "Doc " + quote(doc, safe="._-")
        kind = "secondary" if text else "heading"
        if config and heading and clean(text).rstrip(".") == heading.rstrip("."):
            kind = "missing_body" if m else "heading"
        if not text and m:
            kind = "missing_body"
        if re.search(r"\b(?:Reserved|Repealed)\b", heading, re.I) and len(text) < 250:
            kind = "history"
        if not heading and not text:
            gaps.writerow([name, doc, key, "empty entry", url])
            continue
        if kind == "missing_body":
            gaps.writerow([name, doc, key, heading, url])
        inventory.writerow([name, gnis, modified, doc, key, kind, url])
        yield record(key, heading or key, url, heading + "\n" + text, kind)


def county():
    for path, key, title, url in [*county_links(), *plan_links()]:
        p = CACHE / path
        SOURCES[url] = digest(p)
        if p.suffix == ".pdf":
            parts = list(pages(p))
            text = "\f".join(x for x, _ in parts)
            kind = "ocr" if any(t == "ocr" for _, t in parts) else "pdf"
            if key.startswith(("ZDO Map", "ZDO Figure")) or not text.strip():
                kind = "link"
            if kind == "link" or any(not x.strip() for x, _ in parts):
                gaps.writerow(["Clackamas", path, key, "image or blank page, review PDF", url])
            if key in ("CCC Title 1", "CCC Title 7"):
                with pymupdf.open(p) as pdf:
                    labels = [
                        s["text"].strip()
                        for page in pdf
                        for block in page.get_text("dict", flags=0)["blocks"]
                        for line in block["lines"]
                        for s in line["spans"][:1]
                        if "bold" in s["font"].lower()
                    ]
                nums = {m[1] for label in labels if (m := re.match(r"^(\d+\.\d+\.\d+)\b", label))}
                starts = {}
                for m in re.finditer(r"(?m)^(\d+\.\d+\.\d+)\b", text):
                    if m[1] in nums:
                        starts.setdefault(m[1], m.start())
                assert set(starts) == nums, nums - set(starts)
                for (num, i), end in zip(starts.items(), list(starts.values())[1:] + [len(text)]):
                    yield record(
                        num, clean(text[i:end])[:100], url, text[i:end], "section_candidate"
                    )
                kind = "pdf"
            yield record(key, title, url, text if text.strip() else title, kind)
            continue
        doc = html.parse(str(p))
        root = doc.xpath('//article//div[@class="list_cont"]') or doc.xpath("//article")
        assert len(root) == 1, path
        if key.startswith("ZDO "):
            title = clean(doc.xpath("//title")[0].text_content())
        # Split only at printed section headings, retaining any unnumbered introduction.
        el = root[0]
        starts = []
        for h in el.xpath("./h2|./h3|./h4"):
            m = re.match(r"^(\d{1,2}\.\d{2}\.\d{2,4}(?:\.\d+)*)\b", clean(h.text_content()))
            if m and key.startswith("CCC Title "):
                starts.append((el.index(h), m[1], clean(h.text_content())))
        if not starts:
            yield record(key, title, url, blocks(el))
        else:
            positions = [(0, key, title)] + starts
            for (i, num, heading), stop in zip(positions, [x[0] for x in starts] + [len(el)]):
                nodes = el[i:stop]
                text = "\n".join(blocks(x) for x in nodes)
                if text.strip():
                    yield record(num, heading, url, text, "heading" if num == key else "text")


def gresham():
    p = CACHE / "metro/gresham.pdf"
    SOURCES[GRESHAM] = digest(p)
    with pymupdf.open(p) as pdf:
        toc = [(name, start - 1) for level, name, start in pdf.get_toc() if level == 1]
        assert len(toc) == 12
        for i, ((title, start), (_, end)) in enumerate(zip(toc, toc[1:] + [("", len(pdf))])):
            key = "GRC Chapter " + str(i) if i else "GRC Cover"
            yield record(
                key,
                title,
                GRESHAM + "#page=" + str(start + 1),
                "\f".join(pdf[n].get_text() for n in range(start, end)),
                "pdf",
            )


if __name__ == "__main__":
    batch([("metro/american_law/" + f, DATA + f) for f in source_files()])
    with open("audit/municipal-gaps.csv", "w") as f, open("audit/municipal-index.csv", "w") as g:
        gaps = csv.writer(f, lineterminator="\n")
        gaps.writerow(["book", "document", "citation", "issue_or_heading", "source"])
        inventory = csv.writer(g, lineterminator="\n")
        inventory.writerow(
            ["book", "gnis", "dataset_updated_utc", "document", "citation", "kind", "location"]
        )
        BOOKS.update({name: lambda n=name: city(n) for name in CITIES})
        BOOKS.update(Clackamas=county, Gresham=gresham)
        for name in [*CITIES, "Clackamas", "Gresham"]:
            generate(name)
