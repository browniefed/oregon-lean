# Seven workstreams in Oregon Lean

Each workstream has working code or data. A successful build checks the encoded definitions and the integrity of the records. Completeness, currency and legal interpretation require separate review.

| Area | Verified in this edition | Remaining work |
|---|---|---|
| 1. Legal coverage | [800 core books](coverage.md) cover state publications and selected local, regional, judicial, agency, building, district and federal materials. [32 counties](counties.csv) and [131 cities](cities.csv) have some dedicated code text. | Obtain current codes for Deschutes, Douglas, Harney and Polk counties and 110 cities. Check 10,645 missing city bodies and 40 county entries. Verify completeness and editions everywhere, including incorporated standards and later judicial treatment. |
| 2. Parcel zoning | [Parcel queries](../API.md#live-map-evidence) check Portland boundary and zone containment and distinguish touch-only neighbors. [Map symbols](portland-map-codes.csv) link to zoning chapters. [Infill checks](../Portland/Title33/Infill.lean) add floor area, visitability and the Constrained Sites overlay to selected base standards. | Resolve [county and historical designations](portland-map-review.csv), split lots, legal lot boundaries, effective maps, other overlays, district rules and exceptions. Add parcel services and standards beyond Portland. |
| 3. Authority and conflicts | [Lean rules](../Oregon/Authority.lean) check supplied dependencies, a state rent-control restriction and mutually exclusive windows. The [resolver](../Oregon/Review.lean) also checks supplied priority and federal housing facts. | Establish applicability, controlling authority, delegation and interpretation for each rule and fact pattern. |
| 4. Historical law | [Session acts](session-chapters.csv), [date evidence](commencements.csv), [amendments](amendments.csv), [rule comparisons](rule-changes.csv) and [local historical sections](historical-sections.csv) are searchable or indexed. | Resolve [35 date reviews](commencement-gaps.csv). Consolidate section histories, operative clauses, referenda, transition rights and local repeals. |
| 5. Drafting review | [Unmatched occurrences](unmatched.csv), [prioritized findings](findings.csv), [definition chains](definition-links.csv) and [reporter leads](reporter-leads.csv) retain sources. | Compare original pages and editions, verify responsible offices and test conditional conflicts and unreachable exceptions individually. |
| 6. Downstream use | The [JSON interface](../API.md) and Lean library support lookup, cross-references, selected proofs and versioned snapshots. | Extend rule coverage and backwards-compatibility testing. Only specific properties have proofs. |
| 7. Publication updates | [Daily monitoring](../.github/workflows/monitor.yml), [weekly candidate builds](../.github/workflows/refresh.yml) and [tag checks](../.github/workflows/verify.yml) are configured. | Expand staged regeneration beyond Portland HTML and ORS chapters 90 and 197A. Review changed sources, extraction failures and legal effects before publishing. |

## Review progress in 0.5.0

[Candidate texts](../supplements/locus/review/README.md) cover 5,118 of 10,679 distinct missing local section numbers. Verify the [29 alerts](../supplements/locus/review/edition-alerts.csv) first. Check the first-party sources before treating any lead as current. The 110 cities without core code text include Hood River and St. Helens, which have secondary LOCUS records. This leaves 108 cities without dedicated code text across either collection.

## Coverage changes in 0.3.0 and 0.4.0

The [planning archive](planning-documents.csv) now supplies text for 261 previous links, including 169 in the four counties above. This preserves the total record count. The [6,752 new unmatched occurrences](new-unmatched-v0.3.0.csv) all come from historical documents. They have no automatic effect on current-code findings.

The bundled [LOCUS collection](../supplements/locus/README.md) adds 42,106 records for 29 cities and three counties under CC BY-NC 4.0. Its [candidate table](../supplements/locus/body-candidates.csv) identifies 4,142 distinct missing numbers in Salem, Lebanon and Ontario with a matching heading and potential body. Confirm each edition before replacing missing text. The [8,144 unmatched occurrences](../supplements/locus/unmatched.csv) remain separate from core findings.
