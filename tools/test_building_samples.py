"""Offline audit of the two Oregon publisher sample indexes."""

import hashlib
import importlib.util
import re
import unittest
from copy import deepcopy

from building_inventory import SAMPLES, inventory, rows, sample_links
from manufactured_locators import cached


class SampleIndex(unittest.TestCase):
    def setUp(self):
        self.register = {
            row["rule"]: row
            for row in rows("building-checks.csv")
            if row["status"] == "experimental"
        }

    def test_sample_links(self):
        for name in SAMPLES:
            items = rows(name)
            self.assertEqual(len(items), 36)
            sample_links(name, items, self.register)
            first = next(r for r in items if r["rules"])
            rule = first["rules"].split()[0]
            for field in ("source", "sha256", "edition", "provision"):
                invalid = {
                    **self.register,
                    rule: {**self.register[rule], field: "wrong"},
                }
                with self.assertRaises(ValueError):
                    sample_links(name, items, invalid)
            for field, value in [
                ("printedPage", "0"),
                ("page", "7"),
                ("rules", ""),
                ("rules", rule + " " + rule),
            ]:
                bad = deepcopy(items)
                bad[items.index(first)][field] = value
                with self.assertRaises(ValueError):
                    sample_links(name, bad, self.register)

    def test_continuation_and_unimplemented_sections(self):
        for area, prefix, pages in [
            ("structural", "304.1", [2, 3]),
            ("structural", "306.2", [3, 4]),
            ("fire", "1001.1", [1]),
        ]:
            records = inventory({"discipline": area, "prefix": prefix})["locators"]
            matches = [
                r
                for r in records
                if r["source"].startswith("ICC 2025") and r["identifier"] == prefix
            ]
            self.assertEqual([r["page"] for r in matches], pages)
            self.assertEqual(matches[0]["scope"], "review")
            if len(pages) > 1:
                self.assertEqual(matches[1]["scope"], "partial")

    @unittest.skipUnless(importlib.util.find_spec("fitz"), "optional PDF reader")
    def test_local_headings(self):
        import fitz

        for name, (product, _, _, digest) in SAMPLES.items():
            with self.subTest(filename=name):
                path = cached(
                    f"https://shop.iccsafe.org/media/wysiwyg/material/{product}L25-Sample.pdf"
                )
                if not path.exists():
                    self.skipTest("optional sample cache")
                self.assertEqual(hashlib.sha256(path.read_bytes()).hexdigest(), digest)
                headings = {}
                with fitz.open(path) as pdf:
                    self.assertEqual(len(pdf), 6)
                    for page in pdf:
                        for match in re.finditer(
                            r"(?m)^(?:\[BE\] )?((?:30[1-7]|100[1-5])(?:\.\d+)+) ",
                            page.get_text(),
                        ):
                            headings.setdefault(match[1], page.number + 1)
                indexed = {}
                for item in rows(name):
                    indexed.setdefault(
                        item["identifier"].partition("(")[0], int(item["page"])
                    )
                self.assertEqual(indexed, headings)
