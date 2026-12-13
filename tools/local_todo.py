"""Rebuild the local TODO from tracked audit evidence, without network access."""
import argparse
import csv
import io
import json
from collections import Counter, defaultdict
from pathlib import Path

from city_browser import quarantine

AUDIT = Path(__file__).resolve().parents[1] / "audit"
OUTPUT = AUDIT / "local-todo.csv"


def rows(name):
    with (AUDIT / name).open(encoding="utf-8", newline="") as f:
        yield from csv.DictReader(f)


def by_city(name):
    return {r["city"]: r for r in rows(name)}


def tasks():
    cities = by_city("city-code-coverage.csv")
    handoff = by_city("expansion-handoff.csv")
    supplements = by_city("expansion.csv")
    recovered = {r["place"]: int(r["filled_gaps"]) for r in rows("recovery.csv")}
    web = Counter(r["city"] for r in rows("expansion-web-gaps.csv"))
    unmatched = Counter(r["city"] for r in rows("expansion-unmatched.csv"))
    ambiguous = Counter(r["city"] for r in rows("expansion-ambiguous.csv"))
    evidence = defaultdict(Counter)
    with (AUDIT / "publisher-review.jsonl").open(encoding="utf-8") as f:
        for r in map(json.loads, f):
            evidence[r["book"]][r["status"]] += 1

    for r in rows("jurisdictions.csv"):
        name, place = r["name"], r["place"]
        city = place.startswith("city/")
        book = r["codeBook"]
        scope = "core" if book else "missing"
        leads = r["source"].split("|")
        if city:
            coverage = cities[name]
            if place != "city/" + coverage["slug"]:
                raise ValueError(f"City slug mismatch for {name}")
            book, scope = coverage["book"], coverage["scope"]
            if name in supplements:
                leads.insert(0, supplements[name]["source"])

        stats = evidence.get(book, Counter())
        exceptions = sum(stats.values()) - stats["body_observed"] - stats["heading_only"]
        missing = int(r["missingBodies"])
        restored = recovered.get(place, 0)
        pending = missing - restored
        if pending < 0:
            raise ValueError(f"Check recovery scope for {place}")
        if scope == "missing":
            task = "obtain_code"
            action = "Locate the enacted code, zoning rules and amendment register."
        elif scope in {"historical_only", "charter_only"}:
            task = "obtain_current_code"
            action = "Obtain current ordinances and reconcile the existing text to their amendment history."
        elif r["review"] == "title_review":
            task = "check_titles"
            action = "Retrieve Irrigon Title 3 and compare Title 10 to its original pages."
        elif pending:
            task = "restore_bodies"
            action = "Compare publisher evidence by document ID and edition. Restore verified missing text."
        elif restored:
            task = "verify_recovery"
            action = "Check captured bodies for omissions, tables, later amendments and applicability."
        elif exceptions:
            task = "inspect_documents"
            action = "Inspect the publisher exceptions for maps, empty documents and other extraction gaps."
        elif web[name]:
            task = "retrieve_sections"
            action = "Check listed web gaps when permitted. Verify missing sections against the publisher."
        elif scope == "partial":
            task = "complete_collection"
            action = "Compare captured material against the full code, charter, development code and amendments."
        else:
            task = "verify_edition"
            action = "Compare title inventory, effective dates, attachments and later amendments with the issuer."
        # The 29-city notes describe one dated pass. Ignore outdated instructions after a scope change.
        if city and name in handoff and scope == handoff[name]["scope"]:
            action = handoff[name]["next_step"]
            leads.insert(0, handoff[name]["lead_url"])
        lead = next((u for u in leads if u and not quarantine(name, u)), "")
        yield dict(place=place, name=name, task=task, scope=scope, book=book,
                   missing_bodies=missing, recovered=restored, pending_bodies=pending,
                   body_observed=stats["body_observed"],
                   heading_only=stats["heading_only"], publisher_exceptions=exceptions,
                   expansion_web_gaps=web[name], expansion_unmatched=unmatched[name],
                   expansion_ambiguous=ambiguous[name], next_step=action, lead_url=lead)


def render():
    data = sorted(tasks(), key=lambda r: (r["task"], r["place"]))
    out = io.StringIO()
    writer = csv.DictWriter(out, fieldnames=list(data[0]), lineterminator="\n")
    writer.writeheader()
    writer.writerows(data)
    return out.getvalue().encode("utf-8")


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--check", action="store_true")
    args = parser.parse_args()
    content = render()
    if args.check:
        if not OUTPUT.exists() or OUTPUT.read_bytes() != content:
            raise SystemExit("Stale local TODO. Run python tools/local_todo.py")
    else:
        OUTPUT.write_bytes(content)
