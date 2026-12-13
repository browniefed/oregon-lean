"""Index numbered headings in dated development codes. Exclude current-law lookups."""

import csv
import json
import re
from collections import Counter
from pathlib import Path

from generate import clean

from audit import OUT, ROOT

HEADING = re.compile(
    r"(?im)^[ \t]*(?:(SECTION|SEC\.|§+)\s+)?(\d{1,3}[a-z]?(?:[.-]\d{1,4}[a-z]?){1,4})[.*:]?[ \t]+([A-Z][^\n]{2,142})$"
)


def candidates(text):
    matches = [
        m
        for m in HEADING.finditer(text)
        if m[3][0].isupper()
        and not re.search(r"\.{3}|\s{4,}\d+\s*$", m[3])
        and not re.match(
            r"^(?:AND|OR|TO|THE|OF|IS|IN|IF|AS|ON|WITH|FOR|THROUGH|SHALL)\b", m[3], re.I
        )
    ]
    if len(matches) < 4:
        return
    for m, end in zip(matches, [x.start() for x in matches[1:]] + [len(text)]):
        segment = text[m.end() : end]
        # Tables of contents often wrap across multiple lines.
        if re.search(
            r"\.{4}|(?:^|\n)\s*\d{1,3}\s*\*? +[A-Z][^\n]{1,95}\n\s*\d{1,3}\b", segment[:220]
        ):
            continue
        if len(segment.strip()) < 90 or len(segment) > 145000:
            continue
        if not m[1] and not re.search(r"\.\d{2,4}", m[2]):
            continue
        yield m[2], clean(m[3]), m.start(), end


def main():
    places = {}
    for k, table in [("county", "counties"), ("city", "cities")]:
        with (OUT / (table + ".csv")).open() as fh:
            for r in csv.DictReader(fh):
                if r["archive_book"]:
                    places[r["archive_book"]] = k + "/" + r["slug"]
    with (OUT / "planning-documents.csv").open() as f:
        docs = {
            (r["book"], r["citation"]): r
            for r in csv.DictReader(f)
            if r["book"]
            and int(r["characters"]) > 10000
            and re.search(
                r"\b(?:codes?|ordinances?|zoning|development regulations)\b", r["title"], re.I
            )
        }
    counts = Counter()
    with (OUT / "historical-sections.csv").open("w") as f, Path("Metro/Historical.jsonl").open(
        "w"
    ) as idx:
        w = csv.writer(f, lineterminator="\n")
        w.writerow("place book edition document number heading start stop file line url".split())
        for book, slug in sorted(places.items()):
            for p in sorted((ROOT / book).glob("*.jsonl")):
                for i, l in enumerate(p.open(), 1):
                    row = json.loads(l)
                    d = docs.get((book, row["citation"]))
                    if not d:
                        continue
                    for number, heading, start, stop in candidates(row["text"]):
                        counts[slug] += 1
                        w.writerow(
                            [
                                slug,
                                book,
                                d["issued"],
                                row["citation"],
                                number,
                                heading,
                                start,
                                stop,
                                p,
                                i,
                                row["source"],
                            ]
                        )
                        idx.write(
                            json.dumps(
                                dict(
                                    place=slug,
                                    document=row["citation"],
                                    number=number,
                                    issued=d["issued"],
                                    start=start,
                                    stop=stop,
                                ),
                                separators=(",", ":"),
                            )
                            + "\n"
                        )
    print(
        len(counts),
        sum(counts.values()),
        [
            (k, counts[k])
            for k in ("county/deschutes", "county/douglas", "county/polk", "county/harney")
        ],
    )


if __name__ == "__main__":
    main()
