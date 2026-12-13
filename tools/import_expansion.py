"""Normalize the December city captures. Run expansion.py on the committed JSONL offline."""
import csv
import hashlib
import json
import re
from collections import defaultdict
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
CACHE = ROOT / ".sources/expansion"
SOURCES = ROOT / "Metro/Expansion/Sources"

# Positive selection from mixed city directories. Forms, maps and planning studies
# are outside this index. Keep charter pages and ordinance packets identifiable.
SELECT = {
    "Adair Village": r"City Charter|City of Adair Village Land Use",
    "Arlington": r"Zoning Ordinance",
    "Aumsville": r"Ord|No\. ",
    "Bandon": r"Title |Charter",
    "Bay City": r"Ordinance",
    "Canyon City": r".+",
    "Coburg": r"Coburg Zoning Code",
    "Condon": r"Title |Charter|Table of Special",
    "Detroit": r"Chapter [1-9]|ORD [0-9]",
    "Dufur": r"Ordinance",
    "Gearhart": r"Gearhart (Zoning|Subdivision)|City Business License Code|City Zoning Code",
    "Gaston": r"Article II Zones and Zoning",
    "Haines": r"Haines dog ordinance|Download file: haines_charter",
    "Seneca": r"Title 10: Zoning",
    "Greenhorn": r"Greenhorn charter",
    "Jordan Valley": r"Offense Ordinance",
    "Sumpter": r"Zoning Ordinance",
    "Grants Pass": r"Title ",
    "McMinnville": r"Zoning Ordinance|City Charter",
    "Mitchell": r"Ordinance",
    "Mount Vernon": r".+",
    "Oakland": r"Ordinance|City of Oakland (Charter|Develop)",
    "Oakridge": r"Title |City of Oakridge Charter|Ordinance",
    "Paisley": r"Download PDF|Water and sewer ordinance",
    "Reedsport": r"Municipal Code",
    "Scappoose": r"Ord|An Ordinance|City Charter",
    "Scotts Mills": r"Chapter |City Charter|Ordinance",
    "Seaside": r"Chapter ",
    "Shaniko": r"City Charter|1978 City",
    "Tangent": r"Full Development Code",
    "Vernonia": r"Title 9",
    "Weston": r"Link",
    "Wheeler": r"Title |City Charter|Charter|Ordinance|Wheeler-Zoning",
    "Woodburn": r"Ordinance Compilation|City Charter",
}


def captures(folder):
    for path in sorted(folder.glob("*.json")):
        yield json.loads(path.read_text())


def publications():
    # Second-pass OCR replaces a transcription of the same binary. Never
    # count two readings of one document as independent publications.
    revised = {d["sha"]: d for d in captures(CACHE / "extract") if "quality" in d}
    for d in captures(CACHE / "extract"):
        if d["sha"] in revised and "quality" not in d:
            continue
        city, label = d["city"], d["heading"]
        if d["url"] == "https://www.coburgoregon.gov/media/8161":
            label = "Coburg Zoning Code, Ordinance A-200G"
        if not re.match(SELECT.get(city, r"(?!)"), label, re.I):
            continue
        if re.search(r"reserved|draft|proposed|master plan|application|notice of", label, re.I):
            continue
        pages = d["pages"]
        if city in ("Scappoose", "Detroit") and len(pages) > 100 and not label.startswith("Chapter"):
            continue  # large packets with supporting exhibits need individual review
        if city in ("Canyon City", "Mount Vernon", "Detroit", "Scappoose") and not re.search(
            r"ordinan|ordain|enact|city code", "\n".join(pages[:3]), re.I
        ):
            continue
        if city == "Haines" and "haines_charter" in label:
            label = "2009 City of Haines Charter"
        if city == "Shaniko" and label.startswith("1978"):
            d["url"] = d["parent"]  # The city lists the public download here.
        elif city == "Shaniko":
            page = re.search(r"_(\d+)\.jpg", d["url"])
            label = f"Charter page {page[1]}" if page else "Charter amendment"
        elif city == "Paisley":
            label = "City Charter" if label == "Download PDF" else "Water services ordinance 109"
        elif city == "Weston":
            label = "City of Weston ordinance"
        body = "\n\f\n".join(pages)
        if len(body.strip()) < 120:
            continue
        yield city, label, d["url"], body, "city_ocr" if d["scans"] else "city_pdf", {
            **({"ocr": "Tesseract eng 245 dpi"} if "quality" in d else {}),
            "sourceSha256": d["sha"], "listing": d["parent"], "pages": len(pages),
            "scanPages": [i+1 for i in d["scans"]],
            "shortPages": [i+1 for i, t in enumerate(pages) if len(t.strip()) < 65],
        }


