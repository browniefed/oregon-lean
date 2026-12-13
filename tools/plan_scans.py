"""Prioritize scanned plans with little extractable text for offline OCR."""

import subprocess

from city_sources import ROOT
from pdftext import digest
from scans import pages

from oregon import BASE


def scan(paths):
    for path in paths:
        try:
            out = BASE / "ocr" / digest(path)
            parts = list(pages(path))
            low = [str(n) for n, (_, kind) in enumerate(parts) if kind == "scan"]
            if not low or sum(len(t) for t, k in parts if k == "text") > max(
                1000, 100 * len(parts)
            ):
                continue
            print(path, len(low), flush=True)
            out.mkdir(exist_ok=True, parents=True)
            subprocess.run(
                [".sources/ocr"], input=f"{path}\t{out}\t{','.join(low)}\n", text=True, check=True
            )
        except (RuntimeError, OSError, ValueError) as exc:
            print(path, exc, flush=True)


if __name__ == "__main__":
    docs = [
        p
        for folder in (ROOT / "transport", ROOT / "uoarchive/content")
        for p in folder.glob("*.pdf")
    ]
    scan(sorted(docs, key=lambda p: p.stat().st_size))
