"""Build or verify the Oregon city supplement from versioned sources, offline."""
import argparse
import csv
import hashlib
import io
import json
import re
from collections import defaultdict
from pathlib import Path
from urllib.parse import urlsplit

ROOT = Path(__file__).resolve().parents[1]
DATA = ROOT / "Metro/Expansion"
AUDIT = ROOT / "audit"
TOOLS = ROOT / "tools"
CHARTERS = {"Greenhorn"}
BOOKS = {"Donald", "Gold Beach", "Lafayette", "Stayton", "Vale", "Reedsport", "Woodburn"}
# An anchor is a lead. It may be a contents line, repeated header or OCR artifact.
NUMBER = r"[0-9]{1,3}(?:[.-][0-9]{1,4}){1,4}[A-Za-z]?"
HEADING = re.compile(
    rf"(?im)^[ \t\xa0]*(?:(?:§|sec(?:tion)?\.?)[ \t\xa0]*({NUMBER}|[0-9]{{1,3}}[A-Za-z]?)|"
    rf"({NUMBER}))(?=\.?[ \t\r\n\xa0]|$)"
)
REFERENCE = re.compile(
    rf"(?i)(?<!\w)(?:§{{1,2}}|sections?|sec\.|chapters?|ch\.)[ \t\xa0]+({NUMBER})"
    rf"(?!\w|[.-]\d)|(?<![.\w-])(\d{{1,3}}\.\d{{1,3}}\.\d{{1,4}}[A-Za-z]?)(?!\w|[.-]\d)"
)
EXTERNAL = re.compile(r"(?i)\b(?:ORS|OAR|USC|CFR|Oregon Revised Statutes|Oregon Administrative Rules)\s*$")


def csvrows(path):
    with path.open(newline="") as f:
        return list(csv.DictReader(f))


def csvtext(header, rows):
    output = io.StringIO()
    writer = csv.writer(output, lineterminator="\n")
    writer.writerow(header.split())
    writer.writerows(rows)
    return output.getvalue()


def compact(obj):
    return json.dumps(obj, ensure_ascii=False, separators=(",", ":"))


def stored(city, selection):
    """Require exactly one original edition for every reused document."""
    by_key = defaultdict(list)
    for book in ("publication_book", "archive_book"):
        if not city[book] or not any((kind == "planning_archive") == (book == "archive_book")
                                     for _, kind in selection):
            continue
        for part in sorted((ROOT / "Portland/Corpus" / city[book]).glob("*.jsonl")):
            with part.open() as f:
                for line in f:
                    d = json.loads(line)
                    key = d["citation"], d["kind"]
                    if key in selection:
                        by_key[key].append(d)
    for key in sorted(selection):
        if len(by_key[key]) != 1:
            raise ValueError((city["city"], key, len(by_key[key])))
        yield by_key[key][0]


