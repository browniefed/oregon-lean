"""Check Oregon's boiler and elevator adoption references independently of publisher text."""

import hashlib
import importlib.util
import re
import unittest
from collections import Counter

import specialty_locators as sp
from building_inventory import inventory, records

PACKET = sp.ROOT / ".sources/next/files" / (hashlib.sha256(sp.BOARD_PACKET.encode()).hexdigest() + ".pdf")
PDFS = [sp.cached(d) for d in ("boiler", "elevator")]


class Specialty(unittest.TestCase):
    def test_beverage_discussions(self):
        rows = inventory({"discipline": "boiler", "prefix": sp.SCHEDULE + "(7)"})["locators"]
        self.assertEqual(len(rows), 1)
        discussions = rows[0]["discussion"]
        self.assertEqual(len(discussions), 2)
        self.assertEqual(rows[0]["sha256"], sp.RULES[sp.SCHEDULE])
        if not importlib.util.find_spec("fitz"):
            self.skipTest("optional PyMuPDF")
        import fitz

        for item, ordinal in zip(discussions, (4, 6)):
            source, page = item["source"].split("#page=")
            self.assertEqual(int(page), ordinal)
            path = PACKET.parent / (hashlib.sha256(source.encode()).hexdigest() + ".pdf")
            if not path.exists():
                self.skipTest("optional Board of Boiler Rules packet")
            self.assertEqual(hashlib.sha256(path.read_bytes()).hexdigest(), item["sha256"])
            with fitz.open(path) as pdf:
                text = " ".join(pdf[ordinal - 1].get_text().lower().split())
                self.assertIn("beverage service", text)
                self.assertIn("internal policy", text)

    def test_standards(self):
        for discipline, authority, standards in [
            ("boiler", "OAR 918-225-0430", 9),
            ("elevator", "OAR 918-400-0455", 7),
        ]:
            r = inventory({"discipline": discipline})
            self.assertEqual(r["locatorCounts"][authority], standards)
            expected = [authority]
            if discipline == "boiler":
                expected.append("ORS 480.525")
            self.assertCountEqual([e["authority"] for e in r["editions"]], expected)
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
            ("elevator", "2.1.4", "", 1),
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
                row["gap"]
                and row["scope"]
                == ("not-adopted" if prefix == "Supplement 3" else "review")
                and not row["rules"]
            )

    def test_oregon_changes(self):
        rows = [
            r
            for prefix in ("1.", "2.", "3.", "4.", "Supplement")
            for r in inventory({"discipline": "boiler", "prefix": prefix})["locators"]
        ]
        self.assertEqual(sum(row["scope"] == "not-adopted" for row in rows), 9)
        amendments = {
            row["identifier"]: row for row in rows if row.get("kind") == "amendment"
        }
        self.assertIn("OSSC Chapter 10", amendments["1.6.3"]["gap"])
        self.assertIn("Items one through six", amendments["4.2.1"]["gap"])
        for key, rules in [
            ("1.7", ["pressureHistoryScrap"]),
            ("2.3.6.11", ["pressureHistoryCycles"]),
            ("4.2.1", ["pressureHistoryRemote"]),
            ("3.4.1", ["pressureHistoryAlteration", "pressureHistoryRerating"]),
        ]:
            self.assertEqual(amendments[key]["scope"], "partial")
            self.assertEqual(amendments[key]["rules"], rules)
        self.assertEqual(
            amendments["4.3.2(a)"]["rules"],
            ["vesselInstallClearance", "vesselInstallPlates"],
        )
        self.assertEqual(
            amendments["4.3.3"]["rules"],
            ["vesselInstallWeights", "vesselInstallExpansion", "vesselInstallVibration",
             "vesselInstallInstallation"],
        )
        self.assertEqual(amendments["3.3.4(a)"]["scope"], "partial")
        self.assertEqual(
            amendments["2.3.3(a)"]["rules"], ["boilerBankPowerSide", "boilerBankPowerBank"]
        )
        self.assertEqual(
            amendments["3.3.4(a)"]["rules"],
            ["boilerSides", "boilerTop", "boilerBankHeatingBank", "boilerBankManhole"],
        )

    def test_inspection_schedule(self):
        result = inventory({"discipline": "boiler", "prefix": sp.SCHEDULE})
        rows = result["locators"]
        rule = next(
            r for r in records("OctoberRules", "077") if r["citation"] == sp.SCHEDULE
        )
        self.assertEqual(result["sources"][sp.SCHEDULE], rule["source"])
        numbers = re.findall(r"^\((\d+)\)", rule["text"], re.MULTILINE)
        self.assertEqual(len(rows), 16)
        self.assertEqual(
            [r["identifier"] for r in rows], [f"{sp.SCHEDULE}({n})" for n in numbers]
        )
        classes = (
            "Power", "Cast", "Steam", "Water", "Ammonia", "Air", "Beverage",
            "Exposed", "Residual", "Hazard", "Assembly",
        )
        for number, row in enumerate(rows, 1):
            self.assertEqual(row["scope"], "partial" if number <= 12 else "review")
            expected = []
            if number <= len(classes):
                prefix = "inspectionCycle" + classes[number - 1]
                if number not in (2, 5, 9):
                    expected.append(prefix + "Internal")
                expected.append(prefix + "External")
            if number == 12:
                expected = ["pipeWork" + suffix for suffix in (
                    "Timing", "Material", "Welding", "Brazing", "Support", "Tests",
                )]
                self.assertIn("ORS 480.560(2)", row["prerequisites"])
                self.assertIn(sp.OWNER, row["prerequisites"])
            self.assertEqual(row["rules"], expected)
            self.assertEqual(row["sha256"], sp.RULES[sp.SCHEDULE])
        self.assertEqual([n for n, r in enumerate(rows, 1) if "comparison" in r], [9, 13, 16])
        self.assertIn("ORS 480.525(4)", rows[6]["prerequisites"])
        self.assertIn("statutory tank exemptions", rows[6]["gap"])
        self.assertIn("ORS 480.560(1)", rows[0]["prerequisites"])
        self.assertEqual(result["sources"]["ORS 480.560"], result["sources"]["ORS 480.525"])
        self.assertEqual(rows[8]["comparison"]["rule"], sp.BOARD_PACKET + "#page=28")
        self.assertEqual(rows[8]["comparison"]["summary"], sp.BOARD_PACKET + "#page=38")
        self.assertIn("internal inspection", rows[8]["gap"])
        (plan,) = inventory({"discipline": "boiler", "prefix": "1.5.2.1"})["locators"]
        self.assertEqual(plan["schedule"], sp.SCHEDULE)
        self.assertIn(rows[8]["gap"], plan["gap"])
        self.assertNotIn(sp.SCHEDULE, inventory({"discipline": "elevator"})["sources"])

    @unittest.skipUnless(
        PACKET.is_file() and importlib.util.find_spec("fitz"),
        "Optional March 2025 board packet and PyMuPDF",
    )
    def test_schedule_comparison(self):
        import fitz

        self.assertEqual(hashlib.sha256(PACKET.read_bytes()).hexdigest(), sp.BOARD_SHA256)
        with fitz.open(PACKET) as pdf:
            rule = " ".join(pdf[27].get_text().split())
            summary = " ".join(pdf[37].get_text().split())
        category = rule.split("(9) Unfired", 1)[1].split("(10) Unfired", 1)[0]
        self.assertIn("externally", category)
        self.assertNotIn("internally", category)
        item = summary.split("4-year inspection cycle", 1)[1].split("6-year", 1)[0]
        self.assertIn("internally", item)
        self.assertIn("externally", item)

    def test_elevator_changes(self):
        def locate(identifier):
            rows = inventory({"discipline": "elevator", "prefix": identifier})[
                "locators"
            ]
            return next(r for r in rows if r["identifier"] == identifier)

        self.assertEqual(
            locate("2.2.3.1")["rules"],
            ["elevatorPitMaterial", "elevatorPitOpenings", "elevatorPitHeight"],
        )
        self.assertEqual(
            locate("2.7.3.2.2")["rules"],
            ["liftRoofWidth", "liftRoofConstruction", "liftRoofRailings", "liftRoofIllumination"],
        )
        machine_room = ["homeLiftClearance", "homeLiftLighting", "homeLiftLock"]
        self.assertEqual(locate("5.4.16")["rules"], machine_room)
        self.assertEqual(
            locate("5.3.3")["rules"],
            machine_room + ["homeLiftOutsideAccess", "homeLiftReach", "homeLiftCeiling", "homeLiftInterlock"],
        )
        self.assertEqual(
            locate("7.1.7.4")["rules"],
            ["dumbwaiterAccess", "dumbwaiterAscent", "dumbwaiterLadder", "dumbwaiterStairs"],
        )
        self.assertEqual(
            locate("2.27.3.2.1")["rules"],
            ["liftRecallLocation", "liftRecallDetector", "liftRecallInstallation"],
        )
        self.assertEqual(
            locate("2.27.3.2.8")["rules"],
            ["liftRecallOutdoorOperation", "recallControlOmission", "recallControlPlacement",
             "recallControlSeparate", "recallControlAnnunciator"],
        )
        for identifier in ("4.3", "5.9", "5.11"):
            self.assertEqual(locate(identifier)["scope"], "not-adopted")
        for identifier, rule in [
            ("2.7.2.1", "elevatorPath"),
            ("2.7.2.3", "elevatorAccess"),
            ("2.7.9.1.1", "liftRoomLighting"),
        ]:
            row = locate(identifier)
            self.assertEqual(row["scope"], "partial")
            self.assertEqual(row["rules"], [rule])

        self.assertEqual(locate("2.7.3.4.8")["rules"], ["liftRoomSign", "liftRoomMaterials"])
        self.assertEqual(
            locate("2.8.1")["rules"], ["elevatorDrains", "liftRoomEquipment", "liftRoomSecurity"]
        )

    def test_pressure_piping_sources(self):
        def locate(prefix):
            return inventory({"discipline": "boiler", "prefix": prefix})["locators"]

        for rule in sp.PIPING:
            (row,) = locate(rule)
            self.assertEqual(row["sha256"], sp.RULES[rule])
            self.assertEqual(row["scope"], "review")
        rows = locate(sp.OWNER)
        self.assertEqual([len(row["rules"]) for row in rows], [1, 1, 1, 3])
        for row in rows:
            self.assertEqual(row["sha256"], sp.RULES[sp.OWNER])
            self.assertEqual(row["scope"], "partial")
        self.assertEqual(locate("ORS 480.560(2)")[0]["scope"], "review")

    def test_schedule_source_binding(self):
        rules = [r for r in records("OctoberRules", "077") if r["citation"] in sp.RULES]
        schedule = next(r for r in rules if r["citation"] == sp.SCHEDULE)
        row = {
            "discipline": "boiler",
            "status": "experimental",
            "rule": "inspectionCyclePowerInternal",
            "provision": sp.SCHEDULE + "(1)(a)",
            "source": schedule["source"],
            "sha256": sp.RULES[sp.SCHEDULE],
        }
        for bad in (dict(row, sha256="unverified"), dict(row, source="unverified")):
            with self.assertRaisesRegex(ValueError, "inspection schedule register"):
                sp.catalog({"boiler"}, rules, {}, [], {}, [bad])

    def test_wrong_access_door_page(self):
        rules = [r for r in records("OctoberRules", "077") if r["citation"] in sp.RULES]
        _, _, _, url, digest = sp.TABLES["elevator"]
        misplaced = {
            "discipline": "elevator", "status": "experimental", "rule": "liftRoomSign",
            "provision": "Table 2-L 2.7.3.4.8", "source": url + "#page=1", "sha256": digest,
        }
        with self.assertRaisesRegex(ValueError, "elevator register"):
            sp.catalog({"elevator"}, rules, {}, [], {}, [misplaced])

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
