"""Offline checks for the bundled LOCUS edition and its separate audit."""

import csv
import hashlib
import json
import unittest
from pathlib import Path

from law import query

ROOT = Path("supplements/locus")
INFO = json.loads((ROOT / "collection.json").read_text())


class LocusTests(unittest.TestCase):
    def test_lookup(self):
        q = dict(action="locus", place="city/salem", citation="1.010")
        result = query(q)
        self.assertEqual(result["collection"]["license"], "CC-BY-NC-4.0")
        self.assertIn("Peskoff", result["collection"]["attribution"])
        self.assertTrue(result["collection"]["modifications"])
        self.assertEqual(result["items"][0]["book"], "CitySalem")
        self.assertIn("Salem", result["items"][0]["text"])
        self.assertEqual(query(dict(q, citation="nonexistent"))["items"], [])
        with self.assertRaises(ValueError):
            query(dict(q, place="county/salem"))

    def test_sources(self):
        self.assertIn(INFO["source"], (ROOT / "README.md").read_text())
        self.assertIn(INFO["licenseUrl"], (ROOT / "README.md").read_text())
        self.assertIn(
            "Attribution-NonCommercial 4.0", (ROOT / "LICENSE-CC-BY-NC-4.0.txt").read_text()
        )
        self.assertEqual(len(INFO["books"]), 32)
        for filename, expected in INFO["files"].items():
            self.assertEqual(hashlib.sha256((ROOT / filename).read_bytes()).hexdigest(), expected)
        records = {}
        for place, book in INFO["books"].items():
            path = ROOT / "LocusOR" / book
            manifest = json.loads((path / "manifest.json").read_text())
            self.assertEqual(manifest["book"], book)
            count = 0
            for part in manifest["chunks"]:
                data = (path / part["file"]).read_bytes()
                self.assertEqual(hashlib.sha256(data).hexdigest(), part["sha256"])
                lines = data.splitlines()
                self.assertEqual(len(lines), part["count"])
                for line in lines:
                    row = json.loads(line)
                    key = row["source"]
                    self.assertIn(key.split("#")[0], manifest["sources"])
                    self.assertNotIn(key, records)
                    records[key] = (place, row)
                    count += 1
            self.assertEqual(count, manifest["records"])
        self.assertEqual(len(records), INFO["records"])
        with (ROOT / "sections.csv").open() as f:
            seen = set()
            for r in csv.DictReader(f):
                key = f'{r["source"]}#document={r["document"]}&section={r["section_index"]}'
                place, row = records[key]
                self.assertEqual(
                    (r["place"], r["citation"], r["kind"]), (place, row["citation"], row["kind"])
                )
                self.assertNotIn(key, seen)
                seen.add(key)
            self.assertEqual(seen, records.keys())
        for name in ("body-candidates.csv", "unmatched.csv"):
            with (ROOT / name).open() as f:
                for r in csv.DictReader(f):
                    place, row = records[r["source"]]
                    self.assertEqual((r["place"], r["citation"]), (place, row["citation"]))
                    self.assertEqual(row["kind"], "secondary")
                    if name == "unmatched.csv":
                        self.assertTrue(row["text"].startswith(r["as_printed"], int(r["offset"])))
