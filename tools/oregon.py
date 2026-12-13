"""Collect state publications independently, preserving the source inventories."""

import json
import sys
import threading
import time
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path
from urllib.parse import quote

import requests
from fetch import CACHE, LEG

BASE = CACHE / "state"
JUD = "https://www.courts.oregon.gov"
GOV = "https://www.oregon.gov"
LIBS = {
    "eolist": (GOV, "/gov/eo"),
    "courtlist": (JUD, "/rules/Documents"),
    "utlist": (JUD, "/rules/UTCR"),
    "appeals": (JUD, "/rules/ORAP"),
    "other": (JUD, "/rules/Other Rules"),
}
ADMISSION = LEG + "/Pages/OreConstAdmission.aspx"
thread = threading.local()


def acquire(job):
    name, url = job
    path = BASE / name
    if path.is_file() and path.stat().st_size:
        return True
    path.parent.mkdir(exist_ok=True, parents=True)
    if not hasattr(thread, "http"):
        thread.http = requests.Session()
    for attempt in range(3):
        time.sleep(0.2 if attempt == 0 else 4**attempt)
        try:
            res = thread.http.get(
                url,
                headers={"Accept": "application/json;odata=verbose" if "_api/" in url else "*/*"},
                timeout=(12, 90),
            )
            res.raise_for_status()
            if name.endswith(".pdf") and b"%PDF-" not in res.content[:512]:
                raise ValueError("not PDF")
            if "_api/" in url:
                res.json()["d"]["results"]
            temp = path.with_name(path.name + ".part")
            temp.write_bytes(res.content)
            temp.replace(path)
            return True
        except (ValueError, KeyError, requests.RequestException) as exc:
            if attempt == 2 or getattr(getattr(exc, "response", None), "status_code", None) in (
                404,
                403,
                401,
            ):
                print("Failed", name, str(exc)[:180], flush=True)
                return False


def listurl(key):
    host, path = LIBS[key]
    root = path.rsplit("/", 1)[0]
    return f"{host}{root}/_api/web/GetList('{quote(path)}')/items?$select=FileRef,Title&$top=5000"


def docs(key):
    index = json.loads((BASE / key).read_text())["d"]
    if "__next" in index:
        raise ValueError("Incomplete library: " + key)
    for i, r in enumerate(index["results"]):
        if r["FileRef"].lower().endswith(".pdf"):
            yield f"{key}/{i:04}.pdf", LIBS[key][0] + quote(r["FileRef"]), r["Title"] or Path(
                r["FileRef"]
            ).stem


def batch(jobs, workers=4):
    jobs = list(jobs)
    with ThreadPoolExecutor(workers) as pool:
        for i, _ in enumerate(pool.map(acquire, jobs)):
            if i % 200 == 0:
                print(i, len(jobs), flush=True)


def libraries(keys):
    batch([(key, listurl(key)) for key in keys] + [("admission", ADMISSION)])
    batch([("pdf/" + n, url) for key in keys for n, url, _ in docs(key)])


if __name__ == "__main__":
    libraries(sys.argv[1:] or list(LIBS))
