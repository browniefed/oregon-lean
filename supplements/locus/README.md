# LOCUS Oregon

Oregon Lean includes 42,106 LOCUS records from 29 cities and three counties. The records come from a secondary collection. Verify the local edition, effective date, section boundaries and legal status independently.

## Attribution and terms

Oregon Lean contributors adapted [LOCUS v1.1](https://huggingface.co/datasets/LocalLaws/LOCUS-v1/tree/33d79c3a49412f701b7d9a18ce1a476cb68becd8) by Denis Peskoff, Joe Barrow, Christopher Vu and Diag Davenport, [*Freeing the Law with LOCUS: A Local Ordinance Corpus for the United States*](https://arxiv.org/abs/2606.19334) (2026). We selected Oregon sections, normalized whitespace and delimiters, dropped model annotations, parsed candidate numbers and generated Lean collections and audit tables.

The adapted data is distributed under [Creative Commons Attribution-NonCommercial 4.0 International](https://creativecommons.org/licenses/by-nc/4.0/). See the [full license](LICENSE-CC-BY-NC-4.0.txt), including its disclaimer of warranties. Use the licensed material for noncommercial purposes only. Preserve this credit, license and change notice, and describe further modifications when sharing. No endorsement is implied. Public-domain elements and applicable exceptions remain unaffected. The project's original software uses the MIT License, supplied in the repository root or as LICENSE-MIT.txt in the standalone ZIP.

## Lookup

Run `lake build` at the repository root or inside this standalone package. Consumer projects can import the library through Oregon Lean or use the standalone Lake path dependency `oregonLocus`. Choose one package to avoid duplicate Lean module names.

```lean
import LocusOR
#eval (LocusOR.lookup (.city "salem") "1.010").map (·.map (·.heading))
```

From this directory, run `lake env lean --run Check.lean` after the standalone build. The [collection manifest](collection.json) lists supported jurisdiction slugs, source revision, license and table checksums.

## Evidence and review

* [Section inventory](sections.csv) retains source document and section identifiers. Use the local printed number, including for Portland. Synthetic keys beginning with `LOCUS` identify entries without a parsed number.
* [Body candidates](body-candidates.csv) lists 4,145 matches for 4,142 distinct jurisdiction and citation pairs in Salem, Lebanon and Ontario. Matching requires the same place, section number and normalized heading, plus at least 40 body characters. Check the edition before using a candidate.
* [Unmatched citations](unmatched.csv) contains 8,144 occurrences. The scan checks local numbers against this collection and explicit shared authorities against Oregon Lean. It does not merge overlapping editions or mark earlier audit findings resolved.

To rebuild from the pinned source, run `python tools/locus.py --fetch` followed by `python tools/locus.py` at the Oregon Lean root. Use `python tools/locus.py --archive` for a standalone ZIP.

The [municipal review](review/README.md) links the candidate list to core records, archives, edition warnings and citation occurrences. Its source-file locators and the separate `MunicipalReview` Lean module require the full Oregon Lean release. The standalone `LocusOR` library works independently.
