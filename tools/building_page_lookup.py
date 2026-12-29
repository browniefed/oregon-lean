"""Find candidate pages in one authorized, locally extracted building code.

This is a literal citation search. A page can be an index entry, cross-reference
or amendment. Never use a hit as evidence of adoption or of a rule's content.
"""

import argparse
import hashlib
import json
import re

if __package__:
    from .building_intake import HOME
else:
    from building_intake import HOME

HASH = re.compile(r"[0-9a-f]{64}")
# ICC, UPC, ADA, NEC and common numbered standards. Do not echo free-text queries.
ID = re.compile(
    r"[A-Z]{0,3}[0-9]{1,5}(?:[.-][0-9]{1,5}[A-Z]?)*(?:\([A-Za-z0-9]{1,5}\))*"
)


def locate(folder, source, identifiers, expected_output=None):
    if not HASH.fullmatch(source) or (
        expected_output is not None and not HASH.fullmatch(expected_output)
    ):
        raise ValueError("Use lowercase SHA-256 identifiers")
    if not identifiers or not all(ID.fullmatch(key) for key in identifiers):
        raise ValueError("Use provision identifiers only")
    hits = {key: [] for key in identifiers}
    # A terminal period can be punctuation. A following subsection or table
    # suffix is part of a different identifier. Match whole tokens per block.
    patterns = {
        key: re.compile(
            r"(?<![A-Za-z0-9_.-])" + re.escape(key) + r"(?![A-Za-z0-9_(]|[.-][0-9])"
        )
        for key in hits
    }
    path = folder / (source + ".jsonl")
    if path.is_symlink() or not path.is_file():
        raise ValueError("No regular extraction for this source")
    digest = hashlib.sha256()
    sparse = []
    count = 0
    with path.open("rb") as stream:
        for count, raw in enumerate(stream, 1):
            digest.update(raw)
            try:
                row = json.loads(raw)
            except (ValueError, UnicodeError) as err:
                raise ValueError("Invalid extraction page") from err
            if (
                not isinstance(row, dict)
                or row.get("sourceSha256") != source
                or type(row.get("pdfPage")) is not int
                or row["pdfPage"] != count
                or not isinstance(row.get("blocks"), list)
                or not all(
                    isinstance(b, dict) and isinstance(b.get("text"), str)
                    for b in row["blocks"]
                )
            ):
                raise ValueError("Check page order, source hash and block format")
            blocks = [b["text"] for b in row["blocks"]]
            if sum(len(t.strip()) for t in blocks) < 80:
                sparse.append(count)
            for key, pattern in patterns.items():
                if any(pattern.search(t) for t in blocks):
                    hits[key].append(count)
    if not count or (
        expected_output is not None and digest.hexdigest() != expected_output
    ):
        raise ValueError("Empty extraction or changed extraction digest")
    return {
        "status": "reviewOnly",
        "sourceSha256": source,
        "outputSha256": digest.hexdigest(),
        "pages": count,
        "sparsePages": sparse,
        "candidatePages": hits,
    }


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("sha256", help="PDF digest returned by building_intake.py")
    parser.add_argument("identifiers", nargs="+", help="exact provision identifiers")
    parser.add_argument(
        "--expected-output", help="check the extraction digest from intake"
    )
    args = parser.parse_args()
    try:
        result = locate(
            HOME / "extracted", args.sha256, args.identifiers, args.expected_output
        )
    except (OSError, ValueError):
        parser.error(
            "Check the source and extraction digests, page records and citation format"
        )
    print(json.dumps(result, indent=2))


if __name__ == "__main__":
    main()
