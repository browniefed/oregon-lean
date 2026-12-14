"""Cross-check Oregon city identifiers, source routing and published text offline."""
import argparse
import csv
import hashlib
import io
import json
import re
from collections import Counter
from pathlib import Path
from urllib.parse import urlsplit

from city_browser import quarantine

AUDIT = Path("audit")
ROSTER = AUDIT / "oregon-places.csv"
COVERAGE = AUDIT / "city-identity.csv"
BOOKS = AUDIT / "city-book-identity.csv"
FLAGS = Path("supplements/locus/review/city-identity-flags.csv")
OREGON = re.compile(r"\b(?:Oregon|OR\s+97\d{3}|ORS|O\.R\.S\.)\b", re.I)
# A clipped provision may omit the place line. Check the full source, or
# retain the gap for explicit publisher review. These are never coverage claims.
PARENT_BOOKS = {
    "Greenhorn": ("source", "Expansion 27edd496e50ac360"),
    "Long Creek": ("archive", "UO 1794/9157"),
    "Monument": ("archive", "UO 1794/15012"),
    "Mosier": ("publication", "Publication 07418b882b71536a"),
}
PUBLISHER_REVIEW = {"Sisters", "Nehalem"}


def read(path):
    with path.open(encoding="utf-8", newline="") as f:
        yield from csv.DictReader(f)


def pack(fields, records):
    f = io.StringIO()
    w = csv.writer(f, lineterminator="\n")
    w.writerow(fields.split())
    w.writerows(records)
    return f.getvalue().encode()


def reference():
    """Recreate the independent reference from the original two government files."""
    from city_sources import CACHE, ROOT, norm

    src = ROOT / "state"
    state = json.loads(src.read_text())["d"]["results"]
    profiles = {norm(r["Title"]): r["City"]["Url"] for r in state}
    with (CACHE / "metro/gaz").open() as f:
        places = [r for r in csv.DictReader(f, delimiter="|") if r["LSAD"] in ("25", "43")]
    result = []
    for r in places:
        name = norm(re.sub(" (city|town)$", "", r["NAME"]))
        result.append([name, r["USPS"], r["GEOID"], r["ANSICODE"].lstrip("0"), profiles[name]])
    if len(profiles) != len(result) or len(result) != 241:
        raise ValueError("Reconcile Oregon Blue Book and Census places")
    return pack("city state geoid gnis profile", sorted(result))


def identities():
    official = {r["city"]: r for r in read(ROSTER)}
    cities = list(read(AUDIT / "cities.csv"))
    if len(official) != 241 or len(cities) != 241:
        raise ValueError("Check Oregon roster size")
    for key in ("city", "slug", "gnis", "profile"):
        if len({r[key] for r in cities}) != len(cities):
            raise ValueError("Duplicate city " + key)
    for r in cities:
        place = official[r["city"]]
        if (place["state"] != "OR" or not re.fullmatch("41[0-9]{5}", place["geoid"])
                or (place["gnis"], place["profile"]) != (r["gnis"], r["profile"])
                or not r["profile"].startswith("https://sos.oregon.gov/blue-book/government/Pages/")
                or r["slug"] != re.sub("[^a-z0-9]+", "-", r["city"].lower()).strip("-")):
            raise ValueError("Check Oregon place " + r["city"])
        for field in ("website", "directory_code"):
            if quarantine(r["city"], r[field]):
                raise ValueError("Wrong city URL " + r[field])
        r["geoid"] = place["geoid"]
    if len({r["geoid"] for r in cities}) != len(cities):
        raise ValueError("Duplicate Oregon GEOID")
    books = {r["code_book"]: r["gnis"] for r in cities if r["code_book"]}
    for filename in ("municipal-index.csv", "city-code-index.csv"):
        for d in read(AUDIT / filename):
            if books[d["book"]] != d["gnis"]:
                raise ValueError("Wrong GNIS for " + d["book"])
    geoids = {"city/" + r["slug"]: r["geoid"] for r in cities}
    for d in read(Path("supplements/locus/sections.csv")):
        if d["place"].startswith("city/") and d["geoid"] != geoids[d["place"]]:
            raise ValueError("Wrong LOCUS GEOID " + d["place"])
    return cities


def groups(city, coverage, locus):
    slug, code = city["slug"], city["code_book"]
    if code and coverage["book"] != code:
        raise ValueError("Core book mismatch for " + slug)
    if not code and coverage["book"]:
        if coverage["book"] != "CitySupplement/" + slug:
            raise ValueError("Supplement book mismatch for " + slug)
        yield "expansion", coverage["book"], [Path("Metro/Expansion/Books", slug + ".jsonl")]
    for kind in ("code", "publication", "archive", "transport"):
        book = city[kind + "_book"]
        if book:
            yield kind, book, sorted(Path("Portland/Corpus", book).glob("*.jsonl"))
    extra = {"CityCode": ["Charter", "Zoning", "ZoningSections", "PolicyIndex", "PolicyDocuments"],
             "Gresham": ["GreshamSections"]}
    for book in extra.get(code, []):
        yield "related", book, sorted(Path("Portland/Corpus", book).glob("*.jsonl"))
    for kind, path in [("source", Path("Metro/Expansion/Sources", slug + ".jsonl")),
                       ("recovery", Path("Metro/Recovered", code + ".jsonl"))]:
        if path.is_file():
            yield kind, str(path.with_suffix("")), [path]
    if locus:
        yield "locus", locus, sorted(Path("supplements/locus/LocusOR", locus).glob("*.jsonl"))


