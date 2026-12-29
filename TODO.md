# Oregon Lean TODO and handoff

**Start here if you are taking over.** The goal is to collect Oregon law, trace each
provision to an identifiable edition, and turn selected rules into tested Lean
models. Keep the published text, evidence of its legal effect and conclusions
proved by the model separate.

This checklist covers all seven workstreams as of **December 14, 2026**.
The data baseline is [commit 845c1e3](https://github.com/browniefed/oregon-lean/commit/845c1e3f3cb9e0f5bc927eb129771c5473366dd2).
Use the current branch for the city expansion. The v0.6.0 release predates it.

The [latest verification pass](audit/followup.md) updates L3, C1, A3, T2 and
R1. Start with [the intervention list](audit/intervention.csv) for cases
requiring documents, visual inspection or independent judgment. The original
edition counts below remain the baseline for measuring progress.

## Pick up the next task

| If you have… | Start with | Save before handing off |
| --- | --- | --- |
| An offline checkout | **C1** below. Check the three [Mount Angel leads](audit/followup.md#mount-angel) against available enactments. | Enactment, section, edition and support for or against each lead. |
| Public web access | **L3**. Filter [pending IDs](audit/recovery-pending.csv) by outcome. | Capture missing children or record the specific reason an ID has no body. |
| New PDFs or a response from a recorder | **L1** and [intake](#bring-in-a-document). Check whether the city already has a partial collection. | Original file hash, provenance, section coverage, unresolved gaps and test results. |
| Time for records requests | **L1**. Start with [Antelope’s request page](https://www.cityofantelope.us/public-records-request) or [Johnson City’s documents](https://www.johnsoncityoregon.gov/documents.php). | Draft the request, record the office and track replies. Get authorization before contacting anyone. |
| A consuming project | **D1**. Pick a real lookup and a decision that depends on it. | Pin the data revision and add a fixture that exercises both interfaces. |

1. Read the [README](README.md), [source terms](LICENSING.md) and the relevant
   queue below. Run `git status --short --branch` and `git rev-parse HEAD`.
   Preserve existing work. Use the [setup and checks](README.md#verify-or-rebuild)
   for a fresh checkout.
2. Choose one task ID and one jurisdiction, chapter, document or date range.
   Check the [handoff log](#handoff-log) for earlier work. If a source is
   blocked, record the failure and continue with an independent item.
3. Verify the change, review the generated diff and update the log. Check a
   box only when the whole stated scope is covered. Record partial work by
   identifier so someone else can resume without repeating it.

### First example for a new contributor

After building the local index, compare the original gap with the recovery.

```sh
python tools/law.py '{"action":"jurisdiction","place":"city/hillsboro"}'
python tools/law.py '{"action":"lookup","place":"city/hillsboro","citation":"2.04.010"}'
```

The first query preserves 507 missing core bodies and identifies 507
recoveries. The second should return the heading and a `publisher_match`.
Check the heading, document ID and hash before reviewing the substance.
For additional records use [the capture guide](tools/README.md#add-municipal-text).

## 1. Complete the source collections

### Read the local queue

[local-todo.csv](audit/local-todo.csv) gives **one starting task per jurisdiction**
for 241 cities and 36 counties. Filter by `task` or the exact `place`, such as
`city/happy-valley` or `county/clackamas`. The `lead_url` is a research lead.
Verify the issuer, jurisdiction and edition before using it.

- `scope` describes the inventory. A city with one historical ordinance has
  a book. Even a compilation may omit later amendments.
- `missing_bodies` counts absent core text. Subtract `recovered` to obtain
  `pending_bodies`. The publisher observations are baseline counts. They overlap the missing bodies and include 26
  other document gaps. A rendered body or matching hash still needs intake.
- The three `expansion_*` columns refer only to the supplement. A zero there
  says nothing about [core citations](audit/unmatched.csv). Continue checking
  zoning, dates and citations even after completing the starting task.
- Regenerate this file with `python tools/local_todo.py`. Write decisions in
  the log or a linked review file. The [original queue](audit/jurisdiction-review.csv)
  is a release artifact and still shows 109 city gaps.

### Local acquisition

- [ ] **L1 · Obtain first code text for nine cities and four counties.**
  The first nine rows of the [29-city handoff](audit/expansion-handoff.csv)
  include prior attempts, the next step, a lead URL and an Oregon Blue Book
  profile. A request should ask for the current charter, ordinance register,
  code, land use and subdivision rules, amendments since the last compilation,
  adoption dates and incorporated exhibits. Ask which office holds missing files.
  - [ ] Adrian — get the adopted land use rules and register. Keep the draft plan separate.
  - [ ] Antelope — replace the dead ordinance PDF and obtain lighting and land use rules.
  - [ ] Barlow — establish which rules the city adopted and which the county administers.
  - [ ] Bonanza — find a working town source and verify the outcome of Measure 18-135.
  - [ ] Granite — obtain city enactments and the county administration agreement.
  - [ ] Johnson City — use meeting dates to request the enacted attachments and charter.
  - [ ] Lonerock — obtain the charter, register and any adoption of county law by reference.
  - [ ] Powers — request the missing ordinance files and zoning code behind the planning documents.
  - [ ] Summerville — get city approval records for joint planning rules and the city register.
  - [ ] Deschutes, Douglas, Harney and Polk counties — follow each county’s
    `obtain_code` lead and [county sources](audit/county-sources.csv).
    Reconcile general and development codes separately. Preserve county scope.
- [ ] **L2 · Upgrade the 100 city supplements.** Review the
  [inventory](audit/expansion.csv) and [source ledger](audit/expansion-sources.csv).
  - [ ] Obtain current editions for 17 historical-only cities and Greenhorn
    (charter only). Confirm unclear numbers in Long Creek and Monument.
  - [ ] Compare all 75 partial collections to publisher contents. The last
    six are Huntington, Moro, Mount Angel, St. Paul, Unity and Willamina.
    Check separate development codes, franchise instruments and later amendments.
  - [ ] Recover [4,238 web gaps](audit/expansion-web-gaps.csv) when access
    permits. Hood River has 945, Talent 920, Ashland 862, Bend 608, Wood
    Village 438, Yoncalla 411 and Maywood Park 54. Check reserved numbers
    and parent headings. Reconcile the seven compilations to title lists as well.
  - [ ] Confirm adoption of Moro 246 and 258, Prairie City 2026-01 and Rufus
    2026-01. The [PDF manifest](audit/expansion-files.csv) identifies these
    four copies under `confirm-adoption`. Obtain a signed copy or independent
    adoption evidence. Preserve uncertainty about any blank fields.
- [ ] **L3 · Restore the remaining 264 of 10,669 missing bodies.** The corrected inventory covers
  32 cities (10,629 entries) and Benton, Malheur and Washington counties
  (14, 8 and 18). Join [city](audit/city-code-gaps.csv), [regional](audit/municipal-gaps.csv)
  and [county](audit/county-gaps.csv) gaps to [publisher evidence](audit/publisher-review.jsonl)
  by **book and document ID**. Printed numbers repeat.
  - [x] Match the 4,783 previously observed text hashes and retain the
    original headings alongside their [publisher text](Metro/Recovered).
  - [ ] Check 1,507 [new unmatched references](audit/recovered-unmatched.csv)
    and [63 ambiguous or uncertain numbers](audit/recovered-citations.csv).
  - [ ] Verify completeness against the applicable edition. Filter
    `verify_recovery` or `restore_bodies` and check `pending_bodies` first.
  - [x] Recheck the 836 candidate parent pages and import 5,554 more
    bodies with matching document IDs and headings.
  - [ ] Resolve the remaining 137 heading-only cases. Review the
    [remaining IDs](audit/recovery-pending.csv) before revisiting the
    [836 candidate parent pages](audit/publisher-recheck.csv).
    Record containers, reserved numbers and missing child sections separately.
  - [ ] Resolve [221 exceptions](audit/publisher-exceptions.csv), including
    207 initially unchecked, 12 unconfirmed IDs and two changed headings. The eight
    `inspect_documents` jurisdictions have 26 other gaps, including Happy
    Valley and Clackamas County. Use the [second review](audit/exception-review.csv) and
    [Eugene crosswalk](audit/eugene-penalties.csv). Verify empty entries,
    maps and changes in publisher editions. The December 14 browser retry
    recovered all 67 outstanding Eugene sections and identified three
    Cannon Beach parent indexes with [56 matching IDs](audit/cannon-beach-contents.csv).
  - [ ] Check the [29 LOCUS edition alerts](supplements/locus/review/edition-alerts.csv)
    and [801 text differences](supplements/locus/review/publisher-differences.csv).
    Investigate 1,813 unavailable comparisons and six ambiguous keys.
    Keep LOCUS attribution, data and audit separate. Compare candidate text
    with the issuing authority before promoting a correction.
- [x] Remove out-of-state records for Lakeside and Pendleton. Rebuild
  from the [Oregon source files](audit/issuer-files.csv).
- [ ] Check the [replacement books](audit/followup.md#oregon-issuer-corrections)
  against amendments, PDF images and exhibits. Obtain Lakeside's two
  sign-in-only documents. Verify the inferred Pendleton headings before
  using section boundaries. Check Tualatin 8-3-220 against a signed copy.
- [x] [Check all 241 city identities](audit/city-identity.md), remove the
  Dallas, Texas publication, replace the Cove duplicate and route six
  Baker County documents to the county.
- [x] Replace the Sisters contents extract with the [city-linked charter and codes](audit/sisters.md).
- [ ] Check the [Sisters citation leads](audit/sisters-unmatched.csv), graphics,
  Title 2 exhibits and amendments after June 10, 2026.
- [ ] Compare Nehalem with the full publisher edition, verify
  the 142 pages in [Cove's register](audit/cove-files.csv) and inspect the
  [Hillsboro map anomalies](supplements/locus/review/city-identity-flags.csv).
- [ ] **L4 · Finish specific local checks.** Recover [Irrigon Title 3](audit/irrigon-titles.csv),
  verify Title 10 against the PDF and check the other eight title editions.
  Resolve [six Portland policy gaps](audit/policy-gaps.csv), verify [Title 33 headings](audit/Zoning-headings.csv)
  against tables and maps, and check [Clackamas fee references](audit/clackamas-fees.csv).
  Confirm the code, charter and zoning coverage for every `verify_edition` row.
- [ ] **L5 · Check supporting materials.** Review [planning documents](audit/planning-documents.csv)
  for unassigned files, attachment checks, OCR failures and rights limits.
  Check the 234 [transportation records](audit/transportation.csv) flagged
  `check_pages`, two unassigned records and one with insufficient text.
  Record which documents were adopted or incorporated and which supply context.
  Treat incorporated standards, maps, appendices and fee schedules as separate sources.

### Bring in a document

1. Check [access results](audit/city-access.csv) and [publisher notes](audit/publisher-review.md).
   The [Playwright instructions](tools/README.md#review-city-sites-with-playwright)
   support a single city. Use a visible session for human verification.
   Stop on denial or rate limits and record the URL, date and retry condition.
   Never commit cookies, credentials or browser profiles.
2. Keep originals in a local staging directory under `.sources/`. Record
   issuer, stable URL or custodian, received date, SHA-256, edition, adoption
   evidence, pages and terms. Check for duplicates. The previous local
   `dist/oregon-city-handoff.zip` is optional and absent from a fresh clone.
   The tracked [manifest](audit/expansion-files.csv) lists URLs and hashes
   for all 59 PDFs. Compare downloads to those hashes before reusing offsets.
3. Check page images against OCR, columns, footnotes, tables, deletions and
   signatures. Separate final enactments from drafts, staff reports and
   other jurisdictions. Preserve source spelling and repeated numbers.
4. For core books use the [publisher-specific rebuild steps](tools/README.md#adding-a-jurisdiction).
   For a supplement, follow [expansion instructions](audit/expansion.md).
   Register the city in [expansion-cities.csv](tools/expansion-cities.csv).
   Use the normalized [source JSONL](Metro/Expansion/Sources) or an exact
   [reused document](tools/expansion-reuse.csv). For mixed archive packets,
   pin the [ordinance spans](tools/expansion-instruments.csv) and their hashes.
   Offsets are zero-based Unicode character positions with an exclusive end.
5. [ ] Make the group 6 intake reproducible from newly acquired originals.
   The existing [importer](tools/import_expansion.py) depends on local captures
   for groups 1–5. Offline regeneration starts from committed normalized text.
   When adding another city, preserve the original cohorts and extend the
   cohort, archive and publisher checks in [expansion.py](tools/expansion.py),
   [CheckExpansion.lean](tools/CheckExpansion.lean) and [tests](tools/test_expansion.py).
   Prevent a city moving into core from also getting a duplicate supplemental book.
6. Run `python tools/expansion.py` after supplement edits, update
   [lookup samples](tools/expansion-examples.csv), then regenerate the local
   queue. Check one real passage through Lean and JSON, document omissions
   and run the [verification steps](#before-handing-off).

### Statewide source gaps

- [ ] **S1 · Rules and statutes.** Reconcile the [1,656 structural differences](audit/structure-gaps.csv)
  against both source editions and the pinned Lean identifiers. Investigate
  [91 October rule gaps](audit/october-rule-gaps.csv) using filing PDFs or
  agency records. Compare [edition-specific identifiers](audit/rule-editions.csv)
  and [rule changes](audit/rule-changes.csv) to official filings, including
  temporary and superseded rules. Record inaccessible or unlicensed material.
- [ ] **S2 · Other authorities.** Check effective versions and omissions in
  [court rules](audit/CourtRules-sources.csv), [court archives](audit/CourtArchive-sources.csv),
  [opinions](audit/opinions.csv) and [executive orders](audit/ExecutiveOrders-sources.csv).
  Separate proposals, orders, forms, binding decisions and later treatment.
  Inventory missing historical sessions, agency orders and local enactments
  beyond the [published coverage](audit/coverage.md). Give each new source
  an edition, reproducible importer, gap report and lookup fixture.

## 2. Verify parcel zoning

- [ ] **Z1 · Establish the parcel and date.** Follow [county parcel queries](API.md#oregon-county-parcels).
  Run `parcelCounties` for current availability. Obtain assessor or planning
  records for uncovered counties. Record the tax lot, legal lot evidence,
  annexations, map edition, coordinate system and responsible authority.
  Avoid storing unnecessary personal information.
- [ ] **Z2 · Check the map and text together.** Reconcile the [statewide crosswalk](audit/zoning.csv)
  to issuer designations. Resolve [seven Portland map review rows](audit/portland-map-review.csv)
  for PR, SD, CL, MC and WC. Check split lots, boundary points, overlays,
  plan districts, exceptions and applicable decisions. Trace symbols to
  [code provisions](audit/portland-map-codes.csv) for the same date.
- [ ] **Z3 · Test the decision.** Add interior, boundary, multi-zone and
  missing-data cases to [parcel tests](tools/test_parcel.py) and the relevant
  [Portland checks](API.md#portland-site-checks). Compare with an authority’s
  determination. Preserve an unknown result where a required fact is missing.

## 3. Verify authority and model more law in Lean

- [ ] **A1 · Inventory what is executable.** For each model in [Oregon](Oregon),
  [Portland](Portland) and [Metro](Metro), record its declaration, edition,
  subsection, inputs, assumptions, exceptions and unmodeled branches. Start
  with rental deposits, rent increases, relocation assistance, ADUs and
  residential zoning. Distinguish lookup records, structural declarations
  and proofs about decisions in the inventory.
- [ ] **A2 · Trace dependencies.** Review [defined terms](audit/defined-terms.csv),
  [definition links](audit/definition-links.csv), [authority records](audit/authorities.csv)
  and [reporter leads](audit/reporter-leads.csv). Check jurisdiction,
  delegation, preemption, incorporation, later decisions and remedies.
  Record the evidence supporting any priority choice.
- [ ] **A3 · Extend one rule at a time.** Test applicability, exceptions,
  deadlines just below and above each boundary, conflicting rules, unknown
  facts and missing versions. Use [Assessment.lean](Oregon/Assessment.lean)
  and the [authority API](API.md#authority-and-constraints). Prove the intended
  property under explicit assumptions. Add a counterexample or negative test
  and have a second reviewer compare the interpretation to the cited text.

### Building code workstream

- [x] **B1 · Experimental pilot.** [Plan and reproduction](Oregon/Building/README.md).
  Seven numerical conditions, two IFC depth checks and StructLean graph access.
- [ ] **B2 · Review sources.** Compare the [NEC working-space findings](audit/nec-2026-working-space.csv)
  against a second copy, including printing, corrections and Oregon changes.
  Follow the [source checklist](Oregon/Building/SOURCES.md) for the missing
  integrated books and referenced standards. Record independent review and
  the applicable edition basis for each [check](audit/building-checks.csv).
- [ ] **B3 · Validate IFC evidence.** Compare a coordinated real export with
  independent measurements. Check width, height, door swing, standing surfaces,
  openings, special equipment, alternate methods and federated models.
  Distinguish dimensions computed from geometry from inspection assertions.
- [x] **B4 · Exercise the registered checks.** The [IFC audit](audit/building-ifc.csv)
  runs the registered selectors on synthetic examples and checks both public
  exports. Keep the audit current as rules are added.
- [ ] **B5 · Account for the remainder of each code.** Reconcile every adopted
  chapter, amendment, table, exception and incorporated reference with the
  [edition inventory](audit/building-editions.csv). Track unsupported branches
  and evidence that requires inspection. A passing synthetic example cannot
  establish that the underlying provision is completely covered.

## 4. Establish which edition applied

- [ ] **T1 · Session evidence.** Check [two chapter headings](audit/session-issues.csv)
  in 2009 chapter 91 and 2007 chapter 843. Review [26 commencement flags](audit/commencement-gaps.csv)
  against section-specific clauses, votes, referenda, court orders and
  transition provisions. Link evidence to the [session chapter](audit/session-chapters.csv).
- [ ] **T2 · Consolidation.** Starting with 2025 ORS, trace later enactments
  via [amendments](audit/amendments.csv), [timelines](audit/ors-timeline.csv),
  [numbering paths](audit/ors-numbering.csv) and [historical sections](audit/historical-sections.csv).
  Preserve competing branches, reused numbers, repeals and delayed operation.
  Keep enactment, effective, operative and sunset dates distinct.
- [ ] **T3 · Local and agency versions.** Reconcile ordinance dispositions,
  charter votes, zoning changes and filings with compiled editions. Keep
  original text alongside each change. Test the day before, day of and day
  after a change and an unresolved-date case. Record which questions remain
  undecidable for a requested date.

## 5. Resolve and report citations

- [ ] **C1 · First offline investigation.** Filter [expansion-unmatched.csv](audit/expansion-unmatched.csv)
  by `city = Mount Angel`. Join the [crosswalk](audit/mount-angel-crosswalk.csv)
  on document and offset. Check the 213 matches against the [prior table](tools/mount-angel-1993.csv)
  and [ordinance history](audit/mount-angel-ordinances.csv), including ranges
  and repeals. Use the [triage](audit/triage-unmatched.csv) and
  [specific leads](audit/followup.md#mount-angel) for the three remaining cases.

  | Printed target | Document in [the city source](Metro/Expansion/Sources/mount-angel.jsonl) | Offset |
  | --- | --- | ---: |
  | 92.06 | Expansion 1b0f6b63b1ebb2e4 | 2927 |
  | 1-13 | Expansion 2250f3b9d49a8b00 | 1044 |
  | 33.33 | Expansion fdf197e31340f7df | 66 |

- [ ] **C2 · Review the highest-impact findings.** Start with the [seven-item memo](audit/README.md),
  [priority occurrences](audit/priority.csv), [local priorities](audit/local-priority.csv)
  and [9,731 findings](audit/findings.csv). For PCC 29.60.070 B.1 and B.2,
  check the printed `22.20.030` against the signed ordinance and amendments.
  Keep the definitions, appeals and other candidate numbers distinct.
  Preserve the printed reference until the intended procedure is established.
- [ ] **C3 · Work the entire backlog.** Keep these datasets separate. Counts
  are occurrences or findings and may overlap.

  | Queue | Starting count | Review method |
  | --- | ---: | --- |
  | [Core unmatched](audit/unmatched.csv) | 179,074 | Separate 177,366 detections and 1,708 upstream findings. Check [numbering leads](audit/citation-leads.csv), [PDF leads](audit/publication-leads.csv) and [234 Irrigon additions](audit/new-unmatched-v0.6.0.csv). |
  | [Expansion unmatched](audit/expansion-unmatched.csv) | 5,768 | Check missing text, historical numbers, external authorities and OCR against [candidate ranges](audit/expansion-sections.csv). |
  | [Expansion ambiguous](audit/expansion-ambiguous.csv) | 7,822 | Compare all candidate documents, chapters, dates and offsets. Preserve repeated numbers. |
  | [LOCUS unmatched](supplements/locus/unmatched.csv) | 8,144 | Use the separate [LOCUS leads](supplements/locus/review/citation-leads.csv) and confirm against the official edition. |

- [ ] **C4 · Keep an evidence trail.** Store reviewed dispositions alongside
  raw exports, keyed by dataset, book or place, source document, offset,
  printed target and edition. Include the excerpt, candidate, evidence URL,
  page, reviewer and date. Classify valid, historical, extraction gap,
  false positive, ambiguous, unresolved or possible drafting defect. Reopen
  when source hashes change. Fix extraction in the importer and add a test.
- [ ] **C5 · Prepare a government-facing memo** only for independently
  corroborated issues. Identify the responsible office, reproduce the
  exact published passage, describe what failed to resolve and ask a precise
  question. Label suggested replacements as hypotheses. Get approval before
  sending and record responses, corrections and follow-up dates.

## 6. Validate the consuming project

- [ ] **D1 · Pin inputs.** Record the consumer revision, Oregon Lean commit,
  Lean toolchain, data hashes and index schema. Rebuild the SQLite index
  for this checkout. The core release used schema 2 and the expansion uses 3.
  Confirm [source and attribution terms](LICENSING.md) before distributing
  embedded materials, especially LOCUS.
- [ ] **D2 · Test parity.** Compare Lean lookup with the [JSON API](API.md)
  using [one example per supplemental city](tools/expansion-examples.csv)
  and real consumer cases. Cover duplicate numbers, a city and county with
  the same name, missing bodies, charter scope, historical-only collections,
  Unicode offsets, multiple editions and missing dates.
- [ ] **D3 · Test the full user decision.** Verify source links, excerpts,
  dates, unknown results and assumptions survive the consuming application.
  Add a regression for each correction. Document any unavailable consumer
  repository or fixture in the log and keep the local tests runnable.

## 7. Refresh, reproduce and release

- [ ] **R1 · Inspect [monitor results](.github/workflows/monitor.yml) and
  [weekly refresh artifacts](.github/workflows/refresh.yml).** Triage failures,
  redirects, edition changes and removed text. Review candidate patches
  before promotion. Track other publishers, municipal supplements, maps,
  court material and agency filings outside the automated refresh.
- [ ] **R2 · Verify a clean rebuild.** Follow [rebuild order](tools/README.md)
  and the [verification workflow](.github/workflows/verify.yml). Compare
  regenerated audits and [snapshot checksums](audit/snapshot.json). Explain
  added and removed occurrences, schema changes and new jurisdiction counts.
  Check that an ordinary clone can reproduce normalized indexes without
  private browser state. Document any capture step that still needs local inputs.
- [ ] **R3 · Prepare the next release.** Review [licensing](LICENSING.md),
  version, [changelog](CHANGELOG.md), README, API examples and this checklist.
  Package with `python tools/package.py` and `python tools/locus.py --archive`
  in a clean staging checkout. Check the generated SHA-256 files, unpack
  and rerun the documented smoke tests. Keep publication and tagging separate
  from preparing the candidate. After an authorized release, verify downloaded
  artifacts and record the commit and checksums.

## Before handing off

Run from the repository root after [environment setup](README.md#verify-or-rebuild).
For data changes, run the corresponding generators **before** these checks.
The index command writes the local database to `.sources/law.sqlite`.

```sh
python tools/expansion.py --check
python tools/recovery.py --check
python tools/local_todo.py --check
python tools/edition.py --check
python tools/triage.py --check
python tools/followup.py --check
python tools/verify.py
lake build
lake env lean --run tools/Check.lean --all
lake env lean --run tools/CheckReview.lean
lake env lean --run tools/CheckPublishers.lean
lake env lean --run tools/CheckExpansion.lean
lake env lean --run supplements/locus/Check.lean
python tools/index_law.py
python -m unittest discover -s tools -p 'test_*.py'
git diff --check
git status --short
```

The baseline combined check covers **901 books and 448,214 records**. Add
the totals from [recovery.csv](audit/recovery.csv) for the current checkout. LOCUS
has a separate 42,106 records. If counts change, explain the difference and
update affected fixtures. Passing checks establish consistency within the
encoded scope. Independent source, date and interpretation review remains open.

## Handoff log

Append a row or link a longer review. Include the exact next record even if
the work is blocked. Record failed checks and checks you could not run.

| Date and reviewer | Task ID, scope and revision | Evidence and result | Checks, blocker and next action |
| --- | --- | --- | --- |
| 2026-12-13 · Codex | L1–L3 · [845c1e3](https://github.com/browniefed/oregon-lean/commit/845c1e3f3cb9e0f5bc927eb129771c5473366dd2) | [Last 29 cities](audit/expansion-handoff.csv) yielded six partial and 14 historical-only collections. Nine still need a first code source. | Combined Lean check passed. Start C1 at Mount Angel 92.06 or L3 at Hillsboro. |
| 2026-12-13 · Codex | L3, C1, A3, T2, R1 · baseline 6956571 | [Six automated passes](audit/followup.md) with reproducible queues and new Lean examples. | Review Mount Angel Ordinance 717 and the [outstanding publisher IDs](audit/recovery-pending.csv). |
| 2026-12-28 · Codex | B1 · d9b171f | [Building pilot](Oregon/Building/README.md) and [StructLean](vendor/structlean/OREGON.md) | Targeted Lean, IFC and API checks. Next B2, final 2026 NEC table and independent review. |
