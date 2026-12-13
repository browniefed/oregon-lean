"""Local JSON interface to Oregon Lean. No downloads unless explicitly requested."""

import csv
import datetime
import json
import sqlite3
import subprocess
import sys
from functools import lru_cache
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
DB = ROOT / ".sources/law.sqlite"
MISSING = "Run python tools/index_law.py from the repository root to build or refresh the index."


@lru_cache(maxsize=2)
def checked(version):
    with sqlite3.connect(DB.as_uri() + "?mode=ro", uri=True) as db:
        if db.execute("PRAGMA user_version").fetchone()[0] != 1:
            raise ValueError(MISSING)
        count = 0
        for path, size, stamp in db.execute("SELECT * FROM inputs"):
            p = ROOT / path
            if path.endswith("/manifest.json"):
                count += 1
            if not p.exists() or p.stat().st_size != size or p.stat().st_mtime_ns != stamp:
                raise ValueError(MISSING)
        if count != len(list((ROOT / "Portland/Corpus").glob("*/manifest.json"))):
            raise ValueError(MISSING)
    db.close()


def ordinal(date):
    return datetime.date.fromisoformat(date).toordinal() if isinstance(date, str) else date


def decide(q):
    if q["action"] == "resolve":
        q = dict(
            q,
            day=ordinal(q["day"]),
            rules=[
                dict(r, firstDay=ordinal(r["firstDay"]), endExclusive=ordinal(r["endExclusive"]))
                for r in q["rules"]
            ],
        )
    res = subprocess.run(
        ["lake", "env", "lean", "--run", "tools/Decide.lean"],
        input=json.dumps(q) + "\n",
        text=True,
        capture_output=True,
        cwd=ROOT,
        timeout=90,
    )
    if res.returncode:
        raise ValueError((res.stderr or res.stdout).strip())
    return json.loads(res.stdout)


def read(entry):
    with (ROOT / entry["file"]).open("rb") as f:
        f.seek(entry["pos"])
        row = json.loads(f.readline())
    if any(entry[k] != row[k] for k in ("source", "citation", "kind", "heading")):
        raise ValueError(MISSING)
    return row["text"]


def run(db, q):
    action = q["action"]
    limit = q.get("limit", 20)
    offset = q.get("offset", 0)
    if type(limit) != int or not 1 <= limit <= 200 or type(offset) != int or offset < 0:
        raise ValueError("Expected limit 1–200 and nonnegative offset")
    joins = ""
    extra = ""
    where = []
    args = []
    order = "e.id"
    for field in ("place", "book", "kind"):
        if field in q:
            where.append("e." + field + "=?")
            args.append(q[field])
    if action in ("search", "definitions"):
        phrase = q["term"].strip()
        if not phrase or len(phrase) > 500:
            raise ValueError("Supply 1–500 characters")
        joins = "JOIN words ON words.rowid=e.id"
        where.append("words MATCH ?")
        query = '"' + phrase.replace('"', '""') + '"'
        if action == "definitions":
            query += " AND (heading:definition* OR means OR defined OR includes)"
        args.append(query)
        order = "words.rank,e.id"
    elif action in ("lookup", "references"):
        where.append("e.citation=?")
        args.append(q["citation"])
        if action == "references":
            joins = "JOIN refs r ON r.origin=e.id"
            extra = """, r.target,r.start,r.caution,r.scope AS targetScope,
             (SELECT count(*) FROM entries t WHERE t.citation=r.target AND t.scope=r.scope
               AND t.kind NOT IN ('link','missing_body','heading')) AS textMatches"""
            order = "e.id,r.start"
    elif action == "citedBy":
        joins = "JOIN refs r ON r.origin=e.id"
        where.append("r.target=?")
        args.append(q["citation"])
        extra = ",r.target,r.start,r.caution,r.scope AS targetScope"
        if "targetScope" in q:
            where.append("r.scope=?")
            args.append(q["targetScope"])
        order = "e.id,r.start"
    else:
        raise ValueError("Unknown action")
    sql = f"SELECT e.*{extra} FROM entries e {joins} WHERE {' AND '.join(where)} ORDER BY {order} LIMIT ? OFFSET ?"
    rows = [dict(r) for r in db.execute(sql, (*args, limit + 1, offset))]
    results = []
    for row in rows[:limit]:
        if q.get("text", action == "lookup"):
            row["text"] = read(row)
        elif action != "lookup":
            body = read(row)
            start = row.get("start", body.lower().find(q.get("term", "").lower()))
            row["excerpt"] = body[max(0, start - 130) : start + 240]
        del row["pos"], row["id"]
        results.append(row)
    return {"items": results, "nextOffset": offset + limit if len(rows) > limit else None}


def query(q):
    action = q["action"]
    if action in ("parcel", "point"):
        if q.get("live") is not True:
            raise ValueError("Requires live:true for public GIS queries")
        if __package__:
            from .parcel import lookup, point
        else:
            from parcel import lookup, point
        if action == "point":
            return point(q["longitude"], q["latitude"])
        return lookup(q.get("address"), q.get("parcel"), q.get("city"))
    if action in (
        "portland",
        "density",
        "adu",
        "rent",
        "rentCap",
        "resolve",
        "bounds",
        "fairHousing",
    ):
        return decide(q)
    if action == "history":
        with (ROOT / "audit/amendments.csv").open() as f:
            return {
                "items": [
                    row
                    for row in csv.DictReader(f)
                    if row["target"] == q["citation"] or row["source"] == q["citation"]
                ]
            }
    if not DB.exists():
        raise ValueError(MISSING)
    checked(DB.stat().st_mtime_ns)
    db = sqlite3.connect(DB.as_uri() + "?mode=ro", uri=True)
    try:
        db.row_factory = sqlite3.Row
        return run(db, q)
    finally:
        db.close()


if __name__ == "__main__":
    failed = False
    for line in sys.argv[1:] or sys.stdin:
        try:
            print(json.dumps(query(json.loads(line)), ensure_ascii=False), flush=True)
        except (
            ValueError,
            TypeError,
            KeyError,
            AttributeError,
            OSError,
            sqlite3.Error,
            subprocess.SubprocessError,
        ) as exc:
            print(json.dumps({"error": str(exc)}), flush=True)
            failed = True
    sys.exit(int(failed))
