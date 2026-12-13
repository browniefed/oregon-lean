"""Use the published links, keeping special sessions and chapter numbers distinct."""

import re
from urllib.parse import urlsplit

from index_sessions import entries, groups

from oregon import batch


def inventory():
    for y, name, count, _, _, _ in groups():
        yield y, name, count


def chapters():
    seen = set()
    for year, name, key, label, url in entries():
        m = re.fullmatch(r"Chapter\s*0*(\d+)", label, re.I)
        if not m:
            raise ValueError((key, label))
        n = int(m[1])
        path = "session/" + urlsplit(url).path.split("/")[-1].lower()
        if (key, n) in seen or path in seen:
            raise ValueError((key, n, path))
        seen.update([(key, n), path])
        yield year, name, key, n, path, url


if __name__ == "__main__":
    jobs = [(path, url) for year, name, key, n, path, url in chapters() if year != 2026]
    batch(jobs)
