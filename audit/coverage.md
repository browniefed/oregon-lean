# Snapshot inventory

This build contains **201,570 records in 36 books**. A record may be a heading, link, historical entry, different edition, probable PDF section or complete document. Do not add these counts to estimate the number of laws.

The Legislature lists 12,448 chapters in 40 sessions from 1999 through 2026. The snapshot includes 12,448 of those chapter texts. See the [session counts](sessions.csv), [individual chapters](session-chapters.csv) and [extraction issues](session-issues.csv).

The [unmatched export](unmatched.csv) has **32,623 rows**, including 30,915 detected occurrences in these books and 1,708 separately labeled findings from lean-us-law. The two sources can overlap.

| Jurisdiction | Book | Records | Distinct keys | Detected unmatched occurrences |
|---|---|---:|---:|---:|
| Beaverton, OR | [Beaverton](../Portland/Corpus/Beaverton/manifest.json) | 1,581 | 1,581 | 271 |
| Clackamas County, OR | [Clackamas](../Portland/Corpus/Clackamas/manifest.json) | 885 | 885 | 1474 |
| Cornelius, OR | [Cornelius](../Portland/Corpus/Cornelius/manifest.json) | 1,237 | 1,237 | 520 |
| Fairview, OR | [Fairview](../Portland/Corpus/Fairview/manifest.json) | 1,522 | 1,522 | 29 |
| Forest Grove, OR | [ForestGrove](../Portland/Corpus/ForestGrove/manifest.json) | 797 | 797 | 42 |
| Gladstone, OR | [Gladstone](../Portland/Corpus/Gladstone/manifest.json) | 80 | 80 | 780 |
| Gresham, OR | [Gresham](../Portland/Corpus/Gresham/manifest.json) | 12 | 12 | 45 |
| Happy Valley, OR | [HappyValley](../Portland/Corpus/HappyValley/manifest.json) | 949 | 949 | 192 |
| Hillsboro, OR | [Hillsboro](../Portland/Corpus/Hillsboro/manifest.json) | 1,008 | 1,008 | 2228 |
| Lake Oswego, OR | [LakeOswego](../Portland/Corpus/LakeOswego/manifest.json) | 1,469 | 1,468 | 1221 |
| Milwaukie, OR | [Milwaukie](../Portland/Corpus/Milwaukie/manifest.json) | 1,866 | 1,866 | 160 |
| Oregon | [AdministrativeRules](../Portland/Corpus/AdministrativeRules/manifest.json) | 40,768 | 40,763 | 10219 |
| Oregon | [AdmissionActs](../Portland/Corpus/AdmissionActs/manifest.json) | 1 | 1 | 0 |
| Oregon | [CivilProcedure](../Portland/Corpus/CivilProcedure/manifest.json) | 81 | 81 | 0 |
| Oregon | [Constitution](../Portland/Corpus/Constitution/manifest.json) | 41 | 40 | 0 |
| Oregon | [CourtArchive](../Portland/Corpus/CourtArchive/manifest.json) | 2,144 | 2,144 | 344 |
| Oregon | [CourtRules](../Portland/Corpus/CourtRules/manifest.json) | 32 | 32 | 10 |
| Oregon | [ExecutiveOrders](../Portland/Corpus/ExecutiveOrders/manifest.json) | 540 | 536 | 20 |
| Gresham, OR | [GreshamSections](../Portland/Corpus/GreshamSections/manifest.json) | 1,085 | 1,085 | — |
| Oregon | [OctoberRules](../Portland/Corpus/OctoberRules/manifest.json) | 40,824 | 40,819 | 10694 |
| Oregon | [SessionArchive](../Portland/Corpus/SessionArchive/manifest.json) | 12,306 | 12,306 | 164 |
| Oregon | [SessionLaws](../Portland/Corpus/SessionLaws/manifest.json) | 144 | 144 | 0 |
| Oregon | [Statutes](../Portland/Corpus/Statutes/manifest.json) | 73,688 | 73,343 | 11 |
| Oregon City, OR | [OregonCity](../Portland/Corpus/OregonCity/manifest.json) | 1,951 | 1,951 | 275 |
| Portland, OR | [Charter](../Portland/Corpus/Charter/manifest.json) | 362 | 362 | 0 |
| Portland, OR | [CityCode](../Portland/Corpus/CityCode/manifest.json) | 3,525 | 3,525 | 61 |
| Portland, OR | [PolicyDocuments](../Portland/Corpus/PolicyDocuments/manifest.json) | 2,414 | 1,514 | 1234 |
| Portland, OR | [PolicyIndex](../Portland/Corpus/PolicyIndex/manifest.json) | 1,518 | 1,514 | — |
| Portland, OR | [Zoning](../Portland/Corpus/Zoning/manifest.json) | 185 | 179 | 76 |
| Portland, OR | [ZoningSections](../Portland/Corpus/ZoningSections/manifest.json) | 1,471 | 1,471 | — |
| Sherwood, OR | [Sherwood](../Portland/Corpus/Sherwood/manifest.json) | 607 | 606 | 119 |
| Tigard, OR | [Tigard](../Portland/Corpus/Tigard/manifest.json) | 1,780 | 1,780 | 190 |
| Troutdale, OR | [Troutdale](../Portland/Corpus/Troutdale/manifest.json) | 1,054 | 1,053 | 252 |
| Tualatin, OR | [Tualatin](../Portland/Corpus/Tualatin/manifest.json) | 1,060 | 1,059 | 14 |
| West Linn, OR | [WestLinn](../Portland/Corpus/WestLinn/manifest.json) | 1,596 | 1,596 | 65 |
| Wilsonville, OR | [Wilsonville](../Portland/Corpus/Wilsonville/manifest.json) | 987 | 987 | 205 |

A dash means the index or derived sections were excluded from the scan. A zero means no missing targets were detected with the supported patterns. See [audit methods](README.md) for the limits.

## Extraction and source review

| Report | Review rows |
|---|---:|
| [Municipal source gaps](municipal-gaps.csv) | 530 |
| [Clackamas Health Centers authority sequence](clackamas-fees.csv) | 1,393 |
| [Portland policy retrieval or extraction issues](policy-gaps.csv) | 6 |
| [Portland list items and duplicate labels](portland-structure.csv) | 2,239 |
| [October rule placeholders](october-rule-gaps.csv) | 91 |
| [Identifier or status differences from lean-us-law](structure-gaps.csv) | 1,656 |
| [Rule numbers found in just one edition](rule-editions.csv) | 1,143 |
| [ExecutiveOrders documents with a recorded issue](ExecutiveOrders-sources.csv) | 0 |
| [CourtRules documents with a recorded issue](CourtRules-sources.csv) | 0 |
| [CourtArchive documents with a recorded issue](CourtArchive-sources.csv) | 0 |
