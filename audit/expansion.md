# Oregon city expansion, December 13, 2026

The [80-city inventory](expansion.csv) covers the five acquisition groups from
the [original leads](../tools/expansion-cities.csv). Each was missing a dedicated
code book in the [core inventory](cities.csv). The 80 now have source text and
a dedicated book in [standard city lookup](city-code-coverage.csv), heading search and the offline JSON API. The [other 29](expansion-remaining.csv) remain outside
this batch. This work leaves the original release counts and the separate
review of incomplete code books unchanged.

## What is available

- **7 compilations** cover Donald, Gold Beach, Lafayette, Reedsport, Stayton,
  Vale and Woodburn. A compilation may be dated or omit separately published
  ordinances. Woodburn's source is an ordinance compilation.
- **69 partial collections** include municipal code sections, ordinances and
  development codes. Coverage varies from a single ordinance to multiple titles.
  Albany and St. Helens cover parts of Title 1. Metolius has chapter excerpts.
  Elgin has a charter and an archived amendment.
- **3 historical collections** use the University of Oregon's archived adoption
  packets for [Grass Valley](https://scholarsbank.uoregon.edu/items/ac293f8f-5c8e-48a2-b79e-748eb0501ea6),
  [Malin](https://scholarsbank.uoregon.edu/items/41b672e4-fa19-46f8-8064-6ef59998bfbd)
  and [Ukiah](https://scholarsbank.uoregon.edu/items/74e1d0a8-122a-4713-b352-8276731824f6).
  The selected packets contain ordinance text. They can also include cover
  sheets, exhibits and supporting material.
- **1 charter-only collection** contains the [Greenhorn charter](https://www.orcities.org/application/files/1115/7420/7324/Greenhorn_05.pdf).
  A municipal code or ordinance register is still needed.

The [source ledger](expansion-sources.csv) lists 2,842 captured records from
45 cities, including second-pass OCR of existing scans, and 560 selected
records from the core across 49 cities. Fourteen cities have both. Records vary in size from one web section to an entire book.
The group column preserves how the search started, in order from saved books
through publisher sites, city directories, existing partial publications and
other local leads. The actual source URLs in the ledger supersede the initial
leads. For example, Coburg's original link went to municipal court. The
[city zoning code](https://www.coburgoregon.gov/media/8161) is the source used here.

### Scope checks

The [Haines city directory](https://www.cityofhainesor.org/ordinances-resolutions--policies.html)
links its charter and dog ordinance. The city's homepage also hosts Baker County
Ordinance 2019-02. That county document remains in the original publication
archive and is excluded from the Haines code book. The posted street
rights-of-way document for Ordinance 109 has blank approval and signature
fields. Its enactment needs confirmation before inclusion.

For Ukiah, the [1979 archive](https://scholarsbank.uoregon.edu/items/940cde28-00f5-418d-aae9-d3e7b64f9b62)
also contains zoning, subdivision and mobile home park ordinances. Only the
ordinance portions contribute printed numbers. Repeated numbers within those
instruments remain separate.

## Reproduce a lookup

```lean
import Metro

#eval (Metro.lookup (.city "ashland") "1.04.010").map (·.map (·.kind))

#eval (Metro.Expansion.lookup (.city "ashland") "1.04.010").map
  (·.map (fun (r, e) => (r.document, e.source, e.text.take 150)))
#eval (Metro.Expansion.lookup (.city "ukiah") "Ordinance 45").map (·.size)
#eval (Metro.Expansion.document (.city "stayton") "Publication 1ffa9dd0231b3cc2").map
  (fun e => (e.source, e.text.length))
```

Use the [80 sample lookups](../tools/expansion-examples.csv) with the ordinary
`Metro.lookup` and JSON `lookup` actions. The 80 supplemental books provide
29,483 entries. Each retains its city, source and record kind. A missing number
returns an empty array. Repeated numbers stay separate.

- `web_section` identifies a publisher section body. Other entries are
  `municipal_text_candidate`, `municipal_ocr_candidate`, `charter_candidate`
  or `historical_candidate`. A text layer can also contain OCR errors.
- `Metro.Expansion.lookup` searches the broader [41,858 candidate ranges](expansion-sections.csv).
  It includes fragments that did not meet the [standard lookup filters](../tools/city_books.py).
  Those filters retain publisher bodies and use length, heading and wording
  checks for other candidates. A match still needs review against the original.
- `Metro.Expansion.document` retrieves the complete selected source by ID.
  The [source ledger](expansion-sources.csv) links to the publication.
  The separate LOCUS dataset does not contribute to these books.

These records do not encode all provisions as executable rules or establish
any edition's legal effect.

## Verification queue

1. Reconcile the edition, adoption date and subsequent amendments for each
   document. Check title lists against the city and any separate development
   code or zoning amendments. The seven compilations require the same review.
2. Resume the [4,238 missing web sections](expansion-web-gaps.csv) once the
   publisher permits more requests. The denominator is 6,360 operational
   section IDs from the [eight captured municipal.codes contents lists](../tools/expansion-contents.csv).
   Only publisher section bodies count toward this comparison. Maupin has all
   331 listed IDs. Ashland, Bend, Hood River, Maywood Park, Talent, Wood Village
   and Yoncalla returned HTTP 429 during follow-up. Reserved and other entries
   outside that list can still occur in chapter captures. This check does not
   cover other publishers, pending legislation, exhibits or the accuracy of the text.
3. Compare OCR, short pages, numbering, tables and maps to the originals.
   The ledger records text hashes and, where available, original file hashes
   and page counts. For new PDFs, scan and short page lists are one-based in
   [the source files](../Metro/Expansion/Sources). A scan flag indicates a page
   selected for OCR. Pages with fewer than 65 extracted characters merit a check.
   Character ranges use zero-based Unicode offsets with an exclusive end.
   PDF extraction may mistake a contents line or cross-reference for a heading.
4. Inspect [unmatched citations](expansion-unmatched.csv) and
   [ambiguous citations](expansion-ambiguous.csv) separately. Each row gives a
   source, target, character offset and context. The scan looks for explicit
   section and chapter references with dotted or hyphenated numbers and bare
   three-part dotted numbers. It skips recognizable headings and common
   external authority prefixes. It tests exact candidate numbers within the
   same city across all selected editions. A unique hit can still point to the
   wrong edition or code. Missing text, OCR, renumbering and external references
   can all cause apparent gaps. Confirm the underlying law before reporting an
   error to the city.
5. Run the offline checks from the repository root.

```sh
python tools/expansion.py --check
lake build Metro
lake env lean --run tools/CheckExpansion.lean
python tools/index_law.py
python -m unittest discover -s tools -p 'test_expansion.py'
```

Run `python tools/expansion.py` to regenerate the indexes and reports from the
versioned source files, [core selections](../tools/expansion-reuse.csv) and
publisher contents. The optional [capture importer](../tools/import_expansion.py)
uses the maintainer's local browser and OCR cache. It is unnecessary for
offline builds. The Lean check reads every selected record, checks every range
against its source and runs a sample lookup in each city. See the
[licensing notes](../LICENSING.md) before redistributing source publications.
