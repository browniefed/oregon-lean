"""Generate the bundled CC BY-NC 4.0 Oregon extracts from LOCUS v1.1."""

import csv
import json
import re
import shutil
import sys
from collections import defaultdict
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path

import duckdb
import generate
import requests
from bundle import bundle
from generate import CONTROL, clean, record
from pdftext import digest

from audit import LOCAL_CODE, METRO, ambiguity, references, safe, target_key

PIN = "33d79c3a49412f701b7d9a18ce1a476cb68becd8"
REPO = "https://huggingface.co/datasets/LocalLaws/LOCUS-v1"
CACHE = Path(".sources/locus")


def fetch():
    url = f"https://huggingface.co/api/datasets/LocalLaws/LOCUS-v1/revision/{PIN}?blobs=true"
    res = requests.get(url, timeout=30)
    res.raise_for_status()
    meta = res.json()
    assert meta["sha"] == PIN and meta["cardData"]["license"] == "cc-by-nc-4.0"
    CACHE.mkdir(parents=True, exist_ok=True)

    def download(info):
        name = info["rfilename"]
        p = CACHE / Path(name).name
        sha = info["lfs"]["sha256"]
        if not p.exists() or digest(p) != sha:
            tmp = p.with_suffix(".tmp")
            with requests.get(f"{REPO}/resolve/{PIN}/{name}", timeout=(15, 100), stream=True) as r:
                r.raise_for_status()
                with tmp.open("wb") as out:
                    for block in r.iter_content(1024 * 1024):
                        out.write(block)
            if digest(tmp) != sha:
                raise ValueError(name)
            tmp.replace(p)
        print(name, sha, flush=True)

    files = [r for r in meta["siblings"] if r["rfilename"].startswith("sections/")]
    assert files
    with ThreadPoolExecutor(2) as pool:
        list(pool.map(download, files))
    (CACHE / "index.json").write_bytes(res.content)


OUT = Path("supplements/locus")
PATTERN = re.compile(
    r"^(?:(?:Sec(?:tion)?\.|Section|§+)\s*)?(\d+[A-Za-z]?(?:[.\-]\d+[A-Za-z]?){1,5})(?![\w-]|\.\d)",
    re.I,
)


def normalized(txt):
    return re.sub("[^a-z0-9]+", "", PATTERN.sub("", txt).casefold())


def table(name):
    with Path("audit", name + ".csv").open() as f:
        yield from csv.DictReader(f)


