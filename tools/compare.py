"""Reconcile identifiers across the pinned formal declarations and published snapshots."""

import csv
import json
import re
from collections import Counter, defaultdict
from pathlib import Path

from audit import OUT, rows


def declarations():
    base = Path("vendor/lean-us-law/States/OR")
    decl = re.compile(r'noncomputable def «s([^»]+)» : Sec := ⟨"([^"]+)", \.(\w+),')
    for folder, prefix in [("Code", "ORS "), ("Admin", "OAR ")]:
        for p in sorted((base / folder).glob("T*/S*.lean")):
            for n, line in enumerate(p.open(), 1):
                m = decl.match(line)
                if m:
                    yield prefix + m[1], (m[2], m[3], f"{p}:{n}")


def main():
    versions = ["Statutes", "AdministrativeRules", "OctoberRules"]
    ids = defaultdict(dict)
    for book, r in rows():
        if book not in versions or " Chapter " in r["citation"]:
            continue
        ids[book].setdefault(r["citation"], set()).add(r["kind"])
    encoded = dict(declarations())
    assert "ORS 90.300" in encoded and "OAR 101-001-0000" in encoded
    summary = {}
    missing = defaultdict(list)
    with (OUT / "structure-gaps.csv").open("w") as f:
        w = csv.writer(f, lineterminator="\n")
        w.writerow(
            [
                "book",
                "citation",
                "difference",
                "record_kind",
                "encoded_status",
                "lean_id",
                "declaration",
            ]
        )
        for book in versions:
            counts = Counter()
            prefix = "ORS " if book == "Statutes" else "OAR "
            keys = {k for k in encoded if k.startswith(prefix)}
            for key in sorted(keys | ids[book].keys()):
                id, status, file = encoded.get(key, ("", "", ""))
                kinds = ids[book].get(key, set())
                if not kinds:
                    reason = "only in Lean structure"
                elif not status:
                    reason = "only in publication"
                    missing[book].append(key.split()[1])
                elif (kinds == {"history"}) == (status == "inForce"):
                    reason = "review status"
                else:
                    reason = "agrees on identifier and broad status"
                counts[reason] += 1
                if not reason.startswith("agrees"):
                    w.writerow([book, key, reason, "/".join(sorted(kinds)), status, id, file])
            summary[book] = dict(counts)
    a, b = ids[versions[1]], ids[versions[2]]
    with (OUT / "rule-editions.csv").open("w") as f:
        w = csv.writer(f, lineterminator="\n")
        w.writerow(["citation", "edition_with_identifier"])
        for key in sorted(a.keys() ^ b.keys()):
            w.writerow([key, "January" if key in a else "October"])
    (OUT / "structure-summary.json").write_text(json.dumps(summary, indent=2) + "\n")
    with Path("Oregon/Supplement.lean").open("w") as f:
        print(
            "import UsLaw.Kernel.Basic\n\n-- Published identifiers without an exact match in the pinned upstream snapshot.",
            file=f,
        )
        for book, numbers in missing.items():
            print("namespace Oregon.Supplement." + book, file=f)
            for n in numbers:
                assert re.fullmatch("[0-9A-Za-z.-]+", n)
                print(
                    f'def «s{n}» : UsLaw.Sec := ⟨"/us/or/supplement/{book}/{n}", .unknown, []⟩',
                    file=f,
                )
            print("end Oregon.Supplement." + book, file=f)
    print(summary)


if __name__ == "__main__":
    main()
