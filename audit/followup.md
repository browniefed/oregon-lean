# Six verification passes

These results supplement the [original handoff](../TODO.md). The
[reviewer list](intervention.csv) groups the 437 cases selected for direct
review. It is a starting list. The publisher, OCR, structure and citation
files below retain the larger queues. Each generator and its inputs are
documented in the [rebuild guide](../tools/README.md#rebuild-the-municipal-and-edition-reviews).

## Municipal text

Through December 14, 2026 we captured **10,405 of 10,669 missing bodies**
from 16 cities. This brings the combined Lean collection to 917 books
and 459,762 records. The original city coverage count stays at 232 of
241. The [recovery manifest](recovery.csv) lists counts and file hashes by place.
Use `filled_gaps` to count recoveries. One additional article, Eugene
§ 4.990, supplies context only. The [local task list](local-todo.csv)
reports the outstanding count by jurisdiction. [Remaining publisher IDs](recovery-pending.csv) also cover
26 other document issues. The [first review](publisher-review.jsonl) excludes the
16 erroneous Lakeside gaps described below. Match on book and document ID.
A printed citation alone can identify several records.

* Every one of the 4,783 original body hashes matched a new public capture.
  The comparison collapses whitespace and checks the heading, ID, place and URL.
  In particular, all 507 missing Hillsboro bodies are available for comparison.
* Another 5,554 imports match previously recorded IDs and headings. Their first
  body hashes were measured during this pass. Review those `publisher_capture`
  entries against the original pages. A body may contain a reservation,
  repeal, cross-reference or table whose layout needs separate verification.
* [Observations](recovery-attempts.csv) distinguish missing rendered IDs,
  empty bodies, parent headings with children and changed text or headings.
  For `has_children`, compare [the direct descendants](recovery-children.csv)
  with the publisher. A child may be historical. No parent is filled from the
  text of a child. Unchecked IDs and changed headings from the earlier review
  remain in [publisher exceptions](publisher-exceptions.csv).
* Of **264 missing bodies**, 224 belong to 23 cities and 40 to three
  counties. The 137 remaining heading-only cases comprise 78 Keizer
  parents with 472 indexed child records, 58 entries that still displayed
  no body on direct visits, and [Lowell § 5.000](https://library.municode.com/or/lowell/codes/code_of_ordinances?nodeId=CITY_LOWELL_TITFIVEPUPR_S5.000OFGE).
  Its heading added a footnote marker and the body contained a footnote.
  Check the ordinance before treating it as section text. The other 127
  cases include 113 originally unchecked entries, 12 unconfirmed IDs and two heading
  differences. Filter `issue = missing_body` to exclude the 26 other
  document issues. `jurisdiction_lead` is a starting point for research.
* A successful match does not settle enactment, currentness or legal effect.
  Nine cities and four counties still need an initial dedicated code source.
  [Expansion web gaps](expansion-web-gaps.csv) cover another collection.

### Oregon issuer corrections

The [statewide identity review](city-identity.md) covers all 241 cities,
including the subsequent Cove, The Dalles and Baker County corrections.

The former Lakeside and Pendleton books contained 1,687 records from Texas
and South Carolina. Their secondary identifiers were misleading. The
[issuer manifest](issuer-files.csv) now records the Oregon URLs, original
file hashes, extracted text hashes and PDF lengths. The 761 replacement
records comprise 166 texts, two links and 593 candidate ranges. The new
identity check searches dedicated code books for a place followed by
another state name. It can miss abbreviated names and documents with no
place on the page. Tualatin 8-3-220 prints “Washington Country, Oregon”.
Check the original before proposing a correction.

* [Lakeside](https://www.cityoflakeside.org/citycouncil/page/code-book)
  has an index, seven title PDFs and 441 candidate sections. The
  [parallel references](https://www.cityoflakeside.org/media/7501) and
  [Ordinance 15-285](https://www.cityoflakeside.org/media/7506) led to
  sign-in. Their links carry no operative text.
* [Pendleton](https://cityofpendletonor.civicweb.net/filepro/documents/11319/)
  supplied 158 documents. The 152 ranges in [Ordinance 3845](https://cityofpendletonor.civicweb.net/filepro/documents/?preview=17661)
  use the body of the PDF with the August 12, 2022 running date. Check
  subsequent amendments. The contents omit 3.08. The lookup numbers 3.09
  and 3.10 follow from the first numbered subparts under unnumbered
  captions. Both printed 16.01 headings remain in one range.
* [Eugene § 4.990](https://eugene.municipal.codes/EC/4.990) contains all
  68 apparent headings as penalty labels. The [crosswalk](eugene-penalties.csv)
  gives zero-based character positions after whitespace normalization.
  All 68 now have independent [publisher articles](eugene-articles.csv).
  The retry added 67 entries from six grouped pages. Each section has
  its own publisher ID, heading, URL and body hash. The captured page
  URL can differ from the direct section URL.

### Second publisher review

[Observation by original ID](exception-review.csv) covers all 221 first-pass
exceptions. These manual browser and PDF observations preserve the source
and any adjacent heading or PDF digest. The offline check verifies IDs and
saved evidence. It cannot replay a live page from the public checkout.

* Outside Eugene, 42 Municode nodes showed the expected heading and no
  visible body. Navigation failed for 33 more. A failed link does not
  establish repeal. Compare the publisher's contents and current numbering.
* American Legal showed 27 headings followed by numbered subheadings, nine
  Myrtle Point listings and one Canby heading followed by § 16.44.065.
  Compare children and listings with the full code. Twelve Prineville
  parent IDs had empty content blocks above more specific numbers.
* The December 14 retry reached [Cannon Beach 43509640](https://ecode360.com/43509640)
  and [Eugene § 4.125](https://eugene.municipal.codes/EC/4.125) without
  a challenge. All three flagged Cannon Beach pages were indexes. The
  [56 listed entries](cannon-beach-contents.csv) match 50 existing section
  IDs and six headings. The parent IDs remain labeled `indexed_children`
  for transparency. Nine other documents need a source check and two
  first-pass headings differ.
* Clackamas Figures 1005-1 through 1005-11 and Maps 1005-1 and 1005-2
  were inspected visually. The sheets display October 13, 2014. Confirm
  the governing map edition and site boundaries. The two transportation
  plans have cover identifications only. Review interior graphics separately.

## Citation evidence

The [summary](triage-summary.csv) counts review records by route. Read each
with the original CSV row via [citationTriage](../API.md#citation-triage).
Routes preserve competing hypotheses in the evidence field when available.
Keep the original printed text and source offsets when reporting an issue.

| Coverage | Output |
| --- | --- |
| 179,074 core occurrences and upstream findings | [Core](triage-core.csv) including publisher matches, PDF candidates, reporter leads and other editions |
| 84,906 historical markers and 17,804 multiple matches | [Variants](triage-variants.csv) including 35,571 numbering paths with a single text candidate and 14,284 dated edition leads |
| 5,768 expansion misses and 7,822 ambiguous references | [Unmatched](triage-unmatched.csv) and [ambiguous](triage-ambiguous.csv) |
| 8,144 separately licensed LOCUS occurrences | [LOCUS triage](../supplements/locus/review/triage-locus.csv) |
| References found inside the new publisher text | [Review queue](recovered-citations.csv) and [unmatched only](recovered-unmatched.csv) |

The recovered texts supply a single candidate for 3,873 core occurrences
and multiple candidates for four more. Within the new texts, 1,507
occurrences have no target, 46 are ambiguous and 17 need a number check.
The candidate count uses the original city scope,
the core publication and the recovered books. This pass omits unique hits
without a numerical warning. It does not establish that a target is legally
applicable. Numbers in dates, fees or tables can be false positives.

### Mount Angel

Of 216 misses, 213 have [prior-code leads](mount-angel-crosswalk.csv).
197 point to a number in the local index, three indicate repeal and 13
need a range or other table check. These are the three remaining cases.
Offsets refer to the section sign in [the source texts](../Metro/Expansion/Sources/mount-angel.jsonl).

| Source and offset | Printed target | Evidence and next check |
| --- | --- | --- |
| [§ 97.09](https://ecode360.com/43328416), 2927 | 92.06 | The [disposition table](https://ecode360.com/43328360) associates Ordinance 717 with repeal of chapter 92 and addition of chapter 97. Compare the former noise provision with § 97.07(B) and the signed ordinance. |
| [§ 10.18](https://ecode360.com/43328462), 1044 | 1-13 | This follows an example in a section about histories. The [prior-code table](https://ecode360.com/43325391) supplied no exact mapping. Check the 1993 edition and the original formatting before treating it as an operative cross-reference. |
| [§ 33.12](https://ecode360.com/43329562), 66 | 33.33 | The same publication addresses issuing a uniform citation in § 33.08. Both sections cite Ordinance 715. Compare the signed text and later amendments before proposing any change. |

No substitute has been inserted. Verify conflicts against the enactments
before referring them to the city.

## OCR and structure

A fresh English Tesseract pass compared 2,792 pages from 76 indexed PDFs
with the text in the checkout. [Page results](page-review.csv) preserve
SHA-256 hashes of the PDF, reference document and fresh OCR. Each score
is the percentage of distinct consecutive three-word sequences from
the new OCR found in the reference after lowercasing and tokenizing on
letters a–z and digits. For archive documents, the search covers the whole
packet because the original extraction lacks reliable page boundaries.

2,365 pages had at least ten triples, mean OCR confidence of at least 75
and overlap of at least 60%. Compare the 244 lower-scoring pages and 140
short or image pages visually. Another 43 pages fall outside the selected
range. None of the readings supersedes the source. Inspect tables, decimals,
negation, dates and maps even on pages with high overlap. The [file manifest](expansion-files.csv)
also retains unindexed context and four documents pending adoption evidence.
The [issuer files](issuer-files.csv) account for 647 pages of this review,
including six trailing pages absent from the native text. Of these 647,
28 Lakeside and 88 Pendleton pages need visual comparison. Use the numeric
ID after the slash to find the corresponding document in the issuer register.

[Structure review](structure-review.csv) accounts for all 1,656 differences.
505 have supplement identifiers, 689 have another edition and 276 are dated
variants. Independently check 80 declarations, 71 variants and 35 conflicting
statuses. Presence in another edition or an identifier alone cannot establish
current authority.

Rebuilding [defined terms](defined-terms.csv) also restored 18 Irrigon
definition candidates and one [explicit link](definition-links.csv) that
were absent from the earlier generated indexes.

## Time and legal rules

The [ORS print index](ors-print-versions.csv) contains 538 alternatives for
262 sections. The selector requires a dated note and matching upstream date
tag, handles reversed print order and uses a half-open interval.
It applies only to the 2025 publication from 2026 onward. Check later
enactments, contingent dates, exceptions and facts independently. The
[API examples](../API.md#printed-ors-alternatives) show how to retrieve
the selected text together with session evidence.

[Three Lean applications](../Oregon/Applications.lean) cover selected rental
late-charge limits, nonpayment notice timing, and the ordinary city permit
clock. See [inputs, sources and limits](../API.md#rental-and-permit-checks).
The proofs address arithmetic and specific boundaries under the stated
assumptions. They cannot certify that the modeled rule governs a case.

The [Fuller Road test](../API.md#fuller-road-connections) checks a
through-block connection and excludes sectors with separate standards.
A second theorem flags a question in [ZDO 1005.09(L)(3)(a)](https://www.clackamas.us/planning/zdo1005).
A shrub cannot satisfy both a 36-inch minimum and a 30-inch maximum.
Check whether the parking-lot parenthetical replaces the general minimum
and whether a wall substitution applies. The theorem proves only the
arithmetic conflict under a simultaneous reading.

## Continuous verification and handoff

Use the [checks](../TODO.md#before-handing-off) after any change. The
[reviewer list](intervention.csv) includes 13 missing source collections,
four adoption questions, 26 commencement issues, seven map issues, 384
pages and three Mount Angel citations. Record evidence and scope for each
decision. Keep raw browser state local and obtain authorization before
sending requests to public offices. [Scheduled checks](../tools/README.md#continuous-checks)
retain candidate updates for review.
