"""Synthetic private page records only. No local PDF required."""

import hashlib
import json
import tempfile
import unittest
from pathlib import Path

from building_page_lookup import locate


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
        self.assertEqual(result["status"], "reviewOnly")
        self.assertEqual(result["candidatePages"], expected)
        self.assertEqual(result["sparsePages"], [1, 2, 3, 4])
        self.assertNotIn("PRIVATE", json.dumps(result))
        self.assertNotIn(self.path.name, json.dumps(result))
        self.lines.pop()
        self.write()
        with self.assertRaises(ValueError):
            locate(self.root, self.source, list(expected), h)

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
