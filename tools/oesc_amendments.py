"""Reviewed applicability notes for the October 2026 Oregon electrical redline.

Includes interim amendment references, exclusions and timing notes.
No status for a parent section is inherited by its children. Dates describe
the specific amendment, never the permission status of an installation.
"""

import csv
import hashlib
import io

URL = "https://www.oregon.gov/bcd/codes-stand/Documents/26oesc-table1-E.pdf"
SHA256 = "9fb530b4a48775dba4eb5512e5dafd7492e4cc1ea52f97c5791bd9dcbd025774"
OCT27 = "2027-10-01"
OCT28 = "2028-10-01"

# Only whole entries without a delayed start or sunset appear here.
OMISSIONS = {
    6: ("210.52(I)", "210.65", "215.18(D)"),
    7: ("225.41", "230.67(D)", "230.70(B)(2)", "230.70(E)"),
    10: ("300.13(E)",),
    14: ("406.12(D)(4)", "445.2"),
    16: ("518.8", "550.51(E)"),
    17: ("590.9(B)",),
    18: ("625.54", "630.8", "670.7", "680.4"),
    20: ("702.7(A)(1)", "706.7"),
}


def annotations(url, digest, headings):
    """Key the notes by both provision and PDF page in the reviewed edition."""
    if url != URL or digest != SHA256:
        raise ValueError("Recheck the 2026 OESC Table 1-E redline and effective dates")
    notes = {
        (identifier, page): {"notAdopted": [identifier]}
        for page, ids in OMISSIONS.items()
        for identifier in ids
    }
    notes.update(
        {
            ("110.24(B)", 3): {"notAdopted": ["110.24(B) exception"]},
            ("210.8(A)", 4): {"notAdopted": ["210.8(A)(8)"]},
            ("210.12(B)", 5): {"notAdopted": ["210.12(B)(14)"]},
            ("210.12(C)", 5): {"notAdopted": ["210.12(C)(5)", "210.12(C)(6)"]},
            ("230.70(A)", 7): {"notAdopted": ["230.70(A)(1)"]},
            ("230.46", 7): {"delayed": ["230.46"], "startsOn": OCT27},
            ("230.62(C)", 7): {"expires": "230.62(C) exception", "endsBefore": OCT28},
            ("230.71(B)", 8): {"notAdopted": ["230.71(B)"], "endsBefore": OCT28},
        }
    )
    # The parent row combines a non-adoption with a later start for four
    # specific parts. The replacement provision has its own row.
    for section, page in (("215.18", 6), ("230.67", 7)):
        notes[section, page] = {
            "delayed": [f"{section}({letter})" for letter in "ABCE"],
            "startsOn": OCT27,
            "notAdopted": [section + "(D)"],
        }
    for section, page, stop in (
        ("230.71", 7, OCT28),
        ("230.71(A)", 8, OCT28),
        ("230.71(C)", 8, OCT28),
        ("406.9(A)(1)(c)", 13, OCT27),
        ("406.9(B)(1)(d)", 13, OCT27),
        ("408.36", 14, OCT28),
        ("551.71(A)", 16, OCT27),
    ):
        notes[section, page] = {
            "expires": section + " Oregon amendment",
            "endsBefore": stop,
        }
    if not notes.keys() <= set(headings):
        raise ValueError(
            "Reconcile the electrical amendment notes with their PDF pages"
        )
    return notes


TIA_DIGEST = "c9327ebb1b0c12b7c2ca7dc9fc5e4fe0d5615db1c016bd92a29f85913ed4709a"


def interim_amendments(raw):
    """Keep the Oregon references and the publisher's references independent."""
    if hashlib.sha256(raw).hexdigest() != TIA_DIGEST:
        raise ValueError("Reconcile the NFPA amendment index with Oregon Table 1-E")
    listed, comparisons = [], []
    for row in csv.DictReader(io.StringIO(raw.decode("ascii"))):
        row["pages"] = int(row["pages"])
        if row["comparison"] == "comparisonOnly":
            comparisons.append(row)
        else:
            listed.append(row)
    return {
        "sha256": SHA256,
        "rules": [],
        "gap": "Confirm the references for 26-4 and 26-9 with Oregon. Check the printing and any incorporated changes before applying an amendment.",
        "interimAmendments": listed,
        "comparisonDocuments": comparisons,
    }


def link_interim(data, checks, sources, index, topics):
    """Index only checks on matching TIA documents, preserving the state citation."""
    approved = {
        r["url"]: r
        for r in data["interimAmendments"]
        if r["comparison"] == "referenceMatch"
    }
    grouped = {}
    for rule in checks:
        if not rule["rule"].startswith(
            ("motorProtection", "solarShutdown", "hazardBond", "conduitSeal")
        ):
            continue
        url, _, page = rule["source"].partition("#page=")
        if url == URL and rule["provision"] == "690.12":
            continue
        doc = approved.get(url)
        provision = rule["provision"].split()[0]
        if (
            not doc
            or rule["sha256"] != doc["sha256"]
            or page != "1"
            or not (
                provision == doc["publisherReference"]
                or provision.startswith(doc["publisherReference"] + "(")
            )
        ):
            raise ValueError("Reconcile the electrical check with its NFPA amendment")
        grouped.setdefault((url, provision), []).append(rule)
        doc.setdefault("rules", []).append(rule["rule"])
        data["rules"].append(rule["rule"])
    for (url, provision), group in grouped.items():
        doc = approved[url]
        label = "NFPA 70 2026 TIA " + doc["tia"]
        sources[label] = url
        topics[len(index)] = {
            "rules": [r["rule"] for r in group],
            "sha256": doc["sha256"],
            "gap": group[0]["next"],
            "adoptionSource": URL + "#page=1",
            "adoptionSha256": SHA256,
        }
        index.append(("electrical", label, provision, "partial", 1))
