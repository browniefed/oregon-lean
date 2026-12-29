"""Extract locally authorized PDFs to private, hash-addressed page records."""

import argparse
import hashlib
import json
import os
import re
import tempfile
from pathlib import Path

HOME = Path(__file__).resolve().parents[1] / ".sources/building-intake"


class IntakeReview(ValueError):
    """Fixed messages safe to display without a parser diagnostic or path."""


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
        raise IntakeReview("Expected a regular extraction receipt")
    if not receipt.exists():
        return None
    if not receipt.is_file() or receipt.stat().st_size > 66:
        raise IntakeReview("Invalid extraction receipt")
    try:
        value = receipt.read_text(encoding="ascii").strip()
    except UnicodeError:
        raise IntakeReview("Invalid extraction receipt") from None
    if not re.fullmatch("[a-f0-9]{64}", value):
        raise IntakeReview("Invalid extraction receipt")
    return value


def _unique_fields(pairs):
    """A repeated page number or text field could hide conflicting evidence."""
    record = dict(pairs)
    if len(record) != len(pairs):
        raise IntakeReview("Duplicate extraction field")
    return record


def _sparse(texts):
    return sum(len("".join(text.split())) for text in texts) < 80


def check_pages(path, source, expected_output, visit=None):
    """Stream a private extraction and validate its order and digest."""
    digest = hashlib.sha256()
    sparse = []
    count = 0
    with path.open("rb") as stream:
        for count, raw in enumerate(stream, 1):
            digest.update(raw)
            try:
                row = json.loads(raw, object_pairs_hook=_unique_fields)
            except (ValueError, RecursionError):
                raise IntakeReview("Invalid extraction page") from None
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
                raise IntakeReview("Check page order, source hash and block format")
            blocks = [b["text"] for b in row["blocks"]]
            if _sparse(blocks):
                sparse.append(count)
            if visit is not None:
                visit(count, blocks)
    if not count or (
        expected_output is not None and digest.hexdigest() != expected_output
    ):
        raise IntakeReview("Empty extraction or changed extraction digest")
    return digest.hexdigest(), count, sparse


def page_records(book, source_hash, sparse):
    for n, page in enumerate(book, start=1):
        blocks = [
            {"bbox": list(b[:4]), "text": b[4]}
            for b in page.get_text("blocks")
            if b[6] == 0
        ]
        if _sparse(b["text"] for b in blocks):
            sparse.append(n)
        row = {
            "sourceSha256": source_hash,
            "pdfPage": n,
            "blocks": blocks,
            "needsVisualReview": True,
        }
        yield (json.dumps(row, ensure_ascii=False) + "\n").encode("utf8")


def extract_pdf(path, out):
    """Run serially. MuPDF's diagnostic switches are process-wide."""
    import fitz

    controls = fitz.TOOLS
    errors = controls.mupdf_display_errors()
    warnings = controls.mupdf_display_warnings()
    try:
        controls.mupdf_display_errors(False)
        controls.mupdf_display_warnings(False)
        controls.mupdf_warnings()  # Flush delayed repeats and clear the queue.
        return _extract_pdf(path, out)
    except (RuntimeError, OSError):
        raise IntakeReview("Check the PDF and local extraction files") from None
    finally:
        controls.mupdf_warnings()  # Flush delayed repeats and clear the queue.
        controls.mupdf_display_errors(errors)
        controls.mupdf_display_warnings(warnings)


def _extract_pdf(path, out):
    import fitz

    if path.is_symlink() or not path.is_file():
        raise IntakeReview("Expected a regular local PDF")
    if out.is_symlink() or not out.is_dir():
        raise IntakeReview("Expected a local extraction directory")
    source_hash = digest(path)
    target = out / (source_hash + ".jsonl")
    if target.is_symlink() or (target.exists() and not target.is_file()):
        raise IntakeReview("Expected a regular extraction")
    existing = target.is_file()
    expected = saved_digest(target)
    with fitz.open(path) as book:
        if (
            not book.is_pdf
            or book.needs_pass
            or book.metadata.get("encryption")
            or not book.permissions & fitz.PDF_PERM_COPY
        ):
            raise IntakeReview("Requires an unencrypted PDF permitting extraction")
        if not len(book):
            raise IntakeReview("No pages")
        if book.is_repaired or fitz.TOOLS.mupdf_warnings():
            raise IntakeReview("Review the PDF structure before extraction")
        sparse = []
        if existing and expected is not None:
            output_hash, count, sparse = check_pages(target, source_hash, expected)
            if digest(path) != source_hash:
                raise IntakeReview("File changed during validation")
            if count != len(book):
                raise IntakeReview("Cached extraction page count differs from PDF")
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
                                raise IntakeReview("Cached extraction differs from PDF")
                        else:
                            stream.write(raw)
                    if existing and stream.read(1):
                        raise IntakeReview("Extra data in cached extraction")
                output_hash = output.hexdigest()
                if expected is not None and output_hash != expected:
                    raise IntakeReview("PDF extraction differs from retained receipt")
                if digest(path) != source_hash:
                    raise IntakeReview("File changed during extraction")
                if book.is_repaired or fitz.TOOLS.mupdf_warnings():
                    raise IntakeReview(
                        "Review PDF parsing warnings before using these pages"
                    )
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


def main(argv=None):
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument(
        "--show-filenames",
        action="store_true",
        help="include private filenames in local output",
    )
    args = parser.parse_args(argv)
    inbox = HOME / "inbox"
    out = HOME / "extracted"
    try:
        for directory in (HOME, inbox, out):
            if directory.is_symlink():
                raise ValueError
            directory.mkdir(parents=True, exist_ok=True, mode=0o700)
        paths = sorted(inbox.iterdir())
    except (OSError, ValueError):
        parser.error("Check the local intake directories and their permissions")
    failed = False
    results = []
    for path in paths:
        if path.suffix.lower() != ".pdf" or path.name.startswith((".", "_")):
            continue
        try:
            result = extract_pdf(path, out)
        except IntakeReview as problem:
            result = {"status": "review", "problem": str(problem)}
            failed = True
        except (ValueError, RuntimeError, OSError):
            result = {
                "status": "review",
                "problem": "Check PDF integrity, extraction rights and local cache",
            }
            failed = True
        if args.show_filenames:
            result["file"] = path.name
        results.append({"item": len(results) + 1, **result})
    print(json.dumps(results, indent=2))
    return int(failed)


if __name__ == "__main__":
    raise SystemExit(main())
