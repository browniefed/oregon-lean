"""Offline index of Oregon BCD interpretations, alternate methods, appeals and bulletins.

Review only. Entries locate agency documents for independent review of authority
and applicability. The index omits document bodies and list author fields.
Run with --write to regenerate the audit CSV from a cached .sources/next/bcd.json.
"""

import csv
import hashlib
import io
import json
import sys
from collections import Counter
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
INDEX = ROOT / "audit/building-supplements.csv"
MANIFEST = ROOT / "Portland/Corpus/BuildingAppeals/manifest.json"
CACHE = ROOT / ".sources/next/bcd.json"
LIST = "https://www.oregon.gov/bcd/codes-stand/_api/web/GetList('/bcd/codes-stand/Lists/listAlternateMethodsInterpsAppeals')/items?$top=5000"

FIELDS = ["id", "type", "number", "programs", "topic", "url", "sha256", "rescinded"]
# Agency program labels, verbatim from the list, keyed to building_inventory names.
PROGRAMS = {
    "Structural / OSSC": "structural",
    "Residential / ORSC": "residential",
    "Electrical / OESC": "electrical",
    "Plumbing / OPSC": "plumbing",
    "Mechanical / OMSC": "mechanical",
    "Energy efficiency": "energy",
    "Elevator": "elevator",
    "Boilers and Pressure Vessels / OBPVSC": "boiler",
    "Manufactured dwelling": "manufactured",
}
# Inventory disciplines for which the agency list has no program of its own.
UNLISTED = ("accessibility", "fire")
DISCIPLINES = tuple(PROGRAMS.values()) + UNLISTED
TYPES = (
    "Alternate method",
    "Appeal decision",
    "Code interpretation",
    "Technical bulletin",
)
SEPARATOR = "; "
NOTICE = (
    "Review only. The index does not establish current authority "
    "or applicability. Confirm each document and its status with the agency."
)


def digest(path):
    return hashlib.sha256(Path(path).read_bytes()).hexdigest()


def manifest():
    return json.loads(MANIFEST.read_text(encoding="utf-8"))["sources"]


def build(cache=CACHE):
    """CSV text from the cached agency list. Refuses a list the corpus was not built from."""
    hashes = manifest()
    if digest(cache) != hashes.get(LIST):
        raise ValueError("Cached agency list does not match the corpus manifest")
    items = json.loads(Path(cache).read_text(encoding="utf-8"))["d"]["results"]
    out = io.StringIO()
    writer = csv.DictWriter(out, fieldnames=FIELDS, lineterminator="\n")
    writer.writeheader()
    for r in sorted(items, key=lambda r: r["ID"]):
        link = r["Title_x0020_of_x0020_document"] or {}
        url = (link.get("Url") or "").strip().replace("http://", "https://")
        programs = r["Code_x0020_program"]["results"]
        unknown = [p for p in programs if p not in PROGRAMS or SEPARATOR in p]
        if unknown or not programs or r["Type_x0020_of_x0020_document"] not in TYPES:
            raise ValueError(
                f"Unrecognized program or document type in record {r['ID']}"
            )
        number = str(r["Title"]).strip()
        topic = " ".join((link.get("Description") or "").split())
        writer.writerow(
            {
                "id": r["ID"],
                "type": r["Type_x0020_of_x0020_document"],
                "number": number,
                "programs": SEPARATOR.join(programs),
                "topic": topic,
                "url": url,
                "sha256": hashes.get(url, "") if url else "",
                "rescinded": (
                    "yes"
                    if number.startswith("R ") or topic.lower().startswith("rescinded")
                    else ""
                ),
            }
        )
    return out.getvalue()


# Page one, latest printed date. Match an archived revision, never the year
# embedded in a citation or the issue date of a superseded version.
ELECTRICAL_DATES = {
    (38, "273d97e1b54a26e3c6ad94fe883fe2b40cc76c1ab787c66edbfa7e43e811541e"): "2023-10-01",
    (42, "3c7d16481ca449f7fe35c6675b52f9653efd2eb012cfe9dbc1801fd915310fd8"): "2023-10-01",
    (56, "37dcbeaa6af1a0ad798c46ebb766c5f79130330fba4134de59dac5a659010fdb"): "2023-10-01",
    (57, "723b6f9ccefa4adc32a81ee6f0d00973637a389664dfc09fca186bbaa7146981"): "2023-10-01",
    (69, "8ae1f2d47485960749836a109fc7b841bbbadfda104964d801adc4030303bc2a"): "2023-10-01",
    (83, "83ae2478f02c80fcd464277ee7e65feb1e6a2ae9541efd7eb29e77caf4a4e89a"): "2023-10-01",
    (88, "ef344ad6b19debab2756607577f3199d58b8a63c7a7a9a2a91b1ef115fd2edf0"): "2023-10-01",
    (109, "c583a0bc79e271ebcb73acc6ebe8d5729e1cb178ffc837903611c6bb409a80a2"): "2024-08-01",
}
WITHDRAWAL = {
    "authority": "OAR 918-305-0005",
    "source": "https://secure.sos.state.or.us/oard/viewSingleRule.action?ruleVrsnRsn=340105",
    "textSha256": "4d58751c541dac39bac9c8ee67859cb4d8aca96c1c73fa571f84b4de812de4ef",
    "effective": "2026-10-01",
}


