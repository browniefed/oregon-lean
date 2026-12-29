"""Adoption and Oregon amendment references for boiler and elevator review."""

import argparse
import csv
import hashlib
import io
import re
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
SNAPSHOT = ROOT / "audit/building-specialty-amendments.csv"
SNAPSHOT_SHA256 = "9a95051ed91eedfc44b8f6675a2303c2a0b34ca5f1723ce91cf73fda57030323"
TABLES = {
    "boiler": (
        "Table 2-B",
        "ANSI/NB 23",
        "OAR 918-225-0430",
        "https://www.oregon.gov/bcd/codes-stand/Documents/24obpvsc-table2B.pdf",
        "b2fb3868078600dba82e02d4ae62ce68b879504399ed08ab50a0f33e2504fafe",
    ),
    "elevator": (
        "Table 2-L",
        "ASME A17.1",
        "OAR 918-400-0458",
        "https://www.oregon.gov/bcd/codes-stand/Documents/24elevcode-table-2L-2024Jan.pdf",
        "3e6f5440ee1989a6a0f094c41a6e9775de90e2daa20d0c641420670a64503925",
    ),
}
SCHEDULE = "OAR 918-225-0570"
BOARD_PACKET = "https://www.oregon.gov/bcd/boards/Documents/boiler-20250304-agenda.pdf"
BOARD_SHA256 = "bcbb08fa4504a37ededd38fc02daf2061849aae0d8a2d2001846bfcc5143fdaa"
OWNER = "OAR 918-225-0720"
PIPING = {
    "OAR 918-225-0240": ("(16)", "Pressure piping classification"),
    "OAR 918-225-0310": ("", "Refrigeration piping and mechanical code referral"),
    "OAR 918-225-0315": ("", "Process piping and structural code referral"),
}
RULES = {
    "OAR 918-225-0240": "c25b14c4e39d4795bfe26187946b8e44c8478939075d8e5bedbf86f6b2e6653c",
    "OAR 918-225-0310": "aa6c29792120bd75b3dd16eabcc8012d77e5c6eed6423ed5b4b79ab27a81143c",
    "OAR 918-225-0315": "52adbbe6b17c4dcb9662140ac712cfe1812152dc36f71f71f484caa0debd1875",
    OWNER: "417c7b19ef59b41836f0f0fc8d229034c51d5d7797a3f49ed9dfd2aeb1031ff7",
    SCHEDULE: "aa5a3d11b29c43e21b484161fac9abd165720f9ac91585819c497a7e85e39a74",
    "OAR 918-225-0430": "f6e915c97af90b6edb9003b584a30a3ff09108851c6752ad9b5a60485bf58159",
    "OAR 918-400-0455": "fa2fcf1e2ac5f66b9ea92d76631e705794d1f9a6b20e2d1bb37e11ebfdb03583",
    "OAR 918-400-0458": "e6362a4607cdca43168b82c2709515811bc42c2e6663c371db6e77d064196c84",
}
STANDARDS = ROOT / "audit/building-specialty-standards.csv"
STANDARDS_SHA256 = "8deb5e32ffb30353cca6ec06f4eff1b3a102f3aa7604c2f3360b3335a095fb88"


def cached(discipline):
    url = TABLES[discipline][3]
    return (
        ROOT / ".sources/next/files" / f"{hashlib.sha256(url.encode()).hexdigest()}.pdf"
    )


