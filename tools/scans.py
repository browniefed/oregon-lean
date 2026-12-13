"""Text fallback for pages covered by a scan. Store OCR separately from extracted text."""

import subprocess
import sys

import pymupdf
from pdftext import digest

from oregon import BASE


def pages(path):
    dest = BASE / "ocr" / digest(path)
    with pymupdf.open(path) as pdf:
        if pdf.needs_pass:
            raise ValueError("Encrypted document")
        for i, p in enumerate(pdf):
            text = p.get_text().strip().replace("\x00", "")
            out = dest / f"{i}.txt"
            if len(text) < 65 and out.exists():
                yield out.read_text(), "ocr"
            elif len(text) < 65 and (p.get_images() or not text):
                yield text, "scan"
            else:
                yield text, "text"


def process():
    tasks = []
    for folder in sys.argv[1:] or ["pdf"]:
        for path in sorted((BASE / folder).rglob("*.pdf")):
            try:
                nums = [str(i) for i, (_, kind) in enumerate(pages(path)) if kind == "scan"]
            except Exception as exc:
                print(path, exc, flush=True)
                continue
            if not nums:
                continue
            dest = BASE / "ocr" / digest(path)
            dest.mkdir(exist_ok=True, parents=True)
            tasks.append(f"{path}\t{dest}\t{','.join(nums)}\n")
    print(len(tasks), "documents with image pages", flush=True)
    if tasks:
        subprocess.run([".sources/ocr"], input="".join(tasks), text=True, check=True)


if __name__ == "__main__":
    process()
