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
