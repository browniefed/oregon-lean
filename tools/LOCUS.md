# Optional noncommercial Oregon municipal collection

This separate supplement contains Oregon records derived from [LOCUS v1.1](https://huggingface.co/datasets/LocalLaws/LOCUS-v1/tree/33d79c3a49412f701b7d9a18ce1a476cb68becd8) by Denis Peskoff, Joe Barrow, Christopher Vu and Diag Davenport, [Freeing the Law with LOCUS](https://arxiv.org/abs/2606.19334) (2026). The source dataset and these adapted records carry the [Creative Commons Attribution-NonCommercial 4.0 license](https://creativecommons.org/licenses/by-nc/4.0/). Keep this attribution. Use these records only for noncommercial purposes under that license. No endorsement is implied.

The extraction selects Oregon rows, normalizes whitespace and delimiters, drops model annotations, parses candidate numbers, and adds Lean collections and reference tables. No publication date or legal status is inferred. Read the official local edition before relying on any record. Section numbering, OCR, coverage and headings may differ from enacted text.

Run `python tools/locus.py --fetch` then `python tools/locus.py` from Oregon Lean. Run `lake build` and `lake env lean --run Check.lean` inside the resulting supplement. To package it separately, return to the project root and run `python tools/locus.py --archive`. Consumers can use it as a separate Lake path dependency named `oregonLocus`.

```lean
import LocusOR
#eval (LocusOR.lookup (.city "salem") "1.010").map (·.map (·.heading))
```

The section inventory retains document and section identifiers. The candidate table uses matching place, number and normalized title with at least 40 body characters. Its entries require version checks. The unmatched export compares numbered local references within the supplement and shared authorities against the corresponding Oregon Lean snapshot. No candidate closes a main-library gap automatically.
