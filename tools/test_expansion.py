import json
import sqlite3
import unittest
from contextlib import closing

from expansion import AUDIT, DATA, ROOT, TOOLS, anchors, csvrows, references
from law import DB, query


class ExpansionTest(unittest.TestCase):
    def test_standard_lookup_for_each_city(self):
        coverage = {r["slug"]: r for r in csvrows(AUDIT / "city-code-coverage.csv")}
        original = {r["slug"] for r in csvrows(AUDIT / "cities.csv") if not r["code_book"]}
        expected = {r["slug"] for r in coverage.values() if r["supplement_sha256"]}
        missing = {r["slug"] for r in csvrows(AUDIT / "expansion-remaining.csv")}
        self.assertEqual((len(coverage), len(expected), len(missing)), (241, 80, 29))
        self.assertEqual(expected | missing, original)
        examples = csvrows(TOOLS / "expansion-examples.csv")
        self.assertEqual({e["slug"] for e in examples}, expected)
        for example in examples:
            slug = example["slug"]
            with self.subTest(city=slug):
                place = "city/" + slug
                rows = query(dict(action="lookup", place=place, citation=example["citation"],
                                  limit=200))["items"]
                self.assertTrue(any(
                    r["book"] == coverage[slug]["book"] and
                    r["provenance"]["document"] == example["document"] and
                    " ".join(r["text"].split()).startswith(example["excerpt"])
                    for r in rows
                ))
                self.assertTrue(all(r["place"] == place for r in rows))

    def test_all_supplemental_text_and_index_offsets(self):
        with closing(sqlite3.connect(DB.as_uri() + "?mode=ro", uri=True)) as db:
            for city in csvrows(AUDIT / "city-code-coverage.csv"):
                if not city["supplement_sha256"]:
                    continue
                slug = city["slug"]
                place = "city/" + slug
                raw = DATA / "Sources" / (slug + ".jsonl")
                sources = {}
                if raw.exists():
                    with raw.open() as f:
                        sources = {r["citation"]: r for r in map(json.loads, f)}
                indexed = iter(db.execute(
                    "SELECT citation,heading,kind,source,pos,scope FROM entries "
                    "WHERE book=? AND place=? ORDER BY id", (city["book"], place)
                ))
                position = count = 0
                with (DATA / "Books" / (slug + ".jsonl")).open("rb") as f:
                    for line in f:
                        row = json.loads(line)
                        self.assertEqual(next(indexed), (
                            row["citation"], row["heading"], row["kind"], row["source"],
                            position, place
                        ))
                        document = row["document"]
                        if document not in sources:
                            matches = db.execute(
                                "SELECT file,pos FROM entries WHERE place=? AND citation=?",
                                (place, document)
                            ).fetchall()
                            self.assertEqual(len(matches), 1, (slug, document))
                            path, offset = matches[0]
                            with (ROOT / path).open("rb") as original:
                                original.seek(offset)
                                sources[document] = json.loads(original.readline())
                        source = sources[document]
                        self.assertEqual(source["citation"], document)
                        self.assertEqual(source["source"], row["source"])
                        self.assertEqual(source["kind"], row["sourceKind"])
                        self.assertEqual(source["text"][row["start"]:row["stop"]].strip(),
                                         row["text"], (slug, document))
                        position += len(line)
                        count += 1
                self.assertIsNone(next(indexed, None))
                self.assertEqual(count, int(city["records"]))

    def test_separate_jurisdictions_and_scope(self):
        for slug, status in [("greenhorn", "charter_only"), ("malin", "historical_only"),
                             ("ashland", "partial"), ("adrian", "missing")]:
            result = query(dict(action="jurisdiction", place="city/" + slug))
            self.assertEqual(result["cityCode"]["scope"], status)
            self.assertEqual(result["coverage"]["codeBook"], result["cityCode"]["book"])
            self.assertEqual(result["coreCoverage"]["codeBook"], "")
        self.assertIsNone(query(dict(action="jurisdiction", place="county/baker"))["cityCode"])
        res = query(dict(action="search", place="city/ashland", term="tenant right to purchase"))
        self.assertTrue(any(r["citation"] == "10.115.040" for r in res["items"]))
        self.assertEqual(query(dict(action="lookup", place="city/haines", citation="14",
                                    book="CitySupplement/ashland"))["items"], [])
        self.assertFalse(any(
            r["city"] == "Haines" and r["document"] == "Publication 022ca433d20878e0"
            for r in csvrows(AUDIT / "expansion-sources.csv")
        ))

    def test_unicode_offsets_duplicate_numbers_and_contents(self):
        text = ("Contents\n1.10.005 Title ........ 1\n"
                "  1.10.005 Title\nThe city’s first rule applies to cafés.\n"
                "§ 1.10.005 Title\nA second edition retains the same number.")
        hits = list(anchors(dict(kind="city_ocr", citation="test", source="", text=text)))
        self.assertEqual([n for n, _, _ in hits], ["1.10.005", "1.10.005"])
        self.assertIn("cafés", text[hits[0][1]:hits[0][2]])
        self.assertEqual(hits[0][2], hits[1][1])
        self.assertEqual(hits[1][2], len(text))

    def test_explicit_reference_and_external_authority(self):
        t = ("   § 1.10.005 Title\nSee section 1.20.030, Chapter 3.10, "
             "ORS 90.300 and OAR 123-001-0001. Also 4.20.010.")
        rows = list(references({"text": t}))
        self.assertEqual([n for n, _, _ in rows], ["1.20.030", "3.10", "4.20.010"])
        self.assertEqual(rows[0][1], t.index("section"))

    def test_publisher_body_is_not_split_at_an_internal_number(self):
        t = "1.05.010 Statement\n2.10.030 is referenced by this section."
        self.assertEqual(list(anchors(dict(kind="web_section", number="1.05.010", text=t))),
                         [("1.05.010", 0, len(t))])


if __name__ == "__main__":
    unittest.main()