def headings(area, path):
    raw = path.read_bytes()
    if hashlib.sha256(raw).hexdigest() != TABLES[area][4]:
        raise ValueError(f"Review the changed Oregon {area} amendments")
    import fitz

    part = ""
    with fitz.open(stream=raw, filetype="pdf") as doc:
        for page in doc:
            for block in page.get_text("dict", flags=0)["blocks"]:
                for line in block.get("lines", ()):
                    # Labels in the left column only. Ignore mentions in the change text.
                    if line["bbox"][0] >= 52:
                        continue
                    text = " ".join("".join(s["text"] for s in line["spans"]).split())
                    m = re.match(r"PART ([1-4])—", text)
                    if m:
                        part = m[1]
                        continue
                    if area == "boiler":
                        match = re.fullmatch(
                            r"(?:OBPVSC )?(Supplement \d+|\d+(?:\.\d+)+(?:\(a\))?)",
                            text,
                        )
                    else:
                        match = re.fullmatch(
                            r"(?:Section )?(Appendix A|\d+(?:\.\d+)+)", text
                        )
                    if match:
                        yield area, part, match[1], page.number + 1


def generate(boiler, elevator):
    out = io.StringIO()
    writer = csv.writer(out, lineterminator="\n")
    writer.writerow(["discipline", "part", "identifier", "page"])
    writer.writerows(headings("boiler", boiler))
    writer.writerows(headings("elevator", elevator))
    return out.getvalue().encode("ascii")


def read(path, digest):
    raw = path.read_bytes()
    if hashlib.sha256(raw).hexdigest() != digest:
        raise ValueError(f"Recheck the specialty inventory in {path.name}")
    return csv.DictReader(io.StringIO(raw.decode("utf-8")))


# Dispositions from visual inspection of both pages of the pinned Table 2-B.
EXCLUDED = {
    ("1", "1.4.5"),
    ("1", "1.6.9"),
    ("1", "2.10.6"),
    ("1", "3.10.3"),
    ("1", "Supplement 3"),
    ("2", "2.3.6.6"),
    ("2", "Supplement 6"),
    ("2", "Supplement 7"),
    ("2", "Supplement 12"),
}
REFERRALS = {
    (
        "1",
        "1.6.3",
    ): "Check OSSC Chapter 10. The former boiler room exit test is struck.",
    ("1", "1.6.4"): "Review OAR Chapter 437 Division 2 for ladders and runways.",
}


# These are pointers to the pinned rule. No inspection interval is decided here.
SCHEDULE_TOPICS = (
    "Power boiler",
    "Cast iron boiler",
    "Low pressure steam boiler",
    "Hot water heating or supply boiler",
    "Agricultural anhydrous ammonia vessel",
    "Fixed air vessel",
    "Beverage service vessel",
    "Vessel with corrosion or erosion exposure",
    "Residual unfired vessel category",
    "Vessel containing a harmful substance",
    "Public assembly vessel",
    "Pressure piping work",
    "Internal inspection waivers",
    "Additional inspection or test directions",
    "Deputy inspection",
    "Summary table",
)
# Discussion records only. Neither packet decides a particular tank's status.
BEVERAGE_DISCUSSIONS = (
    (
        "https://www.oregon.gov/bcd/boards/Documents/boiler-20260901-agenda.pdf",
        4,
        "f923045560325da1c15b12038a4bf8746571230ca95dae7d5891db266af7f930",
    ),
    (
        "https://www.oregon.gov/bcd/boards/Documents/boiler-20261201-agenda.pdf",
        6,
        "c5bb1789b3d2cb5ae99331341abb678c74a53f563f3b314b37fabf1f4a00fbac",
    ),
)
SCHEDULE_CONFLICT = (
    "Confirm the internal inspection duty with BCD. The four-year category in "
    "Table 1-B of the 2023 compilation includes an internal inspection, while "
    "subsection (9) specifies an external inspection and (13) omits (9) from its waiver list."
)


