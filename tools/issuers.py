"""Build Lakeside and Pendleton only from the Oregon issuers' posted documents."""
import argparse
import csv
import hashlib
import json
import re
import subprocess
from pathlib import Path

from generate import BOOKS, OUT, SOURCES, generate, record

AUDIT = Path("audit")
SOURCES_FILE = AUDIT / "issuer-files.csv"
INVENTORY = AUDIT / "city-code-index.csv"
BOOK_IDS = {"CityLakeside": "2411611", "CityPendleton": "2411399"}
LAKE = "https://www.cityoflakeside.org/media/"
PEND = "https://cityofpendletonor.civicweb.net/filepro/documents/?preview="
TITLES = dict(zip(("7461", "7466", "7471", "7476", "7481", "7486", "7491", "7496", "7501", "7506"),
                  ("Index", "Title I", "Title III", "Title V", "Title VII", "Title IX", "Title XI",
                   "Title XV", "Parallel references", "Ordinance 15-285")))
SECTION = re.compile(r"(?m)^[ \t]*['§][ \t]*(\d+\.\d+[A-Z]?)[ \t]+([^\n]+)")


def sha(data):
    return hashlib.sha256(data).hexdigest()


def table(path):
    with path.open(newline="", encoding="utf-8") as f:
        yield from csv.DictReader(f)


def paths(row):
    key = row["document"]
    if not key.isdecimal():
        raise ValueError(key)
    if row["book"] == "CityLakeside":
        return Path(f".sources/lakeside/{key}.pdf"), LAKE + key
    if row["book"] != "CityPendleton" or row["format"] not in {"doc", "docx", "pdf"}:
        raise ValueError(row)
    return Path(".sources/pendleton/docs") / (key + "." + row["format"]), PEND + key


def page_count(path):
    if path.suffix != ".pdf" or not path.is_file():
        return ""
    import pymupdf
    with pymupdf.open(path) as pdf:
        return len(pdf)


def extract(path):
    if path.suffix == ".pdf":
        import pymupdf
        with pymupdf.open(path) as pdf:
            return "\n\f\n".join(page.get_text().strip() for page in pdf).strip()
    # Preserve the original local Word conversion. Offline validation uses its hash.
    return subprocess.check_output(["textutil", "-convert", "txt", "-encoding", "UTF-8",
                                    "-stdout", "-noload", str(path)]).decode().strip()


def sections(text, url):
    """Only title lines with an explicit section marker and uppercase caption."""
    matches = [m for m in SECTION.finditer(text) if m[2].strip().isupper()]
    for i, m in enumerate(matches):
        end = matches[i+1].start() if i+1 < len(matches) else len(text)
        yield record(m[1], m[1] + " " + m[2], url, text[m.start():end], "section_candidate")


UDC = re.compile(r"(?m)^[ \t]*(\d{1,2}\.\d{2})[ \t]+(?:\n[ \t]*)?(\S[^\n]+)")


def zoning_sections(text, url):
    """The official 3845 PDF has two unnumbered captions and a repeated 16.01."""
    first = text.index("1.01 \nShort Title \n")
    points = []
    for m in UDC.finditer(text, first):
        key = m[1]
        if points and key == points[-1][1]:
            if key != "16.01" or not m[2].startswith("Purpose."):
                raise ValueError("Review repeated zoning section " + key)
            continue
        points.append((m.start(), key, m[2].strip().split(".  ")[0]))
    # Preserve the caption exactly. Only the lookup key is inferred from .1.
    for key, title in [("3.09", "General Provisions for Residential Zones"),
                       ("3.10", "Middle Housing Options")]:
        hits = list(re.finditer("^" + title + r" *$", text[first:], re.M))
        hit, = hits
        pos = first + hit.start()
        if "\n" + key + ".1 " not in text[pos:pos+800]:
            raise ValueError(title)
        points.append((pos, key, title))
    points.sort()
    if len(points) != 152 or [float(p[1]) for p in points] != sorted({float(p[1]) for p in points}):
        raise ValueError("Recheck UDC section order and boundaries")
    for i, (start, key, title) in enumerate(points):
        end = points[i+1][0] if i+1 < len(points) else len(text)
        yield record(key, title, url, text[start:end], "section_candidate")


