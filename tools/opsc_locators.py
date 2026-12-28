"""Extract only section numbers and PDF page ordinals from BCD's marked change summary."""

import argparse
import csv
import hashlib
import io
import re
from pathlib import Path

URL = "https://www.oregon.gov/bcd/codes-stand/Documents/26opsc-change-summary.pdf"
PDF_SHA256 = "d323731fe8f856264890ffb235504227c4a44f884b6760fd5aea23ced6c87ffd"
SNAPSHOT = Path(__file__).resolve().parents[1] / "audit/opsc-2026-change-pages.csv"
IDENTIFIER = r"(?:[A-Z] )?\d{3,4}(?:\.\d+)+"
HEADING = re.compile(rf"^({IDENTIFIER})\b(?: +({IDENTIFIER})\b)?")
REFERENCE = re.compile(rf"^UPC *({IDENTIFIER})\b(?: through ({IDENTIFIER})\b)?")
# Color applies only to the numeric token in this specific PDF. Do not
# infer the legal status of the section or its text from that token.
COLOR = {0x0033CC: "blue", 0x990007: "red", 0x6600CC: "purple"}


def labels(spans):
    first = spans[0]
    if first["font"] != "Arial-BoldMT":
        return
    line = "".join(s["text"] for s in spans).strip()
    ref = REFERENCE.match(line)
    if ref and first["size"] >= 10:
        a, b = ref.groups()
        if b:
            yield a, "upc-start", b
            yield b, "upc-end", a
        else:
            yield a, "upc-reference", ""
        return
    match = HEADING.match(line)
    if not match or first["size"] < 10.4:
        return
    a, b = match.groups()
    if b:
        # BCD sometimes prints the prior number first. Never rely on order.
        tokens = [s for s in spans if s["text"].strip()]
        if (
            len(tokens) < 2
            or tokens[0]["text"].strip() != a
            or not tokens[1]["text"].strip().startswith(b)
        ):
            raise ValueError("Review split section number before regeneration")
        yield a, COLOR.get(tokens[0]["color"], "plain"), b
        yield b, COLOR.get(tokens[1]["color"], "plain"), a
    else:
        yield a, COLOR.get(first["color"], "plain"), ""


def generate(pdf):
    raw = pdf.read_bytes()
    if hashlib.sha256(raw).hexdigest() != PDF_SHA256:
        raise ValueError(
            "Expected the reviewed 2026 BCD change summary. Check any revised PDF separately."
        )
    import fitz

    out = io.StringIO()
    writer = csv.writer(out, lineterminator="\n")
    writer.writerow(["identifier", "page", "marker", "related"])
    with fitz.open(stream=raw, filetype="pdf") as book:
        for page_no, page in enumerate(book, 1):
            for block in page.get_text("dict")["blocks"]:
                for line in block.get("lines", []):
                    for identifier, marker, related in labels(line["spans"]):
                        writer.writerow([identifier, page_no, marker, related])
    return out.getvalue().encode("ascii")


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("pdf", type=Path, help=URL)
    parser.add_argument(
        "--write",
        action="store_true",
        help="Regenerate the tracked identifier snapshot",
    )
    args = parser.parse_args()
    data = generate(args.pdf)
    if args.write:
        SNAPSHOT.write_bytes(data)
    elif SNAPSHOT.read_bytes() != data:
        raise SystemExit("Section locator snapshot differs")
    print(
        f"{len(data.splitlines())-1} page locators, SHA-256 {hashlib.sha256(data).hexdigest()}"
    )
