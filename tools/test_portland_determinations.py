"""Offline coverage of the Portland Building Official Determination index."""

import importlib.util
import unittest
from unittest.mock import patch

import portland_determinations as bod
from law import query


class Determinations(unittest.TestCase):
    def test_metadata(self):
        with patch.object(bod, "read_source", side_effect=AssertionError):
            result = bod.determinations({})
        self.assertEqual(result["status"], "reviewOnly")
        self.assertIn("Review only", result["notice"])
        self.assertEqual(result["source"]["url"], bod.SOURCE)
        self.assertEqual(result["source"]["records"], 37)
        self.assertEqual(result["count"], 37)
        rows = result["records"]
        for key in ("identifier", "url", "documentUrl", "sha256"):
            self.assertEqual(len({row[key] for row in rows}), 37)
        for row in rows:
            self.assertEqual(
                set(row),
                {
                    "identifier",
                    "topic",
                    "url",
                    "documentUrl",
                    "sha256",
                    "status",
                    "experimentalChecks",
                },
            )
            self.assertEqual(row["status"], "reviewOnly")
            self.assertRegex(row["identifier"], r"^BOD \d\d-\d\d$")
            self.assertTrue(row["topic"])
            number = row["identifier"].split()[1]
            self.assertIn(f"/bod-{number}-", row["url"])
            self.assertIn(f"/bod-{number}-", row["documentUrl"])
            self.assertTrue(row["documentUrl"].endswith("/download"))
            self.assertRegex(row["sha256"], r"^[a-f0-9]{64}$")
        by_id = {row["identifier"]: row for row in rows}
        self.assertEqual(by_id["BOD 17-01"]["topic"], "Shared Stormwater Facilities")
        self.assertIn("/codes-rules-and-guides/", by_id["BOD 16-02"]["url"])
        self.assertEqual(by_id["BOD 25-02"]["topic"], "Seismic Benchmarking")
        self.assertNotIn("BOD 21-02", by_id)

    def test_api_check_links(self):
        for term, prefix in (("06-01", "stallHead"), ("19-08", "dryerLouver")):
            (row,) = query({"action": "portlandDeterminations", "search": term})[
                "records"
            ]
            self.assertEqual(len(row["experimentalChecks"]), 6)
            self.assertTrue(
                all(k.startswith(prefix) for k in row["experimentalChecks"])
            )
        for key in ("documentUrl", "sha256"):
            with patch.object(
                bod.csv,
                "DictReader",
                side_effect=[
                    [{**row, key: "changed"}],
                    [
                        {
                            "rule": "unverified",
                            "status": "experimental",
                            "source": row["documentUrl"],
                            "sha256": row["sha256"],
                        }
                    ],
                ],
            ):
                self.assertEqual(
                    bod.determinations({})["records"][0]["experimentalChecks"], []
                )

    def test_search(self):
        result = bod.determinations({"search": "  SCREENING bod 19-08  "})
        self.assertEqual(result["count"], 1)
        self.assertEqual(result["source"]["records"], 37)
        row = result["records"][0]
        self.assertEqual(row["topic"], "Dryer Vent Screening")
        self.assertEqual(
            row["sha256"],
            "619e224942dfb0da9154814f6bd7b3213bcade0ac1c5299f94dda7bef72067d0",
        )
        self.assertEqual(bod.determinations({"search": "seismic"})["count"], 4)
        self.assertEqual(bod.determinations({"search": "21-02"})["records"], [])
        with self.assertRaises(ValueError):
            bod.determinations({"search": 19})

    def test_unreviewed_index(self):
        with patch.object(bod, "INDEX_SHA256", "0" * 64), self.assertRaises(ValueError):
            bod.determinations({})

    @unittest.skipUnless(importlib.util.find_spec("lxml"), "Optional lxml")
    def test_listing_and_document_selection(self):
        from lxml import html

        tree = html.fromstring(
            """<main><nav><a href="/one">BOD 12-01 Short</a>
            <a href="/two">BOD 12-02: Other</a></nav>
            <article><a href="/one"><span>BOD 12-01: Listed topic</span></a></article></main>"""
        )
        self.assertEqual(
            bod.listings(tree),
            {
                "BOD 12-01": ("Listed topic", "https://www.portland.gov/one"),
                "BOD 12-02": ("Other", "https://www.portland.gov/two"),
            },
        )
        tree = html.fromstring(
            """<main><h1>Building Official Determination 12-01: Topic</h1>
            <article><a href="/form/download">Extra form</a>
            <a href="/doc/download">BOD 12-01: Topic</a></article></main>"""
        )
        self.assertEqual(
            bod.document_url(tree, "BOD 12-01", bod.SOURCE),
            "https://www.portland.gov/doc/download",
        )
        with self.assertRaises(ValueError):
            bod.document_url(tree, "BOD 12-02", bod.SOURCE)

    @unittest.skipUnless(importlib.util.find_spec("fitz"), "Optional PyMuPDF")
    def test_reject_pdf_with_only_a_cross_reference(self):
        import fitz

        with fitz.open() as doc:
            page = doc.new_page()
            page.insert_text((50, 50), "BOD 12-01: Test\nSee BOD 12-02: Other")
            data = doc.tobytes()
        with self.assertRaisesRegex(ValueError, "BOD 12-02"):
            bod.verified_hash("BOD 12-02", data)

    def test_regenerate(self):
        rows = bod.determinations({})["records"]
        paths = [bod.html_path(bod.SOURCE)]
        for row in rows:
            paths.extend([bod.html_path(row["url"]), bod.cached(row["documentUrl"])])
        if not all(path.is_file() for path in paths) or not all(
            importlib.util.find_spec(module) for module in ("fitz", "lxml")
        ):
            self.skipTest("Optional cached Portland pages, PDFs, lxml and PyMuPDF")
        self.assertEqual(bod.generate(), bod.INDEX.read_bytes())


if __name__ == "__main__":
    unittest.main()
