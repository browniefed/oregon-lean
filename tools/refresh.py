"""Create review candidates in dist. Never publish or edit the checked-in corpus."""

import argparse
import csv
import hashlib
import json
import re
import shutil
import tempfile
import time
from collections import Counter, defaultdict
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path

import generate
import requests
from fetch import CITY, FORMER, LEG, ors_url
from lxml import html
from pdftext import digest

CORPUS = Path("Portland/Corpus")
REVIEW = Path("dist/refresh")
ORS_INDEX = LEG + "/Pages/ORS.aspx"


def chapters():
    sources = json.loads((CORPUS / "Statutes/manifest.json").read_text())["sources"]
    numbers = []
    for url in sources:
        if url == ORS_INDEX:
            continue
        m = re.fullmatch(re.escape(LEG) + r"/ors/ors([0-9]+)([a-z]*)\.html", url)
        if not m:
            raise ValueError(f"Unexpected statute URL {url}")
        ch = str(int(m[1])) + m[2].upper()
        if ors_url(ch) != url:
            raise ValueError(f"Noncanonical chapter {url}")
        numbers.append(ch)
    if ORS_INDEX not in sources or len(set(numbers)) != 689:
        raise ValueError("Review the statutory chapter inventory")
    return numbers


def jobs():
    for name, folder, part in [("code", "code", "all"), ("charter", "articles", "all-articles")]:
        doc = html.parse(str(generate.CACHE / (name + ".index")))
        ids = [
            u.split("/")[-1]
            for u in doc.xpath("//main//a/@href")
            if re.fullmatch("/" + name + r"/\d+", u)
        ]
        if not ids or len(set(ids)) != len(ids):
            raise ValueError(f"Invalid {name} index")
        for i in ids:
            if name == "code" and i == "33":
                continue
            yield f"{folder}/{i}", f"{CITY}/{name}/{i}/{part}"
    yield "ors", ORS_INDEX
    for ch in chapters():
        yield ("extra/" if ch in FORMER else "ors_html/") + ch, ors_url(ch)


def zoning_jobs(cache):
    found = {}
    paths = [cache / "code/33", *sorted((cache / "zoning_html").glob("*s"))]
    if len(paths) != 10:
        raise ValueError("Review the zoning directory")
    for path in paths:
        doc = html.parse(str(path))
        count = 0
        for a in doc.xpath('//main//a[contains(@href,".pdf")]'):
            if not generate.clean(a.text_content()).startswith("33."):
                continue
            href = a.get("href")
            if not re.fullmatch(r"/sites/default/files/[a-zA-Z0-9/_%.()-]+\.pdf", href):
                raise ValueError("Review the zoning PDF URL " + href)
            name = href.split("/")[-1]
            if found.setdefault(name, href) != href:
                raise ValueError("Ambiguous zoning filename")
            count += 1
        if not count and path.name != "10s":
            raise ValueError("No chapters on " + str(path))
    for name, href in sorted(found.items()):
        yield "zoning_pdf/" + name, CITY + href


def download_zoning(pool, cache):
    results = dict([download(("code/33", CITY + "/code/33"))])
    index = html.parse(str(cache / "code/33"))
    directories = sorted(
        {u for u in index.xpath("//main//a/@href") if re.fullmatch("/code/33/[0-9]+s", u)}
    )
    results.update(
        pool.map(download, [("zoning_html/" + u.split("/")[-1], CITY + u) for u in directories])
    )
    results.update(pool.map(download, zoning_jobs(cache)))
    return results


def download(job):
    rel, url = job
    for attempt in range(3):
        time.sleep(0.6 + attempt * 7)
        try:
            r = requests.get(url, timeout=(12, 70), allow_redirects=False)
            if r.status_code < 500:
                break
        except requests.RequestException:
            if attempt == 2:
                raise
    valid = (
        r.content.startswith(b"%PDF-") if rel.endswith(".pdf") else b"<html" in r.content.lower()
    )
    if r.status_code != 200 or len(r.content) < 500 or not valid:
        raise ValueError(f"Incomplete source {url} HTTP {r.status_code}")
    p = generate.CACHE / rel
    p.parent.mkdir(parents=True, exist_ok=True)
    p.write_bytes(r.content)
    print(rel, len(r.content), flush=True)
    return url, digest(p)


def rows(book, root=CORPUS):
    for p in sorted((root / book).glob("*.jsonl")):
        with p.open() as f:
            for l in f:
                yield json.loads(l)


def statutes():
    yield from generate.statutes(chapters())


def validate_statutes(previous, candidate):
    old_text = {r["source"] for r in previous if r["kind"] == "text"}
    new_text = set()
    observed = set()
    for row in candidate:
        if row["kind"] == "text":
            new_text.add(row["source"])
        if row["kind"] in ("text", "history"):
            observed.add(row["source"])
    missing = (old_text - new_text) | ({ors_url(ch) for ch in chapters()} - observed)
    if missing:
        raise ValueError(f"Statute contents missing or replaced by headings in {sorted(missing)}")


def inventory(records):
    inventory = defaultdict(list)
    for row in records:
        sha = hashlib.sha256(json.dumps(row, sort_keys=True).encode()).hexdigest()
        inventory[row["citation"]].append((sha, row["source"]))
    return inventory


