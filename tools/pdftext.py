"""Cache PDF text by content hash. Keep page boundaries for provenance."""

import hashlib
from concurrent.futures import ProcessPoolExecutor
from pathlib import Path


def digest(path):
    h = hashlib.sha256()
    with path.open("rb") as f:
        for block in iter(lambda: f.read(1024 * 1024), b""):
            h.update(block)
    return h.hexdigest()


def extract(path):
    import pymupdf

    dest = Path(".sources/pdftext") / (digest(path) + ".txt")
    if not dest.exists():
        with pymupdf.open(path) as doc:
            if not doc.is_pdf:
                raise ValueError(f"Expected a PDF at {path}")
            temp = dest.with_suffix(".part")
            with temp.open("w", encoding="utf-8") as out:
                for i, page in enumerate(doc):
                    if i:
                        out.write("\f")
                    out.write(page.get_text().replace("\x00", "").replace("\f", "\n"))
            temp.replace(dest)
    return dest


if __name__ == "__main__":
    Path(".sources/pdftext").mkdir(exist_ok=True)
    files = sorted(
        f
        for folder in ["annual", "laws", "zoning_pdf"]
        for f in Path(".sources", folder).glob("*.pdf")
    )
    with ProcessPoolExecutor(3) as pool:
        for n, path in enumerate(pool.map(extract, files)):
            if n % 25 == 0:
                print(n, len(files), flush=True)
