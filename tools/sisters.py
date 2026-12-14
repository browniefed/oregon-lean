"""Build Sisters from the city's linked eCode360 edition, and verify it offline."""
import csv
import hashlib
import io
import json
import re
from collections import Counter
from pathlib import Path

from generate import BOOKS, OUT, SOURCES, clean, generate, record

BOOK = "CitySisters"
GNIS = "2411907"
BASE = "https://ecode360.com/"
REGISTER = Path("audit/sisters-sections.csv")
CACHE = Path(".sources/sisters")
FIELDS = "title chapter chapter_url citation heading source kind text_sha256 media".split()
# SI4643 through June 10, 2026. Include the preamble, guide and dispositions.
TITLE_COUNTS = dict(zip(map(str, range(1, 17)),
                        [45, 146, 76, 14, 93, 13, 1, 83, 39, 43, 8, 62, 101, 1, 106, 2]),
                    CHA=48, DC=279)


def digest(text):
    return hashlib.sha256(text.encode()).hexdigest()


def page(key):
    data = json.loads((CACHE / f"{key}.json").read_text())
    if (not data["title"].endswith(" - City of Sisters, OR")
            or data["url"] != BASE + key.removeprefix("extra")):
        raise ValueError("Wrong publisher page " + key)
    return data


def section(title, chapter, url, guid, key, heading, body, media=()):
    history = (re.search(r"\b(Reserved|Intentionally deleted)\b", heading, re.I)
               or re.match(r"^\(?Repealed by Ord\.", body))
    if not body.strip() and not history:
        raise ValueError(f"Check empty body {guid} {heading}")
    kind = "history" if history and len(body) < 300 else "text"
    entry = record(key, heading, BASE + guid, heading + "\n" + body, kind)
    row = dict(title=title, chapter=chapter, chapter_url=url, citation=key,
               heading=entry["heading"], source=entry["source"], kind=kind,
               text_sha256=digest(entry["text"]),
               media=" ".join(dict.fromkeys(u for u in media if ".SM." not in u)))
    return row, entry


def walk(title, guid):
    doc = page(guid)
    chapter = doc["title"].split(" - City of Sisters, OR")[0]
    rows = doc["rows"]
    if not rows:
        if guid == "51438732":
            intro = page("extra" + guid)
            yield section(title, chapter, doc["url"], guid, "Development Code 1.1",
                          chapter, intro["text"])
            return
        # Repealed chapters have a disposition in place of a section list.
        if not doc["other"] or not doc["other"][0][1].startswith("(Repealed by Ord."):
            raise ValueError("Check empty chapter " + guid)
        yield section(title, chapter, doc["url"], guid, chapter.split(":")[0],
                      chapter, doc["other"][0][1])
        return
    if [r["id"] for r in rows if r["type"] == "section"] != doc["sections"]:
        raise ValueError("Contents and displayed sections disagree at " + guid)
    for r in rows:
        if r["type"] in ("article", "subarticle"):
            if "(RESERVED)" in r["title"].upper():
                yield section(title, r["title"], doc["url"], r["id"], r["title"].split(":")[0],
                              r["title"], "")
            else:
                yield from walk(title, r["id"])
            continue
        if r["type"] != "section":
            raise ValueError(r["title"])
        heading = clean(r["title"])
        key = heading.partition(":")[0].removeprefix("§ ").replace("Section ", "Charter ")
        yield section(title, chapter, doc["url"], r["id"], key, heading, r["text"], r["media"])


def captured():
    titles = json.loads((CACHE / "titles.json").read_text())
    if [t[1].split(":")[0] for t in titles] != [
        "Title CHA", *(f"Title {n}" for n in range(1, 17)), "Title SR", "Title CRT", "Title OL", "Title DC"
    ]:
        raise ValueError("Review changed SI4643 contents")
    for guid, name, _ in titles:
        title = name.split(":")[0].split()[1]
        if title in {"SR", "CRT", "OL"}:
            continue  # Editorial indexes.
        if title in {"7", "14"}:
            yield section(title, name, BASE + guid, guid, "Title " + title, name, "")
            continue
        if title == "CHA":
            preamble = page("extra" + guid)
            yield section(title, "Preamble", preamble["url"], guid, "Charter Preamble",
                          "Charter Preamble", preamble["text"])
        yield from walk(title, guid)


