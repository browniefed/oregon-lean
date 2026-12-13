"""Join legislative changes to printed date evidence and trace statute number changes."""

import json
import re
from collections import Counter, defaultdict

from local_evidence import ROOT, rows, write


def number_paths(key, edges, bodies):
    """Stop at reuse, branching, cycles or a terminal number. Never select a successor."""
    path = [key]
    while edges.get(path[-1]):
        node = path[-1]
        if bodies[node]:
            return "possible_reuse", path
        if len(edges[node]) != 1:
            return "multiple_successors", path
        target = next(iter(edges[node]))
        if target in path:
            return "cycle", path + [target]
        path.append(target)
    n = bodies[path[-1]]
    return ("text_candidate" if n == 1 else "multiple_versions" if n else "no_text"), path


def changes():
    dates = defaultdict(set)
    gaps = {r["chapter"]: r["issue"] for r in rows("commencement-gaps")}
    clauses = Counter()
    for r in rows("commencements"):
        if r["event"] == "effective_date":
            dates[r["chapter"]].add(r["date"])
        elif r["event"] in (
            "section_effective_date",
            "operational_clause",
            "repeal_clause",
            "takes_effect",
        ):
            clauses[r["chapter"]] += 1
    edges = defaultdict(set)
    bodies = Counter()
    for p in sorted((ROOT / "Statutes").glob("*.jsonl")):
        with p.open() as source:
            for line in source:
                r = json.loads(line)
                if r["kind"] == "text":
                    bodies[r["citation"]] += 1
    history = []
    for n, r in enumerate(rows("amendments"), 1):
        source, target, event = r["source"], r["target"], r["event"]
        if event == "timing_clause":
            continue
        if source.startswith("Or Laws "):
            if not re.fullmatch(r"ORS \d+[A-Z]?\.\d{3,4}", target):
                raise ValueError((source, target))
            flag = gaps.get(source, "")
            if not flag and len(dates[source]) != 1:
                raise ValueError("Missing date evidence for " + source)
            history.append(
                dict(
                    citation=target,
                    chapter=source,
                    event=event,
                    chapterDate="" if flag else next(iter(dates[source])),
                    dateReview=flag,
                    otherDateClauses=clauses[source],
                    amendmentRow=n,
                    offset=r["offset"],
                    url=r["url"],
                )
            )
        elif source.startswith("ORS ") and target.startswith("ORS "):
            if event == "formerly":
                edges[target].add(source)
            elif event == "renumbered":
                edges[source].add(target)
    history.sort(
        key=lambda r: (r["citation"], r["chapterDate"] or "9999", r["chapter"], int(r["offset"]))
    )
    write("ors-timeline", history)
    results = []
    for key in sorted(edges):
        status, path = number_paths(key, edges, bodies)
        results.append(
            dict(
                citation=key,
                status=status,
                path=" | ".join(path),
                nextNumbers=" | ".join(sorted(edges.get(path[-1], ()))),
                terminalTextCount=bodies[path[-1]],
            )
        )
    write("ors-numbering", results)
    print(len(history), "change observations", Counter(r["status"] for r in results))
    return {r["citation"]: r for r in results}


def review(numbering):
    # Reference the original occurrence by its one-based data row. Historical
    # markers do not appear in every unmatched category, so also include findings.
    editions = {r["citation"]: r["edition_with_identifier"] for r in rows("rule-editions")}
    leads = defaultdict(set)
    for r in rows("findings"):
        leads[r["book"], r["source"], r["target"]].add(r["review"])
    refs = []
    for i, r in enumerate(rows("unmatched"), 1):
        target = r["target"]
        status = numbering.get(target)
        categories = leads.get((r["book"], r["source"], target), ())
        if not (status or categories or target in editions):
            continue
        refs.append(
            dict(
                unmatchedRow=i,
                book=r["book"],
                source=r["source"],
                target=target,
                category=r["category"],
                findings=" | ".join(sorted(categories)),
                numbering=status["status"] if status else "",
                path=status["path"] if status else "",
                oarEdition=editions.get(target, ""),
                sourceUrl=r["source_url"],
            )
        )
    write("citation-leads", refs)
    print(len(refs), "unmatched occurrences with evidence")


if __name__ == "__main__":
    review(changes())