def markers(name):
    city = re.escape(name).replace(r"Mount\ ", r"(?:Mount|Mt\.?)\s+").replace(r"\ ", r"\s+")
    # Match the full place. A mention of Shady Cove gives no evidence for Cove.
    if name == "Cove":
        city = "(?<!Shady )" + city
    return re.compile(r"\b" + city + r"\b", re.I)


def check_source(name, url):
    if quarantine(name, url):
        raise ValueError((name, url))
    parts = urlsplit(url)
    if name == "Unity" and parts.hostname == "www.bakercountyor.gov" and not parts.path.startswith("/planning/unity/"):
        raise ValueError("County publication filed as Unity law")
    if name == "Haines" and parts.path.endswith("ordinance_no_2019-02_nuisance_ordinance-baker_county.pdf"):
        raise ValueError("County publication filed as Haines law")


def scan(city, kind, book, paths, flags):
    name = city["city"]
    pattern = markers(name)
    counts = Counter()
    digest = hashlib.sha256()
    texts = []
    first = best = ""
    for path in paths:
        with path.open(encoding="utf-8") as f:
            for i, row in enumerate(map(json.loads, f), 1):
                url, text = row["source"], row["text"]
                check_source(name, url)
                digest.update((url + "\0" + text + "\0").encode())
                if kind in ("code", "expansion"):
                    texts.append(hashlib.sha256(text.encode()).digest())
                counts["records"] += 1
                if row["kind"] in {"link", "heading", "missing_body"}:
                    continue
                counts["text"] += 1
                named, state = bool(pattern.search(text)), bool(OREGON.search(text))
                counts["named"] += named
                counts["state"] += state
                counts["both"] += named and state
                if named and not first:
                    first = f"{path}:{i}"
                if named and state and not best:
                    best = f"{path}:{i}"
                if kind == "locus" and name == "Hillsboro":
                    m = re.search(r"Hillsboro, (?:NC|MD)\b|State of New Hampshire", text, re.I)
                    if m:
                        flags.append([name, row["citation"], m[0], f"{path}:{i}", url])
    if not counts["records"]:
        raise ValueError("Empty city book " + book)
    if kind in ("code", "expansion", "locus") and not counts["named"]:
        raise ValueError(f"No city name in {name} {book}")
    fingerprint = hashlib.sha256(b"".join(sorted(texts))).hexdigest() if texts else ""
    return fingerprint, [name, kind, book, *[counts[k] for k in ("records", "text", "named", "state", "both")],
            best or first, digest.hexdigest()]


def document(paths, key):
    found = []
    for path in paths:
        with path.open(encoding="utf-8") as f:
            for i, d in enumerate(map(json.loads, f), 1):
                if d["citation"] == key:
                    found.append((path, i, d))
    result, = found
    return result


def outputs():
    cities = identities()
    coverage = {r["city"]: r for r in read(AUDIT / "city-code-coverage.csv")}
    locus = json.loads(Path("supplements/locus/collection.json").read_text())["books"]
    if len(coverage) != len(cities):
        raise ValueError("Recheck city inventory")
    fingerprints, books, results, flags = {}, [], [], []
    for r in cities:
        name, slug = r["city"], r["slug"]
        c = coverage[name]
        if slug != c["slug"]:
            raise ValueError(name)
        primary = None
        for kind, book, paths in groups(r, c, locus.get("city/" + slug)):
            fingerprint, data = scan(r, kind, book, paths, flags)
            books.append(data)
            if kind in ("code", "expansion"):
                if fingerprint in fingerprints:
                    raise ValueError(f"Identical city text for {name} and {fingerprints[fingerprint]}")
                fingerprints[fingerprint] = name
                primary = data
        if not primary:
            result = "no_code"
        elif primary[7]:
            result = "name_and_oregon_marker"
        else:
            result = "publisher_review"
        sample = primary[8] if primary else ""
        if primary and not primary[7]:
            if name in PARENT_BOOKS:
                typ, key = PARENT_BOOKS[name]
                paths, = [paths for kind, _, paths in groups(r, c, None) if kind == typ]
                p, i, d = document(paths, key)
                if not markers(name).search(d["text"]) or not OREGON.search(d["text"]):
                    raise ValueError("Recheck source for " + name)
                sample = f"{p}:{i}"
                result = "parent_document"
            elif name not in PUBLISHER_REVIEW:
                raise ValueError("Check missing Oregon evidence for " + name)
        results.append([name, r["gnis"], r["geoid"], r["profile"], c["book"], c["scope"],
                        result, sample])
    yield COVERAGE, pack("city gnis geoid profile book scope evidence sample", results)
    yield BOOKS, pack("city collection book records text_records city_mentions oregon_markers both sample ordered_source_text_sha256", books)
    yield FLAGS, pack("city citation printed_marker record source", flags)


def verify(check=True):
    for path, value in outputs():
        if check:
            if not path.exists() or value != path.read_bytes():
                raise ValueError("Review changed city identity evidence in " + str(path))
        else:
            path.write_bytes(value)


if __name__ == "__main__":
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument("--check", action="store_true")
    p.add_argument("--reference", action="store_true")
    args = p.parse_args()
    if args.reference:
        data = reference()
        if args.check:
            if ROSTER.read_bytes() != data:
                raise ValueError("Check Blue Book or Census source changes")
        else:
            ROSTER.write_bytes(data)
    verify(args.check)
