"""Compare distinct incorporated PortlandMaps codes with the local Title 33 snapshot."""

import argparse
import csv
import json
from collections import defaultdict
from pathlib import Path

from parcel import BASE_ZONES, COUNTY_ZONES, OVERLAYS, PLAN_DISTRICTS, ZONES, query

ROOT = Path(__file__).resolve().parents[1]
MAPPINGS = {"ZONE": BASE_ZONES, "OVRLY": OVERLAYS, "PLDIST": PLAN_DISTRICTS}
INVENTORY = ROOT / "audit/portland-map-codes.csv"
REVIEW = ROOT / "audit/portland-map-review.csv"
FIELDS = ["field", "code", "citation", "status", "heading", "source"]


def live_codes():
    codes = set()
    for field in MAPPINGS:
        rows = query(
            ZONES + "0",
            where="UNINC='N'",
            outFields=field,
            returnGeometry="false",
            returnDistinctValues="true",
        )
        if not rows:
            raise ValueError(f"No {field} records from PortlandMaps")
        for row in rows:
            for code in (row["attributes"][field] or "").split(","):
                if code.strip():
                    codes.add((field, code.strip()))
    return codes


def resolve(codes):
    chapters = defaultdict(list)
    for path in sorted((ROOT / "Portland/Corpus/Zoning").glob("*.jsonl")):
        with path.open() as f:
            for line in f:
                row = json.loads(line)
                chapters[row["citation"]].append(row)
    for field, code in sorted(codes):
        targets = MAPPINGS[field].get(code, "").split()
        if not targets:
            county = COUNTY_ZONES.get(code) if field == "ZONE" else None
            yield [
                field,
                code,
                "",
                "county_zoning" if county else "unknown_code",
                county or "",
                ZONES + "0",
            ]
        for target in targets:
            citation = "PCC 33." + target
            matches = chapters[citation]
            if not matches:
                yield [field, code, citation, "missing_chapter", "", ""]
            for item in matches:
                status = "multiple_records" if len(matches) > 1 else "matched"
                yield [field, code, citation, status, item["heading"], item["source"]]


def write(path, rows):
    with path.open("w", newline="") as f:
        writer = csv.writer(f, lineterminator="\n")
        writer.writerow(FIELDS)
        writer.writerows(rows)


def saved_codes():
    with INVENTORY.open() as f:
        return {(r["field"], r["code"]) for r in csv.DictReader(f)}


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument(
        "--live", action="store_true", help="Refresh the list of symbols from PortlandMaps"
    )
    args = parser.parse_args()
    codes = live_codes() if args.live else saved_codes()
    rows = list(resolve(codes))
    write(INVENTORY, rows)
    write(REVIEW, [r for r in rows if r[3] != "matched"])