def ranges(book, doc):
    if book == "CityLakeside" and doc["citation"].startswith("Title "):
        yield from sections(doc["text"], doc["source"])
    if book == "CityPendleton" and doc["source"] == PEND + "17661":
        yield from zoning_sections(doc["text"], doc["source"])


def pendleton_key(title):
    # Keep separate document IDs even for duplicates. Avoid inferring ordinance
    # numbers from a fee schedule, table, exhibit, or unparseable title.
    m = re.fullmatch(r"(?:Ordinance )?0*(\d+)(?:\.?R)?(?:\.docx?)?", title, re.I)
    return "Ordinance " + str(int(m[1])) if m else title


def prepare():
    """Stage a manifest for review from a fresh issuer download directory."""
    rows = []
    for number, citation in TITLES.items():
        rows.append(("CityLakeside", number, citation, citation, "pdf"))
    index = Path(".sources/pendleton/index.json")
    for title, url, ext in json.loads(index.read_text()):
        if not url.startswith(PEND) or not url[len(PEND):].isdecimal():
            raise ValueError("Wrong city document center")
        rows.append(("CityPendleton", url[len(PEND):], pendleton_key(title), title, ext))
    with Path(".sources/issuer-files.csv").open("w", newline="") as f:
        w = csv.writer(f, lineterminator="\n")
        w.writerow("book document citation title format kind sha256 text_sha256 characters source pages".split())
        for book, doc, key, title, ext in rows:
            path, url = paths(dict(book=book, document=doc, format=ext))
            if not path.exists():
                print("Link only", book, doc, title)
                w.writerow([book, doc, key, title, ext, "link", "", sha(title.encode()), 0, url, ""])
                continue
            text = extract(path)
            if len(text) < 100:
                raise ValueError(f"Review extraction of {path}")
            w.writerow([book, doc, key, title, ext, "pdf" if ext == "pdf" else "text",
                        sha(path.read_bytes()), sha(text.encode()), len(text), url, page_count(path)])


def build(book, writer):
    for r in table(SOURCES_FILE):
        if r["book"] != book:
            continue
        path, url = paths(r)
        if r["kind"] == "link":
            writer.writerow([book, BOOK_IDS[book], "", r["document"], r["citation"], "link", url])
            yield record(r["citation"], r["title"], url, r["title"], "link")
            continue
        if url != r["source"] or sha(path.read_bytes()) != r["sha256"]:
            raise ValueError(f"Check changed publication {url}")
        SOURCES[url] = r["sha256"]
        text = extract(path)
        if sha(text.encode()) != r["text_sha256"]:
            raise ValueError(f"Review extraction for {url}")
        doc = record(r["citation"], r["title"], url, text, r["kind"])
        writer.writerow([book, BOOK_IDS[book], "", r["document"], doc["citation"], doc["kind"], url])
        yield doc
        for part in ranges(book, doc):
            writer.writerow([book, BOOK_IDS[book], "", r["document"] + "/" + part["citation"],
                             part["citation"], part["kind"], url])
            yield part


def publish(writer, books=BOOK_IDS):
    for book in books:
        BOOKS[book] = lambda b=book: build(b, writer)
        generate(book)


