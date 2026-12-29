"""Offline checks that Appendix Q stays a local election with no presumed adoption."""

import importlib.util
import os
import tempfile
import unittest
from collections import Counter
from pathlib import Path
from unittest import mock

import ossc_appendix_q as appq

PDF = Path(os.environ.get("OSSC_APPENDIX_Q_PDF", appq.CACHE))


class AppendixQ(unittest.TestCase):
    def test_identifiers_only(self):
        rows = list(appq.decode(appq.encode(appq.LOCATIONS)))
        self.assertEqual(tuple(rows[0]), appq.FIELDS)
        self.assertEqual(len(rows), 16)
        for row in rows:
            self.assertRegex(
                row["identifier"],
                r"^(?:APPENDIX Q|Q101(?:\.[12])?|Q101\.2 item (?:[1-9]|10))$",
            )
            self.assertEqual(row["page"], "1")
        self.assertEqual(
            Counter(r["kind"] for r in rows),
            {"appendix": 3, "section": 1, "subsection": 2, "item": 10},
        )
        self.assertEqual(
            Counter(r["marker"] for r in rows),
            {"heading": 4, "adoption-notice": 1, "user-note": 1, "numbered": 10},
        )
        self.assertEqual(len({(r["identifier"], r["marker"]) for r in rows}), len(rows))
        self.assertEqual(
            [r["identifier"] for r in rows if r["kind"] == "item"],
            [f"Q101.2 item {n}" for n in range(1, 11)],
        )

    def test_catalog(self):
        earlier = ("structural", "BCD 25ossc-errata", "202", "source-locator", None)
        sources, index, topics = {"other": "kept"}, [earlier], {0: {"kept": True}}
        self.assertIsNone(appq.catalog(sources, index, topics))
        self.assertEqual(sources, {"other": "kept", appq.SOURCE: appq.URL})
        self.assertEqual((index[0], topics[0]), (earlier, {"kept": True}))
        self.assertEqual(len(index), 17)
        self.assertEqual(sorted(topics), list(range(17)))
        for position, item in enumerate(index[1:], 1):
            discipline, source, identifier, scope, page = item
            self.assertEqual(
                (discipline, source, scope, page),
                ("structural", "BCD 25ossc-appq", "local-election", 1),
            )
            self.assertEqual(identifier, appq.LOCATIONS[position - 1][0])
            topic = topics[position]
            self.assertEqual(
                set(topic),
                {
                    "kind",
                    "marker",
                    "edition",
                    "sha256",
                    "verified",
                    "statewide",
                    "localAdoption",
                    "rules",
                    "gap",
                },
            )
            self.assertEqual(topic["kind"], appq.LOCATIONS[position - 1][1])
            self.assertEqual(topic["sha256"], appq.PDF_SHA256)
            self.assertEqual(topic["rules"], [])
            self.assertIs(topic["statewide"], False)
            self.assertIsNone(topic["localAdoption"])
            self.assertIn("Not adopted statewide", topic["gap"])
            self.assertIn("municipal adoption", topic["gap"])
            self.assertIn("fire service approval", topic["gap"])
        self.assertEqual(index[2][2:], ("APPENDIX Q", "local-election", 1))
        self.assertEqual(topics[2]["marker"], "adoption-notice")

    def test_no_adoption_or_text(self):
        sources, index, topics = {}, [], {}
        appq.catalog(sources, index, topics)
        self.assertFalse({i[3] for i in index} - {"local-election"})
        # One shared gap is the only prose. Nothing names a jurisdiction or a limit.
        self.assertEqual({t["gap"] for t in topics.values()}, {appq.GAP})
        for value in [appq.GAP, *(i[2] for i in index)]:
            self.assertNotRegex(value, r"(?i)portland|city of|county|feet|stories")
            self.assertNotRegex(value.replace("Q101", ""), r"\d{3}")
        self.assertEqual(appq.SNAPSHOT_SHA256[:12], "7d74bc8aed34")
        self.assertEqual(appq.PDF_SHA256[:12], "7fb9506c74f2")
        self.assertTrue(appq.URL.endswith("/25ossc-appq.pdf"))

    def test_wrong_source(self):
        with self.assertRaises(ValueError):
            list(appq.decode(appq.encode(appq.LOCATIONS) + b"extra"))
        changed = appq.LOCATIONS + (("Q102", "section", 1, "heading"),)
        with mock.patch.object(appq, "LOCATIONS", changed):
            index = []
            with self.assertRaises(ValueError):
                appq.catalog({}, index, {})
            self.assertEqual(index, [])
        with tempfile.TemporaryDirectory() as tmp:
            path = Path(tmp) / "other.pdf"
            path.write_bytes(b"other")
            with self.assertRaises(ValueError):
                appq.generate(path)

    def test_labels(self):
        def span(text, font="ArialMT", size=10.0):
            return {"text": text, "font": font, "size": size}

        def found(spans, left=68.4, subsection="Q101.2"):
            return list(appq.labels(spans, left, subsection))

        self.assertEqual(
            found([span("3. Placeholder")], left=77.4),
            [("Q101.2 item 3", "item", "numbered")],
        )
        # A wrapped line, a line before any subsection and body text are not items.
        self.assertEqual(found([span("3. Placeholder")], left=95.4), [])
        self.assertEqual(
            found([span("3. Placeholder")], left=77.4, subsection=None), []
        )
        self.assertEqual(found([span("Appendix Q placeholder")]), [])
        self.assertEqual(
            found([span("Appendix Q placeholder", "Arial-ItalicMT")]),
            [("APPENDIX Q", "appendix", "adoption-notice")],
        )
        self.assertEqual(found([span("Q101.1 placeholder")]), [])
        self.assertEqual(
            found([span("Q101.1 Placeholder.", "Arial-BoldMT")]),
            [("Q101.1", "subsection", "heading")],
        )
        self.assertEqual(found([span(" ")]), [])

    @unittest.skipUnless(
        importlib.util.find_spec("fitz") and PDF.is_file(),
        "requires reviewed PDF and PyMuPDF",
    )
    def test_regenerate(self):
        self.assertEqual(appq.generate(PDF), appq.encode(appq.LOCATIONS))


if __name__ == "__main__":
    unittest.main()
