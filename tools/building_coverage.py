"""Map registered building checks to synthetic IFC evidence and observed Lean results."""

import argparse
import csv
import io
import json
import re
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


def subject_profiles(path, manifest, facts):
    """Observe the example subjects. Presence does not imply a rule used a set."""
    import ifcopenshell

    model = ifcopenshell.open(str(path))
    groups = sorted(
        set(manifest) - {"schema", "sha256", "coverageConfirmed", "disciplines"}
    )
    by_subject = defaultdict(set)
    for fact in facts:
        by_subject[fact["subject"]].add(fact["rule"])
    subjects = {}
    for entity in model.by_type("IfcRoot"):
        guid = entity.GlobalId
        if guid in by_subject:
            if guid in subjects:
                raise ValueError(f"Ambiguous example subject in {path.name}")
            subjects[guid] = entity
    if subjects.keys() != by_subject.keys():
        raise ValueError(f"Unresolved example subject in {path.name}")
    profiles = defaultdict(set)
    for guid, subject in subjects.items():
        props, quantities = set(), set()
        for rel in getattr(subject, "IsDefinedBy", ()):
            if not rel.is_a("IfcRelDefinesByProperties"):
                continue
            definition = rel.RelatingPropertyDefinition
            if definition.is_a("IfcPropertySet"):
                props.add(definition.Name)
            elif definition.is_a("IfcElementQuantity"):
                quantities.add(definition.Name)
            else:
                raise ValueError(f"Review new property definition in {path.name}")
        kind = subject.is_a()
        predefined = getattr(subject, "PredefinedType", None)
        # Do not emit project labels, values, identifiers or nested manifest data.
        names = [kind, *props, *quantities, *groups, *by_subject[guid]]
        if predefined is not None:
            names.append(predefined)
        if any(
            not name
            or not re.fullmatch(r"[A-Za-z][A-Za-z0-9_.]*", name)
            or "PRIVATE" in name.upper()
            or name in subjects
            for name in names
        ):
            raise ValueError(f"Review unexpected example field in {path.name}")
        profile = (
            kind,
            predefined or "",
            " ".join(sorted(props)),
            " ".join(sorted(quantities)),
            " ".join(groups),
        )
        profiles[profile].update(by_subject[guid])
    return profiles


def audits():
    """Only use checked-in examples. Never serialize project facts or private identifiers."""
    with (AUDIT / "building-checks.csv").open() as f:
        rules = {
            row["rule"]: row["discipline"]
            for row in csv.DictReader(f)
            if row["status"] == "experimental"
        }
    facts, origins, products = [], [], set()
    observed = []

    def collect(path, manifest, prefix=""):
        assertions = json.loads(manifest.read_text())
        items, trace = extract(path, assertions)
        profiles = subject_profiles(path, assertions, items)
        for profile, checks in profiles.items():
            observed.append(
                (prefix + manifest.name, *profile, " ".join(sorted(checks)))
            )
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
    subjects = io.StringIO()
    writer = csv.writer(subjects, lineterminator="\n")
    writer.writerow(
        [
            "manifest",
            "ifcClass",
            "predefinedType",
            "propertySets",
            "quantitySets",
            "manifestGroups",
            "rules",
        ]
    )
    writer.writerows(sorted(observed))
    return buf.getvalue(), subjects.getvalue()


def inventory():
    return audits()[0]


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument(
        "--subjects", action="store_true", help="list synthetic IFC subject profiles"
    )
    args = parser.parse_args()
    coverage, subjects = audits()
    print(subjects if args.subjects else coverage, end="")
