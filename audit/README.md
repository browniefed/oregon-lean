# References for legislative review

**Portland and Oregon · December 13, 2026**
For the Portland Council Clerk, the responsible City bureaus and Oregon Legislative Counsel

Please check the seven source locations below against the signed enactments,
renumbering tables and later amendments. The referenced section numbers appear
in the published text but have no corresponding whole-section record in the
publication searched. A missing number can reflect an editorial issue, a
deliberate historical reference, publication timing or an extraction gap.
Suggested nearby provisions are leads for review. No replacement has been
applied to the text.

## Portland City Code

### 1. Appeals from orders to vacate

[§29.60.070 B.1 and B.2](https://www.portland.gov/code/29/60/070) directs
owners and tenants to **§22.20.030** for an appeal and uses the same citation
to describe when the hearing will be scheduled. The published
[Chapter 22.20](https://www.portland.gov/code/22/20) lists §22.20.010 on the
Civic Stadium agreement. Please confirm which procedure governs these
appeals. [§22.10.030](https://www.portland.gov/code/22/10/030) addresses
initiation of appeals and is a place to check. The linked
[§22.02.030](https://www.portland.gov/code/22/02/030) defines terms.
[§20.20.030](https://www.portland.gov/code/20/20/030) concerns golf privileges.
Neither number is what §29.60.070 actually prints. No correction is assumed.

### 2. Affordable homeownership price limit

[§30.01.095 F.2.b](https://www.portland.gov/code/30/01/095) relies on
**§3.102.090 D** for the sale price limit used for an exemption from system
development charges. Published [Chapter 3.102](https://www.portland.gov/code/3/102)
ends at §3.102.080. Please identify the applicable price-limit provision
and confirm the subsection letter. This affects the reader's ability to
determine which ownership units qualify.

### 3–4. Tow hearings

[§16.30.310 C](https://www.portland.gov/code/16/30/310) and
[§16.30.530 A](https://www.portland.gov/code/16/30/530) both cite
**§16.30.400**. The [chapter](https://www.portland.gov/code/16/30) lists
§16.30.410 for requesting a hearing and §16.30.420 for hearing procedure.
Please check the two references separately. One concerns a timely request
and the other a hearing that has already occurred.

## Oregon Revised Statutes, 2025 edition

### 5. Adoption filings and residence information

[ORS 109.287](https://www.oregonlegislature.gov/bills_laws/ors/ors109.html)
cites **ORS 107.767** in the paragraph about the child's prior residences.
[Chapter 107](https://www.oregonlegislature.gov/bills_laws/ors/ors107.html)
has no matching section in this edition. Compare ORS 109.767 in the source
chapter, which addresses residence information submitted to a court.

### 6. Electronics producer responsibility plans

[ORS 459A.321(2)](https://www.oregonlegislature.gov/bills_laws/ors/ors459a.html)
cites **ORS 359A.320** for receipt of a plan. The
[ORS index](https://www.oregonlegislature.gov/bills_laws/Pages/ORS.aspx)
has no chapter 359A in the collected set. Compare the plan requirements
in ORS 459A.320 immediately before the approval section.

### 7. Home energy assessor certification

[ORS 701.529(3)](https://www.oregonlegislature.gov/bills_laws/ors/ors701.html)
cites **ORS 703.532** for certification. The published
[Chapter 703](https://www.oregonlegislature.gov/bills_laws/ors/ors703.html)
has no corresponding section in the collected edition. Compare ORS 701.532,
which describes certification of home energy assessors.

## Clackamas County fee schedule

The Health Centers table in [Appendix A](https://www.clackamas.us/code/appendixa)
has an unusual run of **1,393 consecutive fee rows**. The authority column
for service 10060 cites §1.01.090. The next rows cite §1.01.091, §1.01.092
and so on in increasing order, with skips, through §1.01.1540 at TY588.
For example, the entry for G0009 cites §1.01.889.

In the published [Title 1 PDF](https://dochub.clackamas.us/documents/drupal/376075e4-0fec-41f1-b770-290db30b0eaf),
§1.01.090 addresses fees, charges and fines, and §1.01.100 addresses
codification. The chapter contains none of those 1,393 identifiers. See
[the row-by-row extract](clackamas-fees.csv) to compare each printed citation
with the adopted schedule. Please check whether a series was filled down
in the authority column during publication and identify the actual authority
for each row. The sequence alone establishes neither the cause nor whether
the charges themselves are authorized.

## Session-law heading review

The [session index](session-chapters.csv) and HTML titles identify two
chapters whose first body heading lacks the expected number. On
[2009 chapter 91](https://www.oregonlegislature.gov/bills_laws/lawsstatutes/2009orLaw0091.html)
the body proceeds to HB 2041. On
[2007 chapter 843](https://www.oregonlegislature.gov/bills_laws/lawsstatutes/2007orLaw0843.html)
the number 843 appears on a separate line after the act heading. Both texts
are retained under the index identifiers. See [extraction issues](session-issues.csv).

## Portland policy attachments

The [policy gaps](policy-gaps.csv) link each missing attachment to its
directory entry. Six documents returned HTTP 404 during collection, under
ENB-4.08, ENB-4.12, ENB-4.13, ENB-4.31, ENN-7.04 and HRAR-4.03. Please
check the link destinations and whether a replacement document is available.
A broken URL does not establish that a policy has been rescinded. The
[full log](portland-policies.csv) includes retrieved pages and first-level
city documents with extraction status.

## City review queue

[Local citations to state law](local-priority.csv) narrows the statewide
export to missing ORS, OAR and ORCP targets cited in municipal and county
sources, with the first occurrence per source key, URL and target. Historical
planning records are excluded. Review both the local source and the state
edition before proposing a correction.

One example to verify is Culver §16.12.030 in the [secondary code index](city-code-index.csv).
The archived text prints `ORS 92.000`. There is no matching whole section
in the imported [2025 chapter 92](https://www.oregonlegislature.gov/bills_laws/ors/ors092.html).
This could be shorthand for the chapter. Check the original ordinance and
the city's intended scope before treating this as a drafting problem.

The [local source guide](local.md) explains city coverage and the [additional
heading and body gaps](city-code-gaps.csv). The [ambiguous numbers](document-numbers.csv)
file preserves unmatched bare numbers from planning and municipal documents,
including likely dates, list numbers and internal headings. Each row has a
file, line and character offset. These are excluded from the citation totals.
A label such as “section” or “§” makes a local number a stronger candidate.
Some dates, internal headings or OCR artifacts can still enter the main
export. Neither file establishes a legal defect.

## Evidence and reproducibility

Start with [unmatched.csv](unmatched.csv) to check each occurrence, including
both appearances of 22.20.030. [Coverage](coverage.md) reports the current
counts. [Unmatched counts](unmatched-summary.json) separate detections here
from imported findings. [Priority](priority.csv) narrows the list to unmatched
whole-section pairs from Portland code, charter, zoning and ORS, excluding
PDF-only lookups. The [review table](review.csv) adds historical and duplicate
targets and keeps the first occurrence per source record and target.
[Summary](summary.json) also counts successful pairs.

To reproduce a local row, open the file and one-based line listed in the
CSV. Parse the JSON and read the `text` field at `record_offset`, a zero-based
character position. The value there should match `as_printed`. Compare the
context with the source URL and the applicable edition. An apostrophe before
a formula-like excerpt is spreadsheet escaping. For secondary municipal
records, consult the [document index](municipal-index.csv) for provenance.
A number missing from a partial archive says little about the live code.

The [scanner](../tools/audit.py) recognizes selected Oregon appellate citations, 24 CFR, 42 USC, PCC, Charter,
ORS, OAR and ORCP references, lists, bare rule numbers in rule publications,
and common printed local section formats. It uses local keys only within
their jurisdiction. OAR references are checked against January except within
the October snapshot. Sources marked as headings, links, historical,
missing-body or derived section records are skipped. PDF section references
are scanned in the parent chapters. Self-references are excluded. Ranges are
checked at named endpoints. Some references, including implicit sections,
relative subdivisions, other legal systems, abbreviated citations and
numbers broken across lines, fall outside these patterns.

| Category | Meaning |
|---|---|
| `reporter_no_match` | An Oregon or Oregon Appeals reporter citation lacks a text match. Check first pages, pinpoint citations and reporter coverage |
| `federal_no_match` | A 24 CFR or 42 USC citation lacks a text match. The federal collection is selective |
| `no_match` | No whole-section key found in the selected snapshot |
| `missing_body` | A heading or placeholder is present without substantive text |
| `other_edition_only` | The other OAR edition has an entry under this number |
| `administrative_history` | Unmatched reference after a rule history marker |
| `guidance_no_match` | Missing target in a DLCD model or guidance document |
| `archive_no_match` | Reference from an archival publication or executive order that could have used another edition |
| `zoning_chapter_only`, `chapter_only` | The section may be inside a larger document |
| `historical_marker` | All targets are marked as historical or reserved |
| `multiple_records` | Multiple entries share an identifier |
| `single_match` | One printed identifier matched. A derived PDF section can qualify |
| `upstream_*` | Imported finding from the pinned [Oregon fault report](../vendor/lean-us-law/results/states/or/faults.csv) |

The upstream rows include dangling references, missing authorities, missing
definition references and wrong-reference findings with identified targets.
They may concern subdivisions, may overlap with local results and are not
additional occurrence counts. Their `upstream_id` and `basis` point to the
source assessment. The upstream [schema](../vendor/lean-us-law/results/states/or/SCHEMA.md)
explains which properties Lean checks. Review all conclusions against the
source. No finding has been submitted to a government office.

For structural differences see [structure-gaps.csv](structure-gaps.csv) and
[structure-summary.json](structure-summary.json). Some upstream identifiers
include a version date while the source books keep repeated versions under
one printed key. A difference can reflect the choice of identifier. The
[edition comparison](rule-editions.csv) compares OAR numbers only. The separate
[rule comparison](rule-changes.csv) compares matching identifiers after
collapsing whitespace and removing recognized page labels, headings, authority
and history blocks. It flags duplicate versions or missing bodies and shows
first differences. Extraction and formatting can account for a difference.

[Amendments](amendments.csv) captures individual printed ORS amendment,
repeal and numbering patterns and possible timing clauses. A "formerly" row
points from the newer section to a former number. Read timing language in
context. [Findings](findings.csv) groups selected non-archival references
near fee, definition and exception language, and links historical references
to possible successors. Direct text tests also look for narrowly phrased
inverted bounds or self-definitions. They miss most natural-language variants.
A negative scan cannot establish consistency. The first matching excerpt can
supply context for several editions. Confirm the source URL and version.
The [Lean checker](../Oregon/Review.lean) tests explicit comparable bounds
and conflicting effects for a specified act and day using supplied evidence.

The [Portland list review](portland-structure.csv) includes unnumbered items
and repeated labels. [Zoning](Zoning-headings.csv) and [Gresham](Gresham-headings.csv)
report proposed PDF boundaries. An index and heading match can misidentify a
reference or include surrounding text. The [rebuild guide](../tools/README.md)
describes how to regenerate the tables and repeat the checks.

## Following up on the 0.3.0 leads

The [release delta](new-unmatched-v0.3.0.csv) compares counts by book,
source citation, publication URL and target. Moving an entire entry to a
new file leaves this identity unchanged. Repeated occurrences can shift
within a document. The upstream stream is excluded from this comparison.

[Reporter leads](reporter-leads.csv) require the same reporter, first page,
a nearby parenthesized year, one inserted, deleted or changed volume digit
and at least one shared title word after common words are removed. Verify
the page image. For example, [Deschutes Ordinance 2010-024, exhibit A,
page 5](https://scholarsbank.uoregon.edu/server/api/core/bitstreams/080afe00-20a3-40a8-8664-928934355d06/content#page=10)
shows the reference to 15 Or App 621 in struck-through material. The party
names and year point to [115 Or App 621](https://static.case.law/or-app/115/cases/0621-01.json).
Keep the original detection and exclude it from current drafting complaints.

[Definition links](definition-links.csv) follow explicit same-term references.
Several editions, OCR, local scope and notes can obscure the intended definition.
The statutory scan stops at the first standalone editorial note. A missing
candidate does not establish an undefined term. [Findings](findings.csv)
suggest an office for review. Agency names use the [January OAR compilation](https://secure.sos.state.or.us/oard/displayCompilation.action?compRsn=143)
and may have changed. Confidence describes the textual lead only.

The [chapter review list](commencement-gaps.csv) separates 29 chapters
without a single recognized date from six with referendum or rejection
language following a date. Approval, operation, repeal and emergency
wording are distinct signals. [Historical ranges](historical-sections.csv)
use archive catalogue dates and offsets in extracted text. Check the original
pages for deletions, tables of contents, OCR errors and later amendments.

## Working through the 0.6.0 review files

Use the [seven-workstream summary](progress.md) to locate source gaps and
the [snapshot manifest](snapshot.json) to verify the edition. Use the
[full unmatched file](unmatched.csv) as the baseline. The [Irrigon
additions](new-unmatched-v0.6.0.csv) are a release-to-release comparison
with 0.5.0. They have the same columns. No prior occurrence was removed.

[Additional clues](citation-leads.csv) join observations to numbering paths,
diagnostic findings or an edition containing the OAR number. [Municipal
publication candidates](publication-leads.csv) match a printed heading in
the same jurisdiction. Some candidates are references in their own source
document or a table of contents. Check whether the context actually refers
to that provision. Each `unmatchedRow` is a one-based record in the full
unmatched CSV, excluding the header. Load the files with a CSV reader to
preserve embedded newlines. Row numbers are edition-specific.

[ORS changes](ors-timeline.csv) use the same one-based convention for
`amendmentRow` in [amendments](amendments.csv). Dates describe the chapter
as printed. A blank date requires review. Consult the original chapter for
effective and operative dates of individual sections. The [numbering
index](ors-numbering.csv) stops when the evidence branches, cycles or
suggests reuse. It never silently substitutes a new number.
