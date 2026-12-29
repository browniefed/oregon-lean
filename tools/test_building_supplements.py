"""Offline checks of the BCD supplement index. Only the regeneration test needs .sources."""

import csv
import hashlib
import json
import re
import unittest
from collections import Counter
from unittest.mock import patch

import building_supplements as bs
from building_supplements import supplements

ALLOWED = {
    "id",
    "citation",
    "type",
    "number",
    "programs",
    "disciplines",
    "crossProgram",
    "topic",
    "url",
    "document",
    "rescinded",
    "duplicateCitation",
    "status",
    "sha256",
    "experimentalChecks",
    "electricalStatus",
}
MISSING = "https://www.oregon.gov/bcd/codes-stand/Documents/res-techb-ducts.pdf"


def corpus():
    folder = bs.MANIFEST.parent
    manifest = json.loads(bs.MANIFEST.read_text(encoding="utf-8"))
    rows = []
    for chunk in manifest["chunks"]:
        data = (folder / chunk["file"]).read_bytes()
        assert hashlib.sha256(data).hexdigest() == chunk["sha256"]
        rows += [json.loads(line) for line in data.decode("utf-8").splitlines()]
    return manifest, rows


class Integrity(unittest.TestCase):
    def setUp(self):
        self.all = supplements({})
        self.records = self.all["records"]

    def test_electrical_withdrawal(self):
        status = {r["id"]: r["electricalStatus"] for r in self.records if "electricalStatus" in r}
        self.assertEqual(set(status), {38, 42, 56, 57, 69, 83, 88, 109})
        self.assertEqual(status[109]["documentDate"], "2024-08-01")
        path = bs.ROOT / "Portland/Corpus/OctoberRules/077.jsonl"
        rule, = [r for r in map(json.loads, path.read_text().splitlines())
                 if r["citation"] == "OAR 918-305-0005"]
        for info in status.values():
            self.assertEqual(info["status"], "withdrawn")
            self.assertLess(info["documentDate"], info["effective"])
            self.assertEqual(info["source"], rule["source"])
            self.assertEqual(info["textSha256"], hashlib.sha256(rule["text"].encode()).hexdigest())
        mixed, = [r for r in self.records if r["id"] == 38]
        self.assertIn("residential", mixed["disciplines"])
        self.assertFalse(mixed["rescinded"])
        self.assertEqual(bs.electrical_status({**mixed, "sha256": "changed"})["status"], "reviewOnly")
        self.assertEqual(bs.electrical_status({"id": 42})["status"], "reviewOnly")

    def test_withdrawal_keeps_other_programs(self):
        doc = next(r for r in self.records if r["id"] == 38)
        rows = [
            {
                "rule": program,
                "discipline": program,
                "edition": edition,
                "status": "experimental",
                "provision": "example",
                "source": doc["url"],
                "sha256": doc["sha256"],
            }
            for program, edition in (
                ("residential", "2023 ORSC"),
                ("electrical", "2026 OESC"),
            )
        ]
        with patch.object(bs.csv, "DictReader", return_value=rows):
            bs.attach_checks([doc], None)
            self.assertEqual([c["rule"] for c in doc["experimentalChecks"]], ["residential"])
            bs.attach_checks([doc], "electrical")
            self.assertEqual(doc["experimentalChecks"], [])

    def test_dispatch(self):
        from law import query

        request = {
            "action": "buildingSupplements",
            "discipline": "mechanical",
            "search": "refrigerant pipe",
        }
        result = query(request)
        self.assertEqual(result, supplements(request))
        self.assertEqual([r["id"] for r in result["records"]], [112])

    def test_counts(self):
        self.assertEqual(self.all["count"], 117)
        self.assertEqual(self.all["source"]["records"], 117)
        self.assertEqual(sorted(r["id"] for r in self.records), list(range(1, 118)))
        self.assertEqual(
            self.all["types"],
            {
                "Alternate method": 19,
                "Appeal decision": 12,
                "Code interpretation": 77,
                "Technical bulletin": 9,
            },
        )
        self.assertEqual(
            {p["program"]: p["records"] for p in self.all["programs"]},
            {
                "Structural / OSSC": 44,
                "Residential / ORSC": 26,
                "Electrical / OESC": 19,
                "Plumbing / OPSC": 16,
                "Mechanical / OMSC": 7,
                "Energy efficiency": 7,
                "Elevator": 15,
                "Boilers and Pressure Vessels / OBPVSC": 2,
                "Manufactured dwelling": 1,
            },
        )
        self.assertEqual(sum(r["crossProgram"] for r in self.records), 19)

    def test_hashes_match_manifest(self):
        manifest, _ = corpus()
        hashed = [r for r in self.records if r["document"] == "hashed"]
        self.assertEqual(len(hashed), 116)
        for r in hashed:
            self.assertRegex(r["sha256"], "^[0-9a-f]{64}$")
            self.assertEqual(r["sha256"], manifest["sources"][r["url"]])
        self.assertEqual(self.all["source"]["sha256"], manifest["sources"][bs.LIST])

    def test_missing_document_is_flagged_without_hash(self):
        missing = [r for r in self.records if r["document"] == "missing"]
        self.assertEqual([r["url"] for r in missing], [MISSING])
        self.assertNotIn("sha256", missing[0])
        self.assertEqual(self.all["missingDocuments"], 1)

    def test_unverified_hash_is_withheld(self):
        original = bs.manifest
        bs.manifest = dict
        try:
            records = bs.entries()
        finally:
            bs.manifest = original
        self.assertTrue(all(r["document"] == "missing" for r in records))
        self.assertFalse(any("sha256" in r for r in records))

    def test_matches_corpus_records(self):
        manifest, rows = corpus()
        self.assertEqual(manifest["records"], 117)
        self.assertEqual(manifest["kinds"], {"agency_document": 116, "link": 1})
        kinds = {r["source"]: r["kind"] for r in rows}
        self.assertEqual(len(kinds), 117)
        self.assertEqual(
            sorted((r["citation"], r["source"]) for r in rows),
            sorted((r["citation"], r["url"]) for r in self.records),
        )
        for r in self.records:
            self.assertEqual(
                kinds[r["url"]],
                "link" if r["document"] == "missing" else "agency_document",
            )

    def test_duplicate_citations_are_preserved(self):
        citations = Counter(r["citation"] for r in self.records)
        self.assertEqual(len(citations), 101)
        self.assertEqual(len({r["url"] for r in self.records}), 117)
        for r in self.records:
            self.assertEqual(r["duplicateCitation"], citations[r["citation"]] > 1)
        self.assertEqual(self.all["duplicateCitations"], 29)
        shared = [
            r for r in self.records if r["citation"] == "BCD Alternate method 09-01"
        ]
        self.assertEqual(len(shared), 3)
        self.assertEqual(len({(r["id"], r["url"]) for r in shared}), 3)

    def test_rescinded(self):
        rescinded = [r for r in self.records if r["rescinded"]]
        self.assertEqual([r["id"] for r in rescinded], [50, 87, 89, 106, 107, 110])
        self.assertEqual(self.all["rescinded"], 6)
        for r in self.records:
            marked = r["number"].startswith("R ") or "rescind" in r["topic"].lower()
            self.assertEqual(r["rescinded"], marked)

    def test_experimental_links(self):
        by_id = {r["id"]: r for r in self.records}
        self.assertEqual(
            {r["rule"] for r in by_id[103]["experimentalChecks"]},
            {
                "hpwhCold",
                "hpwhFreeze",
                "hpwhOutlet",
                "hpwhDisposal",
                "hpwhInstructions",
            },
        )
        self.assertEqual(len(by_id[117]["experimentalChecks"]), 21)
        self.assertIn("rtuWeight", {r["rule"] for r in by_id[59]["experimentalChecks"]})
        self.assertIn(
            "shaftRated", {r["rule"] for r in by_id[112]["experimentalChecks"]}
        )
        resident = supplements({"discipline": "residential", "search": "23-02"})
        self.assertEqual(
            next(r for r in resident["records"] if r["id"] == 103)[
                "experimentalChecks"
            ],
            [],
        )
        for override in (
            {"rescinded": True},
            {"url": by_id[59]["url"]},
            {"sha256": "0" * 64},
            {"document": "missing"},
        ):
            altered = dict(by_id[103], **override)
            bs.attach_checks([altered], None)
            self.assertEqual(altered["experimentalChecks"], [])

    def test_cross_discipline_source_links(self):
        record = next(r for r in self.records if r["id"] == 19)
        self.assertEqual(record["disciplines"], ["structural"])
        self.assertEqual(len(record["experimentalChecks"]), 5)
        self.assertTrue(
            all(c["discipline"] == "accessibility" for c in record["experimentalChecks"])
        )
        filtered = supplements({"discipline": "structural", "search": "17-01"})
        same = next(r for r in filtered["records"] if r["id"] == 19)
        self.assertEqual(same["experimentalChecks"], [])

    def test_every_verified_document_links_its_registered_checks(self):
        with (bs.ROOT / "audit/building-checks.csv").open(newline="", encoding="utf-8") as f:
            checks = [row for row in csv.DictReader(f) if row["status"] == "experimental"]
        for doc in self.records:
            expected = {
                c["rule"]
                for c in checks
                if not doc["rescinded"]
                and doc["document"] == "hashed"
                and c["sha256"] == doc["sha256"]
                and c["source"].partition("#")[0] == doc["url"]
            }
            self.assertEqual({c["rule"] for c in doc["experimentalChecks"]}, expected, doc["id"])

    def test_review_only_and_private(self):
        self.assertEqual(self.all["status"], "reviewOnly")
        self.assertIn("Review only", self.all["notice"])
        for r in self.records:
            self.assertLessEqual(set(r), ALLOWED)
            self.assertEqual(r["status"], "reviewOnly")
            self.assertLess(len(r["topic"]), 100)
            self.assertTrue(r["url"].startswith("https://www.oregon.gov/bcd/"))
        with bs.INDEX.open(newline="", encoding="utf-8") as f:
            self.assertEqual(csv.DictReader(f).fieldnames, bs.FIELDS)
        text = bs.INDEX.read_text(encoding="utf-8") + json.dumps(self.all)
        self.assertIsNone(
            re.search("Author|Editor|GUID|@|Modified|Created|_x0020_", text)
        )

    def test_serializable_and_stable(self):
        self.assertEqual(json.loads(json.dumps(self.all)), self.all)
        self.assertEqual(supplements({}), self.all)

    @unittest.skipUnless(bs.CACHE.exists(), "needs cached agency list")
    def test_index_regenerates_from_cache(self):
        self.assertEqual(bs.build(), bs.INDEX.read_text(encoding="utf-8"))


