"""Extract locally authorized PDFs to private, hash-addressed page records."""

import hashlib
import json
import tempfile
from pathlib import Path

HOME = Path(__file__).resolve().parents[1] / ".sources/building-intake"


def digest(path):
    h = hashlib.sha256()
    with path.open("rb") as stream:
        for chunk in iter(lambda: stream.read(1024 * 1024), b""):
            h.update(chunk)
    return h.hexdigest()


def extract_pdf(path, out):
    import fitz

    if path.is_symlink() or not path.is_file():
        raise ValueError("Expected a regular local PDF")
    source_hash = digest(path)
    target = out / (source_hash + ".jsonl")
    if target.exists():
        return {"sha256": source_hash, "status": "already extracted"}
    with fitz.open(path) as book:
        if (
            not book.is_pdf
            or book.needs_pass
            or not book.permissions & fitz.PDF_PERM_COPY
        ):
            raise ValueError("Requires an unencrypted PDF permitting extraction")
        if not len(book):
            raise ValueError("No pages")
        sparse = []
        with tempfile.TemporaryDirectory(dir=out) as temp:
            pending = Path(temp) / "pages.jsonl"
            with pending.open("w", encoding="utf8") as stream:
                for n, page in enumerate(book, start=1):
                    blocks = [
                        {"bbox": list(b[:4]), "text": b[4]}
                        for b in page.get_text("blocks")
                        if b[6] == 0
                    ]
                    if sum(len(b["text"].strip()) for b in blocks) < 80:
                        sparse.append(n)
                    row = {
                        "sourceSha256": source_hash,
                        "pdfPage": n,
                        "blocks": blocks,
                        "needsVisualReview": True,
                    }
                    stream.write(json.dumps(row, ensure_ascii=False) + "\n")
            if digest(path) != source_hash:
                raise ValueError("File changed during extraction")
            pending.replace(target)
        return {
            "sha256": source_hash,
            "status": "extracted",
            "pages": len(book),
            "sparsePages": sparse,
            "outputSha256": digest(target),
        }


def main():
    inbox = HOME / "inbox"
    out = HOME / "extracted"
    for directory in (inbox, out):
        directory.mkdir(parents=True, exist_ok=True)
    failed = False
    results = []
    for path in sorted(inbox.iterdir()):
        if path.suffix.lower() != ".pdf" or path.name.startswith((".", "_")):
            continue
        try:
            result = extract_pdf(path, out)
        except (ValueError, RuntimeError, OSError) as exc:
            result = {"status": "review", "problem": str(exc)}
            failed = True
        results.append({"file": path.name, **result})
    print(json.dumps(results, indent=2))
    return int(failed)


if __name__ == "__main__":
    raise SystemExit(main())