def html():
    for d in captures(CACHE / "codes"):
        if "sections" not in d:
            continue
        if d["meta"][1] != d["u"]:
            raise ValueError(d["meta"])
        for number, heading, body in d["sections"]:
            if number and len(body.strip()) > len(heading.strip()):
                yield d["city"], " ".join(heading.split()), d["u"], body, "web_section", {"number": number}
    for d in [*captures(CACHE), *captures(CACHE / "codes")]:
        if "body" not in d:
            continue
        c, label, text = d["city"], d["title"], d["body"]
        if c in ("St. Helens", "Albany") and label.startswith("Chapter "):
            # The first block of section numbers is navigation repeated above the law.
            ids = list(re.finditer(r"(?m)^§\s*(\d+\.\d+\.\d+)\s*$", text))
            if not ids:
                continue
            start = [m.start() for m in ids if m[1] == ids[0][1]][-1]
            text = text[start:].split("By using eCode360")[0].strip()
        elif c == "Metolius" and re.match(r"CHAPTER \d{2,3}:", label):
            text = text.split("PARALLEL REFERENCES\nOR\nMetolius")[-1].split("Disclaimer:")[0]
            match = re.search(r"(?m)^§\s*\d+\.\d+", text)
            if not match:
                continue
            text = text[match.start():].strip()
        elif c == "Vernonia" and ("Title 3 Chapter" in label or "Vernonia Charter" in label):
            text = text.split("Municipal Code / ")[-1].split("1001 Bridge Street")[0].strip()
        elif c == "Bay City" and "#name=CHARTER" in d["url"]:
            text = text[text.index("Chapter I Names And Boundaries"):].split("All content maintained")[0].strip()
            label = "Bay City Charter"
        else:
            continue
        if len(text) >= 120:
            yield c, label, d["url"], text, "web_excerpt", {}


def contents():
    """Keep only public section identifiers and locators from the eight tables."""
    rows = []
    for d in captures(CACHE / "codes"):
        if "links" not in d:
            continue
        for url, _, classes in d["links"]:
            if "level6 node-operational" in classes:
                rows.append((d["city"], url.rsplit("/", 1)[1], url))
    if len({row[0] for row in rows}) != 8:
        raise ValueError("Missing publisher contents pages")
    with (ROOT / "tools/expansion-contents.csv").open("w") as f:
        out = csv.writer(f, lineterminator="\n")
        out.writerow(["city", "number", "url"])
        out.writerows(sorted(rows))


def main():
    contents()
    with (ROOT / "audit/cities.csv").open() as f:
        slugs = {r["city"]: r["slug"] for r in csv.DictReader(f)}
    result = defaultdict(dict)
    SOURCES.mkdir(exist_ok=True, parents=True)
    for city, heading, url, body, kind, metadata in [*publications(), *html()]:
        digest = hashlib.sha256(body.encode()).hexdigest()
        key = (metadata.get("number"), digest)
        doc = "Expansion " + hashlib.sha256((url+"\n"+metadata.get("number", "")).encode()).hexdigest()[:16]
        result[city].setdefault(key, dict(citation=doc, heading=heading, source=url, text=body,
                                          kind=kind, **metadata))
    for city, records in result.items():
        rows = sorted(records.values(), key=lambda r: r["citation"])
        if len(set(r["citation"] for r in rows)) != len(rows):
            raise ValueError(f"Conflicting documents in {city}")
        with (SOURCES / (slugs[city]+".jsonl")).open("w") as f:
            for record in rows:
                print(json.dumps(record, ensure_ascii=False, separators=(",", ":")), file=f)
    print(sum(map(len, result.values())), "captured records in", len(result), "cities")


if __name__ == "__main__":
    main()
