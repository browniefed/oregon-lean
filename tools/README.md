# Rebuild and verification

Use the pinned Lean toolchain and Python 3.9 or later. The download cache
and Lake build can occupy several gigabytes. Run commands in the repository
root. Ordinary Lean builds require no Python, OCR or publisher access.

```sh
lake build
lake env lean --run tools/Check.lean --all
lake build States.OR States.OR.Rules States.OR.Faults
python3 -m venv .venv
source .venv/bin/activate
python -m pip install -r tools/requirements.txt
python tools/audit.py
python tools/verify.py
python tools/compare.py
python tools/report.py
python tools/package.py
```

The offline verifier recomputes chunk hashes, reproduces each local unmatched
occurrence and checks imported IDs, jurisdiction isolation, the session
inventory and selected regression cases. Check.lean validates record decoding,
ordering, lookup and seven highlighted citation discrepancies. The archive
contains Lean sources, generated books, audit files, tools and the pinned
vendor copy. It excludes the download cache and compiled output.

## Refresh publications

Use a fresh checkout for a new edition. The cache resumes interrupted
downloads by filename. Never mix a new list with cached numbered downloads
from a different list. A publisher can change a document or its URL.
Review every count, issue inventory, checksum change and missing source.
These scripts use edition-specific chapter totals and layouts.

```sh
python tools/fetch.py
python tools/pdftext.py
python tools/generate.py
python tools/oregon.py eolist appeals other utlist courtlist
python tools/index_sessions.py
python tools/sessions.py
python tools/county.py
python tools/policies.py fetch
```

The optional offline fallback for scanned pages was run on macOS with
Swift, Vision and Core Graphics. The cache stores OCR separately by SHA-256
and page number. Without this step, scans can be empty. Reuse the committed
snapshot when OCR is unavailable. Recheck text against original page images
before relying on it.

```sh
swiftc -O tools/OCR.swift -o .sources/ocr
python tools/scans.py pdf ../metro/plan ../metro/county policy-pdfs
python tools/expand.py
python tools/policies.py
python tools/metro.py
python tools/sections.py
python tools/structure.py
python tools/city_sources.py
python tools/codes.py
python tools/zones.py
python tools/models.py
python tools/discover.py
python tools/publications.py --fetch
python tools/publications.py --scans
python tools/scans.py ../cities/scans
python tools/publications.py
python tools/scholarsbank.py
python tools/planning.py --fallback
python tools/transport.py --fetch
python tools/plan_scans.py
python tools/planning.py
python tools/transport.py
python tools/catalog.py
python tools/local_structure.py
python tools/compare.py
python tools/audit.py
python tools/report.py
python tools/verify.py
lake build
lake env lean --run tools/Check.lean --all
```

The Oregon Legislature's public index provides each year's chapter links.
The program follows the grouping parameters in the published list view
and checks all 40 group totals. Special sessions use separate keys, such as
`Or Laws 2025S1 c.1`. January and October administrative rules have separate
books. Public court collections include administrative material. Their
inventory keys use the snapshot's list positions when no selected 2026
compilation name applies. Executive order keys are parsed from filenames.
Preserve duplicate entries and use source URLs to disambiguate.

## Local sources

The city survey uses a Census GNIS crosswalk, Blue Book profiles, PSU links
and the pinned secondary archive. The profile, publication, GIS and archive
APIs change over time. Preserve the download cache for exact regeneration.
Run from a clean output tree when removing a previously generated book.
See [the guide](../audit/local.md) for the roles and limitations of the sources.

The public web survey starts with [city-links.json](city-links.json) and the
directories. The default selection bounds large ordinance and resolution
lists. A cached file can be included even if it is outside today's selection.
Preserve the previous [source register](../audit/city-sources.csv) to retrace
those URLs. A status of `unavailable` is a retrieval result, not a legal status.
UO collection takes time. Requests are cached and slow down on a rate limit.
The default archive pass selects codes and plans and includes notices for
cities otherwise lacking a code or other archive title. The optional
`--notices` flag on the Scholars' Bank downloader also requests other
unrestricted notices. The PDF fallback and local scan pass use the macOS
OCR executable built above. Transport OCR prioritizes scans with little text.

Run the catalog generator after the document readers. It writes the two
jurisdiction tables and [Lean catalog](../Metro/Catalog.lean), which are inputs
to the structure generator and the citation scanner. The scanner preserves
every detected unmatched occurrence and emits a separate table of ambiguous
numbers. The offline verifier checks both sets of recorded character offsets,
book membership, the crosswalk and derived PDF excerpts.

## Adding a jurisdiction

Use a publisher-specific reader that exports records through
[generate.py](generate.py). Give each city or county its own book and a
distinct typed scope through [catalog.py](catalog.py). Existing GNIS identifiers
select the intended Oregon partitions in [metro.py](metro.py). Preserve
the source ID, date if available and all gaps. Register any new citation
grammar in [audit.py](audit.py). Add lookup tests for collisions with existing
jurisdictions. Do not merge a city and county just because they share a name.
