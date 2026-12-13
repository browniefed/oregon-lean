import hashlib
import json
import sqlite3
import unittest
from contextlib import closing

from audit import scope
from expansion import AUDIT, DATA, ROOT, TOOLS, anchors, csvrows, references, select_instruments
from law import DB, query


class ExpansionTest(unittest.TestCase):
    def test_handoff_partitions_the_original_29(self):
        inventory = {r["city"]: r for r in csvrows(AUDIT / "city-code-coverage.csv")}
        rows = csvrows(AUDIT / "expansion-handoff.csv")
        remaining = {r["city"] for r in csvrows(AUDIT / "expansion-remaining.csv")}
        new = {r["city"] for r in csvrows(AUDIT / "expansion.csv") if r["group"] == "6"}
        self.assertEqual(len(rows), 29)
        self.assertEqual({r["city"] for r in rows}, remaining | new)
        for r in rows:
            self.assertEqual(inventory[r["city"]]["scope"], r["scope"])
            self.assertTrue(r["next_step"] and r["state_profile"].startswith("https://sos.oregon.gov/"))
        self.assertEqual(sum(r["scope"] == "historical_only" for r in rows), 14)

    def test_followup_pdf_manifest(self):
        cities = {r["city"] for r in csvrows(AUDIT / "expansion-handoff.csv")}
        sources = {(r["city"], r["document"]): r for r in csvrows(AUDIT / "expansion-sources.csv")
                   if r["city"] in cities and r["kind"] != "web_section"}
        files = csvrows(AUDIT / "expansion-files.csv")
        self.assertEqual(len({r["file"] for r in files}), len(files))
        for item in files:
            self.assertRegex(item["sha256"], "^[0-9a-f]{64}$")
            self.assertGreater(int(item["pages"]), 0)
            if item["status"] in {"context", "confirm-adoption"}:
                self.assertFalse(item["document"])
                continue
            source = sources.pop((item["city"], item["document"]))
            if item["status"] == "archived":
                self.assertEqual(source["kind"], "planning_archive")
            else:
                self.assertEqual(item["status"], "published")
                self.assertEqual(item["sha256"], source["file_sha256"])
                self.assertEqual(item["download"], source["source"])
                self.assertGreaterEqual(int(item["pages"]), int(source["pages"]))
        self.assertFalse(sources)

    def test_only_selected_archival_text_contributes_references(self):
        prefix = "County ordinance. See § 1.12.030.\n"
        body = "City ordinance adopted. See § 2.34.050."
        doc = dict(text=prefix + body + "\nStaff report § 3.45.060", kind="planning_archive",
                   citation="archive", source="https://example.org")
        part = dict(document="archive", number="Ordinance 10", sections="0", start=len(prefix),
                    stop=len(prefix + body), sha256=hashlib.sha256(body.encode()).hexdigest())
        select_instruments(doc, [part])
        self.assertEqual(list(anchors(doc)), [("Ordinance 10", len(prefix), len(prefix + body))])
        self.assertEqual(list(references(doc)), [("2.34.050", doc["text"].index("§ 2"), body)])
        with self.assertRaises(ValueError):
            select_instruments(doc, [part, part])
        with self.assertRaises(ValueError):
            select_instruments(dict(doc, text=doc["text"].replace("City", "Town")), [part])

    def test_mount_angel_numbered_sections_and_separate_ordinances(self):
        self.assertEqual(scope("CitySupplement/mount-angel", "Charter 1"), "city/mount-angel")
        self.assertEqual(scope("CitySupplement/mount-angel", "Charter 2-101"), "shared")
        with (DATA / "Sources/mount-angel.jsonl").open() as f:
            docs = list(map(json.loads, f))
        sections = {r["number"]: r for r in docs if r["kind"] == "web_section"}
        self.assertEqual(len(sections), 569)
        self.assertEqual({n for n in sections if n.startswith("Charter ")},
                         {f"Charter {i}" for i in range(1, 47)})
        for number, record in sections.items():
            label, heading, body = record["text"].split("\n", 2)
            self.assertEqual(label.replace("§\u00a0", "").replace("SECTION ", "Charter "), number)
            self.assertTrue(heading and body.strip())
        self.assertEqual({r["instrument"] for r in docs if "instrument" in r},
                         {f"Ordinance {n}" for n in (783, 785, 786, 787, 788)})

    def test_mount_angel_legacy_leads_preserve_unmatched_occurrences(self):
        with (DATA / "Sources/mount-angel.jsonl").open() as f:
            texts = {r["citation"]: r["text"] for r in map(json.loads, f)}
        raw = {(r["document"], r["offset"], r["target"])
               for r in csvrows(AUDIT / "expansion-unmatched.csv") if r["city"] == "Mount Angel"}
        leads = csvrows(AUDIT / "mount-angel-crosswalk.csv")
        self.assertEqual((len(raw), len(leads)), (216, 213))
        for r in leads:
            raw.remove((r["document"], r["offset"], r["prior"]))
            self.assertTrue(texts[r["document"]][:int(r["offset"])].endswith("1993 Code, "))
        self.assertEqual({n for _, _, n in raw}, {"1-13", "92.06", "33.33"})

    def test_standard_lookup_for_each_city(self):
        coverage = {r["slug"]: r for r in csvrows(AUDIT / "city-code-coverage.csv")}
        original = {r["slug"] for r in csvrows(AUDIT / "cities.csv") if not r["code_book"]}
        expected = {r["slug"] for r in coverage.values() if r["supplement_sha256"]}
        missing = {r["slug"] for r in csvrows(AUDIT / "expansion-remaining.csv")}
        self.assertEqual((len(coverage), len(expected), len(missing)), (241, 100, 9))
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
