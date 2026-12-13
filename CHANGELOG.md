# Oregon Lean releases

## 0.6.0 · December 13, 2026

* Added nine [Irrigon code titles](audit/irrigon-titles.csv), a charter and
  181 ordinances and resolutions. Recorded the unavailable title and extraction
  warnings. Indexed 10,064 municipal publication ranges across 52 cities.
* Added [authority and constraint proofs](Oregon/Assessment.lean), an
  [ORS timeline](audit/ors-timeline.csv), numbering paths and citation leads.
  Nine additional chapter dates were recovered from printed declarations.
* Expanded the [JSON interface](API.md) and county parcel queries. Rebuild
  the SQLite index for schema 2. The [weekly workflow](.github/workflows/refresh.yml)
  now stages all 689 ORS chapter files and Portland zoning PDFs and checks
  outstanding local directories.

* Added [Portland parcel containment](API.md#live-map-evidence), coordinate
  lookup and a [review file](audit/portland-map-review.csv) for map symbols
  with county zoning or multiple chapter records.
* Added [Lean infill checks](API.md#portland-infill) for floor area,
  visitability and the Constrained Sites overlay.

## 0.5.0 · December 13, 2026

* Compared 10,685 municipal and county missing-body records. The new
  [review index](supplements/locus/review/README.md) identifies 5,118 distinct
  local numbers with secondary or archival text, 29 edition and duplicate alerts
  and 1,126 unmatched citation occurrences with possible target text.
* Added a [separate Lean import](MunicipalReview.lean) and JSON lookup that
  preserve original evidence, duplicate numbering, adoption notices and edition
  boundaries. The original citation audits remain unchanged.
* Added [Lebanon interpretation checks](Metro/Lebanon.lean) and verified
  classification and source joins in the release workflow.

## 0.4.0 · December 13, 2026

* Licensed original project software under [MIT](LICENSE). Added [source and data notices](LICENSING.md).
* Included all 42,106 Oregon records from [LOCUS v1.1](supplements/locus/README.md)
  in the default Lean build and full ZIP. The separately importable library and
  standalone download preserve the CC BY-NC 4.0 terms for these data.
* Added offline [JSON lookup](API.md#locus-lookup) with attribution and edition
  metadata, [4,142 distinct candidate matches](supplements/locus/body-candidates.csv)
  and a separate [8,144-row citation audit](supplements/locus/unmatched.csv).

## 0.3.0 · December 13, 2026

* Recovered 261 historical amendment texts and indexed 42,259 candidate sections
  across 105 city and 29 county archives. [Coverage and limitations](audit/progress.md)
  distinguish archive material from current municipal codes.
* Indexed 27,096 dates and clauses, 111,292 quoted definition candidates and
  3,846 explicit definition links. Added edition, suggested office and confidence
  to 9,707 review leads. Published [new occurrences](audit/new-unmatched-v0.3.0.csv)
  separately from the full [177,562-row audit](audit/unmatched.csv).
* Added Lean checks for selected site standards, local rent control, external
  dependencies and numeric conflicts. Extended the [JSON API](API.md).
* Added read-only weekly staging for selected official publications and a
  [separate optional importer](tools/locus.py) for noncommercial research.

## 0.2.0 · December 13, 2026

* Extended the December 12 snapshot to 800 books and 417,137 records. See
  [coverage](audit/coverage.md) for the distinction between texts, historical
  material, links and gaps. County books now contain at least some code or
  ordinance text for 32 counties. Municipal codes or local publications
  supply text for 178 cities.
* Added 54,449 historical appellate opinion texts, 3,635 LUBA entries with
  text, a separate contemporary judicial directory, building decisions and
  selected standards, regional documents, 36 federal statutory sections and
  2025 Title 24 CFR section records. These collections overlap in authority
  and time. They do not establish current law.
* Added [source queries](API.md), optional live GIS evidence, preliminary
  zoning and rental checks, dated evidence resolution, and source change
  monitoring. Added separate [amendment](audit/amendments.csv),
  [review](audit/findings.csv) and [rule text](audit/rule-changes.csv) exports.
* Added federal and district constructors to the Lean jurisdiction type.
  Consumers with exhaustive pattern matches should add cases for both.
  The Lake dependency name remains `portland`. The local FTS index must be
  rebuilt after updating.

## 0.1.0

Initial Oregon and Portland library, upstream Oregon declarations,
statewide municipal catalogue, publication snapshots and citation review.