def inventory(row):
    return [BOOK, GNIS, "", row["source"].split("/")[-1], row["citation"], row["kind"], row["source"]]


def publish(writer):
    pairs = list(captured())
    validate(pairs)
    with REGISTER.open("w") as f:
        w = csv.DictWriter(f, fieldnames=FIELDS, lineterminator="\n")
        w.writeheader()
        w.writerows(r for r, _ in pairs)

    def build():
        for row, entry in pairs:
            SOURCES[row["source"]] = row["text_sha256"]
            writer.writerow(inventory(row))
            yield entry

    BOOKS[BOOK] = build
    generate(BOOK)


def validate(pairs):
    if Counter(r["title"] for r, _ in pairs) != TITLE_COUNTS:
        raise ValueError("Review Sisters title counts against the publisher")
    seen = set()
    urls = set()
    for r, entry in pairs:
        key, url = r["citation"], r["source"]
        title = r["title"]
        if title == "CHA":
            valid = re.fullmatch(r"Charter (?:Preamble|\d+)", key)
        elif title == "DC":
            valid = key == "Development Code 1.1" or re.fullmatch(r"[1-6]\.\d+\.\d+", key)
        elif key.startswith(("Chapter ", "Title ")):
            valid = r["kind"] == "history" and (
                key == "Title " + title or key.startswith("Chapter " + title + "."))
        else:
            valid = re.fullmatch(r"\d+\.\d+\.\d+", key) and key.startswith(title + ".")
        if (not valid or key in seen or url in urls
                or any(not u.startswith(BASE + "attachment/339188/SI4643-") for u in r["media"].split())
                or not all(re.fullmatch(r"https://ecode360\.com/\d+", u) for u in (url, r["chapter_url"]))
                or any(r[k] != entry[k] for k in ("citation", "heading", "source", "kind"))
                or digest(entry["text"]) != r["text_sha256"]):
            raise ValueError(f"Review Sisters {key} at {url}")
        seen.add(key)
        urls.add(url)
    charter = next(e for r, e in pairs if r["citation"] == "Charter 2")
    if (charter["source"] != BASE + "51442667"
            or "city of Sisters, Deschutes County, Oregon" not in charter["text"]):
        raise ValueError("Check Oregon issuer and charter edition")


def verify():
    with REGISTER.open() as f:
        rows = list(csv.DictReader(f))
    folder = OUT / BOOK
    entries = [json.loads(line) for path in sorted(folder.glob("*.jsonl"))
               for line in path.read_text().split("\n") if line]
    with open("audit/city-code-index.csv") as f:
        actual = [r for r in csv.reader(f) if r[0] == BOOK]
    manifest = json.loads((folder / "manifest.json").read_text())
    if (len(entries) != len(rows) or actual != [inventory(r) for r in rows]
            or manifest["sources"] != {r["source"]: r["text_sha256"] for r in rows}):
        raise ValueError("Reconcile Sisters register, book and inventory")
    validate(list(zip(sorted(rows, key=lambda r: r["citation"]), entries)))
    if Path("audit/sisters-unmatched.csv").read_bytes() != unmatched():
        raise ValueError("Rebuild the Sisters reference review")


def unmatched():
    """Keep every original occurrence, including references to a former edition."""
    output = io.StringIO()
    records = {}
    for path in (OUT / BOOK).glob("*.jsonl"):
        with path.open() as f:
            records.update((d["citation"], d) for d in map(json.loads, f))
    with open("audit/unmatched.csv") as f:
        reader = csv.DictReader(f)
        w = csv.DictWriter(output, ["review", *reader.fieldnames], lineterminator="\n")
        w.writeheader()
        for r in reader:
            if r["book"] != BOOK:
                continue
            entry = records[r["source"]]
            text, pos = entry["text"], int(r["record_offset"])
            if entry["source"] != r["source_url"] or not text.startswith(r["as_printed"], pos):
                raise ValueError(r)
            before = text[:pos]
            if re.search(r"Code 2002\s+§+\s*(?:[\d.]+,\s*)*$", before):
                label = "code_2002"
            elif re.search(r"\bTables?\s+$", before, re.I):
                label = "table_reference"
            else:
                label = "review"
            w.writerow(dict(review=label, **r))
    return output.getvalue().encode()
