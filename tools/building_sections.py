"""Join section starts to explicit register citations, independently of book text."""

import csv
import re
from collections import defaultdict

if __package__:
    from . import building_contents
else:
    import building_contents


# Count these with the parent edition in broad inventory totals. Keep them
# separate when comparing exact publisher printings with the check register.
SUPPLEMENTS = {("structural", "2025 OSSC (April 2026)"): "2025 OSSC"}

# Only parse a leading citation and its directly coordinated citations. A
# decision number or a code reference inside a BCD narrative is not a link.
REFERENCE = re.compile(
    r"(?:Table )?((?:[A-Z]-)?[A-Z]{0,3}[0-9]{3,4})"
    r"(?:\.[0-9]+[A-Z]?)*(?:\([A-Za-z0-9]+\))*(?=$|[ ,–])"
)
JOIN = re.compile(r"(?: and | or | / |, |–)")


def cited_sections(provision):
    pos = 0
    ids = set()
    while True:
        token = REFERENCE.match(provision, pos)
        if token is None:
            break
        ids.add(token[1])
        separator = JOIN.match(provision, token.end())
        if separator is None:
            break
        pos = separator.end()
    return ids


def links(sku, checks):
    """Return exact-edition rule names, with unmatched citations kept visible."""
    book = building_contents.BOOKS[sku]
    entries = {
        r["identifier"]: r
        for r in building_contents.read(building_contents.SNAPSHOT.read_bytes())
        if r["sku"] == sku and r["kind"] == "section"
    }
    references = defaultdict(set)
    indirect = []
    for row in checks:
        if (
            row["status"] != "experimental"
            or row["discipline"] != book.discipline
            or row["edition"] != book.edition
        ):
            continue
        ids = cited_sections(row["provision"])
        if not ids:
            indirect.append(row["rule"])
        for key in ids:
            references[key].add(row["rule"])
    return entries, references, sorted(indirect)


def review(sku, checks, outcomes):
    entries, references, indirect = links(sku, checks)
    book = building_contents.BOOKS[sku]
    rows = []
    linked = set()
    for key, entry in entries.items():
        rules = sorted(references.get(key, ()))
        linked.update(rules)
        rows.append(
            {
                "identifier": key,
                "printedPage": entry["printedPage"],
                "rules": rules,
                "ifcBothOutcomes": [
                    rule
                    for rule in rules
                    if outcomes.get((book.discipline, rule)) == (True, True)
                ],
            }
        )
    cited = sum(bool(row["rules"]) for row in rows)
    return {
        "sku": sku,
        "edition": book.edition,
        "status": "reviewOnly",
        "notice": (
            "Only leading citations in experimental checks with the exact edition "
            "and discipline are linked. Inspect their sources, including amendments "
            "and alternate methods. A link proves neither section coverage nor adoption. "
            "IFC outcomes are synthetic and may depend on reviewer assertions."
        ),
        "indexedSections": len(rows),
        "withCitation": cited,
        "withoutCitation": len(rows) - cited,
        "linkedRules": len(linked),
        "outsideIndex": {
            key: sorted(references[key])
            for key in sorted(references.keys() - entries.keys())
        },
        "withoutLeadingCitation": indirect,
        "separatelyDatedRules": {
            label: sorted(
                row["rule"]
                for row in checks
                if row["status"] == "experimental"
                and row["discipline"] == area
                and row["edition"] == label
            )
            for (area, label), parent in SUPPLEMENTS.items()
            if (area, parent) == (book.discipline, book.edition)
        },
        "sections": rows,
    }


def heading_queue(sku, hits):
    """Prioritize private heading candidates without exposing their page text."""
    path = building_contents.SNAPSHOT.with_name("building-checks.csv")
    with path.open(encoding="utf-8", newline="") as stream:
        entries, refs, _ = links(sku, csv.DictReader(stream))
    return [key for key in entries if hits[key] and key not in refs]