def _schedule(index, topics, checks, source):
    for number, label in enumerate(SCHEDULE_TOPICS, 1):
        topic = {
            "kind": "inspectionSchedule",
            "topic": label,
            "sha256": RULES[SCHEDULE],
            "rules": [],
            "gap": "Review classification, special permission and inspector directions.",
        }
        if number in (9, 13, 16):
            topic.update(
                gap=SCHEDULE_CONFLICT,
                comparison={
                    "rule": BOARD_PACKET + "#page=28",
                    "summary": BOARD_PACKET + "#page=38",
                    "sha256": BOARD_SHA256,
                },
            )
        identifier = f"{SCHEDULE}({number})"
        active = [
            check for check in checks
            if check["discipline"] == "boiler"
            and check["status"] == "experimental"
            and check["provision"].startswith(identifier)
        ]
        for check in active:
            if check["source"] != source or check["sha256"] != RULES[SCHEDULE]:
                raise ValueError("Reconcile the inspection schedule register with OctoberRules")
        if active:
            topic["rules"] = [check["rule"] for check in active]
            if number != 9:
                topic["gap"] = (
                    "Verify jurisdiction, the calendar basis, special permissions, extensions and "
                    "any orders. One completed pair cannot establish current inspection status."
                )
        if number <= 11:
            topic["prerequisites"] = ["ORS 480.560(1)", "ORS 480.525"]
        if number == 12:
            topic["prerequisites"] = [
                "ORS 480.560(2)", "OAR 918-225-0240(16)", "OAR 918-225-0310",
                "OAR 918-225-0315", OWNER,
            ]
            topic["gap"] = (
                "Review the work event, nonboiler external piping and owner-user welded repairs. "
                "Confirm the governing standard despite the cross-references in 0310 and 0315."
            )
        if number == 7:
            topic["prerequisites"].append("ORS 480.525(4)")
            topic["discussion"] = [
                {"source": f"{url}#page={page}", "sha256": digest}
                for url, page, digest in BEVERAGE_DISCUSSIONS
            ]
            topic["gap"] = (
                "Confirm the beverage vessel falls outside the statutory tank exemptions. "
                "Review installation duties separately. " + topic["gap"]
            )
        topics[len(index)] = topic
        index.append(("boiler", SCHEDULE, identifier, "partial" if active else "review", None))


def _piping(index, topics, checks, sources):
    for citation, (suffix, label) in PIPING.items():
        topics[len(index)] = {
            "kind": "pipingScope",
            "topic": label,
            "sha256": RULES[citation],
            "rules": [],
            "gap": (
                "Confirm system scope and exemptions. The letter references in 0310 and 0315 "
                "differ from the current adoption list in OAR 918-225-0430(2)."
            ),
        }
        index.append(("boiler", citation, citation + suffix, "review", None))
    for n, title in enumerate((
        "Owner-user welding program", "Inspector review of program",
        "Code repair materials", "Welding notice and inspector follow-up",
    ), 1):
        identifier = f"{OWNER}({n})"
        active = [
            c for c in checks if c["discipline"] == "boiler"
            and c["status"] == "experimental" and c["provision"] == identifier
        ]
        if any(c["source"] != sources[OWNER] or c["sha256"] != RULES[OWNER] for c in active):
            raise ValueError("Reconcile the owner-user welding register with OctoberRules")
        topics[len(index)] = {
            "kind": "ownerWelding",
            "topic": title,
            "sha256": RULES[OWNER],
            "rules": [c["rule"] for c in active],
            "gap": "Only pressure piping. Boilers, pressure vessels and underlying standards need review.",
        }
        index.append(("boiler", OWNER, identifier, "partial" if active else "review", None))


