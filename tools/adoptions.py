"""Collect dated UO amendment records for uncovered counties and municipal gaps."""

import csv
from collections import defaultdict
from concurrent.futures import ThreadPoolExecutor

from planning import location
from scholarsbank import collect, restricted, selected

COUNTIES = {"Deschutes County", "Douglas County", "Harney County", "Polk County"}


def priority():
    with open("audit/cities.csv") as f:
        cities = {
            r["city"]
            for r in csv.DictReader(f)
            if int(r["missing_body"]) or not int(r["code_text"])
        }
    notices = defaultdict(list)
    for item in selected():
        if "notice of adopted" in item["name"].lower() and not restricted(item):
            notices[location(item)].append(item)
    for place in sorted(COUNTIES | cities):
        rows = sorted(notices[place], key=lambda r: r["name"], reverse=True)
        yield from (rows if place in COUNTIES else rows[:1])


if __name__ == "__main__":
    jobs = list(priority())
    print(len(jobs), "amendment notices", flush=True)
    with ThreadPoolExecutor(3) as pool:
        for n, _ in enumerate(pool.map(collect, jobs)):
            if n % 25 == 0:
                print(n, flush=True)
