"""Find plausible transcription mistakes without silently changing a printed citation."""

import csv
import re
from collections import defaultdict

from check_local import table

CITE = re.compile(r"(\d+) (Or(?: App)?) (\d+)")
YEAR = re.compile(r"\(((?:18|19|20)\d\d)\)")
COMMON = set(
    "county state city oregon board department commission court appeal appeals case matter united school district corporation plaintiff defendant judgment petition".split()
)


def tokens(s):
    return set(re.findall("[a-z]{4,}", s.lower())) - COMMON


def one_digit(a, b):
    if len(a) == len(b):
        return sum(x != y for x, y in zip(a, b)) == 1
    if len(a) > len(b):
        a, b = b, a
    return len(a) + 1 == len(b) and any(b[:i] + b[i + 1 :] == a for i in range(len(b)))


def leads():
    opinions = defaultdict(list)
    for o in table("opinions"):
        match = CITE.fullmatch(o["citation"])
        if match and int(o["characters"]):
            opinions[match[2], match[3], o["decided"][:4]].append((match[1], o))
    for r in table("unmatched"):
        if r["category"] != "reporter_no_match":
            continue
        m = CITE.fullmatch(r["target"])
        before, _, after = r["context"].partition(r["as_printed"])
        year = YEAR.search(after[:70])
        if not m or not year or ";" in after[: year.start()]:
            continue
        for volume, o in opinions[m[2], m[3], year[1]]:
            shared = tokens(before) & tokens(o["title"])
            if shared and one_digit(m[1], volume):
                yield [
                    r[k] for k in "book source target file line record_offset source_url".split()
                ] + [
                    o["citation"],
                    o["title"],
                    o["source"],
                    " ".join(sorted(shared)),
                    "compare_original",
                ]


if __name__ == "__main__":
    with open("audit/reporter-leads.csv", "w") as f:
        w = csv.writer(f, lineterminator="\n")
        w.writerow(
            "book source target file line record_offset source_url candidate title opinion_url shared_words status".split()
        )
        w.writerows(leads())
