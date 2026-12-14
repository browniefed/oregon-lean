# Sisters, Oregon

The [city website](https://www.ci.sisters.or.us/) links to [eCode360 SI4643](https://ecode360.com/SI4643)
and its separate [Development Code](https://ecode360.com/51438730).
[Charter § 2](https://ecode360.com/51442667) names the City of Sisters,
Deschutes County, Oregon. The [Oregon Blue Book profile](https://sos.oregon.gov/blue-book/government/Pages/sisters.aspx)
matches the local register for GNIS 2411907 and Census GEOID 4167950.

The publisher reported legislation through **June 10, 2026** when checked
December 14, 2026. The earlier 18 secondary records consisted of headings,
contents and edition notes. The old directory's HTTP error in the discovery
survey describes that visit only. The [section register](sisters-sections.csv)
now links to the publisher for each entry.

| Publication | Numbered sections | Other records | Example lookup in `city/sisters` |
| --- | ---: | ---: | --- |
| [Charter](https://ecode360.com/51442664) | 47 | 1 preamble | `Charter 2` |
| [Municipal Code](https://ecode360.com/SI4643) | 822 | 2 reserved titles, 1 reserved chapter, 8 repealed chapters | `1.05.010` |
| [Development Code](https://ecode360.com/51438730) | 278 | 1 introductory guide | `2.15.2700` for short-term rentals |

Of 1,160 records, 1,141 contain text and 19 preserve historical or reserved
positions. These include four intentionally deleted charter sections, two
reserved development sections and two repealed sections. The [Lean declarations](../Metro/Sections/CitySisters.lean)
cover the 1,100 dotted section numbers. Their legal status remains unknown.
Use `Metro.lookup (.city "sisters") "Charter 2"` for charter text. Keep the
publisher's numbering, including leading zeroes.

## Citation review

The [Sisters export](sisters-unmatched.csv) retains all 600 unmatched occurrences
from this code book, with original source URLs, excerpts and character offsets.
The review labels are based on the printed wording immediately before each
number. There are 505 references to the 2002 code, 67 explicit table references
and 28 other occurrences. These are leads for review. None establishes a drafting
error. The [core export](unmatched.csv) also covers archive and transportation
documents for Sisters.

* [Development Code 4.3.1100](https://ecode360.com/51442062) prints
  `4.1.3` twice for Type I procedures. Compare [4.1.300](https://ecode360.com/51441473)
  and confirm the intended reference with the adopted ordinance.
* [Municipal Code 15.05.050](https://ecode360.com/51446414) prints
  `15.060` in a penalty provision. Check the adopted version before
  inferring the intended section.
* [Municipal Code 5.50.020](https://ecode360.com/51444539) expressly refers to
  a former 2013 development code provision. Check that edition before
  comparing it with [2.15.2700](https://ecode360.com/51440558).

## Remaining checks

Compare the rendered text and table layout against the adopted documents.
The register links 54 full-size graphics across 25 sections. The images,
separate publisher indexes, law ledger, zoning map boundaries and later
amendments are outside this text capture. Check the [Title 2 exhibits](https://ecode360.com/51442869)
separately.

* [Attachment 1 - Exhibit A Public Contracting Rules and Procedures](https://ecode360.com/attachment/339188/SI4643-002a%20Exhibit%20A%20Public%20Contracting%20Rules%20and%20Procedures.pdf)
* [Attachment 2 - Exhibit B Class Special Procurements and Exemptions](https://ecode360.com/attachment/339188/SI4643-002b%20Exhibit%20B%20Class%20Special%20Procurements%20and%20Exemptions.pdf)
* [Attachment 3 - Exhibit C Findings in Support of Adopting Class Special Procurements and Exemptions](https://ecode360.com/attachment/339188/SI4643-002c%20Exhibit%20C%20Findings%20in%20Support%20of%20Adopting%20Class%20Special%20Procurements%20and%20Exemptions.pdf)
