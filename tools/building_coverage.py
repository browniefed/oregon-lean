"""Map registered building checks to synthetic IFC evidence and observed Lean results."""

import csv
import io
import json
from collections import defaultdict
from pathlib import Path
from tempfile import TemporaryDirectory

from building_examples import FIXTURES, examples
from building_ifc import extract
from building_report import findings_only, notices_only
from law import query

HERE = Path(__file__).resolve().parent
AUDIT = HERE.parent / "audit"
OUTCOMES = (
    "conditionMet",
    "conditionFailed",
    "requiresReview",
    "missingEvidence",
    "inapplicable",
)


def check_exports(decision, facts, products):
    """Exercise both public views against the same synthetic Lean decisions."""
    private = {
        value
        for f in facts
        for value in (f.get("subject"), f.get("evidenceRef"))
        if isinstance(value, str) and len(value) >= 12
    }
    private.update(products)
    private.add("PRIVATE")
    expected = decision["findings"]
    for export in (findings_only(decision, facts), notices_only(decision)):
        rows = export["findings"]
        if len(rows) != len(expected):
            raise ValueError("Incomplete public IFC findings")
        for item, (raw, row) in enumerate(zip(expected, rows), 1):
            if (row["item"], row["rule"], row["status"]) != (
                item,
                raw["rule"],
                raw["status"],
            ):
                raise ValueError(f"Incorrect public outcome at item {item}")
            if not all(row.get(k) for k in ("source", "citation", "checkScope", "why")):
                raise ValueError(f"Missing public explanation at item {item}")
            if row["status"] != "conditionMet" and not row.get("nextStep"):
                raise ValueError(f"Missing public next step at item {item}")
        text = json.dumps(export)
        if any(marker in text for marker in private):
            raise ValueError("Private IFC identifier in public findings")


def inventory():
    """Only use checked-in examples. Never serialize project facts or private identifiers."""
    with (AUDIT / "building-checks.csv").open() as f:
        rules = {
            row["rule"]: row["discipline"]
            for row in csv.DictReader(f)
            if row["status"] == "experimental"
        }
    facts, origins, products = [], [], set()

    def collect(path, manifest, prefix=""):
        items, trace = extract(path, json.loads(manifest.read_text()))
        products.update(trace["products"])
        if not items:
            raise ValueError(f"No checks extracted from {manifest.name}")
        facts.extend(items)
        origins.extend([prefix + manifest.name] * len(items))

    for path in sorted(FIXTURES.glob("*.ifc")):
        # A model can support several independent, hash-bound review manifests.
        collect(path, path.with_suffix(".json"))
        for manifest in sorted(FIXTURES.glob(path.stem + ".*.json")):
            collect(path, manifest)
    with TemporaryDirectory() as tmp:
        for path in examples(Path(tmp)):
            collect(path, path.with_suffix(".json"), "extra/")

    decision = query({"action": "building", "facts": facts})
    findings = decision["findings"]
    if len(findings) != len(facts):
        raise ValueError("Lean returned an incomplete batch")
    check_exports(decision, facts, products)
    by_rule = defaultdict(lambda: defaultdict(set))
    for fact, name, finding in zip(facts, origins, findings):
        rule, status = finding["rule"], finding["status"]
        if rule != fact["rule"] or rule not in rules or status not in OUTCOMES:
            raise ValueError(f"Unexpected result for {name}, {fact['rule']}")
        by_rule[rule][status].add(name)
    missing = [
        r
        for r in rules
        if not (by_rule[r]["conditionMet"] or by_rule[r]["conditionFailed"])
    ]
    if missing:
        raise ValueError(f"Add a decisive IFC example for {sorted(missing)}")

    buf = io.StringIO()
    writer = csv.writer(buf, lineterminator="\n")
    writer.writerow(["discipline", "rule", *OUTCOMES])
    for rule in sorted(rules, key=lambda r: (rules[r], r)):
        writer.writerow(
            [rules[rule], rule, *(" ".join(sorted(by_rule[rule][s])) for s in OUTCOMES)]
        )
    return buf.getvalue()


if __name__ == "__main__":
    print(inventory(), end="")
