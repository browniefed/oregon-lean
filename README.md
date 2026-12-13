<img src="assets/icon.svg" width="64" height="64" alt="">

# Oregon Lean

Lean 4 library and offline source snapshot for Oregon and its local governments. Snapshot through December 13, 2026. Start with the
[coverage inventory](audit/coverage.md), [staff review memo](audit/README.md),
[Clackamas fee references](audit/clackamas-fees.csv) or [core unmatched citations](audit/unmatched.csv) or [LOCUS unmatched citations](supplements/locus/unmatched.csv).

See the [city inventory](audit/cities.csv), [county inventory](audit/counties.csv)
and [local source guide](audit/local.md). All 241 cities and 36 counties have
a registered lookup scope. Coverage ranges from complete documents to
isolated sections, links or an empty collection.

[Version 0.6.0](CHANGELOG.md) ships 417,329 core records plus 42,106 [LOCUS records](supplements/locus/README.md)
for 29 cities and three counties. Editions overlap. See the
[seven workstreams and remaining gaps](audit/progress.md), [JSON API](API.md)
and [review queue](audit/findings.csv). The [snapshot manifest](audit/snapshot.json)
gives release counts and checksums for the main evidence tables.

The [local inventory](audit/jurisdictions.csv) lists all 277 jurisdictions.
For new integrations, see the [municipal PDF and county parcel queries](API.md#local-coverage-and-municipal-pdfs),
[authority checks](API.md#authority-and-constraints) and
[statute timelines](API.md#statute-timelines-and-citation-review).
Rebuild the local search index when upgrading to 0.6.0.

Start with the [municipal edition alerts](supplements/locus/review/edition-alerts.csv)
or compare [missing section bodies](supplements/locus/review/README.md)
through the [Lean and JSON interfaces](API.md#municipal-review).
A [Lebanon check](API.md#lebanon-interpretation-decisions) covers selected
notice and appeal criteria for formal code interpretations.

## Licensing

Original software is available under the [MIT License](LICENSE).
The bundled LOCUS data uses [CC BY-NC 4.0](supplements/locus/LICENSE-CC-BY-NC-4.0.txt)
and requires attribution and noncommercial use. Other source materials retain
their own terms. Read the [licensing and attribution guide](LICENSING.md)
before redistributing data or binaries that embed it.

## What the library checks

* **Published text.** Each book contains typed records with exact-key
  lookup, a URL and normalized text. Records include headings, tables of
  contents, links, historical notes and multiple versions.
* **Structure.** The pinned [lean-us-law Oregon modules](vendor/lean-us-law/README.md)
  include 114,207 provisions and 265,433 rule encodings according to the
  [upstream summary](vendor/lean-us-law/results/states/or/summary.json).
  We add [missing identifiers](Oregon/Supplement.lean) and municipal
  [Portland](Portland/Structure.lean) and [regional](Metro/Sections.lean)
  declarations using the same `UsLaw.Sec` type. Local statuses are
  `.unknown`. A path can exist without a conclusion about legal effect.
* **Executable interpretations.** Handwritten proofs cover selected
  Oregon deposit deadlines, [rent increases](Oregon/Rent.lean), ADUs,
  [dated rules and conflict checks](Oregon/Review.lean), Portland relocation
  assistance, parking, [residential site standards](Portland/Title33/Development.lean)
  and [triplex and fourplex checks](API.md#portland-infill). The optional
  [parcel lookup](API.md#live-map-evidence) checks Portland boundary and zoning
  containment and links map symbols to chapters for review.
  The upstream proofs check structural properties of an extraction.
  Most laws still need substantive modeling and legal review.

## Use from another project

Use the Lean version in [lean-toolchain](lean-toolchain). The Lake package
name remains `portland` for existing consumers. For a sibling checkout named
`oregon-lean`, add the following to your project's `lakefile.toml` and run
`lake update portland`.

```toml
[[require]]
name = "portland"
path = "../oregon-lean"
```

```lean
import Metro
import Portland

#eval (Oregon.lookup "ORS 90.300").map (·.map (·.heading))
#eval (Oregon.lookup "OAR 101-001-0000" .october2026).map (·.size)
#eval (Metro.lookup (.city "happy-valley") "1.04.010").map (·.map (·.source))
#eval (Metro.lookup (.county "clackamas") "1.01.090").map (·.size)
#eval Portland.Corpus.checkReference "PCC 29.60.070" "22.20.030" "PCC 22.20.030"
#eval Oregon.Deposits.deadline (.ordinary (some 10) (some 12))
example : Portland.Structure.Code.T29.«s29.60.070».has "B/1" = true := by decide
```

`Metro.lookup` selects exactly one jurisdiction. Unknown jurisdictions
return an error and absent keys return an empty array. Portland retains
its `PCC` and `Charter` prefixes. Other cities use local printed numbers.
For example, `1.01.010` in Beaverton and Hillsboro gives different text.
A municipal lookup does not decide whether a county ordinance also applies.
Use [the catalogue](Metro/Catalog.lean) for registered slugs. Read the record's `kind`
before using its text. A `missing_body` entry can return a heading or filing
pointer alone. `section_candidate` entries are derived from PDF headings.

The default build includes the separately named LOCUS library. Use its
[collection manifest](supplements/locus/collection.json) to check available places.
The core lookups keep their existing source scope.

```lean
import LocusOR
#eval (LocusOR.lookup (.city "salem") "1.010").map (·.map (·.heading))
```

For lighter imports use `import Oregon.Deposits`, `import Portland.Corpus.CityCode`
or `import States.OR.Rules.Code.T90.N0`. Use `import Oregon` for statewide
books. The compatibility function `Portland.Corpus.lookup` searches Portland
and Oregon together. `Oregon.lookup` defaults to the official January rule
compilation. An October lookup selects the separate secondary snapshot.
The [court archive](Portland/Corpus/CourtArchive.lean) can also be imported separately.

Other languages can stream the UTF-8 JSON Lines in [Portland/Corpus](Portland/Corpus).
Each line has `citation`, `heading`, `source`, `text` and `kind`. Each book's
manifest records the ordered chunks, counts and SHA-256 digests. The book,
chunk and one-based line identify a row. The compiled library needs no
network connection or download cache.

## Local law and zoning

```lean
import Metro

#eval Metro.findHeadings (.city "gold-hill") "zoning" 5
#eval (Metro.lookup (.city "eugene") "9.0500").map (·.map (·.heading))
#eval (Metro.lookup (.city "stayton") "1.04.210").map (·.map (·.kind))
#eval (Oregon.lookup "Planning Goal 10").map (·.map (·.heading))
#eval Oregon.Zoning.lookup (.city "portland") "CE"
#eval Oregon.MiddleHousing.threshold (.city 2500 false false)
#eval (Oregon.planningGuidance.lookup "DLCD Small cities").map (·.size)
#eval Metro.planningLeads (.city "granite")
```

[MiddleHousing.lean](Oregon/MiddleHousing.lean) models the residential land
definition and population thresholds in the [2025 ORS 197A.420](https://www.oregonlegislature.gov/bills_laws/ors/ors197A.html).
It checks boundary cases and proves conditions for the non-Metro duplex
threshold and exclusions from the land definition. The caller supplies
the statutory facts, including special treatment under subsection (1)(b).
Check implementation dates, exceptions, extensions, later amendments and
local rules separately. The GIS classifications do not decide eligibility.

The [municipal sources](audit/city-sources.csv), [historical planning index](audit/planning-documents.csv)
and [transportation plans](audit/transportation.csv) supply document keys.
The [zoning table](audit/zoning.csv) identifies each publisher's labels.
Use the [source guide](audit/local.md) to interpret missing text, duplicate
keys, OCR quality, historical materials and plan status.

## Additional authorities

```lean
import Metro

#eval (Oregon.decisions.lookup "360 Or 1").map (·.map (·.source))
#eval (Metro.lookup .federal "24 CFR 100.50").map (·.map (·.heading))
#eval (Metro.lookup (.district "trimet") "TriMet Chapter 1").map (·.size)
#eval Oregon.Rent.published 2026 none
#eval Portland.Development.density "R5" 10000 2 true (some false)
```

* The [county survey](audit/county-sources.csv) lists retrieved and excluded
  sources. Review the [county guide](audit/local.md#county-publications) before
  relying on a county book. [Agency and district documents](audit/authorities.csv)
  include selected [BCD materials](https://www.oregon.gov/bcd/codes-stand/Pages/adopted-codes.aspx),
  [Metro plans and rules](https://www.oregonmetro.gov/metro-code),
  [TriMet code](https://www.trimet.org/about/code.htm) and
  [Clean Water Services standards](https://cleanwaterservices.org/development/dnc/view-the-standards/).
  Some incorporated standards and the full Metro Code are outside this snapshot.
* The [historical case register](audit/opinions.csv) tracks the Oregon and
  Oregon Appeals reporters from the [Caselaw Access Project](https://lil.law.harvard.edu/our-work/caselaw-access-project/).
  [Land use decisions](https://www.oregon.gov/luba/Pages/Final-Opinions.aspx)
  cover the 2000–2026 directories, including orders and unpublished material.
  The [Oregon Judicial Department listings](https://www.courts.oregon.gov/publications/sc/Pages/default.aspx)
  are separate metadata records. Check the original court, history, opinion,
  subsequent treatment and precedential status.
* Federal coverage includes selected [Title 42 sections](https://uscode.house.gov/us/usc/t42/s3604/)
  and section records from five volumes of [2025 Title 24 CFR](https://www.govinfo.gov/app/collection/cfr/2025/title24).
  The XML reader keeps reserved numbers and nested revisions, and can omit
  standalone appendices or lose formatting. Confirm the controlling edition.

## Publications and limits

| Material | Source and scope |
| --- | --- |
| State statutes | [2025 ORS](https://www.oregonlegislature.gov/bills_laws/Pages/ORS.aspx), 689 chapter files checked against the 19 volume totals. Includes former provisions and repeated versions |
| Constitution and procedure | [Oregon Constitution](https://www.oregonlegislature.gov/bills_laws/Pages/OrConst.aspx), [Admission Acts](https://www.oregonlegislature.gov/bills_laws/Pages/OreConstAdmission.aspx) and [ORCP](https://www.oregonlegislature.gov/bills_laws/Pages/orcp.aspx) |
| Session laws | [Oregon Laws](https://www.oregonlegislature.gov/bills_laws/Pages/Oregon-Laws.aspx) indexed by [session](audit/sessions.csv) and [chapter](audit/session-chapters.csv). Two 2025 special-session enrolled bills are retained separately |
| Agency rules | [January 5, 2026 compilation](https://secure.sos.state.or.us/oard/displayCompilation.action?compRsn=143) with 40,587 rule records and [October 25, 2026 secondary snapshot](https://huggingface.co/datasets/tocqueville-civic-library/tocqueville/tree/53aa5868e37f7d201602c5ed3776ca427ab608c3/laws/sqlite) with 40,824 rule records. See [edition differences](audit/rule-editions.csv) |
| Other statewide publications | [Governor's executive orders](https://www.oregon.gov/gov/Pages/executive-orders.aspx) and [Judicial Department rules](https://www.courts.oregon.gov/rules/Pages/default.aspx). CourtRules selects 2026 compilations. CourtArchive includes orders, proposals, forms, historic versions and administrative documents with no presumption of authority |
| Portland | [City Code](https://www.portland.gov/code) with 3,120 numbered HTML sections, [Charter](https://www.portland.gov/charter) with 297 sections and [Title 33](https://www.portland.gov/code/33) with 185 chapter PDFs across 179 chapter numbers. The [policy collection](https://www.portland.gov/policies) includes a 1,518-link directory and separately collected pages and documents |
| Regional official sources | [Clackamas County](https://www.clackamas.us/code), including [zoning](https://www.clackamas.us/planning/zdo) and linked plan materials, and the [Gresham Revised Code](https://www.greshamoregon.gov/government/city-codes-and-policies/gresham-revised-code/) |
| Additional municipal snapshots | [Code index](audit/city-code-index.csv) and [source gaps](audit/city-code-gaps.csv) for other Oregon cities |
| Regional secondary sources | [American Municipal Law](https://huggingface.co/datasets/endomorphosis/american_municipal_law/tree/dfc6ba0b3f5c7aa556a8f7888e7471674ecbceda) partitions for Beaverton, Happy Valley, Hillsboro, Cornelius, Fairview, Forest Grove, Gladstone, Lake Oswego, Milwaukie, Oregon City, Sherwood, Tigard, Troutdale, Tualatin, West Linn and Wilsonville |

The [municipal index](audit/municipal-index.csv) gives the original document
ID, GNIS place identifier and dataset update date when supplied. Dates are
dataset metadata. Verify enactment and effective dates separately. Secondary
links are locators assembled from the publisher and document IDs. Some
publishers restricted direct downloads. In particular, **507 Hillsboro
section headings lack body text**. Review the [municipal gaps](audit/municipal-gaps.csv)
and consult [Hillsboro](https://www.hillsboro-oregon.gov/our-city/city-code-charter),
[Happy Valley](https://www.happyvalleyor.gov/city-hall/municipal-code/) or
[Beaverton](https://www.beavertonoregon.gov/city-charter-city-code) before relying on a provision.
The source dataset's license field says `other`. Review its terms before
redistribution. The CC0 dedication in the vendor directory applies to
that project. The October rules use the Tocqueville Project's CC0 law data.

The 2025 ORS is **not consolidated with subsequent enactments**. Check
later amendments, referenda, effective dates and the [live OAR](https://secure.sos.state.or.us/oard/ruleSearch.action).
The live rules service declined bulk collection. This snapshot cannot
establish the law in force on a given date. It does not cover all historical
session laws, case law, agency filings, local enactments, incorporated
standards or policy attachments. Printed maps, scanned pages, tables,
deletions, footnotes and boundaries can be lost during extraction or OCR.

## Verify or rebuild

```sh
lake build
lake env lean --run tools/Check.lean --all
lake build States.OR States.OR.Rules States.OR.Faults
```

The first command builds the default libraries and examples. The second
decodes all packaged records and exercises the review examples. The third
checks the complete vendored Oregon modules and can take much longer.
See the [rebuild guide](tools/README.md) for reproducing the audit, source
collection and portable archive.

## Oregon deposit deadlines

[ORS 90.300(12)–(15)](https://www.oregonlegislature.gov/bills_laws/ors/ors090.html)
is modeled in [Deposits.lean](Oregon/Deposits.lean). For an ordinary tenancy,
termination on day 10 and delivery of possession on day 12 give day 43
as the modeled deadline for a required accounting or refund. Both dates
are needed. The separate qualifying abandonment branch uses the earliest
supplied qualifying event. The caller supplies all relevant events and
determines legal eligibility. The function does not evaluate deductions,
service methods, mailing rules, damages or factual disputes.

## Housing and rentals

Under [PCC §30.01.085 C and G](https://www.portland.gov/code/30/01/085), a
rent increase of **10% or more** over a rolling 12-month period meets the
percentage test. The tenant has 45 calendar days from receipt of the increase
notice to provide a written request. The landlord's 31-calendar-day payment
clock starts on receipt of that request.

[Relocation.lean](Portland/Title30/Relocation.lean) uses exact cents. For a
covered, nonexempt one-bedroom apartment, a change from $1,500 to $1,650
and a written request on day 45 yield a scheduled payment of $3,300.
Leasing just one bedroom in a shared dwelling instead yields $2,900.

The caller supplies the established baseline, new rent and elapsed days
(day zero is the triggering event). The model assumes a covered notice,
no applicable [exemption](https://www.portland.gov/phb/rental-services/renter-relocation-assistance),
and no prior retained assistance for this tenancy and unit. It does not
determine whether an increase is lawful, calculate service dates, or cover
termination, repayment or state rent limits. An absent result only means
the modeled conditions for scheduling payment have not been met.

As of December 12, 2026, this model uses the published code. Recheck the
[threshold proposal](https://www.portland.gov/council/documents/ordinance/relo)
and [payment proposal](https://www.portland.gov/council/documents/ordinance/reloinflation)
before applying it to later events.

## Try it

Use [Elan](https://lean-lang.org/install/manual/) and run these commands in the
project directory. If Elan is installed in your home directory and Lake is
missing from your shell, run `source "$HOME/.elan/env"` first.

```sh
lake build
lake env lean Examples.lean
```

The default build checks the library, proofs and [examples](Examples.lean).
The second command rechecks the examples directly.

To print the example, add the following inside `namespace Examples.Housing`.

```lean
#eval scheduledPayment exactTen (some 45) .oneBedroom
```

## Prior work reviewed December 12, 2026

A search of public GitHub repositories, READMEs and web results for Portland,
Lean, landlord–tenant law and the relevant code numbers found no matching
Portland Title 30 Lean implementation. This search cannot establish uniqueness.

* [lean-us-law](https://github.com/lexifina/lean-us-law) encodes Oregon law.
  Its [ORS 90.300 coverage](https://github.com/lexifina/lean-us-law/blob/main/States/OR/Rules/Code/T90/N0.lean#L666)
  records duties and references for security deposits. Portland's city
  provisions are a separate layer.
* [NYC apartment law in Lean](https://github.com/jkuncheria/nyc-apartment-law-lean)
  models housing conditions as executable predicates and proves boundary cases.
  [Montréal's municipal audit](https://github.com/hristovassilev/lean-montreal-law)
  also connects selected proofs to the underlying bylaws.
* [PDX Benefits Navigator's program data](https://github.com/NathanPickard/pdx-benefits-navigator/blob/8d538128e67ef2d14585525ea347d34b2e345210/data/programs.json#L133-L169)
  lists a strict increase above 10% and a 45-day payment window. Read literally,
  those fields miss exactly 10% and accept payments on days 32 through 45.
  The proofs `strict_misses_iff` and `payment_window_difference` check those
  differences against our reading of subsection C. This comparison concerns
  the published data fields only. We did not test the app's runtime behavior.

## Earlier parking study

The question is whether a passenger pickup lasting exactly 30 seconds counts as
parking in a no-parking zone.

The [parking definition](https://www.portland.gov/code/16/90/235) excludes a
temporary passenger transfer lasting **less than 30 seconds**. The
[no-parking zone rule](https://www.portland.gov/code/16/20/210) bans parking
and allows passenger stops lasting **at most 30 seconds**.
[§16.90.001](https://www.portland.gov/code/16/90/001) says context can change
how a definition applies.

In [Zones.lean](Portland/Title16/Zones.lean), `independentBan` applies both
restrictions independently. `specificAllowance` treats the passenger provision
as an exception to the parking ban. The theorem `readings_differ_iff` proves
that **exactly 30 seconds of passenger transfer is the only disagreement**
across the modeled cases. Neither reading is asserted to be the City's
interpretation.

Edit a `#guard` to test an
expected result, or add this line inside `namespace Examples` to print one.

```lean
#eval findings .inclusive ordinary [.hydrant 108, .inCrosswalk]
```

This event flags C and Q, for a hydrant nine feet away and a crosswalk.
Replacing `ordinary` with `cab` leaves Q. The qualifying taxi exception
removes only C. An empty list means no supplied feature triggered this section.
Other city or state rules may still apply.

### Parking coverage

Official [Portland City Code](https://www.portland.gov/code) reviewed December 12,
2026. These links point to live text. Recheck them when updating the model.

* [§16.20.130 A–V](https://www.portland.gov/code/16/20/130) is in
  [Places.lean](Portland/Title16/Places.lean). Each `Feature` describes one
  circumstance. Supply every relevant feature, including separate nearby
  driveways or intersections. `findings` returns one clause per matching
  feature in input order. A specific direction under Title 16 or the need to
  avoid a traffic conflict clears the section. `crosswalk_survives` proves
  that without those exceptions, an included crosswalk always produces Q.
* [§16.20.210](https://www.portland.gov/code/16/20/210) and
  [§16.20.213](https://www.portland.gov/code/16/20/213) are separate zone
  checks in [Zones.lean](Portland/Title16/Zones.lean). Each returns `true`
  when that rule flags the event. Under the modeled
  [stop definition](https://www.portland.gov/code/16/90/345), even a brief
  voluntary passenger transfer triggers the no-stopping rule. The zone
  comparison covers voluntary halts and compliance with police directions,
  traffic signs or signals. It leaves other causes out of scope.

### Parking assumptions

* The caller determines whether a zone applies and whether an event counts as
  parking or stopping for the location check. Run every applicable check.
  The two modules do not automatically resolve conflicts between rules.
* Measurements are exact whole inches and milliseconds. Do not round across a
  threshold. For “within” in A, B, C and S, choose `.inclusive` or
  `.exclusive`. The theorem `hydrant_boundary_iff` isolates the difference
  at 120 inches when the taxi exception is absent.
* E uses local minutes from midnight, including 08:00 and excluding 18:00,
  with the ten-foot lateral endpoints included. J requires a clear adjacent
  lane plus either two-way visibility or warnings in both directions.
  S applies the designated-space exception to both rail tests.
* Facts such as obstructed sight lines, proper signs, written permission,
  whether a taxi lawfully occupies a zone, and classifications under other
  provisions are inputs. For example, see the City's
  [driveway definition](https://www.portland.gov/code/16/90/105) and
  [taxi zone rules](https://www.portland.gov/code/16/20/240). Missing features
  are skipped. Supply known facts only and check uncertain cases separately.

Lean verifies consequences of these definitions. It cannot establish that the
facts are accurate or settle a legal interpretation. The parking model omits other
city and state rules, enforcement practice and case law.
