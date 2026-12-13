"""Quoted definition keys and explicit same-term inheritance. Keep versions separate."""

import csv
import json
import re
from collections import defaultdict

from diagnostics import restricted

from audit import OUT, ROOT, safe, scope

TERM = re.compile(
    r'["“]([A-Za-z][\w /,\'’()-]{0,98})["”](?:\s+|:\s+(?=(?:\([a-zA-Z]\)\s*)?(?:except |means?|includes?)))(means?|includes?|\([a-zA-Z]\)\s+(?:except|means?|includes?)|has the meaning (?:given|provided|specified|assigned)(?: (?:to )?(?:the|that|such) term| to it)? in)\s+',
    re.I,
)
TARGET = re.compile(
    r"(ORS \d{1,3}[A-Z]?\.\d{3,4}|OAR \d{3}-\d{3}-\d{4}|PCC \d{1,2}\.\d{2,3}\.\d{3})\b"
)


def entries():
    for p in sorted(ROOT.glob("*/*.jsonl")):
        book = p.parent.name
        if restricted(book):
            continue
        for i, line in enumerate(p.open(), 1):
            r = json.loads(line)
            if r["kind"] in ("heading", "missing_body", "history", "link", "section_candidate"):
                continue
            t = r["text"]
            # Editorial notes can reproduce other enactments that cite the parent.
            # Stop at the first standalone Note instead of assigning it to the section.
            if book == "Statutes":
                t = t.split("\nNote:", 1)[0]
            for m in TERM.finditer(t):
                target = (
                    TARGET.match(t, m.end()) if m[2].lower().startswith("has the meaning") else None
                )
                yield dict(
                    book=book,
                    citation=r["citation"],
                    term=m[1],
                    target=target[0] if target else "",
                    file=str(p),
                    line=i,
                    offset=m.start(1),
                    source=r["source"],
                    excerpt=safe(" ".join(t[m.start() : m.end() + 160].split())),
                )


def trace(index, key, ancestors=()):
    if key in ancestors:
        return "cycle_candidate"
    if len(ancestors) >= 32:
        return "depth_review"
    rows = index.get(key, ())
    if not rows:
        return "definition_not_located"
    if len(rows) > 1:
        return "multiple_candidates"
    r = rows[0]
    if not r["target"]:
        return "local_candidate"
    return trace(index, (scope(r["book"], r["target"]), r["target"], key[2]), ancestors + (key,))


def main():
    index = defaultdict(list)
    with (OUT / "defined-terms.csv").open("w") as f:
        w = csv.DictWriter(
            f,
            fieldnames="book citation term target file line offset source excerpt".split(),
            lineterminator="\n",
        )
        w.writeheader()
        for r in entries():
            w.writerow(r)
            index[scope(r["book"], r["citation"]), r["citation"], r["term"].casefold()].append(r)
    with (OUT / "definition-links.csv").open("w") as f:
        w = csv.writer(f, lineterminator="\n")
        w.writerow("book citation term target status file line offset source".split())
        for key, rows in index.items():
            for r in rows:
                if r["target"]:
                    w.writerow(
                        [
                            r["book"],
                            r["citation"],
                            r["term"],
                            r["target"],
                            trace(index, key),
                            r["file"],
                            r["line"],
                            r["offset"],
                            r["source"],
                        ]
                    )


if __name__ == "__main__":
    main()
