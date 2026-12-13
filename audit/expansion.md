# Oregon city expansion, December 13, 2026

The [100-city inventory](expansion.csv) adds dedicated books for 100 of the
109 cities without one in the [core inventory](cities.csv). These books are
available in [standard city lookup](city-code-coverage.csv), heading search
and the offline JSON API. The original release and the separate review of
incomplete core books retain their original counts.

## Handoff for the last 29 cities

The [city-by-city handoff](expansion-handoff.csv) includes a lead, an Oregon
Blue Book profile and a specific next step for each city. The first nine rows
are [cities still missing a book](expansion-remaining.csv). A city may already
have planning or transportation documents in the core collection.

The [PDF manifest](expansion-files.csv) has direct download links, page counts
and SHA-256 hashes for 59 originals. Match its document IDs to the
[source ledger](expansion-sources.csv). The 28 published and 23 archived
files contributed text. Four more need confirmation of adoption and four
are background documents. Both groups have blank document IDs. Original
PDFs stay outside Git. The repository stores the text used by Lean.

- Six cities gained partial collections. Huntington, Moro, Mount Angel,
  St. Paul, Unity and Willamina have published code, charter or ordinance text.
- Fourteen gained historical collections only. For example, Imbler's archived
  packet begins with a county enactment. The city book includes the later
  city ordinance 2-2005. [Selected instruments](../tools/expansion-instruments.csv)
  pin the start, exclusive end and SHA-256 of the chosen text in each packet.
  Only those spans contribute to the new archive indexes and citation review.
  The full packets remain available through `Metro.Expansion.document`.
- For the nine others, get the city clerk's current ordinance register, code or
  charter and any separate land use code. Ask for the adoption record, including
  later amendments and incorporated exhibits. Record the source URL or custodian,
  received date, publication date and original file hash. Check for duplicates
  against the [source ledger](expansion-sources.csv) before importing.

[Mount Angel](https://ecode360.com/MT4974) has 523 numbered code entries and
46 charter sections. Use `Charter 1` through `Charter 46` to distinguish charter
numbers from code sections. The [five separately posted ordinances](https://ecode360.com/MT4974/laws)
remain separate from the compiled text. For example, look up `Ordinance 783`
alongside the sidewalk café provisions. Some PDF packets repeat the text in
meeting materials. The selected initial pages are identified by `firstPage`,
`pages` and `filePages` in the source JSONL. Hashes identify the entire PDF.
Whole ordinance and section entries can overlap. Counts measure records.

Of 216 unmatched Mount Angel citations, 213 explicitly refer to the 1993
code and have a [cross-reference lead](mount-angel-crosswalk.csv). The
[publisher's prior code table](https://ecode360.com/43325391) supplies the
[304 mappings](../tools/mount-angel-1993.csv), including ranges and repeals.
Each lead retains the original document and character offset. All occurrences
remain in the unmatched report so a reviewer can check the applicable edition.
The three without a mapping are `1-13`, `92.06` and `33.33`. Check the
[ordinance dispositions](mount-angel-ordinances.csv) against the
[publisher's table](https://ecode360.com/43328360) and subsequent amendments.
The two tables are review aids and do not supply the underlying enactments.

The posted copies of [Prairie City 2026-01](https://prairiecityor.gov/ordinances/),
[Rufus 2026-01](https://cityofrufus.gov/public-docs) and
[Moro 246 and 258](https://cityofmoro.net/local-government) have blank passage
fields. They are excluded pending confirmation. A blank field alone does not
establish whether an ordinance passed. The handoff also flags unclear numbers
in historical scans. Confirm the originals before citing them.

## What is available

- **7 compilations** cover Donald, Gold Beach, Lafayette, Reedsport, Stayton,
  Vale and Woodburn. A compilation may be dated or omit separately published
  ordinances. Woodburn's source is an ordinance compilation.
- **75 partial collections** include municipal code sections, ordinances and
  development codes. Coverage varies from a single ordinance to multiple titles.
  Albany and St. Helens cover parts of Title 1. Metolius has chapter excerpts.
  Elgin has a charter and an archived amendment.
- **17 historical collections** use University of Oregon archives. These include
  [Grass Valley](https://scholarsbank.uoregon.edu/items/ac293f8f-5c8e-48a2-b79e-748eb0501ea6),
  [Malin](https://scholarsbank.uoregon.edu/items/41b672e4-fa19-46f8-8064-6ef59998bfbd)
  and [Ukiah](https://scholarsbank.uoregon.edu/items/74e1d0a8-122a-4713-b352-8276731824f6).
  The selected packets contain ordinance text. They can also include cover
  sheets, exhibits and supporting material.
- **1 charter-only collection** contains the [Greenhorn charter](https://www.orcities.org/application/files/1115/7420/7324/Greenhorn_05.pdf).
  A municipal code or ordinance register is still needed.

The [source ledger](expansion-sources.csv) lists 3,439 captured records from
51 cities, including second-pass OCR of existing scans, and 583 selected
records from the core across 66 cities. Seventeen cities have both.
Records vary in size from one web section to an entire book.
The group column preserves how the search started, in order from saved books
through publisher sites, city directories, existing partial publications and
other local leads. Group 6 covers the 20 additions from the last 29.
The source URLs in the ledger supersede the initial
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

Use the [100 sample lookups](../tools/expansion-examples.csv) with the ordinary
`Metro.lookup` and JSON `lookup` actions. The 100 supplemental books provide
32,472 entries. Each retains its city, source and record kind. A missing number
returns an empty array. Repeated numbers stay separate.

- `web_section` identifies a publisher section body. Other entries are
  `municipal_text_candidate`, `municipal_ocr_candidate`, `charter_candidate`
  or `historical_candidate`. A text layer can also contain OCR errors.
- `Metro.Expansion.lookup` searches the broader [45,650 candidate ranges](expansion-sections.csv).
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
uses the maintainer's local browser and OCR cache for groups 1–5. It is unnecessary for
offline builds. The Lean check reads every selected record, checks every range
against its source and runs a sample lookup in each city. See the
[licensing notes](../LICENSING.md) before redistributing source publications.
