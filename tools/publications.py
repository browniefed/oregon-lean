"""Preserve municipal PDFs with their referring pages and page extraction quality."""

import csv
import json
import os
import re
import sys
from collections import Counter
from pathlib import Path

from city_browser import quarantine
from city_sources import ROOT, cached, roster
from discover import extra, info, priority, textname
from generate import BOOKS, CONTROL, SOURCES, clean, generate, record
from irrigon import DIRECTORY, LINKS
from local_headings import candidates
from pdftext import digest
from scans import pages

EXCLUDE = re.compile(
    r"\b(?:disclaimer|flyer|reserve a|permit|draft|agenda|application|packet|press release|instructions|public notice|request form|map|waiver|employment|drinking water report|water quality report|pool pricing|comment form|minutes|newsletter|meeting|worksheet|brochure|notice of hearing|checklist|fact sheet|budget message|bids?)\b",
    re.I,
)
LEGAL = re.compile(
    r"\b(?:ordinances?|ord\.?|resolutions?|res\.?|ordinance\s*no|charter|amend(?:ing|ment)|title|chapter|subchapter|development|codes?|planning|zoning|regulations?|section|land use|division|article|comprehensive plan|fees?|standards|districts?|schedule|policy|annexation)\b",
    re.I,
)


def sources():
    d = json.loads((ROOT / "discovered.json").read_text())
    for k, links in extra().items():
        for u, label in links:
            d[k][u] = ["", label]
    for city, links in json.loads(Path("tools/city-supplements.json").read_text()).items():
        for u in links:
            label = textname(u)
            if city == "Dufur" and "2003" in u:
                label = "Draft " + label
            d[city].setdefault(u, ["", label[:200]])
    d["Irrigon"].update({u: v for u, v in LINKS.items() if v[0] != DIRECTORY})
    d["Gilliam County"] = {
        "https://cms3.revize.com/revize/gilliamnew/7.26.2022-GILLIAM%20COUNTY%20ZONING%20AND%20LAND%20DEVELOPMENT%20ORDINANCE.pdf": [
            "",
            "Gilliam County zoning and land development ordinance",
        ]
    }
    # These six county enactments were discovered on city landing pages.
    # Keep the Unity-specific ordinances in the separate expansion collection.
    d["Baker County"] = {}
    for city in ("Unity", "Haines"):
        for url in list(d[city]):
            if (city == "Unity" and url.startswith("https://www.bakercountyor.gov/")
                    and "/planning/unity/" not in url and url.lower().endswith(".pdf")) or (
                    city == "Haines" and url.endswith("ordinance_no_2019-02_nuisance_ordinance-baker_county.pdf")):
                d["Baker County"][url] = d[city].pop(url)
    for city, links in d.items():
        for url, (parent, _) in list(links.items()):
            if quarantine(city, url) or quarantine(city, parent):
                del links[url]
    return d


def selected(url, parent, label):
    # Register entries can enact a process for applications or amend a map.
    # These are numbered enactments and the charter linked directly by the city.
    if url in LINKS and parent == LINKS[url][0] and parent != DIRECTORY:
        return True
    if label == "homepage":
        return False
    title = (label + " " + textname(url)).replace("_", " ")
    if EXCLUDE.search(title):
        return False
    return label == "directory" or bool(
        LEGAL.search(title + " " + textname(parent))
        or re.match(r"^(?:\d[\d.-]*|[IVX]+)\s", label)
        or re.search(r"/(?:ord|res)/|/ord\d+|/res\d+", url, re.I)
    )


def scans():
    dest = ROOT / "scans"
    dest.mkdir(exist_ok=True, parents=True)
    for links in sources().values():
        for u, (parent, label) in links.items():
            if info(u).get("status") != "pdf" or not selected(u, parent, label):
                continue
            path = cached(u)
            out = dest / (path.name + ".pdf")
            if not out.exists():
                os.link(path, out)