def anchors(d):
    t = d["text"]
    if "instrument" in d:
        yield d["instrument"], 0, len(t)
    if "instruments" in d:
        for part in d["instruments"]:
            a, b = int(part["start"]), int(part["stop"])
            yield part["number"], a, b
            if part["sections"] == "1":
                for n, left, right in anchors(dict(text=t[a:b], kind=d["kind"], citation="", source="")):
                    yield n, a + left, a + right
        return
    if d["kind"] == "web_section":
        yield d["number"], 0, len(t)
        return
    # The filing contains the adopted instrument after the cover sheets.
    if d["citation"] == "UO 1794/15467":
        yield "Ordinance 45", t.index("ORDINANCE NO. 45"), len(t)
        return
    # This archive combines a plan, ordinances and other material. Bound
    # extraction to the zoning and subdivision enactments in the packet.
    if d["citation"] == "UO 1794/9085":
        for start, end in [
            ("ARTICLE 1. INTRODUCTORY PROVISIONS\n1.10 Title.", "day Of~<>r-"),
            ("Ordinance No. 18\nCity of Ukiah. Oregon\nSECTION 1.", "OROINANCE NO.~\nCITY OF UKIAH"),
            ("MOBILE HOME PARK QROINANCE\nSECTION I.", "PPROVED AND ADOPTED by the Ukiah City Council"),
        ]:
            a = t.index(start)
            for number, left, right in anchors({**d, "citation": "", "text": t[a:t.index(end, a)]}):
                yield number, a+left, a+right
        return
    # Coburg's code uses Roman article numbers including subdivision X.II.
    # Keep the two editions and repeated labels separate.
    if d["source"].endswith("/media/8161") or d["citation"] == "UO 1794/2868":
        articles = list(re.finditer(r"(?im)^ *ARTICLE +([IVX]+(?:\.[IVX]+)?)(?=[:. \r\n])", t))
        for i, article in enumerate(articles):
            end = articles[i+1].start() if i+1 < len(articles) else len(t)
            if end - article.start() > 150:
                yield "Article " + article[1].upper(), article.start(), end
    matches = list(HEADING.finditer(t))
    for i, m in enumerate(matches):
        number = m[1] or m[2]
        stop = matches[i + 1].start() if i + 1 < len(matches) else len(t)
        tail = t[m.end():stop].strip()
        if len(tail) < 28 or not re.search(r"[a-zA-Z]{3}", tail) or re.search(r"\.{4,}", tail[:80]):
            continue
        # Exclude bare decimal quantities, dates, and common table rows.
        if m[2] and (not re.match(r"[. \t\r\n\xa0]*[A-Za-z]", t[m.end():stop])
                     or re.fullmatch(r"\d{1,2}-\d{1,2}-\d{2,4}", number)):
            continue
        yield number, m.start(), stop


def references(d):
    t = d["text"]
    if "instruments" in d:
        for part in d["instruments"]:
            a, b = int(part["start"]), int(part["stop"])
            for n, start, context in references({"text": t[a:b]}):
                yield n, a + start, context
        return
    for m in REFERENCE.finditer(t):
        if EXTERNAL.search(t[max(0, m.start()-40):m.start()]):
            continue
        number = m[1] or m[2]
        line_start = t.rfind("\n", 0, m.start()) + 1
        if not t[line_start:m.start()].strip() and HEADING.match(t, line_start):
            continue
        if d.get("number") == number and m.start() < 15:
            continue
        yield number, m.start(), " ".join(t[max(0, m.start()-70):m.end()+70].split())


def select_instruments(doc, parts):
    """Bound both indexing and reference review to checked slices of an archive."""
    previous = 0
    for part in parts:
        a, b = int(part["start"]), int(part["stop"])
        if (not previous <= a < b <= len(doc["text"]) or part["sections"] not in {"0", "1"}
                or doc["kind"] != "planning_archive" or doc["citation"] != part["document"]
                or hashlib.sha256(doc["text"][a:b].encode()).hexdigest() != part["sha256"]):
            raise ValueError(("Invalid archived instrument", part))
        previous = b
    doc["instruments"] = parts


def prior_code_leads(docs, review):
    """Keep legacy numbers separate from the current section namespace."""
    table = csvrows(TOOLS / "mount-angel-1993.csv")
    lookup = {r["prior"]: r["disposition"] for r in table}
    if len(lookup) != len(table) or len(table) != 304:
        raise ValueError("Check Mount Angel's 1993 cross-reference table")
    texts = {d["citation"]: d["text"] for d in docs}
    for city, key, url, prior, offset, reason, _, _ in review:
        before = texts[key][max(0, offset - 40):offset]
        if reason == "unmatched" and prior in lookup and before.endswith("1993 Code, "):
            yield [city, key, url, offset, prior, lookup[prior], "https://ecode360.com/43325391"]


