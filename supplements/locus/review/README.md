# Municipal section review

The [city identity check](city-identity-flags.csv) flags four Hillsboro records with out-of-state map labels. Review the original maps before using those passages.

Use [edition alerts](edition-alerts.csv) to start a manual review. For a specific section, find its jurisdiction and printed number in [missing bodies](missing-bodies.csv) and open the corresponding line of [evidence](evidence.jsonl). The [summary](summary.json) provides machine-readable counts.

## Publisher fingerprints

The [December 13 comparison](publisher-comparison.jsonl) links each LOCUS
candidate to publisher evidence when the book and printed number are unique.
The [801 differences](publisher-differences.csv) need text and edition
review. Oregon Lean contributors derived these comparisons from LOCUS v1.1
and publisher page fingerprints. Retain the [CC BY-NC 4.0 attribution](../README.md#attribution-and-terms).
See the [method and remaining work](../../../audit/publisher-review.md).

## What the matches mean

The core has 10,669 missing-body records representing 10,663 distinct pairs of jurisdiction and section number. For 5,118 of those pairs there is text worth comparing. LOCUS supplies 4,142 pairs with the same normalized heading and at least 40 body characters. The historical index supplies another 976 without a LOCUS match. One of those 976 has a duplicate number. All 5,545 other pairs still lack a candidate from these comparisons.

The [citation leads](citation-leads.csv) point to 1,126 occurrences in the full Oregon Lean audit. Count data records starting at one, excluding the CSV header. Embedded newlines belong to the same CSV record. The evidence line is a one-based JSON Lines position. Original unmatched occurrences and missing headings remain available. Multiple records can refer to the same law.

Check each row in this order.

1. **Duplicates.** Keep all rows for a repeated number. The two Lebanon entries for 12.20.460 have different headings.
2. **Edition alerts.** Check a 2026 table mention when the corresponding ordinance identifier is absent in a candidate. The [Lebanon adoption directory](https://lebanonoregon.gov/596/Ordinances) also identifies ordinances 3047 and 3049 for chapters 2.13 and 8.10. These chapter flags prompt a check of scope. A chapter amendment can leave individual sections unchanged.
3. **Ordinance overlap.** The comparative table names the section or includes it in a same-chapter numeric range, and the LOCUS record mentions the ordinance number. The two datasets may derive from a common publisher. This checks identifiers only. Table rows can describe changes, repeals or replacements.
4. **Headings and archives.** Match numbers only within the same jurisdiction. Normalize heading punctuation and capitalization. Historical ranges can include page furniture, old definitions and OCR errors. The optional `sameBody` flag compares text after removing the archive heading, a trailing LOCUS ordinance note and whitespace differences. A false flag can reflect extraction differences. Even an exact match cannot establish current legal effect.

## Sources and limits

The [2026 table comparison](table-2026.csv) also checks LOCUS sections outside the missing-body list, including numbers absent in the core. It scans the Salem, Ontario and Lebanon comparative tables for supported date and section patterns. For each hit, `file` and `line` locate the core JSON record. Its decoded text has one-based lines `first_line` for the ordinance and `mention_line` for the section. Check the whole entry, including surrounding lines. Ranges spanning line breaks, chapter-wide changes and alternative number formats can be missed. The table date alone cannot establish commencement.

The [Lebanon chapter directory](https://www.lebanonoregon.gov/223/Development-Code) supplies links to 32 development chapters. A link records a published location. It does not certify the linked text or the latest amendment. Read the original enactment, code edition and subsequent acts before using any candidate or reporting a government error.

The paths into the core corpus require the full matching Oregon Lean release. Retain the [LOCUS credit and CC BY-NC 4.0 terms](../README.md#attribution-and-terms) for the supplemental data. Oregon Lean contributors compared the Oregon subset with municipal tables, archived headings and selected adoption notices to create these reports.
