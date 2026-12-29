"""Check Oregon's boiler and elevator adoption references independently of publisher text."""

import importlib.util
import unittest
from collections import Counter

import specialty_locators as sp
from building_inventory import inventory, records

PDFS = [sp.cached(d) for d in ("boiler", "elevator")]


class Specialty(unittest.TestCase):
    def test_standards(self):
        for discipline, authority, standards in [
            ("boiler", "OAR 918-225-0430", 9),
            ("elevator", "OAR 918-400-0455", 7),
        ]:
            r = inventory({"discipline": discipline})
            self.assertEqual(r["locatorCounts"][authority], standards)
            self.assertEqual(len(r["editions"]), 1)
            self.assertEqual(r["editions"][0]["authority"], authority)
            self.assertFalse(r["complete"])

        def ref(d, prefix):
            return inventory({"discipline": d, "prefix": prefix})["locators"]

        self.assertEqual(
            [
                (x["identifier"], x["standardEdition"])
                for x in ref("boiler", "ASME B31.")
            ],
            [
                ("ASME B31.1", "2024"),
                ("ASME B31.3", "2022"),
                ("ASME B31.5", "2022"),
                ("ASME B31.9", "2023"),
            ],
        )
        self.assertIn("XIII", ref("boiler", "ASME BPVC")[0]["topic"])
        self.assertEqual(
            ref("elevator", "ASME A17.7")[0]["standardEdition"], "2007 (R2012)"
        )
        self.assertFalse(ref("elevator", "ASME B31."))

    def test_amendments(self):
        rows = list(sp.read(sp.SNAPSHOT, sp.SNAPSHOT_SHA256))
        self.assertEqual(
            Counter(x["part"] for x in rows), {"1": 13, "2": 9, "3": 1, "4": 1, "": 49}
        )
        self.assertEqual(
            len({(r["discipline"], r["part"], r["identifier"]) for r in rows}),
            len(rows),
        )
        for area, prefix, part, page in [
            ("boiler", "Supplement 3", "1", 2),
            ("boiler", "1.6.3", "1", 1),
            ("elevator", "Appendix A", "", 6),
            ("elevator", "2.2.3.1", "", 1),
        ]:
            r = inventory({"discipline": area, "prefix": prefix})
            (row,) = r["locators"]
            table, standard, authority, url, digest = sp.TABLES[area]
            self.assertEqual(r["sources"][table], url)
            self.assertIn(authority, r["sources"])
            self.assertEqual(
                (row["page"], row["part"], row["sha256"]), (page, part, digest)
            )
            self.assertEqual((row["standard"], row["authority"]), (standard, authority))
            self.assertTrue(
                row["gap"] and row["scope"] == "review" and not row["rules"]
            )

    def test_drift(self):
        with self.assertRaises(ValueError):
            sp.read(sp.STANDARDS, sp.SNAPSHOT_SHA256)
        with self.assertRaises(ValueError):
            sp.generate(sp.STANDARDS, sp.SNAPSHOT)
        rules = [r for r in records("OctoberRules", "077") if r["citation"] in sp.RULES]
        for rule in rules:
            with self.subTest(citation=rule["citation"]), self.assertRaises(ValueError):
                sp.catalog(
                    set(sp.TABLES),
                    [dict(r, text="changed") if r == rule else r for r in rules],
                    {},
                    [],
                    {},
                )

    @unittest.skipUnless(
        all(p.is_file() for p in PDFS) and importlib.util.find_spec("fitz"),
        "Optional BCD PDFs and PyMuPDF",
    )
    def test_regenerate(self):
        self.assertEqual(sp.generate(*PDFS), sp.SNAPSHOT.read_bytes())
