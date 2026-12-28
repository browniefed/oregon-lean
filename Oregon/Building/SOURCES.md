# Oregon building source checklist

Start with NFPA 70. A searchable PDF with the original layout is ideal when the
license permits local extraction and AI-assisted review. One book per file is
fine. There is no need to OCR, split or manually transcribe searchable PDFs.
For scanned books, include a searchable text layer if available. Preserve the
original pages so a reviewer can check tables, strikeouts and figures.

[ISBN lookup by edition and format](../../audit/building-isbns.csv) lists
publisher records checked December 28, 2026. Distinguish the 2023 residential
edition from 2026 and the combined IECC/90.1 volume from the Oregon amendments.
An ISBN identifies a publication. Check adoption, errata and access rights separately.

## First delivery

| Priority | Source | First items needed |
| --- | --- | --- |
| 1 | NFPA 70, 2026 NEC | §§90.4, 90.9, Article 100, §110.26 in full with Table 110.26(A)(1), its notes, exceptions, diagrams and related provisions. Include TIAs 26-1 through 26-5, 26-7 and 26-9 as identified by Oregon Table 1-E. |
| 2 | 2025 Oregon Mechanical Specialty Code | Chapters 1–3 including §§304 and 306, chapters 4–6, fuel gas appendix and referenced standards. |
| 3 | 2025 Oregon Structural Specialty Code | Chapters 1–3, 10–11, 16–23, 34 and 35. Chapter 35 is especially useful for identifying the exact editions of other standards. |
| 4 | 2026 Oregon Plumbing Specialty Code | Chapters 1–2 and 7 including §707, all tables and adopted appendices. Preserve local-option appendices separately. |
| 5 | 2025 Oregon Fire Code | Chapters 1–2 and 5 including §§503 and 507, fire apparatus access appendices, adoption notes and local changes. |
| 6 | ICC A117.1 | Confirm the edition against OSSC chapter 35. The [state development matrix](https://www.oregon.gov/bcd/codes-stand/Documents/2025-ossc-matrix.pdf#page=10) points to 2017. Start with routes, parking, doors, maneuvering clearances and toilet rooms. |
| 7 | ANSI/ASHRAE/IES 90.1-2022 | Start with independently authorized findings on §11.5.1, Table 11.5.1-1 footnotes, project adjustments, eligibility and exceptions. Observe the [publisher's AI restrictions](https://www.ashrae.org/technical-resources/standards-and-guidelines/read-only-versions-of-ashrae-standards). |
| 8 | 2026 and 2023 Oregon Residential Specialty Codes | Chapter 1, scope, definitions, low-rise mechanical and energy provisions, referenced standards and phase-in rules. |

For complete coverage, obtain the remaining chapters of each book, adopted
appendices, errata and dated supplements. Prefer integrated Oregon editions.
[Oregon's public amendments](https://www.oregon.gov/bcd/codes-stand/Pages/adopted-codes.aspx)
and ORS/OAR snapshots already in the project do not need another copy.
For referenced structural standards start with ASCE/SEI 7-22 and check
the [OSSC errata](https://www.oregon.gov/bcd/codes-stand/Documents/25ossc-errata.pdf)
before selecting editions for existing buildings. Record the title, edition,
printing or revision date, source, and scope of authorized use alongside each file.

## Restricted sources

Read-only access and permission to process or redistribute text are separate.
Check [ICC's terms](https://www.iccsafe.org/about/terms-of-use/) and each source's
permissions. Keep restricted material outside the intake folder. Where authorized,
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

The tool reads PDFs locally, checks for encrypted or extraction-disabled files
and writes per-page text blocks with coordinates and hashes under
`.sources/building-intake/extracted/`. It flags sparse pages for manual review.
Page numbers are PDF ordinals. Verify printed pagination, column order, units,
footnotes, figures, change markings and exceptions against the original. The
output is private working material. It never marks a provision verified.
