"""Add other Oregon code partitions without treating city web crawls as laws."""

import csv

import duckdb
from city_sources import roster
from generate import BOOKS, generate
from irrigon import generate_titles
import issuers
import cove
import sisters

import metro
from metro import BASE


def config(row):
    # Use issuer sources for wrong-place partitions and Sisters' contents-only extract.
    if "City" + row["book"] in {*issuers.BOOK_IDS, cove.BOOK, sisters.BOOK}:
        return None
    gnis = row["gnis"]
    for folder in ["data", "data_2", "data_3"]:
        path = BASE / f"{folder}/{gnis}_html.parquet"
        if not path.exists():
            continue
        total, numeric = duckdb.sql(
            """SELECT count(*),count_if(regexp_matches(doc_id,'^[0-9]{7,}$'))
          FROM read_parquet(?) WHERE NOT regexp_matches(doc_id,'^[0-9]+-https?-')""",
            params=[str(path)],
        ).fetchone()
        if not total:
            continue
        meta = next(
            (
                prefix
                for prefix in [folder + "/", ""]
                if (BASE / f"{prefix}metadata/{gnis}.json").exists()
            ),
            None,
        )
        return (gnis, folder, meta, "ecode" if numeric == total else "raw")


def main():
    with open("audit/city-code-gaps.csv", "w") as f, open("audit/city-code-index.csv", "w") as g:
        metro.gaps = csv.writer(f, lineterminator="\n")
        metro.gaps.writerow(["book", "document", "citation", "issue_or_heading", "source"])
        metro.inventory = csv.writer(g, lineterminator="\n")
        metro.inventory.writerow(
            ["book", "gnis", "dataset_updated_utc", "document", "citation", "kind", "location"]
        )
        for r in roster():
            if r["book"] in metro.CITIES or r["city"] in ("Portland", "Gresham"):
                continue
            cfg = config(r)
            if not cfg:
                continue
            name = "City" + r["book"]
            BOOKS[name] = lambda n=name, c=cfg, p=r["city"]: metro.city(n, c, p)
            generate(name)
        generate_titles(metro.inventory)
        issuers.publish(metro.inventory)
        cove.publish(metro.inventory)
        sisters.publish(metro.inventory)


if __name__ == "__main__":
    main()
