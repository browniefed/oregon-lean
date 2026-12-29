"""Extract locally authorized PDFs to private, hash-addressed page records."""

import hashlib
import json
import os
import re
import tempfile
from pathlib import Path

HOME = Path(__file__).resolve().parents[1] / ".sources/building-intake"


def digest(path):
    h = hashlib.sha256()
    with path.open("rb") as stream:
        for chunk in iter(lambda: stream.read(1024 * 1024), b""):
            h.update(chunk)
    return h.hexdigest()


def saved_digest(target):
    """The local receipt detects accidental changes, not source authenticity."""
    receipt = target.with_suffix(".sha256")
    if receipt.is_symlink():
        raise ValueError("Expected a regular extraction receipt")
    if not receipt.exists():
        return None
    if not receipt.is_file() or receipt.stat().st_size > 66:
        raise ValueError("Invalid extraction receipt")
    value = receipt.read_text(encoding="ascii").strip()
    if not re.fullmatch("[a-f0-9]{64}", value):
        raise ValueError("Invalid extraction receipt")
    return value


def check_pages(path, source, expected_output, visit=None):
    """Stream a private extraction and validate its order and digest."""
    digest = hashlib.sha256()
    sparse = []
    count = 0
    with path.open("rb") as stream:
        for count, raw in enumerate(stream, 1):
            digest.update(raw)
            try:
                row = json.loads(raw)
            except (ValueError, UnicodeError) as err:
                raise ValueError("Invalid extraction page") from err
            if (
                not isinstance(row, dict)
                or row.get("sourceSha256") != source
                or type(row.get("pdfPage")) is not int
                or row["pdfPage"] != count
                or not isinstance(row.get("blocks"), list)
                or not all(
                    isinstance(b, dict) and isinstance(b.get("text"), str)
                    for b in row["blocks"]
                )
            ):
                raise ValueError("Check page order, source hash and block format")
            blocks = [b["text"] for b in row["blocks"]]
            if sum(len(t.strip()) for t in blocks) < 80:
                sparse.append(count)
            if visit is not None:
                visit(count, blocks)
    if not count or (
        expected_output is not None and digest.hexdigest() != expected_output
    ):
        raise ValueError("Empty extraction or changed extraction digest")
    return digest.hexdigest(), count, sparse


def page_records(book, source_hash, sparse):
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
        yield (json.dumps(row, ensure_ascii=False) + "\n").encode("utf8")


def extract_pdf(path, out):
    import fitz

    if path.is_symlink() or not path.is_file():
        raise ValueError("Expected a regular local PDF")
    if out.is_symlink() or not out.is_dir():
        raise ValueError("Expected a local extraction directory")
    source_hash = digest(path)
    target = out / (source_hash + ".jsonl")
    if target.is_symlink() or (target.exists() and not target.is_file()):
        raise ValueError("Expected a regular extraction")
    existing = target.is_file()
    expected = saved_digest(target)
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
        if existing and expected is not None:
            output_hash, count, sparse = check_pages(target, source_hash, expected)
            if digest(path) != source_hash:
                raise ValueError("File changed during validation")
            if count != len(book):
                raise ValueError("Cached extraction page count differs from PDF")
        else:
            # On older caches, compare a fresh extraction in memory one page
            # at a time. Never overwrite a potentially edited or damaged copy.
            with tempfile.TemporaryDirectory(dir=out) as temp:
                pending = Path(temp) / "pages.jsonl"
                output = hashlib.sha256()
                with target.open("rb") if existing else pending.open("xb") as stream:
                    if not existing:
                        pending.chmod(0o600)
                    for raw in page_records(book, source_hash, sparse):
                        output.update(raw)
                        if existing:
                            if stream.readline() != raw:
                                raise ValueError("Cached extraction differs from PDF")
                        else:
                            stream.write(raw)
                    if existing and stream.read(1):
                        raise ValueError("Extra data in cached extraction")
                output_hash = output.hexdigest()
                if expected is not None and output_hash != expected:
                    raise ValueError("PDF extraction differs from retained receipt")
                if digest(path) != source_hash:
                    raise ValueError("File changed during extraction")
                if not existing:
                    # Publish complete files without overwriting a concurrent intake.
                    os.link(pending, target)
                if expected is None:
                    receipt = Path(temp) / "receipt"
                    receipt.write_text(output_hash + "\n", encoding="ascii")
                    receipt.chmod(0o600)
                    os.link(receipt, target.with_suffix(".sha256"))
        return {
            "sha256": source_hash,
            "status": "already extracted" if existing else "extracted",
            "pages": len(book),
            "sparsePages": sparse,
            "outputSha256": output_hash,
        }


def main():
    inbox = HOME / "inbox"
    out = HOME / "extracted"
    for directory in (inbox, out):
        directory.mkdir(parents=True, exist_ok=True, mode=0o700)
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
