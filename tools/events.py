"""Locate explicit legislative dates without inferring commencement from approval."""

import csv
import datetime as dt
import json
import re
from collections import defaultdict
from pathlib import Path

MONTHS = (
    "January February March April May June July August September October November December".split()
)
DATE = re.compile(
    r"\b(Approved by the Governor|Effective date|takes effect|becomes operative on|is repealed on)\s+("
    + "|".join(MONTHS)
    + r")\s+(\d{1,2}),\s*(\d{4})\b",
    re.I,
)
EVENTS = ["approval", "effective_date", "takes_effect", "operational_clause", "repeal_clause"]


# Some measures print a declaration of effect instead of the usual date footer.
# Require an affirmative vote and the actual in-force date, never the date of
# the election or the date of the Governor's proclamation alone.
CALENDAR = r"(" + "|".join(MONTHS) + r")\s+(\d{1,2}),\s*(\d{4})\b"
DECLARATION = re.compile(
    r"full\s+force\s+and\s+effect\s+(?:as\s+provided\s+in\s+.{1,108}?Constitution\s+\(i\.e\.,\s+)?on\s+"
    + CALENDAR,
    re.S | re.I,
)
SECTION_DATE = re.compile(
    r"Effective date for Sections?\s+[\d,\s]+(?:and\s+\d+(?:\s+to\s+\d+)?\s+)?" + CALENDAR, re.I
)


def special_dates(text):
    for pattern, event in [
        (DECLARATION, "effective_date"),
        (SECTION_DATE, "section_effective_date"),
    ]:
        for m in pattern.finditer(text):
            if len(text) - m.start() > 1800:
                continue
            if pattern is DECLARATION:
                before = " ".join(
                    text[max(0, m.start() - 520) : m.start()].replace("-\n", "").lower().split()
                )
                if (
                    "proclamation of the governor" not in before
                    or "affirmative majority" not in before
                ):
                    continue
            try:
                date = dt.date(int(m[3]), MONTHS.index(m[1].title()) + 1, int(m[2]))
            except ValueError:
                continue
            context = " ".join(text[max(0, m.start() - 160) : m.end() + 120].split())
            yield event, date.isoformat(), m.start(), m[0], context


def extract(s):
    yield from special_dates(s)
    for m in DATE.finditer(s):
        try:
            d = dt.date(int(m[4]), MONTHS.index(m[2].title()) + 1, int(m[3]))
        except ValueError:
            continue
        event = EVENTS[
            [
                "approved by the governor",
                "effective date",
                "takes effect",
                "becomes operative on",
                "is repealed on",
            ].index(m[1].lower())
        ]
        # Footer dates are the only entries used by the date lookup.
        if event in ("approval", "effective_date"):
            prefix = s[s.rfind("\n", 0, m.start()) + 1 : m.start()].strip()
            proclamation = event == "effective_date" and prefix.endswith("Oregon Constitution.")
            if len(s) - m.start() > 1200 or (prefix and not proclamation):
                continue
        context = " ".join(s[max(0, m.start() - 160) : m.end() + 80].split())
        yield event, d.isoformat(), m.start(), m[0], context


def main():
    dates = defaultdict(set)
    notes = {}
    with open("audit/commencements.csv", "w") as f:
        w = csv.writer(f, lineterminator="\n")
        w.writerow(
            "chapter event date offset printed context emergency_language file line url".split()
        )
        for book in ("SessionArchive", "SessionLaws"):
            for p in sorted(Path("Portland/Corpus", book).glob("*.jsonl")):
                for i, line in enumerate(p.open(), 1):
                    row = json.loads(line)
                    if not row["citation"].startswith("Or Laws "):
                        continue
                    t = row["text"]
                    emergency = bool(
                        re.search(
                            r"an emergency is declared to exist",
                            re.sub(r"\s+", " ", t.replace("-\n", "")),
                            re.I,
                        )
                    )
                    for event, date, offset, match, context in extract(t):
                        if event == "effective_date":
                            dates[row["citation"]].add(date)
                            tail = t[offset + len(match) :]
                            if re.search(
                                r"referendum|do not take effect|rejected by the voters|\bHowever,|enjoining|overturn(?:ed)? the veto",
                                tail,
                                re.I,
                            ):
                                notes[row["citation"]] = "review_following_note"
                        w.writerow(
                            [
                                row["citation"],
                                event,
                                date,
                                offset,
                                match,
                                context,
                                emergency,
                                p,
                                i,
                                row["source"],
                            ]
                        )

    with open("audit/session-chapters.csv") as src, open("audit/commencement-gaps.csv", "w") as dst:
        w = csv.writer(dst, lineterminator="\n")
        w.writerow(["chapter", "issue", "printed_dates", "url"])
        for r in csv.DictReader(src):
            key = r["citation"]
            found = dates[key]
            if len(found) != 1 or key in notes:
                issue = (
                    "no_single_footer"
                    if not found
                    else "multiple_dates" if len(found) > 1 else notes[key]
                )
                w.writerow([key, issue, "|".join(sorted(found)), r["url"]])


if __name__ == "__main__":
    main()
