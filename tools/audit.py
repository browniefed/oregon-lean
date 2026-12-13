"""Audit whole-section keys. Preserve occurrences separately from distinct pairs."""

import csv
import json
import re
from collections import Counter, defaultdict
from pathlib import Path

from pdftext import digest

ROOT = Path("Portland/Corpus")
OUT = Path("audit")
VENDOR = Path("vendor/lean-us-law/results/states/or/faults.csv")
CITY = {"CityCode", "Charter", "Zoning", "ZoningSections", "PolicyIndex", "PolicyDocuments"}
ARCHIVE = {"SessionArchive", "CourtArchive", "ExecutiveOrders"}
RULES = {"AdministrativeRules", "OctoberRules"}
# Local scope is defined by the recorded inventory, never by a number alone.
with (OUT / "municipal-index.csv").open() as f:
    METRO = {r["book"] for r in csv.DictReader(f)} | {"Clackamas", "Gresham"}


def jurisdiction(book):
    if book in CITY:
        return "Portland, OR"
    if book == "Clackamas":
        return "Clackamas County, OR"
    if book in METRO:
        return re.sub(r"([a-z])([A-Z])", r"\1 \2", book) + ", OR"
    return "Oregon"


def scope(book, citation):
    if citation.startswith("OAR "):
        return "OctoberRules" if book == "OctoberRules" else "AdministrativeRules"
    if book == "GreshamSections":
        return "Gresham"
    if book in METRO and not citation.startswith(("OAR ", "ORS ", "ORCP ", "PCC ", "Charter ")):
        return book
    return "shared"


NUM = {
    "PCC": r"\d{1,2}[A-Z]?\.\d{2,3}\.\d{3,4}",
    "Charter": r"\d{1,2}-\d{3,4}",
    "ORS": r"\d{1,3}[A-Z]?\.\d{3,4}",
    "OAR": r"\d{3}-\d{3}-\d{4}",
    "ORCP": r"\d{1,2}",
}
LEAD = {
    "PCC": r"(?:PCC|Portland City Code|City Code)(?:\s+(?:[Ss]ections?|[Ss]ubsections?))?",
    "Charter": r"(?:City )?Charter(?:,?\s+(?:[Ss]ections?|[Ss]ubsections?))?",
    "ORS": r"ORS|Oregon Revised Statutes?",
    "OAR": r"OARs?|Oregon Administrative Rules?",
    "ORCP": r"ORCP",
}
PATTERNS = {
    k: re.compile(r"\b(?:" + LEAD[k] + r")\s+(?:§+\s*)?(" + v + r")(?![\dA-Za-z]|\.\d)")
    for k, v in NUM.items()
}
LOCAL = {k: re.compile(r"(?<![\w.-])(" + NUM[k] + r")(?!\d|\.\d)") for k in ["PCC", "OAR"]}
CONTINUE = {
    k: re.compile(
        r"(?:\s*\([^()\n]{1,6}\))*\s*(?:,\s*(?:(?:and|or)\s+)?|(?:to|through|and|or)\s+)("
        + v
        + r")(?!\d|\.\d)"
    )
    for k, v in NUM.items()
}


def located_rows():
    for manifest in sorted(ROOT.glob("*/manifest.json")):
        info = json.loads(manifest.read_text())
        total = 0
        for part in info["chunks"]:
            path = manifest.parent / part["file"]
            if digest(path) != part["sha256"]:
                raise ValueError(path)
            with path.open() as f:
                for number, line in enumerate(f, 1):
                    total += 1
                    yield info["book"], json.loads(line), path, number
        if total != info["records"]:
            raise ValueError(manifest)


def rows():
    for book, row, _, _ in located_rows():
        yield book, row


LOCAL_SECTION = re.compile(r"(?<![\w.-])(\d{1,2}[A-Z]?\.\d{2,3}\.\d{2,4}(?:\.\d+)*)(?!\d|\.\d)")
TMC = re.compile(r"(?<![\w.-])(\d{1,2}-\d{1,3}-\d{3})(?!\d)")


