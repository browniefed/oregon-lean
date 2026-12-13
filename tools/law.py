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
    if q["action"] == "facilityAmendment":
        date = datetime.date.fromisoformat(q["day"])
        q = dict(q, dateCode=date.year * 10000 + date.month * 100 + date.day)
    if q["action"] in ("asOf", "dependent"):

        def version(v):
            r = v["rule"]
            return dict(
                v,
                rule=dict(
                    r, firstDay=ordinal(r["firstDay"]), endExclusive=ordinal(r["endExclusive"])
                ),
            )

        if q["action"] == "dependent":
            q = dict(q, day=ordinal(q["day"]), version=version(q["version"]))
        else:
            q = dict(q, day=ordinal(q["day"]), versions=[version(v) for v in q["versions"]])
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


def table(name):
    with (ROOT / "audit" / (name + ".csv")).open() as f:
        yield from csv.DictReader(f)


def locus_notice():
    info = json.loads((ROOT / "supplements/locus/collection.json").read_text())
    return {
        k: info[k]
        for k in ("name", "source", "license", "licenseUrl", "attribution", "modifications")
    }


def locus(q):
    root = ROOT / "supplements/locus"
    info = json.loads((root / "collection.json").read_text())
    book = info["books"].get(q["place"])
    if not book:
        raise ValueError("Unknown LOCUS jurisdiction")
    citation = q["citation"]
    if not isinstance(citation, str) or not citation.strip():
        raise ValueError("Expected a LOCUS citation")
    folder = root / "LocusOR" / book
    manifest = json.loads((folder / "manifest.json").read_text())
    items = []
    for part in manifest["chunks"]:
        if part["first"] <= citation <= part["last"]:
            with (folder / part["file"]).open() as f:
                for line in f:
                    row = json.loads(line)
                    if row["citation"] == citation:
                        items.append(dict(row, place=q["place"], book=book))
    return dict(
        items=items,
        collection=locus_notice(),
        warning="Secondary LOCUS edition. Check the original publication and effective date.",
    )


def historical(q):
    matches = []
    for row in table("historical-sections"):
        if row["place"] != q["place"] or row["number"] != q["number"]:
            continue
        if "document" in q and row["document"] != q["document"]:
            continue
        with (ROOT / row["file"]).open() as f:
            body = json.loads(next(l for n, l in enumerate(f, 1) if n == int(row["line"])))
        if body["source"] != row["url"] or body["citation"] != row["document"]:
            raise ValueError("Stale historical index")
        matches.append(
            dict(
                row,
                kind="historical_candidate",
                text=body["text"][int(row["start"]) : int(row["stop"])],
            )
        )
    return dict(
        items=matches,
        warning="Archived document dates are not effective dates. Verify extracted boundaries.",
    )


def municipal_review(q):
    place, key = q["place"], q["citation"]
    if not isinstance(key, str) or not key.strip():
        raise ValueError("Expected a local citation")
    if place not in {
        kind + "/" + r["slug"]
        for kind, name in (("city", "cities"), ("county", "counties"))
        for r in table(name)
    }:
        raise ValueError("Unknown municipal jurisdiction")
    # Match both JSON fields as encoded by the generator before parsing a row.
    prefix = (
        json.dumps(dict(place=place, citation=key), ensure_ascii=False, separators=(",", ":"))[:-1]
        + ","
    )
    with (ROOT / "supplements/locus/review/evidence.jsonl").open() as f:
        record = next((json.loads(line) for line in f if line.startswith(prefix)), None)
    if record is None:
        return dict(
            status="not_indexed", warning="This review only indexes recorded missing bodies."
        )
    secondary = []
    archive = []
    if record["candidates"]:
        secondary = [r for r in locus(q)["items"] if r["source"] in record["candidates"]]
    if record["archive"]:
        wanted = {(r["document"], r["start"], r["stop"]) for r in record["archive"]}
        archive = [
            r
            for r in historical(dict(place=place, number=key))["items"]
            if (r["document"], int(r["start"]), int(r["stop"])) in wanted
        ]
    if len(secondary) != len(record["candidates"]) or len(archive) != len(record["archive"]):
        raise ValueError("Stale municipal review evidence")
    return dict(
        status=record["status"],
        evidence=record,
        secondary=secondary,
        historical=archive,
        collection=locus_notice(),
        warning="Candidate texts only. Check the source edition, amendments and effective date.",
    )