def build():
    from city_books import add_book, catalog
    books = {}
    cities = {r["city"]: r for r in csvrows(AUDIT / "cities.csv")}
    target = csvrows(TOOLS / "expansion-cities.csv")
    names = {r["city"] for r in target}
    missing = {k for k, v in cities.items() if not v["code_book"]}
    followup = {r["city"] for r in target if r["group"] == "6"}
    if (len(target) != len(names) or len(names - followup) != 80 or len(followup) != 20
            or not names <= missing or len(missing) != 109):
        raise ValueError("Check the original gap inventory and acquisition cohort")
    reuse = defaultdict(set)
    for row in csvrows(TOOLS / "expansion-reuse.csv"):
        # Haines hosts the Baker County nuisance ordinance on its homepage.
        if row["city"] == "Haines" and row["citation"] == "Publication 022ca433d20878e0":
            raise ValueError("Baker County ordinance is outside the Haines city scope")
        key = row["citation"], row["kind"]
        if row["city"] not in names or key in reuse[row["city"]]:
            raise ValueError(row)
        reuse[row["city"]].add(key)
    instruments = defaultdict(list)
    for part in csvrows(TOOLS / "expansion-instruments.csv"):
        if part["city"] not in followup:
            raise ValueError(part)
        instruments[part["city"], part["document"]].append(part)
        reuse[part["city"]].add((part["document"], "planning_archive"))
    files, summary, sources, review, lean, citations = {}, [], [], [], [], []
    crosswalk = []
    used = set()
    observed = set()
    expected = csvrows(TOOLS / "expansion-contents.csv")
    if len({(e["city"], e["number"]) for e in expected}) != len(expected):
        raise ValueError("Duplicate publisher contents entry")
    if len({e["city"] for e in expected}) != 8 or any(e["city"] not in names for e in expected):
        raise ValueError("Check municipal.codes contents inventory")
    for row in sorted(target, key=lambda r: r["city"]):
        name = row["city"]
        city = cities[name]
        slug = city["slug"]
        path = DATA / "Sources" / (slug+".jsonl")
        fresh = []
        if path.exists():
            used.add(path)
            with path.open() as f:
                for line in f:
                    d = json.loads(line)
                    if line != compact(d)+"\n" or not line.startswith('{"citation":'):
                        raise ValueError(path)
                    fresh.append(d)
        saved = list(stored(city, reuse[name]))
        for d in saved:
            if (name, d["citation"]) in instruments:
                select_instruments(d, instruments[name, d["citation"]])
        docs = fresh + saved
        if not docs or len(set(d["citation"] for d in docs)) != len(docs):
            raise ValueError(f"Missing or ambiguous documents for {name}")
        if fresh != sorted(fresh, key=lambda r: r["citation"]):
            raise ValueError(f"Unsorted documents for {name}")
        hits, segments = defaultdict(list), []
        for d in docs:
            t, key, kind = d["text"], d["citation"], d["kind"]
            if (not t.strip() or (kind != "web_section" and len(t.strip()) < 120)) or urlsplit(d["source"]).scheme not in ("https", "http"):
                raise ValueError((name, key, d["source"]))
            if "pages" in d and len(t.split("\n\f\n")) != d["pages"]:
                raise ValueError((name, key, "page count"))
            if kind == "web_section":
                if name == "Mount Angel":
                    if not re.fullmatch(r"https://ecode360.com/[0-9]+", d["source"]) or (
                            name, d["number"]) in observed:
                        raise ValueError(("Invalid Mount Angel section", key))
                elif urlsplit(d["source"]).hostname != slug.replace("-", "") + ".municipal.codes":
                    raise ValueError(f"Wrong city publisher for {name} {key}")
                observed.add((name, d["number"]))
            for number, start, stop in anchors(d):
                if not (number and 0 <= start < stop <= len(t)):
                    raise ValueError((name, key, number, start, stop))
                hits[number].append(key)
                segments.append(dict(number=number, document=key, kind=kind, start=start, stop=stop))
            sources.append([name, slug, key, kind, d["heading"], d["source"], len(t),
                            hashlib.sha256(t.encode()).hexdigest(), d.get("sourceSha256", ""),
                            d.get("pages", ""), len(d.get("scanPages", [])), len(d.get("shortPages", []))])
        before = len(review)
        for d in docs:
            for number, start, context in references(d):
                matches = len(hits[number])
                if matches != 1:
                    review.append([name, d["citation"], d["source"], number, start,
                                   "ambiguous" if matches else "unmatched", matches, context])
        if name == "Mount Angel":
            crosswalk.extend(prior_code_leads(docs, review[before:]))
        segments.sort(key=lambda r: (r["number"], r["document"], r["start"]))
        add_book(files, books, slug, docs, segments)
        idx = DATA / "Index" / (slug+".jsonl")
        files[idx] = "".join(compact(r)+"\n" for r in segments)
        citations.extend([name, r["number"], r["document"], r["start"], r["stop"]] for r in segments)
        scope = ("charter_only" if name in CHARTERS else
                 "historical_only" if all(d["kind"] == "planning_archive" for d in docs) else
                 "compilation" if name in BOOKS else "partial")
        summary.append([name, slug, row["group"], scope, len(fresh), len(saved), len(segments),
                        sum(len(d["text"]) for d in docs), len(review)-before, docs[0]["citation"], docs[0]["source"]])
        chunk = ""
        if fresh:
            chunk = ('⟨"'+fresh[0]["citation"]+'", "'+fresh[-1]["citation"]+'", '+str(len(fresh))+
                     ', include_str "Sources/'+slug+'.jsonl"⟩')
        ids = compact("|".join(d["citation"] for d in docs))
        lean.append('  (⟨"'+slug+'", ⟨"Expansion/'+slug+'", #['+chunk+']⟩, '+
                    '('+ids+'.splitOn "|").toArray, include_str "Index/'+slug+'.jsonl"⟩ : City)')
    if used != set((DATA / "Sources").glob("*.jsonl")):
        raise ValueError("Unregistered source files")
    # Lake may reuse a compiled include_str when only its input changed.
    # Bind the generated Lean module to both the raw text and the offsets.
    digest = hashlib.sha256()
    for path in sorted(used):
        digest.update(path.read_bytes())
    for data in files.values():
        digest.update(data.encode())
    files[DATA / "Data.lean"] = f"-- Embedded files SHA-256 {digest.hexdigest()}\n" + '''-- Generated by tools/expansion.py from the acquisition inventory.
import Portland.Corpus.Model

namespace Metro.Expansion
open Portland.Corpus

structure City where
  slug : String
  captures : Book
  documents : Array String
  index : String

def cities : Array City := #[
''' + ",\n".join(lean) + "\n]\nend Metro.Expansion\n"
    files[AUDIT / "mount-angel-crosswalk.csv"] = csvtext(
        "city document source offset prior disposition table_url", crosswalk)
    files[AUDIT / "expansion.csv"] = csvtext(
        "city slug group scope captured reused candidates characters review_count example source", summary)
    files[AUDIT / "expansion-sources.csv"] = csvtext(
        "city slug document kind heading source characters text_sha256 file_sha256 pages scan_pages short_pages", sources)
    files[AUDIT / "expansion-sections.csv"] = csvtext("city number document start stop", citations)
    for status in ("unmatched", "ambiguous"):
        files[AUDIT / f"expansion-{status}.csv"] = csvtext(
            "city document source target offset reason candidates context",
            [r for r in review if r[5] == status])
    files[AUDIT / "expansion-web-gaps.csv"] = csvtext(
        "city number url", [[e["city"], e["number"], e["url"]] for e in expected
                            if (e["city"], e["number"]) not in observed])
    files[AUDIT / "expansion-remaining.csv"] = csvtext(
        "city slug profile website directory_code", [[name] + [cities[name][k] for k in
            ("slug", "profile", "website", "directory_code")] for name in sorted(missing - names)])
    catalog(files, books, cities, summary)
    return files


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--check", action="store_true")
    args = parser.parse_args()
    for path, contents in build().items():
        if args.check:
            if not path.exists() or path.read_bytes() != contents.encode():
                raise SystemExit(f"Stale or missing output {path}")
        elif not path.exists() or path.read_bytes() != contents.encode():
            path.parent.mkdir(parents=True, exist_ok=True)
            path.write_text(contents)
    print("Verified city supplement" if args.check else "Built city supplement")
