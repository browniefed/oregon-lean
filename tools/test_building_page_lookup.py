"""Synthetic private page records only. No local PDF required."""

import hashlib
import json
import tempfile
import unittest
from pathlib import Path

from building_page_lookup import locate, scan_contents


class PageLookup(unittest.TestCase):
    def setUp(self):
        temp = tempfile.TemporaryDirectory()
        self.addCleanup(temp.cleanup)
        self.root = Path(temp.name)
        self.source = "f" * 64
        self.path = self.root / (self.source + ".jsonl")
        self.lines = [
            {"sourceSha256": self.source, "pdfPage": i, "blocks": [{"text": line}]}
            for i, line in enumerate(
                [
                    "PRIVATE 1306.1 306.12 306.1.2 M306.1 A306.1 110.26(A)(10)",
                    "PRIVATE §306.1. See 306.1, Table 110.26(A)(1) and N1102.3(2).",
                    "PRIVATE 110.26(A) and 110.26(A)(1). 306.1",
                    "",
                ],
                1,
            )
        ]
        self.write()

    def write(self):
        self.path.write_text("".join(json.dumps(r) + "\n" for r in self.lines))

    def test_exact_private_hits(self):
        expected = {
            "306.1": [2, 3],
            "M306.1": [1],
            "110.26(A)": [3],
            "110.26(A)(1)": [2, 3],
            "N1102.3(2)": [2],
            "404.2.9": [],
        }
        h = hashlib.sha256(self.path.read_bytes()).hexdigest()
        result = locate(self.root, self.source, list(expected), h)
        self.assertEqual(result["digestChecks"], ["suppliedDigest"])
        self.assertIsNone(result["integrityWarning"])
        self.assertEqual(result["status"], "reviewOnly")
        self.assertEqual(result["candidatePages"], expected)
        self.assertEqual(result["sparsePages"], [1, 2, 3, 4])
        self.assertNotIn("PRIVATE", json.dumps(result))
        self.assertNotIn(self.path.name, json.dumps(result))
        self.lines.pop()
        self.write()
        with self.assertRaises(ValueError):
            locate(self.root, self.source, list(expected), h)

    def test_contents_headings(self):
        self.lines[0]["blocks"] = [
            {"text": "PRIVATE 306\nSECTION 304\n304 PRIVATE\n304.1 PRIVATE\n§ C-A101"},
            {"text": "304\nC406.4.1 PRIVATE\n4040\n113 PRIVATE"},
        ]
        self.lines[1]["blocks"] = [
            {"text": "  Section 304—PRIVATE\n§306\nC406 PRIVATE"}
        ]
        self.write()
        h = hashlib.sha256(self.path.read_bytes()).hexdigest()
        result = scan_contents(self.root, self.source, "5130L25", h)
        self.assertEqual(result["status"], "reviewOnly")
        hits = result["possibleHeadingPages"]
        self.assertEqual(len(hits), 241)
        self.assertEqual(
            {k: v for k, v in hits.items() if v},
            {"304": [1, 2], "306": [2], "C-A101": [1], "C406": [2]},
        )
        self.assertNotIn("113", hits)
        self.assertEqual(result["headingCandidatesWithoutCitation"], ["C-A101"])
        self.assertIn("404", result["withoutHeadingCandidate"])
        self.assertNotIn("PRIVATE", json.dumps(result))
        self.assertNotIn(self.path.name, json.dumps(result))
        self.assertEqual(
            locate(self.root, self.source, ["C-A101"])["candidatePages"],
            {"C-A101": [1]},
        )
        self.path.with_suffix(".sha256").write_text(h)
        self.lines.pop()
        self.write()
        with self.assertRaises(ValueError):
            scan_contents(self.root, self.source, "5130L25")

    def test_contents_selection(self):
        for sku in ("unknown", "5130L25-TOC.pdf", "../"):
            with self.assertRaises(ValueError):
                scan_contents(self.root, self.source, sku)
        with self.assertRaises(ValueError):
            scan_contents(self.root, self.source, "5110L23", "0" * 64)
        self.lines[0]["blocks"] = [{"text": "NF1116 PRIVATE\nNA1109\nN1109\nR103"}]
        self.write()
        result = scan_contents(self.root, self.source, "5110L23")
        hits = result["possibleHeadingPages"]
        self.assertEqual([k for k, v in hits.items() if v], ["NA1109", "NF1116"])

    def test_invalid(self):
        for source, keys in [
            ("../" + self.source, ["306.1"]),
            (self.source, []),
            (self.source, ["PRIVATE"]),
            (self.source, ["306.*"]),
        ]:
            with self.assertRaises(ValueError):
                locate(self.root, source, keys)
        for patch in [{"pdfPage": 2}, {"sourceSha256": "0" * 64}, {"blocks": [{}]}]:
            self.lines[0].update(patch)
            self.write()
            with self.assertRaises(ValueError):
                locate(self.root, self.source, ["306.1"])
            self.lines[0] = {"pdfPage": 1, "sourceSha256": self.source, "blocks": []}
        self.path.write_text("PRIVATE")
        with self.assertRaises(ValueError):
            locate(self.root, self.source, ["306.1"])

    def test_no_link(self):
        other = self.path.rename(self.root / "other.jsonl")
        self.path.symlink_to(other)
        with self.assertRaises(ValueError):
            locate(self.root, self.source, ["306.1"])

    def test_ambiguous_page_records(self):
        raw = self.path.read_bytes()
        for before, after in [
            (b'"pdfPage": 1', b'"pdfPage": 2, "pdfPage": 1'),
            (b'"text":', b'"text":"PRIVATE", "text":'),
        ]:
            self.path.write_bytes(raw.replace(before, after, 1))
            with self.assertRaisesRegex(ValueError, "Invalid extraction page"):
                scan_contents(self.root, self.source, "5130L25")

    def test_unverified_cache(self):
        self.lines.pop()
        self.write()
        result = scan_contents(self.root, self.source, "5130L25")
        self.assertEqual(result["digestChecks"], [])
        self.assertIn("trailing", result["integrityWarning"])
        h = hashlib.sha256(self.path.read_bytes()).hexdigest()
        self.path.with_suffix(".sha256").write_text(h)
        result = scan_contents(self.root, self.source, "5130L25", h)
        self.assertEqual(result["digestChecks"], ["localReceipt", "suppliedDigest"])
        self.assertIsNone(result["integrityWarning"])

    def test_padded_page(self):
        self.lines[0]["blocks"] = [{"text": "A" + " " * 90 + "B"}]
        self.write()
        self.assertIn(1, locate(self.root, self.source, ["306.1"])["sparsePages"])

    def test_linked_directory(self):
        link = self.root / "linked"
        link.symlink_to(self.root, target_is_directory=True)
        with self.assertRaises(ValueError):
            locate(link, self.source, ["306.1"])
