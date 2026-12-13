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
from fetch import CITY, ors_url
from lxml import html
from pdftext import digest

CORPUS = Path("Portland/Corpus")
REVIEW = Path("dist/refresh")
CHAPTERS = ("90", "197A")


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
    for ch in CHAPTERS:
        yield "ors_html/" + ch, ors_url(ch)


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
    if r.status_code != 200 or len(r.content) < 500 or b"<html" not in r.content.lower():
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
    manifest = json.loads((CORPUS / "Statutes/manifest.json").read_text())
    generate.SOURCES.update(manifest["sources"])
    replace = {ors_url(ch) for ch in CHAPTERS}
    assert replace <= manifest["sources"].keys()
    for row in rows("Statutes"):
        if row["source"] not in replace:
            yield row
    for ch in CHAPTERS:
        yield from generate.statute_chapter(ch)


def inventory(records):
    inventory = defaultdict(list)
    for row in records:
        sha = hashlib.sha256(json.dumps(row, sort_keys=True).encode()).hexdigest()
        inventory[row["citation"]].append((sha, row["source"]))
    return inventory


def delta(book, before, after):
    for key in sorted(set(before) | set(after)):
        a, b = before.get(key, []), after.get(key, [])
        if a != b:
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
    with ThreadPoolExecutor(2) as pool:
        inputs = dict(
            pool.map(download, [(s + ".index", CITY + "/" + s) for s in ("code", "charter")])
        )
        inputs.update(pool.map(download, jobs()))
    (REVIEW / "inputs.json").write_text(json.dumps(inputs, indent=2) + "\n")
    generate.BOOKS["Statutes"] = statutes
    changes = []
    for book in ["CityCode", "Charter", "Statutes"]:
        generate.generate(book, candidate=True)
        expected = set(json.loads((CORPUS / book / "manifest.json").read_text())["sources"])
        good = {r["source"] for r in rows(book, generate.OUT) if r["kind"] == "text"}
        if book == "Statutes" and any(ors_url(ch) not in good for ch in CHAPTERS):
            raise ValueError("No statutory sections detected in an updated chapter")
        if book != "Statutes":
            if not expected.issubset(inputs):
                raise ValueError("Portland directory changed")
            for p in cache.glob("code/*" if book == "CityCode" else "articles/*"):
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
        downloads=len(inputs), changes=Counter(c["change"] for c in changes), humanReview=True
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
