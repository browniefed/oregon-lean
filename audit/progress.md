# Seven workstreams in Oregon Lean

For work after v0.6.0, use the [current project TODO](../TODO.md) and
[combined city and county queue](local-todo.csv). The figures below describe
earlier releases, including the original 109-city gap.

The seven workstreams have executable or reproducible deliverables in 0.6.0.
The [snapshot manifest](snapshot.json) records counts and checksums.
The final column identifies evidence or decisions that require independent
review. No build result certifies statewide completeness or legal effect.

| Area | Delivered and checked | Human investigation |
|---|---|---|
| 1. Legal coverage | [802 books](coverage.md), [277 local scopes](jurisdictions.csv), [10,064 municipal PDF section candidates](publication-sections.csv) across 52 cities. Nine [Irrigon titles](irrigon-titles.csv) and 182 additional publications join the core. | [Local gaps](jurisdiction-review.csv) include 109 cities and four counties without dedicated core code text, 10,685 missing entries and the incomplete Irrigon title set. Compare editions, OCR, incorporated standards and court treatment. |
| 2. Parcel zoning | [Portland containment and infill](../API.md#portland-site-checks), [public county polygons](../API.md#oregon-county-parcels), statewide and regional zoning intersections, and [map symbol tracing](portland-map-codes.csv). | Confirm parcel and legal lot equivalence, dates, exceptions, split zones and [map ambiguities](portland-map-review.csv). OWRD reported 13 participating counties during this check. Additional county service agreements and local rules vary. |
| 3. Authority and conflicts | [Lean assessment](../Oregon/Assessment.lean) checks active versions, scoped dependencies, cycles, displacement and incompatible conditions. Favorable results require unresolved issues to be absent. | Establish the common fact pattern, legal priority, relationship evidence, interpretation and controlling versions. |
| 4. Historical law | [52,366 change observations](ors-timeline.csv) link to chapter evidence. [8,594 numbering paths](ors-numbering.csv) preserve branches and possible reuse. [Historical sections](historical-sections.csv) retain their source editions. | [26 commencement cases](commencement-gaps.csv) need section-specific or external evidence. Review operative clauses, later enactments, election results and judicial orders before constructing law in force. |
| 5. Drafting review | [Unmatched occurrences](unmatched.csv), [additional leads](citation-leads.csv), [findings](findings.csv), [definitions](definition-links.csv) and [reporter leads](reporter-leads.csv) retain distinct evidence. The interval checker can test a proposed exception against all base conditions. | Compare the original pages and responsible offices. A candidate match does not correct the printed citation. |
| 6. Downstream use | [Lean library](../README.md#use-from-another-project), [JSON actions](../API.md), versioned SQLite schema 2 and [offline regressions](../tools/test_evidence.py). | Validate actual consumer facts, scope, version selection, attribution and intended use. Only specific properties have proofs. |
| 7. Publication updates | [Daily monitoring](../.github/workflows/monitor.yml), [weekly regeneration](../.github/workflows/refresh.yml) of city code, Charter, zoning PDFs and all 689 ORS chapter files, and [release checks](../.github/workflows/verify.yml). | Review all staged changes before publication. Other publishers still require source-specific ingestion. See the [directory checks](local-directories.csv) and [candidate links](local-directory-links.csv). |

## How to use the review files

Start with the [jurisdiction queue](jurisdiction-review.csv) for sources and
the [citation queue](findings.csv) for possible drafting problems. On
December 13, 2026 the initial 114 local directory checks yielded 32 pages
with candidate links, two PDFs, seven pages for inspection, 58 unavailable
responses and 15 state profiles without a local directory. These checks
precede the Irrigon import. The city listed ten titles. Its Title 3 link
returned HTTP 403 and the Title 10 PDF emitted extraction warnings.

The [OWRD public service](https://gis.wrd.state.or.us/server/rest/services/tax/Tax_Lots_Public_View_WGS84/FeatureServer/2)
provides participating-county geometry for review. Query `parcelCounties`
for current service coverage. No parcel polygons or owner records are
bundled in the collection.

## Citation changes in 0.6.0

All [234 new occurrences](new-unmatched-v0.6.0.csv) come from Irrigon.
The [municipal PDF leads](publication-leads.csv) identify 139 exact printed
numbers and 22 possible parent sections among those occurrences. The other
73 have no candidate in this index. Across all jurisdictions the same search
found one or more candidates for 7,679 occurrences. The [separate evidence
table](citation-leads.csv) covers 3,149 occurrences with a diagnostic,
statute numbering path or OAR edition lead. The tables may overlap.

## Review progress in 0.5.0

[Candidate texts](../supplements/locus/review/README.md) cover 5,118 of 10,679 distinct missing local section numbers. Verify the [29 alerts](../supplements/locus/review/edition-alerts.csv) first. Check the first-party sources before treating any lead as current. In 0.5.0 the 110 cities without core code text include Hood River and St. Helens, which have secondary LOCUS records. This leaves 108 cities without dedicated code text across either collection.

## Coverage changes in 0.3.0 and 0.4.0

The [planning archive](planning-documents.csv) now supplies text for 261 previous links, including 169 in the four counties above. This preserves the total record count. The [6,752 new unmatched occurrences](new-unmatched-v0.3.0.csv) all come from historical documents. They have no automatic effect on current-code findings.

The bundled [LOCUS collection](../supplements/locus/README.md) adds 42,106 records for 29 cities and three counties under CC BY-NC 4.0. Its [candidate table](../supplements/locus/body-candidates.csv) identifies 4,142 distinct missing numbers in Salem, Lebanon and Ontario with a matching heading and potential body. Confirm each edition before replacing missing text. The [8,144 unmatched occurrences](../supplements/locus/unmatched.csv) remain separate from core findings.
