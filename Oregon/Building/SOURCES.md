# Oregon building source checklist

The next priority is the 2025 Oregon Mechanical Specialty Code. A searchable PDF with the original layout is ideal when the
license permits local extraction and AI-assisted review. One book per file is
fine. There is no need to OCR, split or manually transcribe searchable PDFs.
For scanned books, include a searchable text layer if available. Preserve the
original pages so a reviewer can check tables, strikeouts and figures.

[ISBN lookup by edition and format](../../audit/building-isbns.csv) lists
publisher records checked December 28, 2026. Distinguish the 2023 residential
edition from 2026 and the combined IECC/90.1 volume from the Oregon amendments.
An ISBN identifies a publication. Check adoption, errata and access rights separately.

The [2026 residential energy dependency list](../../audit/orsc-2026-dependencies.csv)
connects chapter headings to references in the [published chapter](https://www.oregon.gov/bcd/codes-stand/Documents/26orsc-ch11.pdf).
Use the page column to check the actual reference, including citations in
multi-page tables. Confirm the adopted edition before acquiring a standard.
The list excludes internal chapter references and the cover authorities.
Certification programs and data sources may require separate checks.

## Publisher section index

The [offline index](../../audit/building-contents.csv) records section IDs
and starting pages from seven public ICC contents PDFs. Look up each
`sku` in the [ISBN register](../../audit/building-isbns.csv) or query
[`buildingInventory`](../../API.md#building-checks). The `page` field
is the one-based contents PDF page. Use `printedPage` inside the book.
The index includes 11 reserved placeholders and excludes chapter-only
headings, parts, figures and unnumbered entries. It does not resolve
adoption, local elections, printing changes, amendments or exceptions.

| Publisher contents | Section references |
| --- | ---: |
| [2025 OMSC](https://shop.iccsafe.org/media/wysiwyg/material/5130L25-TOC.pdf) | 245 |
| [2025 OSSC](https://shop.iccsafe.org/media/wysiwyg/material/5102L25-TOC.pdf) | 440 |
| [2023 ORSC](https://shop.iccsafe.org/media/wysiwyg/material/5110L23-TOC.pdf) | 277 |
| [2025 Oregon Fire](https://shop.iccsafe.org/media/wysiwyg/material/5141L25-TOC.pdf) | 506 |
| [2026 Portland Fire](https://shop.iccsafe.org/media/wysiwyg/material/5145F26-TOC.pdf) | 507 |
| [ICC A117.1-2017 first printing](https://shop.iccsafe.org/media/wysiwyg/material/9033S17-TOC.pdf) | 87 |
| [ICC A117.1-2017 fifth printing](https://shop.iccsafe.org/media/wysiwyg/material/9033S175thptg-TOC.pdf) | 87 |

Use `buildingInventory` with `sectionBook` to identify uncited sections and
inspect the experimental checks linked to each section. For example, run
this from the checkout root to list mechanical sections to source next.

```sh
PYTHONPATH=tools python3 - <<'PY'
from building_inventory import inventory
report = inventory({"sectionBook": "5130L25"})["sectionReview"]
for row in report["sections"]:
    if not row["rules"]:
        print(row["identifier"], row["printedPage"])
PY
```

The join uses explicit leading references in the register, including
table references and the endpoints of ranges. It excludes reserved rows.
For example, the 2023 ORSC index stops at R331 in chapter 3. See
`outsideIndex` for the [later R332 amendment](https://www.oregon.gov/bcd/codes-stand/Documents/23orsc-sleepinglofts-ladders-amend.pdf).
The April 2026 OSSC amendment has its own edition label and appears in
`separatelyDatedRules`. Resolve indirect references manually.

Both accessibility printings have the same indexed section starts.
That does not establish identical requirements. Check the adopted edition.
Portland's contents include 3314 on printed page 398. The Oregon fire
index has no corresponding section entry. Ten shared identifiers also
have different starting pages. Keep the two editions separate.

To verify locally, put the seven contents PDFs under their publisher
filenames in an ignored directory. Run
`python tools/building_contents.py path/to/directory` with PyMuPDF installed.
The tool checks each PDF hash and recreates the CSV in memory.
Use `--write` to restore the pinned snapshot. No PDFs are needed for
ordinary lookups.

## First delivery

| Priority | Source | First items needed |
| --- | --- | --- |
| 1 | NFPA 70, 2026 NEC | Copy located. Verify the printing, corrections and incorporation of the [seven interim amendments](#nec-interim-amendments). Resolve two citation conflicts. |
| 2 | 2025 Oregon Mechanical Specialty Code | Chapters 1–3 including §§304 and 306, chapters 4–6 and 11, fuel gas appendix and referenced standards. |
| 3 | 2025 Oregon Structural Specialty Code | Chapters 1–3, 10–11, 16–23, 34 and 35. Chapter 35 is especially useful for identifying the exact editions of other standards. |
| 4 | 2026 Oregon Plumbing Specialty Code | Chapters 1–2, 4 and 7 including §§401, 407, 408, 411, 412, 420 and 707, all tables and adopted appendices. Preserve local-option appendices separately. |
| 5 | 2025 Oregon Fire Code | Chapters 1–2 and 5 including §§503 and 507, fire apparatus access appendices, adoption notes and local changes. |
| 6 | ICC A117.1 | Confirm the edition against OSSC chapter 35. The [state development matrix](https://www.oregon.gov/bcd/codes-stand/Documents/2025-ossc-matrix.pdf#page=10) points to 2017. Start with routes, parking, doors, maneuvering clearances and toilet rooms. |
| 7 | ANSI/ASHRAE/IES 90.1-2022 | Start with independently authorized findings on §11.5.1, Table 11.5.1-1 footnotes, project adjustments, eligibility and exceptions. Observe the [publisher's AI restrictions](https://www.ashrae.org/technical-resources/standards-and-guidelines/read-only-versions-of-ashrae-standards). |
| 8 | 2026 and 2023 Oregon Residential Specialty Codes | 2026 chapters 1 and 11 located. Verify integrated editions, low-rise mechanical provisions, referenced standards and phase-in rules. |
| 9 | 2026 Portland Fire Code | Verify the integrated text for §§501.1, 504.3 and Appendix D, especially D103.3, D103.3.2 and D105.1, against the local ordinance and later corrections. |

For complete coverage, obtain the remaining chapters of each book, adopted
appendices, errata and dated supplements. Prefer integrated Oregon editions.
[Oregon's public amendments](https://www.oregon.gov/bcd/codes-stand/Pages/adopted-codes.aspx)
and ORS/OAR snapshots already in the project do not need another copy.
For referenced structural standards start with ASCE/SEI 7-22 and check
the [OSSC errata](https://www.oregon.gov/bcd/codes-stand/Documents/25ossc-errata.pdf)
before selecting editions for existing buildings. Record the title, edition,
printing or revision date, source, and scope of authorized use alongside each file.

## Reviewed Oregon interpretations

The [supplement register](../../audit/building-supplements.csv) identifies
the public agency documents. The following checks retain the document
hash and page. Verify the interpretation's continued applicability and the
integrated provisions for the permit edition.

* [16-01, rooftop equipment](https://www.oregon.gov/bcd/codes-stand/Documents/interp-16-01-permitrooftopmech.pdf)
  informs the [replacement checks](README.md#rooftop-equipment-replacement).
  Review OSSC Chapter 34 and the applicable alteration method, curb details,
  support loads and structural documentation. The checks leave the permit
  decision open.
* [93-79, LP-gas delivery boundary](https://www.oregon.gov/bcd/codes-stand/Documents/interp-93-79-lppermitsinspection.pdf)
  (record 72, updated October 2025) limits the three OMSC gas record checks
  to the downstream segment. Check ORSC applicability, utility oversight and
  alternatives separately. The interpretation does not set the test values.
* [25-02, outdoor equipment](https://www.oregon.gov/bcd/codes-stand/Documents/interp-25-02-outdoor-mech-equip.pdf)
  informs the [2023 residential checks](README.md#independent-outdoor-mechanical-equipment).
  Keep answer 2 separate. The August 2025 interpretation refers to seismic
  provisions as OMSC §301.15. The [2025 sample index](../../audit/omsc-2025-access.csv)
  records wind under §301.15 and seismic under §301.18. Verify that edition
  change before applying any exclusion to the commercial checks.
* [23-02, condensate](https://www.oregon.gov/bcd/codes-stand/Documents/interp-23-02-heatpumpwaterheater.pdf)
  informs the [water heater checks](README.md#heat-pump-water-heater-condensate).
  Compare OMSC §§304.1 and 307.2.1–2 with the installed product instructions.
  Confirm the applicable residential cross-reference separately.

## Local structural options

The [2025 OSSC Appendix Q sheet](https://www.oregon.gov/bcd/codes-stand/Documents/25ossc-appq.pdf)
covers the single exit stair option for Group R-2. Query `buildingInventory`
with `discipline` set to `structural` and `prefix` set to `Q101`.
All 16 sheet locations carry `local-election` status. Verify the municipal
adoption instrument and local fire service approval before applying this
appendix. The index makes no determination for Portland or another city.
Run `python tools/ossc_appendix_q.py path/to/25ossc-appq.pdf` to verify
the sheet and regenerate the locations in memory.

## Boiler and elevator sources

The [specialty standards list](../../audit/building-specialty-standards.csv)
identifies the separate publications and editions referenced in the
October rule snapshot. Prioritize ANSI/NB 23 (2023) parts 1–4 and
ASME A17.1 (2019) for comparison with the Oregon amendments. For other
projects, select the standard by equipment, work type and installation date.
Confirm that the license covers the intended review.

* [Oregon boilers and pressure vessels](https://www.oregon.gov/bcd/codes-stand/Pages/boiler-pressure-vessels.aspx)
  references nine publications. Verify ORS 480.510–480.670, OAR 918-225,
  equipment exemptions, superseding Oregon rules and the specific BPVC
  sections listed in OAR 918-225-0430(2)(c). [Table 2-B](https://www.oregon.gov/bcd/codes-stand/Documents/24obpvsc-table2B.pdf)
  changes the inspection code. Keep its four parts distinct.
* [Oregon elevators](https://www.oregon.gov/bcd/codes-stand/Pages/elevators.aspx)
  references seven ASME publications. Compare [Table 2-L](https://www.oregon.gov/bcd/codes-stand/Documents/24elevcode-table-2L-2024Jan.pdf)
  with A17.1. Verify OAR 918-400-0455 and 0458, including the historical
  A17.3 inspection transition. Keep the elevator edition separate from the
  electrical code.

The [amendment index](../../audit/building-specialty-amendments.csv)
lists the left-column provision identifiers and PDF pages. It includes
supplements, exclusions and an appendix entry. Check each original row,
including added or struck text, before using it. Reproduce the snapshot
with `python tools/specialty_locators.py --boiler path/to/table2B.pdf --elevator path/to/table2L.pdf`
and PyMuPDF. Only the Oregon tables and adoption rules have been checked.

## Mechanical verification

Oregon BCD's [mechanical program page](https://www.oregon.gov/bcd/codes-stand/Pages/mechanical.aspx)
links the integrated edition, corrections and [code update training](https://vimeo.com/1161519105).
Use the training chapter markers to prioritize review of general regulations
at 00:39, ventilation at 01:51, exhaust at 06:16 and refrigeration at 07:34.
Confirm each provision in the adopted edition before encoding a threshold.

The [six-page Oregon sample](https://shop.iccsafe.org/media/wysiwyg/material/5130L25-Sample.pdf)
covers printed pages 29–34 only. The [access inventory](../../audit/omsc-2025-access.csv)
links the provisions reviewed so far to their checks. The
[BCD errata](https://www.oregon.gov/bcd/codes-stand/Documents/25omsc-errata.pdf)
address two additional provisions. Preserve the change markings when
checking either correction. See the [record examples](README.md#hood-and-gas-test-records).

In the 2025 OMSC the printed starting pages for priority sections are
101 on 1, 301 on 29, 304 on 31, 306 on 34, 404 on 48, 502 on 50,
507 on 65, 1101 on 109, 1103 on 110, 1109 on 124 and C406 on 222.
Follow each section through its tables, footnotes and exceptions.
For the next independent review, prioritize these specific dependencies.

| Source | Evidence needed |
| --- | --- |
| 2025 OMSC §§101.2 and 301 | Verify the scope of each [specialty review](README.md#mechanical-equipment-and-specialty-reviews) and identify the governing provisions in the referenced edition. Confirm energy, gas, wiring, plumbing and enclosure requirements independently. |
| 2025 OMSC §§105, 301 and 1101.2 | Verify alternate approval and refrigeration eligibility against the full edition. Confirm component marking formats and overlapping equipment categories in §301.9. |
| Project equipment and hazard evidence | Match each appliance to the actual listing and inspection record, manufacturer input range for the site elevation, floodplain administrator determination and signed structural review. See the [HVAC evidence profile](README.md#hvac-equipment-records). |
| 2025 OMSC §§1101.1.1, 1103 and 1109.2.5 | Compare the [refrigerant screens](README.md#refrigerant-risers) with the integrated chapter and Table 1103.1. Verify [SAM 25-01](https://www.oregon.gov/bcd/codes-stand/Documents/sam-25-01-refrigerant-pipe-shaft.pdf), ASHRAE 15-2024 Addendum a, §§9.12 and 9.13, and OSSC §713 independently. The [source index](../../audit/omsc-2025-refrigerant.csv) refers to the Oregon document only. |
| 2025 OMSC §404 | Verify the mandatory garage ventilation design, control sequences and safety settings separately from the [energy checks](README.md#garage-ventilation-and-fan-power). |
| 2025 OMSC §502.16 and all subsections | Confirm the §304.5.2 cross-reference, applicability, ventilation rate, control conditions and exceptions in the Oregon edition. |
| 2025 OMSC §507 and applicable OSSC provisions | Resolve suppression scope, approval and performance for each hood. Confirm the corrected reference against the adopted building code. |
| 2025 OMSC Appendix C adoption, scope and §C406 | Verify which tests are covered, how to handle the exact service pressure boundary and overlapping welded cases, and the applicable LP-gas alternative. |

An edition-specific reviewer record can fill these gaps without supplying
book text. Include the page, printing, date, assumptions and applicable
corrections. Keep each question open until the referenced provision is
available and verified.

## Residential administration

The [Chapter 1 index](../../audit/orsc-2026-provisions.csv) records 141
headings, 78 cross-references and 12 statute or rule reprints from
[2026 ORSC Chapter 1](https://www.oregon.gov/bcd/codes-stand/Documents/26orsc-ch01.pdf).
It cross-checks 138 section and subsection headings against the separate
corpus extraction. A blue number indicates an Oregon addition and purple
indicates new model language. Neither color establishes scope. Check
reserved or excluded sections and verify reprints against their original
authorities. Run `python tools/orsc_2026_locators.py 26orsc-ch01=path/to/26orsc-ch01.pdf`
to verify the source and the page index without exporting text.

## Residential duct sources

The [residential duct checks](README.md#residential-hvac-ducts) refer to
the [2023 ORSC HVAC bulletin](https://www.oregon.gov/bcd/codes-stand/Documents/techb-res-hvac-ducts.pdf)
and [errata, pp. 3–4](https://www.oregon.gov/bcd/codes-stand/Documents/23orsc-errata.pdf#page=3).
The [bulletin locators](../../audit/orsc-2023-ducts.csv) and errata entries
use their own page numbers. Verify N1101.1, Table N1101.1(2) and its notes,
N1101.3, N1105.2–3, R408.3 and M1601 in the integrated edition. The missing February 2022
duct bulletin in the BCD supplement list remains a separate source gap.

The [2026 residential energy chapter](https://www.oregon.gov/bcd/codes-stand/Documents/26orsc-ch11.pdf)
is indexed by [identifier and page](../../audit/orsc-2026-energy.csv).
Run `python tools/orsc_energy_locators.py path/to/26orsc-ch11.pdf`
with PyMuPDF installed to check the source hash and regenerate the index
in memory. Its 301 entries include 152 headings, four continuations and
145 cross-references. Four references have no matching heading within
this file. Filter on `unresolved` to inspect those cases. Use the
`kind` field to distinguish tables from subsections with the same number.
A locator alone carries no decision. See pages 1 and 13–15 for the
duct screens. Confirm the measurement basis, applicable exception,
test procedure and measure eligibility with the reviewer.

## HVAC energy review

Use the [2025 Oregon amendment](https://www.oregon.gov/bcd/codes-stand/Documents/25oeesc.pdf#page=3)
with the original change marks and the correction on page 4. In particular,
text extraction can retain deleted conditions in E301.3(a) and (d).
The [energy checks](README.md#hvac-energy-amendments) require separate
authorized findings on the following questions.

| Amendment | Independent evidence needed |
| --- | --- |
| E301.3(b) | Equipment classification and eligibility for Tables 6.8.1-1 and 6.8.1-2, heating capacity basis and existing building scope. |
| E301.3(c) | Scope of §6.5.3.9, applicability of the ventilation design basis and operation across all active set points. |
| E301.3(d) | Unchanged requirements of §6.5.6.1.1, required ventilation calculation and separate shared system review under §6.5.6.1.2. |
| E301.3(e) | Actual heat distribution and the selected automatic control option under §6.4.3.3.1. |
| E301.3(f) | Door provision, other exceptions, occupancy, building stories, use and approval evidence. |
| E301.3(g) and (h) | The March 4, 2025 correction retains §6.6, excludes §6.6.1 and adopts §6.5.12. Verify the room classification, IT load, dedicated systems and governing edition of 90.4. |

For the [power and monitoring checks](README.md#energy-systems-and-exceptions),
confirm equipment and room service boundaries, the adopted 90.4 edition,
system performance, control coverage and complete credit allocation
independently. Record both system scope and exclusivity. Page 4 removes
the exclusivity qualifier in E301.4(f) while retaining it in E301.4(a).
The two monitoring exceptions permit shared credits, also discussed in
[Oregon training, slide 40](https://www.oregon.gov/bcd/codes-stand/Documents/25oeesc-codeupdatetraining.pdf#page=40).
Verify other credit combinations separately.

For the [lighting checks](README.md#lighting-alterations-and-efficacy),
obtain a verified baseline, altered area boundary and project-specific
lighting allowance. Confirm the applicable method and area classification
with an authorized reviewer. Request separate determinations for new spaces
under §9.2 and changed controls under §9.4.1.1. Record the applicable
allowance references from §9.5.2.2 and Tables 9.5.2.1-1, 9.5.2.1-2 or
9.4.2-2. Keep table contents out of review records. Verify fixture and lamp
ratings against product data and check the dwelling exclusions against
the complete building schedule.

For [envelope and project decisions](README.md#envelope-and-project-energy-checks),
obtain the official space approval, leakage report, test protocol review,
verified gross and conditioned areas by floor, and the specific project
credit record. Confirm the E301.2(b) procedure and denominator under
§5.4.3.1.4. For E301.7(c) verify the base credit under §11.5.3,
eligible equipment, ranking of partially conditioned floors, rounding
and the controlling credit cap. [State training slides 25–26](https://www.oregon.gov/bcd/codes-stand/Documents/25oeesc-codeupdatetraining.pdf#page=25)
provide a worked example. Check the governing text independently.

The [project evidence register](../../audit/oeesc-project-evidence.csv)
pins the reviewed [BCD forms and training materials](https://www.oregon.gov/bcd/codes-stand/Pages/energy-commercial-compliance.aspx).
Record a new hash and recheck the relevant page whenever a form changes.
For an exact leakage boundary, refer the discrepancy between the
[Part IIB checkbox](https://www.oregon.gov/bcd/codes-stand/Documents/oeesc-compliance-form.pdf#page=3)
and [E301.2(b)](https://www.oregon.gov/bcd/codes-stand/Documents/25oeesc.pdf#page=3)
to the reviewing official. Do not use the general blower door limit for
the narrower vestibule exception.

For the [energy forms](README.md#energy-forms-and-blower-door-tests),
preserve the testing provider's signed record, instrument uncertainty,
pressure, flow, envelope quantities and evidence of delivery. Obtain a
separate review of corrective work. For credits, identify the project
boundary, eligible portions, permit history, allowed awards and drawings.
Confirm size and use exceptions before applying the weighted schedule.
Check project-specific rounding and any overlaps between permit records
with the reviewing official.

## NEC verification

On December 28, 2026 a local Codex review identified an issued 2026 NFPA 70
PDF (297,814,191 bytes, 1,004 pages). The [check register](../../audit/building-checks.csv)
records its SHA-256. The file remains private. PDF permissions allowed reading
and copying. No independent publisher authentication, printing number or
permission to redistribute is inferred. The copy has OCR errors. The local
review cross-checked ambiguous dimensions against the page images.

| Topic | PDF ordinal | Printed page |
| --- | --- | --- |
| Edition and publication record | 1, 4 | Front matter |
| §90.9 unit selection | 29 | 70-26 |
| Article 100 voltage definitions | 64, 68 | 70-61, 70-65 |
| Part II, §110.26(A) and depth table | 73–74 | 70-70–71 |
| §110.26(C)–(F) | 74–75 | 70-71–72 |

Only these selected topics were checked. Apply Oregon's Table 1-E separately.
Full article inventory, independent review, errata and TIA reconciliation remain open.

## Restricted sources

Read-only access and permission to process or redistribute text are separate.
The [U.S. Copyright Office](https://www.copyright.gov/circs/circ33.pdf)
distinguishes functional methods from their expression. A compilation may
also have [separate protection](https://www.law.cornell.edu/uscode/text/17/103).
Review permissions for the actual copy, automation and intended distribution.
The presence of a copy-enabled PDF does not resolve those questions.
[NFPA’s copyright guidance](https://www.nfpa.org/en/forms/Copyright-Request)
prohibits training AI on its content. Running these checks does not train a
model. [ICC's terms](https://www.iccsafe.org/about/terms-of-use/) restrict
automated extraction, derivative uses and commercial use of covered electronic
content. Confirm the terms for the actual copy before ingestion.
[ASHRAE's AI policy](https://www.ashrae.org/technical-resources/standards-and-guidelines/read-only-versions-of-ashrae-standards)
prohibits entering publication content into AI tools and requires express
written permission to create AI derivatives. Keep restricted material
outside the intake folder and AI prompts.

For each edition, record the permitted uses for local reading, extraction,
AI processing and redistribution separately. A findings-only export limits
what leaves the evaluator. It cannot authorize how the source was acquired
or processed. Review the public code and combined outputs for copied
expression or reconstruction of tables before release.

Where authorized,
an independent reviewer can supply a rule record without the book text. Include
the citation and page, applicability, input facts, comparison and original units,
table selectors, exceptions, cross-references, effective dates, reviewer/date
and remaining uncertainties. A test at the limit and a counterexample are useful.
Leave unresolved rules in review.

## Private local intake

Use `.sources/building-intake/inbox/` under the checkout. It is outside the
tracked source tree. Only place files cleared for processing there. Put the
edition and printing in the filename. Run from the checkout root with the
dependencies in [tools/requirements.txt](../../tools/requirements.txt).

```sh
python3 tools/building_intake.py
```

The intake report numbers eligible PDFs in sorted filename order. Add
`--show-filenames` only for local use if you need filenames in that report.
Run extraction serially because PyMuPDF shares diagnostic controls across
the process. The tool suppresses raw parser messages that can contain
document text. Repairs and parsing warnings during extraction route the
file to review before new page records or receipts are published. Review
any warnings against the original. Reusing a cached receipt checks the
records without replaying the original text extraction.

The tool reads PDFs locally, checks for encrypted or extraction-disabled files
and writes per-page text blocks with coordinates and hashes under
`.sources/building-intake/extracted/`. It flags sparse pages for manual review.
Page numbers are PDF ordinals. Verify printed pagination, column order, units,
footnotes, figures, change markings and exceptions against the original. The
output is private working material. It never marks a provision verified.

New extractions include a local `.sha256` file containing only the digest
of the page records. Repeat intake verifies the digest, page order and PDF
page count. For older files without this digest, it re-extracts one page
at a time and compares the bytes before recording the digest. A mismatch
leaves the original records in place for review. Check the source PDF and
extractor version before replacing any private working files. A matching
local digest cannot authenticate a publication.

### Look up a citation without printing book text

After authorized extraction, use the source digest from intake to select one
book. Pass the original output digest to detect a changed or truncated
extraction. For example, with those values in shell variables, run

```sh
python3 tools/building_page_lookup.py "$PDF_SHA256" 304.1 306.1 306.3 --expected-output "$OUTPUT_SHA256"
```

To scan for possible section headings in one pass, select a publisher
index instead of individual citations. For a locally authorized 2025 OMSC
extraction, run

```sh
python3 tools/building_page_lookup.py "$PDF_SHA256" --contents 5130L25 --expected-output "$OUTPUT_SHA256"
```

Choose the matching SKU from the [publisher index](#publisher-section-index).
This selects a comparison list without verifying the identity of your book.
The private result groups possible PDF pages under `possibleHeadingPages`
and flags sections with no heading match in `withoutHeadingCandidate`.
Use `headingCandidatesWithoutCitation` to prioritize sections with a
possible local heading and no leading citation in that edition's check
register. Review the remaining sections too, including those with partial
checks. Reserved placeholders are skipped. OCR errors can hide headings and page
numbers or contents entries can resemble them. Verify each match visually.

The [lookup tool](../../tools/building_page_lookup.py) reads the local
JSONL file without contacting a publisher. It returns hashes, page count,
sparse-page numbers and candidate PDF ordinals for the supplied identifiers.
It omits filenames, titles and extracted text. Keep the results private
unless cleared for release. Lookup automatically checks the local digest
when present. A supplied output digest must also agree. Without either
digest, older caches have only page order and source identifier checks.
These cannot detect missing trailing pages. Check `digestChecks` to see which
comparisons ran. An empty list produces an `integrityWarning`.

Quote identifiers containing parentheses, for example `'110.26(A)(1)'`.
Searches are case-sensitive and distinguish a parent from its subsections.
An index, cross-reference or deleted text can match. OCR errors, line wraps
and split blocks can hide matches. A hit does not establish applicability
and an empty result does not prove the provision is absent. Check the page,
its continuation, exceptions and adopted edition before changing a rule.

### Group R-3 alternate

The November 2026 [statewide alternate](https://www.oregon.gov/bcd/codes-stand/Documents/sam-26-02-r3expansion.pdf)
is record 117 (2026-02) in the Oregon BCD index. The PDF uses 26-02.
Match by type, URL and digest to distinguish it from similarly numbered
interpretations. Pages 1–3 support the elected 2025 OSSC checks, including
the restricted subset of 2026 ORSC energy measures. Confirm the current
status, full Chapter 11 pathway and other OSSC provisions independently.

### Oregon accessibility scope

[ORS 447.210 and 447.247](https://www.oregonlegislature.gov/bills_laws/ors/ors447.html)
supply the definitions and elevator criteria. The [state interpretation
21-01](https://www.oregon.gov/bcd/codes-stand/Documents/interp-21-01-scope-accessibility-private.pdf)
(record 81, pages 1–2) addresses the private affected-building branch.
Single-level elevator applicability and claimed state exceptions remain
review items. Confirm the project classification and separate federal duties.

### Oregon structural corrections

Use the [June 2026 errata for the 2025 OSSC](https://www.oregon.gov/bcd/codes-stand/Documents/25ossc-errata.pdf)
with the integrated edition. Page 2 supports the assembly classification and
emergency responder communications checks. Page 3 supports the individual
fireproofing and weld inspection checks. Verify struck entries against the
rendered tables, especially the inspection frequency columns.

### Alternative products and agencies

[Interpretation 94-05](https://www.oregon.gov/bcd/codes-stand/Documents/interp-94-05-productapprovals.pdf)
(record 73, page 1) identifies the decision maker and equivalence findings.
Use the listed code editions. Recheck later residential editions and any
separate ruling under ORS 455.060.

### Domestic water heater decisions

[Interpretation 14-01](https://www.oregon.gov/bcd/codes-stand/Documents/interp-14-01-instantaneous-and-tankless-water-heaters.pdf)
(record 53, page 1) addresses trade coverage and isolation under the 2026
OPSC. Confirm equipment classification against page 2. The separate boiler
exemption analysis is outside these checks.

[Record 61](https://www.oregon.gov/bcd/codes-stand/Documents/interp-2002-replacementexistingwaterheater.pdf)
references the 2023 OPSC despite its October 2026 update. Confirm applicability
before relying on it for current replacement work. A discretionary deviation
requires an individual determination.

The [storage heater seismic detail](https://www.oregon.gov/bcd/codes-stand/Documents/interp-15-02-waterheater-seismicstrap.pdf)
has inconsistent identifiers. The heading on page 1 reads 15-03. The agency
index and URL use 15-02. The register preserves both identifiers and links
the original file by record 58 and SHA-256. Verify the correct enforcement
citation with BCD. Only the selected 2026 OPSC strap detail is screened.

### Horizontal wet vents

[Interpretation 24-01](https://www.oregon.gov/bcd/codes-stand/Documents/interp-24-01-horizontal-wet-vent-connection.pdf)
(record 108, page 1) addresses both inlet choices and the connection order
in 2026 OPSC 908.2.4. Verify the rest of 908.2 and the limits of the wet
vent system independently.

### Boiler and pressure vessel exemptions

The [2025 statute](https://www.oregonlegislature.gov/bills_laws/ors/ors480.html)
is the source for the selected ORS 480.525 claims. Review subsection (2)
and the retained obligations under subsection (3). Do not rely solely on
the low-pressure example in [BCD record 39](https://www.oregon.gov/bcd/codes-stand/Documents/interp-08-01-safetyvalvepressure.pdf).
Its heading and index numbers differ. Use both statutory ceilings and the
strict operating comparison. Other exemptions and board rules remain open.

### Fire alarm circuit inspections

[Oregon Table 1-E, page 22](https://www.oregon.gov/bcd/codes-stand/Documents/26oesc-table1-E.pdf#page=22)
supplies §760.41(B). The printed deletion removes the qualified-person
access condition from this branch. Preserve the remaining marking and
supply checks. Review classification and the separate §760.121 route
against the controlling NEC and Oregon amendments.

### Available fault current

[Oregon Table 1-E, page 3](https://www.oregon.gov/bcd/codes-stand/Documents/26oesc-table1-E.pdf#page=3)
provides §110.24(A) and (B) and the disposition of their exceptions.
Review the referenced marking standard in NFPA 70 §110.21(B) independently.
Verify service classification, utility information and any supervising
electrician decision against the project record.

### New dwelling energy credits

Use [Chapter 11 p. 1](https://www.oregon.gov/bcd/codes-stand/Documents/26orsc-ch11.pdf#page=1)
for the count and [p. 3](https://www.oregon.gov/bcd/codes-stand/Documents/26orsc-ch11.pdf#page=3)
for the credit options and restrictions. Verify the direction of the
printed U-factor inequalities for measures 3 and 4 with BCD before automating
those thresholds. Retain independent review for the early credits, reference
design, duct exception and cooling eligibility.

### HVAC zoning

[2026 ORSC N1105.4.3, page 15](https://www.oregon.gov/bcd/codes-stand/Documents/26orsc-ch11.pdf#page=15)
covers both the system thermostat and area controls. Verify actual
accessibility, the zone or floor boundaries, service coverage and any
excluded areas against the installation.

### Dwelling energy posting

[2026 ORSC R109.1.7, p. 13](https://www.oregon.gov/bcd/codes-stand/Documents/26orsc-ch01.pdf#page=13)
ties the posting to use of Chapter 11, mandatory April 1, 2027. Verify the
elected chapter during the transition. Item 1 references Table N1102.3(1).
[Chapter 11, p. 3](https://www.oregon.gov/bcd/codes-stand/Documents/26orsc-ch11.pdf#page=3)
lists additional measures in Table N1102.3(2). Require project-specific
resolution before deciding that disclosure. Review N1110.6.4.1 and
N1110.6.4.2 for the contents of simulation reports.

### Portland integrated edition

The [ICC publication details, page 2](https://shop.iccsafe.org/media/wysiwyg/material/5145F26-TOC.pdf#page=2)
identify separate loose-leaf and PDF editions. The first printing is dated
June 2026. Verify the applicable corrections and project dates independently
against the [local ordinance](https://www.portland.gov/council/documents/ordinance/passed/192231).
The publisher preview supplies bibliographic evidence only.

### Portland turn geometry

[Ordinance 192231](https://www.portland.gov/council/documents/ordinance/passed/192231)
links [Exhibit B, D103.3, page 29](https://efiles.portlandoregon.gov/record/18133808/file/document/#page=29).
The exhibit carries a draft watermark and lacks an operative verb before
the two dimensions. Confirm the effective integrated code and the local
authority's acceptance of minimum radii before comparing either edge.
Convert the printed customary values exactly. The difference between
those values does not establish a separate road width requirement.

### Glazed door default ratings

For the 2026 residential code, confirm the manufacturer and production year
under [N1112.1, page 24](https://www.oregon.gov/bcd/codes-stand/Documents/26orsc-ch11.pdf#page=24)
and the assignment route under [N1114.2.1 and N1114.3, page 25](https://www.oregon.gov/bcd/codes-stand/Documents/26orsc-ch11.pdf#page=25).
Verify the selected cell privately and check the associated
[Table N1114.3(2) notes, page 28](https://www.oregon.gov/bcd/codes-stand/Documents/26orsc-ch11.pdf#page=28).
Note f defines insulated construction with a break, while i and k address
products without one. Confirm the latter route before applying a correction.
Clarify unusual products, unavailable rows and undersized gaps separately.

### Portland apparatus approach and departure

[Exhibit B, D103.3.2, page 29](https://efiles.portlandoregon.gov/record/18133808/file/document/#page=29)
requires a project-specific review. Confirm that the provision covers
the surveyed profile, identify the responding apparatus and verify both
approach and departure limits with the fire code official. Keep the
approval tied to that profile. Neither the longitudinal grade check nor
the turn radii establish this approval.

### Portland aerial access

[Exhibit B, D105.1, page 31](https://efiles.portlandoregon.gov/record/18133808/file/document/#page=31)
contains a strict roof height trigger and a local exception. The printed
customary and SI hatch widths disagree. Their length equivalents also differ
slightly. Preserve both bounds and route intermediate results to the
authority. Check the integrated exception text, applicable fire access
guide, road geometry, stair signage under §504.3 and standpipe applicability
separately. The exhibit alone cannot establish project approval.

### Manufactured dwelling park electrical installations

[Oregon BCD](https://www.oregon.gov/bcd/codes-stand/pages/parks.aspx)
and [OAR 918-600-0010](https://secure.sos.state.or.us/oard/viewSingleRule.action?ruleVrsnRsn=229335)
retain the 2002 park provisions with April 2005 amendments. Scope every
record against applicable exclusions, existing work and the permit.
Confirm the amendment history independently before asserting
AmendmentsConfirmed. The linked book alone does not demonstrate that
every amendment was incorporated.

Use [10-4.2, printed page 146](https://www.oregon.gov/bcd/codes-stand/Documents/md-2002-mdparks-code.pdf#page=287)
for service, additional connection, flood and upgrade checks. The flood
clearances in customary and metric units differ. Verify disputed results
with the authority. Review [10-9](https://www.oregon.gov/bcd/codes-stand/Documents/md-2002-mdparks-code.pdf#page=299)
for existing work. Keep existing portions, temporary parks, separate
electrical requirements and dwelling installation decisions distinct.

### Park pedestrian segments

[10-5.4, printed page 152](https://www.oregon.gov/bcd/codes-stand/Documents/md-2002-mdparks-code.pdf#page=293)
covers path width, separation, slip resistance and the beginning of the
obstruction provision. [Printed page 153](https://www.oregon.gov/bcd/codes-stand/Documents/md-2002-mdparks-code.pdf#page=294)
continues that provision and supplies the running and cross slope limits.
The printed minimum widths differ by less than a millimetre under exact
conversion. Review measurements that satisfy only one. Check Table 10-C
and local access requirements independently before confirming road width.

### Park lighting

[10-3.4, printed page 145](https://www.oregon.gov/bcd/codes-stand/Documents/md-2002-mdparks-code.pdf#page=286)
distinguishes a street connecting to the public way from ordinary park
surfaces. Verify that classification and the scope of the photometric
survey. Confirm the maintenance purpose and whether control is limited
to the owner, operator or contracted utility. Check existing installations
and applicable amendments separately.

### Park lot coverage

[10-3.5, printed page 145](https://www.oregon.gov/bcd/codes-stand/Documents/md-2002-mdparks-code.pdf#page=286)
covers the occupied share of an individual lot in a manufactured dwelling,
mobile home or combination park. Confirm the applicable footprint definition
and inclusion of all accessory buildings and structures. Treat a shared
horizontal footprint as a single occupied area only on that verified basis.

### Alterations and accessible paths

[ORS 447.241](https://www.oregonlegislature.gov/bills_laws/ors/ors447.html)
supplies the state comparison and plan criteria. Read it with
[BCD structural interpretation 14-01, pages 1–3](https://www.oregon.gov/bcd/codes-stand/Documents/interp-14-01-25percentdisproportionate.pdf)
([record 51](../../audit/building-supplements.csv)). Confirm affected use,
additions, eligible costs and same-path history with the reviewer. Separate
new-work accessibility, other uses such as covered multifamily housing, and
federal ADA obligations. Refer waiver handling to the authority under ORS
447.250. Verify the statutory option and BCD's direction before relying on a
barrier removal plan.

### Statutory park play areas

[ORS 446.095(3)–(4)](https://www.oregonlegislature.gov/bills_laws/ors/ors446.html)
requires independent tests of the smallest play area and total area per
qualifying dwelling. Check ORS 446.055 for small sites, ORS 446.090 for
mobile home parks predating August 5, 1959 and subsequent changes,
ORS 446.095(4) for pre-March 13, 1989 all-adult rental history, and
ORS 446.198 for disaster decisions. Set `exempt` only for a confirmed
exclusion covering this work. Route ambiguous conversions, dates and
partial changes to review with `alternateOrException`. Resolve the
[park code 10-7](https://www.oregon.gov/bcd/codes-stand/Documents/md-2002-mdparks-code.pdf#page=296)
lot-based design criteria, amendments and local siting rules separately.

### Park streets and spaces

Use [ORS 446.095(1) and 446.100(1)(c)](https://www.oregonlegislature.gov/bills_laws/ors/ors446.html)
for the separate statutory construction screens. Verify ORS 446.055,
446.090 and 446.198 where relevant. The historical exclusion in 446.090
addresses space dimensions and does not extend to the street rule. Review
later work, the status of each park street, the scope of any parking
permission and [Division 600](https://secure.sos.state.or.us/oard/displayDivisionRules.action?selectedDivision=4185)
independently. A space boundary does not establish a property line.

### Accessibility alternatives

[BCD statewide alternate method 17-01](https://www.oregon.gov/bcd/codes-stand/Documents/sam-17-01-adastandards.pdf)
is [record 19](../../audit/building-supplements.csv), indexed by BCD under
Structural / OSSC. Its October 2025 update addresses Chapters 11 and 34.
Use page 1 for the local equivalent facilitation decision and page 2 for
the federal baseline, statutory precedence and alteration constraints.
The five related checks use this ruling only. Obtain the integrated
2025 OSSC, confirm the adopted technical standard and resolve the applicable
federal and state duties independently. The coverage report identifies
the ruling URL in `checksBySource` under the related chapter.

### Oregon parking signs

[ORS 447.233(2)(e)–(f)](https://www.oregonlegislature.gov/bills_laws/ors/ors447.html)
provides the stall sign requirements. Confirm applicability under subsections
(1) and (6), including the Portland International Airport long-term parking
exception. Use the [September 2023 OTC standards, PDF pages 4–6](https://www.oregon.gov/odot/ada/technical/ADA_Standards-Accessible-Parking.pdf#page=4)
for new construction and restriping, sign identification, retroreflectivity
and common post use. Resolve mounting heights, lateral placement, aisle and
arrow signs, right-of-way hardware, maintenance, prior plan approval and
the governing federal requirements separately. A panel name is a survey
identifier. It cannot establish the actual sign face or language.

### Residential exhaust and ventilation

Use the [BCD 2023 ORSC amendment summary, PDF pages 170–171](https://www.oregon.gov/bcd/codes-stand/Documents/23orsc-summaryofamendments.pdf#page=170).
Check marked deletions and additions. The M1505.5 table and subsection share
an identifier. The unadopted IRC local exhaust table cannot supply the Oregon
limits. Confirm the applicable rating method, intermittent bath static
pressure of 0.10 inch water gauge, Chapter 11 certification, R303.3 scope,
remote fan exceptions, duct design and M1503.3 ductless provisions separately.
The [May errata](https://www.oregon.gov/bcd/codes-stand/Documents/23orsc-errata.pdf)
correct a Chapter 15 dryer reference. Verify the integrated edition and
project election before applying these checks. Do not carry them into 2026.

### Whole-house ventilation

Check the [2023 ORSC definition on PDF page 18](https://www.oregon.gov/bcd/codes-stand/Documents/23orsc-summaryofamendments.pdf#page=18)
and [M1505.4.1–3 on pages 170–171](https://www.oregon.gov/bcd/codes-stand/Documents/23orsc-summaryofamendments.pdf#page=170).
The deleted sentence concerning average airflow does not supply an outdoor
air rating. The calculation uses Equation 15-1 or a verified external base
rate. Obtain the applicable entries and conditions of Tables M1505.4.3(1)
and (2) from the integrated edition for the table and intermittent routes.
Verify controls, operating measurements, distribution, Chapter 11 and the
edition election separately.

### Wiring supports

Use [2026 OESC Table 1-E, pages 11–13](https://www.oregon.gov/bcd/codes-stand/Documents/26oesc-table1-E.pdf#page=11)
for §§315.40, 332.30, 334.30, 348.30(A), 350.30(A) and 362.30(A).
Review the marked deletions before judging support hardware. The comparisons
preserve each published metric and customary limit independently under the
selected basis. Confirm the NEC scope, unamended exceptions, listed equipment,
suitability, damage protection and inspection evidence separately. The MV
end and interval conditions are independent findings. Review their application
to the installation with the authority.

### Oregon Fire Code sample

The [ICC 2025 OFC sample](https://shop.iccsafe.org/media/wysiwyg/material/5141L25-Sample.pdf)
covers six pages. [Partial locators](../../audit/ofc-2025-sample.csv) use PDF
ordinals and printed pages. Check [OSFM adoption and amendments](https://www.oregon.gov/osfm/fire-service-partners/pages/oregon-fire-code.aspx),
the building official's authority over construction, local amendments,
project edition and the applicable OSSC provisions before use. The sample
alone cannot establish enforcement authority or existing building scope.

For §1001.1 (printed page 189), confirm new construction and review the
residential exception for qualifying detached houses, duplexes, townhouses
and accessory structures. Check height, separate egress and Oregon adoption.
Existing construction needs separate review under §1032 and other
applicable provisions.

For §1003 (printed pages 191–192), review sloping ceilings, residential
dwelling and sleeping units, stairs, ramps, doors, parking garages,
mezzanines and special projection allowances outside the flat path survey.
The volume check covers ordinary overhead projections. Confirm that
the measured union covers the applicable ceiling reductions. A failed
headroom comparison identifies a dimension for review even where a barrier
protects a rerouted path. The printed leading-edge unit pairs are independent
comparisons. Review the governing basis with the authority.

For [OFC §1005.1–4, printed page 194](https://shop.iccsafe.org/media/wysiwyg/material/5141L25-Sample.pdf#page=6),
verify load assignments against §1004. Check the component-specific
width source separately. The reduced factors require both full qualifying
sprinkler coverage under §903.3.1.1 or §903.3.1.2 and the §907.5.2.2 system
in eligible occupancies. Confirm the unit basis before multiplying.

For [OFC §1004, printed pages 192–194](https://shop.iccsafe.org/media/wysiwyg/material/5141L25-Sample.pdf#page=4),
verify the function, area definition, factor and table notes against the
applicable edition. Exact cross multiplication compares the design load
with the area bound without rounding a fractional population. Resolve
special seating, mixed functions, approvals and outdoor use separately.
The increased-load density cap applies only to a proposed increase. Check
instructions about diagram submission and posting separately.

### Structural use and occupancy sample

The [2025 OSSC sample](https://shop.iccsafe.org/media/wysiwyg/material/5102L25-Sample.pdf)
provides printed pages 65–70. The [selected locators](../../audit/ossc-2025-occupancy.csv)
stop before the incomplete hazardous materials table. Check [BCD errata](https://www.oregon.gov/bcd/codes-stand/Documents/25ossc-errata.pdf)
and verify the appropriate edition and all qualifying uses separately.

For §§303–306 check accessory status, religious use, association with dining,
educational grades, day care ages and hours, and special exclusions. Count
all holding cells together under §304.5 item 4 and verify the statutory
definition, smoke barrier, suppression and detection independently. Confirm
the basis of alcohol content with the authority. Treat every number as one
condition of the selected claim.

### Egress projection boundaries

[OFC §§1003.3.2–3, printed page 191](https://shop.iccsafe.org/media/wysiwyg/material/5141L25-Sample.pdf#page=3)
use different metric height pairs for post and horizontal projections.
The upper bound is exclusive for post overhang and inclusive for horizontal
reach. The between-post spacing trigger is strict. Check the selected
unit basis and applicable handrail provision with the authority. Record
any unresolved exemption as `alternateOrException`.

### Simplified building method

The [BCD commercial energy page](https://www.oregon.gov/bcd/codes-stand/Pages/energy-commercial-compliance.aspx)
links the [envelope](https://www.oregon.gov/bcd/codes-stand/Documents/oeesc-simple-building-envelope.pdf),
[HVAC](https://www.oregon.gov/bcd/codes-stand/Documents/oeesc-simple-building-hvac.pdf)
and [lighting](https://www.oregon.gov/bcd/codes-stand/Documents/oeesc-simple-building-lighting.pdf)
worksheets alongside the 2025 OEESC. The forms omit the year in their
titles. Confirm the exact form and code cycle before use. The
[evidence register](../../audit/oeesc-project-evidence.csv) pins each PDF.
Check HVAC system eligibility, lighting controls and power, envelope
performance, required credits, amendments and exceptions separately.
These are state worksheet checks. The underlying standard still needs
independent verification.

The [BCD simplified HVAC checklist](https://www.oregon.gov/bcd/codes-stand/Documents/oeesc-simple-building-hvac.pdf)
contains selected system criteria on pages 1 and 2. Verify the off-hours
sequence against both referenced control provisions, separate residential
and guest-room cases, check heat pump exclusions and coordinate the
[Oregon HVAC amendment checks](EnergyHVAC.lean). The checklist cannot
establish the correctness of manufacturer data or control programming.

[Part I of the BCD lighting worksheet](https://www.oregon.gov/bcd/codes-stand/Documents/oeesc-simple-building-lighting.pdf#page=1)
uses a strict interior density comparison. Equality fails that particular
worksheet condition. Keep garage, exterior and interior calculations
separate. Confirm method eligibility, all control requirements, applicable
alteration provisions and credits before relying on the worksheet.

[Lighting worksheet Parts IIA–IIC](https://www.oregon.gov/bcd/codes-stand/Documents/oeesc-simple-building-lighting.pdf#page=2)
supply separate office, retail and school control checks on pages 2–4.
The space shutoff allowance leaves the additional controls in force.
Treat mixed sensor modes, uncovered parking, omissions from the worksheet
and uncertain method eligibility as separate review items.

[Lighting worksheet Part IID](https://www.oregon.gov/bcd/codes-stand/Documents/oeesc-simple-building-lighting.pdf#page=5)
and the uncovered garage note on page 1 inform the exterior lighting
checks. Verify the allocation of the site allowance before interpreting a
zone result. The power screen excludes linear entry allowances. Immediate
setback counts as zero elapsed seconds when explicitly documented.

### Portland dryer vent determination

[Portland BOD 19-08](https://www.portland.gov/ppd/code-policy/building-official-determinations/bod-19-08-dryer-vent-screening)
and its [two-page PDF](https://www.portland.gov/ppd/code-policy/documents/bod-19-08-dryer-vent-screening/download)
support [six local conditions and a remaining review](../../audit/portland-dryer-louver.csv).
The May 2024 revision predates the selected OMSC edition. Require permit-specific
confirmation. The register uses page 1 of the hashed PDF for A–G. The
annual cleaning recommendation does not trigger failure. Confirm the fin
spacing convention and compare the actual assembly with the diagram.

[Portland BOD 06-01](https://www.portland.gov/ppd/code-policy/documents/bod-06-01-parking-garage-headroom/download)
provides [six conditions](../../audit/portland-bod-06-01.csv) for the parking
garage exception. The checks use the dimensional criteria on page 1 for
a reviewed 2025 OSSC permit. Confirm continued applicability, the relevant
head edge and any required city or fire approvals. Keep accessible route
and vehicle clearance reviews separate.

### Portland determination index

The [local register](../../audit/portland-determinations.csv) covers the
37 unique identifiers on [Portland's Building Official Determinations
page](https://www.portland.gov/ppd/code-policy/building-official-determinations).
Search with `portlandDeterminations`. City determinations can describe
optional arrangements and can predate the project code edition. A source
match identifies the reviewed document only.

Run `python tools/portland_determinations.py` to verify the cached listing,
detail pages and PDF identities against the register. Use `--fetch` to
populate missing private files. Check changes independently before
updating the snapshot hash. Only metadata and original check logic belong
in the public index and rules.

[Portland BOD 97-01](https://www.portland.gov/ppd/documents/bod-97-01-separate-electrical-services/download)
supports [two partial checks](../../audit/portland-bod-97-01.csv) of the
service separation alternative. Confirm its use with the applicable OESC
Article 230 and OSSC Chapter 7. Verify opening protection, penetrations,
listed assembly details, all joints and other service requirements separately.

[Portland BOD 19-09](https://www.portland.gov/ppd/code-policy/documents/bod-19-09-air-admittance-valves/download)
covers [commercial and industrial valve alternatives](../../audit/portland-bod-19-09.csv).
The [city page](https://www.portland.gov/ppd/code-policy/building-official-determinations/bod-19-09-air-admittance-valves)
and PDF disagree on the May 2024 revision day. Use the registered PDF
hash and confirm applicability to the 2026 OPSC permit. The city cites
both performance standards. Check the [ASSE application categories](https://asse-plumbing.org/standards/product-standards/)
and confirm the required editions and treatment of a single applicable
standard with Portland. The checker does not substitute a later edition.

[BCD plumbing SAM 07-01](https://www.oregon.gov/bcd/codes-stand/Documents/sam-07-01-airadmittancevalves.pdf#page=3)
is record 13 in the [agency index](../../audit/building-supplements.csv).
Record 12 shares its number and covers child care. The residential valve
checks use page 3 of the October 2026 revision. For item 10 verify the
2009 editions of NSF 14 and either ASSE 1050 or ASSE 1051 for the
application. Certification and product conformity are external evidence.
Keep the Portland commercial determination separate.

[BCD SAM 24-02](https://www.oregon.gov/bcd/codes-stand/Documents/sam-24-02-smartthermostat.pdf#page=2)
is record 105. The January 2024 memo uses N1105.1.4.2 in its introductory
references and N1105.4.1.2 for the operative heading on page 2. Confirm
the 2023 ORSC provision before using the check. The SI route distinguishes
an inclusive heating limit from a strict cooling limit. The published
customary values require a separate basis review.

[BCD plumbing SAM 08-02 / 08-04](https://www.oregon.gov/bcd/codes-stand/Documents/sam-08-02-08-04-greywaterreusesystems.pdf#page=3)
combines two decisions. The [supplement index](../../audit/building-supplements.csv)
lists it as 08-02 under record 15. Record 14 concerns traffic signals.
Use the October 2026 revision for this 2026 OPSC review. Page 3 items
17–19 supply the marking checks. The model review covers repeated markings
on straight pipes with explicit evidence of the identification method.

The [holding tank checks](GrayWater.lean) refer to the same plumbing
decision, page 2 for the scope and items 1–12 and page 3 for items 13–16.
Verify listed equipment against the named standard editions or the
accredited program. Obtain the installation documents, inspection and
flow test records, discharge approvals where applicable and the vent
sizing calculation under OPSC Table 703.2. The screen records the
reviewer's determination on the calculation. It does not implement that table.

[Oregon Table 2-L](https://www.oregon.gov/bcd/codes-stand/Documents/24elevcode-table-2L-2024Jan.pdf#page=1)
§2.7.3.2.2 supplies the rooftop passage trigger and the Oregon lighting
addition. The check uses the selected printed units independently. Review
ASME A17.1-2019 §2.10.2 for each railing. The site inspection must also
establish the governing roof section and route to the elevator space.

[Oregon Table 2-B](https://www.oregon.gov/bcd/codes-stand/Documents/24obpvsc-table2B.pdf#page=1)
Part 1 §§2.3.3(a) and 3.3.4(a) have different battery provisions.
Check the operating classification against the original units. The power
boiler side limit also uses a different printed SI value from the heating
boiler side limit. Confirm the manufacturer route and any jurisdictional
decision separately. Section 1.6.3 strikes the former exit test and
refers exit review to OSSC Chapter 10.

[Oregon Table 2-L, page 2](https://www.oregon.gov/bcd/codes-stand/Documents/24elevcode-table-2L-2024Jan.pdf#page=2)
supplies the equipment-room sign and lighting provisions (§§2.7.3.4.8
and 2.7.9.1.1) and the equipment and security checks (§§2.8.1 and
2.8.1.2). Verify the exact legend at the source. The inventory links
the latter checks to the parent heading alongside the drain provision.

[Oregon Table 2-L, page 3](https://www.oregon.gov/bcd/codes-stand/Documents/24elevcode-table-2L-2024Jan.pdf#page=3)
identifies separate room checks in §5.3.3.1 and hoistway checks in
§5.3.3.2. The §5.4.16 inventory entry links the room checks for
confirmed inclined applications. Control rooms, other machinery and
control spaces, and inclined hoistways still need individual review.

[Oregon Table 2-L, page 4](https://www.oregon.gov/bcd/codes-stand/Documents/24elevcode-table-2L-2024Jan.pdf#page=4)
§7.1.7.4 supplies the dumbwaiter route checks. The rule uses its own
access provisions. The fixed ladder and stair checks require separate
reviews against Oregon OSHA and §2.7.3.3.4 respectively.

[Oregon Table 2-L, page 2](https://www.oregon.gov/bcd/codes-stand/Documents/24elevcode-table-2L-2024Jan.pdf#page=2)
§2.27.3.2.1 covers Phase I detector locations, selection and the referral
to NFPA 72. The outdoor lobby qualification and operation check come from
[page 3](https://www.oregon.gov/bcd/codes-stand/Documents/24elevcode-table-2L-2024Jan.pdf#page=3)
§2.27.3.2.8(a). The same page supports the exception and location checks
in [RecallControl](RecallControl.lean) under paragraphs (b) through (e).
Verify fault operation, approved alternatives, the complete equipment
inventory and the unamended base standards separately.

[Oregon Table 2-B, page 1](https://www.oregon.gov/bcd/codes-stand/Documents/24obpvsc-table2B.pdf#page=1)
Part 1 §4.3.2(a) supplies the qualitative vessel access check and the
plate review trigger for installation or added insulation. [Page 2](https://www.oregon.gov/bcd/codes-stand/Documents/24obpvsc-table2B.pdf#page=2)
§4.3.3 covers piping effects and refers to the specialty code for
installation. Verify remaining NBIC provisions and the applicable piping
standard independently.

[Oregon Table 2-B, page 2](https://www.oregon.gov/bcd/codes-stand/Documents/24obpvsc-table2B.pdf#page=2)
supports the pressure history checks. Part 2 §1.7 covers retention and
marking at scrapping. Section 2.3.6.11(b)(1) concerns cycle records for
designs with a fixed count, with an inclusive 10,000 psi threshold.
Confirm the inspection pressure basis against the applicable NBIC edition.
For §4.2.1(c), omit excluded items 1 through 6 and retain the separate
equipment results review. Part 3 §3.4.1 concerns reductions in MAWP.
Confirm compliance with the referenced NBIC provisions independently.
See [NIST Appendix B.8](https://www.nist.gov/pml/special-publication-811/nist-guide-si-appendix-b-conversion-factors/nist-guide-si-appendix-b8)
for pressure unit conversions.

### Boiler and pressure vessel inspection schedules

Table 2-B Part 2 §1.5.2.1 refers to
[OAR 918-225-0570](https://secure.sos.state.or.us/oard/viewSingleRule.action?ruleVrsnRsn=243647).
The inventory has one entry per numbered subsection. To see them,
send `{"action":"buildingInventory","discipline":"boiler","prefix":"OAR 918-225-0570"}`.

The March 2025 Board of Boiler Rules packet includes a 2023 compilation.
[Page 28](https://www.oregon.gov/bcd/boards/Documents/boiler-20250304-agenda.pdf#page=28)
gives an external inspection interval for the residual unfired vessel
category in subsection (9). The internal waiver list in (13) omits that
category. The four-year row in [Table 1-B on page 38](https://www.oregon.gov/bcd/boards/Documents/boiler-20250304-agenda.pdf#page=38)
also lists internal inspection with a potential waiver. Confirm the current
attachment, vessel classification and internal inspection duty with BCD
before computing a due date. The inventory flags the discrepancy under
(9), (13) and (16). It does not schedule inspections.

The [interval checks](InspectionCycle.lean) use the OctoberRules 077
snapshot of (1) through (11). The source hash in the register covers the
UTF-8 rule text, including its notes. It is independent of the board packet.
Check the edition in force for both inspections and confirm the agency's
calendar basis. The comparison measures a historical gap. It does not
establish how BCD calculates deadlines or permit expiration.

For external boiler inspections, review normal operation under
[OAR 918-225-0560(1)(b)](https://secure.sos.state.or.us/oard/viewSingleRule.action?ruleVrsnRsn=250406)
along with the pressure requirement. Confirm any internal boiler extension
under [OAR 918-225-0590](https://secure.sos.state.or.us/oard/viewSingleRule.action?ruleVrsnRsn=323404).
The packet shows the earlier provisions on pages 27 and 29. For
extensions use the rule as amended effective April 1, 2025. The
[board memo on page 115](https://www.oregon.gov/bcd/boards/Documents/boiler-20250304-agenda.pdf#page=115)
explains the change to the shutdown schedule.
Review alternate inspection methods and the inspector's actual waiver
decision under (13). Additional orders under (14) can affect either kind.

### Beverage service and periodic inspection

Read [ORS 480.525(4) and 480.560(1)](https://www.oregonlegislature.gov/bills_laws/ors/ors480.html)
before applying OAR 918-225-0570(7). The statutory classification governs
the periodic inspection question independently of the amount of product.
Product volume and portability matter for installation duties. Check the
actual installation permit and inspection separately for the larger
nonportable service tank route.

The [June meeting minutes](https://www.oregon.gov/bcd/boards/Documents/boiler-20260901-agenda.pdf#page=4)
and [September discussion](https://www.oregon.gov/bcd/boards/Documents/boiler-20261201-agenda.pdf#page=6)
record questions about how the division treats CO2 storage for dispensing
beverages. These discussions do not settle individual classifications.
Obtain a determination before applying a periodic interval to such a
vessel. Neither IFC type nor pressure, vessel capacity or a dispensing
connection alone resolves the statutory terms.

### Pressure piping work

[OAR 918-225-0570(12)](https://secure.sos.state.or.us/oard/viewSingleRule.action?ruleVrsnRsn=243647)
covers work events. See also the [board compilation, page 28](https://www.oregon.gov/bcd/boards/Documents/boiler-20250304-agenda.pdf#page=28).
Review [ORS 480.515 and 480.560(2)](https://www.oregonlegislature.gov/bills_laws/ors/ors480.html)
for nonboiler external piping. The statutory classification depends on
a referenced historical standard. Confirm it independently before applying
the installation-only limit. Review owner-user welded repairs separately
under [OAR 918-225-0720](https://secure.sos.state.or.us/oard/viewSingleRule.action?ruleVrsnRsn=227211).
The program findings rely on a reviewer for ASME Section IX, Part QW.
Check personnel licenses, permits, inspector authority, delegated work
and other specialty code obligations separately.

The pressure piping definition in [OAR 918-225-0240(16)](https://secure.sos.state.or.us/oard/viewSingleRule.action?ruleVrsnRsn=280603)
names four standards. The [refrigerant rule](https://secure.sos.state.or.us/oard/viewSingleRule.action?ruleVrsnRsn=267777)
points to paragraph (2)(e) and the [process piping rule](https://secure.sos.state.or.us/oard/viewSingleRule.action?ruleVrsnRsn=267778)
points to (2)(d). In the [2024 adoption list](https://secure.sos.state.or.us/oard/viewSingleRule.action?ruleVrsnRsn=317804)
B31.5 and B31.3 are at (2)(f) and (2)(e), respectively. The checks
require a reviewed decision on this discrepancy. Confirm refrigerant
classification under the applicable ASHRAE 34 edition and review remaining
mechanical code requirements. Confirm the owner's Category M designation,
joint boundaries, assembly methods, package exclusions and structural code
referral for process piping. LPG is outside that process definition.
Check the process inspector definition in 918-225-0240(19) and the
inspection, delegation and reporting duties in OAR 918-225-0562.
Review any additional directions separately. The pressure piping checks
assume the common scope and exception confirmations include statutory
exemptions and specialty code conflicts.

### Electrical exceptions

[2026 OESC Table 1-E, page 14](https://www.oregon.gov/bcd/codes-stand/Documents/26oesc-table1-E.pdf#page=14)
supports the panelboard protection paths and the outdoor disconnect
exception for zonal ductless systems. Check the dated 408.36 amendment
alongside 230.71 on pages 7–8. Resolve the governing date under
OAR 918-305-0020. Verify 408.14, the rest of Article 408 and ordinary
440.14 requirements independently. [Interpretation 09-01](https://www.oregon.gov/bcd/codes-stand/Documents/interp-09-01-el-hvac-disconnect.pdf)
addresses an earlier edition. Its indoor switch analysis is separate.

For outlet and pump checks compare [Table 1-E, pages 13 and 14](https://www.oregon.gov/bcd/codes-stand/Documents/26oesc-table1-E.pdf#page=13)
visually. Both weather rows delete the higher voltage rating. The tamper
resistance row retains it. Confirm Oregon product certification under
90.4(D) on page 1, the remaining exceptions and all other covered locations.
Check 210.8, any special occupancy rules and the permitted protection
methods separately from the pump exception under 422.5(A)(6).


### NEC interim amendments

The [source register](../../audit/oesc-2026-tias.csv) tracks all seven
numbers in [Oregon Table 1-E, page 1](https://www.oregon.gov/bcd/codes-stand/Documents/26oesc-table1-E.pdf#page=1).
Dates in the register are NFPA publication events. Check the Oregon
election separately and avoid applying an amendment twice when a printing
already incorporates it. Two references need clarification.

- Oregon associates 500.30 and 505.30 with [26-4](https://docinfofiles.nfpa.org/files/AboutTheCodes/70/TIA_70_26_4.pdf).
  NFPA identifies 500.30(A) there and 505.30(A) in
  [26-6](https://docinfofiles.nfpa.org/files/AboutTheCodes/70/TIA_70_26_6.pdf).
  The latter is a comparison source only.
- Oregon identifies Table 510.10(A)(1) for [26-9](https://docinfofiles.nfpa.org/files/AboutTheCodes/70/TIA_70_26_9.pdf).
  NFPA identifies Table 501.10(A)(1). Keep both references pending
  confirmation from the authority.

Selected checks use [26-1](https://docinfofiles.nfpa.org/files/AboutTheCodes/70/TIA_70_26_1.pdf)
for pool motor outlets and drive outputs and [26-3](https://docinfofiles.nfpa.org/files/AboutTheCodes/70/TIA_70_26_3.pdf)
for converter output protection. Confirm listings, contact limits and
the referenced supply and outlet provisions separately. For PV systems,
read [26-2](https://docinfofiles.nfpa.org/files/AboutTheCodes/70/TIA_70_26_2.pdf)
with [Oregon Table 1-E, page 19](https://www.oregon.gov/bcd/codes-stand/Documents/26oesc-table1-E.pdf#page=19).
The reviewer determines the scope of the initiation requirement and
verifies the manufacturer's instructions. The [IFC examples](README.md#motor-protection-and-pv-rapid-shutdown)
show which facts come from the model and which require review.

[26-5](https://docinfofiles.nfpa.org/files/AboutTheCodes/70/TIA_70_26_5.pdf)
revises 501.15(B)(2). The marked replacement limits the method and
threading checks to specified conduit types. Verify the installation
against 501.10(B)(1) and the complete exception text before relying on
a seal assessment. [26-7](https://docinfofiles.nfpa.org/files/AboutTheCodes/70/TIA_70_26_7.pdf)
covers 506.30(A). Review 506.19 separately, along with the Oregon
certification and equipment suitability provisions on
[Table 1-E pages 1 and 15](https://www.oregon.gov/bcd/codes-stand/Documents/26oesc-table1-E.pdf#page=15).
The [IFC examples](README.md#classified-conduit-exits-and-bonding-points)
require a reviewed boundary or bonding point. Neither establishes the
hazard classification.

### Residential exhaust sources

The [2023 ORSC marked summary, pages 168–169](https://www.oregon.gov/bcd/codes-stand/Documents/23orsc-summaryofamendments.pdf#page=168)
supports [dryer and opening checks](README.md#2023-residential-dryer-exhaust-and-nearby-openings).
For M1502.6 the [May errata, page 4](https://www.oregon.gov/bcd/codes-stand/Documents/23orsc-errata.pdf#page=4)
correct the penetration cross-reference to Table M1601.1.1. The obstruction
check does not verify duct material, thickness, fireblocking or rating
preservation. Review dryer-specific opening clearances, including ventilated
soffits, and resolve the interaction with M1501.1 and M1504.3 separately.
Use the actual revised items in M1504.3. Its editorial callout omits
qualification details and the struck property-line item is excluded.

The [same summary, pages 168–169](https://www.oregon.gov/bcd/codes-stand/Documents/23orsc-summaryofamendments.pdf#page=168)
supports the [cooking exhaust checks](README.md#2023-residential-cooking-exhaust)
for M1503.1, M1503.2.1, M1503.3 and M1503.6. Use the surviving hood
clearance provision. The deleted cooking-surface dimension and deleted
fuel condition do not control these checks. Preserve the printed unit
alternatives separately. The makeup air trigger is strict. Review other
equipment options, duct material, M1503.5 fan sizing and its M1505.5
reference, M1503.6.1–2 installation details and other ventilation
obligations separately. These records cover domestic cooking only.

### Residential duct installation sources

See [2023 ORSC marked changes, pages 172–173](https://www.oregon.gov/bcd/codes-stand/Documents/23orsc-summaryofamendments.pdf#page=172)
and the [duct installation profiles](README.md#2023-residential-duct-installation).
M1601.1.2 retains pre-cover testing. The deleted tightness cross-reference
does not supply a test threshold. Under M1601.4.4 the metal route uses
a centre-spacing survey convention and treats the stated strap width as
a minimum. Confirm both conventions and any alternate support approval.
Check M1601.4.6 insulation under N1105.2 separately. The
[May errata, page 4](https://www.oregon.gov/bcd/codes-stand/Documents/23orsc-errata.pdf#page=4)
correct a dryer penetration reference to the M1601.1.1 table. That
correction does not establish duct material or penetration compliance.

For [cavity and return-air checks](README.md#2023-residential-cavities-and-return-air),
use the same marked summary on pages 172–173. Resolve the parent
M1601.1.1 provisions before excluding allowances for new work. Apply the
crawlspace plenum rule independently of the removed direct-connection
language in M1602.2. The revised third item in M1602.2 governs opening
sizing and the renumbered sixth item governs inter-dwelling discharge.
The unchanged items omitted from the summary remain open for review.

### Residential combustion and powered equipment

The [2023 ORSC marked summary, pages 174–176](https://www.oregon.gov/bcd/codes-stand/Documents/23orsc-summaryofamendments.pdf#page=174)
supports the [residential surveys](README.md#2023-residential-combustion-air-and-vent-safety)
for M1701.2, M1801.1.1, M1802.4 and M1903.1. Count the repeated M1903.1
on page 176 once. It supplies no kiln criteria. Check R102.4 listing
conflicts, the applicable R322 elevation and floodplain administrator
determination, and boiler jurisdiction separately. Do not transfer the
floodproofing alternative from another provision. Review generator
location, installation and electrical requirements under
[R330.1, page 85](https://www.oregon.gov/bcd/codes-stand/Documents/23orsc-summaryofamendments.pdf#page=85).
Confirm unchanged provisions and exceptions in the integrated edition.

For [indoor ceramic kiln ventilation](README.md#indoor-ceramic-kiln-ventilation)
use the [2023 ORSC marked summary, page 176](https://www.oregon.gov/bcd/codes-stand/Documents/23orsc-summaryofamendments.pdf#page=176).
M1904.1 sets the scope for all fourteen surveys. The earlier M1903.1
duplicate does not extend the generator checks to kilns. Route alternative
hood materials, listed exhaust blower claims and M1306 reductions for
review. Confirm the selected unit basis and any alternative method with
the authority responsible for the project.

### Common vent and masonry chimney sources

The [marked 2023 ORSC summary, pages 174–175](https://www.oregon.gov/bcd/codes-stand/Documents/23orsc-summaryofamendments.pdf#page=174)
supports the [two IFC surveys](README.md#common-vents-and-existing-masonry-chimneys).
Use a single pair of findings for M1804.3.2 item 6 and M1804.3.2.1 item 4.
The [Oregon replacement G2427.5.6.2, page 188](https://www.oregon.gov/bcd/codes-stand/Documents/23orsc-summaryofamendments.pdf#page=188)
points to both sections. The maximum-area comparison uses the sum of
the entering connector areas. Confirm this interpretation, effective
area measurement and the project unit basis. The two entry thresholds
use the published US and SI values independently. Review M1801.3.2 and
Chapter 10 in the integrated book. No reconstruction or replacement is
certified by the existing-condition survey.

### Residential heating sources

The [2023 Oregon marked summary, pages 177–179](https://www.oregon.gov/bcd/codes-stand/Documents/23orsc-summaryofamendments.pdf#page=177)
supports these [reviewed installations](README.md#residential-water-heating-hydronic-piping-and-fuel-oil).

- Page 177 covers M2001.4, M2005.1 and M2006.1. The flood check covers
  water heaters and controls. The deleted boiler language and deleted
  portable spa standard supply no tests. Confirm jurisdiction and obtain
  the separate plumbing, product, flood and cross-chapter determinations.
- Page 178 separates the hydronic and ground loop flood provisions
  (M2101.29.1 and M2105.22.1). Review R322 requirements independently.
  M2103.5 relies on a separate M2103.4 test record. The pour comparison
  assumes no additional tolerance beyond the reported uncertainty.
- Page 179 supports M2201.1 through M2201.3. The indoor survey uses a
  building total and distinguishes 2498 L from exactly 660 US gallons.
  Confirm that interpretation and unit basis for the project. NFPA 31
  conformity remains an external finding. Outdoor installations and the
  deleted underground product, separation, cover and corrosion provisions
  are outside these checks.

### Solar thermal sources

The [2023 ORSC summary, page 180](https://www.oregon.gov/bcd/codes-stand/Documents/23orsc-summaryofamendments.pdf#page=180)
retains the relief and freeze protection branches of M2301.2.3 and
M2301.2.6. The [collector survey](README.md#solar-thermal-loops) omits
the deleted warm-climate exception and the deleted potable system
cross-reference. Use Table R301.2 for the project winter design input.
The ICC 900/SRCC 300, M2301.2.6.1 and M2301.2.6.2 determinations require
independent records. Verify the rest of M2301 in the integrated edition.
M2302.1 directs photovoltaic work to R324 and the applicable electrical
code. Keep those reviews separate from thermal loop findings.

### Solar-ready sources

Use [R324.7.2–4 on page 77 of the 2023 marked summary](https://www.oregon.gov/bcd/codes-stand/Documents/23orsc-summaryofamendments.pdf#page=77)
with the [issued errata, page 1](https://www.oregon.gov/bcd/codes-stand/Documents/23orsc-errata.pdf#page=1).
The [panel survey](README.md#solar-ready-main-panels-and-attic-raceways)
checks a single dual-pole reservation and its identification. The
duplicate reservation was struck. Verify the actual panel and junction
box wording against the applicable edition. The reviewer must confirm
any installed or pending renewable system exception, approved documentation
of solar resource below 80 percent or approved infeasibility finding.
The roof area threshold uses 600 square feet or the printed 55.74 square
metres on the stated basis. Confirm definitions under R202, measurement
references, eligibility and official determinations independently.

### Rooftop PV siting sources

The [2023 ORSC summary, page 76](https://www.oregon.gov/bcd/codes-stand/Documents/23orsc-summaryofamendments.pdf#page=76)
supports the [R324.6.1–7 survey](README.md#rooftop-pv-siting-and-mechanical-clearances).
R324.6.6 uses a 762 mm equipment clearance. Check the horizontal
measurement convention for the project. Mechanical requirements,
municipal zoning and R322 remain independent determinations. Under
R324.6.7 the support check sends a distance exactly at the exclusion
boundary to review. The vertical gap check requires the reviewer to
verify the permitted extent of any module or rack intrusion and its
reference to the valley low point. It checks only the clearance
above the roof. Use one documented unit basis for the valley survey.

### PV firefighter access sources

The [2023 ORSC summary, pages 76–77](https://www.oregon.gov/bcd/codes-stand/Documents/23orsc-summaryofamendments.pdf#page=76)
provides R324.6.8.1 through R324.6.8.4.2. The [June 2023 BCD technical
bulletin](https://www.oregon.gov/bcd/codes-stand/Documents/techb-solarpv-pathways.pdf)
clarifies adjacent roof planes and the common attic boundary. Its examples
aid interpretation. Check the permit edition and site separately.

The [IFC survey](README.md#rooftop-pv-firefighter-access) excludes
integrated solar shingles from the solar roof plane classification.
Confirm the accessory use and separation from all habitable structures.
Route disputed occupancy, townhouse grouping and R324.6.9 approvals to
review. Treat the array area and linear dimensions as independently
verified inputs. Only the quarter-share comparison uses plan area
automatically. A valley distance equal to the exclusion boundary and
raceway crossings on a low-slope roof without a flat-roof determination
require review. Confirm whether the proposed measurement and intermediate
path arrangement are acceptable to the authority.

### Residential PV roof sources

Use the [2023 Oregon residential summary, pages 72–75](https://www.oregon.gov/bcd/codes-stand/Documents/23orsc-summaryofamendments.pdf#page=72),
[issued errata, page 1](https://www.oregon.gov/bcd/codes-stand/Documents/23orsc-errata.pdf#page=1)
and [BCD residential checklist 440-5952, May 2024](https://www.oregon.gov/bcd/Formslibrary/5952.pdf)
for the [survey](README.md#residential-pv-products-and-roof-attachments).
The two-page checklist reviewed here has SHA-256
`690f908de5225054993ef732cbe53d0b2e0551a37e39c948394c1817ab86c01b`.
The corrected rafter limit is a maximum. The checklist uses customary
units and excludes manufactured dwellings. No automatic conversion of
published alternatives is assumed. Page 74 continues the R324.4.1
sheathing and height requirements introduced on page 73.

Verify R324.3.1 product routes and laboratory credentials, applicable
Chapter 8 and R301 design checks, mounting figures, R902 classification
and Chapter 9 weather protection separately. Include installed panel
weight in the covered roof load review. Keep structural, electrical,
site plan and R324.6 reviews independent. The survey makes no decision
about submission waivers or permit authorization.

## Residential LP regulator sources

Use the [2023 ORSC adoption summary, page 187](https://www.oregon.gov/bcd/codes-stand/Documents/23orsc-summaryofamendments.pdf#page=187)
for G2421.3 and G2421.4.1. The latter replaces the crossed-out number
G2421.3.1. Do not use the deleted manifold option. The [May 2024 errata](https://www.oregon.gov/bcd/codes-stand/Documents/23orsc-errata.pdf)
have no G2421 entry. Verify the integrated edition and any subsequent changes.

Check G2401.1, G2403 and G2412 on pages 181, 182 and 184. Apply
[BCD interpretation 93-79](https://www.oregon.gov/bcd/codes-stand/Documents/interp-93-79-lppermitsinspection.pdf)
as updated October 2025, record 72 in the [supplement index](../../audit/building-supplements.csv).
Refer systems spanning the delivery boundary or involving utility oversight
to the relevant authorities. Verify the NFPA 58 class, impact protection
detail, material eligibility, G2421.4 and product instructions separately.
These screens cover a subset of G2421.4.1. Other gases and other regulator
classes can require vent review independently of this LP installation.

## Residential fuel gas inspection records

Use the [2023 ORSC summary, page 181](https://www.oregon.gov/bcd/codes-stand/Documents/23orsc-summaryofamendments.pdf#page=181)
for G2401.1 scope and G2401.2.1 activation, and
[page 186](https://www.oregon.gov/bcd/codes-stand/Documents/23orsc-summaryofamendments.pdf#page=186)
for the Oregon G2417 inspection and measurement provisions. The summaries
include deleted text. Distinguish the state replacement from the unadopted IRC
subsections on that page. Check the integrated edition for unaffected language.
Use the [LP delivery boundary](#residential-lp-regulator-sources) for LP records.

The ORSC exception names NFPA 58. Keep it separate from the NFPA 54 route in
the 2025 OMSC correction. Refer exceptional records and their implications
for inspection and service activation to the reviewing authority. Resolve
the gauge scale wording separately from the pressure and duration bands.
Lower-band gauge scale, ambiguous service pressures and pressure-loss
observations on welded or higher-pressure runs require independent review.

## Residential fuel gas pipe sources

The [2023 residential amendment summary](https://www.oregon.gov/bcd/codes-stand/Documents/23orsc-summaryofamendments.pdf#page=183)
identifies the G2411.1 electrical cross-reference on PDF page 183. Page 184
covers identification, material standards, sizing, joint sealant and concealed
fittings. Use the numbered G2414.8.3 provision despite the conflicting number
in the explanatory callout. Follow the [adopted column on page 185](https://www.oregon.gov/bcd/codes-stand/Documents/23orsc-summaryofamendments.pdf#page=185)
for G2415.11.1 and G2415.11.2. The adjacent rescinded amendment explains
the second G2415.11 heading in the locator index. Its former burial and
riser dimensions have no role in these checks. The underground corrosion
survey covers steel exposed to corrosive conditions. Verify other materials
and remaining clauses independently.

Also review G2415.17.1 on page 185 and G2418.2 on page 186. The summary
omits exceptions to G2412.9 and G2415.17.1 and part of the support provision.
Confirm them against the applicable integrated edition before clearing the
exception and scope gates. The [LP delivery boundary](#residential-lp-regulator-sources)
applies to these records. Verify actual electrical bonding, installation
approvals, sizing design, listings, inspection and maintenance independently.

## Residential garage heating equipment

Use the [2023 residential summary, pages 164–165](https://www.oregon.gov/bcd/codes-stand/Documents/23orsc-summaryofamendments.pdf#page=164)
for the M1307 provisions and the illustrative vehicle paths. The figure
alone cannot establish exposure, protection or approval. Confirm the
anchorage boundary in [BCD interpretation 25-02](https://www.oregon.gov/bcd/codes-stand/Documents/interp-25-02-outdoor-mech-equip.pdf).
Review independent outdoor installations under the separate support checks.
Water heater strapping and its plumbing references need separate review.

[Pages 181–183](https://www.oregon.gov/bcd/codes-stand/Documents/23orsc-summaryofamendments.pdf#page=181)
cover Chapter 24 scope, product acceptance, truss and engineered wood
modifications, designed combustion air and G2408 garage conditions.
Check [interpretation 94-05](https://www.oregon.gov/bcd/codes-stand/Documents/interp-94-05-productapprovals.pdf)
and the actual R104.11 decision for alternate approvals.

The mechanical ignition check includes a nonliving space with a direct
opening to a private garage. Oregon deleted that extension from the fuel
gas paragraph. Resolve chapter selection and any conflict independently.
Both provisions retain exception language omitted from the summary.
Verify the integrated edition before clearing these gates. The impact
exception to G2408.3 applies only to the appliance clearance check.

## Residential fuel gas makeup air

[Oregon's 2023 adoption summary, page 183](https://www.oregon.gov/bcd/codes-stand/Documents/23orsc-summaryofamendments.pdf#page=183)
shows the parent G2407.4 paragraph alongside Oregon's added G2407.4.1.
Check the [chapter scope on page 181](https://www.oregon.gov/bcd/codes-stand/Documents/23orsc-summaryofamendments.pdf#page=181)
and the integrated edition before using these conditions. The May 2024
errata and indexed supplements supplied no clarification of this trigger.

For G2407.4 review interference even at low exhaust rates. For G2407.4.1
review the building's combustion inventory, including fireplaces. Have the
reviewer resolve which appliances count given their draft arrangements and
separation from habitable space. Do not infer this from a fan type.
The quantitative screen uses one exhaust appliance and its corresponding
makeup air under the same operating conditions. It treats sufficient
quantity as available capacity at least equal to exhaust demand. Excess
capacity alone cannot establish safe operation or actual system balance.
Check simultaneous exhaust, pressure effects, equivalent duct areas and
the separate M1502 and M1503 requirements independently.

## Flood elevations for services and tanks

Use [2023 ORSC summary pp. 69–71](https://www.oregon.gov/bcd/codes-stand/Documents/23orsc-summaryofamendments.pdf#page=69).
R322.1.4 addresses the design flood elevation. Confirm the applicable
installation elevation independently under R322.2.1 or R322.3.2. Obtain
the administrator's determination, the site's vertical reference, the
applicable flood zone and a survey tying that elevation to model coordinates.
Do not substitute ground level, an arbitrary model origin or an unadjusted
base flood level. Review coastal construction and the applicability of
replacement work, including substantial improvements, for the project.

For R322.1.6 keep breakaway wall restrictions independent of elevation.
The marked source omits part of the exception. A below-level protection
claim needs the integrated edition, the referenced ASCE 24 edition and
design and installation evidence. Neither a water review nor a load
review settles the exception. For a gas furnace, review the separate
[G2404.7 exception on p. 182](https://www.oregon.gov/bcd/codes-stand/Documents/23orsc-summaryofamendments.pdf#page=182)
in the full edition before clearing it. The tank alternative is limited to
regulated aboveground tanks under R322.2.4. Verify R101.2 and base flood
anchorage separately. Verify local adoption for detached tanks, fuel
jurisdiction and pressure vessel status before setting RegulatedTank.
The [coastal tank provision on page 72](https://www.oregon.gov/bcd/codes-stand/Documents/23orsc-summaryofamendments.pdf#page=72)
requires a separate elevation review. Verify the platform support route
and applicable R322.3 foundation design. Manufactured dwelling guidance
has a different scope.

[Chapter 20 on page 177](https://www.oregon.gov/bcd/codes-stand/Documents/23orsc-summaryofamendments.pdf#page=177)
directs boiler review to the state program. Confirm jurisdiction separately
for heating equipment in garage reviews. An IFC classification alone cannot
establish whether an item is regulated as a boiler or a water heater.
Route other exceptions, including any electrical allowance, for review
against the integrated edition. Independently check breakaway wall
connections even where a protection exception may apply.
