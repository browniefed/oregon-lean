# Municipal publisher review

This December 13, 2026 review supplements the v0.6.0 snapshot. It leaves the
original corpus and [unmatched citations](unmatched.csv) intact. Each result
is limited to the document, publisher view and text examined on that date.

For later body imports and outstanding IDs see [the follow-up](followup.md).

## Browser access

The [access register](city-access.csv) covers 486 entries for 241 cities.
Twelve cities had only a state profile. The first Playwright scan flagged
153 records covering 152 distinct URLs. In the shared browser, 134 of
those records loaded and displayed the expected city name. Seven needed
inspection, six showed errors, three pointed to another jurisdiction, two
denied access and one led to a county source. None still displayed a
verification prompt at the last check. Prompts can recur.

The initial and shared browser columns are independent. `not_observed`
means no usable second observation, including skipped PDFs, state profiles
and failed navigation. `loaded` checks access and a city name. A name can
appear in navigation or other incidental text.

The survey now skips the following problematic sources while retaining the
original leads for review.

- The Dalles had two links to Dallas, Texas. [The city's site](https://www.thedalles.gov/)
  links to [The Dalles on eCode360](https://ecode360.com/TH5023).
- The Haines listing shared a Hines link. The [Hines code](https://library.municode.com/or/hines/codes/municipal_code)
  belongs to Hines. Check the [Haines site](https://www.cityofhainesor.org/) separately.
- Huntington had a West Virginia code link. Unity's links are for Baker
  County. The Clatskanie homepage in the roster redirected to an unrelated site.

## Publisher evidence

The first pass now excludes 16 out-of-state Lakeside gaps. The
[second review](exception-review.csv) keeps the original statuses intact
and adds observations for all 221 exceptions, including 68 recovered
Eugene articles and three [Cannon Beach indexes](cannon-beach-contents.csv). Use [pending IDs](recovery-pending.csv) for current work.

The [review index](publisher-review.jsonl) covers all 10,669 missing-body
records plus 26 other source gaps such as empty documents and map scans.
The inputs are the [city](city-code-gaps.csv), [metro](municipal-gaps.csv)
and [county](county-gaps.csv) registers. The key is the book and original
document ID. Repeated printed numbers remain separate.

| Result | Records | What the observation establishes |
| --- | ---: | --- |
| `body_observed` | 4,783 | Document ID and normalized heading matched. The rendered section had nonempty text. |
| `heading_only` | 5,691 | ID and heading matched. A separate body was unavailable or remains to be checked. |
| `id_unconfirmed` | 12 | The expected ID was absent from the inspected view. Check other editions and navigation. |
| `heading_differs` | 2 | The publisher's heading differs from the recorded one. |
| `unchecked` | 207 | No matching publisher view was established. |

All 507 Hillsboro gap rows had body evidence. For each accepted page the
review checked the publisher path, Oregon city name and document ID.
Headings use Unicode NFC and collapsed whitespace. Body fingerprints use
SHA-256 over UTF-8 text from the section's visible content, after trimming
and collapsing whitespace. Section bodies, tables, attachments and editorial
notes can render differently across views. A fingerprint cannot establish
a complete transcription, applicability or effective date.

Use the [221 exceptions](publisher-exceptions.csv) to investigate the last
three categories. [Salem § 5.030](https://library.municode.com/or/salem/codes/code_of_ordinances?nodeId=PTIICOOR_TITIGO_CH5CIADTRCO)
uses “Transportation” where the saved heading uses “Traffic.”
[Lowell § 2.500](https://library.municode.com/or/lowell/codes/code_of_ordinances?nodeId=CITY_LOWELL_TITTWOGOAD_PURI-W)
has an added footnote marker in the chapter view. Neither observation
alone establishes a drafting error.

Use the [836 candidate parent pages](publisher-recheck.csv) for the
5,691 heading-only rows. These URLs are inferred from publisher IDs.
Some entries are containers with text only in child sections. Municode
rate-limited the live check, so the scan stopped. Resume only when the
publisher permits further access. See the [recheck instructions](../tools/README.md#recheck-publisher-evidence).

## Cross-edition comparison

The separate [LOCUS comparison](../supplements/locus/review/publisher-comparison.jsonl)
keeps the supplement's [terms and attribution](../supplements/locus/README.md#attribution-and-terms).
Of 4,145 candidates, 1,525 had matching body fingerprints, 801 differed,
1,813 lacked comparable evidence and six had ambiguous keys. The comparison
retains punctuation, wording and ordinance notes. Check the [differences](../supplements/locus/review/publisher-differences.csv)
alongside the [edition alerts](../supplements/locus/review/edition-alerts.csv).
All five candidates with direct 2026 ordinance table alerts differed.
A difference can reflect formatting, extraction or an amendment.

The Lean checks prove that a body observation requires a source, matching
heading digests and nonempty body evidence, and that a text match requires
an unambiguous comparison with equal nonempty fingerprints. The offline
Python verifier recomputes the local hashes, checks source scope and replays
the comparison. Independent confirmation of the publisher-side hashes
requires another visit to the referenced edition.
