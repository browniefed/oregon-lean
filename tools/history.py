"""Record printed amendment and commencement language with reproducible offsets."""

import csv
import json
import re

from audit import OUT, ROOT, safe

NUMBER = r"\d{1,3}[A-Z]?\.\d{3,4}"
CHANGE = re.compile(
    r"\bORS\s+("
    + NUMBER
    + r")(?:,\s+as\s+amended\s+by\s+[^;]{1,175}?,)?\s+is\s+(amended|repealed|renumbered)\b"
)
DATES = re.compile(
    r"\b(?:effective date|takes? effect|becomes? operative|operative date|sunsets?|is repealed on)\b",
    re.I,
)
FORMER = re.compile(r"\b(Formerly|Renumbered)\s+(?:ORS\s+)?(" + NUMBER + r")\b")
REPEAL = re.compile(r"\bRepealed by\b")


def observations(book, row):
    text = row["text"]
    key = row["citation"]
    if book == "Statutes":
        for m in FORMER.finditer(text):
            yield m[1].lower(), "ORS " + m[2], m
        if row["kind"] == "history":
            for m in REPEAL.finditer(text):
                yield "repeal_note", key, m
    elif key.startswith("Or Laws "):
        for m in CHANGE.finditer(text):
            yield m[2], "ORS " + m[1], m
        for m in DATES.finditer(text):
            yield "timing_clause", "", m


def rows():
    for book in ("SessionArchive", "SessionLaws", "Statutes"):
        for p in sorted((ROOT / book).glob("*.jsonl")):
            with p.open() as f:
                for line, s in enumerate(f, 1):
                    row = json.loads(s)
                    for action, target, m in observations(book, row):
                        context = " ".join(
                            row["text"][max(0, m.start() - 65) : m.end() + 135].split()
                        )
                        yield [
                            action,
                            row["citation"],
                            target,
                            safe(m[0]),
                            safe(context),
                            row["source"],
                            p,
                            line,
                            m.start(),
                        ]


if __name__ == "__main__":
    with (OUT / "amendments.csv").open("w") as f:
        w = csv.writer(f, lineterminator="\n")
        w.writerow("event source target printed excerpt url file line offset".split())
        w.writerows(rows())