class Filtering(unittest.TestCase):
    def test_every_discipline(self):
        expected = {
            "structural": 44,
            "residential": 26,
            "electrical": 19,
            "plumbing": 16,
            "mechanical": 7,
            "energy": 7,
            "elevator": 15,
            "boiler": 2,
            "manufactured": 1,
            "accessibility": 0,
            "fire": 0,
        }
        self.assertEqual(set(expected), set(supplements({})["disciplines"]))
        for discipline, count in expected.items():
            found = supplements({"discipline": discipline})
            self.assertEqual(found["count"], count, discipline)
            self.assertEqual(found["discipline"], discipline)
            self.assertEqual("gap" in found, count == 0)
            for r in found["records"]:
                self.assertIn(discipline, r["disciplines"])

    def test_inventory_disciplines_are_accepted(self):
        with (bs.ROOT / "audit/building-editions.csv").open(newline="") as f:
            names = {r["discipline"] for r in csv.DictReader(f)}
        self.assertLessEqual(names, set(bs.DISCIPLINES))

    def test_cross_program_record_appears_under_each(self):
        for discipline in ("residential", "structural"):
            found = supplements({"discipline": discipline, "search": "R-3 expansion"})
            self.assertEqual([r["id"] for r in found["records"]], [117])
            record = found["records"][0]
            self.assertTrue(record["crossProgram"])
            self.assertEqual(
                record["programs"], ["Residential / ORSC", "Structural / OSSC"]
            )
            self.assertEqual(
                [p["program"] for p in found["programs"]],
                ["Structural / OSSC", "Residential / ORSC"],
            )

    def test_search(self):
        found = supplements({"search": "REFRIGERANT  shaft"})
        self.assertEqual([r["id"] for r in found["records"]], [112])
        self.assertEqual(found["records"][0]["citation"], "BCD Alternate method 25-01")
        self.assertEqual(supplements({"search": "appeal decision"})["count"], 12)
        self.assertEqual(supplements({"search": "OBPVSC"})["count"], 2)
        self.assertEqual(supplements({"search": "no such topic"})["records"], [])
        self.assertEqual(supplements({"search": "  "})["count"], 117)
        narrowed = supplements({"discipline": "plumbing", "search": "refrigerant"})
        self.assertEqual(narrowed["count"], 0)
        self.assertNotIn("gap", narrowed)

    def test_invalid_requests(self):
        for request in ({"discipline": "zoning"}, {"discipline": ""}, {"search": 7}):
            with self.assertRaises(ValueError):
                supplements(request)


if __name__ == "__main__":
    unittest.main()
