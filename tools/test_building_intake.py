"""Cache integrity tests using generated PDFs with no codebook content."""

import importlib.util
import json
import os
import tempfile
import unittest
from pathlib import Path

from building_intake import extract_pdf
from building_page_lookup import locate


@unittest.skipUnless(importlib.util.find_spec("fitz"), "optional PDF dependency")
class IntakeCache(unittest.TestCase):
    def setUp(self):
        import fitz

        tmp = tempfile.TemporaryDirectory()
        self.addCleanup(tmp.cleanup)
        self.root = Path(tmp.name)
        self.pdf = self.root / "PRIVATE.pdf"
        with fitz.open() as doc:
            doc.new_page().insert_text((50, 50), "PRIVATE 306.1")
            doc.new_page()
            doc.save(self.pdf)
        self.result = extract_pdf(self.pdf, self.root)
        self.source = self.result["sha256"]
        self.path = self.root / (self.source + ".jsonl")
        self.receipt = self.path.with_suffix(".sha256")

    def test_receipt(self):
        self.assertEqual(self.receipt.read_text().strip(), self.result["outputSha256"])
        if os.name == "posix":
            for path in [self.receipt, self.path]:
                self.assertEqual(path.stat().st_mode & 0o777, 0o600)
        again = extract_pdf(self.pdf, self.root)
        self.assertEqual(again, dict(self.result, status="already extracted"))
        report = locate(self.root, self.source, ["306.1"])
        self.assertEqual(report["candidatePages"], {"306.1": [1]})
        self.assertNotIn("PRIVATE", json.dumps([again, report]))
        with self.assertRaises(ValueError):
            locate(self.root, self.source, ["306.1"], "f" * 64)

    def test_trailing_page_loss(self):
        truncated = self.path.read_bytes().splitlines(keepends=True)[0]
        self.path.write_bytes(truncated)
        with self.assertRaises(ValueError):
            locate(self.root, self.source, ["306.1"])
        with self.assertRaises(ValueError):
            extract_pdf(self.pdf, self.root)
        self.assertEqual(self.path.read_bytes(), truncated)

    def test_legacy_validation(self):
        self.receipt.unlink()
        self.assertEqual(
            extract_pdf(self.pdf, self.root)["status"], "already extracted"
        )
        self.assertTrue(self.receipt.is_file())
        self.receipt.unlink()
        self.path.write_bytes(self.path.read_bytes().replace(b"306.1", b"307.1"))
        with self.assertRaises(ValueError):
            extract_pdf(self.pdf, self.root)
        self.assertFalse(self.receipt.exists())

    def test_invalid_receipt(self):
        self.receipt.write_text("PRIVATE")
        with self.assertRaises(ValueError):
            locate(self.root, self.source, ["306.1"])
        with self.assertRaises(ValueError):
            extract_pdf(self.pdf, self.root)
        self.receipt.unlink()
        self.receipt.symlink_to(self.pdf)
        with self.assertRaises(ValueError):
            extract_pdf(self.pdf, self.root)
        self.receipt.unlink()
        self.path.unlink()
        self.path.symlink_to(self.pdf)
        with self.assertRaises(ValueError):
            extract_pdf(self.pdf, self.root)

    def test_parse_error_is_private(self):
        import contextlib
        import io

        import fitz

        broken = self.root / "PRIVATE_stream.pdf"
        with fitz.open(self.pdf) as book:
            page = book[0]
            xref = page.get_contents()[0]
            book.update_stream(xref, b"BT PRIVATE_OP_TOKEN (PRIVATE_BODY) Tj ET")
            book.save(broken)
        before = set(self.root.iterdir())
        err = io.StringIO()
        display = fitz.TOOLS.mupdf_display_errors()
        with contextlib.redirect_stderr(err), self.assertRaises(ValueError) as failure:
            extract_pdf(broken, self.root)
        self.assertNotIn("PRIVATE", err.getvalue() + str(failure.exception))
        self.assertEqual(fitz.TOOLS.mupdf_display_errors(), display)
        self.assertFalse(fitz.TOOLS.mupdf_warnings())
        self.assertEqual(before, set(self.root.iterdir()))
        self.assertEqual(
            extract_pdf(self.pdf, self.root)["status"], "already extracted"
        )

    def test_repaired_and_encrypted(self):
        import fitz

        bad = self.root / "PRIVATE_xref.pdf"
        bad.write_bytes(self.pdf.read_bytes()[:-120])
        protected = self.root / "PRIVATE_protected.pdf"
        with fitz.open(self.pdf) as book:
            book.save(
                protected,
                encryption=fitz.PDF_ENCRYPT_AES_256,
                owner_pw="fixture",
                permissions=fitz.PDF_PERM_COPY,
            )
        for path in (bad, protected):
            with self.assertRaises(ValueError):
                extract_pdf(path, self.root)
        self.assertEqual(list(self.root.glob("*.jsonl")), [self.path])

    def test_cli_privacy(self):
        import contextlib
        import io
        from unittest.mock import patch

        import building_intake

        inbox = self.root / "inbox"
        inbox.mkdir()
        (inbox / "PRIVATE_1.pdf").write_bytes(self.pdf.read_bytes())
        (inbox / "PRIVATE_2.pdf").write_bytes(b"PRIVATE")
        with patch.object(building_intake, "HOME", self.root):
            out = io.StringIO()
            err = io.StringIO()
            with contextlib.redirect_stdout(out), contextlib.redirect_stderr(err):
                self.assertEqual(building_intake.main([]), 1)
            self.assertNotIn("PRIVATE", out.getvalue() + err.getvalue())
            self.assertNotIn(str(self.root), out.getvalue() + err.getvalue())
            reports = json.loads(out.getvalue())
            self.assertEqual([r["item"] for r in reports], [1, 2])
            self.assertEqual([r["status"] for r in reports], ["extracted", "review"])
            out = io.StringIO()
            with contextlib.redirect_stdout(out):
                self.assertEqual(building_intake.main(["--show-filenames"]), 1)
            self.assertEqual(json.loads(out.getvalue())[1]["file"], "PRIVATE_2.pdf")
            self.assertNotIn(str(self.root), out.getvalue())

    def test_non_ascii_receipt(self):
        self.receipt.write_bytes(b"PRIVATE\xff")
        with self.assertRaisesRegex(ValueError, "Invalid extraction receipt"):
            locate(self.root, self.source, ["306.1"])