def verify():
    # Require exactly the listed Oregon URLs, even if the secondary metadata says OR.
    for book, gnis in BOOK_IDS.items():
        rows = [r for r in table(SOURCES_FILE) if r["book"] == book]
        actual = [json.loads(line) for path in sorted((OUT/book).glob("*.jsonl"))
                  for line in path.open()]
        primary = {r["source"]: r for r in actual if r["kind"] != "section_candidate"}
        manifest = json.loads((OUT/book/"manifest.json").read_text())
        if (len(rows) != (len(TITLES) if book == "CityLakeside" else 158) or
                len(primary) != len(rows) or manifest["sources"] != {
                r["source"]: r["sha256"] for r in rows if r["kind"] != "link"}):
            raise ValueError("Unexpected issuer or file count for " + book)
        expected, index = [], []
        for r in rows:
            _, url = paths(r)
            doc = primary[url]
            if (r["source"] != url or sha(doc["text"].encode()) != r["text_sha256"] or
                    (doc["citation"], doc["heading"], doc["kind"]) !=
                    (r["citation"], r["title"], r["kind"])):
                raise ValueError(url)
            if int(r["characters"]) != (0 if doc["kind"] == "link" else len(doc["text"])):
                raise ValueError("Unexpected character count for " + url)
            if doc["kind"] == "pdf":
                if int(r["pages"]) < 1 + doc["text"].count("\f"):
                    raise ValueError("Check PDF pages for " + url)
            elif r["pages"]:
                raise ValueError(url)
            expected.append(doc)
            index.append((gnis, r["document"], doc["citation"], doc["kind"], url))
            for part in ranges(book, doc):
                expected.append(part)
                index.append((gnis, r["document"] + "/" + part["citation"],
                              part["citation"], part["kind"], url))
        found = [(r["gnis"], r["document"], r["citation"], r["kind"], r["location"])
                 for r in table(INVENTORY) if r["book"] == book]
        if actual != sorted(expected, key=lambda d: d["citation"]) or found != index:
            raise ValueError(f"Check indexed ranges for {book}")


def identity():
    """Reject same-name municipality declarations from another US state."""
    states = ("Alabama|Alaska|Arizona|Arkansas|California|Colorado|Connecticut|Delaware|Florida|"
              "Georgia|Hawaii|Idaho|Illinois|Indiana|Iowa|Kansas|Kentucky|Louisiana|Maine|Maryland|"
              "Massachusetts|Michigan|Minnesota|Mississippi|Missouri|Montana|Nebraska|Nevada|"
              "New Hampshire|New Jersey|New Mexico|New York|North Carolina|North Dakota|Ohio|"
              "Oklahoma|Pennsylvania|Rhode Island|South Carolina|South Dakota|Tennessee|Texas|"
              "Utah|Vermont|Virginia|Washington|West Virginia|Wisconsin|Wyoming")
    for r in table(AUDIT / "jurisdictions.csv"):
        book = r["codeBook"]
        if not book:
            continue
        place = re.escape(r["name"])
        other = re.compile(r"\b" + place + r",\s*(?:State of\s+)?(" + states +
                           r")\b(?!\s+(?:County\b|Country,\s*Oregon\b))", re.I)
        for path in sorted((OUT/book).glob("*.jsonl")):
            with path.open() as f:
                for line in f:
                    item = json.loads(line)
                    match = other.search(item["text"])
                    if match:
                        raise ValueError((book, item["citation"], match[0], item["source"]))


if __name__ == "__main__":
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument("--rebuild", action="store_true")
    p.add_argument("--prepare", action="store_true")
    args = p.parse_args()
    if args.prepare:
        prepare()
        raise SystemExit
    if args.rebuild:
        with INVENTORY.open() as f:
            data = [r for r in csv.reader(f) if r[0] not in BOOK_IDS]
        with INVENTORY.open("w", newline="") as f:
            writer = csv.writer(f, lineterminator="\n")
            writer.writerows(data)
            publish(writer)
        gaps = AUDIT / "city-code-gaps.csv"
        with gaps.open() as f:
            data = [r for r in csv.reader(f) if r[0] not in BOOK_IDS]
        with gaps.open("w", newline="") as f:
            csv.writer(f, lineterminator="\n").writerows(data)
    verify()
    identity()
