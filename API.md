# Oregon Lean query interface

Use the [Lean library](README.md#use-from-another-project) directly, or call
[query](tools/law.py) from Python. The CLI accepts one JSON object per argument
or input line and writes one JSON object per output line. Errors have an
`error` field and set the process exit code. The search service runs locally.

## Quick start

From the repository root with Python 3.9+ and SQLite FTS5 available, run

```sh
python3 -m venv .venv
source .venv/bin/activate
python -m pip install -r tools/requirements.txt
python tools/index_law.py
lake build
python tools/law.py '{"action":"lookup","place":"city/portland","citation":"PCC 29.60.070"}'
```

Use `{"action":"snapshot"}` without a database to check the release version,
index schema, coverage counts and review CSV hashes. File paths are relative
to the repository root. This manifest covers the core collection. The
supplemental collection carries its own attribution and inventory.

The builder verifies the chunk hashes, then atomically replaces a local index
in the ignored download cache. Rebuild after a checkout or
refresh. Restart long-lived Python clients when the dataset changes.
Only the executable checks require Lake. No network access is needed for
queries except explicit live map requests.

```python
from tools.law import query

hits = query({"action": "references", "citation": "PCC 29.60.070"})
for hit in hits["items"]:
    if hit["textMatches"] == 0:
        print(hit["target"], hit["source"], hit["start"])
```

## Source queries

```jsonl
{"action":"lookup","citation":"ORS 90.323","book":"Statutes"}
{"action":"lookup","citation":"1.01.010","place":"city/beaverton"}
{"action":"lookup","citation":"24 CFR 100.50","place":"federal"}
{"action":"lookup","citation":"TriMet Chapter 1","place":"district/trimet"}
{"action":"search","term":"accessory dwelling unit","place":"county/washington","limit":5}
{"action":"definitions","term":"tenant","book":"Statutes"}
{"action":"references","citation":"PCC 29.60.070","book":"CityCode"}
{"action":"citedBy","citation":"ORS 90.300","place":"oregon"}
{"action":"history","citation":"ORS 90.323"}
```

* Lookup, search, definition candidates and citation queries accept optional
  `book`, `place`, `kind`, `text`, `limit` (1–200, default 20) and `offset`.
  Pass `nextOffset` back as `offset` until null. Only lookup returns full text
  by default. Use the book, file, line and source to distinguish versions.
  Scope names use `city/` or `county/` plus the published slug, `oregon`,
  `federal`, `district/metro`, `district/trimet` or `district/clean-water-services`.
  Omitting filters searches all collections, including archives and guidance.
  Choose `AdministrativeRules` or `OctoberRules` to select a particular OAR edition.
* Search uses a quoted FTS phrase. Definition candidates contain a definition
  heading or related words in the document. Verify the term and scope in context.
* Citation results include character positions, a target scope and any
  ambiguity warning. `citedBy` filters the citing source by `place` and accepts
  `targetScope` from a reference hit to disambiguate local numbers. The
  `textMatches` count includes historical markers and derived sections and
  excludes missing bodies, headings and links. The graph includes ambiguous
  candidates, unlike the filtered [unmatched export](audit/unmatched.csv).
* History returns all [printed events](audit/amendments.csv) involving a key.
  Query a returned session chapter key for its timing language. A clause can
  describe a different section or an earlier act. No automatic consolidation,
  retroactivity or precedential authority is assumed.

## LOCUS lookup

```jsonl
{"action":"locus","place":"city/salem","citation":"1.010"}
```

This offline action works without SQLite or a Lean build. Use the exact number
and a place from the [LOCUS manifest](supplements/locus/collection.json).
The response keeps every matching record in `items` and provides attribution,
license, source revision and changes in `collection`. Retain those fields
when sharing results under [CC BY-NC 4.0](supplements/locus/README.md).
Unknown places produce an error. Missing numbers return an empty list.
Core searches and citations stay independent of this secondary edition.

## Live map evidence

```jsonl
{"action":"parcel","address":"1120 SW 5TH AVE","city":"Portland","live":true}
{"action":"parcel","parcel":"R246103","live":true}
{"action":"parcel","longitude":-122.67871,"latitude":45.515671,"live":true}
{"action":"point","longitude":-123.0868,"latitude":44.0521,"live":true}
```

A `parcel` request sends one address, identifier or WGS84 point to
[PortlandMaps tax lots](https://www.portlandmaps.com/arcgis/rest/services/Public/Taxlots/MapServer/0).
Text matches are exact after whitespace and case normalization. Supported
identifiers include `PROPERTYID`, `STATE_ID` and `TLID`. A point shared by
several lots returns candidates. Only a unique lot proceeds to polygon queries.
The optional `city` filter uses the address city and cannot establish jurisdiction.
The separate `point` action samples the coordinates directly, including the
statewide zoning layer. Regional layers have smaller extents. Polygon and
point queries send geometry to the listed services. They request no ownership
or financial fields.

For a parcel, `siting.status` becomes `contained` only when the service places
the whole tax lot inside the [Portland boundary](https://www.portlandmaps.com/arcgis/rest/services/Public/Boundaries/MapServer/13)
and one incorporated [zoning feature](https://www.portlandmaps.com/arcgis/rest/services/Public/Zoning/MapServer/0)
with recognized codes. Every other intersecting zoning feature must match
the service's touches predicate by object ID. See `layers.portlandWithin`,
`zoneWithin`, `zoneTouches` and `zoning` for the evidence. Other results include
`split_or_unresolved`, `county_zoning`, `unrecognized_designation` and
`unavailable`. A failed query or an empty result cannot establish clearance.

Pass each `chapterLeads` entry to `lookup` by adding `"action":"lookup"`.
Confirmed touch-only neighbors are excluded from parcel leads. Unresolved
intersections can still suggest chapters to review. The December 13, 2026
[map inventory](audit/portland-map-codes.csv) covers the distinct base,
overlay and plan district symbols returned for `UNINC='N'`. The [review file](audit/portland-map-review.csv)
keeps county designations and both records for each reused chapter number.
Check the headings for 33.566 and 33.575 before selecting a record.
Run `python tools/map_codes.py` to rebuild both files offline from the saved
symbols and local chapters. Add `--live` to refresh the symbol list.

## Executable Lean checks

These commands invoke [Decide.lean](tools/Decide.lean) using the compiled
library. They screen specific facts. They cannot issue a permit or determine
all the law applicable to an address.

```jsonl
{"action":"adu","city":true,"population":2501,"insideGrowthBoundary":true,"detachedZone":true,"vacation":false}
{"action":"rent","weekly":false,"firstYear":false,"earlierIncrease":false,"written":true,"days":90}
{"action":"rentCap","increase":{"year":2026,"oldCents":100000,"newCents":109501,"coveredBy323_2":true,"certificateUnder15Years":false,"regulatedAffordable":false,"tenantShareUnchangedOrLower":null,"requiredByProgramOrIncome":null}}
{"action":"density","zone":"R5","siteSqFt":10000,"units":2,"newDevelopment":true,"constrained":false}
{"action":"portland","proposal":{"zone":"R5","lotSqFt":5000,"units":3,"footprintSqFt":2250,"heightIn":360,"frontIn":120,"sideIn":60,"rearIn":60,"garageIn":null,"qualifyingFrontage":true}}
{"action":"bounds","minimum":20,"maximum":15}
{"action":"fairHousing","requiresOrPermits":true,"discriminatory":null}
{"action":"resolve","day":"2026-05-01","rules":[{"citation":"Example A","authority":"city","effect":"allow","firstDay":"2026-01-01","endExclusive":null,"applies":true,"exceptionApplies":false,"displacedBy":null,"precedenceChecked":true},{"citation":"Example B","authority":"state","effect":"deny","firstDay":"2026-02-01","endExclusive":"2026-06-01","applies":true,"exceptionApplies":false,"displacedBy":null,"precedenceChecked":true}]}
```

* [Rent](Oregon/Rent.lean) uses integer cents and basis points from the
  [DAS rates](https://www.oregon.gov/das/OEA/Pages/Rent-Stabilization.aspx)
  for 2026 and 2027. Establish coverage under the [2025 ORS chapter 90](https://www.oregonlegislature.gov/bills_laws/ors/ors090.html)
  first. The timing example uses the preceding 12-month period. The cap example
  assumes a continuing nonweekly tenancy. Notice service and local protections
  need separate review. `certificateUnder15Years` concerns first occupancy
  certification measured at notice. Never extrapolate a rate to another year.
* [ADU](Oregon/Review.lean) uses the city or county population, growth boundary,
  detached zoning and vacation occupancy facts in [ORS 197A.425](https://www.oregonlegislature.gov/bills_laws/ors/ors197A.html).
  [Portland](Portland/Title33/Development.lean) screens selected
  [Chapter 33.110](https://www.portland.gov/sites/default/files/code/110-sd-zone_2.pdf)
  tables for triplexes and fourplexes. Use whole square feet and inches.
  `garageIn:null` asserts no applicable garage entrance. Coverage is expressed
  in fortieths of a square foot. Verify frontage, FAR, adjustments, exceptions,
  overlay and plan district standards independently.
* [Resolution](Oregon/Review.lean) assumes one act, subject, jurisdictional
  context and unit system. Dates are ISO calendar days or consistent ordinals.
  The first day is inclusive. A null end means an established open interval.
  Null applicability, exception or start date leaves relevant evidence unresolved.
  Use `precedenceChecked:false` if priority, transition rights or a sunset
  remain uncertain. Supply a controlling citation in `displacedBy` only after
  independent review. The resolver distinguishes allow, deny, conditional,
  conflicting, insufficient and review outcomes. It does not choose a winner
  by government level. The [42 USC 3615](https://uscode.house.gov/us/usc/t42/s3615/)
  check requires separate evidence of what the law permits or requires and of
  discrimination. The result is limited to the particular action.

## Building checks

[Setup, edition rules and IFC examples](Oregon/Building/README.md) ·
[Source and gap register](audit/building-checks.csv)

```jsonl
{"action":"buildingInventory","discipline":"residential","prefix":"M1305"}
{"action":"buildingInventory","discipline":"plumbing","prefix":"707."}
{"action":"buildingInventory","discipline":"mechanical","prefix":"1109.2.5"}
{"action":"structLean"}
{"action":"building","facts":[{"rule":"panelDepth","subject":"EP-03","edition":"2026 OESC","evidenceRef":"Synthetic survey A","scopeConfirmed":true,"exceptionsCleared":true,"coverageConfirmed":true,"systemVolts":208,"currentKind":"AC","voltsToGround":120,"unitBasis":"US","energizedService":true,"unit":"um","probeUm":2000000,"measured":800000,"uncertainty":1000},{"rule":"applianceDepth","subject":"AHU-01","edition":"2025 OMSC","evidenceRef":"Synthetic survey B","scopeConfirmed":true,"exceptionsCleared":true,"coverageConfirmed":true,"unit":"um","probeUm":2000000,"measured":1000000,"uncertainty":1000}]}
```

The [2023 residential appliance checks](Oregon/Building/README.md#residential-appliance-access)
use `applianceLocation`, `newStructure`, `unitBasis` and the existing
passage, opening or service survey fields. Confirm the rough frame with
`roughFrameConfirmed` for underfloor openings. Use `homeAccess` only as
an IFC equipment selector. The Lean API takes the individual rules below.

For [residential removal and electrical evidence](Oregon/Building/README.md#residential-removal-and-electrical-evidence)
supply `accessReview.path` for `homeRemoval` and `accessReview.electrical`
for `homeAtticPower` or `homeUnderfloorPower`. Use the same evidence fields
as `removalFit` and `atticElectrical` below with explicit location,
`newStructure` true and `directAccessException` false.

The [residential duct survey](Oregon/Building/README.md#residential-hvac-ducts)
uses `ductReview` for each determination. Search for `N1105.` using
`buildingInventory` with discipline `residential` to see the Oregon
bulletin, [2023 adoption summary](Oregon/Building/README.md#residential-amendment-locations),
separate errata and the 2026 chapter index. Select `2026 ORSC`
with rule names ending in `26` for the [2026 residential duct profile](Oregon/Building/README.md#2026-exterior-ducts-and-test-records).
The `ductReview.survey` object carries `dwellingMm2` for the measure
count and `servedMm2` for the leakage comparison. Each reading has
integer `value` and `error` fields. Use `buildingNotice` for a finding
that omits those readings and the private evidence identifiers.

The [2026 fan checks](Oregon/Building/README.md#residential-ventilation-fans)
use `residentialFanReview`. Provide `points` as an array of paired airflow
and power readings from individual listed ratings. Use `centralSupply`
for the separate whole-house supply restriction.

The [residential control checks](Oregon/Building/README.md#residential-temperature-and-humidity-controls)
use `climateReview`. Supply a separate determination for each HVAC
system's inventory and for each device capability. A humidistat used
only for moisture removal does not count toward `additionCount`.

Use `splitReview` for the [2026 split-system checks](Oregon/Building/README.md#split-system-heating).
For direct JSON use lower camel case and supply `heating` and `cooling`
for the verified pair. For an exception use `dwellingMm2` with integer
`value` and `error`. A failed exception identifies the specific outstanding
conditions in the qualitative notice.

Use `pipeInsulationReview` for each [2026 pipe insulation determination](Oregon/Building/README.md#residential-pipe-insulation).
For direct JSON, provide lower camel case fields with `value` and
`error` pairs for `lowMilli`, `highMilli`, `milliR` and `startUm` where
applicable. Only fluid temperatures accept negative values.

For [heating and water heating measures](Oregon/Building/README.md#heating-and-water-heating-measures),
use `heatMeasureReview` with the selected system, verified inventory and
lower camel case fields. Ratings such as `afue`, `hspf2`, `seer2`, `cop`
and `uef` use integer `value` and `error` in thousandths. For HVAC also
evaluate the matching `combustionMeasure23` or `combustionMeasure26`.
The results describe independent conditions within a selected option.

Use `homeLightReview` for the [2026 residential lighting checks](Oregon/Building/README.md#residential-lighting).
Supply lower camel case fields. For numeric comparisons use `input` in
milliwatts, `flux` in millilumens and `elapsedSeconds` in seconds as
integer `value` and `error` pairs. Lamp `kind` is `LED`, `COMPACTFLUORESCENT`,
`FLUORESCENT` or a verified `other`.

The [refrigerant riser example](Oregon/Building/README.md#refrigerant-risers)
uses `refrigerantReview` per fact. Its `crossings` object supplies the
`definite` and `possible` counts. Mass and volume readings each contain
`value` and absolute `error` in the indicated units. An elected A2L
alternate gets a separate design standard finding.

Search the [Oregon BCD supplement index](audit/building-supplements.csv)
for interpretations, alternate methods, appeals and technical bulletins.

```json
{"action":"buildingSupplements","discipline":"mechanical","search":"refrigerant"}
```

Both filters are optional. Every word in `search` must occur somewhere
in the citation, title, program or discipline. The agency list has no
dedicated accessibility or fire program. Search those topics across
programs. Other filters include `elevator`, `boiler` and `manufactured`.
Use the agency ID and URL to distinguish repeated citations. The 117
entries include six marked rescinded and one missing document. A hash
confirms a match between the index and corpus manifest. Check status,
edition and applicability independently.

Electrical interpretations carry an `electricalStatus` field. Under
[OAR 918-305-0005](https://secure.sos.state.or.us/oard/viewSingleRule.action?ruleVrsnRsn=340105),
the eight dated electrical interpretations in this snapshot are historical
as of October 1, 2026. The date comes from the archived PDF revision.
A different or missing revision needs review. These records supply no
electrical check links. Other disciplines and the agency's separate
`rescinded` marker remain independent.

Each result includes `experimentalChecks` for the selected discipline.
Omit `discipline` to include every linked check across programs. For
example, a search for `17-01` finds the accessibility checks linked to
the ruling filed under Structural / OSSC. Selecting `structural` restricts
the check list to structural rules.
The index links a check only when the agency document URL and verified
hash match the check register and the entry has no rescission flag.
For example, searching for `23-02` under `mechanical` returns water heater
drain checks. A residential search can find the same document without
applying those mechanical checks. An empty list says nothing about
whether a requirement applies. To regenerate the index from the matching agency list
cache, run `python3 tools/building_supplements.py --write`.

For the City of Portland, search the separate [building official
determination index](audit/portland-determinations.csv) offline.

```json
{"action":"portlandDeterminations","search":"19-08 dryer"}
```

Omit `search` to list all 37 entries. Each term must occur in the identifier
or topic. The result includes local source links, PDF hashes and
`experimentalChecks` matched by both PDF URL and hash. An empty check list
leaves that determination for review. Verify local applicability even
when checks are available. Use the exact selector in `buildingInventory`
to find its IFC examples.

When `mechanicalRecord.lpGas` is true, the three recorded gas-test checks
require `firstStageConfirmed` and `lpSegment` in that record. Use
`upstream`, `regulator`, `downstream` or `mixed`. The public report and
notice include `scopeCitation` and `scopeSource` for the delivery boundary.
Missing evidence cannot establish that the mechanical test rules apply.

To find reproducible examples for one check, pass its exact rule name.

```json
{"action":"buildingInventory","rule":"adaBasinHeight"}
```

This selects the rule’s discipline and returns all its source records in
`checks`. Each item in `ifcExamples` pairs a model with its review manifest
and lists observed `outcomes`. For example, `basin-geometry.json` uses
direct measurements and `ada-basin.json` uses inspection records.
`subjectProfiles` lists observed `ifcClass`, `predefinedType` (nullable),
`propertySets` and `quantitySets` for the selected rule's subjects.
`manifestGroups` lists the review sections of the whole example.
These observations describe synthetic inputs. A set on the subject may serve
another check and a check may also use related objects or reviewer assertions.
When `generated` is false, look in [the fixtures](tools/fixtures/building).
Otherwise use [the example generator](Oregon/Building/README.md#ifc-examples-by-rule).
The lookup needs no IFC installation. A conflicting discipline or unknown
rule is an error. Coverage counts and prefix searches still apply to the
whole selected discipline.

Use `publisherContents` to find printed starting pages in the books.
For example, request
`{"action":"buildingInventory","discipline":"mechanical","prefix":"502.16"}`.
The `matches` array includes the parent identifier `502`, contents PDF
page 6 and printed section start `50`. Look up the row's `sku` in
`publisherContents.books` for the edition, URL and PDF digest. Without a
prefix only the book summary and notice are returned. Prefix matching
is case-insensitive here and includes the parent section of a dotted or
parenthesized citation. A page pointer cannot establish that a subsection
exists or where it begins. These rows stay separate from `locators` and
coverage counts. See the [publisher index](Oregon/Building/SOURCES.md#publisher-section-index).

For a section-by-section review, request
`{"action":"buildingInventory","sectionBook":"5130L25"}`. Use a SKU from
`publisherContents.books`. This selects the discipline and adds a
`sectionReview` for the entire selected book. A prefix still filters the
ordinary lookups. Use a separate request to inspect a single rule.

Each nonreserved entry in `sectionReview.sections` lists the printed
starting page, linked rule names and the subset with both synthetic
IFC outcomes. A rule can cite several sections. `linkedRules` counts each
such rule once. `withoutCitation` counts sections that lack a leading
citation in experimental checks with the same edition and discipline.
Check `outsideIndex`, `withoutLeadingCitation` and `separatelyDatedRules`
for amendments, alternate methods and other references that the join
could miss. Follow the rule names back to `checks` for the actual source
and unresolved branches. Even a cited section may have only one tested
condition from an erratum or alternate method.

The offline `buildingInventory` action returns the [edition list](audit/building-editions.csv),
source links, check register and counts of indexed provision identifiers. The `coverageByDiscipline` summary counts edition records, indexed locations
and experimental checks separately. `ifcDecisive` counts checks exercised
by a passing or failing synthetic model. `ifcBothOutcomes` counts checks
with both results. `withoutDecisiveExample` and `unregisteredExamples`
list discrepancies. The summary covers the whole selected discipline
regardless of the locator prefix.

`coverageByEdition` groups the rule and IFC example counts by discipline
and edition. The keys match `editions` even for books without executable
checks. For example, `coverageByEdition.manufactured["2002 OMD&P"]` isolates
park work. Use `checksByEditionLabel` to distinguish a dated amendment from
other checks within the same book. `checksBySource` counts the primary
registered source URL for each experimental rule, combining page fragments.
For example, the five accessibility alternate checks for 2025 OSSC chapter 11
come from BCD ruling SAM 17-01. They do not establish integrated chapter coverage.
A zero count means no registered
experimental checks for that edition in this discipline. The counts
do not establish the percentage of the code covered.

Omit `discipline` for all entries. Include a nonempty `prefix` for matching source
locators. For example, query
`{"action":"buildingInventory","discipline":"electrical","prefix":"110.26(A)(2)"}`
to see separate width and door-motion topics. Selected NEC, OMSC, OPSC and ORSC locators include
`printedPage`, `sha256`, `topic`, `rules` and `gap`. Their `scope` is
`partial` for a related experimental check or `review` for unimplemented topics.

For Oregon electrical amendments, request
`{"action":"buildingInventory","discipline":"electrical","prefix":"230.67"}`.
The `amendment` metadata identifies explicit exclusions in `notAdopted`,
subparts in `delayed` with an inclusive `startsOn`, and an `endsBefore`
boundary for a temporary amendment or exclusion. The `expires` description
distinguishes an expiring exception from an entire amendment. These notes
cover selected 2026 Table 1-E rows. Read only the named parts. A date
or an empty rule list cannot establish compliance. Confirm the code
election under OAR 918-305-0020, then check the remaining provisions.

Use `prefix: "TIAs"` with the electrical inventory to find the seven
`interimAmendments` listed by Oregon and the separate `comparisonDocuments`.
Each record preserves the NFPA URL, digest, publisher dates, page count
and both citation fields. Resolve the 26-4 and 26-9 differences before
using either mapping for automated decisions.
For motor and PV checks, search by provision with `prefix` set to
`430.132`, `680.21` or `690.12`. The NFPA rows pair the publisher
source and digest with `adoptionSource` and `adoptionSha256` for Oregon.
The separate 690.12 state row covers the Oregon changes for additions.
For classified locations, search `501.15(B)(2)` for a conduit exit
or `506.30(A)` for a metal raceway bonding point. The distance report
includes `surveyUm` (value and absolute error) and `maximumUm` for the
selected unit basis. Public notices omit the measurements.

For 2026 ORSC Chapter 11, request
`{"action":"buildingInventory","discipline":"residential","prefix":"N11"}`.
Each heading lists its external `dependencies` with the category, reference
and page of the citation. A table reference can appear on a later page.
Cross-references and continuations have empty lists. These are source
leads only. Check applicable editions, scope and amendments independently.
For `boiler` and `elevator`, search by standard (such as `ASME B31.`)
or section (such as `1.6.3`). A `reference` row gives the adopting rule,
clause and standard edition. An `amendment` row identifies a starting page
in Table 2-B or 2-L. Use the boiler `part` alongside its section number.
See [elevator equipment spaces](Oregon/Building/README.md#elevator-equipment-spaces) for the service and drainage inputs.
A boiler or elevator row marked `not-adopted` is excluded under that amendment table only.
Query `{"action":"buildingInventory","discipline":"boiler","prefix":"3.3.4"}`
for the [heating boiler checks](Oregon/Building/README.md#heating-boiler-clearance).
See the [source checklist](Oregon/Building/SOURCES.md#boiler-and-elevator-sources).
In the 2026 ORSC Chapter 1 index, filter `marker` by `heading`,
`cross-reference` or `reprint`. For example, `R110` is cited on page 5
and starts on page 14. `marking` describes the color of the printed
identifier only. Check the [source notes](Oregon/Building/SOURCES.md#residential-administration).
For manufactured dwellings, query
`{"action":"buildingInventory","discipline":"manufactured","prefix":"10-2"}`.
Use `source` to distinguish the 2010 installation code from the separate 2002
park chapter. Check `kind` for same-numbered tables and provisions.
See [adjacent pits](Oregon/Building/README.md#adjacent-elevator-pits) and [accessible doors](Oregon/Building/README.md#accessible-swinging-doors) for geometry and record requirements.
For accessibility, use a numeric prefix such as `405.2`. The DOJ chapter
index identifies each provision, figure and table separately by `kind`.
A `marker` of `repeat` preserves another occurrence of a number. Some
figure captions also distinguish numbered exceptions. The parking rows
have additional topic and rule annotations. Federal applicability needs
independent confirmation.
See [fixture setting](Oregon/Building/README.md#plumbing-fixture-setting) for the side, front and spacing survey.
For plumbing, `plumbingCrosswalk` compares the contents snapshot with the
[change-summary index](audit/opsc-2026-change-pages.csv). Use a prefix such
as `713.7` to find the page, numeric token color (`marker`), paired number
(`relatedIdentifier`) and exact contents match (`inContents`). For a UPC
range, only the start and end are indexed. Some entries have a `review`
note explaining a mismatch. Consult the source page before applying a rule.
Counts include unimplemented provisions and repeated amendment rows.
A missing locator means the index is incomplete or the reference differs.
The `structLean` action returns structural code identifiers and relationships.

Use `buildingNotice` with the same `facts` array to share a qualitative
finding. The response keeps edition and section identifiers, the source
link, scope, exclusions, status, a short reason and a suggested next step.
Numerical measurements, limits, targets and private input are omitted.
Match the item number to the private run. Use the IFC option `--qualitative`
for the same output. The detailed evaluator and inventory remain accessible
through separate actions. Restrict access to those actions independently.

Use `buildingReport` with the same `facts` array for a
[findings-only export](Oregon/Building/README.md#sharing-findings-without-sharing-the-source-book).
Each item has a one-based number. `checkScope` describes the selected test
and `outsideCheck` names related issues the test leaves open. Both use
original descriptions from the rule definition, even when project evidence
is missing. The report omits subjects, evidence references, IFC metadata
and free-form input. Only a failed comparison includes
remediation guidance. For scalar failures the target allows for unchanged
measurement uncertainty. An outcome requiring review has no correction
target. Keep the full review privately to trace each item.

The `building` action evaluates a nonempty array in order. Each finding includes the
supported edition, citation, numerical limit, scope and exclusions. The input
facts are echoed in `assumptions.facts`. All listed rules support the [IFC profile](Oregon/Building/README.md#evidence-contract-for-the-ifc-adapter).

| Rule | Edition | Measurement | Unit |
| --- | --- | --- | --- |
| limitedShort | 2026 OESC | Short dimension of the clear equipment access opening | um |
| limitedLong | 2026 OESC | Long dimension of the same opening | um |
| rearDepth | 2026 OESC | Rear service gap for nonelectrical work | um |
| openPassage | 2026 OESC | Front route with equipment leaves open simultaneously | routes |
| largeAccess | 2026 OESC | Two end routes at one qualifying large assembly | routes |
| dedicatedHeight | 2026 OESC | Panel footprint free of foreign systems from floor or grade | um |
| panelDepth | 2026 OESC | Enclosed panel front depth, SI or US basis | um |
| panelOpening | 2026 OESC | Minimum available opening across panel leaves | millidegrees |
| personnelOpening | 2026 OESC | Minimum personnel door opening toward egress | millidegrees |
| personnelHardware | 2026 OESC | Personnel door exit hardware category | determination |
| exitListing | 2026 OESC | Conditional OSSC device listing record | determination |
| exitActuator | 2026 OESC | Conditional OSSC active span relative to leaf | determination |
| exitForce | 2026 OESC | Conditional OSSC peak unlatching force | mN or milli-lbf |
| balancedPad | 2026 OESC | Conditional OSSC balanced door pad type and reach | determination |
| electricalLocks | 2026 OESC | Enclosure lock and access record | determination |
| panelControls | 2026 OESC | Ordinary workspace lighting controls | determination |
| highVoltageControls | 2026 OESC | High voltage lighting controls | determination |
| lightingService | 2026 OESC | High voltage maintenance hazard assessment | determination |
| panelWidth | 2026 OESC | Clear working width spanning the entire front | um |
| panelHeight | 2026 OESC | Clear working height above the standing surface | um |
| replacementDepth | 2026 OESC | Pre-July 1978 retained-location service replacement depth | um |
| panelLighting | 2026 OESC | §110.26(D) indoor working-space floor average | milli-fc |
| highVoltageLighting | 2026 OESC | §110.34(D) indoor working-space floor average | milli-fc |
| applianceDepth | 2025 OMSC | Control-side service depth | um |
| applianceWidth | 2025 OMSC | Control-side service width | um |
| applianceRouteWidth | 2025 OMSC | Continuous clear passage width | um |
| applianceListing | 2025 OMSC | §301.7 Listing and labeling for the installed use | determination |
| labelTesting | 2025 OMSC | §301.8.1 Agency testing and retained evidence | determination |
| labelInspection | 2025 OMSC | §301.8.2 Production checks against tested equipment | determination |
| labelAgency | 2025 OMSC | §301.8.2.1 Agency competence, objectivity and disclosures | determination |
| labelLab | 2025 OMSC | §301.8.2.2 Instrument adequacy and periodic calibration | determination |
| labelStaff | 2025 OMSC | §301.8.2.3 Experience and training across testing roles | determination |
| nameplateIdentity | 2025 OMSC | §301.9 Identification and physical condition of the appliance plate | determination |
| nameplateRatings | 2025 OMSC | §301.9 Presence of ratings for all confirmed categories | determination |
| componentMarks | 2025 OMSC | §301.9 Electrical markings across the component inventory | determination |
| fuelSuitability | 2025 OMSC | §301.12 Appliance compatibility with fuel and site altitude | determination |
| fuelConversion | 2025 OMSC | §301.12 Change of fuel, approval and manufacturer instructions | determination |
| fuelInput | 2025 OMSC | §301.12 Observed operating input within the documented range for the site elevation | determination |
| vibrationRestraint | 2025 OMSC | §301.13 Supplemental restraint for vibration isolation | determination |
| repairApproval | 2025 OMSC | §301.14 Defect correction and preservation of approval | determination |
| windSupport | 2025 OMSC | §301.15 Recorded wind design and installation for exposed equipment and supports | determination |
| floodProtection | 2025 OMSC | §301.16 Lowest equipment elevation or documented flood protection alternative | determination |
| coastalWalls | 2025 OMSC | §301.16.1 Equipment attachments and penetrations in designated coastal wave areas | determination |
| seismicSupport | 2025 OMSC | §301.18 Design and installation of required seismic supports and anchorage | determination |
| hoodSuppression | 2025 OMSC | Verified Type I hood suppression determination | determination |
| gasTestPressure | 2025 OMSC | Recorded minimum gauge pressure during hold | milli-psig |
| gasTestDuration | 2025 OMSC | Continuous hold in a verified record | seconds |
| gasTestDrop | 2025 OMSC | Perceptible loss reported in the lower service pressure branch | drop |
| h2Floor | 2025 OMSC | Natural ventilation floor area | um2 |
| h2Output | 2025 OMSC | Combined rated hydrogen generation | uL/s or micro-scfm |
| h2Short | 2025 OMSC | Smallest opening dimension | um |
| h2Band | 2025 OMSC | Greatest opening reach from the applicable room boundary | um |
| h2FreeArea | 2025 OMSC | Smaller net air opening against garage volume | um2 |
| h2Pair | 2025 OMSC | One permanently open exterior pair | pair |
| h2Ignition | 2025 OMSC | Highest ignition point relative to ceiling or exhaust | um |
| h2Engineered | 2025 OMSC | Recorded approval of engineered alternative | approval |
| guardPresent | 2025 OMSC | Guard at a surveyed edge | guard |
| guardHeight | 2025 OMSC | Guard top above the walking surface | um |
| guardEnds | 2025 OMSC | Shorter of both end extensions | um |
| guardGap | 2025 OMSC | Largest clear aperture diameter, strict limit | um |
| pitFloor | 2025 OMSC | Appliance above the pit floor | um |
| pitSides | 2025 OMSC | Smallest of four setbacks | um |
| pitControl | 2025 OMSC | Excavation on the appliance control side | um |
| pitLining | 2025 OMSC | Lowest lining top above grade when required | um |
| pitSafeguards | 2025 OMSC | Soil separation and approved flood protection | safeguards |
| ignitionHeight | 2025 OMSC | Lowest verified ignition source relative to the floor | um |
| garageHeight | 2025 OMSC | Bottom of a vehicle-area appliance relative to the floor | um |
| applianceGrade | 2025 OMSC | Support top or suspended appliance base above grade | um |
| applianceService | 2025 OMSC | Largest clear square at one verified service point | um |
| applianceRouteHeight | 2025 OMSC | Headroom over the surveyed passage | um |
| applianceRouteLength | 2025 OMSC | Centerline length for attics and underfloor passages | um |
| homeOpeningShort | 2023 ORSC | Short side of a residential attic clear opening or underfloor rough frame | um |
| homeOpeningLong | 2023 ORSC | Long side of a residential attic clear opening or underfloor rough frame | um |
| homeRouteWidth | 2023 ORSC | Clear passage width to a residential attic or underfloor appliance | um |
| homeRouteHeight | 2023 ORSC | Clear headroom across the residential appliance passage | um |
| homeRouteLength | 2023 ORSC | Residential appliance passage length along the full centerline | um |
| homeAtticDeck | 2023 ORSC | Continuous solid flooring along the attic access route | um |
| homeLining | 2023 ORSC | Minimum passage wall extension above adjoining grade | um |
| homeService | 2023 ORSC | Clear square on one level service side of a residential appliance | um |
| applianceOpeningShort | 2025 OMSC | Smaller clear dimension of attic or underfloor opening | um |
| applianceOpeningLong | 2025 OMSC | Larger clear dimension of attic or underfloor opening | um |
| atticFloorWidth | 2025 OMSC | Continuous deck width beneath the passage | um |
| underfloorLining | 2025 OMSC | Lowest lining top above adjoining grade | um |
| loftRungWidth | 2023 ORSC | Minimum clear rung width | um |
| loftPitchMin | 2023 ORSC | Minimum spacing between successive rungs | um |
| loftPitchMax | 2023 ORSC | Maximum spacing between successive rungs | um |
| loftPitchSpread | 2023 ORSC | Rung spacing variation | um |
| loftIncline | 2023 ORSC | Deviation from 75° above horizontal | millidegrees |
| loftRungRating | 2023 ORSC | Minimum individual rung rating | g or milli-lb |
| escapeOpenings | 2023 ORSC | Qualifying escape openings in one verified space under amended R310.1 | openings |
| loftFloorArea | 2023 ORSC | Strict cap for one sleeping loft | um2 |
| loftHighArea | 2023 ORSC | Portion of floor under higher ceiling zones | um2 |
| loftHeadroom | 2023 ORSC | Least finished height above the sleeping loft | um |
| loftBelow | 2023 ORSC | Least clear height below the loft floor assembly | um |
| loftRoomShare | 2023 ORSC | Single-loft room area exception | um2 |
| hvacEnergy | 2025 OMSC | HVAC design and installation records under the energy code | determination |
| gasInterface | 2025 OMSC | Fuel gas piping, equipment and venting review under Appendix C | determination |
| electricalInterface | 2025 OMSC | Electrical connections, wiring and controls serving mechanical equipment | determination |
| plumbingInterface | 2025 OMSC | Potable supply and building drainage connections serving mechanical equipment | determination |
| rodentEntry | 2025 OMSC | Rodent entry protection of a building and walls enclosing a qualifying space | determination |
| serviceDisruption | 2025 OMSC | Access plans for inspection, service, repair and replacement | determination |
| removalFit | 2025 OMSC | Fixed orientation of the largest appliance through a straight passage and opening | determination |
| dwellingAccess | 2025 OMSC | Selected dwelling access alternative with the door open | determination |
| homeRemoval | 2023 ORSC | Fixed orientation of the largest residential appliance through a straight passage and opening | determination |
| homeAtticPower | 2023 ORSC | Residential attic opening switch, nearby light and power outlet | determination |
| homeUnderfloorPower | 2023 ORSC | Residential underfloor opening switch, nearby light and power outlet | determination |
| atticElectrical | 2025 OMSC | Attic opening switch, controlled light, power outlet and electrical review | determination |
| installationTerms | 2025 OMSC | Installation conditions and availability of instructions at inspection | determination |
| garageSeparation | 2025 OMSC | One reviewed parking garage connection to a fuel appliance room | determination |
| ignitionZone | 2025 OMSC | Ignition source in a classified area with open hazardous operations | determination |
| hydrogenInstallation | 2025 OMSC | Hydrogen installation conditions and garage ventilation path selection | determination |
| plantProtection | 2025 OMSC | Building code protection review for boiler or furnace rooms | determination |
| combustibleGap | 2025 OMSC | Uniform separation from combustible objects over their unrestricted travel | um |
| areaMarking | 2025 OMSC | Marking of an appliance serving an area beyond its installation space | determination |
| locationConditions | 2025 OMSC | Review of placement conditions in the listing and other applicable provisions | determination |
| hazardLocation | 2025 OMSC | Listing and approval for the specific hazardous installation | determination |
| fuelRoom | 2025 OMSC | Fuel-fired appliance placement and documented combustion exceptions | determination |
| combustionSource | 2025 OMSC | Room of origin for every identified combustion-air intake | determination |
| damageBarrier | 2025 OMSC | Approved physical protection at exposed appliance locations | determination |
| enclosureListing | 2025 OMSC | Listing for a furnace or boiler in a closet or alcove | determination |
| outdoorLocation | 2025 OMSC | Listing and label for outdoor appliance installation | determination |
| shaftIntrusion | 2025 OMSC | Mechanical component overlap with inventoried elevator shaft volumes | determination |
| careAppliance | 2025 OMSC | Fuel-burning appliance or fireplace review in the applicable care occupancy | determination |
| structureSafety | 2025 OMSC | Structural integrity and final condition after mechanical work | determination |
| assemblyProtection | 2025 OMSC | Protection review of mechanical penetrations in applicable assemblies | determination |
| woodAlteration | 2025 OMSC | Wood framing alteration review against the building code | determination |
| engineeredWood | 2025 OMSC | Manufacturer or registered designer basis for an engineered wood alteration | determination |
| trussApproval | 2025 OMSC | Written concurrence and registered designer approval for altered trusses | determination |
| trussLoad | 2025 OMSC | Additional truss demand against verified reserve for the stated load pattern | determination |
| coldFormedCut | 2025 OMSC | Applicable cold-formed steel standard for structural or nonstructural framing | determination |
| steelAlteration | 2025 OMSC | Registered designer direction for structural steel alterations | determination |
| pipeSpacing | 2025 OMSC | Largest interval between consecutive supports on a straight surveyed run | um |
| pipeContinuous | 2025 OMSC | Continuity of support for a horizontal lead pipe | determination |
| pipeGuides | 2025 OMSC | Mid-story guide observations across a vertical run | determination |
| pipeLoads | 2025 OMSC | Support strength against documented static and applicable dynamic demands | determination |
| pipeContact | 2025 OMSC | Approved contact material, compatibility and galvanic protection | determination |
| pipeAttachment | 2025 OMSC | Approved structural attachment of the reviewed hanger or anchor | determination |
| pipeSeismic | 2025 OMSC | Seismic design and installation of the support and anchorage | determination |
| shieldThickness | 2025 OMSC | Steel shield thickness at the nearest edge | nm |
| shieldExtension | 2025 OMSC | Vertical shield extension at sole or top member | um |
| nailThickness | 2026 OPSC | Steel nail plate thickness on an exposed face | nm |
| nailExtension | 2026 OPSC | Lesser extension along framing past outside pipe edges | um |
| cleanoutFront | 2026 OPSC | Smaller dimension of the front survey rectangle | um |
| cleanoutPath | 2026 OPSC | Joint width and height along one underfloor path | routes |
| cleanoutExtension | 2026 OPSC | Length of a verified straight two-way fitting extension | um |
| cleanoutHeight | 2026 OPSC | Vertical clearance on the cleanout route | um |
| pdxFireGrade | 2026 PFC | Portland fire access profile | steepSegments |
| yamhillFireGrade | 2025 OFC | Yamhill access guide profile by road class and approval | steepSegments |
| pdxAccessSeparation | 2026 PFC | Separation of two required accesses for a commercial or industrial site | um |
| pdxHydrantWidth | 2026 PFC | Clear width at a hydrant | um |
| pdxDeadEndWidth | 2026 PFC | Width for a verified dead-end length band | um |
| pdxLaneSigns | 2026 PFC | Distinct sides with fire lane signs | sides |
| pdxGateWidth | 2026 PFC | Clear opening with gate fully open | um |
| pdxGateMotion | 2026 PFC | Gate movement category | motion |
| fireRoadHeight | 2025 OFC | Yamhill commercial access road vertical clearance | um |
| cleanoutWidth | 2026 OPSC | Minimum unobstructed underfloor path width | um |
| adaRampSlope | 2010 ADA | Running slope of a straight new accessible ramp run | determination |
| adaRampCross | 2010 ADA | Cross slope of a straight new accessible ramp run | determination |
| adaRampRise | 2010 ADA | Vertical rise along a single new accessible ramp run | determination |
| elevatorPitMaterial | 2024 Oregon Elevator Specialty Code | Presence and material of the guard between adjacent elevator pits | determination |
| elevatorPitOpenings | 2024 Oregon Elevator Specialty Code | Opening and access door survey of the elevator pit guard | determination |
| elevatorPitHeight | 2024 Oregon Elevator Specialty Code | Lowest guard top relative to the higher of the adjacent pit floors | determination |
| adaDoorHardware | 2010 ADA | Height of an individual operable door part above the finished surface | determination |
| adaDoorCloser | 2010 ADA | Elapsed time through the tested door closer arc | determination |
| adaDoorSpring | 2010 ADA | Elapsed time from the spring hinge test position to closure | determination |
| adaDoorForce | 2010 ADA | Sustained opening force for an interior hinged door without a fire rating | determination |
| adaDoorWidth | 2010 ADA | Clear opening of one new manual swinging door on an accessible route | determination |
| adaDoorThreshold | 2010 ADA | Threshold height and bevel of a new manual swinging door on an accessible route | determination |
| fixtureSettingSide | 2026 OPSC | Fixture center to nearest qualifying side wall, partition or obstruction | determination |
| fixtureSettingFront | 2026 OPSC | Clear space from the front edge of the fixture under the selected occupancy | determination |
| fixtureSettingSpacing | 2026 OPSC | Center spacing of a pair of qualifying neighboring fixtures | determination |
| liftDisconnectDoor | 2026 OESC | Distance from the first or sole disconnect to the open side of the machine room door | determination |
| liftDisconnectGroup | 2026 OESC | Adjacency of required disconnects serving a multi-car group | determination |
| liftDisconnectControl | 2026 OESC | Location of the required disconnect in the control room or space | determination |
| liftDisconnectController | 2026 OESC | Nonresidential platform lift disconnect distance to motor controller | determination |
| liftDisconnectSight | 2026 OESC | Reviewed sight from the platform lift disconnect to the lift or controller | determination |
| liftDisconnectRunway | 2026 OESC | Exclusion of the platform lift disconnect from the runway enclosure | determination |
| liftDisconnectSwing | 2026 OESC | Inward machine room door arc against established working spaces | determination |
| liftPowerGfci | 2026 OESC | Reviewed receptacle protection in a qualifying location at the specified ratings | determination |
| liftPowerRemote | 2026 OESC | Absence of unpermitted remote operating provisions at the disconnect | determination |
| liftPowerOpening | 2026 OESC | Reviewed sprinkler opening sequence for the affected elevator | determination |
| liftPowerAutoClose | 2026 OESC | Absence of an automatic closing provision for the disconnect | determination |
| liftPowerRestore | 2026 OESC | Manual restoration of power following disconnect operation | determination |
| eriScore26 | 2026 ORSC | Reviewed energy rating against the climate zone limit without on-site generation | determination |
| eriEnvelope26 | 2026 ORSC | Design envelope conductance relative to the verified prescriptive baseline | determination |
| eriVerification26 | 2026 ORSC | Completion and authority of the rating verification | determination |
| eriSoftware26 | 2026 ORSC | Approval status of the rating software | determination |
| eriPermit26 | 2026 ORSC | Proposed dwelling rating report content and orientation basis | determination |
| eriOccupancy26 | 2026 ORSC | Site-specific as-built dwelling rating report content | determination |
| openingRate26 | 2026 ORSC | Tested leakage interval for one window, skylight or door | determination |
| openingTest26 | 2026 ORSC | Test coverage and laboratory qualifications for a manufactured opening | determination |
| openingListing26 | 2026 ORSC | Manufacturer listing and label for a manufactured opening | determination |
| openingSeal26 | 2026 ORSC | Opening seals with the elected table or blower door evidence | determination |
| openingGlass26 | 2026 ORSC | Insulating glass conformance and accredited certification | determination |
| backupLockout26 | 2026 ORSC | Normal-load lockout setting on a heat pump with covered backup heat | determination |
| backupEvent26 | 2026 ORSC | Reviewed supplemental heat event with at least one supported trigger | determination |
| airContinuity26 | 2026 ORSC | Continuity, alignment and placement at permeable insulation | determination |
| airSealant26 | 2026 ORSC | Use of permeable insulation as a sealing material | determination |
| airJoints26 | 2026 ORSC | Approved exterior joint and penetration sealing excluding opening frames | determination |
| airBlower26 | 2026 ORSC | Dwelling leakage on the elected blower door route | determination |
| airDuctTest26 | 2026 ORSC | Mandatory dwelling air test for qualifying exterior duct exceptions | determination |
| airPlate26 | 2026 ORSC | Wall covering connections at vented attic boundaries | determination |
| airGeneral26 | 2026 ORSC | Aligned air barrier and sealed breaks | determination |
| airCeiling26 | 2026 ORSC | Dropped ceiling and soffit continuity | determination |
| airAttic26 | 2026 ORSC | Seals and gaskets at access to unconditioned attics | determination |
| airWalls26 | 2026 ORSC | Sealing of sill and plate connections and penetrations | determination |
| airKnee26 | 2026 ORSC | Knee wall sealing | determination |
| airRim26 | 2026 ORSC | Thermal boundary and air barrier at rim joists | determination |
| airFloor26 | 2026 ORSC | Barrier at exposed floor insulation edges | determination |
| airShaft26 | 2026 ORSC | Shafts and penetrations to unconditioned space or outdoors | determination |
| airGarage26 | 2026 ORSC | Garage air separation from conditioned spaces | determination |
| airLights26 | 2026 ORSC | Seal at recessed fixtures in the thermal envelope | determination |
| airBath26 | 2026 ORSC | Barrier behind tubs and showers at exterior walls | determination |
| airBoxes26 | 2026 ORSC | Electrical and communication box sealing or backing barrier | determination |
| airBoots26 | 2026 ORSC | Register boot seals at thermal envelope penetrations | determination |
| simAnnual26 | 2026 ORSC | Proposed and reference annual cost or substituted energy over both uncertainty intervals | determination |
| simEnvelope26 | 2026 ORSC | Envelope conductance relative to the unscaled reference on the simulation path | determination |
| simTool26 | 2026 ORSC | Tool approval and selected reference, sizing and hourly simulation capabilities | determination |
| simInputs26 | 2026 ORSC | Approval of sources for supplemental simulation inputs | determination |
| simVendor26 | 2026 ORSC | Software vendor test evidence and public disclosures for the version used | determination |
| simPermit26 | 2026 ORSC | Proposed simulation report and worst-case or site-specific basis | determination |
| simOccupancy26 | 2026 ORSC | Site-specific simulation report for the completed dwelling | determination |
| envelopeLabel26 | 2026 ORSC | Required thermal labels, approval, orientation, disclosures and retention | determination |
| envelopeSolarium26 | 2026 ORSC | Label inventory for solarium glazing | determination |
| envelopeAlteration26 | 2026 ORSC | Maximum alteration window U-factor on one confirmed basis | determination |
| envelopeHeaders26 | 2026 ORSC | Insulation in eligible header voids by depth group | determination |
| envelopeBelowGrade26 | 2026 ORSC | Insulation extent on walls enclosing heated below-grade space | determination |
| envelopeCeiling26 | 2026 ORSC | Edge and field insulation for advanced ceiling framing | determination |
| envelopePerimeter26 | 2026 ORSC | Slab perimeter coverage, extent and exterior insulation burial | determination |
| envelopeHydronic26 | 2026 ORSC | Underside coverage and insulation beneath a hydronically heated slab | determination |
| insulationProduct26 | 2026 ORSC | Insulation listing and installation instructions | determination |
| insulationBatt26 | 2026 ORSC | Batt contact where warm-side placement is practicable | determination |
| insulationExposure26 | 2026 ORSC | Protection of exterior insulation | determination |
| insulationAccess26 | 2026 ORSC | Equipment access across insulated areas | determination |
| insulationVapor26 | 2026 ORSC | Vapor retarder installation review | determination |
| insulationCover26 | 2026 ORSC | Crawl space ground cover during insulation work | determination |
| insulationAttic26 | 2026 ORSC | Above-ceiling application, venting, roof slope and headroom | determination |
| insulationDepth26 | 2026 ORSC | Insulation depth markers or spray foam certification | determination |
| insulationVent26 | 2026 ORSC | Insulation separation and protective sleeve at a qualifying chimney or vent | determination |
| insulationRecess26 | 2026 ORSC | Contact rating and selected recessed lighting installation route | determination |
| insulationBaffle26 | 2026 ORSC | Attic vent protection and insulation deflection | determination |
| insulationBuried26 | 2026 ORSC | Below-grade exterior insulation protection and drainage | determination |
| insulationHatch26 | 2026 ORSC | Hatch insulation relative to the verified ceiling requirement and horizontal sealing | determination |
| insulationDam26 | 2026 ORSC | Permanent retention of loose fill at access points | determination |
| insulationDoor26 | 2026 ORSC | Vertical access door U-factor against the verified exterior door requirement | determination |
| insulationStair26 | 2026 ORSC | Pull-down stair thermal rating, framed area and perimeter seal | determination |
| lavatoryRate26 | 2026 OPSC | New-building lavatory faucet rating at the specified pressure for matching use and occupancy classifications | determination |
| urinalVolume26 | 2026 OPSC | Average consumption and verified WaterSense status of a flushing urinal in a new building | determination |
| kitchenRate26 | 2026 OPSC | Ordinary kitchen faucet flow at the specified pressure in a new building | determination |
| adaMirrorHeight | 2010 ADA | Reflecting edge height at an accessible mirror | determination |
| adaShelfHeight | 2010 ADA | Accessible toilet or bathing room shelf height | determination |
| adaToiletLocation | 2010 ADA | Adult wheelchair toilet position and centerline | determination |
| adaToiletClearance | 2010 ADA | Wheelchair water closet clearance footprint | determination |
| adaToiletOverlap | 2010 ADA | Reviewed overlap of the water closet clearance | determination |
| adaToiletSeat | 2010 ADA | Wheelchair water closet seat height and return mechanism | determination |
| adaToiletSideBar | 2010 ADA | Straight side grab bar position and extent | determination |
| adaToiletRearBar | 2010 ADA | Continuous rear grab bar spans | determination |
| adaToiletFlush | 2010 ADA | Wheelchair water closet flush control type and position | determination |
| adaToiletDispenser | 2010 ADA | Toilet paper dispenser position and operation | determination |
| adaCompartmentWidth | 2010 ADA | Adult wheelchair compartment width perpendicular to the side wall | determination |
| adaCompartmentDepth | 2010 ADA | Adult wheelchair compartment depth for the selected toilet mounting | determination |
| adaBasinFloor | 2010 ADA | Adult basin approach and available floor space | determination |
| adaBasinAlcove | 2010 ADA | Basin approach in a three-sided alcove | determination |
| adaBasinKnee | 2010 ADA | Knee width, depth and taper under a basin | determination |
| adaBasinToe | 2010 ADA | Usable toe space below an accessible basin | determination |
| adaBasinCabinet | 2010 ADA | Removable cabinetry under a dwelling basin | determination |
| adaBasinHeight | 2010 ADA | Front rim or counter height at an adult basin | determination |
| adaBasinFaucet | 2010 ADA | Faucet operation under section 309.4 | determination |
| adaBasinMetering | 2010 ADA | Hand-operated metering faucet duration | determination |
| adaBasinPipes | 2010 ADA | Basin supply and drain protection and exposed surfaces | determination |
| adaUrinalHeight | 2010 ADA | Accessible urinal type and wall-hung rim height | determination |
| adaUrinalDepth | 2010 ADA | Accessible urinal depth from rim to back | determination |
| adaUrinalFloor | 2010 ADA | Urinal forward approach and clear floor space | determination |
| adaUrinalControls | 2010 ADA | Accessible urinal flush controls | determination |
| adaTransferSize | 2010 ADA | Transfer shower inside dimensions | determination |
| adaTransferEntry | 2010 ADA | Transfer shower entry width and position | determination |
| adaTransferClearance | 2010 ADA | Transfer shower clearance from the control wall | determination |
| adaRollInSize | 2010 ADA | Standard roll-in shower inside dimensions | determination |
| adaRollInEntry | 2010 ADA | Standard roll-in shower entry width and position | determination |
| adaRollInClearance | 2010 ADA | Standard roll-in shower adjacent clearance | determination |
| adaAlternateSize | 2010 ADA | Alternate roll-in shower inside dimensions | determination |
| adaAlternateEntry | 2010 ADA | Alternate roll-in shower entry width and position | determination |
| adaShowerBars | 2010 ADA | Inspected shower grab bars and layout | determination |
| adaSeatHeight | 2010 ADA | Shower seat top above finished bathroom floor | determination |
| adaSeatPosition | 2010 ADA | Shower seat wall and reach to entry | determination |
| adaSeatRectangle | 2010 ADA | Rectangular shower seat edge offsets | determination |
| adaSeatLShape | 2010 ADA | L-shaped shower seat edge offsets | determination |
| adaSeatStrength | 2010 ADA | Shower seat assembly stress verification | determination |
| adaShowerSeat | 2010 ADA | Shower seat presence, type and inspection | determination |
| adaShowerOperation | 2010 ADA | Operation of shower controls, faucets and spray unit | determination |
| adaTransferControls | 2010 ADA | Transfer shower control heights, wall and offset | determination |
| adaRollInControls | 2010 ADA | Standard roll-in shower control positions | determination |
| adaAlternateControls | 2010 ADA | Alternate roll-in shower control positions | determination |
| adaShowerSpray | 2010 ADA | Shower spray functions, hose and support | determination |
| adaShowerWater | 2010 ADA | Delivered shower water temperature | determination |
| adaShowerThreshold | 2010 ADA | Shower threshold height and profile | determination |
| adaShowerEnclosure | 2010 ADA | Shower enclosure access and transfer | determination |
| r3Stories | 2025 OSSC | R-3 stories above grade plane | determination |
| r3Height | 2025 OSSC | R-3 building height | determination |
| r3Roof | 2025 OSSC | R-3 occupied roof location | determination |
| r3Dwellings | 2025 OSSC | R-3 dwelling count | determination |
| r3Multifamily | 2025 OSSC | Four-unit multifamily accessibility review | determination |
| r3TotalArea | 2025 OSSC | R-3 total building area | determination |
| r3Occupancy | 2025 OSSC | R-3 mixed uses and private vehicle storage | determination |
| r3SharedArea | 2025 OSSC | Aggregate shared utility and storage area | determination |
| r3Partitions | 2025 OSSC | Vertical separation between dwellings and shared spaces | determination |
| r3Horizontal | 2025 OSSC | Horizontal separation between dwellings and shared spaces | determination |
| r3SameLot | 2025 OSSC | R-3 fire separation on a common lot | determination |
| r3Residence | 2025 OSSC | Residential use of R-3 dwellings | determination |
| r3Alarms | 2025 OSSC | R-3 local smoke and carbon monoxide alarms | determination |
| r3Exterior | 2025 OSSC | Distance for claimed exterior wall or opening relief | determination |
| r3Escape | 2025 OSSC | R-3 emergency escape and rescue openings | determination |
| r3EnergyBasis | 2025 OSSC | Simplified R-3 energy design assumptions | determination |
| r3EnergyMeasure | 2025 OSSC | Qualifying energy measure in each R-3 dwelling | determination |
| r3Prescriptive | 2025 OSSC | R-3 prescriptive structural design limitations | determination |
| r3FloorLoad | 2025 OSSC | R-3 design live load for residential floors | determination |
| r3SharedLoad | 2025 OSSC | R-3 design live load for circulation and shared spaces | determination |
| r3Conversion | 2025 OSSC | Method for converting a legally existing building | determination |
| accessAffected | 2025 ORS | Oregon affected-building trigger for one reviewed use | determination |
| accessElevatorRequired | 2025 ORS | Oregon elevator requirement for the reviewed use | determination |
| accessElevatorProvided | 2025 ORS | Elevator presence where required under Oregon law | determination |
| osscAssemblyPrimary | 2025 OSSC | Assembly share triggering primary occupancy assignment | determination |
| osscSfrmThickness | 2025 OSSC | Individual sprayed fireproofing thickness reading | determination |
| osscErcesBackbone | 2025 OSSC | Emergency responder communication system backbone protection | determination |
| osscErcesConnection | 2025 OSSC | Emergency responder communication system connection protection | determination |
| osscWeldInspection | 2025 OSSC | Periodic inspection of selected fillet and deck welds | determination |
| altMechanical | 2025 OMSC | Local approval of a mechanical alternative | determination |
| altStructural | 2025 OSSC | Local approval of a structural alternative | determination |
| altResidential | 2023 ORSC | Local approval of a residential alternative | determination |
| tanklessDomestic | 2026 OPSC | Plumbing coverage for domestic tankless water heating | determination |
| tanklessCombustion | 2026 OPSC | Mechanical coverage for a gas tankless installation | determination |
| tanklessPotableLoop | 2026 OPSC | Potable heating circuit plumbing permit scope | determination |
| tanklessIsolatedLoop | 2026 OPSC | Mechanical coverage of the isolated loop on a gas combination heater | determination |
| tanklessBackflow | 2026 OPSC | Approved separation of nonpotable space heating piping | determination |
| wetVentLastConnection | 2026 OPSC | Water closet connection order on a horizontal wet vent | determination |
| vesselStorage | 2025 ORS | Domestic water heater rating and relief criteria | determination |
| vesselInstantaneous | 2025 ORS | On-demand domestic water heater classification | determination |
| vesselAssembly | 2025 ORS | Public assembly pressure vessel exemption criteria | determination |
| vesselSmall | 2025 ORS | Small pressure vessel exemption criteria | determination |
| vesselFarmBoiler | 2025 ORS | Agricultural boiler exemption criteria | determination |
| vesselFarmTank | 2025 ORS | Agricultural air tank exemption criteria | determination |
| vesselLowPressure | 2025 ORS | Low-pressure vessel operating and relief criteria | determination |
| vesselBeveragePortable | 2025 ORS | Portable beverage tank exemption | determination |
| vesselBeverageLarge | 2025 ORS | Larger nonportable beverage service tank exemption | determination |
| vesselBeverageSmall | 2025 ORS | Beverage service tank product volume exemption | determination |
| alarmCircuitDedicated | 2026 OESC | Dedicated fire alarm branch circuit | determination |
| alarmCircuitLocation | 2026 OESC | Protective device location at the alarm control unit | determination |
| alarmCircuitMarking | 2026 OESC | Disconnect identification color and wording | determination |
| alarmCircuitLegibility | 2026 OESC | Device condition and visibility of manufacturer markings | determination |
| alarmCircuitProtection | 2026 OESC | Fire alarm supply protection review | determination |
| serviceCurrentMarking | 2026 OESC | Service fault current marking and calculation date | determination |
| serviceCurrentDocumentation | 2026 OESC | Availability of the service fault current calculation | determination |
| serviceCurrentModification | 2026 OESC | Service equipment review after fault current changes | determination |
| dwellingMeasureCompatibility | 2026 ORSC | Compatibility of wall and envelope credits | determination |
| dwellingMeasureCount | 2026 ORSC | Distinct additional measures for a new dwelling | determination |
| dwellingMeasureDuctless | 2026 ORSC | Ductless primary heating and bedroom controls | determination |
| dwellingMeasureUa | 2026 ORSC | Envelope heat loss reduction against the standard reference | determination |
| dwellingMeasureVentilation | 2026 ORSC | Heat recovery, fan efficacy and independent air leakage test | determination |
| dwellingMeasureRenewable | 2026 ORSC | On-site renewable capacity for conditioned area | determination |
| zoneControlInput | 2026 ORSC | Accessible heating and cooling restriction by zone or floor | determination |
| summaryPosting | 2026 ORSC | Durable posting and authorized preparer | determination |
| summaryLocation | 2026 ORSC | Visibility, location and unobstructed access | determination |
| summaryPermit | 2026 ORSC | Permitted edition, energy path and applicable measures | determination |
| summaryInsulation | 2026 ORSC | Installed envelope and exterior duct insulation disclosures | determination |
| summaryGlazing | 2026 ORSC | Glazing performance and multiple envelope values | determination |
| summaryEquipment | 2026 ORSC | Equipment details and special heater disclosures | determination |
| summaryLeakage | 2026 ORSC | Final results of required leakage tests | determination |
| summarySolar | 2026 ORSC | Installed solar system details | determination |
| summaryReady | 2026 ORSC | Solar-ready zone details | determination |
| summaryRating | 2026 ORSC | Energy ratings with and without generation | determination |
| summarySimulated | 2026 ORSC | Permit and occupancy simulation disclosures | determination |
| pdxTurnInside | 2026 PFC | Inside fire access turn radius | determination |
| pdxTurnOutside | 2026 PFC | Outside fire access turn radius | determination |
| doorDefaultLite | 2026 ORSC | Glazed door column selection | determination |
| doorDefaultGap | 2026 ORSC | Glazed door spacing and fill selection | determination |
| doorDefaultCoating | 2026 ORSC | Glazed door coating eligibility | determination |
| doorDefaultBreakMaterial | 2026 ORSC | Glazed door thermal break | determination |
| doorDefaultRating | 2026 ORSC | Glazed door adjusted default rating | determination |
| pdxAerialAccess | 2026 PFC | Aerial access approval above the roof height trigger | determination |
| pdxAerialSprinkler | 2026 PFC | Aerial exception sprinkler approval | determination |
| pdxAerialAttic | 2026 PFC | Aerial exception concealed attic condition | determination |
| pdxAerialStairs | 2026 PFC | Aerial exception exit stair enclosure ratings | determination |
| pdxAerialSlope | 2026 PFC | Aerial exception roof slope | determination |
| pdxAerialRoofAccess | 2026 PFC | Aerial exception roof access from stairs | determination |
| pdxAerialHatch | 2026 PFC | Aerial exception handrail and hatch clearances | determination |
| pdxAerialSignage | 2026 PFC | Aerial exception roof stair signage | determination |
| pdxAerialStandpipe | 2026 PFC | Aerial exception roof standpipe termination | determination |
| pdxAerialException | 2026 PFC | Combined aerial access exception conditions | determination |
| parkServiceCapacity | 2002 OMD&P | Park lot electrical service capacity | determination |
| parkServiceAccessory | 2002 OMD&P | Park lot provision for additional electrical equipment | determination |
| parkServiceFlood | 2002 OMD&P | Park electrical connections above the base flood level | determination |
| parkServiceUpgrade | 2002 OMD&P | Older park service upgrade before energization | determination |
| parkWalkWidth | 2002 OMD&P | Park walking surface width | determination |
| parkWalkRunning | 2002 OMD&P | Park path running slope | determination |
| parkWalkCross | 2002 OMD&P | Park path cross slope | determination |
| parkWalkSurface | 2002 OMD&P | Park path slip resistance | determination |
| parkWalkObstruction | 2002 OMD&P | Park path width through obstructions | determination |
| parkWalkSeparation | 2002 OMD&P | Designated park walkway separation | determination |
| parkWalkRoad | 2002 OMD&P | Road width beside a designated park walkway | determination |
| parkLightAverage | 2002 OMD&P | Park maintained average illumination | determination |
| parkLightUniformity | 2002 OMD&P | Park lighting uniformity | determination |
| parkLightAutomatic | 2002 OMD&P | Park photocell controls | determination |
| parkLightResident | 2002 OMD&P | Park lighting resident control restriction | determination |
| parkLightMaintenance | 2002 OMD&P | Park lighting maintenance control restriction | determination |
| parkLotCoverage | 2002 OMD&P | Occupied share of a park lot | determination |
| travelBasis | 2025 ORS | Same-path alteration cost basis | determination |
| travelClaim | 2025 ORS | Numerical test for a disproportionate cost claim | determination |
| travelPriority | 2025 ORS | First outstanding accessible element | determination |
| travelDocuments | 2025 ORS | Barrier removal plan documents | determination |
| travelEquivalent | 2025 ORS | Barrier removal equivalence | determination |
| travelReview | 2025 ORS | Barrier removal plan compliance review | determination |
| parkPlayDedicated | 2025 ORS | Separate play area reserved for play | determination |
| parkPlaySmallest | 2025 ORS | Minimum size of each separate play area | determination |
| parkPlayAggregate | 2025 ORS | Combined play area for occupied dwellings | determination |
| parkExtentStreetWidth | 2025 ORS | Internal park street width for the reviewed parking policy | determination |
| parkExtentSurface | 2025 ORS | Park street surface and drainage | determination |
| parkExtentTraffic | 2025 ORS | Park street availability for traffic | determination |
| parkExtentSpaceWidth | 2025 ORS | Manufactured dwelling space width | determination |
| parkExtentSpaceLength | 2025 ORS | Manufactured dwelling space length | determination |
| accessAltFloor | 2025 OSSC chapter 11 | Accessibility alternate technical baseline | determination |
| accessAltEquivalent | 2025 OSSC chapter 11 | Local equivalence determination | determination |
| accessAltStatutes | 2025 OSSC chapter 11 | Statutory duties preserved by the alternate | determination |
| accessAltGrounds | 2025 OSSC chapter 11 | Grounds for claimed technical infeasibility | determination |
| accessAltFeasible | 2025 OSSC chapter 11 | Maximum technically feasible access in the alteration | determination |
| stallSignMain | 2025 ORS | Accessible stall sign and permit reservation | determination |
| stallSignVisible | 2025 ORS | Stall sign visibility | determination |
| stallSignVan | 2025 ORS | Van parking panel and legend | determination |
| stallSignBelow | 2025 ORS | Van panel position below the primary sign | determination |
| stallSignChair | 2025 ORS | Wheelchair reservation panel and legend | determination |
| stallSignReflective | 2025 ORS | Stall sign retroreflectivity under OTC section 3 | determination |
| stallSignPost | 2025 ORS | Common post for multiple stall signs under OTC section 4 | determination |
| homeExhaustCapacity | 2023 ORSC | Residential local exhaust capacity | determination |
| homeExhaustRating | 2023 ORSC | Source-specific residential exhaust rating | determination |
| homeExhaustPressure | 2023 ORSC | Intermittent bath or spa rating pressure | determination |
| homeExhaustSound | 2023 ORSC | Bath or spa fan sound rating | determination |
| homeExhaustAutomatic | 2023 ORSC | Automatic sanitary exhaust controls | determination |
| homeExhaustOutdoors | 2023 ORSC | Direct outdoor exhaust discharge | determination |
| homeExhaustCirculation | 2023 ORSC | Sanitary exhaust isolation | determination |
| homeAirBalance | 2023 ORSC | Simultaneous balanced ventilation | determination |
| homeAirControls | 2023 ORSC | Whole-house ventilation control access and function | determination |
| homeAirDistribution | 2023 ORSC | Duct coverage for claimed ventilation credit | determination |
| homeAirRuntime | 2023 ORSC | Intermittent ventilation minimum operating time | determination |
| homeAirRate | 2023 ORSC | Adjusted whole-house outdoor supply rate | determination |
| wiringMvGap | 2026 OESC | MV support spacing | determination |
| wiringMvEnd | 2026 OESC | MV termination fastening distance | determination |
| wiringMiGap | 2026 OESC | MI support spacing | determination |
| wiringNmGap | 2026 OESC | NM support spacing | determination |
| wiringNmEntry | 2026 OESC | NM support position at enclosure entries | determination |
| wiringNmLength | 2026 OESC | NM cable length from entry to nearest support | determination |
| wiringNmEdge | 2026 OESC | NM flat cable staple orientation | determination |
| wiringFmcGap | 2026 OESC | FMC support spacing | determination |
| wiringFmcEnd | 2026 OESC | FMC termination fastening distance | determination |
| wiringLfmcGap | 2026 OESC | LFMC support spacing | determination |
| wiringLfmcEnd | 2026 OESC | LFMC termination fastening distance | determination |
| wiringEntGap | 2026 OESC | ENT support spacing | determination |
| wiringEntEnd | 2026 OESC | ENT termination fastening distance | determination |
| ofcPathCeiling | 2025 OFC | Egress ceiling height | determination |
| ofcPathHeadroom | 2025 OFC | Clearance under projections | determination |
| ofcPathReduced | 2025 OFC | Ceiling area under projections | determination |
| ofcPathBarrier | 2025 OFC | Barrier at low headroom | determination |
| ofcPathBarrierEdge | 2025 OFC | Low barrier leading edge | determination |
| ofcPathAccessible | 2025 OFC | Accessible route at projections | determination |
| ofcPathSurface | 2025 OFC | Egress slip resistance | determination |
| ofcPathAttachment | 2025 OFC | Egress surface attachment | determination |
| ofcPathUninterrupted | 2025 OFC | Uninterrupted travel | determination |
| ofcPathCapacity | 2025 OFC | Required width and capacity along the path | determination |
| ofcPathConveyance | 2025 OFC | Independent required egress | determination |
| ofcWidthComponent | 2025 OFC | Independent component width minimum | determination |
| ofcWidthStair | 2025 OFC | Stairway capacity by story | determination |
| ofcWidthOther | 2025 OFC | Other component capacity | determination |
| ofcWidthContinuity | 2025 OFC | Capacity through the public way connection | determination |
| ofcLoadMinimum | 2025 OFC | Single function occupant load floor | determination |
| ofcLoadIncrease | 2025 OFC | Increased load density | determination |
| ofcLoadDiagram | 2025 OFC | Officially required increase diagram | determination |
| ofcLoadPosting | 2025 OFC | Assembly load posting | determination |
| ofcLoadSign | 2025 OFC | Assembly load sign quality | determination |
| osscClaimTenantLoad | 2025 OSSC | Small assembly tenant occupant load | determination |
| osscClaimRoomLoad | 2025 OSSC | Accessory assembly room occupant load | determination |
| osscClaimRoomArea | 2025 OSSC | Accessory assembly room area | determination |
| osscClaimWorshipLoad | 2025 OSSC | Accessory religious room occupant load | determination |
| osscClaimKitchenBusiness | 2025 OSSC | Standalone kitchen area as business | determination |
| osscClaimLockupLoad | 2025 OSSC | Lockup holding cell combined load | determination |
| osscClaimEducationCount | 2025 OSSC | Educational use person count | determination |
| osscClaimWorshipEducation | 2025 OSSC | Religious educational room occupant load | determination |
| osscClaimDayCareCount | 2025 OSSC | Educational day care child count | determination |
| osscClaimDayCareSmall | 2025 OSSC | Small day care child count | determination |
| osscClaimKitchenFactory | 2025 OSSC | Standalone kitchen area as factory | determination |
| osscClaimBeverageModerate | 2025 OSSC | Beverage alcohol content as moderate hazard | determination |
| osscClaimBeverageLow | 2025 OSSC | Beverage alcohol content as low hazard | determination |
| ofcProjectionPost | 2025 OFC | Post mounted object overhang | determination |
| ofcProjectionBetween | 2025 OFC | Suspended object height between posts | determination |
| ofcProjectionHorizontal | 2025 OFC | Horizontal intrusion into circulation | determination |
| ofcProjectionRail | 2025 OFC | Handrail reach from a wall or guard | determination |
| simpleEnvelopeStories | 2025 OEESC | Envelope worksheet story limit | determination |
| simpleEnvelopeGross | 2025 OEESC | Envelope worksheet gross area | determination |
| simpleEnvelopeCurb | 2025 OEESC | Minimum roof and skylight curb insulation | determination |
| simpleEnvelopeWindow | 2025 OEESC | Vertical fenestration share | determination |
| simpleEnvelopeSky | 2025 OEESC | Skylight area share | determination |
| simpleHvacStories | 2025 OEESC | HVAC worksheet story limit | determination |
| simpleHvacGross | 2025 OEESC | HVAC worksheet gross area | determination |
| simpleLightingGross | 2025 OEESC | Lighting worksheet gross area | determination |
| simpleLightingUse | 2025 OEESC | Lighting worksheet qualifying use share | determination |
| simpleSystemZone | 2025 OEESC | Single zone HVAC service | determination |
| simpleSystemThermostat | 2025 OEESC | HVAC changeover control | determination |
| simpleSystemHumidity | 2025 OEESC | Humidity control heat source | determination |
| simpleSystemSetback | 2025 OEESC | Nonresidential off-hours controls | determination |
| simpleSystemOptimum | 2025 OEESC | Supply airflow and optimum start | determination |
| simpleSystemBalance | 2025 OEESC | Ducted air balancing specification | determination |
| simpleSystemInterlock | 2025 OEESC | Separate heating and cooling control interlock | determination |
| simpleSystemSupplemental | 2025 OEESC | Heat pump auxiliary lockout | determination |
| simpleSystemOutdoor | 2025 OEESC | Auxiliary stage and outdoor thermostat | determination |
| worksheetLightInterior | 2025 OEESC | Single-use building interior lighting power density | determination |
| roomLightOfficeShutoff | 2025 OEESC | Office building space shutoff | determination |
| roomLightOfficeManual | 2025 OEESC | Office building manual control | determination |
| roomLightOfficeSensor | 2025 OEESC | Office building occupant sensing | determination |
| roomLightOfficeTravel | 2025 OEESC | Office building circulation lighting | determination |
| roomLightOfficeGarage | 2025 OEESC | Office building covered garage controls | determination |
| roomLightRetailShutoff | 2025 OEESC | Retail building space shutoff | determination |
| roomLightRetailSales | 2025 OEESC | Retail building sales lighting | determination |
| roomLightRetailSensor | 2025 OEESC | Retail building occupant sensing | determination |
| roomLightRetailDaylight | 2025 OEESC | Retail building retail daylight controls | determination |
| roomLightRetailTravel | 2025 OEESC | Retail building circulation lighting | determination |
| roomLightRetailGarage | 2025 OEESC | Retail building covered garage controls | determination |
| roomLightSchoolShutoff | 2025 OEESC | School building space shutoff | determination |
| roomLightSchoolSensor | 2025 OEESC | School building occupant sensing | determination |
| roomLightSchoolTravel | 2025 OEESC | School building circulation lighting | determination |
| roomLightSchoolGarage | 2025 OEESC | School building covered garage controls | determination |
| exteriorLightPower | 2025 OEESC | Exterior zone power density | determination |
| exteriorLightDaylight | 2025 OEESC | Exterior daylight shutoff | determination |
| exteriorLightNonoperating | 2025 OEESC | After-hours exterior lighting | determination |
| exteriorLightParkingMotion | 2025 OEESC | Parking lighting inactivity controls | determination |
| dryerLouverPlacement | 2025 OMSC | Portland dryer louver louver plane and vent recess | determination |
| dryerLouverFins | 2025 OMSC | Portland dryer louver fin gap and inclination | determination |
| dryerLouverDamper | 2025 OMSC | Portland dryer louver backdraft protection | determination |
| dryerLouverSeparation | 2025 OMSC | Portland dryer louver adjacent vent separation | determination |
| dryerLouverCleaning | 2025 OMSC | Portland dryer louver cleanout access and documentation | determination |
| dryerLouverScreening | 2025 OMSC | Portland dryer louver additional outlet screening | determination |
| stallHeadProjection | 2025 OSSC | Stall head projection | determination |
| stallHeadClearance | 2025 OSSC | Stall head floor clearance | determination |
| stallHeadMaterial | 2025 OSSC | Stall head fire protection | determination |
| stallHeadVan | 2025 OSSC | Van parking exclusion | determination |
| stallHeadCirculation | 2025 OSSC | Garage circulation exclusion | determination |
| stallHeadImpact | 2025 OSSC | Vehicle protection for pipes and ducts | determination |
| serviceBarrierRating | 2026 OESC | Portland service separation fire rating | determination |
| serviceBarrierContinuity | 2026 OESC | Portland service separation continuity | determination |
| commercialAAVJustification | 2026 OPSC | Portland commercial vent alternative justification | determination |
| commercialAAVListing | 2026 OPSC | Portland commercial valve listing | determination |
| commercialAAVStandards | 2026 OPSC | Portland commercial valve standards evidence | determination |
| commercialAAVInstallation | 2026 OPSC | Portland commercial valve service and location | determination |
| homeAAVWorkmanship | 2026 OPSC | Residential valve installation record | determination |
| homeAAVGrouping | 2026 OPSC | Residential valve fixture group | determination |
| homeAAVRating | 2026 OPSC | Residential valve vent sizing | determination |
| homeAAVElevation | 2026 OPSC | Residential valve drain clearance | determination |
| homeAAVConnection | 2026 OPSC | Residential valve developed length | determination |
| homeAAVAccess | 2026 OPSC | Residential valve service access and air entry | determination |
| homeAAVStack | 2026 OPSC | Residential valve system stack vent | determination |
| homeAAVProhibited | 2026 OPSC | Residential valve service and location | determination |
| homeAAVStandards | 2026 OPSC | Residential valve standards evidence | determination |
| thermostat23Smart | 2023 ORSC | Residential smart thermostat and manufacturer alternative | determination |
| grayMarkDurability | 2026 OPSC | Commercial graywater marking quality | determination |
| grayMarkIdentification | 2026 OPSC | Graywater piping identification | determination |
| grayMarkInterval | 2026 OPSC | Graywater marking interval | determination |
| grayWaterIsolation | 2026 OPSC | Graywater sources and potable separation | determination |
| grayWaterListing | 2026 OPSC | Graywater system and component listing | determination |
| grayWaterDischarge | 2026 OPSC | Graywater exterior discharge | determination |
| grayWaterInstallation | 2026 OPSC | Graywater installation and identification | determination |
| grayWaterTesting | 2026 OPSC | Graywater flow and leak testing | determination |
| grayWaterAnchoring | 2026 OPSC | Holding tank restraint and inspection | determination |
| grayWaterAccess | 2026 OPSC | Holding tank venting and inspection opening | determination |
| grayWaterSignage | 2026 OPSC | Holding tank capacity and identification | determination |
| grayWaterOverflow | 2026 OPSC | Holding tank overflow protection | determination |
| grayWaterSize | 2026 OPSC | Holding tank overflow size | determination |
| grayWaterConnections | 2026 OPSC | Holding tank connections and vent sizing | determination |
| grayWaterMaterial | 2026 OPSC | Holding tank material and certification | determination |
| grayWaterValves | 2026 OPSC | Graywater valve accessibility | determination |
| liftRoofWidth | 2024 Oregon Elevator Specialty Code | Roof walkway clear width | determination |
| liftRoofConstruction | 2024 Oregon Elevator Specialty Code | Roof walkway continuity and construction | determination |
| liftRoofRailings | 2024 Oregon Elevator Specialty Code | Roof walkway railings | determination |
| liftRoofIllumination | 2024 Oregon Elevator Specialty Code | Roof access lighting | determination |
| boilerBankPowerSide | 2024 OBPVSC | Power boiler side clearance | determination |
| boilerBankPowerBank | 2024 OBPVSC | Power boiler battery separation | determination |
| boilerBankHeatingBank | 2024 OBPVSC | Heating boiler battery separation | determination |
| boilerBankManhole | 2024 OBPVSC | Heating boiler manhole entry clearance | determination |
| liftRoomSign | 2024 Oregon Elevator Specialty Code | Elevator access door signage | determination |
| liftRoomMaterials | 2024 Oregon Elevator Specialty Code | Elevator door sign materials | determination |
| liftRoomLighting | 2024 Oregon Elevator Specialty Code | Elevator service floor lighting | determination |
| liftRoomEquipment | 2024 Oregon Elevator Specialty Code | Elevator room equipment use | determination |
| liftRoomSecurity | 2024 Oregon Elevator Specialty Code | Elevator room security components | determination |
| homeLiftClearance | 2024 Oregon Elevator Specialty Code | Residential elevator machine room electrical clearances | determination |
| homeLiftLighting | 2024 Oregon Elevator Specialty Code | Residential elevator equipment lighting | determination |
| homeLiftLock | 2024 Oregon Elevator Specialty Code | Residential elevator machine room lock | determination |
| homeLiftOutsideAccess | 2024 Oregon Elevator Specialty Code | Residential hoistway service access | determination |
| homeLiftReach | 2024 Oregon Elevator Specialty Code | Residential elevator service panel reach | determination |
| homeLiftCeiling | 2024 Oregon Elevator Specialty Code | Residential elevator panel position | determination |
| homeLiftInterlock | 2024 Oregon Elevator Specialty Code | Residential elevator access panel interlocks | determination |
| dumbwaiterAccess | 2024 Oregon Elevator Specialty Code | Dumbwaiter machinery access from outside the hoistway | determination |
| dumbwaiterAscent | 2024 Oregon Elevator Specialty Code | Dumbwaiter access panel height and permanent ascent | determination |
| dumbwaiterLadder | 2024 Oregon Elevator Specialty Code | Dumbwaiter fixed ladder verification | determination |
| dumbwaiterStairs | 2024 Oregon Elevator Specialty Code | Dumbwaiter stair verification | determination |
| liftRecallLocation | 2024 Oregon Elevator Specialty Code | Elevator recall detector location | determination |
| liftRecallDetector | 2024 Oregon Elevator Specialty Code | Elevator recall detector selection | determination |
| liftRecallInstallation | 2024 Oregon Elevator Specialty Code | Elevator recall installation review | determination |
| liftRecallOutdoorOperation | 2024 Oregon Elevator Specialty Code | Outdoor lobby elevator recall operation | determination |
| recallControlOmission | 2024 Oregon Elevator Specialty Code | Recall control unit omission claim | determination |
| recallControlPlacement | 2024 Oregon Elevator Specialty Code | Elevator fire alarm component locations | determination |
| recallControlSeparate | 2024 Oregon Elevator Specialty Code | Separate recall unit exception claim | determination |
| recallControlAnnunciator | 2024 Oregon Elevator Specialty Code | Elevator recall annunciator placement | determination |
| vesselInstallClearance | 2024 OBPVSC | Pressure vessel working space and inspection access | determination |
| vesselInstallPlates | 2024 OBPVSC | Vessel and relief device plate availability | determination |
| vesselInstallWeights | 2024 OBPVSC | Nozzle loads from piping and contents | determination |
| vesselInstallExpansion | 2024 OBPVSC | Pressure vessel piping expansion and environmental loads | determination |
| vesselInstallVibration | 2024 OBPVSC | Piping vibration at vessel nozzles | determination |
| vesselInstallInstallation | 2024 OBPVSC | Vessel piping installation review | determination |
| pressureHistoryScrap | 2024 OBPVSC | Scrapped pressure equipment identification | determination |
| pressureHistoryCycles | 2024 OBPVSC | Cycle records for high pressure vessels | determination |
| pressureHistoryRemote | 2024 OBPVSC | Remote visual inspection process and equipment | determination |
| pressureHistoryAlteration | 2024 OBPVSC | Pressure reduction alteration classification | determination |
| pressureHistoryRerating | 2024 OBPVSC | Pressure reduction conformity review | determination |
| inspectionCyclePowerInternal | 2024 OBPVSC | Power boiler internal inspection interval | determination |
| inspectionCyclePowerExternal | 2024 OBPVSC | Power boiler external inspection interval | determination |
| inspectionCycleCastExternal | 2024 OBPVSC | Cast iron boiler external inspection interval | determination |
| inspectionCycleSteamInternal | 2024 OBPVSC | Low pressure steam boiler internal inspection interval | determination |
| inspectionCycleSteamExternal | 2024 OBPVSC | Low pressure steam boiler external inspection interval | determination |
| inspectionCycleWaterInternal | 2024 OBPVSC | Hot water heating or supply boiler internal inspection interval | determination |
| inspectionCycleWaterExternal | 2024 OBPVSC | Hot water heating or supply boiler external inspection interval | determination |
| inspectionCycleAmmoniaExternal | 2024 OBPVSC | Fertilizer ammonia vessel external inspection interval | determination |
| inspectionCycleAirInternal | 2024 OBPVSC | Small fixed air vessel internal inspection interval | determination |
| inspectionCycleAirExternal | 2024 OBPVSC | Small fixed air vessel external inspection interval | determination |
| inspectionCycleBeverageInternal | 2024 OBPVSC | Small beverage vessel internal inspection interval | determination |
| inspectionCycleBeverageExternal | 2024 OBPVSC | Small beverage vessel external inspection interval | determination |
| inspectionCycleExposedInternal | 2024 OBPVSC | Corrosion or erosion vessel internal inspection interval | determination |
| inspectionCycleExposedExternal | 2024 OBPVSC | Corrosion or erosion vessel external inspection interval | determination |
| inspectionCycleResidualExternal | 2024 OBPVSC | Other qualifying unfired vessel external inspection interval | determination |
| inspectionCycleHazardInternal | 2024 OBPVSC | Serious exposure hazard vessel internal inspection interval | determination |
| inspectionCycleHazardExternal | 2024 OBPVSC | Serious exposure hazard vessel external inspection interval | determination |
| inspectionCycleAssemblyInternal | 2024 OBPVSC | Public assembly vessel internal inspection interval | determination |
| inspectionCycleAssemblyExternal | 2024 OBPVSC | Public assembly vessel external inspection interval | determination |
| pipeWorkTiming | 2024 OBPVSC | Inspection during pressure piping work | determination |
| pipeWorkMaterial | 2024 OBPVSC | Pressure piping material verification | determination |
| pipeWorkWelding | 2024 OBPVSC | Pressure piping welding verification | determination |
| pipeWorkBrazing | 2024 OBPVSC | Pressure piping brazing verification | determination |
| pipeWorkSupport | 2024 OBPVSC | Pressure piping structural support verification | determination |
| pipeWorkTests | 2024 OBPVSC | Additional weld testing ordered by the inspector | determination |
| pipeWorkProgram | 2024 OBPVSC | Owner-user welding program | determination |
| pipeWorkProgramReview | 2024 OBPVSC | Owner-user welding program review | determination |
| pipeWorkRepairMaterials | 2024 OBPVSC | Owner-user code repair materials | determination |
| pipeWorkNotice | 2024 OBPVSC | Owner-user advance welding notice | determination |
| pipeWorkProposedReview | 2024 OBPVSC | Proposed work review by the notified inspector | determination |
| pipeWorkCompletedInspection | 2024 OBPVSC | Completed work inspection by the notified inspector | determination |
| ductlessDisconnectPower | 2026 OESC | Indoor power from the outdoor unit | determination |
| ductlessDisconnectControl | 2026 OESC | Indoor controls supplied by the outdoor unit | determination |
| ductlessDisconnectLocation | 2026 OESC | Shared disconnect at the outdoor unit | determination |
| ductlessDisconnectLocking | 2026 OESC | Lockable outdoor disconnect | determination |
| ductlessDisconnectEligibility | 2026 OESC | Shared disconnect for a ductless indoor unit | determination |
| panelProtectionIndividualLocation | 2026 OESC | Individual panel protection location | determination |
| panelProtectionIndividualRating | 2026 OESC | Individual protection rating | determination |
| panelProtectionServiceEligibility | 2026 OESC | Multiple service disconnect eligibility | determination |
| panelProtectionSecondBus | 2026 OESC | Service panel second bus restriction | determination |
| panelProtectionDualSupply | 2026 OESC | Paired supply protection | determination |
| panelProtectionDualRating | 2026 OESC | Combined main rating | determination |
| panelProtectionDeviceCount | 2026 OESC | Panel protective device count | determination |
| panelProtectionExistingResidential | 2026 OESC | Existing residential service panel eligibility | determination |
| outletProductDamp | 2026 OESC | Damp location receptacle certification | determination |
| outletProductWet | 2026 OESC | Wet location receptacle certification | determination |
| outletProductIdentification | 2026 OESC | Wet location receptacle identification | determination |
| outletProductTamper | 2026 OESC | Tamper resistance in public and common areas | determination |
| pumpProtectionAppliance | 2026 OESC | Class A protection for sump and sewage pumps | determination |
| pumpProtectionReceptacle | 2026 OESC | Pump receptacle exception eligibility | determination |
| solarShutdownFunction | 2026 OESC | Rapid shutdown for new building PV circuits | determination |
| solarShutdownExisting | 2026 OESC | Existing PV shutdown when adding to a system | determination |
| solarShutdownPresence | 2026 OESC | PV shutdown initiation devices | determination |
| solarShutdownKind | 2026 OESC | PV initiation device type | determination |
| solarShutdownInstructions | 2026 OESC | PV initiation device selection | determination |
| solarShutdownAccess | 2026 OESC | PV initiation device access | determination |
| solarShutdownOutdoor | 2026 OESC | Dwelling PV initiation device location | determination |
| motorProtectionConverter | 2026 OESC | Interrupters on the motor side of power conversion equipment | determination |
| motorProtectionPoolDrive | 2026 OESC | Variable speed pool motor drive output protection | determination |
| motorProtectionPoolOutlet | 2026 OESC | Pool motor outlet ground fault protection | determination |
| motorProtectionLowVoltage | 2026 OESC | Pool motor low voltage exception | determination |
| hazardBondProvided | 2026 OESC | Bonding provision at a metal raceway connection | determination |
| hazardBondMethod | 2026 OESC | Bonding method at a metal raceway connection | determination |
| conduitSealPresence | 2026 OESC | Conduit seal at a Class I Division 2 exit | determination |
| conduitSealDistance | 2026 OESC | Seal distance from the classified boundary | determination |
| conduitSealAccess | 2026 OESC | Access to the boundary seal | determination |
| conduitSealIdentification | 2026 OESC | Boundary seal identification | determination |
| conduitSealMigration | 2026 OESC | Gas or vapor transfer at the boundary | determination |
| conduitSealContinuity | 2026 OESC | Conduit method between the seal and the boundary | determination |
| conduitSealThread | 2026 OESC | Threaded connection at the boundary seal | determination |
| conduitSealFittings | 2026 OESC | Intervening fittings at a classified boundary | determination |
| dryerExhaustOutdoors | 2023 ORSC | Dryer duct destination | determination |
| dryerExhaustOutlet | 2023 ORSC | Dryer outlet design | determination |
| dryerExhaustDamper | 2023 ORSC | Dryer outlet backdraft protection | determination |
| dryerExhaustScreen | 2023 ORSC | Dryer outlet screening | determination |
| dryerExhaustSpacing | 2023 ORSC | Dryer duct support spacing | determination |
| dryerExhaustSecured | 2023 ORSC | Dryer duct restraint | determination |
| dryerExhaustDirection | 2023 ORSC | Dryer joint direction | determination |
| dryerExhaustTape | 2023 ORSC | Dryer duct joint sealing | determination |
| dryerExhaustProtrusion | 2023 ORSC | Dryer fastener intrusion | determination |
| dryerExhaustCavity | 2023 ORSC | Dryer duct cavity clearance | determination |
| dryerExhaustSingle | 2023 ORSC | Dryer transition continuity | determination |
| dryerExhaustLength | 2023 ORSC | Dryer transition length | determination |
| dryerExhaustConcealment | 2023 ORSC | Dryer transition visibility | determination |
| dryerExhaustBlocking | 2023 ORSC | Dryer duct flow obstruction | determination |
| dryerExhaustMakeup | 2023 ORSC | Dryer makeup air | determination |
| dryerExhaustCloset | 2023 ORSC | Dryer closet opening | determination |
| exhaustOpeningGravity | 2023 ORSC | Exhaust separation from gravity intakes | determination |
| exhaustOpeningDoor | 2023 ORSC | Exhaust separation from doors | determination |
| exhaustOpeningWindow | 2023 ORSC | Exhaust separation from operable windows | determination |
| exhaustOpeningMechanical | 2023 ORSC | Exhaust separation from mechanical intakes | determination |
| cookingExhaustProvided | 2023 ORSC | Cooking exhaust provision | determination |
| cookingExhaustBroilerHood | 2023 ORSC | Open-top broiler hood or integral alternative | determination |
| cookingExhaustMetal | 2023 ORSC | Broiler hood material | determination |
| cookingExhaustThickness | 2023 ORSC | Broiler hood metal thickness | determination |
| cookingExhaustWidth | 2023 ORSC | Broiler hood width | determination |
| cookingExhaustCoverage | 2023 ORSC | Broiler plan coverage | determination |
| cookingExhaustClearance | 2023 ORSC | Broiler hood overhead separation | determination |
| cookingExhaustDischarge | 2023 ORSC | Cooking duct destination | determination |
| cookingExhaustSmooth | 2023 ORSC | Cooking exhaust duct interior | determination |
| cookingExhaustAirtight | 2023 ORSC | Cooking exhaust duct tightness | determination |
| cookingExhaustBackdraft | 2023 ORSC | Cooking exhaust backdraft control | determination |
| cookingExhaustIndependent | 2023 ORSC | Cooking exhaust duct routing | determination |
| cookingExhaustDuctless | 2023 ORSC | Ductless hood exception | determination |
| cookingExhaustMakeup | 2023 ORSC | Cooking exhaust makeup air | determination |
| cookingExhaustBalance | 2023 ORSC | Cooking makeup air balance | determination |
| cookingExhaustMakeupDamper | 2023 ORSC | Cooking makeup air damper | determination |
| ductInstallationFastening | 2023 ORSC | Duct joint fastening | determination |
| ductInstallationSealing | 2023 ORSC | Duct joint sealing | determination |
| ductInstallationTape | 2023 ORSC | Tape at metal duct connections | determination |
| ductInstallationSpacing | 2023 ORSC | Metal duct hanger intervals | determination |
| ductInstallationStrap | 2023 ORSC | Metal hanger strap width | determination |
| ductInstallationGauge | 2023 ORSC | Metal hanger strap gauge | determination |
| ductInstallationWire | 2023 ORSC | Metal duct support wire | determination |
| ductInstallationFactory | 2023 ORSC | Listed factory duct supports | determination |
| ductInstallationFibrous | 2023 ORSC | Fabricated fiberglass duct supports | determination |
| ductInstallationWeather | 2023 ORSC | Duct weather protection | determination |
| ductInstallationFireblock | 2023 ORSC | Duct covering at fireblocks | determination |
| ductInstallationEarth | 2023 ORSC | Duct clearance above earth | determination |
| ductInstallationFlood | 2023 ORSC | Flood protection for ducts | determination |
| ductInstallationEnvelope | 2023 ORSC | Duct location review | determination |
| ductInstallationProtection | 2023 ORSC | Duct penetration protection referral | determination |
| buriedDuctMaterial | 2023 ORSC | Underground duct material | determination |
| buriedDuctPlasticHeat | 2023 ORSC | Plastic duct design temperature | determination |
| buriedDuctCorrosion | 2023 ORSC | Buried metal duct corrosion protection | determination |
| buriedDuctInstructions | 2023 ORSC | Buried duct installation instructions | determination |
| buriedDuctPlasticClass | 2023 ORSC | Buried plastic material classification | determination |
| buriedDuctPlasticLoading | 2023 ORSC | Buried plastic load properties | determination |
| buriedDuctDrainSlope | 2023 ORSC | Underground duct fall to drain | determination |
| buriedDuctDrainAccess | 2023 ORSC | Underground duct drainage access | determination |
| buriedDuctSealed | 2023 ORSC | Underground duct sealing before cover | determination |
| buriedDuctSecured | 2023 ORSC | Underground duct fastening before cover | determination |
| buriedDuctTested | 2023 ORSC | Underground duct test before cover | determination |
| cavityAirNewUse | 2023 ORSC | New work cavity air paths | determination |
| cavityAirGypsumHeat | 2023 ORSC | Gypsum air temperature | determination |
| cavityAirCondensation | 2023 ORSC | Gypsum condensation exposure | determination |
| cavityAirSupply | 2023 ORSC | Stud or joist cavity air service | determination |
| cavityAirRated | 2023 ORSC | Rated assemblies and air paths | determination |
| cavityAirLevels | 2023 ORSC | Floors feeding a stud cavity | determination |
| cavityAirPenetrations | 2023 ORSC | Cavity floor penetrations | determination |
| cavityAirBlocking | 2023 ORSC | Cavity fireblocking | determination |
| cavityAirLeakage | 2023 ORSC | Air isolation of cavities | determination |
| cavityAirCrawl | 2023 ORSC | Crawlspace air plenums | determination |
| returnAirSizing | 2023 ORSC | Return and transfer opening sizing | determination |
| returnAirDwelling | 2023 ORSC | Return air separation between dwellings | determination |
| combustionAirElevation | 2023 ORSC | Combustion opening flood elevation | determination |
| ventEnclosureEnclosed | 2023 ORSC | Vent enclosure in occupied and storage spaces | determination |
| ventEnclosureContact | 2023 ORSC | Vent contact protection | determination |
| ventEnclosureDamage | 2023 ORSC | Vent damage protection | determination |
| oilVentDevice | 2023 ORSC | Oil appliance blocked vent protection | determination |
| oilVentCutoff | 2023 ORSC | Oil burner shutdown interlock | determination |
| oilVentReset | 2023 ORSC | Oil vent device manual reset | determination |
| oilVentInstallation | 2023 ORSC | Blocked vent device installation | determination |
| poweredEquipmentListed | 2023 ORSC | Powered equipment listing | determination |
| poweredEquipmentLabeled | 2023 ORSC | Powered equipment label | determination |
| poweredEquipmentInstallation | 2023 ORSC | Powered equipment installation | determination |
| stationaryGeneratorLocation | 2023 ORSC | Stationary generator location approval | determination |
| stationaryGeneratorListing | 2023 ORSC | Generator installation under the listing | determination |
| stationaryGeneratorInstructions | 2023 ORSC | Generator installation instructions | determination |
| stationaryGeneratorElectrical | 2023 ORSC | Generator electrical conformance review | determination |
| kilnCanopy | 2023 ORSC | Kiln canopy placement | determination |
| kilnSupports | 2023 ORSC | Kiln hood supports | determination |
| kilnHeight | 2023 ORSC | Kiln hood opening height | determination |
| kilnArea | 2023 ORSC | Kiln hood opening area | determination |
| kilnDuctArea | 2023 ORSC | Kiln gravity duct area | determination |
| kilnVertical | 2023 ORSC | Kiln duct route | determination |
| kilnConstruction | 2023 ORSC | Kiln duct construction | determination |
| kilnShield | 2023 ORSC | Kiln vent rain protection | determination |
| kilnDuctSupports | 2023 ORSC | Kiln duct section supports | determination |
| kilnMakeup | 2023 ORSC | Kiln room makeup airflow | determination |
| kilnMaterial | 2023 ORSC | Kiln hood sheet material | determination |
| kilnOutlet | 2023 ORSC | Kiln duct separation from openings and property lines | determination |
| kilnRise | 2023 ORSC | Kiln outlet elevation above nearby construction | determination |
| kilnSeparation | 2023 ORSC | Fuel kiln hood and duct combustible clearance | determination |
| commonVentFloor | 2023 ORSC | Common vent dwelling floor | determination |
| commonVentOffset | 2023 ORSC | Common vent inlet offset | determination |
| commonVentPressure | 2023 ORSC | Natural draft connector pressure isolation | determination |
| commonVentMixed | 2023 ORSC | Solid fuel mixed vent listing and label | determination |
| commonVentSmaller | 2023 ORSC | Smaller vent connector entry | determination |
| commonVentPilot | 2023 ORSC | Automatic gas pilot on shared chimney | determination |
| commonVentEntry | 2023 ORSC | Gas and liquid fuel chimney connection | determination |
| chimneySafety | 2023 ORSC | Existing chimney suitability inspection | determination |
| chimneyExposure | 2023 ORSC | Unlined chimney exterior exposure | determination |
| chimneyCondensate | 2023 ORSC | Officially required condensate liner | determination |
| chimneyUpper | 2023 ORSC | Maximum effective chimney area | determination |
| chimneyLower | 2023 ORSC | Minimum effective chimney area | determination |
| chimneyPassage | 2023 ORSC | Chimney passageway review | determination |
| chimneyCleanout | 2023 ORSC | Connector height and cleanout | determination |
| hydronicStaticLoad | 2023 ORSC | Hydronic piping hydrostatic resistance | determination |
| hydronicDynamicLoad | 2023 ORSC | Hydronic piping hydrodynamic resistance | determination |
| hydronicBuoyancy | 2023 ORSC | Hydronic piping buoyancy resistance | determination |
| hydronicLoopStatic | 2023 ORSC | Ground loop hydrostatic resistance | determination |
| hydronicLoopDynamic | 2023 ORSC | Ground loop hydrodynamic resistance | determination |
| hydronicLoopBuoyancy | 2023 ORSC | Ground loop buoyancy resistance | determination |
| hydronicPriorTest | 2023 ORSC | Floor heating pressure test before placement | determination |
| hydronicPour | 2023 ORSC | Operating pressure during concrete placement | determination |
| oilStorageQuantity | 2023 ORSC | Indoor fuel oil storage total | determination |
| oilTankListing | 2023 ORSC | Fuel oil supply tank listing | determination |
| oilTankLabel | 2023 ORSC | Fuel oil supply tank label | determination |
| oilTankIndoor | 2023 ORSC | Indoor oil tank product review | determination |
| oilTankSupports | 2023 ORSC | Indoor fuel tank support construction | determination |
| oilTankStability | 2023 ORSC | Indoor fuel tank stability | determination |
| oilTankFoundation | 2023 ORSC | Buried oil tank excavation | determination |
| residentialHeaterFlood | 2023 ORSC | Water heater and controls flood protection | determination |
| residentialHeaterInstructions | 2023 ORSC | Water heater installation instructions | determination |
| residentialHeaterPlumbing | 2023 ORSC | Water heater plumbing and residential review | determination |
| residentialHeaterAttic | 2023 ORSC | Water heater attic review | determination |
| residentialHeaterGas | 2023 ORSC | Gas water heater review | determination |
| residentialHeaterElectric | 2023 ORSC | Domestic electric water heater review | determination |
| residentialHeaterOil | 2023 ORSC | Oil water heater review | determination |
| residentialHeaterSolar | 2023 ORSC | Solar thermal water heater review | determination |
| residentialHeaterSolid | 2023 ORSC | Solid fuel water heater review | determination |
| residentialHeaterPoolInstructions | 2023 ORSC | Pool and spa heater installation instructions | determination |
| residentialHeaterPoolOil | 2023 ORSC | Oil pool heater review | determination |
| residentialHeaterPoolElectric | 2023 ORSC | Electric pool and spa heater review | determination |
| residentialHeaterHeatPump | 2023 ORSC | Pool and spa heat pump product review | determination |
| solarLoopRelief | 2023 ORSC | Collector relief protection | determination |
| solarLoopIsolation | 2023 ORSC | Continuous relief access in the solar loop | determination |
| solarLoopIndirectValve | 2023 ORSC | Indirect solar loop relief valve standard | determination |
| solarLoopPressure | 2023 ORSC | Collector working pressure versus relief setting | determination |
| solarLoopWinter | 2023 ORSC | Collector freeze protection at winter design conditions | determination |
| solarLoopFreezeStandard | 2023 ORSC | Solar freeze protection standard | determination |
| solarLoopDrainBack | 2023 ORSC | Solar drain-back review | determination |
| solarLoopFreezeValve | 2023 ORSC | Solar freeze valve review | determination |
| solarReadyPanelSize | 2023 ORSC | Panel junction box minimum dimensions | determination |
| solarReadyPanelMetal | 2023 ORSC | Panel junction box and cover materials | determination |
| solarReadyDistance | 2023 ORSC | Panel junction box proximity | determination |
| solarReadyRaceway | 2023 ORSC | Attic raceway construction and pull string | determination |
| solarReadySize | 2023 ORSC | Solar raceway nominal size | determination |
| solarReadyAtticAccess | 2023 ORSC | Attic solar termination access | determination |
| solarReadyClearance | 2023 ORSC | Attic solar termination vertical clearance | determination |
| solarReadyAtticSize | 2023 ORSC | Attic junction box minimum dimensions | determination |
| solarReadyAtticMetal | 2023 ORSC | Covered metal attic junction box | determination |
| solarReadyInsulation | 2023 ORSC | Attic junction box clearance above insulation | determination |
| solarReadyMarking | 2023 ORSC | Attic solar box identification | determination |
| solarReadyReservation | 2023 ORSC | Future solar dual-pole breaker reservation | determination |
| solarReadyLabel | 2023 ORSC | Future solar breaker space identification | determination |
| pvLocationZoning | 2023 ORSC | Local zoning for rooftop PV | determination |
| pvLocationFlood | 2023 ORSC | PV flood hazard review | determination |
| pvLocationEgress | 2023 ORSC | PV clearance of required egress | determination |
| pvLocationEscape | 2023 ORSC | PV clearance at escape and rescue openings | determination |
| pvLocationLight | 2023 ORSC | PV effect on required light | determination |
| pvLocationVentilation | 2023 ORSC | PV effect on required ventilation | determination |
| pvLocationFeatures | 2023 ORSC | Rooftop feature function with PV | determination |
| pvLocationEquipment | 2023 ORSC | PV separation from serviceable mechanical equipment | determination |
| pvLocationMechanical | 2023 ORSC | PV mechanical requirements review | determination |
| pvLocationDrainage | 2023 ORSC | PV obstruction of roof drainage | determination |
| pvLocationValleySupports | 2023 ORSC | PV supports and penetrations near valleys | determination |
| pvLocationValleyHeight | 2023 ORSC | Vertical clearance under PV at a valley | determination |
| pvPathSides | 2023 ORSC | Ordinary PV perimeter pathway width on three sides | determination |
| pvPathSupport | 2023 ORSC | PV firefighter pathway structural support | determination |
| pvPathBottom | 2023 ORSC | Steep PV roof lower edge restriction | determination |
| pvPathRidge | 2023 ORSC | Reduced PV access along both ridge sides | determination |
| pvPathTraverse | 2023 ORSC | PV ridge to eave route above quarter coverage | determination |
| pvPathIntermediate | 2023 ORSC | PV intermediate pathway width | determination |
| pvPathSpacing | 2023 ORSC | Maximum continuous PV array span between paths | determination |
| pvPathBlocks | 2023 ORSC | Maximum uninterrupted PV array area | determination |
| pvPathCutouts | 2023 ORSC | Adjacent cutouts for PV intermediate paths | determination |
| pvPathReach | 2023 ORSC | Maximum PV path distance to a cutout | determination |
| pvPathValley | 2023 ORSC | PV pathway separation from roof valleys | determination |
| pvPathDisconnect | 2023 ORSC | PV disconnect location outside access routes | determination |
| pvPathJunction | 2023 ORSC | PV junction box location outside access routes | determination |
| pvPathCombiner | 2023 ORSC | PV combiner location outside access routes | determination |
| pvPathGutters | 2023 ORSC | PV electrical gutter location outside access routes | determination |
| pvPathRaceways | 2023 ORSC | PV raceways on required paths | determination |
| pvRoofModuleListing | 2023 ORSC | PV module listing and label | determination |
| pvRoofInverter | 2023 ORSC | PV inverter listing and label | determination |
| pvRoofRack | 2023 ORSC | PV racking and attachment authorization | determination |
| pvRoofCorrosion | 2023 ORSC | Weather-exposed PV components | determination |
| pvRoofSnow | 2023 ORSC | Prescriptive PV ground snow limit | determination |
| pvRoofExposure | 2023 ORSC | Prescriptive PV wind exposure | determination |
| pvRoofFraming | 2023 ORSC | Existing PV roof rafter spacing | determination |
| pvRoofStructure | 2023 ORSC | PV roof framing and bracing review | determination |
| pvRoofCovering | 2023 ORSC | Prescriptive PV roof covering eligibility | determination |
| pvRoofLoad | 2023 ORSC | Combined PV dead load on the roof | determination |
| pvRoofHeight | 2023 ORSC | Prescriptive PV module height | determination |
| pvRoofInstallation | 2023 ORSC | Reviewed prescriptive PV installation detail | determination |
| pvRoofDirect | 2023 ORSC | PV fastening to roof framing or blocking | determination |
| pvRoofSpacing | 2023 ORSC | PV direct attachment spacing under site conditions | determination |
| pvRoofSeam | 2023 ORSC | Standing seam PV mounting method | determination |
| pvRoofClampRange | 2023 ORSC | Standing seam clamp spacing range | determination |
| pvRoofClampArea | 2023 ORSC | Area served by a standing seam clamp | determination |
| pvRoofUplift | 2023 ORSC | Standing seam clamp uplift capacity | determination |
| pvRoofSteel | 2023 ORSC | Standing seam steel thickness | determination |
| pvRoofPanelWidth | 2023 ORSC | Standing seam roofing panel width | determination |
| pvRoofFasteners | 2023 ORSC | Standing seam panel fasteners | determination |
| pvRoofSheathing | 2023 ORSC | Standing seam sheathing and nailing | determination |
| pvRoofLoadCases | 2023 ORSC | Covered and uncovered roof load review | determination |
| pvRoofWind | 2023 ORSC | PV component and cladding wind review | determination |
| pvRoofFire | 2023 ORSC | PV fire classification | determination |
| pvRoofPenetrations | 2023 ORSC | PV roof penetration flashing and sealing | determination |
| gasRegulatorImpact | 2023 ORSC | Outdoor regulator impact protection | determination |
| gasRegulatorOpening | 2023 ORSC | Horizontal vent clearance to lower openings | determination |
| gasRegulatorHazard | 2023 ORSC | Vent separation from ignition and air inlets | determination |
| gasRegulatorVentReview | 2023 ORSC | Referenced regulator vent review | determination |
| gasRegulatorMaterial | 2023 ORSC | Relief vent material review | determination |
| gasRegulatorSize | 2023 ORSC | Vent line size relative to the connection | determination |
| gasRegulatorOutlet | 2023 ORSC | Relief vent destination | determination |
| gasRegulatorIndependent | 2023 ORSC | Dedicated vent routing | determination |
| gasRegulatorLength | 2023 ORSC | Regulator vent length against instructions | determination |
| gasHoldActivation | 2023 ORSC | Prior approval for documented meter activation | determination |
| gasHoldVisual | 2023 ORSC | Visual examination record | determination |
| gasHoldRough | 2023 ORSC | Rough inspection sequence and determinations | determination |
| gasHoldFinalStage | 2023 ORSC | Final inspection sequence | determination |
| gasHoldInstrument | 2023 ORSC | Instrument suitability and calibration record | determination |
| gasHoldIsolation | 2023 ORSC | Source isolation record | determination |
| gasHoldGauge | 2023 ORSC | Upper service band mechanical gauge scale | determination |
| gasHoldListing | 2023 ORSC | Mechanical gauge listing review | determination |
| gasHoldPressure | 2023 ORSC | Recorded minimum pressure for the reviewed segment | determination |
| gasHoldDuration | 2023 ORSC | Recorded pressure hold duration | determination |
| gasHoldDrop | 2023 ORSC | Lower band nonwelded pressure loss observation | determination |
| gasPipeBonding | 2023 ORSC | Electrical bonding review for gas piping | determination |
| gasPipeMarking | 2023 ORSC | Manufacturer identification on a pipe length | determination |
| gasPipeStandards | 2023 ORSC | Piping material standards and performance | determination |
| gasPipeSizing | 2023 ORSC | Documented gas pipe sizing method | determination |
| gasPipeSealant | 2023 ORSC | Threaded joint sealant presence | determination |
| gasPipeSealProperties | 2023 ORSC | Threaded joint sealant compatibility | determination |
| gasPipeConcealed | 2023 ORSC | Concealed fitting type or listing | determination |
| gasPipeZinc | 2023 ORSC | Underground steel protection beyond zinc alone | determination |
| gasPipeCorrosion | 2023 ORSC | Underground steel corrosion protection route | determination |
| gasPipePlasticLocation | 2023 ORSC | Outdoor and underground location for plastic gas pipe | determination |
| gasPipeFootprint | 2023 ORSC | Plastic gas pipe below a building or slab | determination |
| gasPipePressure | 2023 ORSC | Plastic pipe operating pressure for the reviewed fuel | determination |
| gasPipeSupports | 2023 ORSC | Support selection and capacity | determination |
| gasPipeVibration | 2023 ORSC | Support spacing and vibration control | determination |
| garageApplianceAnchorage | 2023 ORSC | Fixed heating appliance anchorage | determination |
| garageApplianceMechanicalIgnition | 2023 ORSC | Mechanical garage ignition elevation | determination |
| garageApplianceBarrier | 2023 ORSC | Vehicle damage protection | determination |
| garageApplianceDesignedVentilation | 2023 ORSC | Special ventilation and dilution design | determination |
| garageApplianceListing | 2023 ORSC | Fuel gas appliance approval for the intended use | determination |
| garageApplianceTrussDesign | 2023 ORSC | Truss alteration approval | determination |
| garageApplianceTrussCapacity | 2023 ORSC | Added appliance load on trusses | determination |
| garageApplianceWood | 2023 ORSC | Engineered wood modifications for gas appliances | determination |
| garageApplianceDesignedAir | 2023 ORSC | Designed combustion air supply | determination |
| garageApplianceGasIgnition | 2023 ORSC | Fuel gas garage ignition elevation | determination |
| garageApplianceClearance | 2023 ORSC | Private garage appliance clearance | determination |
| gasMakeupInterference | 2023 ORSC | Makeup air for interfering exhaust | determination |
| gasMakeupDestination | 2023 ORSC | Makeup air delivery to the ventilated area | determination |
| gasMakeupQuantity | 2023 ORSC | Makeup airflow for an individual exhaust appliance | determination |
| gasMakeupDuct | 2023 ORSC | Clear diameter of a round makeup air duct | determination |
| floodServiceElevation | 2023 ORSC | Service equipment flood elevation | determination |
| floodServiceMount | 2023 ORSC | Service mounting at breakaway walls | determination |
| floodServicePenetration | 2023 ORSC | Service penetrations at breakaway walls | determination |
| floodServiceWater | 2023 ORSC | Water protection below the flood elevation | determination |
| floodServiceLoads | 2023 ORSC | Flood load resistance below the required elevation | determination |
| floodServiceGasElevation | 2023 ORSC | Fuel gas furnace flood elevation | determination |
| floodServiceTank | 2023 ORSC | Aboveground tank elevation or anchorage | determination |
| floodServiceCoastalTank | 2023 ORSC | Coastal aboveground tank elevation | determination |
| floodServicePlatform | 2023 ORSC | Coastal tank platform support | determination |
| homeOutdoorSupport | 2023 ORSC | Support for independent outdoor ground-supported equipment | determination |
| homeOutdoorAttachment | 2023 ORSC | Attachment required by the manufacturer | determination |
| hpwhInstructions | 2025 OMSC | Heat pump water heater drain installation instructions | determination |
| hpwhDisposal | 2025 OMSC | Heat pump water heater condensate destination | determination |
| hpwhFreeze | 2025 OMSC | Heat tracing on exposed condensate runs | determination |
| hpwhOutlet | 2025 OMSC | Outdoor condensate outlet and penetration heat tracing | determination |
| hpwhCold | 2025 OMSC | Cold-climate installation condition for a heat pump water heater | determination |
| rtuWeight | 2025 OSSC | Rooftop replacement weight allowance | determination |
| rtuDimensions | 2025 OSSC | Length, width and height changes for rooftop replacement | determination |
| rtuSupport | 2025 OSSC | Existing roof supports and openings for rooftop replacement | determination |
| rtuPosition | 2025 OSSC | Location of the rooftop replacement unit | determination |
| rtuCurb | 2025 OSSC | Rooftop replacement mounting on an existing curb | determination |
| rtuDocuments | 2025 OSSC | Application documentation for the rooftop replacement | determination |
| thermalVolume26 | 2026 ORSC | Oregon annual installation count for the selected product class | determination |
| thermalSunroom26 | 2026 ORSC | Attached single-story sunroom classification and glazing share | determination |
| thermalFeature26 | 2026 ORSC | Small decorative glazing label exception | determination |
| thermalSkyShare26 | 2026 ORSC | Residential skylight share for testing exception | determination |
| thermalTesting26 | 2026 ORSC | Ordinary manufactured product thermal rating and certification | determination |
| thermalSkyBuild26 | 2026 ORSC | Skylight frame and glazing configuration for testing exception | determination |
| thermalSkyDefault26 | 2026 ORSC | Assigned default rating under the skylight construction exception | determination |
| thermalWindowLabel26 | 2026 ORSC | Low-volume product label details and retention | determination |
| thermalSkyLabel26 | 2026 ORSC | Special skylight label content and legend height | determination |
| thermalSunLabel26 | 2026 ORSC | Selected sunroom label and complete surface schedule | determination |
| thermalSkyCalculated26 | 2026 ORSC | Calculated skylight label for the glazing share route | determination |
| thermalDistribution26 | 2026 ORSC | Division label design, seller authorization and lot size | determination |
| tankRestraint | 2026 OPSC | Storage heater seismic restraint | determination |
| tankUpperStrap | 2026 OPSC | Upper storage heater strap elevation | determination |
| tankLowerStrap | 2026 OPSC | Lower storage heater strap elevation | determination |
| tankStrapMaterial | 2026 OPSC | Storage heater strap material | determination |
| tankWashers | 2026 OPSC | Washers at storage heater strap connections | determination |
| tankWoodPenetration | 2026 OPSC | Minimum wood screw penetration at both strap ends | determination |
| tankAnchorLength | 2026 OPSC | Minimum concrete anchor length for a storage heater strap | determination |
| tankControlGap | 2026 OPSC | Lower restraint clearance to heater controls | determination |
| tankPan | 2026 OPSC | Storage heater pan location and construction | determination |
| tankPanDepth | 2026 OPSC | Storage heater pan depth | determination |
| tankPanSize | 2026 OPSC | Storage heater pan drain diameter | determination |
| tankPanDrain | 2026 OPSC | Pan drain visibility and material approval | determination |
| reliefSize | 2026 OPSC | Minimum discharge size through the receiving flood level | determination |
| reliefPath | 2026 OPSC | Relief discharge restrictions | determination |
| reliefMaterial | 2026 OPSC | Discharge material approval or alternative standard | determination |
| reliefDestination | 2026 OPSC | Independent gravity discharge and receptor type | determination |
| reliefExterior | 2026 OPSC | Exterior relief termination height | determination |
| reliefEnd | 2026 OPSC | Relief outlet direction, finish and visibility | determination |
| reliefProtection | 2026 OPSC | Protection from injury, damage, trapping and freezing | determination |
| standpipeHeight | 2026 OPSC | Washer standpipe rise above the trap weir | determination |
| standpipeTrap | 2026 OPSC | Washer trap rough-in height above the floor | determination |
| standpipeAccess | 2026 OPSC | Washer receptor approval, capacity and service access | determination |
| standpipeRoom | 2026 OPSC | Washer standpipe room and cabinet placement | determination |
| receptacleAlcove | 2026 OESC | Dwelling alcove receptacle | determination |
| receptacleHallway | 2026 OESC | Alcove outlet kept apart from the hallway count | determination |
| receptacleOutdoor | 2026 OESC | Balcony, deck or porch receptacle near a dwelling unit | determination |
| receptacleHeight | 2026 OESC | Outdoor receptacle height above the walking surface | determination |
| receptacleHvac | 2026 OESC | Existing outlet relied on when replacing heating or cooling equipment | determination |
| legacySurvey | 2026 OESC | Inspection of visible knob-and-tube wiring | determination |
| legacyRepairs | 2026 OESC | Defect repairs before insulating | determination |
| legacyWork | 2026 OESC | Certified inspection after electrical work | determination |
| legacyInsulation | 2026 OESC | Insulation type around existing concealed wiring | determination |
| legacyFlame | 2026 OESC | Insulation flame spread rating | determination |
| legacySmoke | 2026 OESC | Insulation smoke density rating | determination |
| legacyEnclosure | 2026 OESC | Protection of exposed splices and connections | determination |
| legacySides | 2026 OESC | Side clearance extrema at exposed connections | determination |
| legacyHeight | 2026 OESC | Minimum enclosure projection above final insulation | determination |
| legacyProtection | 2026 OESC | Overcurrent device type and independent rating review | determination |
| mdDuctListing | 2010 OMDISC | Underfloor HVAC duct product listing | determination |
| mdDuctInsulation | 2010 OMDISC | Insulation rating of manufactured dwelling duct material | determination |
| mdDuctVapor | 2010 OMDISC | Permeance rating of the duct vapor retarder | determination |
| mdDuctBore | 2010 OMDISC | Duct inside diameter compared with the largest connected plenum collar | determination |
| mdDuctGap | 2010 OMDISC | Lowest duct jacket above the governing flat surface | determination |
| mdDuctSupport | 2010 OMDISC | Support method for an underfloor duct run | determination |
| mdDuctCondition | 2010 OMDISC | Route, damage, sealing and installation review for an underfloor duct | determination |
| elevatorPath | 2024 Oregon Elevator Specialty Code | Clear width of the straight maintenance path to one elevator component | um |
| elevatorAccess | 2024 Oregon Elevator Specialty Code | Available space along the required maintenance direction for one elevator component | um |
| elevatorDrains | 2024 Oregon Elevator Specialty Code | Drain inventory in a verified elevator machine room, machinery space, control room or control space | drains |
| boilerSides | 2024 OBPVSC | Minimum side clearance for a single heating boiler | um |
| boilerTop | 2024 OBPVSC | Heating boiler top to overhead structure | um |
| adaCount | 2010 ADA | Sum of facility shortages by parking use | shortfall |
| adaVanCount | 2010 ADA | Van count from required accessible spaces | stalls |
| adaWidths | 2010 ADA | Combined stall and aisle width options | pair |
| adaLength | 2010 ADA | Aisle coverage at measured midpoint offset | um |
| adaAisleSide | 2010 ADA | Passenger side at angled van space | match |
| adaLayout | 2010 ADA | Markings, accessible route adjacency and traffic | layout |
| adaSlope | 2010 ADA | Steepest grade of each stall and aisle survey triangle | survey |
| adaLevel | 2010 ADA | Shared seam and changes in level | survey |
| adaFinish | 2010 ADA | Documented noncarpet surface performance | survey |
| adaOpenings | 2010 ADA | Rectangular opening size and orientation | survey |
| adaOverhang | 2010 ADA | Parked vehicle intrusion into required route strips | survey |
| adaHeadroom | 2010 ADA | Lowest van space, aisle and vehicle route clearance | um |
| adaSignHeight | 2010 ADA | Sign bottom above local finish | um |
| adaSignContent | 2010 ADA | Sign presence, symbol and applicable van legend | sign |
| parkingCount | 2025 ORS | Accessible stalls in one affected lot | stalls |
| parkingVanCount | 2025 ORS | Van-accessible stalls including wheelchair-only stalls | stalls |
| parkingReservedCount | 2025 ORS | Wheelchair-only stalls | stalls |
| parkingAisleWidth | 2025 ORS | Access aisle width, with `vanAisle` true for any van or wheelchair-only stall | um |
| parkingAisleSide | 2025 ORS | Passenger-side match (1 or 0), with `sharedAisle` true for two adjacent accessible stalls sharing the aisle | match |
| parkingIntrusions | 2025 ORS | Count of intruding objects in one surveyed stall or aisle | objects |
| parkingWidth | 2025 ORS | Accessible parking space width | um |
| fireRoadWidth | 2025 OFC | Yamhill ordinary commercial access road width | um |
| shaftRated | 2025 OMSC | Refrigerant riser enclosure and documented structural review | determination |
| shaftWater | 2025 OMSC | Water as the refrigerant on the selected shaft exception | determination |
| shaftCharge | 2025 OMSC | Direct system charge against the verified limit for the smallest occupied space traversed | determination |
| shaftExterior | 2025 OMSC | Exterior refrigerant pipe route and outdoor venting | determination |
| shaftTested | 2025 OMSC | Selected A2L alternate for a continuous tested run under ASHRAE 15-2024 Addendum a | determination |
| a2lStandard | 2025 OMSC | Design basis for the elected Oregon A2L alternate | determination |
| ductWrap | 2023 ORSC | Minimum insulation rating across exterior supply or return segments | determination |
| ductOutsideLength | 2023 ORSC | Aggregate exterior duct length under the short run option | determination |
| ductCover | 2023 ORSC | Insulation between the buried duct and unconditioned space | determination |
| ductFill | 2023 ORSC | Filled cavity between duct and ceiling or floor | determination |
| ductDepthMarkers | 2023 ORSC | Spacing of attic duct insulation depth flags on a documented layout | determination |
| ductCrawlFloor | 2023 ORSC | Floor insulation separating dwelling from crawlspace | determination |
| ductSeamOverlap | 2023 ORSC | Smallest verified overlap of unvented crawlspace vapor barrier seams | determination |
| ductSeamSeal | 2023 ORSC | Sealed seams and documented crawlspace review | determination |
| ductMeasures | 2023 ORSC | Count of compliant additional measures for a new building on the selected duct route | determination |
| ductVapor | 2023 ORSC | Vapor retarder classification for the higher insulation alternative | determination |
| ductWrap26 | 2026 ORSC | Minimum insulation rating across exterior supply or return segments | determination |
| ductOutsideLength26 | 2026 ORSC | Aggregate exterior duct length under the short run option | determination |
| ductCover26 | 2026 ORSC | Insulation between the buried duct and unconditioned space | determination |
| ductFill26 | 2026 ORSC | Filled cavity between duct and ceiling or floor | determination |
| ductDepthMarkers26 | 2026 ORSC | Spacing of attic duct insulation depth flags on a documented layout | determination |
| ductCrawlFloor26 | 2026 ORSC | Floor insulation separating dwelling from crawlspace | determination |
| ductSeamOverlap26 | 2026 ORSC | Smallest verified overlap of unvented crawlspace vapor barrier seams | determination |
| ductSeamSeal26 | 2026 ORSC | Sealed seams and documented crawlspace review | determination |
| ductMeasures26 | 2026 ORSC | Additional measures for the new dwelling size and duct route | determination |
| ductVapor26 | 2026 ORSC | Vapor retarder classification for the higher insulation alternative | determination |
| ductTest26 | 2026 ORSC | Test method, differential and scope of total duct leakage measurement | determination |
| ductReport26 | 2026 ORSC | Tester signature and delivery of written leakage results to the official | determination |
| ductLeakage26 | 2026 ORSC | Leakage to outdoors per conditioned area served by this duct system | determination |
| ductBlower26 | 2026 ORSC | Building air leakage test for the selected exterior duct route | determination |
| ductCooling26 | 2026 ORSC | Compatibility of exterior duct and split system cooling exceptions | determination |
| fanEfficacy26 | 2026 ORSC | Listed bathroom or whole-house fan efficiency at a verified operating point | determination |
| fanSupply26 | 2026 ORSC | Source of supply air for whole-house ventilation | determination |
| thermostat26 | 2026 ORSC | At least one thermostat assigned to the separate HVAC system | determination |
| temperatureLow26 | 2026 ORSC | Lower endpoint of the selectable temperature range | determination |
| temperatureHigh26 | 2026 ORSC | Upper endpoint of the selectable temperature range | determination |
| temperatureSequence26 | 2026 ORSC | Sequential operation of a combined thermostat | determination |
| temperatureBand26 | 2026 ORSC | Available interval of minimum or zero output on combined controls | determination |
| temperatureSetback26 | 2026 ORSC | Accessible automatic energy reduction during reduced demand | determination |
| temperatureReset26 | 2026 ORSC | Energy use when lowering a heating target | determination |
| smartThermostat26 | 2026 ORSC | New construction smart thermostat criteria and control feature | determination |
| humidistat26 | 2026 ORSC | Humidity controller for active moisture addition | determination |
| humidityUpper26 | 2026 ORSC | Selectable upper humidity cutoff for moisture addition | determination |
| humidityLower26 | 2026 ORSC | Selectable lower humidity cutoff for controlled moisture removal | determination |
| splitOperation26 | 2026 ORSC | Heating and cooling capability of the matched split system | determination |
| splitFirstStage26 | 2026 ORSC | First heating stage supplied by the split heat pump | determination |
| splitBackup26 | 2026 ORSC | Design heating source and response when initial heating is insufficient | determination |
| splitException26 | 2026 ORSC | Prescriptive exception to first-stage heat pump operation in a new dwelling | determination |
| mechanicalPipeR26 | 2026 ORSC | Mechanical pipe insulation at the verified fluid temperature extremes | determination |
| waterPipeR26 | 2026 ORSC | Hot water system piping outside conditioned space or on a recirculation loop | determination |
| heaterPipeR26 | 2026 ORSC | Insulation on the initial length into or out of a water heater | determination |
| pipeShield26 | 2026 ORSC | Weather protection and solar shielding of exposed pipe insulation | determination |
| pipeTape26 | 2026 ORSC | Adhesive tape in a weather protection system | determination |
| homeInterior26 | 2026 ORSC | High efficiency source for a permanent interior fixture | determination |
| homeExterior26 | 2026 ORSC | High efficiency source on an exterior building fixture | determination |
| homeNotice26 | 2026 ORSC | Written lighting compliance notification to the official at final inspection | determination |
| homeVacancy26 | 2026 ORSC | Manual dimmer or timed automatic shutoff in a designated room | determination |
| homeManual26 | 2026 ORSC | Manual on and off capability in a designated room | determination |
| gasMeasure23 | 2023 ORSC | Gas furnace or boiler efficiency option | determination |
| airMeasure23 | 2023 ORSC | Air source heat pump rating pair | determination |
| groundMeasure23 | 2023 ORSC | Ground source heat pump efficiency or certification | determination |
| combustionMeasure23 | 2023 ORSC | Combustion air for the selected heating measure | determination |
| gasWaterMeasure23 | 2023 ORSC | Gas water heater efficiency and drain heat recovery options | determination |
| pumpWaterMeasure23 | 2023 ORSC | Electric heat pump water heater efficiency option | determination |
| gasMeasure26 | 2026 ORSC | Gas furnace or boiler efficiency option | determination |
| airMeasure26 | 2026 ORSC | Air source heat pump rating pair | determination |
| groundMeasure26 | 2026 ORSC | Ground source heat pump efficiency or certification | determination |
| combustionMeasure26 | 2026 ORSC | Combustion air for the selected heating measure | determination |
| gasWaterMeasure26 | 2026 ORSC | Gas water heater efficiency and drain heat recovery options | determination |
| pumpWaterMeasure26 | 2026 ORSC | Electric heat pump water heater efficiency option | determination |
| showerFlow | 2026 OPSC | Single showerhead or body spray flow at its rated test pressure | determination |
| showerReduction | 2026 OPSC | Conformity of an installed temperature-actuated flow reduction device | determination |
| showerValve | 2026 OPSC | Use of a flow reduction device as the sole shower temperature safeguard | determination |
| showerCurb | 2026 OPSC | Vertical distance from drain top to finished dam or curb top | determination |
| showerOpening | 2026 OPSC | Clear shower door opening for exit | determination |
| showerFloodDepth | 2026 OPSC | Minimum test depth above the highest point of the shower floor | determination |
| showerFloodTime | 2026 OPSC | Sustained water test duration | determination |
| showerFloodBarrier | 2026 OPSC | Temporary test barrier where there is no dam or curb | determination |
| showerFloodPlug | 2026 OPSC | Test plug coverage of both subpan faces at the drain clamp | determination |
| showerWatertight | 2026 OPSC | Observed watertightness of the tested receptor | determination |
| blowerPath | 2025 OEESC | Eligibility of the selected air leakage review route | determination |
| blowerProvider | 2025 OEESC | Independence of the test provider | determination |
| blowerRate | 2025 OEESC | Reported test flow and normalized leakage under the measured route | determination |
| blowerRepairs | 2025 OEESC | Inspection, sealing and reporting after intermediate test results | determination |
| barrierReview | 2025 OEESC | Design and field verification of the continuous air barrier | determination |
| blowerRecords | 2025 OEESC | Certification, owner delivery, retention and deferred test plan | determination |
| creditBase | 2025 OEESC | Entered base credits against the weighted area and permit schedule | determination |
| creditAdditions | 2025 OEESC | Additional credits for the selected Oregon exceptions | determination |
| creditTotal | 2025 OEESC | Sum of the entered base and additional credits | determination |
| creditAchievement | 2025 OEESC | Weighted eligible credit schedule against the recalculated project requirement | determination |
| creditLocations | 2025 OEESC | Plan references for the selected measures | determination |
| deferredCredits | 2025 OEESC | Documentation of credit obligations for deferred work | determination |
| creditSoftware | 2025 OEESC | Oregon software settings for the renewable election | determination |
| energyVentilationBasis | 2025 OEESC | Oregon ventilation reference in the energy review | determination |
| energyElectricalBasis | 2025 OEESC | Electrical reference in the Oregon energy review | determination |
| spaceApproval | 2025 OEESC | Official approval of a semiheated or unconditioned designation | determination |
| radiantClassification | 2025 OEESC | Classification of a space with verified limited radiant heating | determination |
| leakageException | 2025 OEESC | Area, air leakage and procedure for the Oregon envelope exception | determination |
| leakageSubmission | 2025 OEESC | Submission of the applicable building leakage test report | determination |
| compressedAirBasis | 2025 OEESC | Use of the omitted compressed air energy provision | determination |
| renewableBasis | 2025 OEESC | Use of the omitted general renewable energy requirement | determination |
| onSiteBasis | 2025 OEESC | Use of the omitted on-site generation requirement | determination |
| creditAdjustmentBasis | 2025 OEESC | Use of the excluded credit adjustment option | determination |
| renewableMinimum | 2025 OEESC | Initial on-site electrical rating for the renewable credit | determination |
| renewableCredit | 2025 OEESC | Electrical renewable credit claim after the conditioned area deduction | determination |
| renewableAllocation | 2025 OEESC | Confirmed renewable share of the required credits under state training guidance | determination |
| interiorLightingPower | 2025 OEESC | Input power for an altered interior lighting system | determination |
| newSpaceLighting | 2025 OEESC | Review of lighting for a newly created interior space | determination |
| interiorLightingControls | 2025 OEESC | Review of changed interior lighting controls | determination |
| exteriorLightingPower | 2025 OEESC | Input power for altered exterior lighting | determination |
| exteriorSiteAllowance | 2025 OEESC | Basis of the exterior lighting allowance claim | determination |
| exteriorLightingControls | 2025 OEESC | Control functions on new and replacement exterior fixtures | determination |
| dwellingEfficacy | 2025 OEESC | Efficacy of permanent fixtures in the reviewed dwelling unit | determination |
| lightingArea | 2025 OEESC | Dwelling area entry in the building area lighting calculation | determination |
| energyDoorException | 2025 OEESC | Eligibility for the added dwelling or restricted door exception | determination |
| dataHVAC | 2025 OEESC | HVAC review path for a data center or qualifying computer room | determination |
| computerPath | 2025 OEESC | Reliance on the excluded computer room path | determination |
| dedicatedPower | 2025 OEESC | Exclusive data center service for the power exception | determination |
| voltageDropBasis | 2025 OEESC | Use of the excluded energy provision as a mandatory voltage drop rule | determination |
| outletException | 2025 OEESC | Eligibility for a receptacle control exception | determination |
| outletControl | 2025 OEESC | Automatic control on a reviewed in-scope receptacle without an exception | determination |
| electricMonitoring | 2025 OEESC | Credit exception for electrical energy monitoring | determination |
| powerAlternative | 2025 OEESC | Reliance on the excluded general power alternative | determination |
| dataPower | 2025 OEESC | Power review for distribution serving a data center | determination |
| buildingMonitoring | 2025 OEESC | Credit exception for whole-building energy monitoring | determination |
| packagedSupplemental | 2025 OEESC | Supplemental electric heat rating for new packaged equipment | determination |
| packagedFirstStage | 2025 OEESC | First heating stage on packaged equipment with qualifying resistance heat | determination |
| packagedSelection | 2025 OEESC | Equipment selection table for qualifying resistance heating | determination |
| zoneShutoff | 2025 OEESC | Zone supply shutoff at a reviewed operating point | determination |
| dwellingRecovery | 2025 OEESC | Outdoor air recovery for a single nontransient dwelling | determination |
| sharedRecovery | 2025 OEESC | Separate ventilation review of a system serving multiple dwellings | determination |
| radiantFootprint | 2025 OEESC | Combined occupied spot heating footprint in an enclosed unconditioned space | determination |
| radiantControls | 2025 OEESC | Automatic controls for overhead radiant spot heating | determination |
| garageSystems | 2025 OEESC | Ventilation and control systems dedicated to each garage section | determination |
| garageDetection | 2025 OEESC | Automatic contaminant detection and control response | determination |
| garageLowFlow | 2025 OEESC | Achievable and programmed airflow relative to design capacity | determination |
| garageFanPower | 2025 OEESC | Combined motor input at half design airflow | determination |
| garageMechanical | 2025 OEESC | Mechanical ventilation review for a garage section under OMSC §404 | determination |
| officeCredits | 2025 OEESC | Unadjusted zone 4C office credits | credits |
| energyCredits | 2025 OEESC | Single-use table row selected by `useType` and `climateZone` | credits |
| snowRepair | 2025 OSSC (April 2026) | Snow design review for lesser structural damage related to snow | determination |
| criticalRepair | 2025 OSSC (April 2026) | Critical damage triggers and repair review for lesser structural damage | determination |
| gravityRetrofit | 2025 OSSC (April 2026) | Retrofit of substantially damaged gravity members and capacity of identified receivers | determination |
| alteredCapacity | 2025 OSSC (April 2026) | Remaining gravity capacity after an alteration reduces an existing member's capacity | determination |
| gravityLoad | 2025 OSSC (April 2026) | Proposed design gravity force on one existing element | N |
| roofLayerWeight | 2025 OSSC (April 2026) | Second covering weight, exception cap only | milli-lb/ft2 |

For [shower fittings and receptor tests](Oregon/Building/README.md#shower-fittings-and-receptor-tests),
supply `showerReview` using [Shower.lean](Oregon/Building/Shower.lean).
This example records a test that ended too soon. Use `buildingReport` to
see the measured interval, unit and applicable bounds in `comparison`.
Evaluate test depth, setup and observed leakage separately.

```json
{"action":"buildingNotice","facts":[{"rule":"showerFloodTime","subject":"Shower A","edition":"2026 OPSC","unit":"determination","evidenceRef":"Private survey","scopeConfirmed":true,"exceptionsCleared":true,"coverageConfirmed":true,"showerReview":{"recordRef":"Private test","recordConfirmed":true,"inventoryConfirmed":true,"durationSeconds":{"value":899,"error":0}}}]}
```

For [energy forms and blower door tests](Oregon/Building/README.md#energy-forms-and-blower-door-tests)
use `energyFormReview` from [EnergyForms.lean](Oregon/Building/EnergyForms.lean).
This synthetic submission double counts monitoring. The notice explains
how to correct the entry and links to the form instructions. Use
`buildingReport` to inspect the recalculated `additionalMilliCredits`.
Check the arithmetic and actual earned credits separately with
`creditTotal` and `creditAchievement`.

```json
{"action":"buildingNotice","facts":[{"rule":"creditAdditions","subject":"Building A","edition":"2025 OEESC","unit":"determination","evidenceRef":"Private review","scopeConfirmed":true,"exceptionsCleared":true,"coverageConfirmed":true,"energyFormReview":{"recordRef":"Private schedule","recordConfirmed":true,"inventoryConfirmed":true,"outlet":true,"electrical":true,"whole":true,"extraMilliCredits":9000}}]}
```

For [envelope and project energy checks](Oregon/Building/README.md#envelope-and-project-energy-checks)
use `energyProjectReview` from [EnergyProject.lean](Oregon/Building/EnergyProject.lean).
This synthetic claim meets the initial rating threshold but exceeds
the amount supported after the conditioned area deduction. Use
`buildingReport` to see the supported amount in thousandths of a credit.
Check `renewableMinimum` and `renewableAllocation` independently.

```json
{"action":"buildingNotice","facts":[{"rule":"renewableCredit","subject":"Building A","edition":"2025 OEESC","unit":"determination","evidenceRef":"Private survey","scopeConfirmed":true,"exceptionsCleared":true,"coverageConfirmed":true,"energyProjectReview":{"recordRef":"Private schedule","recordConfirmed":true,"inventoryConfirmed":true,"creditSelected":true,"electricBasisConfirmed":true,"creditBasisConfirmed":true,"floors":[{"gross":{"value":929030400000000,"error":0},"conditioned":{"value":929030400000000,"error":0}}],"ratingsMilliW":[{"value":6000000,"error":0}],"baseMilliCredits":14000,"claimedMilliCredits":15000}}]}
```

For [lighting alterations and efficacy](Oregon/Building/README.md#lighting-alterations-and-efficacy)
use `lightingReview` from [EnergyLighting.lean](Oregon/Building/EnergyLighting.lean).
The synthetic dwelling has a single permanent integrated fixture.
Its rating fails the fixture check and it has no separate lamps.
`buildingNotice` provides the reason, suggested change and citation.
`buildingReport` also identifies the fixture by position. Direct callers
must confirm the complete inventory and applicable review scope.

```json
{"action":"buildingNotice","facts":[{"rule":"dwellingEfficacy","subject":"Unit A","edition":"2025 OEESC","unit":"determination","evidenceRef":"Private survey","scopeConfirmed":true,"exceptionsCleared":true,"coverageConfirmed":true,"lightingReview":{"recordRef":"Private schedule","recordConfirmed":true,"inventoryConfirmed":true,"dwelling":true,"fixtures":[{"permanent":true,"input":{"value":10000,"error":0},"flux":{"value":499000,"error":0},"lamps":[]}]}}]}
```

For [energy systems and exceptions](Oregon/Building/README.md#energy-systems-and-exceptions)
use `energySystemReview` from [EnergySystems.lean](Oregon/Building/EnergySystems.lean).
For direct JSON, independently establish the linked outlets, building
schedule, story inventory, IT loads and served areas relevant to the check.
An exception can fail even when the physical installation is acceptable.
The example tests only the electrical monitoring credit exception.
Use `buildingReport` for the credit total, target and shortfall.

```json
{"action":"buildingNotice","facts":[{"rule":"electricMonitoring","subject":"Office","edition":"2025 OEESC","unit":"determination","evidenceRef":"Private design","scopeConfirmed":true,"exceptionsCleared":true,"coverageConfirmed":true,"energySystemReview":{"recordRef":"Private schedule","recordConfirmed":true,"inventoryConfirmed":true,"scheduleConfirmed":true,"allocationConfirmed":true,"useType":"Office","climateZone":"4C","earnedCredits":44}}]}
```

For [HVAC energy amendments](Oregon/Building/README.md#hvac-energy-amendments)
use `energyHVACReview` as defined in [EnergyHVAC.lean](Oregon/Building/EnergyHVAC.lean).
A reading has an integer `value` and absolute `error`. Direct JSON callers
must establish the same facts as the IFC adapter, including the full
inventory and union of occupied heating footprints. The example checks
an area in square micrometres. The owner receives a cited correction
without survey dimensions. Use `buildingReport` to see the maximum
upper endpoint in `maximumUpperUm2`.

```json
{"action":"buildingNotice","facts":[{"rule":"radiantFootprint","subject":"Workshop","edition":"2025 OEESC","unit":"determination","evidenceRef":"Private survey","scopeConfirmed":true,"exceptionsCleared":true,"coverageConfirmed":true,"energyHVACReview":{"recordRef":"Private heating plan","recordConfirmed":true,"inventoryConfirmed":true,"occupiedSpot":true,"floorUm2":{"value":600000000000000,"error":0},"heatedUm2":{"value":62000000000000,"error":1000000}}}]}
```

For [garage ventilation](Oregon/Building/README.md#garage-ventilation-and-fan-power)
supply `garageReview` from [Garage.lean](Oregon/Building/Garage.lean).
With direct JSON, verify system membership, controller and sensor
links and the complete motor inventory independently. Fan nameplates
are in thousandths of horsepower. Each power reading is an integer
value and absolute error in mW. The example flags excessive combined
power at the verified operating point. The qualitative notice excludes
values, targets, names and reviewer references.

```json
{"action":"buildingNotice","facts":[{"rule":"garageFanPower","subject":"Garage A","edition":"2025 OEESC","unit":"determination","evidenceRef":"Private functional test","scopeConfirmed":true,"exceptionsCleared":true,"coverageConfirmed":true,"garageReview":{"recordRef":"Private schedule","recordConfirmed":true,"inventoryConfirmed":true,"airSections":1,"controlSections":1,"controlsLinked":true,"halfFlowConfirmed":true,"fans":[{"milliHp":3000,"design":{"value":2000000,"error":0},"halfFlow":{"value":600000,"error":0}},{"milliHp":2500,"design":{"value":1500000,"error":0},"halfFlow":{"value":450001,"error":0}}]}}]}
```

For [structural repairs and capacity changes](Oregon/Building/README.md#structural-repairs-and-capacity-changes)
use `repairReview` as defined in [Repair.lean](Oregon/Building/Repair.lean).
Give each force in whole newtons as `n` with absolute uncertainty `errorN`.
The example below checks whether a reduced member capacity covers the
reviewed demand. The qualitative result omits the forces and private
identifiers. Use `buildingReport` for the comparison values.

```json
{"action":"buildingNotice","facts":[{"rule":"alteredCapacity","edition":"2025 OSSC (April 2026)","subject":"Beam B","evidenceRef":"Private load review","unit":"determination","scopeConfirmed":true,"exceptionsCleared":true,"coverageConfirmed":true,"alterationSection":"3405.3.3","repairReview":{"recordRef":"Private capacity record","recordConfirmed":true,"basisConfirmed":true,"gravityMember":true,"snowBasis":"current","existing":{"n":11000,"errorN":0},"proposed":{"n":10000,"errorN":0},"demand":{"n":10001,"errorN":0}}}]}
```

For [federal parking](Oregon/Building/README.md#federal-accessible-parking)
supply `adaFacility` with `general`, `hospital`, `therapy`, `resident` and
`extra` objects each containing `total` and `eligible`. Include `vans`,
`dwellingUnits`, `mobilityUnits`, `inventoryConfirmed` and
`distributionConfirmed`. Provide zeros for unused pools. Each `adaBay`
check covers one stall and aisle with `van` classification. The
[Lean schema](Oregon/Building/Parking.lean) gives the dimensional fields.
Use `twiceOffsetUm` for twice the absolute longitudinal midpoint offset.
For headroom list `clearancesUm` for stall, aisle and all vehicle route
volumes. `probeUm` is their minimum probe height. Use sitewide `siteTotal`
for signage. Federal selectors have no Oregon permit-parking exclusion.

For the [parking surface checks](Oregon/Building/README.md#parking-surfaces-and-route-protection),
use `adaBay.stallSurface` and `adaBay.aisleSurface`. Supply `gridConfirmed`,
`riseErrorUm` and a nonempty list of paired `facets` with exact positive
`runXUm`, `runYUm` and absolute `riseXUm`, `riseYUm`. Include all absolute
`seamOffsetsUm`, `seamErrorUm` and `noOtherSteps` on the bay for continuity.
Finish checks use reviewed `nonCarpet`, `stable`, `firm` and `slipResistant`
on each surface. Opening checks require `unitBasis`, `openingsConfirmed`,
`slots` with `alongUm` and `acrossUm` relative to travel, and `slotErrorUm`
for nonempty lists. For overhang provide `parkingConfirmed`, `gapErrorUm`
and `twiceGapsUm` on the bay. Each signed integer is twice the larger
of the two axis gaps for a vehicle and route pair. Negative means overlap.
Lean derives the result from these fields and ignores scalar overrides.

For [mechanical specialty reviews](Oregon/Building/README.md#mechanical-equipment-and-specialty-reviews)
supply `interfaceReview` with a private record reference, confirmed scope,
governing and reviewed editions and applicable evidence as defined in
[Interfaces.lean](Oregon/Building/Interfaces.lean). With direct JSON the
caller is responsible for verifying peer identity and completeness. In
this example the reviewer flags the drain. The notice identifies the
service, recommends tracing and correcting the discharge route and
points to 2025 OMSC §301.11. It omits the private identifiers.

```json
{"action":"buildingNotice","facts":[{"rule":"plumbingInterface","unit":"determination","edition":"2025 OMSC","subject":"Boiler A","evidenceRef":"Private survey","scopeConfirmed":true,"exceptionsCleared":true,"coverageConfirmed":true,"interfaceReview":{"recordRef":"Private record","recordConfirmed":true,"regulated":true,"governingEdition":"2026 OPSC","reviewEdition":"2026 OPSC","reviewRef":"Private plumbing review","inventoryConfirmed":true,"ports":[{"medium":"PIPE","system":"DRAINAGE","flow":"SOURCE","peerMedium":"PIPE","peerSystem":"DRAINAGE","peerFlow":"SINK","service":"drain","accepted":false}]}}]}
```

For [HVAC equipment](Oregon/Building/README.md#hvac-equipment-records) supply
`equipmentReview` with `recordConfirmed`, a private `recordRef` and the applicable
`program`, `plate`, `fuel` or `site` record from [Equipment.lean](Oregon/Building/Equipment.lean).
Lean derives the determination from the record. For example, this review
compares a measured operating input with a verified site rating.

```json
{"action":"buildingNotice","facts":[{"rule":"fuelInput","subject":"B-17","edition":"2025 OMSC","evidenceRef":"Synthetic equipment review","scopeConfirmed":true,"exceptionsCleared":true,"coverageConfirmed":true,"unit":"determination","equipmentReview":{"recordConfirmed":true,"recordRef":"Synthetic-17","fuel":{"fuelFired":true,"altitudeLimitsVerified":true,"minimumW":12000,"maximumW":40000,"inputW":40002,"errorW":1}}}]}
```

Use a [mechanicalRecord](Oregon/Building/README.md#hood-and-gas-test-records)
with `recordRef` and `correctionConfirmed` for both 2025 OMSC errata checks.
Hoods require `typeI`, `installed` and, for installed systems, `automatic`,
`approved` and `buildingCodeVerified`. For gas records set `unitBasis`
to US and provide `lpGas`, `nfpa54`, `welded`, `serviceMilliInWC`,
`serviceErrorMilliInWC`, `minimumMilliPsig`, `pressureErrorMilliPsi`,
`heldSeconds`, `timeErrorSeconds` and `perceptibleDrop`. These checks
compare historical records only. The public findings omit record IDs
and route deficiencies to professional review.

Use a [hydrogen](Oregon/Building/README.md#hydrogen-ventilation) object
with `method`, `operation` and `facility`. For natural ventilation use
`floorUm2`, `floorErrorUm2`, `volumeUm3`, `volumeErrorUm3`, `ratings`
(an array), `ratingsRef` and `outputError`. Set top-level `unitBasis` to
SI for microlitres per second or US for millionths of a standard cubic
foot per minute. Preserve integer precision for volumes above 2⁵³.
Each of `high` and `low` contains `shortUm`, `extentUm` (farthest edge
from ceiling or floor respectively), `grossUm2` and covering and outdoor
evidence. Include `sameExteriorWall`, `dimensionErrorUm` and `areaErrorUm2`.
Ignition uses `ignitionTopsUm` and either `ceilingUm` or `outletBottomsUm`,
all from the same floor, plus `ignitionErrorUm`. Engineered ventilation
uses `approved` and `approvalRef`. The adapter and direct JSON route
share the [survey definitions](Oregon/Building/Hydrogen.lean).

For [edge guards](Oregon/Building/README.md#roof-edges-and-open-walking-surfaces)
use an `edgeGuard` object per subject and exposed edge. Provide `kind`
(`service` or `hatch`), `work`, `anchorage`, any private `exceptionRef`,
`edgeConfirmed`, `distanceUm`, `distanceErrorUm`, `dropUm`, `dropErrorUm`,
`guardConfirmed` and `present`. Dimensional checks use top-level
`unitBasis` (SI or US), nested `errorUm` and respectively `heightUm`,
two `endsUm` values or a nonempty `openingsUm` array of clear diameters.
A solid panel uses `[0]` after verification. The evaluator computes
measurements from these fields. Use `buildingReport` to omit private
evidence and return the individual end adjustments.

For [appliance pits](Oregon/Building/README.md#appliances-in-pits) use a
`pit` object with `floorGapUm`, `perimeterUm` ordered +Y, −Y, +X, −X in the
equipment frame, `controlFace` (+Y or −Y) and `errorUm`. The lining check
uses `depthUm`, `gradeErrorUm`, four projections in `rimUm` and
`liningVerified`. Supply `soilSeparated`, `floodApproved` and the private
`approvalRef` for the separate safeguard result. Lean computes measurements
and uncertainties, including the minimum across all sides. Use a top-level
`unitBasis` of SI or US for the dimensional rules.

For [installation heights](Oregon/Building/README.md#appliance-installation-heights)
supply a `mounting` object containing `gapUm`, `gapErrorUm`, `datumConfirmed`,
`kind` and branch evidence. Keep `unitBasis` and any `levelConfirmed` at
the top level. The overhead vehicle branch also needs `doorHeightsUm`
and `doorErrorUm`. The private `spec.overhead` identifies a controlling
constraint and separates the two error bounds. The combined comparison
uses their sum. Lean derives the measurement and uncertainty from `mounting`.
For IFC, the [example manifest](tools/fixtures/building/mounting.json) uses
flat entries per equipment ID and rule. The adapter builds `mounting` from
the named objects and documented assertions.

For [appliance service footprints](Oregon/Building/README.md#appliance-service-footprints)
supply `serviceRects` as a nonempty list of paired `widthUm` and `depthUm`
values and `profileErrorUm` as their common error bound. Lean calculates
the maximum of the smaller dimension in each pair. Set `applianceLocation`
to `control`, `attic` or `underfloor`. Confirm `serviceSideConfirmed`,
`levelConfirmed` and `footprintConfirmed`. For the latter two locations
include `directAccessException` and document `accessOpen` for underfloor
service through an opening.

For [fire access grades](Oregon/Building/README.md#fire-access-grades)
use a nested `fireProfile` object and the usual top-level evidence fields.
Supply `jurisdiction` as `Portland, OR` or `Yamhill County, OR` matching
the selected rule. Both checks require `adoptionConfirmed`,
`roadStandardsCleared` and `profileConfirmed` true. Use `modification`
of `none` only after excluding separate local modifications. Use `kind`
of `road`, `intersection` or `turnaround`. Yamhill also recognizes `waterBar`.

Set `gradeApproval` false for the ordinary limit. For an approved increase
on a road, set it true, supply a nonblank private `approvalRef` and confirm
the authority and terms with `authorityConfirmed`. Portland requires
`sprinklerApproved` true. Yamhill requires `pavedConfirmed` true and
`approvedBasis` of `paved` or `pavedSprinklered` matching the actual decision.
The second basis requires `sprinklerApproved` true. Use a separate review for
other alternatives. Do not supply a numerical limit. These evidence fields
go directly on the corresponding `fireProfiles` entry for IFC extraction.

Each entry of `fireProfile.segments` supplies four nonnegative integers in
micrometres, `riseUm` (absolute change), `runUm` (horizontal distance),
`riseErrorUm` and `runErrorUm`. Lean derives `measured` as the count of
definite exceedances with limit zero. The measurement errors are applied
inside each segment. The private `spec.grade` gives the selected
`maxPercent`, segment count, one-based `failed` and `uncertain` indices and
the first failing segment with its `targetRiseUm` when attainable at fixed run.
Check `status` first. Unresolved profiles can return review without counts.

For [Portland fire access](Oregon/Building/README.md#portland-fire-access)
use `unitBasis` of `US` and a nested `fireAccess` object with `city` of
`Portland, OR`, `adoptionConfirmed` true and `modification` of `none` after
independent confirmation. The IFC manifest places these fields directly
on each survey entry. Widths use top-level `footprintConfirmed`, `measured`
and `uncertainty`. Supply the following inside the API's `fireAccess` object.

* Hydrant width takes `hydrantConfirmed`. Dead ends take `deadEndConfirmed`,
  `lengthUm` and `lengthErrorUm`.
* Signage takes `roadWidthUm`, `widthErrorUm`, `signsConfirmed` and
  `signedSides` from zero through two.
* Gate width takes `gateKind` of `dwelling` (one or two families), `divided`
  or `single`. For a single gate supply `straightApproaches` and, if straight,
  `reductionConfirmed`. Motion takes `motion` of `swing` (horizontal),
  `slide` (horizontal), `lift`, `pivotVertical`, `rolling`, `revolving` or
  `folding`. Lean computes both the motion result and the sign count
  comparison from the nested fields, ignoring any top-level score.

For [escape openings](Oregon/Building/README.md#residential-escape-openings)
supply `amendmentConfirmed` and an `escape` object with `kind`,
`scheduleConfirmed`, `candidates` and any required basement evidence.
Lean computes the count from the candidates. Each requires `operable`,
`destination` and `otherCriteriaMet`. The IFC adapter builds this array
from the [room schedule](tools/fixtures/building/escape.json) and matching
physical boundaries. Keep the room and opening identifiers in the private run.

For [residential sleeping lofts](Oregon/Building/README.md#residential-sleeping-lofts)
use `amendmentConfirmed`, `unitBasis` and a `loft` object with `depthUm`,
`depthErrorUm`, `areaUm2`, `areaErrorUm2` and `permanentEgress`. Areas use
square micrometres. For the upper height rules add `loft.zones` as a list
of `{areaUm2, heightUm}` pairs and `loft.heightErrorUm`. For room share add
`singleLoft`, `dwelling13D`, `roomAreaUm2` and `roomErrorUm2` inside `loft`.
Only `loftBelow` takes top-level `measured` and `uncertainty` directly.
For `loftFloorArea`, the private inclusive integer maximum is one square
micrometre below the exclusive boundary shown by `buildingReport`.

For [ladder checks](Oregon/Building/README.md#sleeping-loft-ladder) supply
the same loft scope and a top-level `ladder` object with `complete`,
`widthsUm` for each rung, `pitchesUm` for adjacent pairs, `pitchBasis`,
`angleMilliDegrees` from horizontal, `widthErrorUm`, `pitchErrorUm` and
`angleErrorMilliDegrees`. For load capacity add `ratings` in the same rung
order, `ratingUnit` (`g` or `milli-lb`) and `ratingsConfirmed`. Lean derives
the comparison values from the survey.

For [maintenance plans, removal and attic electrical checks](Oregon/Building/README.md#appliance-removal-maintenance-and-attic-lighting),
use the [accessReview record](Oregon/Building/ServiceAccess.lean).
All four checks use `determination`. The evaluator derives the result from
the records. `removalFit` and `dwellingAccess` use an upright `path` and
micrometres. In `atticElectrical`, `controls` has one row per switch. Each
entry indexes `nearbyLights` from zero. In this example the switch at
the opening controls the remote light. The nearby light has a different
switch. An outlet alone cannot resolve the finding.

```json
{"action":"buildingNotice","facts":[{"rule":"atticElectrical","unit":"determination","edition":"2025 OMSC","subject":"Boiler A","evidenceRef":"Synthetic device survey","scopeConfirmed":true,"exceptionsCleared":true,"coverageConfirmed":true,"applianceLocation":"attic","accessReview":{"recordRef":"Review A","recordConfirmed":true,"electrical":{"locationsConfirmed":true,"connectionsConfirmed":true,"electricalReview":true,"nearbyLights":[true,false],"switchesAtOpening":[true,false],"nearbyOutlets":[true],"controls":[[1],[0]]}}}]}
```

For [installation checks](Oregon/Building/README.md#appliance-installation-and-combustibles)
supply the [installationReview record](Oregon/Building/Installation.lean).
For `combustibleGap`, each `distanceUm` is the nearest separation for
one object. Set `exactSweep` to false for a conservative bounding volume.
The check compares uniform minima only. This synthetic notice identifies
a clearance issue without exporting any of the input dimensions.
Use `buildingReport` privately for the numerical correction.

```json
{"action":"buildingNotice","facts":[{"rule":"combustibleGap","unit":"um","edition":"2025 OMSC","subject":"Boiler A","evidenceRef":"Synthetic installation","scopeConfirmed":true,"exceptionsCleared":true,"coverageConfirmed":true,"installationReview":{"recordRef":"Review A","recordConfirmed":true,"heatProducing":true,"clearance":{"codeUm":150000,"listingUm":350000,"manualUm":300000,"sameBasis":true,"reduction":false,"unrestrictedMotion":true,"inventoryConfirmed":true,"errorUm":1000,"gaps":[{"distanceUm":300000,"exactSweep":true},{"distanceUm":600000,"exactSweep":false}]}}}]}
```

For [appliance location and combustion air](Oregon/Building/README.md#appliance-locations-and-combustion-air)
use the [locationReview record](Oregon/Building/Location.lean). Each room
has one `body` measurement pair and an `intakes` array in the same
source order across all rooms. The signed values and `errorUm` use
micrometres. This synthetic boiler is in an ordinary room. Its only
combustion-air source is inside a bathroom.

```json
{"action":"buildingReport","facts":[{"rule":"combustionSource","unit":"determination","edition":"2025 OMSC","subject":"Boiler A","evidenceRef":"Synthetic air inventory","scopeConfirmed":true,"exceptionsCleared":true,"coverageConfirmed":true,"locationReview":{"recordRef":"Survey A","recordConfirmed":true,"kind":"boiler","fuel":"other","errorUm":1000,"intakeCount":1,"rooms":[{"roomUse":"ordinary","body":{"marginUm":200000,"overlapUm":800000},"intakes":[{"marginUm":-650000,"overlapUm":-450000}]},{"roomUse":"bathroom","body":{"marginUm":-800000,"overlapUm":-200000},"intakes":[{"marginUm":450000,"overlapUm":650000}]}]}}]}
```

For [mechanical alterations to structures](Oregon/Building/README.md#mechanical-alterations-to-structures)
use the [structureReview record](Oregon/Building/Structure.lean). The
`openings` array contains reviewed penetration and protection determinations
in inventory order. The `addedLoadsN` array contains the engineer's
conservative contributions for the same host. Lean computes their sum.
For example, this synthetic truss load fails the combined comparison.

```json
{"action":"buildingReport","facts":[{"rule":"trussLoad","unit":"determination","edition":"2025 OMSC","subject":"Chord A","evidenceRef":"Synthetic design review","scopeConfirmed":true,"exceptionsCleared":true,"coverageConfirmed":true,"structureReview":{"recordRef":"Design A","recordConfirmed":true,"operation":"cut","framing":"wood","truss":true,"loadAdded":true,"basisConfirmed":true,"capacityVerified":false,"availableN":1050,"addedLoadsN":[600,475]}}]}
```

For [mechanical pipe supports](Oregon/Building/README.md#mechanical-pipe-supports)
use `pipeRun` for spacing, continuous support and guide checks.
Use `pipeSupport` for individual hardware checks. The
[record definitions](Oregon/Building/PipeSupport.lean) use optional fields.
For spacing, provide ordered stations including both end supports. Lean derives the
largest interval and the combined endpoint error. For example, this
survey has an excessive second span.

```json
{"action":"buildingReport","facts":[{"rule":"pipeSpacing","subject":"Run A","edition":"2025 OMSC","evidenceRef":"Synthetic support survey","scopeConfirmed":true,"exceptionsCleared":true,"coverageConfirmed":true,"unit":"um","pipeRun":{"recordConfirmed":true,"method":"table","material":"pex","nominalMilliInch":1000,"vertical":false,"lengthUm":1640000,"stationsUm":[0,800000,1640000],"stationErrorUm":1000}}]}
```

For [pipe protection](Oregon/Building/README.md#pipe-protection) supply
`unitBasis`, `pipeMaterial` (`plastic`, `copper`, `copperAlloy`, `steel` or
`castIron`), `penetrationConfirmed`, `edgeDistanceUm` from the outside pipe
surface, `edgeErrorUm`, `steelConfirmed` and `projectionConfirmed`. For plumbing,
supply `exposedFace`. For mechanical, supply `concealed`, `nearestEdgeConfirmed`
and, for extension, `memberKind` (`sole` or `top`). Supply thickness and its
uncertainty in nanometres and extension and its uncertainty in micrometres.

For [plumbing cleanouts](Oregon/Building/README.md#plumbing-cleanouts) supply
`unitBasis` (US or SI). Front surveys need `nominalSizeUm` and `footprintConfirmed`.
For a path supply `footprintConfirmed`, `profileErrorUm` and one route with
paired dimensions as for electrical passages below. For a straight extension
supply `straightConfirmed` and `twoWayConfirmed`.

For [limited access and rear service](Oregon/Building/README.md#limited-access-and-rear-service)
supply `unitBasis`, `systemVolts`, `currentKind` and `energizedService`.
For openings, supply `limitedLocation` (`ceiling` or `crawl`), `locationRequired`
and `openingConfirmed`. For a rear service gap, supply `deadFront`,
`otherAccess`, `rearWork` (`nonelectrical`), `footprintConfirmed` and
`probeUm`. Use independent evidence references for these scope decisions.

For [electrical passages](Oregon/Building/README.md#electrical-passages)
use `unit: "routes"` with `routes` as an array of surveyed paths. Each is
a nonempty array of paired dimensions, for example
`[[{"widthUm":610000,"heightUm":2000000}]]`. Provide `unitBasis`,
`systemVolts`, `currentKind`, `footprintConfirmed` and `profileErrorUm`.
Lean computes the route count. Omit `measured` and `uncertainty` for
these two rules. The first rule takes one path, `leavesOpenConfirmed`,
`travelMilliDegrees` and `travelErrorMilliDegrees`. The second takes two
paths, `singleEquipment`, `qualifyingDevices`, `ratedAmps`,
`equipmentWidthUm`, `equipmentWidthErrorUm` and `twoEndsConfirmed`.
Check grouped equipment and alternate routes separately.

For [dedicated space](Oregon/Building/README.md#dedicated-electrical-space)
provide `installation` (`indoor` or `outdoor`), `equipmentTopUm`, `probeUm`,
`unitBasis`, `systemVolts`, `currentKind`, `footprintConfirmed` and
`systemsClassified`. Supply `structuralCeilingUm` indoors only. Use a
common floor or grade datum for all heights. `measured` is the lowest
foreign intrusion into the footprint, bounded by the survey height.

For [gravity loads](Oregon/Building/README.md#quantity-checks) supply
`alterationSection` as one of `3405.3.3`, `3407.6.2` or `3408.5.2`.
Confirm the same existing element and comparable engineering calculations
with `loadBasisConfirmed`. Use whole newtons for `existingLoadN`,
`existingErrorN`, `measured` (proposed load) and `uncertainty` (proposed
error). Both intervals must stay positive. Only an increase conclusively
within 5% yields `conditionMet`. A larger or uncertain increase goes to
review. The checker never declares a structural violation from this trigger.

For [appliance routes](Oregon/Building/README.md#appliance-access-routes)
supply `applianceLocation`, `unitBasis` and, outside rooms,
`directAccessException`. Width checks need `surveyHeightUm`. Height checks need
`surveyWidthUm`. Length checks need `clearWidthUm`, `clearHeightUm` and
`profileErrorUm` for one continuous clear profile.

For [appliance openings, floors and lining](Oregon/Building/README.md#appliance-openings-floors-and-lining)
supply `applianceLocation` and `unitBasis`. Floor and lining checks also use
`directAccessException`. For lining supply `gradeDepthUm` as the greater
depth below adjoining grade, `gradeErrorUm` for that depth and `uncertainty`
including grade uncertainty for the top projection.

All parking rules require `pdxLongTerm` to resolve the airport exclusion.
Use zero uncertainty for exact side and intrusion classifications. See
[aisle evidence](Oregon/Building/README.md#accessible-aisles-and-obstructions).

The three lot rules use `lot` with integer `total`, `accessible`, `van` and
`reserved` counts, `pdxLongTerm` and, for partial hundreds over 1,000,
`partialHundredConfirmed`. Set `measured` to the corresponding count and
`uncertainty` to zero. See [parking evidence](Oregon/Building/README.md#accessible-parking-counts).

Supply nonnegative integers in the listed units, including an explicit
uncertainty of zero for exact evidence. `um` denotes micrometres. Depth, cleanout height and fire road height
rules require `probeUm`. For panel depth, width and height supply nominal
`voltsToGround`. For ordinary new panels supply `systemVolts`, `currentKind` (AC or DC),
`energizedService`, `unitBasis` (SI or US) and, above 150 V to ground,
`facingCondition` (1, 2 or 3). Earlier requests omitting these required
fields now yield `missingEvidence`. For `replacementDepth` supply
`installedYear`, `installedMonth`, `existingLocation`, `conductorsAdequate`
or `conduitAdequate`, and `otherRequirementsMet`. See the
[electrical scope](Oregon/Building/README.md#applicability-and-units).

For `panelOpening` supply the ordinary equipment classification and
`energizedService`. For `personnelOpening` supply `ratedAmps`, `qualifyingDevices`,
`excludedDwelling`, `entranceAndEgress`, `unitBasis`, `distanceUm` and
`distanceErrorUm`. The measured angle and its uncertainty use thousandths of
a degree. See [opening evidence](Oregon/Building/README.md#door-opening-travel).

For the additional [electrical records](Oregon/Building/README.md#electrical-door-and-lighting-records)
select the applicable `doorSection` and supply `exitDevice`, or provide
`lightReview` for lighting checks. Use the exact fields of
[Device and Lighting](Oregon/Building/Electrical.lean). Lean derives the
comparison from these records. The four conditional checks refer to an
informational note in the electrical amendment. They require an independent
review of the applicable OSSC provision before yielding a decision.

For `panelWidth` and `panelHeight`, include `equipmentWidthUm`,
`equipmentHeightUm`, `surveyWidthUm`, `surveyHeightUm` and `surveyDepthUm`.
See [panel working spaces](Oregon/Building/README.md#panel-working-spaces).
Use `scopeConfirmed:false` only for confirmed inapplicability. Use null for
unknown facts. `exceptionsCleared:true` means no unresolved exception or
alternate method affects the comparison. The evidence reference should
identify the source of these assertions.

For a minimum, `conditionMet` requires the lower end of the measurement
interval to reach the limit. `conditionFailed` requires its upper end to be
strictly below the limit. A maximum reverses those comparisons. Other results
are `requiresReview`, `missingEvidence` and `inapplicable`. Scope and evidence
are checked before comparison. No outcome grants permission.

## Dates, definitions and historical sections

```jsonl
{"action":"term","term":"Tenant","citation":"ORS 90.100"}
{"action":"historicalSection","place":"county/deschutes","number":"18.04.010"}
{"action":"commencement","chapter":"Or Laws 2025 c.387","day":"2025-09-01"}
{"action":"facilityAmendment","day":"2025-09-01"}
```

`term` compares normalized quoted terms and returns possible definitions and
explicit cross-references. Filter by book or citation to narrow the edition.
`historicalSection` accepts an optional archive document key and returns
candidate text, catalogue date and location. In Lean use
`Metro.Historical.lookup (.county "deschutes") "18.04.010"`.
`commencement` checks a single printed chapter date and returns unknown
for flagged entries. Review all evidence, including later enactments and
section-specific timing. `facilityAmendment` explicitly flags the need to
establish coverage and check subsequent acts under
[2025 chapter 387](https://www.oregonlegislature.gov/bills_laws/lawsstatutes/2025orlaw0387.pdf).

## Authority and compatibility

```jsonl
{"action":"windows","a":{"citation":"A","earliest":1,"latest":7},"b":{"citation":"B","earliest":8,"latest":14}}
{"action":"rentControl","facts":{"localDwellingRentControl":true,"lowIncomeContract":false,"qualifyingConversion":false,"disasterLoss":true,"temporary":true,"supplyRestored":false}}
{"action":"asOf","day":"2026-05-01","versions":[{"rule":{"citation":"Example A","authority":"city","effect":"allow","firstDay":"2026-01-01","endExclusive":null,"applies":true,"exceptionApplies":false,"displacedBy":null,"precedenceChecked":true},"enacted":true,"grandfathered":false,"reliesOn":["Example B"]}]}
{"action":"dependent","day":"2026-05-01","version":{"rule":{"citation":"Example A","authority":"city","effect":"allow","firstDay":"2026-01-01","endExclusive":null,"applies":true,"exceptionApplies":false,"displacedBy":null,"precedenceChecked":true},"enacted":true,"grandfathered":false,"reliesOn":["Example B"]},"links":[{"citation":"Example B","relation":"delegation","satisfied":null}]}
```

[Authority](Oregon/Authority.lean) treats the windows as inclusive natural
numbers with the same units and origin. The incompatibility result uses
a Lean proof of no common value. Check for individually empty windows.
`rentControl` assumes the inputs represent the complete conditions in
[2025 ORS 91.225](https://www.oregonlegislature.gov/bills_laws/ors/ors091.html).
Use null for unknown facts. `asOf` evaluates supplied versions with
caller-asserted dependencies. `dependent` additionally requires explicit
support for each listed citation. Relations can be delegation, definition,
incorporation, interpretation or transition. The caller establishes which
sources apply. A related theorem name identifies a specific proved property
of the model. Only the conclusions within that property's assumptions follow.

## Portland site checks

```jsonl
{"action":"primaryUse","zone":"R5","category":"group","groupArea":3500}
{"action":"charging","units":5,"spaces":7,"equipped":6}
{"action":"division","zone":"R5","area":25000,"excluded":0,"lots":4,"eligible":true}
{"action":"site","live":true,"location":{"parcel":"R246103"},"confirmedPortlandZone":"R5","category":"household","proposal":{"zone":"R5","lotSqFt":5000,"units":3,"footprintSqFt":2250,"heightIn":360,"frontIn":120,"sideIn":60,"rearIn":60,"garageIn":null,"qualifyingFrontage":true}}
```

The [base checks](Portland/Title33/Uses.lean) use the supplied classification
and sitewide net group-living area in square feet. Use null for an unknown
or inapplicable group area. `charging` counts residential spaces with
qualifying conduit under [33.266](https://www.portland.gov/sites/default/files/code/266-parking_3.pdf).
`division` requires independent confirmation of single-zone, no-new-street
eligibility under [33.610 Table 610-1 column C](https://www.portland.gov/sites/default/files/code/610-rf-r2.5-lots.pdf).
Supply the union of excluded areas once, in square feet. Fractional density
results require review.

The live example deliberately pairs a downtown tax lot with hypothetical R5
facts to demonstrate a mismatch. `site` requires `siting.status` to be
`contained` and the mapped zone to match both `confirmedPortlandZone` and
`proposal.zone`. Otherwise it returns an empty `checks` list. For a match
it returns the use and development checks. Household proposals also receive
`infill` with the optional `facts` below. A mapped `z` triggers review even
when the caller reports no constraint. The site always requires legal review.
Check the effective map, legal lot boundaries and measured areas independently.
The tool never substitutes tax lot square footage for the proposed legal lot area.

### Portland infill

Run this example offline after `lake build`. The same `proposal` and `facts`
objects work with `site`.

```jsonl
{"action":"infill","proposal":{"zone":"R5","lotSqFt":5000,"units":3,"footprintSqFt":2250,"heightIn":360,"frontIn":120,"sideIn":60,"rearIn":60,"garageIn":null,"qualifyingFrontage":true},"facts":{"constrained":false,"floorAreaSqFt":3500,"dwellings":[{"stepFreeFromStreetOrParking":true,"riseIn":1,"runIn":8,"accessibleSinkAndToilet":true,"clearCircleIn":60,"qualifyingRectangles":false,"accessibleLivingSqFt":200,"narrowestDoorIn":34}]}}
```

[Lean](Portland/Title33/Infill.lean) returns `baseChecks` plus three separate
checks for the ordinary triplex or fourplex path in R20 through R2.5.
The example has a base floor area ratio of 0.7 and a 3,500 square foot
limit, returned as `baseFarTenths: 7` and `maxFloorAreaTenthsSqFt: 35000`.
The overall status remains `requiresLegalReview`.

* Under [33.418.040 B](https://www.portland.gov/sites/default/files/code/418-constrained_0.pdf),
  set `constrained` to true if any part of the legal lot is confirmed in the
  Constrained Sites overlay. This excludes the 33.110.265 E option only.
  Omit the field if unknown. Offline `mappedConstraint` can flag a map hit.
  A missing map hit cannot establish that the lot is clear.
* Under [33.110.210 and Table 110-4](https://www.portland.gov/sites/default/files/code/110-sd-zone_2.pdf),
  supply total dwelling units and counted floor area across all buildings.
  Check exclusions, bonus options and adjustments separately. The ordinary
  R10 and R20 maximum applies below 10,000 square feet. A null limit
  means the screen computed no cap.
* Under 33.110.265 E.3, each `dwellings` entry describes one unit. Use the
  steepest segment on a step-free route from the street lot line or on-site
  parking to the entrance. Supply absolute rise and positive horizontal run
  in inches. The bathroom must have a sink and toilet and either a clear
  60-inch circle or two unobstructed rectangles at least 36 by 60 inches at
  right angles. Count only a bathroom and living area on the entrance floor
  or reachable from that entrance by ramp, elevator or lift. Include all
  required doors, including the entrance, in the narrowest opening.
  Omit unassessed units. A partial list can establish a qualifying example.
  A negative result requires all units and known exemption facts.
* Optional exemption facts are `averageSlopeBps` (2,000 means 20%),
  `frontRiseIn` (rise from the highest street lot line elevation to the lowest
  grade at the front setback, strictly over 36 inches), and
  `residentialConversion` (conversion of an existing residential structure).
  Use whole measurements. Review fractional inputs separately.

## Municipal review

```jsonl
{"action":"municipalReview","place":"city/lebanon","citation":"2.13.010"}
{"action":"municipalReview","place":"city/aurora","citation":"16.02.010"}
```

Use these queries for recorded municipal and county gaps. They return preserved core locators, candidate texts grouped by edition, chapter links where available and the [review classification](supplements/locus/review/README.md). The response includes LOCUS attribution. The `not_indexed` result means the key is outside this particular missing-body index. It says nothing about whether a law exists. Existing `lookup` results remain unchanged.

In a downstream Lean project with the full dependency, use the separate import below. This import embeds [CC BY-NC 4.0 data](LICENSING.md).

```lean
import MunicipalReview

#eval (MunicipalReview.lookup (.city "lebanon") "2.13.010").map
  (·.map fun e => (e.evidence.status, e.secondary.size))
```

## Lebanon interpretation decisions

```jsonl
{"action":"lebanonStanding","facts":{"formal":true,"propertySpecific":true,"applicant":false,"writtenNoticeRequest":false,"subjectOwner":false,"nearbyRollOwner":true,"otherNoticeEntitlement":false}}
```

The [Lean check](Metro/Lebanon.lean) models the mailing area for the initial decision and standing to appeal a formal code interpretation under the [city's November 2025 chapter 16.25, printed pages 1–2](https://www.lebanonoregon.gov/DocumentCenter/View/209/Chapter-1625-Code-Interpretations-PDF#page=3). Verify that edition and any later changes. Use `formal:false` for a use-type interpretation excluded by 16.25.010. Results are null outside scope or when a decisive fact is missing.

* Set `applicant` for the applicant and `writtenNoticeRequest` for a written request for notification of formal interpretations. Check authorized representation and other bases for entitlement separately in `otherNoticeEntitlement`. Set it to false only when ruled out.
* `subjectOwner` means owner of record. `nearbyRollOwner` requires ownership on the most recent assessment roll of a property within the prescribed 250-foot area. Establish that fact independently, including boundary questions. An address alone does not identify a person with standing.
* `mailNearbyOwnersAndAddresses` addresses only the nearby mailing requirement. Other recipients, notice contents, affidavits, appeal steps and deadlines require separate review. A negative result for nearby mail does not eliminate those requirements.

## Local coverage and municipal PDFs

```jsonl
{"action":"jurisdiction","place":"city/ashland"}
{"action":"lookup","place":"city/ashland","citation":"1.04.010"}
{"action":"lookup","place":"city/ukiah","citation":"11.20","book":"CitySupplement/ukiah"}
{"action":"jurisdiction","place":"city/irrigon"}
{"action":"jurisdiction","place":"county/benton"}
{"action":"lookup","place":"city/irrigon","book":"CityIrrigon","citation":"Title 10"}
{"action":"publicationSection","place":"city/irrigon","number":"10-2A-1"}
{"action":"publicationSection","place":"city/adams","number":"1.2.100"}
```

`jurisdiction` returns current `coverage`, the original [coreCoverage](audit/jurisdictions.csv)
and local map labels. For cities, `cityCode` identifies the [book and scope](audit/city-code-coverage.csv).
Counts are CSV strings. For supplemental cities, `coverage.review` reports the
collection scope. A zero core missing-body count does not imply full coverage.

Supplemental `lookup` results with text include `provenance` with the source
document, extraction kind and zero-based character offsets (end exclusive).
A section can occur in multiple documents. Keep the book, source and document
identifier with each result. See [the 100-city review](audit/expansion.md) for
candidate extraction limits and [lookup examples](tools/expansion-examples.csv).

`publicationSection` searches PDF heading candidates in a single place.
Filter by `document` to narrow results. The returned text includes offsets,
the extraction method, source kind and publisher link. Verify page breaks,
tables, OCR and later amendments. In Lean use
`Metro.Publications.lookup (.city "irrigon") "10-2A-1"`.
The [title review](audit/irrigon-titles.csv) records missing material and PDF warnings.

## Oregon county parcels

```jsonl
{"action":"parcelCounties","live":true}
{"action":"oregonParcel","longitude":-123.262,"latitude":44.564,"live":true}
```

`parcelCounties` requests the distinct county names currently visible in
the [OWRD public tax-lot service](https://gis.wrd.state.or.us/server/rest/services/tax/Tax_Lots_Public_View_WGS84/FeatureServer/2).
`oregonParcel` sends a WGS84 point to that service. Only a unique lot with
an identifier and polygon proceeds to the Oregon and Metro zoning services.
The query requests county, tax-lot identifiers and map dates only. It returns
geometry for review. Retain the participating counties' attribution and
check their data terms before reuse. A map date describes the GIS record.
It cannot establish a law's effective date. The response preserves
`no_lot_reported`, `ambiguous`, `incomplete_lot` and `unavailable` separately.
`jurisdictionLeads` provides possible lookup scopes. Intersections may include
adjacent zones. This action makes no automatic Portland or permit decision.

## Authority and constraints

```jsonl
{"action":"authorityReview","day":"2026-01-01","versions":[{"rule":{"citation":"Example A","authority":"example city","effect":"allow","firstDay":"2025-01-01","endExclusive":null,"applies":true,"exceptionApplies":false,"displacedBy":null,"precedenceChecked":true},"enacted":true,"grandfathered":false,"reliesOn":["Example B"]}],"evidence":[{"subject":"Example A","link":{"relation":"delegation","citation":"Example B","satisfied":true}}]}
{"action":"constraintSet","base":[{"citation":"A","earliest":3,"latest":7},{"citation":"B","earliest":6,"latest":10}],"exception":[{"citation":"C","earliest":8,"latest":9}]}
```

[Assessment](Oregon/Assessment.lean) uses the same versions and day as
`asOf`. Supply all rules for one fact pattern. Each declared dependency
needs evidence scoped to its subject. Allowed relations are `delegation`,
`incorporation`, `interpretation`, `definition` and `transition`.
External evidence is a caller assertion. Dependencies on other supplied
versions require an active version. `displacedBy` requires a unique active
controller in the input. Missing evidence, overlapping versions, cycles and
disputed facts appear in `issues` and block favorable results. A conflict
between active rules remains visible. Review the relationship itself
independently.

`constraintSet` requires at least one inclusive nonnegative integer window
in `base`. Supply an empty `exception` array for an ordinary conjunction.
All conditions must describe the same quantity in the same unit and have
the same origin. The result distinguishes `incompatible_base`,
`unreachable_exception` and `feasible`. Lean proves the reported witness
test is equivalent to existence of a common value. The example has a feasible
base and an unreachable exception.

## Statute timelines and citation review

Rebuild the local index with `python tools/index_law.py` after upgrading.
Index version 3 adds the supplemental city books to the v0.6.0 core and its
audit evidence. The `snapshot` action still describes the published core release.

```jsonl
{"action":"timeline","citation":"ORS 90.600","day":"2025-08-31"}
{"action":"timeline","citation":"ORS 21.210"}
{"action":"citationReview","book":"AdministrativeRules","target":"OAR 105-010-0000","limit":10}
```

`timeline` joins explicit amendment and repeal observations to printed chapter
dates and other date clauses. Supplying `day` labels observations before or
after a chapter date. Undated and flagged changes stay unknown. The action
does not reconstruct the exact text in force. `notes` contains ORS history
observations. `numbering` follows printed former-number and renumbering
links, stopping at branches, repeated nodes or possible number reuse.

`citationReview` pages through core unmatched occurrences, grouped by
target and optionally filtered by source book. Always supply `book` for
local numbers. The response includes related diagnostic findings and
available numbering or OAR edition leads. For a local source book, each
`publicationLeads` entry identifies a [municipal PDF range](audit/publication-leads.csv)
by place, document and number. `exact_number` preserves the printed target.
`possible_parent` drops one trailing capital letter on a hyphenated number.
Check the subsection and the edition separately. `unmatchedRow` and `amendmentRow`
are one-based data records in their respective CSV files, excluding the
header. Embedded line breaks do not start a new record. Keep LOCUS leads in
the [separate supplemental review](supplements/locus/review/README.md).

## City identity

A `jurisdiction` request for a city returns `cityIdentity` with its Oregon
state profile, GNIS, Census GEOID, book, scope and evidence category.
County responses use `null`. The [identity report](audit/city-identity.md)
explains the distinction between city registration and source coverage.
For example, Cove and Shady Cove have separate collections.

```jsonl
{"action":"jurisdiction","place":"city/cove"}
{"action":"lookup","place":"city/cove","citation":"Charter 2020"}
{"action":"lookup","place":"city/shady-cove","citation":"10.01"}
```

## Recovered municipal text

Rebuild the local index after upgrading. A lookup can return the old
`missing_body` entry and a separate transcription of the publisher's page.
Use the jurisdiction and `provenance.document` to distinguish repeated numbers.

```jsonl
{"action":"jurisdiction","place":"city/hillsboro"}
{"action":"lookup","place":"city/hillsboro","citation":"2.04.010"}
```

`recovery` on the jurisdiction gives the supplemental totals.
`publisher_match` has the earlier normalized body hash, document ID and heading.
`publisher_capture` has a matching ID and heading with a newly measured hash.
The `provenance.capturedOn` date records the UTC day of observation.
A `publisher_article` has a separately pinned publisher heading and hash.
Eugene § 4.990 supplies the labels in the [penalty crosswalk](audit/eugene-penalties.csv).
The `records` field includes context articles. Use `filled_gaps` to measure
the recovery of missing bodies. These matches leave the governing edition open. See the [review notes](audit/followup.md).

## Citation triage

```jsonl
{"action":"citationTriage","dataset":"core","book_or_place":"CityAurora","route":"publisher_body","limit":5}
{"action":"citationTriage","dataset":"variants","route":"numbering_text_candidate","limit":2}
{"action":"citationTriage","dataset":"unmatched","book_or_place":"Mount Angel","target":"92.06"}
```

Use at least one exact filter from `book_or_place`, `target`, `route` and
`fingerprint`. The [route counts](audit/triage-summary.csv) enumerate available
values. Pagination uses `limit` from 1 to 200, `offset` and `nextOffset`.
Each item includes the original CSV record. The one-based `source_row` counts
data records excluding the header, including skipped records in `variants`.
The fingerprint covers the original row, so identical rows can share one.

| Dataset | Input |
| --- | --- |
| `core` | [Unmatched and upstream findings](audit/unmatched.csv) |
| `variants` | Historical markers and multiple records in [review.csv](audit/review.csv) |
| `unmatched`, `ambiguous` | [Expansion misses](audit/expansion-unmatched.csv) and [multiple candidates](audit/expansion-ambiguous.csv) |
| `locus` | [Separate LOCUS review](supplements/locus/unmatched.csv), subject to its own terms |

A candidate cannot establish what the drafter intended. For the new municipal
books see [recovered citation review](audit/recovered-citations.csv) and
[unmatched occurrences](audit/recovered-unmatched.csv). The offset in those
two files starts at the first character of the printed number, counting from
zero in the recovered text.

## Printed ORS alternatives

```jsonl
{"action":"printVersion","citation":"ORS 105.136","day":"2027-09-28"}
```

The [2025 edition index](audit/ors-print-versions.csv) covers 262 ORS
sections. `selected` is the printed record, including any notes. Check
`history`, `laterChanges` when present and the warning. A missing transition
or a day before January 1, 2026 gives `selected: null`. Boundaries include
the start day and exclude the end day. Blank bounds indicate an open end
within that review window. `check_later_legislation` flags post-2025
session evidence. No result consolidates subsequent law or resolves facts
that condition operation. Compare [ORS chapter 105](https://www.oregonlegislature.gov/bills_laws/ors/ors105.html).

Lean callers can use `Oregon.Printed.lookup "ORS 105.136" 740252` with a
Gregorian day ordinal, where January 1 of year 1 is day 1. This returns
only the edition alternative. Consult the timeline separately.

## Rental and permit checks

```jsonl
{"action":"lateFee","facts":{"covered":true,"unpaidThroughDayFour":true,"agreementComplete":true,"method":"daily","proposedCents":600,"marketFlatCents":10000,"periodicRentCents":100000,"eligibleDays":6,"alreadyChargedFlat":false}}
{"action":"nonpaymentNotice","facts":{"covered":true,"weekly":false,"rentalDay":8,"noticePeriod":10,"unit":"days","writtenWithRequiredContents":true,"unpaidRent":true,"assistanceNotice":true}}
{"action":"permitClock","facts":{"ordinaryCityClockConfirmed":true,"expeditedDivision":true,"qualifyingAffordable":true,"approvedExtensionDays":0,"elapsedDays":63}}
```

These [Lean checks](Oregon/Applications.lean) assume the caller has verified
the 2025 printed version, coverage and applicable exceptions. Use `null`
for unknown optional facts. The first two examples return
`conditionallyPermitted` for the modeled prerequisites. The third returns
`last_day`. A linked theorem concerns only its stated property.

* `lateFee` screens one method under [ORS 90.260](https://www.oregonlegislature.gov/bills_laws/ors/ors090.html).
  Use integer cents and one rental period. Count eligible delinquent days
  starting with day five, through payment or the end of that period. The
  caller checks the period length, agreed charge, due date and market evidence.
  `flat` tests a one-time amount, `daily` a per-day amount and `fiveDay`
  a cumulative amount. More than 27 eligible days requires review.
* `nonpaymentNotice` screens [ORS 90.260, 90.394 and 90.395](https://www.oregonlegislature.gov/bills_laws/ors/ors090.html).
  Count the due date as day one. Use `hours` for week-to-week and `days`
  otherwise. Check service time, payment, relief and defenses independently.
  The result cannot authorize termination or eviction.
* `permitClock` screens the ordinary city final-action period in
  [ORS 227.178](https://www.oregonlegislature.gov/bills_laws/ors/ors227.html).
  Supply elapsed days from deemed completeness and the total of independently
  checked written extensions. Verify eligibility, special procedures, mediation,
  calendar rules and any restart before use. The result does not decide a permit.

## Fuller Road connections

The [Lean model](Metro/FullerRoad.lean) checks selected conditions under
[Clackamas County ZDO 1005.09(F)(2)](https://www.clackamas.us/planning/zdo1005).
Confirm the applicable edition, site, Map 1005-1 and sector independently.
Use whole inches, including the curb-to-curb distance between streets
(including Type E connections). For spacing, consider the closest adjacent
street intersection, existing or planned. The alignment input means the
connection aligns where possible or alignment is infeasible.

```jsonl
{"action":"fullerRoad","facts":{"applicableEditionAndLocation":true,"sectorOneOrTwo":false,"curbToCurbInches":5401,"crossSection":"D","nearestIntersectionInches":1200,"alignmentSatisfiedOrInfeasible":true}}
```

This returns `listed_checks_met`. The trigger is strictly over 450 feet.
Type D streets or Type E pedestrian and bicycle connections qualify for the
cross-section test. Exactly 100 feet passes the spacing check. Supply `null`
for unknown facts. Sectors 1 and 2 require separate review under (F)(3).
A null `connectionRequiredUnderF2` leaves the requirement undecided. Check
mapped streets, frontage, design and all other standards separately.