def references(book, text):
    if book in METRO:
        for m in (TMC if book == "Tualatin" else LOCAL_SECTION).finditer(text):
            yield "", m
    for k, pattern in PATTERNS.items():
        bare = (k == "PCC" and book in CITY) or (k == "OAR" and book in RULES)
        if (
            k == "OAR"
            and not bare
            and "OAR" not in text
            and "Oregon Administrative Rule" not in text
        ):
            continue
        if k == "ORS" and "ORS" not in text and "Oregon Revised Statute" not in text:
            continue
        if k == "ORCP" and "ORCP" not in text:
            continue
        if k == "Charter" and (book in METRO or "Charter" not in text):
            continue
        if k == "PCC" and book in METRO:
            continue
        if k == "PCC" and not bare and "PCC" not in text and "City Code" not in text:
            continue
        for m in (LOCAL[k] if bare else pattern).finditer(text):
            yield k, m
            if not bare and k != "ORCP":
                while m := CONTINUE[k].match(text, m.end()):
                    yield k, m


def safe(value):
    s = str(value)
    return "'" + s if s.lstrip().startswith(("=", "+", "-", "@")) else s


def imported(writer):
    count = 0
    with VENDOR.open() as f:
        for r in csv.DictReader(f):
            if r["family"] != "reference":
                continue
            if r["kind"] not in (
                "authorityMissing",
                "danglingRef",
                "definitionRefMissing",
            ) and not (r["kind"] == "wrongReference" and r["target_id"]):
                continue
            target = r["target_citation"] or r["target_id"]
            if target.startswith("/us/or/code/"):
                target = "ORS " + target.split("/s")[-1].replace("/", " ")
            writer.writerow(
                map(
                    safe,
                    [
                        "upstream_" + r["kind"],
                        "Oregon",
                        "lean-us-law",
                        r["citation"],
                        target,
                        r["words"],
                        r["explanation"],
                        r["official_url"],
                        "",
                        ("vendor/lean-us-law/" + r["lean_file"]) if r["lean_file"] else str(VENDOR),
                        "",
                        r["id"],
                        r["basis"],
                    ],
                )
            )
            count += 1
    return count


def classify(kinds, target, history=False):
    if not kinds:
        if history:
            return "administrative_history"
        if target.startswith("PCC 33."):
            return "zoning_chapter_only"
        return "no_match"
    if all(x == "history" for x in kinds):
        return "historical_marker"
    if len(kinds) > 1:
        return "multiple_records"
    return "single_match"


def fee_schedule():
    """Preserve the increasing run of authority numbers in the Health Centers fee table."""
    with (OUT / "unmatched.csv").open() as f:
        entries = [
            r
            for r in csv.DictReader(f)
            if r["book"] == "Clackamas"
            and r["source"] == "CCC Appendix A"
            and r["target"].startswith("1.01.")
        ]
    if not entries:
        raise ValueError("Recheck the Health Centers citation sequence")
    first = entries[0]
    source = json.loads(Path(first["file"]).read_text().split("\n")[int(first["line"]) - 1])
    body = source["text"]
    lower = body.index("HEALTH CENTERS")
    upper = body.index("COMMUNITY HEALTH - Behavioral Health", lower)
    previous = 90
    with (OUT / "clackamas-fees.csv").open("w") as f:
        w = csv.writer(f, lineterminator="\n")
        w.writerow(["fee_description", "as_printed", "target", "source_url", "record_offset"])
        for row in entries:
            offset = int(row["record_offset"])
            num = int(row["target"].split(".")[-1])
            assert lower < offset < upper and num > previous
            line = body[body.rfind("\n", 0, offset) + 1 : offset]
            desc = line.removesuffix("Code §").strip()
            w.writerow(
                [safe(desc), "Code §" + row["as_printed"], row["target"], row["source_url"], offset]
            )
            previous = num


