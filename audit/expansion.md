# Oregon city expansion, December 13, 2026

The [80-city inventory](expansion.csv) covers the five acquisition groups from
the [original leads](../tools/expansion-cities.csv). Each was missing a dedicated
code book in the [core inventory](cities.csv). The 80 now have source text and
a searchable Lean index. The [other 29](expansion-remaining.csv) remain outside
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

The [source ledger](expansion-sources.csv) lists 2,835 captured records from
39 cities and 567 selected records already in the core from 52 cities. Eleven
cities have both. Records vary in size from one web section to an entire book.
The group column preserves how the search started, in order from saved books
through publisher sites, city directories, existing partial publications and
other local leads. The actual source URLs in the ledger supersede the initial
leads. For example, Coburg's original link went to municipal court. The
[city zoning code](https://www.coburgoregon.gov/media/8161) is the source used here.

## Reproduce a lookup

```lean
import Metro.Expansion

#eval (Metro.Expansion.lookup (.city "ashland") "1.04.010").map
  (·.map (fun (r, e) => (r.document, e.source, e.text.take 150)))
#eval (Metro.Expansion.lookup (.city "ukiah") "Ordinance 45").map (·.size)
#eval (Metro.Expansion.document (.city "stayton") "Publication 1ffa9dd0231b3cc2").map
  (fun e => (e.source, e.text.length))
```

Use the printed key from [section candidates](expansion-sections.csv) and the
city slug from the inventory. A missing number returns an empty array. Multiple
matches remain separate. The source's citation, heading and kind stay attached
to each excerpt. The document function returns the whole selected record.
These lookups have their own scope, separate from the core API and LOCUS.
They provide evidence for review. They do not encode all these laws as
executable rules or establish any edition's legal effect.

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
lake build Metro.Expansion
lake env lean --run tools/CheckExpansion.lean
```

Run `python tools/expansion.py` to regenerate the indexes and reports from the
versioned source files, [core selections](../tools/expansion-reuse.csv) and
publisher contents. The optional [capture importer](../tools/import_expansion.py)
uses the maintainer's local browser and OCR cache. It is unnecessary for
offline builds. The Lean check reads every selected record, checks every range
against its source and runs a sample lookup in each city. See the
[licensing notes](../LICENSING.md) before redistributing source publications.