def entries(r, links, writer):
    seen = {}
    for url, (parent, label) in sorted(links.items()):
        meta = info(url)
        status = meta.get("status", "pending" if priority(url, parent, label) else "indexed_only")
        key = sha = ""
        issue = ""
        counts = Counter()
        if status == "indexed_only" and parent:
            title = label
            numbered = re.search(r"/(ORD|RES)([0-9]+)\.pdf$", url, re.I)
            if numbered:
                prefix = "Ordinance" if numbered[1].upper() == "ORD" else "Resolution"
                title = f"{prefix} {numbered[2]}"
            if re.search(r"\b(?:ordinance|resolution|res|ord)\b.{0,18}\d", title, re.I):
                issue = "link only"
                key = "Index " + cached(url).name[:16]
                if parent not in SOURCES:
                    SOURCES[parent] = digest(cached(parent))
                yield record(key, title, url, title, "link")
        if status == "pdf":
            path = cached(url)
            sha = digest(path)
            if not selected(url, parent, label):
                issue = "outside selection"
            elif sha in seen:
                key = seen[sha]
                issue = "duplicate"
            else:
                try:
                    parts = list(pages(path))
                    counts.update(kind for _, kind in parts)
                    text = CONTROL.sub(" ", "\f".join(t for t, _ in parts))
                    if len(re.findall("[A-Za-z]", text)) < 80:
                        issue = "insufficient text"
                    elif not LEGAL.search(text[:12000]):
                        issue = "check content"
                    else:
                        key = "Publication " + sha[:16]
                        seen[sha] = key
                        SOURCES[url] = sha
                        title = (
                            label
                            if label.lower()
                            not in (
                                "",
                                "directory",
                                "click here",
                                "pdf",
                                "download",
                                "download file",
                            )
                            else clean(text)[:110]
                        )
                        if counts["scan"]:
                            issue = "image or blank pages"
                        yield record(
                            key, title, url, text, "local_ocr" if counts["ocr"] else "local_pdf"
                        )
                except (RuntimeError, ValueError, OSError) as exc:
                    issue = type(exc).__name__
        writer.writerow(
            [
                r["city"],
                r["slug"],
                key,
                status,
                meta.get("code", ""),
                issue,
                counts["text"],
                counts["ocr"],
                counts["scan"],
                ("'" + label if label.lstrip().startswith(("+", "=", "-", "@")) else label),
                url,
                parent,
                sha,
            ]
        )


def main():
    links = sources()
    with open("audit/city-sources.csv", "w") as f, open("audit/city-headings.csv", "w") as h:
        headings = csv.writer(h, lineterminator="\n")
        headings.writerow("city publication number occurrences start stop decision url".split())
        w = csv.writer(f, lineterminator="\n")
        w.writerow(
            "city slug citation status http issue text_pages ocr_pages image_or_blank_pages label url referring_page sha256".split()
        )
        for row in [*roster(), dict(city="Baker County", slug="baker", book="BakerCounty"),
                    dict(city="Gilliam County", slug="gilliam", book="GilliamCounty")]:
            name = "Local" + row["book"]
            SOURCES.clear()
            rows = list(entries(row, links.get(row["city"], {}), w))
            if rows:
                sections = [s for doc in rows for s in candidates(row["city"], doc, headings)]
                rows.extend(sections)
                digests = SOURCES.copy()

                def read():
                    SOURCES.update(digests)
                    return rows

                BOOKS[name] = read
                generate(name)


if __name__ == "__main__":
    if "--fetch" in sys.argv:
        from discover import fetch_web

        prior = set()
        register = Path("audit/city-sources.csv")
        if register.exists():
            with register.open() as f:
                prior = {row["url"] for row in csv.DictReader(f) if row["status"] == "pdf"}
        fetch_web(
            u
            for links in sources().values()
            for u, (parent, label) in links.items()
            if u in prior or priority(u, parent, label)
        )
    elif "--scans" in sys.argv:
        scans()
    else:
        main()