def electrical_status(record):
    """This affects only the electrical interpretation of a specific document."""
    date = ELECTRICAL_DATES.get((record["id"], record.get("sha256")))
    if date and date < WITHDRAWAL["effective"]:
        return {
            **WITHDRAWAL,
            "status": "withdrawn",
            "documentDate": date,
            "page": 1,
            "notice": "Historical electrical interpretation. Check for a later revision and review other programs separately.",
        }
    return {
        **WITHDRAWAL,
        "status": "reviewOnly",
        "notice": "Verify the date and authority of this electrical interpretation.",
    }


def entries():
    """Committed index rows joined to the committed manifest. Needs no .sources."""
    hashes = manifest()
    with INDEX.open(newline="", encoding="utf-8") as f:
        rows = list(csv.DictReader(f))
    shared = Counter(f"BCD {r['type']} {r['number']}" for r in rows)
    result = []
    for r in rows:
        programs = r["programs"].split(SEPARATOR)
        citation = f"BCD {r['type']} {r['number']}"
        # A hash is reported only when the manifest independently records the same one.
        verified = bool(r["sha256"]) and hashes.get(r["url"]) == r["sha256"]
        entry = {
            "id": int(r["id"]),
            "citation": citation,
            "type": r["type"],
            "number": r["number"],
            "programs": programs,
            "disciplines": [PROGRAMS[p] for p in programs],
            "crossProgram": len(programs) > 1,
            "topic": r["topic"],
            "url": r["url"],
            "document": "hashed" if verified else "missing",
            "rescinded": r["rescinded"] == "yes",
            "duplicateCitation": shared[citation] > 1,
            "status": "reviewOnly",
        }
        if verified:
            entry["sha256"] = r["sha256"]
        if entry["type"] == "Code interpretation" and "electrical" in entry["disciplines"]:
            entry["electricalStatus"] = electrical_status(entry)
        result.append(entry)
    return result


def attach_checks(records, discipline):
    """Join the specific archived document, never just a repeated citation."""
    by_source = {}
    with (ROOT / "audit/building-checks.csv").open(newline="", encoding="utf-8") as f:
        for r in csv.DictReader(f):
            if r["status"] != "experimental" or (
                discipline and r["discipline"] != discipline
            ):
                continue
            key = (r["source"].partition("#")[0], r["sha256"])
            by_source.setdefault(key, []).append(
                {
                    k: r[k]
                    for k in ("rule", "discipline", "edition", "provision", "source")
                }
            )
    for record in records:
        record["experimentalChecks"] = []
        if record["rescinded"] or record["document"] != "hashed":
            continue
        # The requested discipline already filtered the register above. A
        # statewide ruling can also support checks outside its agency program
        # (e.g. accessibility checks under the structural ruling SAM 17-01).
        checks = by_source.get((record["url"], record["sha256"]), [])
        if "electricalStatus" in record:
            # Recheck any newer interpretation before linking electrical rules.
            checks = [c for c in checks if c["discipline"] != "electrical"]
        record["experimentalChecks"] = checks


def matches(entry, terms):
    text = " ".join(
        [entry["citation"], entry["topic"]] + entry["programs"] + entry["disciplines"]
    ).lower()
    return all(t in text for t in terms)


def supplements(request):
    discipline = request.get("discipline")
    search = request.get("search")
    if discipline is not None and discipline not in DISCIPLINES:
        raise ValueError("Unknown building discipline")
    if search is not None and not isinstance(search, str):
        raise ValueError("Search must be text")
    everything = entries()
    records = everything
    if discipline is not None:
        records = [e for e in records if discipline in e["disciplines"]]
    terms = (search or "").lower().split()
    if terms:
        records = [e for e in records if matches(e, terms)]
    attach_checks(records, discipline)
    programs = Counter(p for e in records for p in e["programs"])
    result = {
        "status": "reviewOnly",
        "notice": NOTICE,
        "source": {
            "url": LIST,
            "sha256": manifest().get(LIST),
            "records": len(everything),
        },
        "disciplines": list(DISCIPLINES),
        "discipline": discipline,
        "search": search,
        "count": len(records),
        "rescinded": sum(e["rescinded"] for e in records),
        "missingDocuments": sum(e["document"] == "missing" for e in records),
        "duplicateCitations": sum(e["duplicateCitation"] for e in records),
        "types": dict(sorted(Counter(e["type"] for e in records).items())),
        "programs": [
            {"program": p, "discipline": d, "records": programs[p]}
            for p, d in PROGRAMS.items()
            if programs[p]
        ],
        "records": records,
    }
    if discipline in UNLISTED:
        result["gap"] = (
            f"The agency list has no {discipline} program. Entries may sit under another "
            "program, so search by topic across all programs."
        )
    return result


if __name__ == "__main__":
    if "--write" in sys.argv:
        INDEX.write_text(build(), encoding="utf-8")
    else:
        request = {"discipline": sys.argv[1]} if len(sys.argv) > 1 else {}
        if len(sys.argv) > 2:
            request["search"] = " ".join(sys.argv[2:])
        json.dump(supplements(request), sys.stdout, indent=1, ensure_ascii=False)