def main():
    OUT.mkdir(exist_ok=True)
    targets = defaultdict(list)
    missing_body = set()
    for book, row in rows():
        key = (scope(book, row["citation"]), row["citation"])
        if row["kind"] == "missing_body":
            missing_body.add(key)
        elif row["kind"] not in ["heading", "link"]:
            targets[key].append(row["kind"])
    counts = Counter()
    occurrences = Counter()
    candidates = []
    columns = [
        "category",
        "book",
        "source",
        "target",
        "as_printed",
        "context",
        "source_url",
        "record_offset",
    ]
    with (OUT / "review.csv").open("w", newline="") as f, (OUT / "unmatched.csv").open(
        "w", newline=""
    ) as u:
        w = csv.writer(f, lineterminator="\n")
        unmatched = csv.writer(u, lineterminator="\n")
        w.writerow(columns)
        unmatched.writerow(
            ["category", "jurisdiction", *columns[1:], "file", "line", "upstream_id", "basis"]
        )
        for book, row, path, line in located_rows():
            if row["kind"] in ["heading", "link", "history", "missing_body", "section_candidate"]:
                continue
            text = row["text"]
            seen = set()
            history = text.find("History:") if book in RULES else -1
            for k, m in references(book, text):
                number = m[1]
                if k == "ORCP":
                    number = str(int(number))
                    if number in ("74", "75", "76", "77"):
                        number = "74-77"
                target = (k + " " + number) if k else number
                if target == row["citation"]:
                    continue
                key = (scope(book, target), target)
                kinds = targets.get(key, [])
                in_history = history >= 0 and m.start(1) > history
                if in_history and kinds:
                    continue
                status = classify(kinds, target, in_history)
                if not kinds:
                    if key in missing_body:
                        status = "missing_body"
                    elif book in ("Gresham", "Gladstone") and not k:
                        status = "chapter_only"
                    elif book in ARCHIVE:
                        status = "archive_no_match"
                    elif k == "OAR" and targets.get(
                        (
                            "AdministrativeRules" if book == "OctoberRules" else "OctoberRules",
                            target,
                        )
                    ):
                        status = "other_edition_only"
                if not kinds or (target not in seen and status != "single_match"):
                    excerpt = " ".join(text[max(0, m.start(1) - 100) : m.end(1) + 105].split())
                    item = [
                        status,
                        book,
                        row["citation"],
                        target,
                        m[1],
                        safe(excerpt),
                        row["source"],
                        m.start(1),
                    ]
                    if not kinds:
                        occurrences[(book, status)] += 1
                        unmatched.writerow(
                            [
                                status,
                                jurisdiction(book),
                                *item[1:],
                                str(path),
                                line,
                                "",
                                row["kind"],
                            ]
                        )
                if target in seen:
                    continue
                seen.add(target)
                counts[(book, status)] += 1
                if status == "single_match":
                    continue
                w.writerow(item)
                if status in ("no_match", "other_edition_only") and book in {
                    "CityCode",
                    "Charter",
                    "Statutes",
                    "Zoning",
                }:
                    candidates.append(item)
        vendor_count = imported(unmatched)
    with (OUT / "priority.csv").open("w", newline="") as f:
        w = csv.writer(f, lineterminator="\n")
        w.writerow(columns)
        w.writerows(sorted(candidates, key=lambda r: (r[1], r[3], r[2])))

    def table(data):
        return {
            b: {k: data[(b, k)] for k in sorted(set(k for _, k in data))}
            for b in sorted(set(b for b, _ in data))
        }

    for file, stats in [
        ("summary", table(counts)),
        (
            "unmatched-summary",
            dict(
                by_book=table(occurrences),
                snapshot=sum(occurrences.values()),
                upstream=vendor_count,
                total=sum(occurrences.values()) + vendor_count,
            ),
        ),
    ]:
        (OUT / (file + ".json")).write_text(json.dumps(stats, indent=2) + "\n")
    print("Local occurrences", sum(occurrences.values()), "upstream findings", vendor_count)


if __name__ == "__main__":
    main()
    fee_schedule()
