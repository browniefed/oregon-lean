"""Publisher page pointers remain separate from source review and rule counts."""

import csv
import importlib.util
import unittest
from collections import Counter

import building_contents as contents
from law import query


class Contents(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.rows = list(contents.read(contents.SNAPSHOT.read_bytes()))

    def test_pins(self):
        with self.assertRaises(ValueError):
            contents.read(contents.SNAPSHOT.read_bytes() + b"\n")
        for sku in contents.BOOKS:
            with self.assertRaises(ValueError):
                contents.extract(sku, b"another printing")
        with (contents.ROOT / "audit/building-isbns.csv").open() as f:
            urls = {r["source"] for r in csv.DictReader(f)}
        self.assertEqual(len(self.rows), 2149)
        self.assertEqual(
            Counter(row["sku"] for row in self.rows),
            {sku: b.sections for sku, b in contents.BOOKS.items()},
        )
        self.assertEqual(
            len({(r["sku"], r["identifier"]) for r in self.rows}), len(self.rows)
        )
        for sku, book in contents.BOOKS.items():
            self.assertIn(contents.BASE + sku + "-TOC.pdf", urls)
            for r in self.rows:
                if r["sku"] == sku:
                    self.assertTrue(book.first <= int(r["page"]) <= book.last)
                    self.assertRegex(r["printedPage"], r"^(?:[A-Z0-9]{1,3}-)?[0-9]+$")

    def pairs(self, sku):
        return {r["identifier"]: r["printedPage"] for r in self.rows if r["sku"] == sku}

    def test_edition_differences(self):
        oregon = self.pairs("5141L25")
        portland = self.pairs("5145F26")
        self.assertEqual(set(oregon) ^ set(portland), {"3314"})
        self.assertEqual(portland["3314"], "398")
        self.assertEqual(sum(portland[k] != v for k, v in oregon.items()), 10)
        self.assertEqual(self.pairs("9033S17"), self.pairs("9033S175thptg"))
        self.assertEqual(self.pairs("5102L25")["410"], "106")
        self.assertEqual(self.pairs("5110L23")["NA1109"], "11-12")
        self.assertIn("NF1116", self.pairs("5110L23"))
        self.assertEqual(self.pairs("5130L25")["C-C101"], "317")
        self.assertEqual(
            {r["identifier"] for r in self.rows if r["kind"] == "reserved"},
            {
                "419",
                "1107",
                "3305",
                "3306",
                "R103",
                "G2439",
                "G2452",
                "113",
                "927",
                "931",
                "C632",
            },
        )

    def test_api(self):
        def lookup(**kwargs):
            return query({"action": "buildingInventory", **kwargs})

        response = lookup(discipline="mechanical", prefix="502.16")
        result = response["publisherContents"]
        self.assertEqual(set(result["books"]), {"5130L25"})
        self.assertEqual(
            result["matches"],
            [
                {
                    "sku": "5130L25",
                    "identifier": "502",
                    "page": 6,
                    "printedPage": "50",
                    "kind": "section",
                }
            ],
        )
        self.assertFalse(response["complete"])
        self.assertFalse(set(response["locatorCounts"]) & set(result["books"]))
        self.assertNotIn("matches", lookup(discipline="fire")["publisherContents"])
        self.assertFalse(
            lookup(discipline="electrical", prefix="404")["publisherContents"][
                "matches"
            ]
        )
        self.assertEqual(
            len(
                lookup(discipline="accessibility", prefix="404.2")["publisherContents"][
                    "matches"
                ]
            ),
            2,
        )
        self.assertFalse(
            lookup(discipline="fire", prefix="33140")["publisherContents"]["matches"]
        )
        self.assertEqual(
            lookup(discipline="mechanical", prefix="c406.4.1")["publisherContents"][
                "matches"
            ][0]["printedPage"],
            "222",
        )

    @unittest.skipUnless(
        importlib.util.find_spec("fitz"), "optional publisher PDF verification"
    )
    def test_reproduction(self):
        if not all(
            (contents.CACHE / f"{sku}-TOC.pdf").is_file() for sku in contents.BOOKS
        ):
            self.skipTest("publisher PDFs absent")
        self.assertEqual(
            contents.generate(contents.CACHE), contents.SNAPSHOT.read_bytes()
        )
