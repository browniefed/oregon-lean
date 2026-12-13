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

The builder verifies the chunk hashes, then atomically replaces a local index
of about 1 GB in the ignored download cache. Rebuild after a checkout or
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

## Live map evidence

```jsonl
{"action":"parcel","address":"1120 SW 5TH AVE","city":"Portland","live":true}
{"action":"parcel","parcel":"R246103","live":true}
{"action":"point","longitude":-123.0868,"latitude":44.0521,"live":true}
```

A parcel request sends the supplied address or identifier to PortlandMaps.
It requires one exact result after whitespace and case normalization.
`PROPERTYID`, `STATE_ID` and `TLID` are supported. The resulting polygon or the
supplied WGS84 point goes to the listed public GIS services. No ownership or
financial fields are requested. The statewide layer supports points across
Oregon. Portland parcel, hazard, landmark and regional layers have smaller
extents. Responses distinguish a failed request from no reported intersection.
A parcel can touch an adjacent zone. Use `chapterLeads` as lookup arguments
with `action` set to `lookup`. The crosswalk covers selected Portland zones
and overlays only. Verify boundaries, effective maps and site conditions.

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
