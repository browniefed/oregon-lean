# Oregon Lean releases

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
