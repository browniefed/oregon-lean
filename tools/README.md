# Rebuild and verification

See the [project TODO](../TODO.md) before selecting work. After regenerating
core and expansion evidence, run `python tools/local_todo.py` to rebuild
[the local task list](../audit/local-todo.csv). Run it with `--check` for a
read-only comparison. Keep progress notes in the TODO or a linked review
record so regeneration preserves them.

Use the pinned Lean toolchain and Python 3.9 or later. The download cache
and Lake build can occupy several gigabytes. Run commands in the repository
root. Ordinary Lean builds require no Python, OCR or publisher access.

```sh
lake build
lake env lean --run tools/Check.lean --all
lake env lean --run supplements/locus/Check.lean
lake env lean --run tools/CheckReview.lean
lake env lean --run tools/CheckPublishers.lean
lake build States.OR States.OR.Rules States.OR.Faults
python3 -m venv .venv
source .venv/bin/activate
python -m pip install -r tools/requirements.txt
python tools/audit.py
python tools/municipal_review.py
python tools/verify.py
python tools/compare.py
python tools/report.py
python tools/package.py
```

Run `python tools/package.py` and `python tools/locus.py --archive` from the
root of a Git checkout. Both package the selected files and version from
`HEAD`. Commit reviewed changes before building a release. Local edits,
staged changes and untracked files are omitted. Selected symlinks and
files with PDF, EPUB, MOBI or DjVu extensions stop packaging.

