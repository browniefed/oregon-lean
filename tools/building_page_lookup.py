"""Find candidate pages in one authorized, locally extracted building code.

Search exact citations or possible headings. A hit can be an index entry, cross-reference
or amendment. Never use a hit as evidence of adoption or of a rule's content.
"""

import argparse
import json
import re

if __package__:
    from . import building_contents, building_sections
    from .building_intake import HOME, check_pages, saved_digest
else:
    import building_contents
    import building_sections
    from building_intake import HOME, check_pages, saved_digest

HASH = re.compile(r"[0-9a-f]{64}")
# ICC, UPC, ADA, NEC and common numbered standards. Do not echo free-text queries.
ID = re.compile(
    r"(?:[A-Z]-)?[A-Z]{0,3}[0-9]{1,5}(?:[.-][0-9]{1,5}[A-Z]?)*(?:\([A-Za-z0-9]{1,5}\))*"
)


# Anchor on section-shaped lines to reduce noise from page numbers,
# numeric measurements and cross-references elsewhere in a paragraph.
HEADING = re.compile(
    r"^[ \t]*(?:(?i:section)[ \t]+|§[ \t]*)?"
    r"((?:[A-Z]-)?[A-Z]{0,3}[0-9]{3,4})(?=[ \t\r\n:—–]|\.(?![0-9])|$)",
    re.MULTILINE,
)


def locate(folder, source, identifiers, expected_output=None):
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

    def visit(count, blocks):
        for key, pattern in patterns.items():
            if any(pattern.search(t) for t in blocks):
                hits[key].append(count)

    result = scan(folder, source, expected_output, visit)
    result["candidatePages"] = hits
    return result


def scan(folder, source, expected_output, visit):
    if not HASH.fullmatch(source) or (
        expected_output is not None and not HASH.fullmatch(expected_output)
    ):
        raise ValueError("Use lowercase SHA-256 identifiers")
    if folder.is_symlink() or not folder.is_dir():
        raise ValueError("Expected a local extraction directory")
    path = folder / (source + ".jsonl")
    if path.is_symlink() or not path.is_file():
        raise ValueError("No regular extraction for this source")
    supplied = expected_output is not None
    saved = saved_digest(path)
    if saved is not None:
        if expected_output is not None and expected_output != saved:
            raise ValueError("The supplied digest differs from the local receipt")
        expected_output = saved

    output_hash, count, sparse = check_pages(path, source, expected_output, visit)
    return {
        "status": "reviewOnly",
        "sourceSha256": source,
        "outputSha256": output_hash,
        "digestChecks": (["localReceipt"] if saved is not None else [])
        + (["suppliedDigest"] if supplied else []),
        "integrityWarning": (
            "Page order checked only. Without a prior digest, trailing page loss or edits may go undetected."
            if expected_output is None
            else None
        ),
        "pages": count,
        "sparsePages": sparse,
    }


def scan_contents(folder, source, sku, expected_output=None):
    """Search one private extraction by section starts without exposing its text."""
    book = building_contents.BOOKS.get(sku)
    if not book:
        raise ValueError("Unknown publisher contents identifier")
    entries = [
        r
        for r in building_contents.read(building_contents.SNAPSHOT.read_bytes())
        if r["sku"] == sku and r["kind"] == "section"
    ]
    hits = {r["identifier"]: [] for r in entries}

    def visit(count, blocks):
        # Count a section at most once per page, even with repeated column headings.
        candidates = {m[1] for text in blocks for m in HEADING.finditer(text)}
        for key in candidates.intersection(hits):
            hits[key].append(count)

    result = scan(folder, source, expected_output, visit)
    result.update(
        sku=sku,
        selectedEdition=book.edition,
        contentsSha256=book.digest,
        possibleHeadingPages=hits,
        headingCandidatesWithoutCitation=building_sections.heading_queue(sku, hits),
        withoutHeadingCandidate=[key for key, pages in hits.items() if not pages],
        notice="Edition selected by caller. Check every candidate against the book. OCR, contents pages, running heads and amendments can add or hide matches.",
    )
    return result


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("sha256", help="PDF digest returned by building_intake.py")
    parser.add_argument("identifiers", nargs="*", help="exact provision identifiers")
    parser.add_argument(
        "--expected-output", help="check the extraction digest from intake"
    )
    parser.add_argument(
        "--contents",
        choices=sorted(building_contents.BOOKS),
        help="scan for possible section headings from one publisher index",
    )
    args = parser.parse_args()
    if bool(args.identifiers) == bool(args.contents):
        parser.error("Select either exact provision identifiers or --contents SKU")
    try:
        if args.contents:
            result = scan_contents(
                HOME / "extracted", args.sha256, args.contents, args.expected_output
            )
        else:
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
