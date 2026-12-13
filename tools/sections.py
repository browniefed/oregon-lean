"""Index printed PDF section headings while retaining the original chapter records."""

import csv
import json
import re
from collections import Counter

from generate import BOOKS, OUT, SOURCES, clean, generate, record


def section_candidates(book):
    manifest = json.loads((OUT / book / "manifest.json").read_text())
    SOURCES.update(manifest["sources"])
    with open("audit/" + book + "-headings.csv", "w") as f:
        w = csv.writer(f, lineterminator="\n")
        w.writerow(["chapter", "candidate", "line_starts", "decision", "url"])
        for part in manifest["chunks"]:
            for line in (OUT / book / part["file"]).open():
                r = json.loads(line)
                text = r["text"]
                chapter = r["citation"]
                if book == "Zoning":
                    prefix = "PCC "
                    pattern = re.escape(chapter.split()[1]) + r"\.\d{3}"
                elif book == "Gresham" and chapter.startswith("GRC Chapter "):
                    prefix = ""
                    pattern = chapter.split()[-1] + r"\.\d{2}\.\d{3}"
                else:
                    continue
                matches = list(re.finditer(r"(?m)^(" + pattern + r")(?=[ \t\n]|$)", text))
                freq = Counter(m[1] for m in matches)
                # Require a contents entry and a repeated heading. Avoid later prose references.
                starts = []
                for num, n in freq.items():
                    hits = [m for m in matches if m[1] == num]

                    def title(m):
                        return (
                            clean(text[m.end() : m.end() + 160]).split()[0].strip(".,:").lower()
                            if text[m.end() : m.end() + 160].strip()
                            else ""
                        )

                    possible = [m for m in hits[1:] if title(m) and title(m) == title(hits[0])]
                    if possible:
                        starts.append(possible[-1])
                    w.writerow(
                        [chapter, prefix + num, n, "indexed" if possible else "review", r["source"]]
                    )
                starts.sort(key=lambda m: m.start())
                for m, end in zip(starts, [s.start() for s in starts[1:]] + [len(text)]):
                    body = text[m.start() : end]
                    yield record(
                        prefix + m[1], clean(body)[:100], r["source"], body, "section_candidate"
                    )


if __name__ == "__main__":
    for book in ["Zoning", "Gresham"]:
        name = book + "Sections"
        BOOKS[name] = lambda: section_candidates(book)
        generate(name)