Keep private code books, reviewer notes, scans and customer models outside
Git. Review the actual diff before committing. The packaging checks cannot
detect book excerpts in source code or ordinary text files. They only
protect the ZIP creation step. See the [building source checklist](../Oregon/Building/SOURCES.md#restricted-sources)
for intake and licensing guidance.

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
python tools/irrigon.py --fetch
python tools/codes.py
python tools/zones.py
python tools/models.py
python tools/discover.py
python tools/publications.py --fetch
python tools/publications.py --scans
python tools/scans.py ../cities/scans
python tools/publications.py
python tools/scholarsbank.py
python tools/adoptions.py
python tools/planning.py --fallback
python tools/transport.py --fetch
python tools/plan_scans.py
python tools/planning.py
python tools/transport.py
python tools/catalog.py
python tools/local_structure.py
python tools/compare.py
python tools/history.py
python tools/events.py
python tools/definitions.py
python tools/archive_sections.py
python tools/audit.py
python tools/municipal_review.py
python tools/reporter_leads.py
python tools/diagnostics.py
python tools/local_evidence.py
python tools/lineage.py
python tools/map_codes.py
python tools/report.py
python tools/verify.py
lake build
lake env lean --run tools/Check.lean --all
lake env lean --run supplements/locus/Check.lean
lake env lean --run tools/CheckReview.lean
lake env lean --run tools/CheckPublishers.lean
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

## Review city sites with Playwright

This optional survey reads [the city roster](../audit/cities.csv), curated
[city links](city-links.json) and the [source register](../audit/city-sources.csv).
It checks city homepages and directories, plus one example per additional
city host previously returning 403, 406, 465 or 503. A `state_profile` row
means the roster has only an Oregon Blue Book profile for that city. This is
an entry point survey. It does not visit every linked ordinance.

Run from the repository root with the virtual environment activated. With
Google Chrome installed, run

```sh
python -m pip install playwright==1.60.0
python tools/city_browser.py scan --chrome
python tools/city_browser.py review --chrome
python tools/city_browser.py status
```

For Playwright's Chromium, run `python -m playwright install chromium` and
omit `--chrome`. The scan runs without a visible window and saves
each result locally. Repeating `scan` resumes unfinished work. A live HTTP
429 defers further visits to that host during the run. Respect publisher
restrictions and retry intervals.

**Complete the check yourself in the visible review window.** Only likely
challenges are queued. Some clear on their own. After the page loads, the
next tab opens automatically. Close the city tab to skip a stuck page, or
close the window to stop. Run `review` again to continue. The browser session
is temporary. The tool never clicks a verification control or exports cookies.
A site may still refuse access or require another check later.

To focus on one city, add `--city "Albany"` to either browser command.
To recheck saved results after a site changes, use
`python tools/city_browser.py scan --chrome --city "Albany" --refresh`.

Run `status` at any time to rebuild three local files under
`.sources/city-browser/` from saved results.

- `report.csv` covers every city. Check denied, failed, deferred and
  `inspect` entries separately. A short page, PDF or delayed redirect may
  need a human look. Detection can miss a challenge or flag an ordinary page.
  Check `shared_with` when two cities list the same URL. The review opens
  that URL once and omits its leads from `links.csv` until the roster is corrected.
- `challenges.csv` lists the remaining likely verification prompts.
- `links.csv` pairs each original page with candidate legal links.
  Query strings and fragments are stripped from discovered links. Use the
  original page to recover document parameters.

A loaded page only establishes browser access. Check the publisher, city,
edition and actual text before promoting a link to the catalog. The survey
leaves the publication cache, audit files and Lean corpus unchanged.

## Recheck publisher evidence

See the [publisher review](../audit/publisher-review.md) for coverage and
limitations. The browser scanner shares a temporary context within a run.
It skips known misdirected links. Keep the original source register for
the historical snapshot.

For offline verification, run the following from the repository root after
the Lean build and Python setup above.

```sh
python tools/publisher_comparison.py
python tools/verify.py
lake env lean --run tools/CheckPublishers.lean
```

The first command regenerates the two LOCUS comparison files from the
committed fingerprints and local supplement. The verifier also accepts a
clean checkout without regenerating them. Rebuild the modules containing
`include_str` when the underlying files change. The checker rejects stale
compiled indexes.

For a live check of one chapter, install Playwright as above and run
`python tools/publisher_page.py CityLebanon 2.04.010 --chrome` after any
publisher retry interval. This opens a visible browser for the selected
document's parent, checks the city and code path, and writes observations
to `dist/publisher-recheck.jsonl`. Check the edition, missing children and
publisher notices before accepting changes. A rate limit or denial ends
the check. The command leaves the snapshot untouched.

`city_access.py` and `publisher_review.py` are importers for the original local
browser captures under `.sources/city-live/` and `.sources/municipal-check/`.
Those transient captures are excluded from the release. The former joins
city observations to the initial URL roster. The latter reads title and
chapter node lists and writes the fingerprint index and review queues.
Run these importers only when preparing a new snapshot with the corresponding
inputs. Inspect the resulting changes before updating release counts.

## Adding a jurisdiction

Use a publisher-specific reader that exports records through
[generate.py](generate.py). Give each city or county its own book and a
distinct typed scope through [catalog.py](catalog.py). Existing GNIS identifiers
select the intended Oregon partitions in [metro.py](metro.py). Preserve
the source ID, date if available and all gaps. Register any new citation
grammar in [audit.py](audit.py). Add lookup tests for collisions with existing
jurisdictions. Do not merge a city and county just because they share a name.

## County, court and agency expansion

In a fresh acquisition run, use the same city setup, pinned source files,
OCR executable and policy readers described above. Run the following before
the final catalog and audit passes. Each source has a separate cache.
The complete opinion download can take a while. The default LUBA acquisition
only downloads 2025 and 2026 bodies. Use the full flags for this edition.

```sh
python tools/counties.py --fetch
python tools/counties.py
python tools/caselaw.py --fetch
python tools/caselaw.py
python tools/housing.py
python tools/authorities.py --fetch --all-opinions
python tools/agency.py
python tools/authorities.py --all-opinions
python tools/additional_scans.py
python tools/counties.py
python tools/authorities.py --all-opinions
python tools/publications.py
python tools/catalog.py
python tools/local_structure.py
```

Sherman's binary Word ordinance uses macOS textutil or antiword on other
systems. PDF extraction and fallback OCR can vary by platform. The Harvard
reporter downloader skips cases marked outside Oregon and preserves
metadata when opinion bodies are missing. The agency reader excludes the
request form BCD 4623. Review the status of every link before publishing.

## Auditing and versioning

After any import rerun the complete sequence below. Changing the order or
text of even one document can invalidate stored file positions.

```sh
python tools/history.py
python tools/events.py
python tools/definitions.py
python tools/archive_sections.py
python tools/audit.py
python tools/municipal_review.py
python tools/reporter_leads.py
python tools/diagnostics.py
python tools/report.py
python tools/verify.py
lake build
lake env lean --run tools/Check.lean --all
lake env lean --run supplements/locus/Check.lean
lake env lean --run tools/CheckReview.lean
lake env lean --run tools/CheckPublishers.lean
python tools/index_law.py
python -m unittest discover -s tools -p 'test_*.py'
python tools/package.py
```

[Publisher monitoring](../.github/workflows/monitor.yml) compares a daily
core list plus a rotating 90-day sample of eligible manifest URLs. It
reports raw SHA-256 differences and retrieval failures in a review artifact.
Run `python tools/watch_sources.py --limit 8` for a sample or use `--full`
for all eligible URLs. It skips historical archives, the restricted OAR
portal and sites outside the host filter. Dynamic HTML alone can change
a digest. A new chapter or moved link may require fresh discovery. Review
changes before regenerating a snapshot. The job cannot edit the repository.

The [verification workflow](../.github/workflows/verify.yml) runs manually
or for version tags. It checks the Lean library, regenerates audit reports,
tests the query interface and packages the source and checksum as artifacts.
The version comes from [Lake](../lakefile.toml). For a release, update
[the changelog](../CHANGELOG.md), run the local checks and compare the
release file's SHA-256 against the adjacent checksum. A Git tag identifies
one edition. Ignore local SQLite indexes and compiled files when distributing.

## Staging and release comparisons

`python tools/refresh.py` stages the Portland code, Charter, Title 33 zoning
PDFs and all 689 ORS chapter files, including former provisions. It compares
the published volume counts and checks for missing bodies. Every duplicate
record is counted. Reordering equal sets of records does not count as a text
change. The baseline stays under the ignored output directory.
`python tools/watch_local.py` reviews one directory per outstanding code
collection, records the HTTP result and saves possible links under
`dist/local-review`. It never follows embedded links. A state profile alone
is flagged for further research. Check any new links before ingestion.
The [weekly workflow](../.github/workflows/refresh.yml) installs the four
candidate books only in a disposable checkout, regenerates structure and
audit tables, then runs Lean and retains a review artifact. Review changed
source hashes, additions, edits, deletions, newly unmatched occurrences and
failed checks before updating the production snapshot. Regenerate the
full catalogue from the publication cache for an approved release.

To reproduce the comparison shipped in 0.3.0, run these commands on that tag.

```sh
mkdir -p .sources
git show v0.2.0:audit/unmatched.csv > .sources/previous.csv
python tools/refresh.py --compare .sources/previous.csv
cmp dist/refresh/release-delta.csv audit/new-unmatched-v0.3.0.csv
```

The [LOCUS edition](../supplements/locus/README.md) ships in the main source
archive and builds with the other Lean libraries. Its material is covered by
[separate data terms](../LICENSING.md). The checked-in extract requires no
network access. To regenerate from the pinned upstream Parquet files, run
`python tools/locus.py --fetch` then `python tools/locus.py` after updating
the core gap tables and before generating the coverage report. Use
`python tools/locus.py --archive` for the standalone download.


## Municipal review inputs

The [comparison generator](municipal_review.py) reads the packaged audit and
LOCUS edition offline. Rebuild after either changes and before running the
coverage report. Run the Lean checks after rebuilding. The two small manual
inputs are [chapter links](lebanon-chapters.csv) from Lebanon's
[development code directory](https://www.lebanonoregon.gov/223/Development-Code)
and [selected adoption flags](local-adoptions.csv) from its
[ordinance register](https://lebanonoregon.gov/596/Ordinances).
Review these links and adoption dates when changing editions. The alert scan
is scoped to the printed 2026 dates. It does not automatically discover new
ordinances.


## Municipal publications and audit indexes

The [Irrigon inputs](irrigon-links.json) are a snapshot of the city code,
charter, ordinance and resolution directories. Fetch these links before
building the city code books. The PDF readers and macOS Vision fallback
preserve the OCR distinction for the registers. Check source dates, new
links and PDF warnings before refreshing the title inventory.
`python tools/local_evidence.py` regenerates the municipal section ranges
and jurisdiction inventories. `python tools/lineage.py` uses the session
dates, amendment observations, unmatched occurrences and diagnostic tables.
Run both before the report, integrity check and SQLite rebuild. The directory
check CSVs in this release retain the initial search before importing Irrigon.

## Rebuild the municipal and edition reviews

Start at the repository root after updating the core, expansion and publisher
evidence. The following checks need only the checkout and Python dependencies.
Omit `--check` to regenerate after an intentional data change. Keep the order.

```sh
python tools/recovery.py --check
python tools/local_todo.py --check
python tools/edition.py --check
python tools/triage.py --check
python tools/followup.py --check
```

`recovery.py` rechecks the ID, normalized heading, allowed chapter, recorded
body hash, file hash and ordering. `edition.py` pairs printed notes with
upstream date tags. `triage.py` replays the occurrence classifications and
`followup.py` checks page coverage, the stored reference text, thresholds,
the intervention list and recovered references. Rebuild the Lean library
and local search index after changing the inputs. Run the
[full checks](../TODO.md#before-handing-off) before committing.

### Oregon issuer replacements

`python tools/issuers.py` verifies the [two Oregon replacements](../audit/issuer-files.csv)
offline, regenerates their section ranges in memory and checks the city IDs,
document URLs and extracted text. It also flags other state names following
a municipality name in dedicated books. The municipal generator skips the
two incorrect secondary partitions. Keep the source PDFs and Word files local.

For a source refresh, download public originals from the
[Lakeside code book](https://www.cityoflakeside.org/citycouncil/page/code-book)
to `.sources/lakeside/<media-id>.pdf` and from the
[Pendleton collection](https://cityofpendletonor.civicweb.net/filepro/documents/11319/)
to `.sources/pendleton/docs/<preview-id>.<extension>`. Record Pendleton's
ordered list of `[title, preview URL, extension]` arrays as JSON in
`.sources/pendleton/index.json`. Use the issuer's title, including any printed
extension. The current Word extraction uses macOS textutil with external
resources disabled. Review conversion changes before accepting them.

1. Run `python tools/issuers.py --prepare`. Compare the staged
   `.sources/issuer-files.csv` with the checked-in register. Investigate
   missing originals, count changes, document replacements and new dates.
2. Copy the reviewed register to `audit/issuer-files.csv`. Adapt the explicit
   inventory and boundary checks for a new edition if necessary. Run
   `python tools/issuers.py --rebuild`, then `python tools/catalog.py` and
   `python tools/local_structure.py`. Regenerate the core audit, OCR,
   municipal review, recovery and triage. Rebuild the search index.
3. For the [publisher exceptions](../audit/exception-review.csv), record
   rendered publisher IDs, normalized headings and immediately following
   IDs or PDF digests. Keep first-pass observations separate. Verify the
   [Eugene articles](../audit/eugene-articles.csv) against their URLs and
   keep the original section heading and normalized body hash together.
   `followup.py` checks these joins and locates each normalized penalty label.
   If Lean still loads an old embedded file after regeneration, run
   `lake clean` then `lake build` before retrying.

### Add municipal text

Install Playwright as described under [publisher review](#recheck-publisher-evidence).
Choose a book from [pending documents](../audit/recovery-pending.csv). The
capture command visits one chapter by default and skips cached URLs.
For a fresh comparison, use a separate cache. Remove `--pending` to revisit
already captured sections. Remove `--chrome` to use Playwright Chromium.

```sh
python tools/recovery_capture.py --pending --include-headings --book CityKeizer --chrome --limit 1
python tools/recovery.py --import-cache .sources/recovery
```

For `not_rendered` and `empty_body` records, try `--direct` to request the exact publisher
document ID when the chapter view omitted it. Compare the [child
index](../audit/recovery-children.csv) before treating a parent heading as
missing content. The capture date is the UTC observation day.

Only use available public pages. Stop on a rate limit, denial or challenge.
Inspect the browser error before resuming. Retain the local cache for review
and inspect its `conflicts.csv`. A new hash must be reviewed separately.
The importer keeps the older capture on conflicts and records unfilled IDs in
[recovery-attempts.csv](../audit/recovery-attempts.csv). Review missing nodes,
empty sections, child headings, tables and effective dates before claiming
coverage. Keep raw pages, local browser state and cookies out of Git.

### Repeat the page comparison

To repeat image recognition, supply the exact original PDFs from the
[manifest](../audit/expansion-files.csv) under their listed file names.
The recorded run used PyMuPDF, tesserocr 2.12.0, Pillow 11.3.0 and English
Tesseract data. Point `--tessdata` to the folder containing `eng.traineddata`.
The issuer PDFs use the paths above. Use a fresh `.sources/page-review` cache to compare OCR engines or settings.
Cached results are keyed by original PDF hash and one-based page.

```sh
python -m pip install tesserocr==2.12.0 Pillow==11.3.0
OMP_THREAD_LIMIT=1 python tools/page_review.py --pdf-root dist/oregon-city-handoff --tessdata /path/to/tessdata --workers 3
python tools/followup.py
```

Review changes to the OCR hashes and flagged pages. Engines and model files
can produce different text. The offline workflow checks the recorded results
against the manifest and reference text. Repeating recognition requires the
original PDFs. See [the methodology](../audit/followup.md).

### Continuous checks

The [verification workflow](../.github/workflows/verify.yml) builds and tests
pushes and pull requests to main. Snapshot packaging runs on manual dispatch
and version tags. The [daily monitor](../.github/workflows/monitor.yml) samples
eligible source URLs, including hashed expansion sources. The [weekly refresh](../.github/workflows/refresh.yml)
stages candidate Portland and ORS changes, reruns the new generators and
includes a review patch in its artifact. Inspect the candidate sources and
tests before promotion. These jobs do not publish candidate legal text.

## Verify city identity

Run `python tools/city_identity.py --check` for the offline review. It also
runs in `tools/verify.py`. See the [results and limitations](../audit/city-identity.md).
Check both identifiers and actual text when adding a city. Check every attachment
when a directory has redirected to a namesake or a different government.

1. To verify the reference from the original Census Gazetteer and Oregon Blue
   Book downloads, run `python tools/city_identity.py --check --reference`.
   This uses `.sources/metro/gaz` and `.sources/cities/state` from
   `city_sources.py`. For a new vintage, compare the state list and Census
   incorporated-place rows first. Running with `--reference` alone replaces
   the reference CSV and regenerates the review.
2. Keep rejected links out of discovery, publication selection and the live
   browser queue. The original survey in `audit/city-access.csv` is pinned
   separately so its negative evidence survives directory corrections.
3. To reproduce Cove, save the public [city PDFs](../audit/cove-files.csv)
   under `.sources/cove/` using the original filenames. For the eleven scans,
   run `page_review.recognize` with the file SHA-256, original page count,
   file name, document key and English Tesseract data as in the OCR run above.
   `cove.publish` reads those local page caches and the native council rules.
   `codes.py` uses this path instead of the rejected secondary partition.
   The city labels supply document keys. Do not silently correct OCR in the
   stored text.
4. Regenerate the catalog, coverage, municipal and expansion indexes before
   running `python tools/city_identity.py`. Review the changes to the sample
   rows, source and text digests, missing codes and LOCUS flags. Then run the
   complete offline checks and rebuild SQLite. For an existing Lake checkout
   rebuild the embedded indexes after changing JSON Lines files.

### Rebuild Sisters

The [Sisters capture](../audit/sisters.md) replaces a contents-only American
Municipal Law partition. The city's municipal and development code links
point to eCode360 SI4643. The original browser survey remains dated evidence.

1. For offline review run `PYTHONPATH=tools python -c 'import sisters; sisters.verify()'`.
   The [register](../audit/sisters-sections.csv) and manifest use SHA-256 of
   the stored UTF-8 text, including the heading and rendered body. This
   digest covers neither raw HTML nor linked media. The register preserves
   the chapter and section URLs and omits duplicate image thumbnails.
2. For a new publisher check use the optional Playwright installation from
   the browser workflow. Preserve the old cache first. Run
   `python tools/sisters_capture.py` to collect the title tree and chapter
   text under `.sources/sisters/`. The script stops on a challenge, changed
   place, edition or unexpected chapter structure. Check the displayed
   legislation date, charter identity, title counts, unnumbered text, article
   lists, empty sections, linked graphics and procurement exhibits before
   accepting changes. Update the edition checks only after reconciliation.
3. With the other municipal caches in place, run `python tools/codes.py`,
   `python tools/catalog.py` and `python tools/local_structure.py`. Follow
   the standard audit rebuild above. The citation audit writes
   [Sisters occurrences](../audit/sisters-unmatched.csv) after the core
   export. Regenerate the expansion coverage and city identity reports,
   rebuild SQLite and run the offline and Lean checks.
