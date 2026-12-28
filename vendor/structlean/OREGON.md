# StructLean in Oregon Lean

Source [lambdaclass/stabileo, lean directory](https://github.com/lambdaclass/stabileo/tree/975242ef39826f2c2b6f12ece1e3bdd28d9379ad/lean)
at commit `975242ef39826f2c2b6f12ece1e3bdd28d9379ad`, Git tree
`2ad703f42cd842def8b3dfb3d6b456302dbe458d`. The [MIT notice](LICENSE)
covers this subproject. See the [upstream README](README.md) and
[theorem catalog](structlean/THEOREM_CATALOG.md). Some links refer to the full
upstream checkout. The catalog and README may lag the code.

This snapshot contains all 134 Lean files, package metadata, the two axiom
check scripts and catalog. Benchmark datasets, automation and other non-Lean
tooling are omitted. Files were compared to their upstream Git blob IDs.
Verify the shipped sources offline with `shasum -a 256 -c SHA256SUMS` here.
To refresh, export the same paths from a pinned commit, compare the complete
list of Lean files and review new dependencies. Update this pin, the checksums,
[bridge](../../Oregon/Building/StructLean.lean) and [tests](../../tools/test_building.py)
together.

The root Lake build imports Lineage, LineageProofs, Method, Inheritance
and Numbers unchanged on Lean 4.36.0. The graph reports structural code
relationships. Even a proved relationship does not determine legal adoption,
the governing edition or an Oregon structural design result. Keep the full
upstream project isolated on its own Lean and Mathlib 4.34.1 pins. Its full
build and verifier instructions are in the upstream README.
