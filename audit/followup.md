# Six verification passes

These results supplement the [original handoff](../TODO.md). The
[reviewer list](intervention.csv) groups the 321 cases selected for direct
review. It is a starting list. The publisher, OCR, structure and citation
files below retain the larger queues. Each generator and its inputs are
documented in the [rebuild guide](../tools/README.md#rebuild-the-municipal-and-edition-reviews).

## Municipal text

On December 13, 2026 we captured **10,337 of 10,685 missing bodies**
from 15 cities. This brings the combined Lean collection to 917 books
and 460,138 records. The original city coverage count stays at 232 of
241. The [recovery manifest](recovery.csv) lists counts and file hashes by place.
Subtract the recovered records from the original 10,685 missing bodies to
get the outstanding count. The [local task list](local-todo.csv) does this
per jurisdiction. [Remaining publisher IDs](recovery-pending.csv) also cover
26 other document issues. The [original evidence](publisher-review.jsonl)
and the earlier corpus stay unchanged. Match on book and document ID.
A printed citation alone can identify several records.

* Every one of the 4,783 original body hashes matched a new public capture.
  The comparison collapses whitespace and checks the heading, ID, place and URL.
  In particular, all 507 missing Hillsboro bodies are available for comparison.
* The other 5,554 imports match previously recorded IDs and headings. Their first
  body hashes were measured during this pass. Review those `publisher_capture`
  entries against the original pages. A body may contain a reservation,
  repeal, cross-reference or table whose layout needs separate verification.
* [Observations](recovery-attempts.csv) distinguish missing rendered IDs,
  empty bodies, parent headings with children and changed text or headings.
  For `has_children`, compare [the direct descendants](recovery-children.csv)
  with the publisher. A child may be historical. No parent is filled from the
  text of a child. Unchecked IDs and changed headings from the earlier review
  remain in [publisher exceptions](publisher-exceptions.csv).
* Of **348 missing bodies**, 308 belong to 25 cities and 40 to three
  counties. The 137 remaining heading-only cases comprise 78 Keizer
  parents with 472 indexed child records, 58 entries that still displayed
  no body on direct visits, and [Lowell § 5.000](https://library.municode.com/or/lowell/codes/code_of_ordinances?nodeId=CITY_LOWELL_TITFIVEPUPR_S5.000OFGE).
  Its heading added a footnote marker and the body contained a footnote.
  Check the ordinance before treating it as section text. The other 211
  cases include 197 unchecked entries, 12 unconfirmed IDs and two heading
  differences. Filter `issue = missing_body` to exclude the 26 other
  document issues. `jurisdiction_lead` is a starting point for research.
* A successful match does not settle enactment, currentness or legal effect.
  Nine cities and four counties still need an initial dedicated code source.
  [Expansion web gaps](expansion-web-gaps.csv) cover another collection.

## Citation evidence

The [summary](triage-summary.csv) counts review records by route. Read each
with the original CSV row via [citationTriage](../API.md#citation-triage).
Routes preserve competing hypotheses in the evidence field when available.
Keep the original printed text and source offsets when reporting an issue.

| Coverage | Output |
| --- | --- |
| 177,796 core occurrences and upstream findings | [Core](triage-core.csv) including publisher matches, PDF candidates, reporter leads and other editions |
| 84,851 historical markers and 17,799 multiple matches | [Variants](triage-variants.csv) including 35,546 numbering paths with a single text candidate and 14,279 dated edition leads |
| 5,768 expansion misses and 7,822 ambiguous references | [Unmatched](triage-unmatched.csv) and [ambiguous](triage-ambiguous.csv) |
| 8,144 separately licensed LOCUS occurrences | [LOCUS triage](../supplements/locus/review/triage-locus.csv) |
| References found inside the new publisher text | [Review queue](recovered-citations.csv) and [unmatched only](recovered-unmatched.csv) |

The recovered texts supply a single candidate for 3,835 core occurrences
and multiple candidates for four more. Within the new texts, 1,501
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

A fresh English Tesseract pass compared 2,145 pages from 51 indexed PDFs
with the text in the checkout. [Page results](page-review.csv) preserve
SHA-256 hashes of the PDF, reference document and fresh OCR. Each score
is the percentage of distinct consecutive three-word sequences from
the new OCR found in the reference after lowercasing and tokenizing on
letters a–z and digits. For archive documents, the search covers the whole
packet because the original extraction lacks reliable page boundaries.

1,834 pages had at least ten triples, mean OCR confidence of at least 75
and overlap of at least 60%. Compare the 179 lower-scoring pages and 89
short or image pages visually. Another 43 pages fall outside the selected
range. None of the readings supersedes the source. Inspect tables, decimals,
negation, dates and maps even on pages with high overlap. The [file manifest](expansion-files.csv)
also retains unindexed context and four documents pending adoption evidence.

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

## Continuous verification and handoff

Use the [checks](../TODO.md#before-handing-off) after any change. The
[reviewer list](intervention.csv) includes 13 missing source collections,
four adoption questions, 26 commencement issues, seven map issues, 268
pages and three Mount Angel citations. Record evidence and scope for each
decision. Keep raw browser state local and obtain authorization before
sending requests to public offices. [Scheduled checks](../tools/README.md#continuous-checks)
retain candidate updates for review.
