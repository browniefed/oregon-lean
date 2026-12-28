<img src="assets/icon.svg" width="64" height="64" alt="">

# Oregon Lean

Oregon Lean is a Lean 4 library and a searchable offline collection of Oregon
statutes, rules, local codes and related publications. It includes executable
checks for selected questions about housing, zoning and other topics.

[Download v0.6.0](https://github.com/browniefed/oregon-lean/releases/tag/v0.6.0) ·
[Use the JSON API](API.md#quick-start) · [Import in Lean](#use-from-another-project) ·
[Run the checks](#verify-or-rebuild) · [Project TODO and handoff](TODO.md)

## Building checks and IFC

[Run the experimental pilot](Oregon/Building/README.md) for individual
electrical, mechanical, plumbing, accessibility, fire, energy, residential and
structural checks. Use [`--qualitative`](Oregon/Building/README.md#sharing-findings-without-sharing-the-source-book)
to share a cited issue and suggested fix without measurements or numerical
limits. The [API](API.md#building-checks) offers both report formats and
the [StructLean graph](vendor/structlean/OREGON.md). The
[register](audit/building-checks.csv) records sources and remaining gaps.

## Coverage as of December 14, 2026

**Use the current branch and rebuild downstream indexes.** The
[city identity audit](audit/city-identity.md) matches all 241 incorporated
places to Oregon city profiles and Census identifiers. We removed a Dallas,
Texas publication from The Dalles, replaced a duplicate Shady Cove book
with Cove's own documents and moved six county publications to Baker County.
The earlier Lakeside and Pendleton corrections are also included. The
[current core](audit/coverage.md) contains **416,884 records in 801 books**.
See [the evidence for each city](audit/city-identity.csv) for limits.

[Sisters, Oregon](audit/sisters.md) now has 1,160 records from the city-linked
charter, municipal code and development code. The [section register](audit/sisters-sections.csv)
includes links to figures. Review [unmatched Sisters citations](audit/sisters-unmatched.csv)
separately from the city identity check.

| Collection | Current checkout |
| --- | --- |
| [Core snapshot](audit/coverage.md) | 416,884 records in 801 books. Records include links, headings, historical notes and multiple editions. |
| [Local jurisdictions](audit/jurisdictions.csv) | All 241 cities and 36 counties have lookup scopes. Dedicated code text is available for 132 cities and 32 counties, sometimes only in part. |
| [Municipal PDFs](audit/publication-sections.csv) | 10,064 candidate section ranges from 50 cities and two counties. Check the original pages for boundaries, tables and OCR errors. |
| [LOCUS supplement](supplements/locus/README.md) | 42,106 records for 29 cities and three counties. This separately licensed collection overlaps the core. |

**After v0.6.0** the [100-city expansion](audit/expansion.md) added 32,472
entries to standard Lean lookup and offline search. The [combined city inventory](audit/city-code-coverage.csv)
lists a book for 232 of Oregon’s 241 cities. The supplement includes seven
compilations, 75 partial collections, 17 historical collections and one charter.
The [handoff for the last 29 cities](audit/expansion-handoff.csv) starts with the
[nine still missing](audit/expansion-remaining.csv) and identifies where to look
next for each city. Review [unmatched](audit/expansion-unmatched.csv) and
[ambiguous citations](audit/expansion-ambiguous.csv) separately.

**Latest verification pass.** [Read the results and remaining work](audit/followup.md).
The publisher books now supply text for **10,405 of 10,669** corrected
missing bodies in 16 cities, including all 507 Hillsboro gaps. See [recovery by city](audit/recovery.csv),
[unmatched references from this text](audit/recovered-unmatched.csv) and
[items for a reviewer](audit/intervention.csv). The API also supports
[citation triage](API.md#citation-triage), [printed ORS alternatives](API.md#printed-ors-alternatives),
[rental and permit checks](API.md#rental-and-permit-checks) and the
[Fuller Road connection test](API.md#fuller-road-connections).

**A successful build verifies the encoded claims under their stated assumptions.**
It cannot establish that the source collection is complete or that a particular
version governs a case. The [snapshot manifest](audit/snapshot.json) identifies
the release, index schema and checksums for the main review files.

For a first review, read the [staff memo](audit/README.md) on seven specific
citations. For a particular place, start with the [local source guide](audit/local.md)
and the [city](audit/cities.csv) or [county](audit/counties.csv) inventory.
Examples include [Clackamas fee references](audit/clackamas-fees.csv) and
[Lebanon interpretation decisions](API.md#lebanon-interpretation-decisions).

## Licensing

Original software is available under the [MIT License](LICENSE).
The bundled LOCUS data uses [CC BY-NC 4.0](supplements/locus/LICENSE-CC-BY-NC-4.0.txt)
and requires attribution and noncommercial use. Other source materials retain
their own terms. Read the [licensing and attribution guide](LICENSING.md)
before redistributing data or binaries that embed it.

## What the library checks

* **Published text.** Each book contains typed records with exact-key
  lookup, a URL and normalized text. Records include headings, tables of
  contents, links, historical notes and multiple versions.
* **Structure.** The pinned [lean-us-law Oregon modules](vendor/lean-us-law/README.md)
  include 114,207 provisions and 265,433 rule encodings according to the
  [upstream summary](vendor/lean-us-law/results/states/or/summary.json).
  We add [missing identifiers](Oregon/Supplement.lean) and municipal
  [Portland](Portland/Structure.lean) and [regional](Metro/Sections.lean)
  declarations using the same `UsLaw.Sec` type. Local statuses are
  `.unknown`. A path can exist without a conclusion about legal effect.
* **Executable interpretations.** Handwritten proofs cover selected
  Oregon deposit deadlines, [rent increases](Oregon/Rent.lean), ADUs,
  [dated rules and conflict checks](Oregon/Review.lean), Portland relocation
  assistance, parking, [residential site standards](Portland/Title33/Development.lean)
  and [triplex and fourplex checks](API.md#portland-infill). The optional
  [parcel lookup](API.md#live-map-evidence) checks Portland boundary and zoning
  containment and links map symbols to chapters for review.
  The upstream proofs check structural properties of an extraction.
  Most laws still need substantive modeling and legal review.

## Use from another project

Use the Lean version in [lean-toolchain](lean-toolchain). The Lake package
name remains `portland` for existing consumers. For a sibling checkout named
`oregon-lean`, add the following to your project's `lakefile.toml` and run
`lake update portland`.

```toml
[[require]]
name = "portland"
path = "../oregon-lean"
```

```lean
import Metro
import Portland

#eval (Oregon.lookup "ORS 90.300").map (·.map (·.heading))
#eval (Oregon.lookup "OAR 101-001-0000" .october2026).map (·.size)
#eval (Metro.lookup (.city "happy-valley") "1.04.010").map (·.map (·.source))
#eval (Metro.lookup (.county "clackamas") "1.01.090").map (·.size)
#eval Portland.Corpus.checkReference "PCC 29.60.070" "22.20.030" "PCC 22.20.030"
#eval Oregon.Deposits.deadline (.ordinary (some 10) (some 12))
example : Portland.Structure.Code.T29.«s29.60.070».has "B/1" = true := by decide
```

`Metro.lookup` selects exactly one jurisdiction. Unknown jurisdictions
return an error and absent keys return an empty array. Portland retains
its `PCC` and `Charter` prefixes. Other cities use local printed numbers.
For example, `1.01.010` in Beaverton and Hillsboro gives different text.
A municipal lookup does not decide whether a county ordinance also applies.
Use [the catalogue](Metro/Catalog.lean) for registered slugs. Read the record's `kind`
before using its text. A `missing_body` entry can return a heading or filing
pointer alone. A separate `publisher_match` or `publisher_capture` can now
supply text for that key. Retain both records and check the edition.
`section_candidate` entries are derived from PDF headings.

For the [100 additional city books](audit/expansion.md), use
`Metro.lookup (.city "ashland") "1.04.010"`. The broader candidate index at
`Metro.Expansion.lookup` also returns source document IDs and offsets.
Check the record kind, edition and section boundaries before relying on the text.

The default build includes the separately named LOCUS library. Use its
[collection manifest](supplements/locus/collection.json) to check available places.
The core lookups keep their existing source scope.

```lean
import LocusOR
#eval (LocusOR.lookup (.city "salem") "1.010").map (·.map (·.heading))
```

For lighter imports use `import Oregon.Deposits`, `import Portland.Corpus.CityCode`
or `import States.OR.Rules.Code.T90.N0`. Use `import Oregon` for statewide
books. The compatibility function `Portland.Corpus.lookup` searches Portland
and Oregon together. `Oregon.lookup` defaults to the official January rule
compilation. An October lookup selects the separate secondary snapshot.
The [court archive](Portland/Corpus/CourtArchive.lean) can also be imported separately.

Other languages can stream the UTF-8 JSON Lines in [Portland/Corpus](Portland/Corpus).
Each line has `citation`, `heading`, `source`, `text` and `kind`. Each book's
manifest records the ordered chunks, counts and SHA-256 digests. The book,
chunk and one-based line identify a row. The compiled library needs no
network connection or download cache.

## Local law and zoning

```lean
import Metro

#eval Metro.findHeadings (.city "gold-hill") "zoning" 5
#eval (Metro.lookup (.city "eugene") "9.0500").map (·.map (·.heading))
#eval (Metro.lookup (.city "stayton") "1.04.210").map (·.map (·.kind))
#eval (Oregon.lookup "Planning Goal 10").map (·.map (·.heading))
#eval Oregon.Zoning.lookup (.city "portland") "CE"
#eval Oregon.MiddleHousing.threshold (.city 2500 false false)
#eval (Oregon.planningGuidance.lookup "DLCD Small cities").map (·.size)
#eval Metro.planningLeads (.city "granite")
```

[MiddleHousing.lean](Oregon/MiddleHousing.lean) models the residential land
definition and population thresholds in the [2025 ORS 197A.420](https://www.oregonlegislature.gov/bills_laws/ors/ors197A.html).
It checks boundary cases and proves conditions for the non-Metro duplex
threshold and exclusions from the land definition. The caller supplies
the statutory facts, including special treatment under subsection (1)(b).
Check implementation dates, exceptions, extensions, later amendments and
local rules separately. The GIS classifications do not decide eligibility.

The [municipal sources](audit/city-sources.csv), [historical planning index](audit/planning-documents.csv)
and [transportation plans](audit/transportation.csv) supply document keys.
The [zoning table](audit/zoning.csv) identifies each publisher's labels.
Use the [source guide](audit/local.md) to interpret missing text, duplicate
keys, OCR quality, historical materials and plan status. The API supports
[municipal evidence comparisons](API.md#municipal-review), [PDF section
lookups](API.md#local-coverage-and-municipal-pdfs) and [county parcel
queries](API.md#oregon-county-parcels).

## Additional authorities

```lean
import Metro

#eval (Oregon.decisions.lookup "360 Or 1").map (·.map (·.source))
#eval (Metro.lookup .federal "24 CFR 100.50").map (·.map (·.heading))
#eval (Metro.lookup (.district "trimet") "TriMet Chapter 1").map (·.size)
#eval Oregon.Rent.published 2026 none
#eval Portland.Development.density "R5" 10000 2 true (some false)
```

* The [county survey](audit/county-sources.csv) lists retrieved and excluded
  sources. Review the [county guide](audit/local.md#county-publications) before
  relying on a county book. [Agency and district documents](audit/authorities.csv)
  include selected [BCD materials](https://www.oregon.gov/bcd/codes-stand/Pages/adopted-codes.aspx),
  [Metro plans and rules](https://www.oregonmetro.gov/metro-code),
  [TriMet code](https://www.trimet.org/about/code.htm) and
  [Clean Water Services standards](https://cleanwaterservices.org/development/dnc/view-the-standards/).
  Some incorporated standards and the full Metro Code are outside this snapshot.
* The [historical case register](audit/opinions.csv) tracks the Oregon and
  Oregon Appeals reporters from the [Caselaw Access Project](https://lil.law.harvard.edu/our-work/caselaw-access-project/).
  [Land use decisions](https://www.oregon.gov/luba/Pages/Final-Opinions.aspx)
  cover the 2000–2026 directories, including orders and unpublished material.
  The [Oregon Judicial Department listings](https://www.courts.oregon.gov/publications/sc/Pages/default.aspx)
  are separate metadata records. Check the original court, history, opinion,
  subsequent treatment and precedential status.
* Federal coverage includes selected [Title 42 sections](https://uscode.house.gov/us/usc/t42/s3604/)
  and section records from five volumes of [2025 Title 24 CFR](https://www.govinfo.gov/app/collection/cfr/2025/title24).
  The XML reader keeps reserved numbers and nested revisions, and can omit
  standalone appendices or lose formatting. Confirm the controlling edition.

## Publications and limits

| Material | Source and scope |
| --- | --- |
| State statutes | [2025 ORS](https://www.oregonlegislature.gov/bills_laws/Pages/ORS.aspx), 689 chapter files checked against the 19 volume totals. Includes former provisions and repeated versions |
| Constitution and procedure | [Oregon Constitution](https://www.oregonlegislature.gov/bills_laws/Pages/OrConst.aspx), [Admission Acts](https://www.oregonlegislature.gov/bills_laws/Pages/OreConstAdmission.aspx) and [ORCP](https://www.oregonlegislature.gov/bills_laws/Pages/orcp.aspx) |
| Session laws | [Oregon Laws](https://www.oregonlegislature.gov/bills_laws/Pages/Oregon-Laws.aspx) indexed by [session](audit/sessions.csv) and [chapter](audit/session-chapters.csv). Two 2025 special-session enrolled bills are retained separately |
| Agency rules | [January 5, 2026 compilation](https://secure.sos.state.or.us/oard/displayCompilation.action?compRsn=143) with 40,587 rule records and [October 25, 2026 secondary snapshot](https://huggingface.co/datasets/tocqueville-civic-library/tocqueville/tree/53aa5868e37f7d201602c5ed3776ca427ab608c3/laws/sqlite) with 40,824 rule records. See [edition differences](audit/rule-editions.csv) |
| Other statewide publications | [Governor's executive orders](https://www.oregon.gov/gov/Pages/executive-orders.aspx) and [Judicial Department rules](https://www.courts.oregon.gov/rules/Pages/default.aspx). CourtRules selects 2026 compilations. CourtArchive includes orders, proposals, forms, historic versions and administrative documents with no presumption of authority |
| Portland | [City Code](https://www.portland.gov/code) with 3,120 numbered HTML sections, [Charter](https://www.portland.gov/charter) with 297 sections and [Title 33](https://www.portland.gov/code/33) with 185 chapter PDFs across 179 chapter numbers. The [policy collection](https://www.portland.gov/policies) includes a 1,518-link directory and separately collected pages and documents |
| Regional official sources | [Clackamas County](https://www.clackamas.us/code), including [zoning](https://www.clackamas.us/planning/zdo) and linked plan materials, and the [Gresham Revised Code](https://www.greshamoregon.gov/government/city-codes-and-policies/gresham-revised-code/) |
| Additional municipal snapshots | [Code index](audit/city-code-index.csv) and [source gaps](audit/city-code-gaps.csv) for other Oregon cities |
| Regional secondary sources | [American Municipal Law](https://huggingface.co/datasets/endomorphosis/american_municipal_law/tree/dfc6ba0b3f5c7aa556a8f7888e7471674ecbceda) partitions for Beaverton, Happy Valley, Hillsboro, Cornelius, Fairview, Forest Grove, Gladstone, Lake Oswego, Milwaukie, Oregon City, Sherwood, Tigard, Troutdale, Tualatin, West Linn and Wilsonville |

The [municipal index](audit/municipal-index.csv) gives the original document
ID, GNIS place identifier and dataset update date when supplied. Dates are
dataset metadata. Verify enactment and effective dates separately. Secondary
links are locators assembled from the publisher and document IDs. Some
publishers restricted direct downloads. The 507 Hillsboro headings without body text in
the core now have [matching publisher records](Metro/Recovered/Hillsboro.jsonl). Review the [municipal gaps](audit/municipal-gaps.csv)
and consult [Hillsboro](https://www.hillsboro-oregon.gov/our-city/city-code-charter),
[Happy Valley](https://www.happyvalleyor.gov/city-hall/municipal-code/) or
[Beaverton](https://www.beavertonoregon.gov/city-charter-city-code) before relying on a provision.
The source dataset's license field says `other`. Review its terms before
redistribution. The CC0 dedication in the vendor directory applies to
that project. The October rules use the Tocqueville Project's CC0 law data.

The 2025 ORS is **not consolidated with subsequent enactments**. Check
later amendments, referenda, effective dates and the [live OAR](https://secure.sos.state.or.us/oard/ruleSearch.action).
The live rules service declined bulk collection. This snapshot cannot
establish the law in force on a given date. It does not cover all historical
session laws, case law, agency filings, local enactments, incorporated
standards or policy attachments. Printed maps, scanned pages, tables,
deletions, footnotes and boundaries can be lost during extraction or OCR.

## Municipal publisher checks

The [December 13 publisher review](audit/publisher-review.md) records the
browser checks for 241 cities, section-level evidence and remaining work.
It includes [access results](audit/city-access.csv), [221 exceptions](audit/publisher-exceptions.csv)
and [801 LOCUS text differences](supplements/locus/review/publisher-differences.csv).
These checks supplement v0.6.0. See the [new observations](audit/exception-review.csv) for each exception.

## Remaining verification work

Start with the [project TODO](TODO.md) for priorities, instructions and completion
criteria. Filter the [local task list](audit/local-todo.csv) by `place` or
`task` for one starting point per city and county.

Verify one **jurisdiction, provision and date** at a time. Record the source
URL, edition, page or section, relevant dates, reviewer and conclusion. Keep
unresolved questions with the evidence needed to answer them. The
[seven-workstream report](audit/progress.md) tracks what each tool already covers.

- [ ] **1. Complete and check the source text.** Use the [jurisdiction queue](audit/jurisdiction-review.csv)
  to review the [100 supplemental collections](audit/expansion.md#verification-queue),
  obtain codes for the [other nine cities](audit/expansion-remaining.csv) and
  address Deschutes, Douglas, Harney and Polk counties. Use the [Playwright city survey](tools/README.md#review-city-sites-with-playwright)
  to review sites that request human verification. Compare the [10,669 missing-body records](supplements/locus/review/README.md)
  with official editions, starting with the [edition alerts](supplements/locus/review/edition-alerts.csv).
  Retrieve [Irrigon Title 3](audit/irrigon-titles.csv) and compare Title 10
  against the PDF. Check scanned pages, tables, attachments and incorporated
  standards before accepting extracted text.
- [ ] **2. Verify parcel zoning.** Check the legal lot, governing jurisdiction
  and map edition for the relevant date. Resolve [ambiguous designations](audit/portland-map-review.csv),
  split lots, overlays, plan districts and exceptions. Compare the result
  with the local authority's map and decision. Use [`parcelCounties`](API.md#oregon-county-parcels)
  to check live coverage. Obtain local records where the service has gaps.
- [ ] **3. Verify legal authority and the Lean model.** Trace each modeled
  condition, exception and assumption to its controlling text. Check delegation,
  preemption, cross-references and later court treatment. For unmodeled provisions,
  encode the rule and prove the intended property. Test boundary cases, conflicts
  and unknown facts with the [authority checks](API.md#authority-and-constraints).
- [ ] **4. Establish which version applied.** Start with the [26 flagged chapters](audit/commencement-gaps.csv).
  Follow the [statute timeline](API.md#statute-timelines-and-citation-review) and [numbering history](audit/ors-numbering.csv)
  through amendments, repeals and referenda. Check section-specific effective
  and operative dates, transition clauses and local enactments. Preserve the
  original and amended text separately.
- [ ] **5. Resolve citation findings.** Triage the [prioritized findings](audit/findings.csv)
  against the [core unmatched export](audit/unmatched.csv) and [separate LOCUS export](supplements/locus/unmatched.csv).
  Compare [numbering and edition leads](audit/citation-leads.csv) and
  [local PDF matches](audit/publication-leads.csv) with the original passage.
  Classify each as a valid reference, extraction gap, possible drafting defect
  or unresolved question. Confirm the responsible office before reporting a defect.
- [ ] **6. Validate downstream results.** Pin the release and rebuild the
  search index. Compare Lean and [JSON](API.md) results for the same examples
  in the consuming project. Include duplicate numbers, missing text, different
  jurisdictions and dates on both sides of a change. Add a regression test
  for each correction and check [redistribution terms](LICENSING.md).
- [ ] **7. Recheck each release.** Review [publisher changes](.github/workflows/monitor.yml),
  failed downloads and the [weekly staged updates](.github/workflows/refresh.yml).
  Check sources outside the automated refresh separately. Regenerate the audit
  and explain added or removed findings, starting with the [234 additions in v0.6.0](audit/new-unmatched-v0.6.0.csv).
  Run the [checks below](#verify-or-rebuild) and verify the release archive against its published SHA-256.

**When to mark a result verified.** Another reviewer should be able to locate
the same authoritative text, reproduce the applicable version and explain why
the rule and its exceptions give the recorded result. State the scope and date
of that conclusion. Reopen it when the source, map, facts or model change.

## Verify or rebuild

Run these commands from the repository root with [Elan](https://lean-lang.org/install/manual/)
and the [pinned Lean toolchain](lean-toolchain). The default build checks
the library and examples. The next commands decode the core and LOCUS
records and check the municipal review and publisher indexes.

```sh
lake build
lake env lean --run tools/Check.lean --all
lake env lean --run tools/CheckReview.lean
lake env lean --run tools/CheckPublishers.lean
python tools/expansion.py --check
python tools/recovery.py --check
python tools/local_todo.py --check
python tools/edition.py --check
python tools/triage.py --check
python tools/followup.py --check
lake env lean --run tools/CheckExpansion.lean
lake env lean --run supplements/locus/Check.lean
```

The core and expansion supply 901 books with 448,214 records. The combined
check also reads the [recovered books](audit/recovery.csv) for a total of
917 books and 459,762 records. The current municipal review checks 10,663 distinct keys.
For v0.6.0, expect 802 core books with 417,329 records, 10,679 distinct
municipal review keys covering 10,685 missing entries, and 42,106 LOCUS
records. To check the complete vendored Oregon modules as well, run
`lake build States.OR States.OR.Rules States.OR.Faults`.

Use Python 3.12 to match the [release workflow](.github/workflows/verify.yml).
The following checks validate the audit against the packaged sources, rebuild
the local SQLite index and run the offline API tests. Rebuild the index after
upgrading to the city supplement, adding recovered text or changing the snapshot.

```sh
python3 -m venv .venv
source .venv/bin/activate
python -m pip install -r tools/requirements.txt
python tools/verify.py
python tools/index_law.py
python -m unittest discover -s tools -p 'test_*.py'
```

The v0.6.0 verifier checks 177,796 core review rows. Each row is an occurrence
or an upstream finding. Several rows can concern the same provision.

For an independent rebuild, follow the [rebuild guide](tools/README.md)
in a clean checkout. Compare the regenerated tables with the committed
edition before accepting any differences.

### Trace one unresolved citation

After building the index, run this query from the repository root.

```sh
python tools/law.py '{"action":"citationReview","book":"CityCode","target":"PCC 22.20.030"}'
```

In v0.6.0 the query returns two occurrences, both from PCC 29.60.070.
The [review memo](audit/README.md#1-appeals-from-orders-to-vacate) identifies
the passages and a possible alternative to investigate. The check establishes
that the snapshot lacks a matching section. Confirm the intended reference
against the signed enactment and subsequent amendments before suggesting a
correction.

## Oregon deposit deadlines

[ORS 90.300(12)–(15)](https://www.oregonlegislature.gov/bills_laws/ors/ors090.html)
is modeled in [Deposits.lean](Oregon/Deposits.lean). For an ordinary tenancy,
termination on day 10 and delivery of possession on day 12 give day 43
as the modeled deadline for a required accounting or refund. Both dates
are needed. The separate qualifying abandonment branch uses the earliest
supplied qualifying event. The caller supplies all relevant events and
determines legal eligibility. The function does not evaluate deductions,
service methods, mailing rules, damages or factual disputes.

## Housing and rentals

Under [PCC §30.01.085 C and G](https://www.portland.gov/code/30/01/085), a
rent increase of **10% or more** over a rolling 12-month period meets the
percentage test. The tenant has 45 calendar days from receipt of the increase
notice to provide a written request. The landlord's 31-calendar-day payment
clock starts on receipt of that request.

[Relocation.lean](Portland/Title30/Relocation.lean) uses exact cents. For a
covered, nonexempt one-bedroom apartment, a change from $1,500 to $1,650
and a written request on day 45 yield a scheduled payment of $3,300.
Leasing just one bedroom in a shared dwelling instead yields $2,900.

The caller supplies the established baseline, new rent and elapsed days
(day zero is the triggering event). The model assumes a covered notice,
no applicable [exemption](https://www.portland.gov/phb/rental-services/renter-relocation-assistance),
and no prior retained assistance for this tenancy and unit. It does not
determine whether an increase is lawful, calculate service dates, or cover
termination, repayment or state rent limits. An absent result only means
the modeled conditions for scheduling payment have not been met.

As of December 12, 2026, this model uses the published code. Recheck the
[threshold proposal](https://www.portland.gov/council/documents/ordinance/relo)
and [payment proposal](https://www.portland.gov/council/documents/ordinance/reloinflation)
before applying it to later events.

## Try it

Use [Elan](https://lean-lang.org/install/manual/) and run these commands in the
project directory. If Elan is installed in your home directory and Lake is
missing from your shell, run `source "$HOME/.elan/env"` first.

```sh
lake build
lake env lean Examples.lean
```

The default build checks the library, proofs and [examples](Examples.lean).
The second command rechecks the examples directly.

To print the example, add the following inside `namespace Examples.Housing`.

```lean
#eval scheduledPayment exactTen (some 45) .oneBedroom
```

## Prior work reviewed December 12, 2026

A search of public GitHub repositories, READMEs and web results for Portland,
Lean, landlord–tenant law and the relevant code numbers found no matching
Portland Title 30 Lean implementation. This search cannot establish uniqueness.

* [lean-us-law](https://github.com/lexifina/lean-us-law) encodes Oregon law.
  Its [ORS 90.300 coverage](https://github.com/lexifina/lean-us-law/blob/main/States/OR/Rules/Code/T90/N0.lean#L666)
  records duties and references for security deposits. Portland's city
  provisions are a separate layer.
* [NYC apartment law in Lean](https://github.com/jkuncheria/nyc-apartment-law-lean)
  models housing conditions as executable predicates and proves boundary cases.
  [Montréal's municipal audit](https://github.com/hristovassilev/lean-montreal-law)
  also connects selected proofs to the underlying bylaws.
* [PDX Benefits Navigator's program data](https://github.com/NathanPickard/pdx-benefits-navigator/blob/8d538128e67ef2d14585525ea347d34b2e345210/data/programs.json#L133-L169)
  lists a strict increase above 10% and a 45-day payment window. Read literally,
  those fields miss exactly 10% and accept payments on days 32 through 45.
  The proofs `strict_misses_iff` and `payment_window_difference` check those
  differences against our reading of subsection C. This comparison concerns
  the published data fields only. We did not test the app's runtime behavior.

## Earlier parking study

The question is whether a passenger pickup lasting exactly 30 seconds counts as
parking in a no-parking zone.

The [parking definition](https://www.portland.gov/code/16/90/235) excludes a
temporary passenger transfer lasting **less than 30 seconds**. The
[no-parking zone rule](https://www.portland.gov/code/16/20/210) bans parking
and allows passenger stops lasting **at most 30 seconds**.
[§16.90.001](https://www.portland.gov/code/16/90/001) says context can change
how a definition applies.

In [Zones.lean](Portland/Title16/Zones.lean), `independentBan` applies both
restrictions independently. `specificAllowance` treats the passenger provision
as an exception to the parking ban. The theorem `readings_differ_iff` proves
that **exactly 30 seconds of passenger transfer is the only disagreement**
across the modeled cases. Neither reading is asserted to be the City's
interpretation.

Edit a `#guard` to test an
expected result, or add this line inside `namespace Examples` to print one.

```lean
#eval findings .inclusive ordinary [.hydrant 108, .inCrosswalk]
```

This event flags C and Q, for a hydrant nine feet away and a crosswalk.
Replacing `ordinary` with `cab` leaves Q. The qualifying taxi exception
removes only C. An empty list means no supplied feature triggered this section.
Other city or state rules may still apply.

### Parking coverage

Official [Portland City Code](https://www.portland.gov/code) reviewed December 12,
2026. These links point to live text. Recheck them when updating the model.

* [§16.20.130 A–V](https://www.portland.gov/code/16/20/130) is in
  [Places.lean](Portland/Title16/Places.lean). Each `Feature` describes one
  circumstance. Supply every relevant feature, including separate nearby
  driveways or intersections. `findings` returns one clause per matching
  feature in input order. A specific direction under Title 16 or the need to
  avoid a traffic conflict clears the section. `crosswalk_survives` proves
  that without those exceptions, an included crosswalk always produces Q.
* [§16.20.210](https://www.portland.gov/code/16/20/210) and
  [§16.20.213](https://www.portland.gov/code/16/20/213) are separate zone
  checks in [Zones.lean](Portland/Title16/Zones.lean). Each returns `true`
  when that rule flags the event. Under the modeled
  [stop definition](https://www.portland.gov/code/16/90/345), even a brief
  voluntary passenger transfer triggers the no-stopping rule. The zone
  comparison covers voluntary halts and compliance with police directions,
  traffic signs or signals. It leaves other causes out of scope.

### Parking assumptions

* The caller determines whether a zone applies and whether an event counts as
  parking or stopping for the location check. Run every applicable check.
  The two modules do not automatically resolve conflicts between rules.
* Measurements are exact whole inches and milliseconds. Do not round across a
  threshold. For “within” in A, B, C and S, choose `.inclusive` or
  `.exclusive`. The theorem `hydrant_boundary_iff` isolates the difference
  at 120 inches when the taxi exception is absent.
* E uses local minutes from midnight, including 08:00 and excluding 18:00,
  with the ten-foot lateral endpoints included. J requires a clear adjacent
  lane plus either two-way visibility or warnings in both directions.
  S applies the designated-space exception to both rail tests.
* Facts such as obstructed sight lines, proper signs, written permission,
  whether a taxi lawfully occupies a zone, and classifications under other
  provisions are inputs. For example, see the City's
  [driveway definition](https://www.portland.gov/code/16/90/105) and
  [taxi zone rules](https://www.portland.gov/code/16/20/240). Missing features
  are skipped. Supply known facts only and check uncertain cases separately.

Lean verifies consequences of these definitions. It cannot establish that the
facts are accurate or settle a legal interpretation. The parking model omits other
city and state rules, enforcement practice and case law.