def commencement(q):
    day = datetime.date.fromisoformat(q["day"])
    rows = [r for r in table("commencements") if r["chapter"] == q["chapter"]]
    dates = {datetime.date.fromisoformat(r["date"]) for r in rows if r["event"] == "effective_date"}
    status = "unknown"
    review = [r for r in table("commencement-gaps") if r["chapter"] == q["chapter"]]
    if len(dates) == 1 and not review:
        status = "effective_date_reached" if day >= next(iter(dates)) else "before_effective_date"
    return dict(
        status=status,
        day=str(day),
        chapter=q["chapter"],
        evidence=rows,
        review=review,
        warning="Printed chapter date only. Check operative clauses, exceptions, later amendments and referenda.",
    )


def site(q):
    # The explicit zone confirmation is a separate fact from a map intersection.
    live = query(dict(q["location"], action="parcel", live=q.get("live")))
    out = dict(map=live, status="requiresLegalReview", checks=[])
    if live["status"] != "review":
        return out
    siting = live.get("siting", {})
    if siting.get("status") != "contained":
        out["reason"] = (
            "Verify Portland jurisdiction and whole-lot zoning before applying standards."
        )
        return out
    zone = q["proposal"]["zone"]
    if q.get("confirmedPortlandZone") != zone or siting["zone"] != zone:
        out["reason"] = (
            "Confirm jurisdiction and resolve zone discrepancies before applying base standards."
        )
        return out
    out["checks"] = [
        query(
            dict(
                action="primaryUse", zone=zone, category=q["category"], groupArea=q.get("groupArea")
            )
        ),
        query(dict(action="portland", proposal=q["proposal"])),
    ]
    if q["category"] == "household":
        out["infill"] = query(
            dict(
                action="infill",
                proposal=q["proposal"],
                facts=q.get("facts", {}),
                mappedConstraint="z" in siting["overlays"],
            )
        )
    out["reason"] = (
        "Verify the legal lot, measurements, effective maps, plan district, overlays and exceptions. "
        "A tax lot may differ from the legal lot."
    )
    return out


def located_term(q):
    term = " ".join(q["term"].casefold().split())
    if not term:
        raise ValueError("Expected a quoted term")

    def hit(r):
        return " ".join(r["term"].casefold().split()) == term and all(
            r[k] == q[k] for k in ("book", "citation") if k in q
        )

    return dict(
        items=[r for r in table("defined-terms") if hit(r)],
        crossReferences=[r for r in table("definition-links") if hit(r)],
        warning="Quoted text candidates. Check scope and surrounding definitions.",
    )


THEOREMS = {
    "lebanonStanding": "Metro.Lebanon.no_assumed_scope",
    "dependent": "Oregon.Authority.unchecked_link",
    "rentControl": "Oregon.Authority.restoration_ends_disaster_exception",
    "windows": "Oregon.Authority.no_common_value",
    "bounds": "Oregon.Review.contradiction",
    "portland": "Portland.Development.coverage_monotone",
    "infill": "Portland.Infill.mapped_constraint",
    "rentCap": "Oregon.Rent.cap_monotone",
    "rent": "Oregon.Review.annual_bar",
    "fairHousing": "Oregon.Review.housing_scope",
    "resolve": "Oregon.Review.no_permission_from_uncertainty",
}


def query(q):
    if not isinstance(q, dict):
        raise ValueError("Expected a JSON object")
    if q["action"] == "municipalReview":
        return municipal_review(q)
    if q["action"] == "locus":
        return locus(q)
    if q["action"] == "term":
        return located_term(q)
    if q["action"] == "historicalSection":
        return historical(q)
    if q["action"] == "commencement":
        return commencement(q)
    if q["action"] == "site":
        return site(q)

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
        return lookup(
            q.get("address"), q.get("parcel"), q.get("city"), q.get("longitude"), q.get("latitude")
        )
    if action == "infill":
        q = {"mappedConstraint": False, "facts": {}, **q}
        q["facts"] = {"dwellings": [], **q["facts"]}
    if action in (
        "infill",
        "lebanonStanding",
        "portland",
        "density",
        "adu",
        "rent",
        "rentCap",
        "resolve",
        "bounds",
        "dependent",
        "rentControl",
        "asOf",
        "windows",
        "division",
        "primaryUse",
        "charging",
        "facilityAmendment",
        "fairHousing",
    ):
        data = decide(q)
        data["assumptions"] = {k: v for k, v in q.items() if k != "action"}
        if action in THEOREMS:
            data["relatedTheorem"] = THEOREMS[action]
        return data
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
