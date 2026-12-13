"""Compare a fresh local OCR pass with the municipal supplement. No network."""
import argparse
import csv
import hashlib
import json
import re
from concurrent.futures import ProcessPoolExecutor
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
CACHE = ROOT / ".sources/page-review"
OUTPUT = ROOT / "audit/page-review.csv"


def sha(data):
    return hashlib.sha256(data).hexdigest()


def files():
    with (ROOT / "audit/expansion-files.csv").open() as f:
        records = [r for r in csv.DictReader(f) if r["document"]]
    with (ROOT / "audit/issuer-files.csv").open() as f:
        for r in csv.DictReader(f):
            if r["kind"] != "pdf":
                continue
            city = r["book"].removeprefix("City")
            folder = "lakeside" if city == "Lakeside" else "pendleton/docs"
            records.append(dict(r, city=city, status="issuer", document=city + "/" + r["document"],
                                file=folder + "/" + r["document"] + ".pdf"))
    return records


def recognize(job):
    import pymupdf
    import tesserocr
    from PIL import Image
    source, row, trained = job
    path = source / row["file"]
    digest = row["sha256"]
    if sha(path.read_bytes()) != digest:
        raise ValueError(f"Changed PDF {path}")
    folder = CACHE / digest
    folder.mkdir(parents=True, exist_ok=True)
    with pymupdf.open(path) as pdf, tesserocr.PyTessBaseAPI(path=str(trained), lang="eng") as api:
        if len(pdf) != int(row["pages"]):
            raise ValueError(path)
        for i, page in enumerate(pdf, 1):
            dest = folder / f"{i}.json"
            if dest.exists():
                continue
            # Bound large maps so a single sheet cannot exhaust the worker.
            scale = min(210/72, 3600 / max(page.rect.width, page.rect.height))
            pix = page.get_pixmap(matrix=pymupdf.Matrix(scale, scale), colorspace=pymupdf.csGRAY)
            api.SetImage(Image.frombytes("L", (pix.width, pix.height), pix.samples))
            text = api.GetUTF8Text().strip()
            info = dict(text=text, confidence=api.MeanTextConf(), native=len(page.get_text().strip()))
            temp = dest.with_suffix(".tmp")
            temp.write_text(json.dumps(info))
            temp.replace(dest)
            api.Clear()
    print(row["document"], row["pages"], flush=True)


def grams(text):
    words = re.findall(r"[a-z0-9]+", text.lower())
    return set(zip(words, words[1:], words[2:]))


def measure(text, confidence, original, excluded):
    sample = grams(text)
    common = len(sample & original)
    percent = (100 * common // len(sample)) if sample else 0
    return len(sample), common, percent, review_flag(len(sample), confidence, percent, excluded)


def review_flag(triples, confidence, percent, excluded):
    if excluded:
        flag = "outside_selection"
    elif triples < 10:
        flag = "short_or_image"
    elif confidence < 75 or percent < 60:
        flag = "compare_image"
    else:
        flag = "higher_overlap"
    return flag


def records(paths):
    # A Word conversion can contain Unicode line separators inside a JSON string.
    for path in paths:
        with path.open(encoding="utf-8") as f:
            yield from map(json.loads, f)


def sources():
    with (ROOT / "audit/cities.csv").open() as f:
        cities = {r["city"]: r for r in csv.DictReader(f)}
    for r in files():
        city = cities[r["city"]]
        if r["status"] == "issuer":
            paths = (ROOT / "Portland/Corpus" / r["book"]).glob("*.jsonl")
            doc, = (d for d in records(paths)
                    if d["kind"] == "pdf" and d["source"] == r["source"])
            digest = sha(doc["text"].encode())
            if digest != r["text_sha256"]:
                raise ValueError(r["document"])
            # The native extraction strips blank pages at the end. The file
            # manifest retains the full PDF length so those scans get reviewed.
            texts = doc["text"].split("\n\f\n")
            for i in range(int(r["pages"])):
                native = texts[i] if i < len(texts) else ""
                yield r, i + 1, digest, "page", False, grams(native)
            continue
        archive = r["status"] == "archived"
        paths = ((ROOT / "Portland/Corpus" / city["archive_book"]).glob("*.jsonl") if archive
                 else [ROOT / "Metro/Expansion/Sources" / (city["slug"] + ".jsonl")])
        doc, = (d for d in records(paths)
                if d["citation"] == r["document"])
        texts = [doc["text"]] if archive else doc["text"].split("\n\f\n")
        original = grams(texts[0]) if archive else set()
        digest = sha(doc["text"].encode())
        for i in range(1, int(r["pages"]) + 1):
            j = i - doc.get("firstPage", 1)
            excluded = not archive and not 0 <= j < len(texts)
            if not archive and not excluded:
                original = grams(texts[j])
            yield r, i, digest, "packet" if archive else "page", excluded, original


def report():
    output = []
    for r, i, digest, scope, excluded, original in sources():
        info = json.loads((CACHE / r["sha256"] / f"{i}.json").read_text())
        text = info["text"]
        output.append([r["city"], r["document"], i, r["sha256"], digest, sha(text.encode()),
                       info["native"], len(text), info["confidence"], scope,
                       *measure(text, info["confidence"], set() if excluded else original, excluded)])
    with OUTPUT.open("w", newline="") as f:
        w = csv.writer(f, lineterminator="\n")
        w.writerow("city document page pdf_sha256 reference_sha256 ocr_sha256 native_chars ocr_chars confidence scope triples common percent review".split())
        w.writerows(output)


if __name__ == "__main__":
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument("--pdf-root", type=Path, default=ROOT / "dist/oregon-city-handoff")
    p.add_argument("--tessdata", type=Path, required=True)
    p.add_argument("--workers", type=int, default=3)
    args = p.parse_args()
    with ProcessPoolExecutor(args.workers) as pool:
        list(pool.map(recognize, [((ROOT / ".sources" if r["status"] == "issuer" else args.pdf_root),
                                    r, args.tessdata) for r in
                                 sorted(files(), key=lambda r: -int(r["pages"]))]))
    report()
