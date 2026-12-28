# Licensing and source notices

Oregon Lean distributes software alongside source publications and derived datasets. Choose the terms for the material you use.

| Material | Terms and attribution |
|---|---|
| Original Oregon Lean software | The [MIT License](LICENSE) covers the project's original Lean code, proofs, tools, tests and accompanying software documentation. Preserve its copyright and permission notice with copies or substantial portions. |
| LOCUS data | The [Oregon extract](supplements/locus/README.md) of LOCUS v1.1, including its data tables, excerpts and adapted records, is distributed under [CC BY-NC 4.0](supplements/locus/LICENSE-CC-BY-NC-4.0.txt). Keep the attribution, license and change notice. Use the licensed material for noncommercial purposes only. |
| StructLean | The [pinned Stabileo Lean sources](vendor/structlean/OREGON.md) retain their [MIT copyright and license notice](vendor/structlean/LICENSE). Preserve that notice with copies. |
| Vendored lean-us-law | The pinned [upstream copy](vendor/lean-us-law/README.md) retains its [CC0 1.0 dedication](vendor/lean-us-law/LICENSE). |
| Laws and government publications | Oregon Lean claims no copyright in the underlying laws. Public-domain material remains in the public domain. Source editions can also contain editorial content, annotations, maps or privately developed standards. Check their individual terms. |
| Cove | [City register](audit/cove-files.csv) records the source PDFs and text hashes. Check included plans and third-party material before redistribution. |
| Sisters | The [section register](audit/sisters-sections.csv) identifies the city-linked eCode360 sources. Check the publisher's terms for editorial material, exhibits and graphics. |
| Lakeside and Pendleton | [File register](audit/issuer-files.csv) identifies the original city publications and separately indexed ranges. Check third-party exhibits, referenced standards and editorial material before redistribution. |
| Municipal recovery | [Recovered books](Metro/Recovered) retain municipal publisher URLs, headings and identifiers. Their contents come from the indicated publisher pages. Check applicable terms for editorial material and incorporated works before reuse. |
| Other third-party data | The [publication inventory](README.md#publications-and-limits) and [local source guide](audit/local.md) identify publishers and versions. The October rules use the Tocqueville Project's CC0 dataset. American Municipal Law labels its license `other`. Check the publisher's terms before redistributing its material. |

The MIT grant applies only to original software contributions. Embedded records, extracted quotations, generated datasets and audit excerpts retain the applicable source terms, including when compiled into a Lean module or returned by the API. The repository makes no blanket grant for third-party content. Nothing here limits public-domain use or applicable exceptions and limitations.

## LOCUS attribution

Oregon Lean contributors adapted the Oregon subset of [LOCUS v1.1](https://huggingface.co/datasets/LocalLaws/LOCUS-v1/tree/33d79c3a49412f701b7d9a18ce1a476cb68becd8) by Denis Peskoff, Joe Barrow, Christopher Vu and Diag Davenport, [*Freeing the Law with LOCUS: A Local Ordinance Corpus for the United States*](https://arxiv.org/abs/2606.19334) (2026). We normalized formatting, omitted model annotations, parsed candidate section numbers and generated Lean collections, lookup indexes and citation reports. The adapted data is available under [Creative Commons Attribution-NonCommercial 4.0 International](https://creativecommons.org/licenses/by-nc/4.0/). No author or agency endorsement is implied. Preserve this notice and identify further changes when sharing the data.

For a release that uses only the project's software, review which modules embed data before redistributing a compiled application. The `LocusOR` library is a separate import. Its [manifest](supplements/locus/collection.json) supplies machine-readable attribution, license, revision and transformations.
