"""Collect published Portland policy pages and first-level city document downloads."""

import csv
import hashlib
import json
import sys
from urllib.parse import urljoin, urlsplit
from zipfile import ZipFile

from generate import BOOKS, OUT, SOURCES, blocks, clean, digest, generate, record
from lxml import etree, html
from scans import pages

from oregon import BASE, batch

WORD = {
    "https://www.portland.gov/accounting/documents/fin-61302-full-text-policy/download",
    "https://www.portland.gov/bhr/documents/hrar-408-social-media-guidance-0/download",
}


def docx_text(path):
    with ZipFile(path) as z:
        parser = etree.XMLParser(resolve_entities=False, no_network=True)
        doc = etree.fromstring(z.read("word/document.xml"), parser)
    return "\n".join("".join(x.text or "" for x in p.iter("{*}t")) for p in doc.iter("{*}p"))


def cache_key(url):
    return hashlib.sha256(url.encode()).hexdigest()


def items():
    for p in sorted((OUT / "PolicyIndex").glob("*.jsonl")):
        for line in p.open():
            row = json.loads(line)
            yield row, "policies/" + cache_key(row["source"])


def content(path):
    doc = html.parse(str(BASE / path))
    articles = doc.xpath("//main//article")
    return articles[0] if articles else None


def documents(article):
    seen = set()
    for a in article.xpath(".//a[@href]"):
        u = urljoin("https://www.portland.gov", a.get("href")).split("#")[0]
        parsed = urlsplit(u)
        if (
            parsed.scheme != "https"
            or parsed.hostname != "www.portland.gov"
            or not parsed.path.lower().endswith((".pdf", "/download"))
        ):
            continue
        if u in seen:
            continue
        seen.add(u)
        path = (
            "word/" + cache_key(u) + ".docx"
            if u in WORD
            else "policy-pdfs/" + cache_key(u) + ".pdf"
        )
        yield u, clean(a.text_content()), path


def fetch():
    batch([(path, row["source"]) for row, path in items()], 3)
    files = {}
    for r, p in items():
        if not (BASE / p).exists():
            continue
        el = content(p)
        if el is not None:
            files.update({url: path for url, name, path in documents(el)})
    batch([(path, url) for url, path in files.items()], 3)


def records():
    with open("audit/portland-policies.csv", "w") as f:
        w = csv.writer(f, lineterminator="\n")
        w.writerow(["citation", "status", "url", "detail"])
        for row, path in items():
            key, url = row["citation"], row["source"]
            if not (BASE / path).exists() or content(path) is None:
                w.writerow([key, "no article", url, ""])
                continue
            el = content(path)
            SOURCES[url] = digest(BASE / path)
            links = list(documents(el))
            text = blocks(el)
            if text.strip():
                yield record(key, row["heading"], url, text, "policy_page")
                w.writerow([key, "page", url, str(len(links)) + " city documents"])
            else:
                w.writerow([key, "empty page", url, ""])
            for src, label, name in links:
                p = BASE / name
                if not p.exists():
                    w.writerow([key, "unavailable or non-PDF", src, label])
                    continue
                SOURCES[src] = digest(p)
                if p.suffix == ".docx":
                    yield record(key, label or row["heading"], src, docx_text(p), "docx")
                    w.writerow([key, "docx", src, label])
                    continue
                try:
                    parts = list(pages(p))
                except Exception as exc:
                    w.writerow([key, "cannot decode", src, str(exc)])
                    continue
                body = "\f".join(t for t, _ in parts)
                if not body.strip():
                    w.writerow([key, "no text", src, label])
                    continue
                kind = "ocr" if any(k == "ocr" for _, k in parts) else "pdf"
                yield record(key, label or row["heading"], src, body, kind)
                w.writerow(
                    [key, kind, src, str(sum(not t.strip() for t, _ in parts)) + " blank pages"]
                )


if __name__ == "__main__":
    if "fetch" in sys.argv:
        fetch()
    else:
        BOOKS["PolicyDocuments"] = records
        generate("PolicyDocuments")