def delta(book, before, after):
    for key in sorted(set(before) | set(after)):
        a, b = before.get(key, []), after.get(key, [])
        if sorted(a) != sorted(b):
            yield dict(
                book=book,
                citation=key,
                change="added" if not a else "removed" if not b else "edited",
                before=a,
                after=b,
            )


def references(path):
    with path.open() as f:
        for r in csv.DictReader(f):
            if r["book"] != "lean-us-law":
                yield r


def identity(r):
    return tuple(r[k] for k in ["book", "source", "source_url", "target"])


def baseline():
    src = Path("audit/unmatched.csv")
    summary = json.loads(Path("audit/unmatched-summary.json").read_text())
    shutil.copyfile(src, REVIEW / "baseline.csv")
    if sum(1 for _ in references(REVIEW / "baseline.csv")) != summary["snapshot"]:
        raise ValueError("Rebuild and verify the baseline audit before comparison")


def unmatched_delta(previous, output):
    old = Counter(map(identity, references(previous)))
    new = 0
    with output.open("w") as out:
        with Path("audit/unmatched.csv").open() as f:
            fields = next(csv.reader(f))
        w = csv.DictWriter(out, fieldnames=fields, lineterminator="\n")
        w.writeheader()
        for r in references(Path("audit/unmatched.csv")):
            k = identity(r)
            if old[k]:
                old[k] -= 1
            else:
                w.writerow(r)
                new += 1
    return dict(newUnmatchedOccurrences=new, noLongerObserved=sum(old.values()), humanReview=True)


def report():
    summary = json.loads((REVIEW / "summary.json").read_text())
    summary.update(unmatched_delta(REVIEW / "baseline.csv", REVIEW / "new-unmatched.csv"))
    (REVIEW / "summary.json").write_text(json.dumps(summary, indent=2) + "\n")
    print(summary)


def stage(cache):
    generate.CACHE = cache
    generate.OUT = REVIEW / "candidate/Portland/Corpus"
    with ThreadPoolExecutor(3) as pool:
        inputs = dict(
            pool.map(download, [(s + ".index", CITY + "/" + s) for s in ("code", "charter")])
        )
        inputs.update(pool.map(download, jobs()))
        inputs.update(download_zoning(pool, cache))
    assemble(cache, inputs)


def assemble(cache, inputs):
    Path(".sources/pdftext").mkdir(parents=True, exist_ok=True)
    generate.CACHE = cache
    generate.OUT = REVIEW / "candidate/Portland/Corpus"
    (REVIEW / "inputs.json").write_text(json.dumps(inputs, indent=2) + "\n")
    generate.BOOKS["Statutes"] = statutes
    changes = []
    for book in ["CityCode", "Charter", "Statutes", "Zoning"]:
        generate.generate(book, candidate=True)
        expected = set(json.loads((CORPUS / book / "manifest.json").read_text())["sources"])
        if book == "Zoning":
            published = list(rows(book, generate.OUT))
            if not published or any(
                r["source"] not in inputs or len(r["text"]) < 30 for r in published
            ):
                raise ValueError("Incomplete zoning chapter")
        elif book == "Statutes":
            validate_statutes(rows(book), rows(book, generate.OUT))
        else:
            if not expected.issubset(inputs):
                raise ValueError("Portland directory changed")
            for p in cache.glob("code/*" if book == "CityCode" else "articles/*"):
                if p.name == "33":
                    continue
                doc = html.parse(str(p))
                deleted = (
                    book == "Charter"
                    and p.name in ("6", "14")
                    and "deleted" in " ".join(doc.xpath("//main//text()")).lower()
                )
                if not doc.xpath('//main//h3/a[@rel="bookmark"]') and not deleted:
                    raise ValueError(f"No section headings found in {p}")
        changes.extend(delta(book, inventory(rows(book)), inventory(rows(book, generate.OUT))))
    (REVIEW / "changes.json").write_text(json.dumps(changes, indent=2) + "\n")
    baseline()
    summary = dict(
        downloads=len(inputs),
        statuteChapters=len(chapters()),
        zoningDocuments=len(published),
        changes=Counter(c["change"] for c in changes),
        humanReview=True,
    )
    (REVIEW / "summary.json").write_text(json.dumps(summary, indent=2) + "\n")
    print(summary)


if __name__ == "__main__":
    parser = argparse.ArgumentParser()
    parser.add_argument("--report", action="store_true")
    parser.add_argument("--compare", type=Path, metavar="PREVIOUS_CSV")
    args = parser.parse_args()
    if args.compare:
        REVIEW.mkdir(exist_ok=True, parents=True)
        print(unmatched_delta(args.compare, REVIEW / "release-delta.csv"))
    elif args.report:
        report()
    else:
        REVIEW.mkdir(exist_ok=True, parents=True)
        with tempfile.TemporaryDirectory() as tmp:
            try:
                stage(Path(tmp))
                for d in ("code", "articles"):
                    shutil.copytree(Path(tmp) / d, REVIEW / "raw" / d, dirs_exist_ok=True)
            except Exception as e:
                (REVIEW / "summary.json").write_text(
                    json.dumps(dict(error=str(e), humanReview=True))
                )
                raise
