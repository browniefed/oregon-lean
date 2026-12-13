"""Recover repeated PDF section headings from selected city code publications."""

import re
from collections import defaultdict

from generate import clean, record

# Match a table entry to a later heading within the same named code document.
PUBLISHERS = {
    "Stayton": r"^Chapter \d+\.\d+",
    "Gold Hill": r"^Title \d+",
    "Lafayette": r"^Chapter \d+\.\d+",
    "Stanfield": r"^(?:Chapter|\d+\.)",
    "Gates": r"Zoning ordinance",
    "Island City": r"^Island City Development Code",
    "Adams": r"^Development Code",
    "Independence": r"^Full Development Code",
}
PATTERN = re.compile(r"(?im)^[ \t]*(?:section\s+)?(\d{1,2}(?:\.\d{1,3}){2,3})(?!\w|\.\d)")


def candidates(place, document, writer):
    if place not in PUBLISHERS or not re.search(PUBLISHERS[place], document["heading"], re.I):
        return
    body = document["text"]
    matches = defaultdict(list)
    for m in PATTERN.finditer(body):
        label = re.search(r"[A-Za-z][A-Za-z'-]+", body[m.end() : m.end() + 60])
        if label and label.start() < 20:
            matches[m[1]].append((m.start(1), label[0].lower()))
    starts = []
    for number, hits in matches.items():
        possible = [pos for pos, word in hits[1:] if word == hits[0][1] and pos > hits[0][0] + 80]
        if possible:
            starts.append((possible[0], number))
    starts.sort()
    ends = {num: end for (_, num), end in zip(starts, [i for i, _ in starts[1:]] + [len(body)])}
    offsets = {num: start for start, num in starts}
    for number, hits in matches.items():
        start = offsets.get(number)
        stop = ends.get(number)
        excerpt = body[start:stop].strip() if start is not None else ""
        accepted = len(excerpt) > 80 and not re.search(r"\.{4,}", excerpt[:120])
        writer.writerow(
            [
                place,
                document["citation"],
                number,
                len(hits),
                start,
                stop,
                "indexed" if accepted else "review",
                document["source"],
            ]
        )
        if accepted:
            yield record(
                number, clean(excerpt)[:105], document["source"], excerpt, "section_candidate"
            )