def publish():
    sources = {}
    meta = json.loads((CACHE / "index.json").read_text())
    if meta["sha"] != PIN or meta["cardData"]["license"] != "cc-by-nc-4.0":
        raise ValueError("Unexpected LOCUS edition or license")
    for info in meta["siblings"]:
        name = info["rfilename"]
        if not name.startswith("sections/"):
            continue
        path = CACHE / Path(name).name
        url = REPO + "/resolve/" + PIN + "/" + name
        sources[url] = digest(path)
        if sources[url] != info["lfs"]["sha256"]:
            raise ValueError(name)
    root = OUT / "LocusOR"
    root.mkdir(parents=True, exist_ok=True)
    generate.OUT = root
    roster = {
        (kind, r[kind].removesuffix(" County")): r
        for kind, table_name in [("city", "cities"), ("county", "counties")]
        for r in table(table_name)
    }
    folders = defaultdict(list)
    documents = defaultdict(dict)
    keys = defaultdict(set)
    editions = {}
    gaps = defaultdict(set)
    for t in ["municipal-gaps", "city-code-gaps", "county-gaps"]:
        for r in table(t):
            if r["citation"]:
                gaps[r["book"], r["citation"]].add(normalized(r["issue_or_heading"]))
    paths = [str(CACHE / Path(u).name) for u in sources]
    db = duckdb.connect()
    data = db.execute(
        """select jurisdiction_type, jurisdiction_name, jurisdiction_geoid,
        header,content,document_id,section_index,filename from read_parquet(?,filename=true)
        where state='OR' order by jurisdiction_type,jurisdiction_name,document_id,section_index""",
        [paths],
    ).fetchall()
    if len(data) != 42106:
        raise ValueError("Incomplete pinned LOCUS Oregon partition")
    with (OUT / "sections.csv").open("w") as f, (OUT / "body-candidates.csv").open("w") as g:
        w = csv.writer(f, lineterminator="\n")
        matches = csv.writer(g, lineterminator="\n")
        w.writerow("place book citation geoid document section_index source kind".split())
        matches.writerow("place original_book citation document section_index source".split())
        for kind, name, geoid, header, body, doc, i, filename in data:
            place = roster[kind, name]
            assert geoid.startswith("41") and kind in ("city", "county")
            slug = place["slug"]
            scope = kind + "/" + slug
            book = kind.title() + "".join(s.title() for s in slug.split("-"))
            original = place["code_book"]
            editions[book] = (kind, slug, original or book)
            label = clean(header or "")
            text = CONTROL.sub(" ", body or "").strip().removesuffix("---").strip()
            m = PATTERN.match(label)
            key = m[1] if m else f"LOCUS {doc} {i}"
            uri = REPO + "/resolve/" + PIN + "/sections/" + Path(filename).name
            documents[book][uri] = sources[uri]
            link = uri + f"#document={doc}&section={i}"
            typ = "secondary" if text and clean(text) != label else "heading"
            if re.search(r"\b(?:repealed|reserved)\b", label, re.I) and len(text) < 250:
                typ = "history"
            folders[book].append(record(key, label or key, link, text or label or key, typ))
            w.writerow([scope, book, key, geoid, doc, i, uri, typ])
            if typ == "secondary" and m:
                keys[book].add(key)
                if (
                    len(text) >= 40
                    and normalized(label)
                    and normalized(label) in gaps.get((original, key), set())
                ):
                    matches.writerow([scope, original, key, doc, i, link])
    model = Path("Portland/Corpus/Model.lean").read_text().replace("Portland.Corpus", "LocusOR")
    (root / "Model.lean").write_text(model)
    modules = []
    registry = []
    for book, rows in sorted(folders.items()):

        def read():
            generate.SOURCES.update(documents[book])
            return rows

        generate.BOOKS[book] = read
        generate.generate(book)
        p = root / (book + ".lean")
        p.write_text(p.read_text().replace("Portland.Corpus", "LocusOR"))
        modules.append("import LocusOR." + book)
        kind, slug, original = editions[book]
        registry.append(f'  ⟨.{kind} "{slug}", #[{book[0].lower()+book[1:]}]⟩')
    (OUT / "LocusOR.lean").write_text(
        "\n".join(modules)
        + "\nnamespace LocusOR\ndef places : Array Collection := #[\n"
        + ",\n".join(registry)
        + "\n]\ndef lookup := lookupIn places\nend LocusOR\n"
    )
    shutil.copyfile("lean-toolchain", OUT / "lean-toolchain")
    (OUT / "lakefile.toml").write_text(
        'name = "oregonLocus"\ndefaultTargets = ["LocusOR"]\n\n[[lean_lib]]\nname = "LocusOR"\n'
    )
    # Check explicit state, Portland, federal and reporter references against
    # their main text books. Keep bare local lookups inside this supplement.
    shared = set()
    for name in (
        "Statutes",
        "AdministrativeRules",
        "CivilProcedure",
        "CityCode",
        "Charter",
        "ZoningSections",
        "FederalHousing",
        "FederalHousingRules",
        "OregonAppeals",
        "OregonReports",
    ):
        for path in Path("Portland/Corpus", name).glob("*.jsonl"):
            with path.open() as fh:
                for line in fh:
                    r = json.loads(line)
                    if r["kind"] not in ("link", "missing_body", "heading"):
                        shared.add(r["citation"])
    with (OUT / "unmatched.csv").open("w") as f:
        w = csv.writer(f, lineterminator="\n")
        w.writerow("place citation target as_printed offset excerpt source".split())
        for book, rows in folders.items():
            kind, slug, original = editions[book]
            if original != "CityCode":
                METRO.add(original)
                LOCAL_CODE[original] = kind + "/" + slug
            for row in rows:
                if row["kind"] != "secondary":
                    continue
                t = row["text"]
                for k, m in references(original, t):
                    target = target_key(k, m[1])
                    if target == row["citation"] or k == "PCC" and m[1] == row["citation"]:
                        continue
                    if not k and ambiguity(original, "secondary", t, m):
                        continue
                    if target in (shared if k else keys[book]):
                        continue
                    w.writerow(
                        [
                            kind + "/" + slug,
                            row["citation"],
                            target,
                            m[1],
                            m.start(1),
                            safe(clean(t[max(0, m.start(1) - 70) : m.end(1) + 75])),
                            row["source"],
                        ]
                    )
    info = dict(
        name=meta["cardData"]["pretty_name"],
        source=f"{REPO}/tree/{PIN}",
        attribution="Denis Peskoff, Joe Barrow, Christopher Vu and Diag Davenport (2026), Freeing the Law with LOCUS",
        license="CC-BY-NC-4.0",
        licenseUrl="https://creativecommons.org/licenses/by-nc/4.0/",
        modifications="Oregon subset, normalized formatting, omitted model annotations, parsed citations and added lookup and audit tables.",
        records=len(data),
        books={kind + "/" + slug: book for book, (kind, slug, _) in sorted(editions.items())},
        files={
            name: digest(OUT / name)
            for name in ("sections.csv", "body-candidates.csv", "unmatched.csv")
        },
    )
    (OUT / "collection.json").write_text(json.dumps(info, indent=2) + "\n")
    print(len(data), "records", len(folders), "places")


def archive():
    def release_path(path):
        if path == Path("LICENSE"):
            return "LICENSE-MIT.txt"
        if path.is_relative_to(OUT) and ".lake" not in path.parts and not path.name.startswith("."):
            return path.relative_to(OUT).as_posix()
        return None

    bundle("oregon-locus-noncommercial", "oregon-locus", release_path)


if __name__ == "__main__":
    if "--fetch" in sys.argv:
        fetch()
    elif "--archive" in sys.argv:
        archive()
    else:
        publish()