def catalog(selected, rules, sources, index, topics, checks=()):
    areas = TABLES.keys() & selected
    if not areas:
        return
    needed = {TABLES[a][2] for a in areas}
    if "boiler" in areas:
        needed.update((SCHEDULE, OWNER, *PIPING))
    standards = [
        r for r in read(STANDARDS, STANDARDS_SHA256) if r["discipline"] in areas
    ]
    needed.update(r["authority"] for r in standards)
    for rule in rules:
        citation = rule["citation"]
        if citation in needed:
            if hashlib.sha256(rule["text"].encode()).hexdigest() != RULES[citation]:
                raise ValueError(f"Review {citation} before using the adoption list")
            sources[citation] = rule["source"]
            needed.remove(citation)
    if needed:
        raise ValueError("Missing Oregon specialty adoption rule")
    if "boiler" in areas:
        _schedule(index, topics, checks, sources[SCHEDULE])
        _piping(index, topics, checks, sources)
    for r in standards:
        area = r["discipline"]
        topics[len(index)] = {
            "kind": "reference",
            "standardEdition": r["edition"],
            "clause": r["clause"],
            "topic": r["scope"],
            "rules": [],
            "gap": "Verify the applicable portions, Oregon changes and authorized source edition.",
        }
        index.append((area, r["authority"], r["standard"], "review", None))
    for r in read(SNAPSHOT, SNAPSHOT_SHA256):
        area = r["discipline"]
        if area not in areas:
            continue
        table, standard, authority, url, digest = TABLES[area]
        sources[table] = url
        edition = next(s["edition"] for s in standards if s["standard"] == standard)
        topics[len(index)] = {
            "kind": "amendment",
            "part": r["part"],
            "standard": standard,
            "standardEdition": edition,
            "authority": authority,
            "sha256": digest,
            "rules": [],
            "gap": "Verify change marks, exclusions and the underlying standard before applying.",
        }
        scope = "review"
        key = (r["part"], r["identifier"])
        topic = topics[len(index)]
        if (area == "boiler" and key in EXCLUDED) or (
            area == "elevator" and key[1] in ("4.3", "5.9", "5.11")
        ):
            scope = "not-adopted"
            topic["gap"] = (
                f"Excluded by {table}. Check independent obligations separately."
            )
        elif area == "boiler" and key == ("2", "1.5.2.1"):
            topic.update(schedule=SCHEDULE, gap=f"Review {SCHEDULE}. {SCHEDULE_CONFLICT}")
        elif area == "boiler" and key in REFERRALS:
            topic["gap"] = REFERRALS[key]
        else:
            provision = (
                f"{table} Part {key[0]} {key[1]}" if key[0] else f"{table} {key[1]}"
            )
            active = [
                c
                for c in checks
                if c["discipline"] == area
                and c["status"] == "experimental"
                and (
                    c["provision"] == provision
                    or (
                        provision == "Table 2-B Part 2 4.2.1"
                        and c["provision"] == provision + "(c)"
                    )
                    or (
                        provision in ("Table 2-L 2.8.1", "Table 2-L 5.3.3")
                        and c["provision"].startswith(provision + ".")
                    )
                    or (
                        provision == "Table 2-L 2.27.3.2.8"
                        and c["provision"] in {provision + f"({ch})" for ch in "abcde"}
                    )
                    or (
                        provision == "Table 2-L 5.4.16"
                        and c["provision"].startswith("Table 2-L 5.3.3.1(")
                    )
                )
            ]
            if active:
                if any(
                    c["sha256"] != digest or c["source"] != f'{url}#page={r["page"]}'
                    for c in active
                ):
                    raise ValueError(f"Check the {area} register against {table}")
                scope = "partial"
                topic.update(
                    rules=[c["rule"] for c in active],
                    gap=" | ".join(dict.fromkeys(c["next"] for c in active)),
                )
            if not active and area == "boiler" and key == ("2", "4.2.1"):
                topic["gap"] = "Items 1–6 are excluded. " + topic["gap"]
        index.append((area, table, r["identifier"], scope, int(r["page"])))


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    for area in TABLES:
        parser.add_argument("--" + area, type=Path, default=cached(area))
    parser.add_argument("--write", action="store_true")
    args = parser.parse_args()
    data = generate(args.boiler, args.elevator)
    if args.write:
        SNAPSHOT.write_bytes(data)
    elif data != SNAPSHOT.read_bytes():
        raise SystemExit("Regenerated specialty table locations differ")
    print(len(data.splitlines()) - 1, "locations", hashlib.sha256(data).hexdigest())
