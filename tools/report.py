"""Generate an edition-specific inventory from the packaged manifests and review files."""

import csv
import json
import re
from pathlib import Path

from pdftext import digest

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
    supplement = OUT.parent / "supplements/locus"
    locus = json.loads((supplement / "collection.json").read_text())
    comparison = json.loads((supplement / "review/summary.json").read_text())
    with (supplement / "unmatched.csv").open() as f:
        locus_unmatched = sum(1 for _ in csv.DictReader(f))
    unresolved = json.loads((OUT / "unmatched-summary.json").read_text())
    sessions = list(csv_rows("sessions.csv"))
    with (OUT / "coverage.md").open("w") as out:

        def line(s=""):
            print(s, file=out)

        line("# Snapshot inventory")
        line()
        line(
            "The core collection contains **{:,} records in {} books**. A record may be a heading, link, historical entry, different edition, probable PDF section or complete document. Do not add these counts to estimate the number of laws.".format(
                sum(b["records"] for b in books), len(books)
            )
        )
        line()
        line(
            f"The bundled [LOCUS collection](../supplements/locus/README.md) adds **{locus['records']:,} records in {len(locus['books'])} books** under CC BY-NC 4.0. Its [separate audit](../supplements/locus/unmatched.csv) contains {locus_unmatched:,} unmatched occurrences. Editions overlap. The counts below describe the core collection."
        )
        line()
        line(
            "The [municipal comparison](../supplements/locus/review/README.md) found candidate text for **{withTextLead:,} of {distinctKeys:,} distinct missing section keys**. The [citation leads](../supplements/locus/review/citation-leads.csv) point to {unmatchedWithTextLead:,} unmatched occurrences. The core audit keeps all original detections.".format(
                **comparison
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
        cities = list(csv_rows("cities.csv"))
        counties = list(csv_rows("counties.csv"))

        def having(*fields):
            return [r for r in cities if any(int(r[k]) for k in fields)]

        line("## Coverage by place")
        line()
        line(
            f"The [city inventory](cities.csv) covers {len(cities)} cities. The [county inventory](counties.csv) covers {len(counties)} counties. Each jurisdiction has a distinct Lean collection, which can be empty."
        )
        line()
        line("| Measure | Cities |")
        line("|---|---:|")
        for label, keys in [
            ("Municipal code text, including partial snapshots", ["code_text"]),
            ("Local publications with extracted text", ["publication_text"]),
            ("One or both of the above", ["code_text", "publication_text"]),
            ("Historical planning text from the university archive", ["archive_text"]),
            ("ODOT transportation planning text", ["transport_text"]),
            (
                "Any of the four text sources",
                ["code_text", "publication_text", "archive_text", "transport_text"],
            ),
            ("At least one GIS classification", ["zone_labels"]),
        ]:
            line(f"| {label} | {len(having(*keys))} |")
        line()
        absent = [
            r["city"]
            for r in cities
            if not any(
                int(r[k])
                for k in ["code_text", "publication_text", "archive_text", "transport_text"]
            )
        ]
        if absent:
            line(
                "Cities without their own embedded document text include "
                + ", ".join(absent)
                + ". See the [county research leads](../Metro/Planning.lean)."
            )
            line()
        line(
            "The categories overlap. A single section qualifies for the first row. Plans, resolutions and a chapter of a code do not establish complete or current municipal law. Zone labels have no parcel geometry."
        )
        line()
        line(
            f"The repeated-heading subset of the [municipal publication index](publication-sections.csv) includes {sum(int(r['pdf_sections']) for r in cities):,} [candidate sections](city-headings.csv). The [zoning crosswalk](zoning.csv) contains {sum(1 for _ in csv_rows('zoning.csv')):,} distinct combinations of published attributes. Consult the [source guide](local.md) for methods and limitations."
        )
        line()
        missing_counties = [r["county"] for r in counties if not int(r["code_text"])]
        line(
            f"Of {len(counties)} counties, **{len(counties)-len(missing_counties)}** have some code or ordinance text in a dedicated book. The remaining counties are {', '.join(missing_counties)}. Historical plans are listed separately. Review [county sources](county-sources.csv) and [county extraction gaps](county-gaps.csv)."
        )
        line()
        line("## Additional publications")
        line()
        line(
            "The [reporter index](opinions.csv) and [authority register](authorities.csv) distinguish text from links. A case can have several citations and separate appellate proceedings. Review dates, OCR, later treatment and source quality before relying on a decision."
        )
        line()
        line("| Publication | Text records | Metadata or history only |")
        line("|---|---:|---:|")
        for name in (
            "OregonReports",
            "OregonAppeals",
            "CourtIndex",
            "LandAppeals",
            "BuildingAppeals",
            "BuildingStandards",
            "MetroRegional",
            "TriMetCode",
            "CleanWater",
            "FederalHousing",
            "FederalHousingRules",
        ):
            book = next(b for b in books if b["book"] == name)
            nontext = sum(
                book["kinds"].get(k, 0) for k in ("link", "heading", "history", "missing_body")
            )
            line(f"| {name} | {book['records']-nontext:,} | {nontext:,} |")
        line()
        line("## Books")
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
            ("jurisdictions", "Local jurisdiction inventory"),
            ("jurisdiction-review", "Local code or body gaps"),
            ("publication-leads", "Local references with a published heading candidate"),
            ("publication-sections", "Municipal PDF section candidates"),
            ("portland-map-review", "Ambiguous or county map symbols"),
            ("ors-timeline", "Statutory changes with chapter date evidence"),
            ("ors-numbering", "Statutory numbering paths"),
            ("citation-leads", "Unmatched core occurrences with additional evidence"),
            ("historical-sections", "Headings in archived development and zoning publications"),
            ("commencement-gaps", "Chapters needing date review"),
            ("commencements", "Printed chapter dates and operative clauses"),
            ("defined-terms", "Quoted definition candidates"),
            ("definition-links", "Explicit definition references"),
            ("county-gaps", "County extraction issues"),
            ("reporter-leads", "Possible reporter volume transcription errors"),
            ("findings", "Follow-up on definitions, exceptions, fees and historical numbers"),
            ("amendments", "Amendment, history and timing language"),
            ("rule-changes", "Same-number rule comparison"),
            ("municipal-gaps", "Original municipal source gaps"),
            ("city-code-gaps", "Additional city code gaps"),
            ("document-numbers", "Ambiguous numbers excluded from unmatched citations"),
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


def snapshot():
    """Publish machine-readable counts and hashes without reading the private cache."""
    books = [json.loads(p.read_text()) for p in sorted(ROOT.glob("*/manifest.json"))]
    places = list(csv_rows("jurisdictions.csv"))
    reports = {}
    for name in (
        "jurisdictions",
        "jurisdiction-review",
        "publication-sections",
        "publication-leads",
        "irrigon-titles",
        "portland-map-review",
        "ors-timeline",
        "ors-numbering",
        "commencement-gaps",
        "unmatched",
        "findings",
        "citation-leads",
        "definition-links",
    ):
        path = OUT / (name + ".csv")
        reports[name] = dict(
            path=path.as_posix(), records=sum(1 for _ in csv_rows(path.name)), sha256=digest(path)
        )
    return dict(
        version=re.search(r'(?m)^version = "([0-9.]+)"', Path("lakefile.toml").read_text())[1],
        indexSchema=2,
        coreBooks=len(books),
        coreRecords=sum(b["records"] for b in books),
        jurisdictions=len(places),
        dedicatedCodeText=sum(bool(int(r["codeRecords"])) for r in places),
        reviewFiles=reports,
        warning="Counts describe this edition. Verify current law and source terms independently.",
    )


if __name__ == "__main__":
    write_report()
    (OUT / "snapshot.json").write_text(json.dumps(snapshot(), indent=2) + "\n")
