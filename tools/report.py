"""Generate an edition-specific inventory from the packaged manifests and review files."""

import csv
import json

from audit import OUT, ROOT, jurisdiction


def csv_rows(name):
    with (OUT / name).open() as f:
        yield from csv.DictReader(f)


def policy_gaps():
    source_pages = {}
    for chunk in sorted((ROOT / "PolicyIndex").glob("*.jsonl")):
        for line in chunk.open():
            row = json.loads(line)
            source_pages.setdefault(row["citation"], []).append(row["source"])
    with (OUT / "policy-gaps.csv").open("w") as f:
        w = csv.writer(f, lineterminator="\n")
        w.writerow(["citation", "policy_page", "unresolved_url", "reason", "detail"])
        for row in csv_rows("portland-policies.csv"):
            if row["status"] not in ("page", "pdf", "docx", "ocr"):
                w.writerow(
                    [
                        row["citation"],
                        " ".join(source_pages[row["citation"]]),
                        row["url"],
                        row["status"],
                        row["detail"],
                    ]
                )


def write_report():
    policy_gaps()
    books = [json.loads(p.read_text()) for p in sorted(ROOT.glob("*/manifest.json"))]
    unresolved = json.loads((OUT / "unmatched-summary.json").read_text())
    sessions = list(csv_rows("sessions.csv"))
    with (OUT / "coverage.md").open("w") as out:

        def line(s=""):
            print(s, file=out)

        line("# Snapshot inventory")
        line()
        line(
            "This build contains **{:,} records in {} books**. A record may be a heading, link, historical entry, different edition, probable PDF section or complete document. Do not add these counts to estimate the number of laws.".format(
                sum(b["records"] for b in books), len(books)
            )
        )
        line()
        line(
            "The Legislature lists {:,} chapters in {} sessions from 1999 through 2026. The snapshot includes {:,} of those chapter texts. See the [session counts](sessions.csv), [individual chapters](session-chapters.csv) and [extraction issues](session-issues.csv).".format(
                sum(int(r["listed_chapters"]) for r in sessions),
                len(sessions),
                sum(int(r["indexed_chapters"]) for r in sessions),
            )
        )
        line()
        line(
            "The [unmatched export](unmatched.csv) has **{total:,} rows**, including {snapshot:,} detected occurrences in these books and {upstream:,} separately labeled findings from lean-us-law. The two sources can overlap.".format(
                **unresolved
            )
        )
        line()
        line("| Jurisdiction | Book | Records | Distinct keys | Detected unmatched occurrences |")
        line("|---|---|---:|---:|---:|")
        for b in sorted(books, key=lambda b: (jurisdiction(b["book"]), b["book"])):
            name = b["book"]
            counts = unresolved["by_book"].get(name, {})
            hits = (
                "—"
                if name in ("PolicyIndex", "ZoningSections", "GreshamSections")
                else str(sum(counts.values()))
            )
            location = "Gresham, OR" if name == "GreshamSections" else jurisdiction(name)
            line(
                f"| {location} | [{name}](../Portland/Corpus/{name}/manifest.json) | {b['records']:,} | {b['distinct']:,} | {hits} |"
            )
        line()
        line(
            "A dash means the index or derived sections were excluded from the scan. A zero means no missing targets were detected with the supported patterns. See [audit methods](README.md) for the limits."
        )
        line()
        line("## Extraction and source review")
        line()
        line("| Report | Review rows |")
        line("|---|---:|")
        for name, label in [
            ("municipal-gaps", "Municipal source gaps"),
            ("clackamas-fees", "Clackamas Health Centers authority sequence"),
            ("policy-gaps", "Portland policy retrieval or extraction issues"),
            ("portland-structure", "Portland list items and duplicate labels"),
            ("october-rule-gaps", "October rule placeholders"),
            ("structure-gaps", "Identifier or status differences from lean-us-law"),
            ("rule-editions", "Rule numbers found in just one edition"),
        ]:
            line(f'| [{label}]({name}.csv) | {sum(1 for _ in csv_rows(name+".csv")):,} |')
        for book in ("ExecutiveOrders", "CourtRules", "CourtArchive"):
            if not (OUT / (book + "-sources.csv")).exists():
                continue
            rows = list(csv_rows(book + "-sources.csv"))
            line(
                f'| [{book} documents with a recorded issue]({book}-sources.csv) | {sum(bool(r["issue"]) for r in rows)} |'
            )


if __name__ == "__main__":
    write_report()
