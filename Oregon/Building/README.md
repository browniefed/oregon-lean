# Oregon building codes and IFC review

## Plan and status

The pilot screens individual conditions using measurements and reviewed records. It does not decide whether a
building complies. [Lean](Checks.lean) evaluates the supplied facts. A model or
an AI assistant can propose inputs, but review is needed for the applicable
edition, exceptions, completeness of an export and meaning of geometry.

| Stage | Delivered | Next evidence needed |
| --- | --- | --- |
| 1. Sources | [Register](../../audit/building-checks.csv) with edition, locator, source hash and review status. The existing BuildingStandards book has 14 records, including amendments and errata. | Compare each interpretation with a second reader's copy. Record edition, printing, page, date, reviewer and unresolved branches before marking reviewed. |
| 2. Rules | 1210 experimental rule selectors, interval proof and [batch API](../../API.md#building-checks). | Add the next branches listed in the register with boundary and counterexample tests. |
| 3. IFC | Equipment depth, parking width and straight path widths from IFC4 rectangular extrusions, [pipe supports](#mechanical-pipe-supports) on straight circular sweeps, plus documented floor illuminance, roof layer quantities, design gravity loads and declared energy schedules. | Verify a coordinated real export against independently measured clearances. |
| 4. Expansion | [StructLean reference graph](../../vendor/structlean/OREGON.md) and [IFC examples for each registered check](#ifc-examples-by-rule). | Validate openings, mapped geometry, federation and coordinates before adding BCF viewpoints. |

The plan reviews by Claude Fable 5.2 and Gemini Neon led to separate source,
decision and IFC tests. Both highlighted the edition and geometry risks. The
reviews covered the design only. No implementation or interpretation has been
independently approved.

## Finding provisions and source gaps

See the [offline source checklist](SOURCES.md) for the files needed next.
Use the [edition inventory](../../audit/building-editions.csv) and the
`buildingInventory` action in the [API](../../API.md#building-checks).
The December 28, 2026 inventory references the checked-in October OAR
snapshot, ORS 447 and BCD/OSFM documents. Search by provision prefix to
locate candidate amendments. This is a partial index of headings and
amendment rows. Table 1-E can refer to a provision in the body of another
row and repeats Article 100 for separate definitions. Always read the
original document with its change markings.

To see source gaps alongside the number of tested rules in each edition,
run the following from the repository root.

```sh
PYTHONPATH=tools python3 - <<'PY'
from building_inventory import inventory

data = inventory({})
for book in data["editions"]:
    area, edition = book["discipline"], book["edition"]
    counts = data["coverageByEdition"][area][edition]
    print(area, edition, counts["experimentalRules"], counts["ifcBothOutcomes"], book["gap"], sep=" | ")
PY
```

The first count is the number of experimental checks. The second counts
checks with synthetic IFC examples for both outcomes. An edition with no
checks remains visible even if other books cover the same discipline.

For `discipline: manufactured`, the [page index](../../audit/manufactured-oregon.csv)
covers 364 headings and captions in the [2010 installation code](https://www.oregon.gov/bcd/codes-stand/Documents/md-2010omdisc-codebook.pdf)
and 62 in [chapter 10 of the 2002 park code](https://www.oregon.gov/bcd/codes-stand/Documents/md-2002-mdparks-code.pdf#page=282).
The [park program](https://www.oregon.gov/bcd/codes-stand/pages/parks.aspx)
limits this older source to applicable park work. Verify the April 2005
amendments and separate utility and installation permits. Use the returned
source and kind alongside the identifier. Both books have a section 10-2.
The installation book prints 8-3-2 and skips 8-2.2. The index keeps those
choices and excludes administrative inserts, appendix references, unnumbered
lists and park drawing sheets. Run `python tools/manufactured_locators.py`
with PyMuPDF and the local source cache to verify both PDFs and regenerate
the page list in memory.

The [NEC working-space inventory](../../audit/nec-2026-working-space.csv)
covers selected topics from the [local review](SOURCES.md#nec-verification).
Search for `110.26` to see these alongside Oregon amendment locators.
Each NEC entry reports a starting PDF ordinal, printed page, source hash,
related experimental checks and the outstanding work. Multiple entries
can share a citation. A partial check never closes the entire section.
Follow the source through any page breaks and read both amendment and
base-code references.

The [fire](../../audit/ofc-2025-sample.csv) and
[structural](../../audit/ossc-2025-occupancy.csv) sample inventories include
the numbered headings on the six available pages of each publisher sample.
Some sections have separate entries for an item or continuation page.
Use the page and section together. A review row marks work outside the
listed checks. The samples omit the rest of each book and do not establish
the completeness of any chapter. The inventory checks links against each
sample digest and page. With the two PDFs in the optional source cache,
`PYTHONPATH=tools python -m unittest test_building_samples` also compares
the indexed headings to the PDFs locally.

The [mechanical inventory](../../audit/omsc-2025-access.csv) covers the
numbered provisions, figure and table located on printed pages 29–34 of the
[2025 Oregon sample](https://shop.iccsafe.org/media/wysiwyg/material/5130L25-Sample.pdf).
It stops within §306.4. Check continuations, separate cross-references,
exceptions and the adopted full edition. Search for `30`, `Figure` or `Table` in the
mechanical discipline to find both executable dimensions and outstanding
review items. For residential codes the index includes headings in the
2026 Chapter 1 change document and selected 2023 amendments and errata.
An identifier may be reserved, deleted or amended. Always consult the
original change marks. Fire entries from OSFM 6-2025 locate administrative
rule changes only. Search for `837-040-` within the fire discipline.

The [OPSC identifier list](../../audit/opsc-2026-identifiers.txt) records
numbered entries from the [2026 reader's contents](https://epubs.iapmo.org/2026/OPSC/)
in order, without chapter prose. Check the identifiers against the printed
code before relying on the index. The appendix labels follow OAR 918-750-0110.
A local election requires its own evidence. The list includes entries outside
the statewide adoption and may omit tables, exceptions and unnumbered items.
No percentage of completed provisions can yet be computed.

### Residential amendment locations

The [2023 locator index](../../audit/orsc-2023-summary.csv) includes
1,183 entries from the [state adoption summary](https://www.oregon.gov/bcd/codes-stand/Documents/23orsc-summaryofamendments.pdf).
Search `buildingInventory` under `residential` with a prefix such as
`M1305` for appliance access or `G2421` for fuel gas. A `paired` row
records the adjacent identifier under `related`. Search either number
and inspect the printed changes to establish which applies.

The snapshot includes chapter and appendix headings, repeated headings
and marked table continuations. Page numbers are PDF ordinals. The file
has 206 pages despite some printed footers indicating 205. A heading
can describe deleted, reserved or unadopted material. The parser skips
editorial callouts, body references and unnumbered changes. Check the
integrated text, later amendments and permit edition before relying on
a provision. A selected measure can have separate summary and errata
entries with different checks.

Reproduce the snapshot locally with
`python tools/orsc_summary_locators.py path/to/23orsc-summaryofamendments.pdf`.
The inventory itself works offline without a PDF reader.

### Plumbing change-summary locations

The [change page index](../../audit/opsc-2026-change-pages.csv) records
numbered headings and UPC references in the [BCD change summary](https://www.oregon.gov/bcd/codes-stand/Documents/26opsc-change-summary.pdf).
Blue, red, purple and plain refer only to the number's color. Both numbers
in a renumbered pair are searchable, even where their order changes. Range
endpoints are recorded separately. The layout-based parser omits prose,
tables, unnumbered topics and some wrapped or differently styled headings.
A plain heading can introduce a deletion. Check the printed markings.

Of 567 distinct heading numbers after excluding red tokens and UPC
references, 553 occur in the reader's contents. The [remaining 14](../../audit/opsc-2026-heading-review.csv)
have page-specific notes. Verify §1317.1.3 on page 66 against the integrated
body. Chapter 15 includes inconsistent numbers next to deletion notices.
The change summary itself is partial. For adoption use the
[plumbing rule](https://secure.sos.state.or.us/oard/viewSingleRule.action?ruleVrsnRsn=340102)
in the edition inventory. The summary's first page points to the residential
rule. Neither the number of matches nor a missing entry measures compliance.

With the PDF saved locally, verify the snapshot using the pinned PyMuPDF
in the standard tools environment. The verifier checks the source hash and
compares generated bytes. It needs no network access.

```sh
.venv/bin/python tools/opsc_locators.py .sources/oregon-building-2026/26opsc-change-summary.pdf
```

## Reproduce the pilot

Run from the checkout root. The examples need no SQLite index. For a focused
build on a fresh checkout with the pinned Lean toolchain, run

```sh
lake build Oregon.Building.Checks Oregon.Building.StructLean Oregon.Applications Oregon.Assessment Metro.Lebanon Metro.FullerRoad Oregon.Rent Oregon.Authority Portland.Title33.Uses Portland.Title33.Infill
python3 tools/law.py '{"action":"structLean"}'
python3 tools/law.py "$(cat tools/fixtures/building/facts.json)"
python3.12 -m venv dist/ifc-env
dist/ifc-env/bin/python -m pip install -r tools/requirements-ifc.txt
dist/ifc-env/bin/python tools/building_ifc.py tools/fixtures/building/service.ifc tools/fixtures/building/service.json
dist/ifc-env/bin/python -m unittest discover -s tools -p 'test_building.py' -v
dist/ifc-env/bin/python -m unittest discover -s tools -p 'test_*ifc*.py' -v
dist/ifc-env/bin/python -m unittest discover -s tools -p 'test_survey_context.py' -v
dist/ifc-env/bin/python -m unittest discover -s tools -p 'test_*shower*.py' -v
```

After installation these checks run offline. For optional IFC4 schema
validation install `pytest` in the IFC environment and run
`dist/ifc-env/bin/python -m ifcopenshell.validate --rules tools/fixtures/building/*.ifc`.
Inspect all reported violations. Schema validation cannot establish that
the export contains the building's actual obstructions.

### IFC examples by rule

To find an example and its source records directly from the rule name, run

```sh
python3 tools/law.py '{"action":"buildingInventory","rule":"adaBasinHeight"}'
```

The `ifcExamples` list includes stored and generated file pairs with the
outcomes observed for that rule. The [subject index](../../audit/building-ifc-subjects.csv)
gives the IFC classes, direct predefined types, occurrence property sets
and quantity sets observed on those subjects. The manifest groups cover
the whole file. For example, `adaRollInSize` can use the `rollinGeometry`
survey with bare shower receptors or `accessibleShowerReviews` with the
`OregonAccessibleShower` property set. Other objects and review evidence
may be needed. Consult the adapter and fixture for the exact inputs.
A single model may cover multiple fixtures.

The [IFC audit](../../audit/building-ifc.csv) maps every experimental
rule to synthetic model reviews. Each column after the rule lists the
manifests that produced that outcome. A manifest can appear in multiple
columns if different subjects produced different results. The audit covers
202 stored models with 215 manifests and 120 generated models. Each of the
1210 rules reaches at least one `conditionMet` or `conditionFailed`
decision in Lean. Every check also has an example with the opposite
decision except `gravityLoad`, `liftPowerOpening`, `accessAffected`,
`accessElevatorRequired` and `osscAssemblyPrimary`. For these triggers,
the contrary examples require review. See `gravity_never_failed` in
[Checks](Checks.lean), `opening_never_failed` in [LiftPower](LiftPower.lean),
`failed_presence` in [AccessScope](AccessScope.lean) and
`assembly_never_failed` in [StructuralErrata](StructuralErrata.lean).
Some examples rely on inspection records, product
ratings and reviewer assertions. This audit measures execution of the
registered rules. It cannot measure the percentage of each code covered,
the correctness of a legal interpretation or real model quality.

Use the [fixture directory](../../tools/fixtures/building) for names
without a prefix. The filename before the first dot identifies the model.
For example, pair `electrical.high-voltage.json` with `electrical.ifc`.
For names under `extra/`, generate the additional model and manifest
pairs in a new directory. The generator works on synthetic models in
memory and leaves the checked-in examples alone.

```sh
dist/ifc-env/bin/python tools/building_examples.py dist/extra
dist/ifc-env/bin/python tools/building_ifc.py dist/extra/curbless-test.ifc dist/extra/curbless-test.json --qualitative
dist/ifc-env/bin/python tools/building_coverage.py > dist/building-ifc.csv
diff -u audit/building-ifc.csv dist/building-ifc.csv
dist/ifc-env/bin/python tools/building_coverage.py --subjects > dist/building-ifc-subjects.csv
diff -u audit/building-ifc-subjects.csv dist/building-ifc-subjects.csv
```

The [audit tool](../../tools/building_coverage.py) generates the extra
models in a temporary directory automatically. The IFC suite compares the
results with both checked-in CSVs and rejects any rule that only returns
inapplicable, missing evidence or review. When adding a rule, include an
IFC example, inspect the diff and update the audit. Retain independent
boundary tests for missing evidence, uncertainty and exceptions.

The same batch exercises both public exports. It checks each item against
its Lean verdict, requires a source, citation, scope and explanation, and
requires a next step for every outcome other than a met condition. It
also checks for fixture product IDs, private markers and long subject or
evidence strings. This regression test covers the synthetic examples.
Review exports from real projects for identifying information before
sharing them.

### Service clearance example

The [fixture](../../tools/fixtures/building/service.ifc)
contains EP-03, a rotated AHU-01 and duct D-104. The duct limits the panel
strip to 800,000 µm. The HVAC strip is clear to the 2,000,000 µm probe limit.
Expect `conditionFailed` and `conditionMet` respectively. Moving the duct to the
other face reverses the findings. The [standalone facts](../../tools/fixtures/building/facts.json)
exercise the same decisions without installing IfcOpenShell.

## Sharing findings without sharing the source book

Keep three outputs separate.

1. **Private evidence** includes permitted local source material, reviewer
   notes, IFC files, assumptions, model IDs and survey reports. The default
   IFC command and `building` API return detailed evidence for internal use.
2. **The executable check** uses independently written predicates, units,
   constants, exception gates and tests. Record the edition, section,
   source hash and interpretation gaps. Keep scans, OCR, diagrams, publisher
   examples and reproductions of tables out of rule code and messages.
3. **The findings export** contains the selected result, edition, citation,
   source link, scope, exclusions, explanation and suggested next step.
   A failed condition can rule out an exception without establishing a
   violation. For example, a heavy roof layer may need another structural
   analysis. Read `checkScope` and `outsideCheck` before acting on a finding.
   Both exports run locally from the evidence and compiled rules. They
   need no publisher text or language model at runtime.

| Audience | IFC option | JSON action | Content |
| --- | --- | --- | --- |
| Recipient reviewing an issue | `--qualitative` | `buildingNotice` | Outcome, scope, exclusions, citation, source link, reason and next step |
| Designer sizing a correction | `--findings-only` | `buildingReport` | Also includes applicable values, measurements and targets where supported |
| Internal reviewer | Default | `building` | Detailed facts and assumptions. The IFC command also retains the evidence trace |

For the first option, run this example.

```sh
dist/ifc-env/bin/python tools/building_ifc.py tools/fixtures/building/service.ifc tools/fixtures/building/service.json --qualitative
```

The panel fails the working-depth check under 2026 OESC §110.26(A)(1).
The notice explains that the space is too shallow and suggests relocating
the obstruction or panel and checking the full volume again. It omits
dimensions, rule limits and correction amounts. It names other working-space
issues left open. A reviewer can look up the controlling table using the
citation. The notice is built from selected fields and original messages
for each check. It never reads the submitted facts to compose the message.
Missing evidence or uncertainty produces a request for review without
prescribing a change to the building.

For the numerical report, run the same example with the other option.

```sh
dist/ifc-env/bin/python tools/building_ifc.py tools/fixtures/building/service.ifc tools/fixtures/building/service.json --findings-only
```

For example, the first item reports 800 ± 1 mm of front clearance against
914.4 mm on the US customary basis, under 2026 OESC §110.26(A)(1). Moving
the obstruction to achieve 915.4 mm of measured clearance would satisfy
this numerical comparison if uncertainty stays at 1 mm. Confirm the new
layout against the other requirements. The geometry calculation, scope,
source interpretation and suggestions are outside the proof.

Both exports use one-based item numbers in the private review's order.
Keep the matching private run and exact model version. Measurements and
the pattern of findings can still be sensitive. Review before sharing.
Neither the detailed API nor the inventory is an access-controlled public
endpoint. A separate service should expose only the intended action and
restrict queries and logging. Repeated probes can reveal numerical rules.

For a customer-facing deployment, keep the detailed evaluator and corpus
private. For qualitative notices, expose only `buildingNotice` through a
dedicated endpoint. Set the action on the server, map
validation errors to fixed messages, and limit repeated queries. The wider
repository includes source publications under [separate terms](../../LICENSING.md).
Publishing the full Lean source also reveals the encoded conditions and
constants. Review the combined set of rules and outputs for each edition.

An original implementation and a limited report reduce exposure. They do
not establish blanket permission to process, publish or commercialize a
standard. Check [source permissions](SOURCES.md#restricted-sources) for
each edition and review cumulative disclosures before release.

## Applicability and units

Confirm the entire scope of the selected row, including its jurisdiction,
edition and measurement basis. Record project dates and the document supporting
edition selection in the evidence reference. Leave the scope unknown during
unresolved transitions. The project date is never inferred from today's date.
Check local authority, approved modifications and alternate methods separately.

* **Electrical.** [OAR 918-305-0100](https://secure.sos.state.or.us/oard/viewSingleRule.action?ruleVrsnRsn=340106)
  adopts the 2026 edition effective October 1, 2026. Check the earlier plan
  review request or permit application and any election of the current code
  under [918-305-0020](https://secure.sos.state.or.us/oard/viewSingleRule.action?ruleVrsnRsn=227589).
  Use `panelDepth` for the front of a new enclosed panel. Document whether
  service, examination, adjustment or maintenance is likely while energized
  (`energizedService`). Use nominal `systemVolts` and `currentKind` to check
  the Part II range (through 1,000 V AC or 1,500 V DC). Separately supply
  nominal `voltsToGround` under Article 100. Use whole volts only and refer
  fractional or uncertain classifications to review. Above 150 V to ground
  document the `facingCondition` in Table 110.26(A)(1). Consider effective
  insulation, grounded surfaces including masonry, and opposing equipment
  even when enclosed. Never derive this condition from a wall class alone.
  Resolve written permissions, rear access and existing-building replacements
  separately. See [the private edition record](SOURCES.md#nec-verification).
* **Printed dimensions.** Per §90.9 select `unitBasis` as `SI` or `US`.
  The IFC export unit cannot determine this choice. For example, 900 mm
  meets the printed SI minimum for the first voltage range. The corresponding
  customary check requires 914,400 µm. A negative result is specific to
  the selected comparison. It cannot rule out satisfaction on the other basis.
* **Oregon electrical amendments.** [Table 1-E, p. 7](https://www.oregon.gov/bcd/codes-stand/Documents/26oesc-table1-E.pdf#page=7)
  gives a separate service replacement exception in §230.70(A). Select
  `rule: "replacementDepth"` explicitly in the equipment entry for replacement
  of an existing service panel at its retained location. The IFC profile accepts
  distribution boards only. The facts API can also screen a meter base.
  Supply the original installation year and month, confirm the location is
  unchanged and document adequate conductor ampacity or conduit capacity for
  suitable new conductors. `otherRequirementsMet` requires separate verification
  of remaining §§110.26 and 240.24 obligations, including any applicable relief.
  Only the depth interpretation of the 30-inch provision is tested, for
  installations before July 1978 at 0–150 V to ground. An inapplicable
  exception leaves the underlying obligations unresolved.
  Route elevator equipment (§620.6) to separate review. Personnel doors and lighting in
  §110.26(C)(3) and (D) and related references in §§110.31(A)(4),
  110.33(A)(3), 450.43(C), 480.10(E) and 646.41 are outside this depth test.
* **Mechanical.** [OAR 918-440-0010](https://secure.sos.state.or.us/oard/viewSingleRule.action?ruleVrsnRsn=328094)
  allowed 2022 and 2025 editions from October 1, 2025 through March 31, 2026.
  Selected conditions in [2025 OMSC §§306.1–306.4](https://shop.iccsafe.org/media/wysiwyg/material/5130L25-Sample.pdf#page=6)
  are modeled. Confirm a commercial appliance outside residential-code scope,
  the control side and a level surface. The depth is 762,000 µm. Independently
  verify access for removal, listing, manufacturer and location rules.
* **Other disciplines.** See the register and the returned scope for the
  specific path, stall, road, office or roof branch. Separate fire profiles cover
  the Yamhill form and selected Portland amendments. The roofing result concerns just the
  weight limit of one exception. Exceeding it does not establish a violation.

## Evidence contract for the IFC adapter

Use [the sample manifest](../../tools/fixtures/building/service.json) as the
schema 1 template. Supply the SHA-256 of the exact IFC bytes and GlobalIds from
that file. Confirm every listed discipline is accounted for in a single
coordinated export, including disciplines with no objects in the surveyed area.
Multiple separate models are unsupported. An empty file, unknown ID or hash
mismatch is an input error. Unsupported physical geometry blocks all obstruction-dependent checks.
IfcSpace volumes describe regions and never act as physical obstructions.

* Automatically selected subjects are IfcElectricDistributionBoard and IfcUnitaryEquipment.
  Account for every physical obstruction as an IfcElement. Use one model
  context with an identity world frame and metre or millimetre SI length units.
  Each body must be one vertical rectangular extrusion with a centered profile,
  a local placement and upright quarter-turn rotations. Nested placements work.
  Openings, mapped objects, tapered or curved bodies and meshes require review.
* Explicitly identify the control or enclosure face as +Y or -Y in the **solid**
  frame. The adapter measures a strip covering the face's full width and height.
  A mere tangent is excluded. Confirm this strip is meaningful and all objects
  entering it count as obstructions before setting `stripConfirmed`. It does
  not search for alternative lateral placements or compute full working volume.
* Set the independent survey depth in `probeUm` and uncertainty in µm.
  With no intersection the probe length is a lower bound. Numeric inputs from
  IfcOpenShell are converted to rational decimal values. Fractional micrometres
  are rounded down and the uncertainty increased by one. Include model and
  export precision in the supplied uncertainty. Ambiguous contact or possible
  lateral overlap requires withholding strip confirmation.
* The JSON report includes the original assertions, product classes, model
  hash, measurement facts, face frames, geometry errors and nearest blocker IDs.
  Python extraction and caller assertions remain outside the Lean proof.

### Oregon receptacle records

See the [2026 OESC amendments](https://www.oregon.gov/bcd/codes-stand/Documents/26oesc-table1-E.pdf#page=6)
and Article 100 on page 1. Use the [inspection example](../../tools/fixtures/building/receptacle26.ifc)
and [manifest](../../tools/fixtures/building/receptacle26.json). Name the
`checks` under `receptacleReviews`, link each `OregonReceptacle` record
and verify the related outlet inventory. Each paired threshold is decided
only if both published values agree across the input interval. Differences
go to review. Report lengths in micrometres and areas in square millimetres.

* An IfcSpace marked `alcove` needs its own surveyed depth, length, host
  and common-wall classification. Check that the hallway requirement is
  independently satisfied. This does not count the required hallway outlets.
* For an `outdoorSpace`, supply horizontal gap and accessible outlet status.
  Use the area for decks or porches at grade. Above grade measure from
  exterior wall face to outer framing face. Neither exclusion is applied
  to balconies. Check outlet height from the walking surface.
* Use `hvacReplacement` on an IfcUnitaryEquipment, IfcFan or IfcBoiler
  only for a reviewed HVAC replacement relying on an existing outlet.
  Confirm both the level and distance. Failure concerns this allowance.
  Review the underlying service outlet obligation, disconnect wiring,
  location restrictions and any cooler exception separately.

#### Measuring receptacles in surveyed spaces

The [model](../../tools/fixtures/building/receptacle-geometry.ifc) and
[manifest](../../tools/fixtures/building/receptacle-geometry.json)
use `receptacleGeometry` on reviewed IfcSpace volumes. Align local X
with the common wall. Outdoors use the walking surface as the base and
face local −Y toward the dwelling wall. Include the reviewed framing
extent for projections above grade. The reader checks IfcOutlet
containment against the complete surveyed space and rejects outlets
straddling its boundary. It measures the lowest accessible outlet center
above the walking surface. Supply combined uncertainty for each reading.
Confirm the center datum, outlet usability and independent hallway
coverage separately. Do not combine survey sources for one measurement.

### Insulation around existing knob-and-tube wiring

Use the [work area example](../../tools/fixtures/building/legacy-wiring26.ifc)
and [manifest](../../tools/fixtures/building/legacy-wiring26.json) with the
[Oregon exception on page 13](https://www.oregon.gov/bcd/codes-stand/Documents/26oesc-table1-E.pdf#page=13).
Bind one complete `OregonLegacyWiring` inspection to each affected IfcSpace
under `legacyWiringReviews`. This checks selected conditions for adding
insulation where concealed knob-and-tube wiring already exists. It does
not authorize wiring work or verify the underlying NEC prohibitions.

Confirm that the inspector reviewed the visible wiring. For a general
supervising electrician verify employment by a licensed electrical
contractor. Include repairs in the electrical work history. Match each
insulation product to its ASTM E84-21A report. Review work areas with
different materials separately. Supply both side clearance extrema and
the smallest vertical projection above the final insulation level across
all exposed connections. Use micrometres with explicit errors. For device
inventories, `mixed` means breakers and type S fuses only. Confirm the
60 °C ampacity column of Table 310.16 and check type S adapters under
240.53 separately. The tool records that review without calculating ampacity.

### Panel working spaces

Run the [off-center example](../../tools/fixtures/building/panel.json) with

```sh
dist/ifc-env/bin/python tools/building_ifc.py tools/fixtures/building/panel.ifc tools/fixtures/building/panel.json
```

A `workingSpaces` entry names an IfcSpace with USERDEFINED type and ObjectType
`PanelWorkingSpace`. Supply its `panel` GlobalId and transverse `widthAxis`.
The equipment entry supplies the edition, face and electrical classifications.
Confirm the nominated working footprint (`footprintConfirmed`), standing
surface (`standingSurfaceConfirmed`), source, scope and exceptions for the
survey. Check for limited access, existing dwellings, batteries, associated
equipment projections, supports and socket-mounted meters before confirming.
Do not mark unresolved intrusions as ordinary obstructions.

The volume must start on the standing surface, touch the panel front and
span it laterally and vertically. Its location can be asymmetric. Use exact
whole-micrometre equipment and survey dimensions. Include measurement errors
in `uncertainty` and withhold confirmation if they affect survey coverage.
Lean requires the full depth and the transverse dimension for each check.
The adapter measures the contiguous free strip containing the entire front
across the nominated depth and height. It measures headroom from the standing
surface across the nominated footprint, including under a raised board.

The example places 762 mm of working width against one edge of a 600 mm
panel. A duct touches that edge without crossing it. An intrusion in excess
survey volume can fail a nominated rectangle even if a smaller or shifted
one would work. Recheck the actual required footprint. Neither dimension
checks door swings or establishes that every possible location fails.

### Limited access and rear service

Use `specialSpaces` with separate scope, exception, uncertainty and source
evidence for each survey. See the [model](../../tools/fixtures/building/special.ifc)
and [manifest](../../tools/fixtures/building/special.json). The linked board
supplies the edition, system voltage, current type, published unit basis
and energized-service classification. An ordinary front check may be
outside scope while the limited-access checks apply.

* For §110.26(A)(4), key the entry by a USERDEFINED IfcSpace of type
  `ElectricalAccessOpening`. Supply `panel`, `limitedLocation` and
  `locationRequired`. Verify that function or installation instructions
  require the location. Identify the clear local `plane` as XY for
  `ceiling`, or XY, XZ or YZ for `crawl`. Confirm the opening serves
  this panel, has the correct orientation and represents the usable
  rectangle through the entire thickness with `openingConfirmed`.
  Both dimensions come from that one rectangle. Resolve any intrusion
  before supplying a new clear opening. The short-side minimum is 559 mm
  or 22 in. The long side uses the same value for ceilings and 762 mm or
  30 in for crawl openings. Verify reach, working dimensions, door travel
  and removal separately.
* For §110.26(A)(1)(a), key the entry by board GlobalId. Verify that it
  represents an eligible dead-front assembly, that all relevant internal
  components and connections are accessible elsewhere, and that access
  behind the assembly serves nonelectrical work. Set `deadFront`,
  `otherAccess` and `rearWork` accordingly. With `footprintConfirmed`,
  the adapter probes the entire rear face opposite the declared front to
  `probeUm`. It records the nearest blocker and compares the horizontal
  gap with 762 mm. This strip test leaves the approach route and access
  outside the face unresolved. Other work classifications go to review.

### Dedicated electrical space

Use `dedicatedSpaces` keyed by panel GlobalId for the §110.26(E) footprint
test. See the [model](../../tools/fixtures/building/dedicated.ifc) and
[manifest](../../tools/fixtures/building/dedicated.json). The panel entry
in `equipment` supplies the system voltage, current type and published
units. Verify that the panel is covered and clear exceptions independently
of front working space and energized servicing.

* Identify a flat IfcSlab `datum` under the entire panel footprint. Its
  upper surface represents the floor or grade. For `indoor`, identify the
  `ceiling` as an IfcSlab or IfcRoof whose underside is the structural
  ceiling across the entire footprint. For `outdoor`, supply the survey
  height `probeUm` above grade. A ceiling cannot reduce the outdoor limit.
* The adapter surveys the footprint from the datum, including the region
  below wall-mounted equipment. For each intersecting object in that
  survey, give its GlobalId in `systems` and a reviewed classification of
  `electrical` or `foreign`. Confirm completeness with `systemsClassified`.
  The private report records candidates, elevations and the first blocker.
  Missing and stale classifications prevent a pass. Resolve ambiguous
  objects, sprinklers and special protections separately before confirming
  exceptions. The classifier relies on the reviewer.
* Use `footprintConfirmed` only after resolving plan overlap and boundary
  contact. Supply `uncertainty` covering relative vertical errors including
  the datum, equipment top, ceiling and obstruction. Use whole micrometres
  for the reference heights. Lean adds 1.8 m or 72 in to the equipment top
  and caps the indoor result at the structural ceiling. In the example
  the duct clears the front strip but its underside is 28.8 mm too low on
  the customary basis. On the SI basis the footprint check is exactly at
  the limit. Resolve the applicable basis before proposing a change.

### Electrical passages

The [passage model](../../tools/fixtures/building/passages.ifc) and
[manifest](../../tools/fixtures/building/passages.json) use
`electricalPassages` keyed by panel GlobalId. Both checks use the panel's
unit basis and supply data. Assign each survey an upright USERDEFINED
IfcSpace with ObjectType `ElectricalPassage`, starting at the standing
surface and aligned with the panel front. In the service-face frame the
path runs along the panel width. Verify the full route boundaries, floor,
object intersections and completeness with `footprintConfirmed`.
Confirm code scope and exceptions independently for each check.

* `openPassage` evaluates one `front` strip spanning the entire panel.
  Provide a verified [travel schedule](#door-opening-travel) and map every
  leaf name in `leaves` to a distinct IfcPlate. Each open plate must
  abut the panel face, project forward and fit within the panel's width
  and height. Confirm the simultaneous 90° pose, leaf identities and
  coverage of other doors with `leavesOpenConfirmed`. Travel below or
  uncertain at 90° goes to review. Use a separate closed-door model for
  ordinary front depth, width and height. An open snapshot cannot
  establish those dimensions.
* `largeAccess` evaluates separate `left` and `right` spaces abutting the
  ends of the panel at a common floor elevation. Confirm the working
  space ends coincide with these positions and the surveys cover both
  access routes with `twoEndsConfirmed`. The adapter measures panel
  width. Supply `equipmentWidthErrorUm`, `ratedAmps`, `qualifyingDevices`
  and `singleEquipment`. On the single-equipment branch the rating
  threshold is inclusive at 1,200 A and width must exceed 1.8 m or 72 in.
  Grouped disconnects require review. Resolve the unobstructed-egress
  and extra-depth alternatives before clearing exceptions.

For each route the adapter finds the widest continuous floor-based strip
at every obstruction underside and the survey top. Lean requires width
and height in one strip, using 610 × 2,000 mm or 24 × 78 in. Supply
`profileErrorUm` bounding both dimensions. Fractional micrometres add one
to that bound. If uncertainty changes the number of qualifying routes,
the result requires review. In the example both leaves are open with
609.6 mm left clear. One end is blocked by a low duct. The private report
identifies the obstruction. The results cover only these straight
passages and leave travel beyond the surveyed spaces unresolved.

### Door opening travel

The [IFC example](../../tools/fixtures/building/openings.ifc) and
[manifest](../../tools/fixtures/building/openings.json) show the `openings`
map. Each entry identifies an IfcElectricDistributionBoard or IfcDoor.
Confirm `travelConfirmed` only with a complete, installed-condition sweep
survey accounting for stops and obstructions. Attach the project-specific
IfcPropertySet `OregonOpeningTravel` directly to the occurrence. Each
IfcPropertySingleValue is a unitless IfcInteger in thousandths of a degree.
Name each leaf `OpeningMilliDegrees.<id>` for panel doors and hinged panels
or `EgressMilliDegrees.<id>` for personnel door travel toward egress.
Use zero travel toward egress for a reverse-only swing. The smallest value
governs. Static IFC geometry alone cannot establish angular travel.

For an ordinary panel use the same equipment classification as the depth
check. For a personnel door document the [Oregon amendment](https://www.oregon.gov/bcd/codes-stand/Documents/26oesc-table1-E.pdf#page=3)
predicates. Confirm the equipment rating, qualifying protective, switching
or control devices, door function and the exclusion for one- and two-family
dwellings and individual multifamily units. Identify the actual `workspace`
and set `workspaceConfirmed` only after verifying its footprint, the door
representation and common floor. The profile uses the shortest plan distance
between their rectangular projections. Supply `distanceErrorUm` separately
from angle uncertainty. Test each door and applicable workspace pairing
separately. The example has a 7,610 mm gap, inside 25 ft but outside 7.6 m.
The opening check excludes exit hardware and other means-of-egress rules.

### Electrical door and lighting records

Run the [synthetic inspection](../../tools/fixtures/building/electrical.json)
to compare the three independent door issues with the lighting findings.

```sh
dist/ifc-env/bin/python tools/building_ifc.py tools/fixtures/building/electrical.ifc tools/fixtures/building/electrical.json --qualitative
```

In `openings`, set `doorSection` to enable the hardware checks. Select a
branch only after confirming equipment and enclosure scope. Run each
applicable branch separately. The legacy angle-only input still uses
§110.26(C)(3) when the field is omitted.

| Section | Additional evidence |
| --- | --- |
| `110.26(C)(3)` | Rating, device, dwelling, door function and proximity evidence above |
| `110.31(A)(4)` | Confirm the enclosure provision. Check access on each door. Set `personnelDoor` for the additional swing and exit device checks. |
| `110.33(A)(3)` | Door function and proximity evidence. The ordinary rating and dwelling filters do not apply to this branch. |
| [450.43(C)](../../tools/fixtures/building/electrical.vault.json) | Confirm `transformerVault`. Check locks and qualified access on every vault door. A personnel door needs fire exit hardware. |
| [480.10(E)](../../tools/fixtures/building/electrical.battery.json) | Confirm `designatedBatteryRoom`, `personnelDoor` and `entranceAndEgress`. Either panic or fire exit hardware qualifies for the category check. |

Both [page 15 provisions](https://www.oregon.gov/bcd/codes-stand/Documents/26oesc-table1-E.pdf#page=15)
use the minimum travel toward egress on personnel doors. The working-space
proximity and ampere triggers do not apply. Both example manifests pair
with electrical.ifc. Room use and designation require independent evidence.

Use a direct occurrence property set `OregonExitDevice` on the IfcDoor.
Match its IfcIdentifier `RecordRef` to the manifest's `recordRef` and confirm
`recordConfirmed` against the inspection. Use IfcPropertySingleValue without
unit overrides. A missing swing survey leaves the angle unresolved even
when the hardware record is complete.

* Confirm `singleLeaf` for hardware. Supply IfcLabel `Kind` as `panic`,
  `fireExit`, `absent` or `other`. A qualifying category alone says nothing
  about fire door suitability or assembly installation.
* The [Table 1-E note](https://www.oregon.gov/bcd/codes-stand/Documents/26oesc-table1-E.pdf#page=3)
  points to OSSC §§1010.2.8.3–4. These four comparisons are conditional.
  Set `osscVerified` only after independently confirming the applicable
  structural edition, criteria, units and exceptions against the adopted
  book. Record that review privately. Set `panicRequired` for balanced doors.
* Use IfcBoolean `Ul305`, `Ul10c`, `Balanced` and `PushPad`. The measured
  `LeafUm`, `ActuatorUm`, `ReachUm` and corresponding `LeafErrorUm`,
  `ActuatorErrorUm`, `ReachErrorUm` are nonnegative IfcInteger micrometres.
  Measure actual leaf width, active release span and farthest pad reach
  from the latch edge. The frame opening cannot substitute for the leaf.
  Lean checks both measurement errors together.
* Pair IfcLabel `ForceBasis` (`SI` or `US`) with IfcInteger `PeakMilli` and
  `ForceErrorMilli` in millinewtons or thousandths of a pound-force.
  Measure unlatching separately from opening force.
* Use IfcBoolean `LockInstalled`, `KeptLocked` and `QualifiedOnly` for
  enclosure access. Verify safe egress separately.

For either floor lighting survey, include `reviewConfirmed` in the
`quantities` entry to add control checks. Confirm a complete functional
review with an explicit list of `groups`. Match `recordRef` to the
IfcIdentifier `RecordRef` in an occurrence set `OregonWorkingControls` on
the IfcSpace. Include one IfcBoolean `Independent.<id>` per group. True
means the group can illuminate the workspace independently of automation.
For §110.34(D), add IfcBoolean `MaintenanceSafe` from the assessment of
exposure to live parts and other equipment during lighting service.
The records represent human findings. IFC geometry cannot prove control
behavior, ongoing lock use or maintenance safety.

### Elevator receptacles and power control

The [property example](../../tools/fixtures/building/lift-power.ifc)
and [manifest](../../tools/fixtures/building/lift-power.json) cover five
checks under [Oregon Table 1-E §§620.7(A) and 620.51(B)](https://www.oregon.gov/bcd/codes-stand/Documents/26oesc-table1-E.pdf#page=17).
Supply `liftPowerReviews` keyed by the product GlobalId and matching
`RecordRef`. Only the named occurrence sets and typed fields are accepted.
Use `liftPowerReview` for direct JSON facts.

* An IfcOutlet of type POWEROUTLET takes `OregonLiftReceptacle`. Confirm
  the rating, location, listing and device protection class. Review sump
  pump status and whether this is the single additional receptacle before
  invoking that exception. An ordinary car and unamended room provisions
  need further review.
* An IfcSwitchingDevice of type SWITCHDISCONNECTOR takes
  `OregonLiftOperation`. Record other remote controls separately from
  sprinkler opening. The opening check requires independent confirmation
  of the adopted fire alarm provisions and the verified sequence. Unresolved
  sprinkler eligibility needs review. Automatic closing and manual
  restoration have separate findings.

These IFC properties are signed-off design inputs. They do not establish
the actual operation of equipment, a product listing or NFPA 72 compliance.
The `lift-control-conflict` variation tests contrary control and listing
evidence.

### Lift disconnects

The [survey](../../tools/fixtures/building/lift-disconnect.json) links
`liftDisconnects` to individual IfcSwitchingDevice IDs in the
[model](../../tools/fixtures/building/lift-disconnect.ifc). The seven
checks cover selected Oregon changes in
[Table 1-E, pp. 17–18](https://www.oregon.gov/bcd/codes-stand/Documents/26oesc-table1-E.pdf#page=17).
Confirm the desk review, equipment function, footprint, `unitBasis`,
uncertainty and applicable exceptions. Direct facts use `liftDisconnectReview`
with `basis` set to `US` or `SI`.

* `door` measures the gap from the disconnect to the reviewed open
  side of a rectangular single-swing door. Confirm the latch side in
  the door solid's local frame. Plan measurements need overlapping
  elevations. For grouped devices, identify the first disconnect.
* `platformLift` needs a verified motor controller link. A nearest-point
  distance can establish a failure. A farthest-corner distance in 3D
  can establish a pass. Inconclusive spans need review. Use the
  `controllerSpan` and `measurementBasis` fields in the example.
* Control area, group adjacency, sight, runway location and door arc
  are reviewer findings. Confirm all working spaces separately. A dual
  room designation, reliance on clearance relief for the swing check,
  residential lift or chairlift needs further review for affected checks.

The `remote-disconnects` example changes both placements and the reviewed
site findings. Qualified access, device operation, residential exceptions
and other base code requirements remain outside these comparisons.

### Elevator equipment spaces

The [elevator model](../../tools/fixtures/building/elevator.ifc) and
[manifest](../../tools/fixtures/building/elevator.json) exercise
[Table 2-L](https://www.oregon.gov/bcd/codes-stand/Documents/24elevcode-table-2L-2024Jan.pdf)
pages 1–2. Each `elevatorSpaces` entry selects a USERDEFINED IfcSpace
using its GlobalId. Confirm the 2024 Oregon Elevator Specialty Code,
exceptions, full surveyed extent and all six disciplines.

* Use `ElevatorPath` for a straight path and `ElevatorAccess` for the
  required maintenance direction. The positive local Y end must touch
  the named `componentRef`. Identify the floor slab in `floor`. The path
  starts at its approach edge. Survey the full component height, center
  the approach on the face and span the full face for service. A reviewer confirms a complete, governing
  survey in `maintenanceConfirmed` and `footprintConfirmed`. A narrow
  arbitrary sample cannot establish a failure. Intrusions require a new
  survey. Lean compares the local X width or Y depth with the applicable
  US or SI dimension and the stated uncertainty. Repeat for each component.
* Use `ElevatorEquipmentSpace` with `elevatorSpace` set to `machineRoom`,
  `machinerySpace`, `controlRoom` or `controlSpace`. Classify every solid
  in `objects` as `drain` or `other`. The inlet is the top face of the
  drain box, including a face flush with the floor. Verify classification
  and room membership through `drainInventoryConfirmed`. Withhold it for
  uncertain elevations or missing devices. The reader rejects disputed
  waste terminals and inlets straddling a side boundary.

The example path meets the SI minimum, the maintenance space falls short
and the room contains a floor drain. The drain theorem proves that a
passing count is zero. It assumes accurate survey evidence.

### Adjacent elevator pits

The [paired pits](../../tools/fixtures/building/elevator-pits.ifc) and
[guard survey](../../tools/fixtures/building/elevator-pits.json) illustrate
Table 2-L §2.2.3.1. Oregon removed the difference in floor elevation as a
trigger. Check adjacent pits even if the two floors are level.

`elevatorPits` identifies an IfcRailing guard and two USERDEFINED
`ElevatorPit` spaces. The rectangular model must span the common edge.
Confirm both space bases represent finished pit floors and that the top
represents the lowest guard height. The adapter subtracts the higher
floor elevation. Missing geometry needs review. An absent guard can be
reported through a documented `elevatorPitReview` in the direct API.

Supply the material, opening survey and access door observations from
the referenced record. A solid guard envelope cannot establish any of
these facts. Enter a perforated guard's limiting sphere diameter as
`largestOpeningUm` with `value` and `error`. Equality goes to review.
If no recognized unit basis is provided, a numeric outcome requires
agreement between the SI and US comparisons.

### Rooftop equipment replacement

[Oregon BCD interpretation 16-01](https://www.oregon.gov/bcd/codes-stand/Documents/interp-16-01-permitrooftopmech.pdf)
addresses a structural permit exception for existing rooftop mechanical
units. The [IFC survey](../../tools/fixtures/building/rooftop-replacement.ifc)
and [manifest](../../tools/fixtures/building/rooftop-replacement.json)
match `rooftopReplacementReviews` to each `ROOFTOPUNIT` occurrence with
an `OregonRooftopReplacement` set. Direct JSON uses `rooftopReplacementReview`.

Record both weights in tenths of a pound and both sets of dimensions
in hundredths of an inch, each with its own absolute error. Compare
corresponding axes from the specifications. Weight uses an increase
limit. Dimensions use a change limit in both directions. Verify existing
supports, framing, location, mounting and application documents
separately. These checks cannot decide permit requirements or establish
roof capacity. A same-size curb replacement goes to review.

Use the `buildingInventory` prefix `BCD interpretation ` to find these and
the water heater decisions by agency record, document hash and page.

#### Comparing existing and proposed IFC units

The [paired unit example](../../tools/fixtures/building/rooftop-geometry.ifc)
and [manifest](../../tools/fixtures/building/rooftop-geometry.json) derive
`rtuDimensions` and `rtuWeight` directly. Key `rooftopGeometry` by the new
unit and supply the existing unit's GlobalId. Confirm roles, inventory,
comparable manufacturer specifications and comparison axes. The reader
checks occurrence status and reads `GrossWeight` from
`Qto_UnitaryEquipmentBaseQuantities` in grams or kilograms. Both rectangular
bodies are measured in the existing unit's frame with local X as length.
Provide `dimensionErrorUm` and `weightErrorGrams` per measurement.
Conversion includes rounding in each error interval.

Keep the comparison file separate from service clearance studies. An
existing and a proposed unit in one model do not represent simultaneous
physical obstructions. Do not supply a second replacement review for the
same new unit. Position, curb reuse, structural changes and documentation
still need separate evidence.

### Independent outdoor mechanical equipment

[BCD interpretation 25-02, answer 1](https://www.oregon.gov/bcd/codes-stand/Documents/interp-25-02-outdoor-mech-equip.pdf)
informs the [2023 ORSC checks](OutdoorSupport.lean). Verify the permit
edition and interpretation applicability. A foundation or supporting pad
and the equipment's attachment to that support are separate findings.
If the reviewed manufacturer instructions do not require fastening, the
attachment check is inapplicable. A missing manual cannot establish that
conclusion. Verify grade, capacity, wind and seismic design separately.

Use the [condenser example](../../tools/fixtures/building/outdoor-support.ifc)
and [inspection manifest](../../tools/fixtures/building/outdoor-support.json).
Key `outdoorSupportReviews` by IfcCondenser, IfcChiller or IfcUnitaryEquipment
GlobalId and match the `OregonOutdoorSupport` occurrence set by `RecordRef`.
Review `Outdoors`, `GroundSupported` and `IndependentOfStructure` before
reporting `SupportProvided`. For attachment, verify the installed model and
manual revision, set `InstructionsConfirmed`, and record `AttachmentRequired`.
If required, inspect the fastening and record `AttachmentMatches`.
Each flag is a reviewed observation. Geometry alone cannot establish which
installation instructions apply. The JSON field is `outdoorSupportReview`.

### Heat pump water heater condensate

[Oregon BCD interpretation 23-02](https://www.oregon.gov/bcd/codes-stand/Documents/interp-23-02-heatpumpwaterheater.pdf)
supports five checks for a reviewed 2025 OMSC installation.
See the [IFC example](../../tools/fixtures/building/heat-pump-drain.ifc)
and [manifest](../../tools/fixtures/building/heat-pump-drain.json).
Bind `heatPumpDrainReviews` to each user-defined `IfcUnitaryEquipment`
with object type `Heat pump water heater` and an `OregonHeatPumpDrain`
occurrence set. Direct JSON uses `heatPumpDrainReview`.

Verify manufacturer instructions, the disposal point and every segment of
the drain. Use `mixedExposed` when any exposed segment occurs along a
mixed run. A garage-only run can still have an exterior outlet, so the
outlet and penetration are evaluated separately. Record the site's
99 percent heating design temperature and absolute error in millikelvins.
A manufacturer cold-climate clause is a separate input. Neither a room
name nor a model of the pipe establishes that heat tracing is installed.

### Accessible mirrors and shelves

The [IFC example](../../tools/fixtures/building/ada-accessories.ifc)
and [survey](../../tools/fixtures/building/ada-accessories.json) cover
[DOJ §§603.3–603.4](https://www.ada.gov/assets/pdfs/2010-design-standards.pdf#page=164).
For each selected accessory in `roomAccessories`, identify the finished
floor slab or flooring and confirm the room, surface and datum. Model the
reflecting panel alone as a `MirrorReflector` proxy or the shelf board as a
`ShelfBoard` proxy. The adapter reads the panel bottom or board top over the
floor from aligned rectangular extrusions. It requires full footprint
support and adds rounding to the combined absolute error in micrometres.
Specify whether a mirror is above a lavatory or counter. The direct JSON
field is `roomAccessoryReview`. Select US or SI explicitly. Review required
fixture counts, hooks and federal applicability separately.

### Accessible water closets

For [DOJ §§604.2–604.7](https://www.ada.gov/assets/pdfs/2010-design-standards.pdf#page=165)
use the [IFC toilet pan](../../tools/fixtures/building/ada-toilet.ifc) and
[inspection manifest](../../tools/fixtures/building/ada-toilet.json).
Bind each `accessibleToiletReviews` entry to the occurrence property set
`OregonAccessibleToilet` via `RecordRef`. Send `accessibleToiletReview`
directly for JSON. These are reviewed measurements, with absolute errors
in micrometres and a single US or SI basis. The side bar starts at the end
nearest the rear wall. Supply its length separately. Rear bar spans run
from the fixture centerline in opposite directions. The dispenser offset
runs forward from the fixture front to the dispenser centerline.

Check adult wheelchair use and any exceptions before relying on a result.
Document §§309 and 609 inspections independently. This survey excludes
compartment geometry, children’s layouts and ambulatory arrangements.

#### Wheelchair compartment size

[DOJ §604.8.1.1](https://www.ada.gov/assets/pdfs/2010-design-standards.pdf#page=169)
has two checks for an adult wheelchair compartment. Use
`adaCompartmentWidth` and `adaCompartmentDepth` with `accessibleToiletReview`.
Confirm `adultWheelchair` and `wheelchairCompartment`, resolve exceptions,
and supply `compartmentWidthUm` perpendicular to the side wall and
`compartmentDepthUm` perpendicular to the rear wall. The depth check
also needs `mounting` set to `wallHung` or `floorMounted`. The two
compartment dimensions are independent of the §604.3.1 fixture clearance.

Use [the IFC example](../../tools/fixtures/building/compartment-geometry.ifc)
and [survey](../../tools/fixtures/building/compartment-geometry.json).
Key `compartmentGeometry` by the toilet pan. Identify the rear and side
walls, opposite partition, finished floor and closed front including the
door. Confirm the mounting, boundaries, permitted fittings and rectangular
clear extent. Use a `WheelchairCompartmentClearSpace` proxy matching the
inside faces. The closed front must have a single plane. Verify the nearest
partition and pilaster faces independently for recessed doors. List any
seat and grab bars under `fittings` and confirm them with `fittingsConfirmed`.
Resolve unclassified intrusions before relying on either measurement.

The same pan may also have a `toiletGeometry` survey. Only a verified
marker for that pan is excluded from its toilet measurements. Both
surveys must agree on the walls, floor, orientation, unit system and
scope. Lean proves that a passing size check covers the entire stated
interval, conditional on those measurements. Check swinging doors,
approach, toe space, grab bars and permitted overlaps separately.
A dimensional failure in `buildingReport` includes a revised survey target
assuming the same error. The qualitative notice omits measurements.

#### Measuring a toilet assembly

Use [the toilet model](../../tools/fixtures/building/toilet-geometry.ifc)
and [geometry manifest](../../tools/fixtures/building/toilet-geometry.json)
for direct location, seat and straight grab bar measurements. Key
`toiletGeometry` by the toilet pan. Confirm its front and side axes,
centerline, seat reference, absolute measurement error and complete survey.
Nominate distinct rear and side walls, floor, seat and grab bars. Record a
missing bar as absent only when verified. The reader uses cardinal solids,
with no inference of a seat top or a centerline from an arbitrary mesh.
An intervening solid in the fixture or bar measurement regions blocks
the survey. Contact at the boundary alone leaves the measurement intact.
Review operation, approach, grab bar suitability and any exceptions
separately. Use a single evidence source per fixture. The geometry reader
does not establish the whole clearance footprint, control location or
dispenser compliance.

Model each straight bar as the envelope of the gripping surface alone.
Set `gripEnvelopeConfirmed` only after excluding brackets and flanges.
The side and rear surveys compare grip top above the
finished floor and the nearest gap to the finished wall with the
[§§609.3–609.4 inspection](https://www.ada.gov/assets/pdfs/2010-design-standards.pdf#page=185).
The whole height interval must fit. Supply a design gap in whole
micrometres matching the selected unit system. A wider survey error
cannot make an off-target design acceptable. Reconcile any field
tolerance with the reviewer under [§104.1.1](https://www.ada.gov/assets/pdfs/2010-design-standards.pdf#page=42).
A conflict on an otherwise passing bar requires review. A definite span
failure still appears as a failure. An independent inspection is still required for the fixed
gap, cross section, neighboring projections, strength and other §609
conditions. Reviewed records without model measurements retain the
inspection route.

### Accessible lavatories and sinks

[DOJ §606](https://www.ada.gov/assets/pdfs/2010-design-standards.pdf#page=174)
and the linked floor, toe, knee and operating requirements are split into
nine checks. Use [these fixture records](../../tools/fixtures/building/ada-basin.ifc)
with [their manifest](../../tools/fixtures/building/ada-basin.json).
Match `accessibleBasinReviews` to `OregonAccessibleBasin` on each
wash hand basin or sink. Direct JSON uses `accessibleBasinReview`.
These checks use reviewed surveys of adult fixtures in new construction.

Measure forward floor length **outside** the fixture. Lean limits additional
space beneath it by both toe and knee depth. For parallel approaches give
the full length along the fixture. Verify any exception for kitchen equipment
or removable dwelling cabinetry. Record the higher front rim or counter and
confirm any adjustable kitchen sink rough-in at the prescribed height.
Use absolute errors for dimensions in micrometres, time in milliseconds
and force in millipounds-force (US) or millinewtons (SI). Verify reach and
clear floor space for the faucet separately from operation.

For fixed adult fixtures, use [the basin model](../../tools/fixtures/building/basin-geometry.ifc)
and [survey](../../tools/fixtures/building/basin-geometry.json). Key
`basinGeometry` by the basin or sink. The terminal top represents the
front rim. A separate `BasinCounter` strip abuts the full front edge.
Confirm both surfaces, the fixture front and the common finished floor.
Lean checks the higher of the two surveyed heights with the combined
absolute error. Verify approach, adjustable fixtures and controls separately.

### Accessible urinals

[DOJ §605](https://www.ada.gov/assets/pdfs/2010-design-standards.pdf#page=174)
has separate checks for configuration and height, fixture depth, forward
approach and flush controls. Bind [the manifest](../../tools/fixtures/building/ada-urinal.json)
to each [urinal survey](../../tools/fixtures/building/ada-urinal.ifc) with
`accessibleUrinalReviews` and a matching `OregonAccessibleUrinal`
occurrence set. Direct JSON uses `accessibleUrinalReview`.
Specify US or SI and include absolute error in micrometres or the matching
force unit. A reviewer identifies any use of knee or toe space and any
obstructed reach. Resolve those conditions separately along with fixture
counts. The reader extracts survey fields, without inferring control
operation or reach from a fixture bounding box.

For wall-hung fixtures use [the urinal model](../../tools/fixtures/building/urinal-geometry.ifc)
and [survey](../../tools/fixtures/building/urinal-geometry.json). Key
`urinalGeometry` by the fixture. Confirm that the body back meets the
mounting wall and the separate rim marker touches the front. Measure from
the finished floor to the rim top and from the fixture back to the leading
edge of the rim. Review stall fixtures, approach and operation separately.
For each fixture choose either the geometry survey or the inspection record.
A matching Oregon accessibility property set on a geometry-surveyed
fixture blocks that survey even if the manifest omits the record.

### Accessible showers

The [shower checks](AccessibleShower.lean) cover selected conditions in
[2010 ADA §608](https://www.access-board.gov/ada/chapter/ch06/#608-shower-compartments).
Choose `transfer`, `standardRollIn` or `alternateRollIn` and one published
basis (`US` or `SI`). Confirm the applicable access scope and complete
inventory independently. Each result addresses one condition. Review any
exception, permitted lavatory overlap, alternate method or field tolerance
separately. A reading that straddles a limit requires review. A fixed
dimension requires both endpoints to equal its specified value.

Use the [six inspection examples](../../tools/fixtures/building/ada-shower.ifc)
with their [manifest](../../tools/fixtures/building/ada-shower.json).
Each `accessibleShowerReviews` entry binds a reviewed `RecordRef` on an
`IfcSanitaryTerminal` of type `SHOWER` to its `OregonAccessibleShower`
occurrence properties. The JSON equivalent is `accessibleShowerReview`.
Use micrometres for lengths and thousandths of °F (US) or °C (SI) for
`waterMilliDegrees`. Report absolute errors in the same units. Across
runs along the entry face and inward runs perpendicular to it. Confirm
the center points for inside dimensions and the control wall origin for
transfer floor clearance. Confirm the position of the opening separately.

For roll-in showers, guest room scope determines whether a seat is required.
A provided seat must fold even when optional under §608.4. A transfer seat
may be fixed or folding. For a verified optional unseated roll-in, the
enclosure check still screens access to the controls and spray unit.

Set AsBuilt for a field survey. A deviation in a transfer or alternate
compartment size then requires review of §104.1.1 tolerances. The default
compares design dimensions as drawn. No construction allowance is added.
Set EnclosurePresent to false to record that no enclosure is installed.

Use the following claims independently. Reserve ExceptionOrAlternate for
other unresolved exceptions affecting the whole survey.

* FixedHeadException selects the fixed head height check under §608.6.
  Confirm MedicalCare, LongTermCare, TransientGuestRoom and
  ResidentialDwelling are all false. Report FixedHeadHeightUm above the
  shower finish floor and FixedHeadHeightUmError. The water temperature
  and controls remain separate checks.
* SlabException selects the transfer threshold exception under §608.7.
  Confirm ExistingFacility and document that meeting the usual threshold
  would disturb floor slab reinforcement (ReinforcementDisturbed).
  Separately review the transition detail and other requirements.

For the [seat checks under §§610.3–610.4](https://www.ada.gov/assets/pdfs/2010-design-standards.pdf#page=187),
record the installed seat type. Seat absence goes to the separate presence
check. Measure SeatHeightUm from the finished bathroom floor. Measure
SeatEntryGapUm at the entry end. SeatOriginCorrect confirms the starting
wall (adjacent side for alternate roll-in, back for the other layouts).
SeatWallCorrect confirms mounting on the side next to the controls for
standard roll-in or on the front opposite the back for alternate roll-in.

Set SeatShape to `rectangle` or `L`. Measure SeatRearUm and SeatFrontUm
from the main mounting wall. Measure SeatSideUm for a rectangle, or
ReturnRearUm and ReturnFrontUm for the L, from the adjacent wall.
Measure ReturnEndUm from the main mounting wall. Pair each reading with
its Error. SeatLoadBasisConfirmed requires a documented stress evaluation
at every critical point on the seat, fixings, mounting and structure under
the elected load (250 lbf US or 1112 N SI). Report both directions with
SeatVerticalStressWithinLimit and SeatHorizontalStressWithinLimit.
These are inspection records. The evaluator does no structural analysis.

Seat type, mobility guest room scope, bar layout, §§609 and 610 installation,
§309.4 operation, spray modes, shutoff, threshold profile, §303 transitions
and enclosure interference depend on inspections. The operation check
does not evaluate control locations. A failed measured condition in
`buildingReport` lists adjustments per dimension at the same uncertainty.
The qualitative `buildingNotice` omits values and targets.

For §§608.5.1–3, confirm that `controlsSurveyed` covers all controls,
faucets and the spray unit. Record the highest position above the shower
floor in `controlHighestUm` and the greatest absolute horizontal distance
from the applicable datum in `controlOffsetUm`. Use a single verified wall
arrangement per packet. Send mixed or exceptional arrangements to review
with `exceptionOrAlternate`. Use `other` only for a confirmed wrong wall.

| Configuration | `controlWall` | Additional evidence |
| --- | --- | --- |
| Transfer | `oppositeSide` | Lowest height, offset from the seat centerline and `controlsTowardEntry` |
| Standard roll-in with seat | `adjacentBack` | Offset from seat wall |
| Standard roll-in without seat | `anyWall` | Confirm installation on a compartment wall |
| Alternate roll-in with seat | `adjacentSide` or `oppositeBack` | Offset from the wall behind the seat or from the seat centerline respectively |
| Alternate roll-in without seat | `farSide` | Confirm the side wall farthest from the opening |

Both roll-in arrangements require `controlsAboveBar`. Omit the offset for
unseated roll-ins. Review the §309.4 operating behavior independently.

For a standard roll-in with an entirely open front, the
[geometry adapter](../../tools/rollin_geometry_ifc.py) derives inside
dimensions, entry width and adjacent clearance. See the
[model](../../tools/fixtures/building/rollin-geometry.ifc) and
[survey](../../tools/fixtures/building/rollin-geometry.json).
Key `rollinGeometry` by receptor ID and identify its local open face
(`+Y` or `-Y`), rear and side walls, finished floor and a nonphysical
`RollInShowerClearance` proxy. Confirm the boundaries, unblocked front,
clearance extent, inventory, discipline coverage and combined `errorUm`.
The rectangular receptor must touch all three finished wall faces and
rest directly on the floor. The rectangular marker represents the surveyed
extent of available space. It must meet the open edge and extend vertically
from the floor through the lowest wall top.
Verify that extent before relying on a shortfall. Nominate and confirm any
supported fittings inside the compartment separately. This adapter uses
the project labels `GrabBar` on a railing and `ShowerSeat`, `ShowerControls`
and `ShowerSprayUnit` on proxies. These labels are local IFC conventions.
Missing or conflicting geometry blocks a dimensional decision. Use one evidence source per receptor.

### Accessible swinging doors

The [door example](../../tools/fixtures/building/door-ada.ifc) and
[survey](../../tools/fixtures/building/door-ada.json) address two
[2010 ADA](https://www.ada.gov/assets/pdfs/2010-design-standards.pdf#page=123)
conditions for new single-leaf manual doors. Verify federal scope and
exceptions separately from Oregon accessibility requirements.

Each `adaDoors` entry identifies the open leaf, latch stop, two parallel
jambs, full-depth threshold and level floor. The adapter measures the gap
from the leaf face to the stop, opening depth and threshold rise. The
reviewer confirms the right-angle opening, projections and bevel. A
rectangular envelope cannot verify a bevel. Uncertain depth near the
wider opening trigger needs a width sufficient for both possible cases
to pass. Unmodeled projections require review. The sample width passes
and the threshold fails. Survey maneuvering space separately.

The [commissioning example](../../tools/fixtures/building/door-tested.ifc)
uses an independent [record manifest](../../tools/fixtures/building/door-tested.json)
for [DOJ §§404.2.7–404.2.9](https://www.ada.gov/assets/pdfs/2010-design-standards.pdf#page=129).
Bind `adaDoorTests` to one single-swing IfcDoor with an occurrence
property set `ADA2010DoorTest` and matching `RecordRef`. Direct JSON
uses `adaDoorReview`. These are measurements entered by a reviewer.

* Confirm one operating point above the finished surface. Check each
  other part and the separate operation requirements independently.
* Record the device type, actual angle endpoints and elapsed milliseconds.
  A closer test runs from 90 to 12 degrees. A spring hinge test runs from
  70 degrees to closed. Mixed mechanisms need review.
* For an interior hinged door, report sustained opening force excluding
  inertia and release forces. Select `mN` for SI or `milliLbf` for US.
  Fire doors go to independent review.

All readings need a matching absolute error in the same unit. The
`heavy-fast-door`, `spring-door` and `fast-spring` variations exercise
the contrary readings and both devices.

### Heating boiler clearance

Run the [boiler model](../../tools/fixtures/building/boiler.ifc) with its
[manifest](../../tools/fixtures/building/boiler.json). The rotated wall
fails the side check and the beam meets the US overhead minimum exactly.
The local trace identifies the nearest elements. Use `--qualitative` for
a cited issue and suggested correction without dimensions or private IDs.

`heatingBoilers` maps each selected IfcBoiler GlobalId to a reviewed
[Table 2-B](https://www.oregon.gov/bcd/codes-stand/Documents/24obpvsc-table2B.pdf#page=1)
Part 1 §3.3.4(a) classification. The reviewer must verify a heating boiler
above the provision's 2,000,000 Btu threshold (`boilerAboveThreshold`),
the ordinary clearance path (`boilerClearanceBasis` of `standard`), no
battery and no manhole. Other configurations need separate review. Use
`unitBasis` of `US` or `SI` as confirmed for the project. The published
minima differ by 400 µm. Section 2.3.3(a) is a separate branch.

Confirm the entire outer envelope and its projections (`footprintConfirmed`),
the classification of all other solids (`systemsClassified`), all six
disciplines and survey extent `probeUm` above and around the boiler.
Classify each other solid in `objects` as `structure` (including walls)
or `equipment`. Use the restricted box profile only. Verify which solids
overlap in plan or elevation throughout the stated uncertainty. Withhold
confirmation for ambiguous overlaps, moving parts or incomplete surveys.

The adapter takes the shortest horizontal gap across all vertically
overlapping solids, including diagonal corners. It checks overhead structure
over the footprint separately. Each result is capped at the surveyed extent.
Fractional micrometres round down with an extra micrometre of uncertainty.
Lean checks the probe, interval and selected unit basis. The two results
cover neither egress nor full serviceability.

### Mechanical equipment and specialty reviews

Run the synthetic [IFC](../../tools/fixtures/building/interfaces.ifc)
and [manifest](../../tools/fixtures/building/interfaces.json) together.

```sh
dist/ifc-env/bin/python tools/building_ifc.py tools/fixtures/building/interfaces.ifc tools/fixtures/building/interfaces.json --qualitative
```

The example links a boiler to five connections. The electrical reviewer
flagged a control connection and the plumbing reviewer flagged a drain.
The energy and gas reviews record no deficiencies. A separate space has
a flagged wall. Each notice names the affected service or enclosure,
suggests a corrective step and cites the mechanical provision. Match the
item to the private run for the affected element and review reference.

These five checks use [Lean](Interfaces.lean) to evaluate **review evidence**.
A clear result depends on the supplied specialty determinations. The adapter
cannot assess the wiring design, identify drinking water from geometry,
confirm construction in the field or certify another code. See the
[OMSC sample](https://shop.iccsafe.org/media/wysiwyg/material/5130L25-Sample.pdf)
and [source gaps](SOURCES.md#mechanical-verification).

For each nominated equipment or space GlobalId, supply an entry under
`interfaceReviews` with `source`, `edition` (2025 OMSC), `recordRef`,
`recordConfirmed`, `scopeConfirmed` and `exceptionsCleared`. Set
`coverageConfirmed` on the manifest. Use `checks` to map each requested
selector to the governing specialty edition established for the project.
The following are supported combinations. Confirm applicability and any
transition provisions independently.

| Selector | OMSC | Edition | Review prefix | Required evidence when applicable |
| --- | --- | --- | --- | --- |
| `hvacEnergy` | 301.2 | 2025 OEESC | Energy | `Hvac`, then `EnergyDesign` and `EnergyInstallation` |
| `gasInterface` | 301.6 | 2025 OMSC | Gas | `GasEquipment`, `GasPiping`, `GasVenting`, then `GasApproval` and `GasInstallation` for all applicable work under Appendix C |
| `electricalInterface` | 301.10 | 2026 OESC | Electrical | `HasWiring` and `HasControls`, then `WiringAccepted` and `ControlsAccepted` for the relevant work |
| `plumbingInterface` | 301.11 | 2026 OPSC | Plumbing | Supply and drainage port reviews |
| `rodentEntry` | 301.17 | 2025 OSSC | Enclosure | `OccupiedUse`, `FoodOrFeedUse`, then `BuildingProtected` and enclosing wall reviews for qualifying rooms |

Use a single occurrence property set `OregonInterfaceReview`. Match its
`RecordRef` to the manifest and set `Regulated` from an independent scope
determination including §§301.1 and 101.2 where relevant. Give each
applicable review a reference and edition, for example
`ElectricalReviewRef` and `ElectricalReviewEdition`. All references are
nonblank IfcIdentifier values. Editions are IfcLabel values. Other fields in
this set are IfcBoolean. Omit unknown answers. False for acceptance means a
documented deficiency. An edition disagreement requires review.

For connection checks, mark `inventoryConfirmed` only after reconciling
the entire installation, including wiring, controls, piping and venting
outside the modeled connections. Every relevant plumbing connection must
be represented. Map every owned port GlobalId in `portRefs` to the
`RecordRef` of its `OregonPortReview`. An empty map needs independent
confirmation that there are no ports. Include `PeerId` and `PeerElementId`
as IfcIdentifier values, `Service` as IfcLabel and `Accepted` as IfcBoolean
for the applicable review. Service values include `power`, `control`,
`potable`, `drain` and `fuelGas`. Document excluded services explicitly
using `nonpotable`, `processDrain`, `otherGas`, `hydronic` or `air`.
Verify the service against the actual use. Review unrecognized combinations.

The adapter follows [IFC port relationships](https://standards.buildingsmart.org/IFC/DEV/IFC4_3/HTML/lexical/IfcRelConnectsPorts.html)
from nested ports or dynamic port attachments. Both ends require distinct,
unique equipment owners and a single connection. Lean checks matching
medium and system, opposite source and sink directions and the supported
service combinations. Ambiguous, branched or bidirectional connections
need further review. A port without geometry contributes no solid to a
clearance survey. Physical elements still require supported geometry.

For a space use `wallRefs` to match each physical IfcWall boundary to an
`OregonWallReview` with `RecordRef` and `Protected`. Set `inventoryConfirmed`
after verifying the enclosure, use classification and all boundary
relationships. Repeated boundaries on the same wall use one review.
Unresolved or virtual boundaries block a positive finding. Include joints,
penetrations and openings in the independent enclosure review.

### HVAC equipment records

Run the [boiler example](../../tools/fixtures/building/equipment.json)
against the first two pages of the [2025 OMSC sample](https://shop.iccsafe.org/media/wysiwyg/material/5130L25-Sample.pdf).

```sh
dist/ifc-env/bin/python tools/building_ifc.py tools/fixtures/building/equipment.ifc tools/fixtures/building/equipment.json --findings-only
```

The synthetic file has six documented issues. The laboratory calibration
is deficient, the plate lacks a serial identifier and operating input
exceeds the site rating. The boiler also sits below the specified utility
level without a protection alternative, penetrates a breakaway wall and
has a seismic installation deficiency. Use `--qualitative` to omit the
measurements and limits.

Key `equipmentReviews` by the GlobalId of the installed equipment. The
profile accepts IfcEnergyConversionDevice subtypes, fans, pumps,
compressors and space heaters. Confirm that the occurrence is mechanical
equipment within OMSC scope. An IfcUnitaryEquipment also enters the
ordinary appliance depth workflow. Select distinct rule names in `checks`
when the evidence covers only part of the record. Omitting that list
requests all eighteen comparisons. Confirm scope and applicable exceptions
for the selected set. Use separate reviews where scope differs.

The project-specific IfcPropertySet `OregonEquipmentReview` belongs to the
occurrence. Its IfcIdentifier `RecordRef` must match the manifest
`recordRef`. Confirm that the inspected item, location and private
documents match using `recordConfirmed`. Use IfcPropertySingleValue
without unit overrides. Neither a type default nor an unverified property
set establishes a field condition. For documented yes or no observations
use IfcBoolean. Omit unknown observations. The [field types](Equipment.lean)
map to `Group.Field` with each initial capitalized, for example
`Program.ListedForUse` and `Plate.AgencyMark`. See the
[IFC example](../../tools/fixtures/building/equipment.ifc).

* **Listing and testing.** Confirm the ordinary use, separate refrigeration
  path and any approved alternate under §301.7. A separate path takes the
  ordinary listing check out of scope. Verify applicability of the labeling
  program independently. The inspection branch requires a plant visit
  observation only when `Program.PlantRequired` is true. Assess agency
  independence, laboratory capability and test personnel separately.
* **Plate.** Record presence and legibility from the inspected plate.
  Confirm all four category flags, including combinations. For absorption
  units resolve the control type to determine whether a minimum rating
  must appear. Include each component identifier in the manifest array
  `components`. Record `Component.<id>.Volts`, `.Phase`, `.Amps` and
  `.Watts` as presence flags. Use identifiers without periods. Missing
  current or power evidence is acceptable when the other is affirmative.
  An incomplete ordinary electrical marking goes to review because its
  permitted marking format needs confirmation. The electric comfort heat
  branch checks voltage, phase and at least one of current or power.
* **Fuel.** Confirm manufacturer suitability and any conversion record.
  For a verified operating range at the installation altitude, set
  `altitudeLimitsVerified` in the manifest. Use nonnegative IfcInteger
  watts in `Fuel.MinimumW`, `Fuel.MaximumW`, `Fuel.InputW` and
  `Fuel.ErrorW`. Supply both rated endpoints. Unknown limits or an
  unresolved conversion cannot be inferred from a nominal heat output.
  The interval proof applies to the reported operating input only.
* **Flood.** Use the lowest equipment point on an upright rectangular
  extrusion with nested cardinal placements. In the manifest provide
  `datumOffsetUm` to add to model Z, the administrator's `utilityLevelUm`
  in that same vertical datum and a nonnegative `bottomErrorUm` covering
  the survey and datum alignment. All are integer micrometres. Signed
  levels are supported. Confirm this vertical reference and the controlling
  low point with `datumConfirmed`. The adapter increases the error bound for
  fractional micrometres. A straddling interval requires review. Below
  the level, verify `Site.ProtectionUsed` and, if applicable, the design
  and installation evidence for each flood effect up to the specified
  level. Coastal wave classification and breakaway wall use have a
  separate check even where flood protection succeeds.
* **Supports and repairs.** Use `Site` observations from qualified reviews
  of vibration isolation, repairs, wind exposure and seismic loading.
  Design and installation have distinct fields. The checks do not
  calculate building loads, verify the underlying certificates or
  infer wall construction from a bounding box.

The [coverage register](../../audit/omsc-2025-access.csv) keeps the
cross-references open, including source-specific alternatives, specialty
code interfaces and independent building code determinations.

### Hood and gas test records

The [2025 OMSC errata](https://www.oregon.gov/bcd/codes-stand/Documents/25omsc-errata.pdf)
change two provisions. Color markings matter. The §507.2.11 deletion
removes the narrow §904.12 citation while retaining a building code
obligation. The Appendix C test provision appears as an insertion. Use
[these checks](MechanicalRecord.lean) only with the corrected edition and
confirmed scope. In particular, confirm Appendix C applies to the work.

The [synthetic example](../../tools/fixtures/building/records.json) reviews
a kitchen hood and a completed gas piping test. The hold in that record is
one second short. The separate pressure and observation checks pass. This
is a document review. Refer field testing, safety decisions and disposition
of deficient records to a qualified professional.

```sh
dist/ifc-env/bin/python tools/building_ifc.py tools/fixtures/building/records.ifc tools/fixtures/building/records.json --findings-only
```

Key `mechanicalRecords` by IfcDistributionSystem ID. Provide the usual
source, edition, scope, exceptions and coordinated coverage evidence.
Identify the exact `members` linked through IfcRelAssignsToGroup. Confirm
`correctionConfirmed` and `recordVerified` after checking the original
record, its applicability and the system membership. Match its private
`recordRef` exactly to the `RecordRef` IfcIdentifier on the system.
Use one occurrence IfcPropertySet with the custom names below and
IfcPropertySingleValue entries. Boolean fields are IfcBoolean. All
measurements are nonnegative IfcInteger counts in the named units.
Do not supply a separate IFC unit or use type defaults.

- **FIREPROTECTION** uses `OregonHoodReview`. Include one USERDEFINED
  IfcAirTerminal with ObjectType `TypeIHood` plus the associated
  IfcFireSuppressionTerminal objects. Record `Installed`, `Automatic`,
  `Approved` and `BuildingCodeVerified`. A missing system requires a
  verified absence and no linked terminal. Missing review data cannot
  establish a deficiency. The reviewer must independently determine
  applicable building code obligations, adequacy and coverage.
- **GAS** uses `OregonGasTest`. Include tested IfcPipeSegment objects
  and any associated IfcPipeFitting or IfcValve members. Record `Welded`,
  `LpGas`, `Nfpa54` and `PerceptibleDrop` as determinations. The NFPA 54
  alternative for LP gas goes to separate review. Record service pressure
  and its uncertainty in thousandths of an inch of water column using
  `ServiceMilliInWC` and `ServiceErrorMilliInWC`. The recorded minimum
  gauge pressure during the uninterrupted hold and its uncertainty use
  `MinimumMilliPsig` and `PressureErrorMilliPsi`. Duration uses
  `HeldSeconds` and `TimeErrorSeconds`. Verify the same hold interval for
  all three checks. Only the customary pressure basis is modeled.

For LP-gas records, [Oregon BCD interpretation 93-79](https://www.oregon.gov/bcd/codes-stand/Documents/interp-93-79-lppermitsinspection.pdf)
defines the delivery boundary. Verify that the test record and all its
linked piping belong to the stated segment. On `OregonGasTest`, provide
`FirstStageConfirmed` (IfcBoolean) and `LpSegment` (IfcLabel). In JSON use
`mechanicalRecord.firstStageConfirmed` and `mechanicalRecord.lpSegment`.
Only `downstream` reaches the OMSC comparison. The `upstream` and
`regulator` branches refer to the fire authority. A `mixed` record needs
review and separate records for the applicable segments. Leave both fields
absent for other fuels. Confirm occupancy and the applicable code independently.
The interpretation also flags utility oversight for systems supplying at
least ten customers. That issue is outside these checks. The public outputs
cite the scope interpretation separately from the original test provision.

The exact 14-inch service boundary and any interval touching it require
review. On either resolved side welded work uses the higher minimums.
The separate observation check uses the low service pressure clause,
including low-pressure welded work. Confirm this reading with the
authority. A missing or inapplicable observation check gives no assurance
about leakage. Review test procedures, instruments, other applicable
requirements and safety independently. No check authorizes operation.

### Hydrogen ventilation

The [2025 OMSC sample, pp. 31–32](https://shop.iccsafe.org/media/wysiwyg/material/5130L25-Sample.pdf#page=3)
supports selected checks under §§304.5–304.5.3. The [example](../../tools/fixtures/building/hydrogen.json)
models a rotated garage survey. The lower opening has 0.14 m² of estimated
free area against 0.15 m² required for its surveyed volume. A change to the
covering can change that result even if the framed opening stays the same.

```sh
dist/ifc-env/bin/python tools/building_ifc.py tools/fixtures/building/hydrogen.ifc tools/fixtures/building/hydrogen.json --findings-only
```

Use `hydrogenRooms` keyed by USERDEFINED IfcSpace with ObjectType
`HydrogenRoom`. Confirm that its single rectangular solid spans the entire
applicable floor and volume with `roomConfirmed`. Include the usual six
disciplines, scope, edition, exception and source evidence. The reviewer
identifies the indoor operation (`generation`, `refueling` or `both`) and
facility (`private`, `public`, `parking`, `repair`, `fuel` or
`communicating`). Use the last only for a nonliving space opening directly
into a private garage. Verify the combined extent separately. Refer
irregular spaces or incomplete surveys to review.

- **Natural.** Set `method` to `natural`. For generation, verify
  `generatorsConfirmed`, a private `ratingsRef` and `generatorRatings`
  mapping each HydrogenGenerator marker ID to a positive integer rating.
  This implementation sums installed ratings. Verify that interpretation
  before relying on it. Select the printed SI or US comparison explicitly
  and use the corresponding rating units in the [API](../../API.md#building-checks).
  Volume and floor area come from geometry. Provide `volumeErrorUm3`,
  `floorErrorUm2` and total `outputError` in the same units as their values.
- **Natural openings.** Confirm a single `unducted` pair with
  `pairConfirmed`. Each of `high` and `low` names a surveyed `opening`
  (USERDEFINED IfcSpace, ObjectType `HydrogenAirOpening`) across an entire
  rectangular `wall` (IfcWall) thickness. Verify `exteriorConfirmed`,
  `permanent`, `outdoors` and any `fixedOpen` covering. These survey volumes
  describe the apertures in an uncut wall envelope. The model cannot
  establish actual unobstructed outdoor communication. Verify this on site.
  Supply `dimensionErrorUm` and `areaErrorUm2` bounding each derived
  dimension and area. Review ducts, multiple pairs and nonrectangular walls
  separately.
- **Coverings.** Use a documented `netUm2` and private `ratingRef` when
  known. Otherwise use `screen` equal to `bare` for an unobstructed opening.
  Only use `designAndAreaUnknown` with `woodLouver`, `metalLouver` or
  `metalGrille` after verifying the fallback applies. [Lean](Hydrogen.lean)
  uses the smaller available area. It rounds the required area up and
  includes uncertainty from volume and rounding in the comparison.
- **Ignition.** For `natural` and `mechanical`, list `ignitionSources`,
  confirm completeness with `ignitionConfirmed` and bound the combined
  elevation difference with `ignitionErrorUm`. Use USERDEFINED
  IfcBuildingElementProxy solids tagged by ObjectType `IgnitionSource`
  and `HydrogenGenerator` for ignition and generation markers respectively.
  The highest ignition marker top governs. The natural ceiling setback
  boundary goes to review on equality. For mechanical ventilation confirm
  `outletsConfirmed` and identify all `outlets` as IfcAirTerminal grilles,
  louvres or registers with ObjectType `Exhaust`. The lowest bottom governs.
  Mechanical airflow under §502.16 remains unverified.
- **Engineered.** For `engineered` supply the actual `approved` decision
  and a private `approvalRef`. The check only records the disposition.
  Verify engineering adequacy, listing, manufacturer instructions and
  field performance independently for every method.

### Roof edges and open walking surfaces

The [§304.11 example](../../tools/fixtures/building/guard.json) checks an
air handler and a hatch against one guard on a rotated slab. The guard
passes the end check for the air handler. Its two ends each need another
100 mm for the wider hatch. Run the example with

```sh
dist/ifc-env/bin/python tools/building_ifc.py tools/fixtures/building/guard.ifc tools/fixtures/building/guard.json --findings-only
```

Each item in `guardSurveys` covers one subject and one exposed edge. Supply
the six-discipline coverage declaration and the usual edition, scope,
exception and source evidence. Confirm the following facts independently.

- Identify an IfcUnitaryEquipment with `serviceRequired` true or the actual
  hatch footprint using a USERDEFINED IfcSpace named by ObjectType
  `RoofHatchOpening`. The hatch survey starts at the upper surface.
- Identify the upper IfcSlab as `surface` and choose its solid's local
  `edge` (+X, −X, +Y or −Y, using ASCII signs). The `below` slab must
  span the edge and extend beyond it. Set `edgeConfirmed` only after
  verifying exposure, walking level and the actual first surface below.
  Supply `distanceErrorUm` and `dropErrorUm` separately.
- Set `work` to `ordinary` or, for qualifying service equipment only,
  `lawfulExisting` for maintenance, repair or replacement of equipment
  lawfully installed at adoption. Set `anchorage` true only for verified
  installed fall arrest or restraint connectors meeting ANSI/ASSP Z359.1.
  Document either exception with a private `exceptionRef`. Review other
  exceptions separately.
- List every IfcRailing in `rails`. This adapter supports one continuous
  run of flush GUARDRAIL strips with identical rectangular footprints
  spanning the subject. Confirm the complete guard survey, including all
  apertures, with `guardConfirmed`. An empty list requires verified absence.
  Missing or unlisted rails cannot prove absence. Use `unitBasis` and an
  `errorUm` bound covering all derived guard dimensions.

The [Lean trigger](Guard.lean) uses the nearest horizontal setback and
the vertical drop. A setback interval touching 10 ft goes to review
unless the drop independently excludes the check. The opening check
includes the gap at the walking surface. A sphere fitting exactly fails.
The reported adjustment uses whole micrometres and assumes unchanged
uncertainty. Obtain a practical construction tolerance from the designer.
Review structural loading, post layouts, irregular openings, additional
edges and other required protection separately. Confirm each exception
independently of the model.

### Appliances in pits

The [§303.7 example](../../tools/fixtures/building/pit.json) uses a rotated
appliance. All four general wall setbacks pass. The west-facing controls
have only 760 mm of excavation, leaving a 2 mm shortfall in that branch.
The automatic depth survey has its own uncertainty and working-space scope.

```sh
dist/ifc-env/bin/python tools/building_ifc.py tools/fixtures/building/pit.ifc tools/fixtures/building/pit.json --findings-only
```

For [OMSC §303.7](https://shop.iccsafe.org/media/wysiwyg/material/5130L25-Sample.pdf#page=3)
use `appliancePits` keyed by a USERDEFINED IfcSpace with ObjectType
`AppliancePit`. Model the interior after lining, from the verified floor
to the horizontal adjoining grade. Identify `appliance` in the equipment
schedule and a `floor` IfcSlab spanning the pit with its top at the survey
base. Confirm the complete rectangle with `pitConfirmed`. Verify the
appliance face in its own frame before setting `controlSideConfirmed`.
Nonrectangular excavations, varying grade and uncertain wall assignments
need review.

Use `gradeConfirmed` to confirm the top datum and `gradeErrorUm` to bound
uncertainty in the floor-to-grade depth. The lining condition applies
only above the selected depth threshold. When it applies, identify the
four IfcWall IDs in `linings`. Each must bound one entire side from the
floor up. Confirm concrete or masonry and lateral capacity with
`liningVerified`. Missing walls, unverified strength or a wall ending
below grade require separate review. The adapter records the lowest
nonnegative projection only after validating all four sides. Supply
`errorUm` for the dimensions and lining-top survey relative to the floor.
Lean adds the grade uncertainty for the lining comparison. The adapter
adds one micrometre for fractional measurements in each error group.

Supply `soilSeparated` and `floodApproved` from separate project evidence.
True for flood protection requires a nonblank private `approvalRef`.
Use false for a confirmed deficiency and leave unresolved facts unset.
The two declarations are reviewed independently of geometry. The code
cannot verify the approval, soil conditions or structural calculations.

### Appliance installation heights

Run [the installation survey](../../tools/fixtures/building/mounting.json)
against [the synthetic IFC4 model](../../tools/fixtures/building/mounting.ifc).

```sh
dist/ifc-env/bin/python tools/building_ifc.py tools/fixtures/building/mounting.ifc tools/fixtures/building/mounting.json --findings-only
```

Use `applianceElevations` keyed by the IfcUnitaryEquipment GlobalId and
then rule name. Supply a scoped equipment record and a private source
reference per check. Select `unitBasis` (US or SI) and give `gapErrorUm`
for the entire vertical difference, including model and survey error.
Set `datumConfirmed` only after checking the applicable floor or adjoining
grade and appliance extent. A survey of a sloped floor, varying grade,
nonrectangular equipment or ambiguous openings needs separate review.
Use the [Oregon sample](https://shop.iccsafe.org/media/wysiwyg/material/5130L25-Sample.pdf#page=3)
and check [issued corrections](https://www.oregon.gov/bcd/codes-stand/Documents/25omsc-errata.pdf).
Resolve OMSC scope first, including the boundary with ORSC.

**Ignition sources.** For §304.3 set `kind` to `hazardous`, `public`,
`private`, `repair`, `fuel`, `parking` or `communicating`. The last
classification needs a separate determination about nonliving space and
direct communication with a private garage. Confirm the listing determination
with `vaporResistantListing`. Only a qualifying listing excludes the check.
Otherwise set `sourcesConfirmed` after identifying every ignition source.
Use the supporting floor IfcSlab as `datum` and list in `sources` the
IfcBuildingElementProxy markers with ObjectType `ApplianceIgnitionSource`.
Their bases represent the lowest source elevations. The adapter checks that
every intersecting marker is listed and wholly inside the appliance. The
lowest governs. A model cannot determine whether all actual sources were tagged.

**Garages.** Use the garage floor IfcSlab as `datum`. Select `kind` of
`public` for the §304.6 vehicle-area branch or `private` for the §304.7
garage or carport branch. Resolve `impactException` explicitly. A claimed
exception requires review of physical protection, §304.3 and Figure 304.6.
For the public branch confirm `vehicleBelow`. When true, provide all of
the following.

* Enter the documented floor-based `manufacturerMinimumUm` and set
  `instructionsConfirmed`. Resolve other manufacturer limits separately.
* Supply each clear opening in `doors` as a USERDEFINED IfcSpace with
  ObjectType `GarageVehicleOpening` sharing the floor datum. This profile
  supports one garage per survey. Every tagged opening must be included.
  Set `doorsConfirmed` after matching the complete vehicle opening schedule.
* Provide `doorErrorUm` bounding the error in each height. Lean uses the
  largest of the base requirement, the manufacturer value and the tallest
  opening with the prescribed margin. Adding the opening error to the
  appliance gap error gives a conservative comparison even if the governing
  opening changes. The example has a 3,000 mm clearance and a 3,055 mm
  minimum. With 2 mm opening uncertainty the measured target is 3,057 mm.

**At grade.** For §304.10 use a USERDEFINED IfcSpace with ObjectType
`AdjoiningGrade` as `datum`. Its base represents the verified horizontal
grade plane spanning the footprint. Confirm `supportConfirmed` and
`instructionsConfirmed` against the actual installation. Select `suspended`
for a suspended appliance and `pad` for direct bearing. In the latter case
identify the `pad` IfcSlab, which must span and touch the equipment base.
Confirm `levelConfirmed` and `materialConfirmed` for a level slab of concrete
or other approved material. This check excludes structural design.

The adapter adds one micrometre to the applicable error for fractional
measurements. Unsupported or incomplete named geometry blocks the numerical
check. These vertical checks use specific surveyed objects. They cannot
establish general collision clearance or validate the entire installation.

### Appliance service footprints

Use [the service-area example](../../tools/fixtures/building/service-area.json)
to check both dimensions together. The individual depth and width checks
remain useful for diagnosis. Passing them separately cannot establish that a
single clear rectangle fits.

```sh
dist/ifc-env/bin/python tools/building_ifc.py tools/fixtures/building/service-area.ifc tools/fixtures/building/service-area.json --findings-only
```

In the example a duct leaves 1,400 mm of width for the first 700 mm of
depth. A narrower strip of 740 mm continues to 1,200 mm. The largest
usable square therefore has side 740 mm. With ±1 mm uncertainty, a new
layout needs 763 mm measured in both directions within one rectangle.

Use one `applianceService` entry per USERDEFINED IfcSpace with ObjectType
`ApplianceWorkingSpace`. Link the `appliance` to its equipment record and
`floor` to one IfcSlab covering the survey with its top at the survey base.
The adapter checks full-height intrusion across that region. It measures the
strip containing the verified face midpoint at each obstacle front and the
survey end. Contact at the far boundary is allowed. Fractional micrometres
add one to the supplied `profileErrorUm` bound on both dimensions.

* Set `serviceSideConfirmed` only if the midpoint of `serviceFace` (+Y or
  -Y in the appliance frame) is the correct service point. Use
  `applianceLocation` of `control` for §306.1 with the equipment's control
  face. Check `attic` (§306.3) or `underfloor` (§306.4) separately at the
  relevant front or service face.
* Set `levelConfirmed` after verifying the surface and `footprintConfirmed`
  only for a complete survey of usable extent and relevant vertical range.
  The method assumes stable overlap and contact classifications. Leave these
  unconfirmed for incomplete surveys, uncertain contacts or unsupported
  shapes. A rectangular solid alone cannot verify field conditions.
* For both special locations, document `directAccessException` for service
  and removal through the opening. True excludes this attic footprint
  branch only. Underfloor service space still needs verification with
  `accessOpen` true. The footprint check never establishes the exception
  by itself. Check removal, general access and manufacturer instructions
  separately against the [integrated Oregon source](https://shop.iccsafe.org/media/wysiwyg/material/5130L25-Sample.pdf#page=6).

### Appliance removal, maintenance and attic lighting

[ServiceAccess.lean](ServiceAccess.lean) covers additional conditions on
[printed page 34 of the Oregon sample](https://shop.iccsafe.org/media/wysiwyg/material/5130L25-Sample.pdf#page=6).
Use the [attic model](../../tools/fixtures/building/access.ifc) with its
[review](../../tools/fixtures/building/access.json) or the [dwelling
model](../../tools/fixtures/building/dwelling-access.ifc) and
[review](../../tools/fixtures/building/dwelling-access.json).

```sh
dist/ifc-env/bin/python tools/building_ifc.py tools/fixtures/building/access.ifc tools/fixtures/building/access.json --qualitative
dist/ifc-env/bin/python tools/building_ifc.py tools/fixtures/building/dwelling-access.ifc tools/fixtures/building/dwelling-access.json --findings-only
```

In the attic example a replacement method would remove an unrelated duct.
One repair method compromises a rated assembly but a second one preserves
it. The appliance fits the nominated passage and hatch. The switch at the
opening controls the wrong light. Changing the connection from the remote
light to the local one resolves the lighting comparison. The dwelling example
uses a vertical opening and the reviewed open-door service configuration.

Key `accessReviews` by the distribution element GlobalId. List the applicable
selectors under `checks`. Confirm the edition, scope, exceptions,
`inventoryConfirmed`, `recordConfirmed` and model coverage. Match the private
`recordRef` to the occurrence property set `OregonAccessReview`. Each
record in this profile uses `RecordRef` as IfcIdentifier. Flags are
unitless IfcBoolean. The checks are independent. An incomplete geometry
survey can still support a documented maintenance review.

#### Work plans

For `serviceDisruption`, associate IfcTask instances with the appliance
through IfcRelAssignsToProcess. Give each task the ObjectType
`ApplianceAccessPlan`. Map every assigned plan GlobalId to its private
record reference in `taskRefs`. Each task needs an `OregonAccessPlan`
property set with an IfcLabel `Operation` of `inspection`, `service`,
`repair` or `replacement`. Record the feasibility and effects of that
whole method using `Feasible`, `DisablesRating`, `RemovesConstruction`
(permanent work), `RemovesAppliance` (another unit), `RemovesVenting`,
`RemovesUnrelatedPipe` and `RemovesUnrelatedDuct`.

Lean requires an acceptable method for each activity. Missing activities
need evidence. Before returning a failure for an activity with no acceptable
method, the reviewer must confirm `AlternativesComplete` on the appliance.
Otherwise the result calls for review. The notice describes effects of
proposed methods only for activities lacking an acceptable option.

#### Straight removal path

For `removalFit`, identify the largest appliance in the attic or underfloor
space. Supply `applianceLocation`, the `route` and `opening` survey IDs,
`widthAxis`, opening `plane` and `errorUm`. Use the same IfcSpace roles
as the [route](#appliance-access-routes) and [opening](#appliance-openings-floors-and-lining)
checks. Match the IDs to `RouteId` and `OpeningId` as IfcIdentifier on
the appliance. Confirm `LargestConfirmed`, `OrientationConfirmed` and
`TransferConfirmed` after reviewing the inventory, fixed orientation and
actual ability to handle the unit through the transition. Include any
protrusions in the surveyed body. An uncertain choice of largest unit needs
review. If different units govern different dimensions, check each one.

The clear passage must meet the unit and the opening on a common centerline.
The adapter transforms both solids into the passage frame and checks the
full passage and aperture for intrusions. A floor or ceiling hatch also
needs a clear transfer volume spanning the passage height. For a hatch,
Lean checks body width and depth at the opening. A vertical opening uses
body width and height. Both require passage width and height together.
The survey assumes upright rectangular extrusions and confirmed contact
relationships. A proposed orientation can fail even if another plan works.
Check ordinary opening minima, service area, walkway, floor, exceptions and
handling beyond the modeled transition separately.

Use a single combined error bound in micrometres for each dimensional
comparison. Rounding adds one micrometre when any dimension is fractional.
All margins must cover this error to pass. A definite shortfall in any
dimension fails the selected plan. Remaining overlaps need review.
`--findings-only` gives each failing dimension, measured value, target
and increase at unchanged error. `--qualitative` omits those quantities.

For `dwellingAccess`, first establish OMSC scope and `DwellingEligible`
for the particular space within a dwelling. Verify ORSC applicability
separately. Use `room`, a vertical access opening, a floor-mounted unit,
a `floor` IfcSlab supporting the whole passage, `serviceFace` (+Y or -Y)
and `unitBasis` (US or SI). The clear passage doubles as the service
survey in this profile. It must abut the verified service side. Record
`AccessOpen`, `Level` and `ServiceSideConfirmed` against the actual
open-door configuration. The selected width applies across the passage
and its entrance. The working height accounts for the appliance height.
Check general control-side clearance separately. A failed exception
requires evaluating ordinary room access or a different proposal.

#### Electrical evidence at an attic opening

For `atticElectrical`, identify the required `opening` and matching
`OpeningId`. Confirm `LocationsConfirmed` and `ConnectionsConfirmed`
only for a complete location and control survey. `ElectricalReview`
records the applicable electrical code determination. Do not infer proximity
from an arbitrary distance or treat sharing a circuit as switch control.

Map every IfcSwitchingDevice, IfcLightFixture and IfcOutlet in the
coordinated export to its reviewed reference in `deviceRefs`. Each
`OregonAtticDevice` occurrence record names `ApplianceId` and `OpeningId`
as IfcIdentifier and gives `AtOpening` for switches or `NearAppliance`
for lights and outlets. This profile uses one appliance and opening per
device survey. The adapter accepts toggle, dimmer, momentary and selector
switches at the opening and counts power outlets only. Use a directed
IfcRelConnectsElements named `ControlsLuminaire` from switch to fixture
for each verified control. This name and the property sets are project
conventions. Missing or reversed records require a corrected survey.
The private trace retains record IDs and control links.

### Residential appliance access

For new construction under the 2023 ORSC see
[M1305.1.2 and M1305.1.3](https://www.oregon.gov/bcd/codes-stand/Documents/23orsc-summaryofamendments.pdf#page=163)
including the continuation on PDF page 164. Oregon's
[interpretation 08-02](https://www.oregon.gov/bcd/codes-stand/Documents/interp-08-02-applianceaccess.pdf)
directs access for these residential mechanical appliances to the ORSC.
Review other electrical equipment and electrical installation rules separately.

Use the [attic](../../tools/fixtures/building/attic.residential.json),
[underfloor](../../tools/fixtures/building/underfloor.residential.json)
or [service](../../tools/fixtures/building/service-area.residential.json)
manifest with the matching IFC. For example

```sh
dist/ifc-env/bin/python tools/building_ifc.py tools/fixtures/building/attic.ifc tools/fixtures/building/attic.residential.json --findings-only
```

In `equipment` choose `rule` equal to `homeAccess` for the IfcUnitaryEquipment.
Link at least one survey for it. Set the edition on both to `2023 ORSC`.
For each survey assert `newStructure` and the location. Existing structures
need review of removal and replacement through the opening. The profile
uses the geometry conventions below with these residential conditions.

* In `applianceRoutes`, the long route exception depends on the same
  clear profile across the entire length. A qualifying attic still has
  a cap. A qualifying underfloor route has no length cap. The
  underfloor lining check measures the lesser extension above grade.
  Verify materials and structural resistance separately.
* In `applianceOpenings`, survey clear dimensions in an attic.
  Underfloor surveys require `roughFrameConfirmed` and the rough frame
  dimensions. Verify unobstructed removal independently.
* In `applianceService`, nominate one service point per survey. Verify
  every required side and check the equipment instructions. Claim
  `directAccessException` only after verifying service and removal
  through the opening. Underfloor access also needs `accessOpen`
  confirming a level service area with access open. The service area
  remains subject to review even if no passage is required.

#### Residential removal and electrical evidence

Use [accessReviews](#appliance-removal-maintenance-and-attic-lighting)
for the largest appliance and its electrical devices. Require
`newStructure` true and `directAccessException` false. The
[attic example](../../tools/fixtures/building/access.residential.json)
pairs with `access.ifc`. The opening switch controls a remote light.
In the [underfloor example](../../tools/fixtures/building/home-access.json)
with `home-access.ifc`, the switch controls the local light, but the
appliance misses the nominated hatch width by one millimetre.

* `homeRemoval` compares the verified transport orientation to the
  passage and the clear hatch or door. A nominally adequate rough
  opening does not establish a usable removal path. Verify the turn
  or lift at the opening independently.
* `homeAtticPower` and `homeUnderfloorPower` trace the connection from
  the opening switch to a nearby light. Both require a nearby power
  outlet and a separate affirmative electrical review. Underfloor
  devices use `OregonUnderfloorDevice` in place of `OregonAtticDevice`
  with identical fields. The proximity evidence comes from inspection.
  Review actual switch operation, safety and wiring separately.

These examples screen individual access conditions. Review alternative
methods and remaining installation requirements independently.

### Appliance access routes

The [attic example](../../tools/fixtures/building/attic.ifc) and
[manifest](../../tools/fixtures/building/attic.json) exercise a rotated,
8 m straight route. The survey includes enough headroom and width for the
extended attic branch. Lowering the ceiling to 1,800 mm returns it to the
ordinary branch. Run with

```sh
dist/ifc-env/bin/python tools/building_ifc.py tools/fixtures/building/attic.ifc tools/fixtures/building/attic.json --findings-only
```

In `applianceRoutes`, key each survey by its IfcSpace GlobalId. Use
USERDEFINED spaces with ObjectType `ApplianceRoomAccess`, `ApplianceAtticAccess`
or `ApplianceUnderfloorAccess` and matching `applianceLocation` of `room`,
`attic` or `underfloor`. Use a nominated straight centerline, a `widthAxis`
in the solid frame, an `appliance` ID and a documented `unitBasis` (US or SI).
Confirm the entire span from the opening to the appliance, its usable surface,
orientation, extent and unobstructed endpoints with `routeConfirmed`. The
adapter checks that one end meets the appliance. It cannot infer the other
endpoint from a hatch or establish suitability for moving equipment.

Width is the widest continuous clear strip across the surveyed height.
Height is the lowest obstruction across the surveyed width. Each describes
the selected rectangle only. A failure on an oversized survey warrants
checking alternative strips. For length the adapter requires an unobstructed
rectangle and `profileConfirmed` covering the full available passage profile.
Do not combine maxima measured at different locations. Include survey and
model precision in the uncertainty. Leave uncertain contacts unconfirmed.

Use `directAccessException` only for a confirmed determination on exception 1
in §§306.3 or 306.4. This includes service and removal through the opening
and, for underfloor installations, the required service space with access
open. True exempts the passage checks only. False selects the passage rules.
Exclude dwelling exceptions and residential-code projects from these checks.

The [printed §306.4 exception 2](https://shop.iccsafe.org/media/wysiwyg/material/5130L25-Sample.pdf#page=6)
pairs six feet with 1,929 mm. The [state errata](https://www.oregon.gov/bcd/codes-stand/Documents/25omsc-errata.pdf)
does not address this discrepancy. The [Lean selector](Mechanical.lean)
requires agreement before removing the underfloor length cap and routes
disputed heights to review when they affect the result. An inapplicable
length cap leaves the other checks in place. Check removal fit, service space, lighting and structural support separately.

### Appliance openings, floors and lining

Use `applianceOpenings` to identify a USERDEFINED IfcSpace of ObjectType
`ApplianceAccessOpening`. Identify its `appliance`, `applianceLocation`,
`unitBasis` and clear `plane` (XY, XZ or YZ in the extrusion frame). Set
`openingConfirmed` only after verifying the clear rectangular prism through
the entire thickness and that it serves this appliance. Any intrusion requires
a new survey. The dimensions are sorted, so rotating a rectangular opening
does not interchange its limits. An exception for direct service through
the opening does not remove either opening check. Use [removalFit](#straight-removal-path) for a separate assessment of
the largest appliance. These spaces represent clear surveys.
Actual model voids and cut solids still require separate geometry review.

The attic route additionally checks `floor`, an IfcSlab spanning the whole
centerline with its top at the route base. Confirm material and continuity
via `solidFloorConfirmed`. The check measures the single deck's transverse
width. Multiple panels and steps need a separate survey.

The [underfloor model](../../tools/fixtures/building/underfloor.ifc) and
[manifest](../../tools/fixtures/building/underfloor.json) check the lower of
two lining tops against a level adjoining grade. The walls meet the height
test but intrude into the appliance's control-side space. In the route entry
supply the `serviceSpace` IfcSpace of ObjectType `ApplianceWorkingSpace` and
the two full-length IfcWall IDs in `linings`. Supply `adjoiningGradeUm` in
the model's vertical frame and `gradeErrorUm` covering survey and datum
uncertainty. Set `gradeConfirmed` only after verifying that both floor
elevations and this constant grade apply. The deeper of the passage and
service space controls. Grade error is also added to the uncertainty in
the wall extension. Check lining material and lateral strength separately.
A wall ending below grade requires signed elevation review.

### Residential escape openings

The [October 2024 Oregon amendment](https://www.oregon.gov/bcd/codes-stand/Documents/23orsc-R310-amend.pdf)
controls this R310.1 branch of the **2023 ORSC**. Confirm that edition and
amendment for the project. Read the redline with the earlier
[May errata](https://www.oregon.gov/bcd/codes-stand/Documents/23orsc-errata.pdf).
The amendment deletes the 36-inch width language and exception 3. Plain text
extraction retains both deletions. Neither is used here.

```sh
dist/ifc-env/bin/python tools/building_ifc.py tools/fixtures/building/escape.ifc tools/fixtures/building/escape.json --findings-only
```

The [sample schedule](../../tools/fixtures/building/escape.json) documents
a fixed window and an operable door to a hallway. No opening qualifies.
Changing the window to an operable design is one option to investigate.
Recheck the actual clear dimensions, sill, discharge point and any other
applicable conditions before accepting a change.

* Supply one `escapeRooms` entry per reviewed IfcSpace. Use `sleeping`
  outside basements, `basementSleeping` per basement sleeping room,
  `ordinaryBasement` for the entire basement without sleeping rooms or
  special uses, or `habitableAttic`. Assess each applicable space independently.
  Refer shelters, mechanical-only basements, ambiguous boundaries and
  combinations outside these classifications to review.
* Confirm `amendmentConfirmed`, `scheduleConfirmed` and coverage only after
  reconciling the model with a complete survey. The adapter compares the
  supplied schedule keys with unique physical IfcRelSpaceBoundary links to
  IfcWindow and IfcDoor objects. Include internal doors. Missing boundaries,
  duplicate links, unfilled opening references and schedule mismatches block
  a numerical finding. A wall without a direct opening link cannot prove a
  wall has no windows. A verified empty schedule needs actual room boundaries.
* Document `operable`, `otherCriteriaMet` and `destination` for every
  candidate. Use `publicWay`, `connectedYard` or `connectedCourt` for
  an exterior opening with a verified direct destination and connection
  to a public way. Use `other` for a known disqualifying destination.
  Leave unknowns unset. This check uses room relationships and reviewer
  evidence. It does not measure opening geometry or survey outdoor routes.
* For basement bedrooms verify `dwelling13D`. With confirmed protection,
  provide the number of distinct qualifying basement routes in `r311Routes`.
  Two routes, or one with a separate basement-wide confirmation of an
  eligible opening (`basementOpening`), take the individual room check out
  of scope. Review sprinkler installation and route eligibility separately.

### Residential sleeping lofts

The [Oregon amendment](https://www.oregon.gov/bcd/codes-stand/Documents/23orsc-sleepinglofts-ladders-amend.pdf)
applies to the 2023 ORSC from January 1, 2026. Confirm its application to
the project in `amendmentConfirmed`, including the technical edition elected
during the [residential transition](https://www.oregon.gov/bcd/codes-stand/Pages/residential-structures.aspx).
The 2026 Chapter 1 has its own effective dates. Verify the sleeping use,
intermediate level and open side under R202. These checks do not determine
story count or authorize omission of egress or sprinklers.

Use the [sample manifest](../../tools/fixtures/building/loft.json) with the
[IFC4 fixture](../../tools/fixtures/building/loft.ifc). Key `sleepingLofts`
by the FLOOR IfcSlab representing the entire rectangular loft assembly.
Confirm its bounds, finish elevations and `depthAxis` (local X or Y) via
`footprintConfirmed`. Supply `permanentEgress`, `unitBasis` and the uncertainty
bounds below. Lean checks the depth and area exceptions before computing any
finding. Boundary uncertainty requires review.

* Supply `depthErrorUm` and `areaErrorUm2` in micrometres and square
  micrometres. Bound the total area error and the error of any subset of
  ceiling zones. The maximum accepted floor area is strictly below the cap.
* List horizontal CEILING IfcCovering IDs in `ceilings`, with
  `ceilingConfirmed` and `heightErrorUm`. The clipped rectangles must cover
  the deck exactly once. Unresolved obstructions, slopes and incomplete
  partitions cannot establish either upper height check.
* Identify the lower FLOOR slab in `floorBelow`. Set `belowConfirmed` only
  with a verified finish datum and relevant obstructions in the coordinated
  model. `belowErrorUm` bounds the minimum clear height. The sample duct
  reduces clearance by 150 mm and leaves a 34 mm shortfall on the SI basis.
* Supply the enclosing IfcSpace as `room`, with `roomConfirmed` and
  `roomErrorUm2`. Confirm the unit's NFPA 13D system (`dwelling13D`) and
  absence of other lofts or mezzanines opening to this room (`singleLoft`).
  Failure of the area exception leaves R325.3 for review.

[Residential.lean](Residential.lean) proves the strict area conversion and
bounds for both area ratios with denominator uncertainty. Inputs reflect
model precision and site evidence. Zero error is for exact examples. See
the [R332 inventory](../../audit/orsc-2023-lofts.csv) for remaining checks.

### Sleeping loft ladder

The [ladder fixture](../../tools/fixtures/building/ladder.ifc) adds eight
rungs to the [loft survey](../../tools/fixtures/building/ladder.json). Its
fifth load rating is below the SI minimum. Use `ladder` inside the corresponding
`sleepingLofts` entry. List `rungs` by GlobalId from bottom to top. Each is
a USERDEFINED IfcMember with ObjectType `LadderRung`. The single rectangular
extrusion represents the usable part of the rung, with width along local X.
Confirm the list covers every rung of this installed exit ladder, the ends
serve the correct levels, centers follow the rails, and the modeled widths
exclude attachments and rails before setting `complete`.

The adapter checks horizontal alignment and a constant inclination from the
rung centers. The reviewer must settle whether the pitch is measured between
centers along the rail (`pitchBasis: "rail"`) or vertically (`"vertical"`).
Use `widthErrorUm`, `pitchErrorUm` and `angleErrorMilliDegrees` to bound each
measurement including placement uncertainty. The adapter adds one micrometre
for inexact square roots and one millidegree for angle calculation. The spread
comparison allows errors in both the widest and narrowest intervals. Lean
checks inclination by deviation from the midpoint of the permitted range.

For load ratings, use the occurrence property set `OregonRungRating` on
each member with a unitless IfcInteger named `RatedLoadGrams` (SI) or
`RatedLoadMilliLb` (US). Use documented ratings on the published basis.
Set `ratingsConfirmed` only with evidence covering every rung as installed.
The software compares declared load ratings and performs no capacity analysis.
Missing ratings leave the geometric comparisons available. Review handholds,
supports, approach, landing and general egress requirements separately.

### Appliance installation and combustibles

The [Oregon sample, printed pages 31–33](https://shop.iccsafe.org/media/wysiwyg/material/5130L25-Sample.pdf#page=3)
and [section register](../../audit/omsc-2025-access.csv) identify the
scope of these experimental checks. [Installation.lean](Installation.lean)
uses reviewed facts. The IFC adapter also measures clearance and follows
service relationships. Neither step independently verifies a listing,
a manufacturer instruction, a field condition or the applicable code edition.

Run the [installation example](../../tools/fixtures/building/installation.ifc)
with its [manifest](../../tools/fixtures/building/installation.json).

```sh
dist/ifc-env/bin/python tools/building_ifc.py tools/fixtures/building/installation.ifc tools/fixtures/building/installation.json --qualitative
```

The synthetic inspection lacks site instructions. The boiler serves
another room and its marking omits the service area. A drawer can also
reach too close to the boiler. The notice explains each issue and suggests
a correction without disclosing the asset, reviewer, dimensions or
equipment ratings. For sizing, use `--findings-only`. The simulated drawer
has 600 mm clearance at rest and 300 mm at full travel. The supplied
listing minimum is 350 mm, so the designer needs 51 mm more measured
separation at the same 1 mm uncertainty. These are invented project inputs.
The target addresses this gap alone. Recheck the entire layout after moving anything.

#### Review record

Key `installationReviews` by the installed distribution element GlobalId.
Confirm the edition, scope, exceptions, coverage, `inventoryConfirmed`,
`recordConfirmed` and the exact private `recordRef`. Attach a single
occurrence property set named `OregonInstallationReview` with matching
`RecordRef` as IfcIdentifier. Use unitless IfcBoolean values unless
otherwise indicated. Omitted decisive observations block a pass.

| Check | Reviewed observations |
| --- | --- |
| Installation | `ApprovalTerms`, `ListingTerms`, `ManualTerms`, `OtherCodeTerms` after resolving conflicts, and `ManualOnSite` at inspection |
| Garage connection | `FuelFired`, `ParkingConnection`, `GarageException` verified under §304.6, `Doorways` as IfcInteger for one connection, `Vestibule` for a two-door route or `ElevatedSources` verified under §304.3 for a single door. Review additional connections separately. |
| Hazard | `IgnitionSource`, `RestrictedArea` for the reviewed Group H or control area and `OpenHazard` for the relevant materials and operations |
| Hydrogen | `Hydrogen`, installation and location under `ListingTerms` and `ManualTerms`, `GarageScope` including qualifying communicating rooms, and `VentilationPath` as IfcLabel with `natural`, `mechanical`, `engineered` or `absent`. Verify performance separately. |
| Room protection | `PlantRoom` for a boiler or furnace room and `BuildingProtection` from the applicable building code review |
| Marking | `PermanentMark`, `MarkingApproved`, `UniqueAsset` and `IdentifiesAreas` for all served areas |

For marking, confirm `systemsConfirmed` in the manifest only when each
direct IfcSystem assignment describes service by this appliance and each
area corresponds to one IfcSpace. The adapter compares the containing
space with all spaces linked through IfcRelServicesBuildings. Missing
links, ambiguous containment or a building-level target leave the check
unresolved. The marking itself needs a field review.

#### Uniform combustible clearance

For a heat source confirm `HeatProducing`, `SameBasis` and
`UnrestrictedMotion`. The latter includes full travel, projections,
shelving and fabrics with any travel-limiting devices disregarded. Set
`Reduction` to false only after excluding reductions under §308.
Supply `CodeUm`, `ListingUm` and `ManualUm` as IfcInteger values in
micrometres. Zero requires verified absence of a larger minimum from that
source. Only use this profile when each minimum applies uniformly to the
same surfaces using shortest straight-line distance. Lean compares the
largest of these minima. Different directional rules, other conflicts and
reduced clearances need separate review.

Use the coordinated discipline inventory and give the combined relative
measurement uncertainty in `errorUm`. Classify every other solid by
GlobalId under `objects`. The accepted values are `noncombustible`,
`fixed`, `envelope` for a conservative outer bound of unrestricted
motion, or a translation such as `{"slide":"+Y","travelUm":300000}`.
The translation begins at the model position and follows one signed
local axis of the moving solid. The adapter measures to the whole swept
prism in the appliance frame. Unsupported geometry, missing inventory or
an empty set of measured gaps cannot establish clearance.

Each distance rounds down to whole micrometres. If any rounding occurs
the adapter adds a micrometre of uncertainty. Lean requires every lower
bound to meet the minimum. Failure requires an exact fixed or swept solid
whose upper bound falls short. An enclosing box alone may include
unreachable points, so a short gap to that box needs review.
These proofs assume accurate classifications, motion and geometry.
The private trace links each distance to its IFC object.

### Appliance locations and combustion air

The [2025 OMSC sample, printed pages 30–31](https://shop.iccsafe.org/media/wysiwyg/material/5130L25-Sample.pdf#page=2)
covers equipment placement and several distinct location checks.
[Location.lean](Location.lean) compares the surveyed appliance and each
combustion-air intake with the room inventory. The existing pit checks
address §303.7 separately. Listings, occupancy, air supply, approvals,
physical protection and other referenced provisions still need independent
review. In particular, §303.9 relies on a reviewed §901.4 determination.

Run the [IFC4 example](../../tools/fixtures/building/location.ifc)
with its [manifest](../../tools/fixtures/building/location.json).

```sh
dist/ifc-env/bin/python tools/building_ifc.py tools/fixtures/building/location.ifc tools/fixtures/building/location.json --qualitative
```

The boiler occupies an ordinary closet with an enclosure listing. One
intake is outside and another draws from a bathroom. The placement passes
the restricted-room comparison, while the intake check fails. The impact
protection record also fails. A separate duct crosses into an elevator
shaft even though its center is outside the shaft. Use `--findings-only`
to see the one-based failing intake positions. The private trace links
positions to terminal IDs in ascending GlobalId order.

#### Survey and geometry

* Add a `locationReviews` entry for each surveyed IfcDistributionElement
  using its GlobalId. Supply the usual edition, source, scope, exception
  and coverage confirmations. Add `recordRef`, `recordConfirmed`,
  `inventoryConfirmed`, `spaceRefs` and `boundaryErrorUm`. Include every
  affected system component to assess shaft intrusion along the route.
  Each result covers one nominated component.
* Map every IfcSpace ID in the file to its reviewed record ID in
  `spaceRefs`. Include shaft volumes and explicit outdoor survey zones.
  Confirm the complete scope against the coordinated model and site survey.
  Use a dedicated export if other IfcSpace objects represent overlapping
  clearance volumes. Resolve any conflicting INTERNAL or EXTERNAL
  classification. Gross floor area spaces are unsupported.
  The profile requires upright rectangular extrusions,
  cardinal rotations and metre or millimetre project units.
* The adapter transforms each body into each room's local frame. For each
  axis let the room interval be [a, b] and the body interval be [c, d].
  `marginUm` is the minimum of c − a and b − d over all axes.
  `overlapUm` is the minimum of d − a and b − c over all axes.
  These signed distances are in micrometres. Set `boundaryErrorUm`
  to an integer upper bound on the relative face errors. Fractional
  micrometres add one micrometre to the shared bound for rounding.
* Lean requires one room containing the whole body within the error bound
  and separation from all others. An explicit spatial assignment to a
  different room blocks a positive placement determination. Missing
  volumes, mixed room uses and uncertain assignments need review.
  Shaft intrusion uses a separate test for positive interior overlap
  beyond uncertainty. Exact tangency with zero error counts as clear.
  No room is inferred from a product label or the absence of walls.

#### Installation and space records

Use direct occurrence IfcPropertySet records with one `RecordRef`
IfcIdentifier matching the private references. Each field uses
IfcPropertySingleValue without a unit override. Use IfcLabel for
`Kind`, `Fuel` and `RoomUse`. All observations use IfcBoolean.
Omit unknowns. A false value records a confirmed negative determination.

On each appliance or component attach `OregonLocationReview`.

| Field | Meaning |
| --- | --- |
| `Kind` | `boiler`, `furnace`, `fireplace`, `appliance` for another appliance, or `component` for the shaft check alone |
| `Fuel` | `none`, `solid` or `other` for other fuel firing |
| `LocationConditions`, `OtherLocationRules` | Review of listing conditions and other placement provisions |
| `HazardListed`, `HazardApproved` | Listing and approval specific to the hazardous installation |
| `DamageExposure`, `ApprovedBarrier` | Exposure and the approved protection actually provided |
| `EnclosureListed` | Listing for the particular closet or alcove |
| `OutdoorListed`, `OutdoorLabeled` | Separate outdoor listing and label determinations |
| `CareVerified` | Review of the applicable care occupancy appliance requirements |

On each space attach `OregonLocationSpace` with a reviewed `RoomUse`
of `sleeping`, `bathroom`, `toilet`, `storageCloset`, `surgical`,
`closet`, `alcove`, `ordinary`, `outdoor` or `shaft`. Use `shaft` for
elevator shafts. Confirm the storage distinction before selecting a closet
category. Supply `Hazardous`, `CareCondition` (Group I-2, Condition 2)
and `Dedicated` for the applicable location and enclosure reviews.

#### Air inventory and exceptions

For each fuel-fired appliance include `airInventoryConfirmed` and the
complete `intakes` list of IfcAirTerminal IDs. Link each terminal as
RelatingElement to the appliance as RelatedElement with one
IfcRelConnectsElements named `CombustionAirSource`. This convention
represents the reviewed source of air. Confirm it by tracing all air
paths, including indirect supplies and room air. A discharge grille or
the nearest terminal cannot establish origin. Unresolved sources prevent
either fuel check from passing.

The appliance record includes the following exception evidence.

* `DirectVent` and `DirectAirPath` cover the vent type and direct routing.
  Lean also requires every source to be in a reviewed outdoor volume.
* For solid fuel, `ManufacturerAir` records conformity of the air supply
  with the manufacturer's instructions.
* The enclosure path requires `Dedicated` on the host, direct outdoor
  supply from every source, `Chapter7Air` and a complete door inventory.
  Supply `doorRefs` keyed by room ID, then by door ID with its review
  reference. Each door needs a physical IfcRelSpaceBoundary at that
  enclosure, geometry crossing a vertical boundary and an
  `OregonEnclosureDoor` record with `Solid`, `WeatherStripped` and
  `ApprovedCloser`. Verify all access points before confirming coverage.

For a restricted location, one established exception returns
`inapplicable` for that comparison. A negative finding requires all
three paths to be ruled out. An unresolved path leaves the issue open.
The general `exceptionsCleared` flag addresses additional exceptions or
alternate methods outside those evaluated here.

### Mechanical alterations to structures

The [2025 OMSC sample, printed page 30](https://shop.iccsafe.org/media/wysiwyg/material/5130L25-Sample.pdf#page=2)
identifies separate duties for penetrations, framing alterations and
added loads. [Structure.lean](Structure.lean) evaluates the reviewed
facts for each affected host. A positive result on one check cannot
satisfy another. This is a record review with geometry and relationship
checks. Structural analysis, interpretation of referenced OSSC and AISI
provisions, rated assembly selection and field verification remain open.

Run the [IFC4 example](../../tools/fixtures/building/structure.ifc) with
its [review inventory](../../tools/fixtures/building/structure.json).

```sh
dist/ifc-env/bin/python tools/building_ifc.py tools/fixtures/building/structure.ifc tools/fixtures/building/structure.json --qualitative
```

A truss chord has manufacturer support for a cut but lacks written
concurrence. The two fans together exceed the reviewed reserve. A
separate floor has two penetrations, one with deficient protection.
The general strength review of the truss is incomplete. Use
`--findings-only` to see the aggregate demand and failing opening
positions. The default private trace pairs these positions with IFC IDs.

#### Host records

Key `structureReviews` by the GlobalId of each affected IfcMember,
IfcBeam, IfcColumn, IfcPlate, IfcSlab, IfcWall or IfcElementAssembly.
Supply the usual edition, scope, exception and source evidence. Provide
`recordRef`, `recordConfirmed`, `openingRefs`, `loadRefs` and
`inventoryConfirmed`. The reference maps associate each linked object's
GlobalId with its private inspection identifier. Supply an empty object
for an independently confirmed empty inventory. Reconcile all affected
hosts, loads and openings against coordinated drawings before confirming
inventory and model coverage. A model can omit entire relationships.

Use one direct occurrence property set named `OregonStructureReview`
on each host. All three property sets in this profile require a matching
`RecordRef` as IfcIdentifier. Use IfcPropertySingleValue without unit
overrides, IfcLabel for the two classifications, IfcInteger for forces
in newtons, and IfcBoolean for observations. Omit unknown observations.
Use false only for a confirmed negative determination.

* `Operation` is `cut`, `notch`, `bore`, `splice`, `replacement`, `other`
  or `none`. Use `other` for a confirmed physical alteration outside
  the named classes. Use `none` only when there is no physical alteration
  or replacement, including a reviewed load-only installation. For mixed
  work, review every applicable operation separately.
* `Framing` is `assembly`, `wood`, `composite`, `glulam`, `iJoist`,
  `coldStructural`, `coldNonstructural`, `steel` or `other`. Use
  `assembly` for the assembly-level review. Review affected framing
  separately. Confirm ambiguous steel classifications before selecting a
  branch. Supply `Truss` independently for truss members and components.
* `NoWeakening` records the structural finding for the installation.
  Alterations and replacements also require `FinalConditionSafe`.
* For wood cutting, supply `WoodFramingVerified` for the OSSC §2308.3
  review. Engineered products and wood trusses additionally require
  `ManufacturerPermits` or `DesignerConsidered` for the actual alteration.
  A designer must be registered and must have addressed the effect on the
  member. A negative finding on only one path leaves the other unresolved.
* Truss alterations require both `WrittenConcurrence` and `DesignerApproval`
  from the registered professional. Evaluate loading independently.
* For cold-formed framing supply the applicable `S240Verified` (structural)
  or `S220Verified` (nonstructural) determination. For the structural steel
  branch supply `DesignerPrescribed` for the registered designer's detail.

#### Openings and loads

Every IfcRelVoidsElement on the host must identify a unique IfcOpeningElement
in `openingRefs`. Use the adapter's gross upright rectangular extrusions
for the host and each opening. A positive intersection is necessary for
the association. It cannot establish a penetration or prove protection.
The host's `FloorCeiling` and `RatingRequired` are independent triggers.
Set `Penetration` on each opening in `OregonOpeningReview`. For applicable
penetrations record `Chapter7Protected` from the OSSC chapter 7 review.
The numerical report indexes failures from one in ascending opening
GlobalId order. Unmodeled bores, compound hosts and alternative geometries
need separate review. Other clearance surveys still treat voids as
unsupported geometry.

For a truss, record `LoadAdded` and reconcile each added mechanical load
to one IfcRelConnectsElements named `MechanicalLoad` from the host to an
IfcDistributionElement in `loadRefs`. Each item carries `OregonTrussLoad`
with a positive `DemandN` rounded up. The host supplies `AvailableN`
rounded down after existing loads, `BasisConfirmed` and `CapacityVerified`.
The engineer must confirm that all contributions are additive on the same
design basis for the actual attachment points, directions and governing
combination. Lean requires the sum to fit the reserve and a positive
engineering determination. Multiple load paths, independent combinations
and cases without a valid scalar comparison need separate engineering
review. Do not infer a design force from equipment mass alone.

### Residential HVAC ducts

The [Oregon HVAC bulletin](https://www.oregon.gov/bcd/codes-stand/Documents/techb-res-hvac-ducts.pdf)
and [2023 ORSC corrections](https://www.oregon.gov/bcd/codes-stand/Documents/23orsc-errata.pdf#page=3)
support these [partial screens](Duct.lean). Confirm the 2023 construction
edition for the project. The [Oregon transition notice](https://www.oregon.gov/bcd/codes-stand/Pages/residential-structures.aspx)
allows either construction edition during the phase-in through March 2027.
For the later construction edition, use the [2026 checks](#2026-exterior-ducts-and-test-records).

Run the [duct survey](../../tools/fixtures/building/ducts.json) to see the
individual findings and proposed fixes. The first example meets the length
condition but has an underinsulated segment. One finding never establishes
eligibility for the entire route.

```sh
dist/ifc-env/bin/python tools/building_ifc.py tools/fixtures/building/ducts.ifc tools/fixtures/building/ducts.json --qualitative
```

**IFC profile.** Each `ductReviews` entry identifies an `IfcGroup` of
type `ExteriorDuctReview` with a complete inventory of rigid rectangular
`IfcDuctSegment` members and optional `IfcDiscreteAccessory` markers.
Include the common scope, exception, edition and evidence fields, the
`segments` list, `recordRef`, `recordConfirmed`, `inventoryConfirmed`,
`route` and `errors`. The reviewer must identify the entire exterior
scope and the applicable route. For the short option, include every
exterior portion in the aggregate and split at the thermal boundary.
Exclude unsupported layouts from automatic review. Treat any unmeasured
fitting or partial export as incomplete evidence.

Every segment must have an occurrence set `OregonDuctInsulation` with
`DuctMilliR` in thousandths of a US R-value and the matching `RecordRef`
identifier. The segment's solid X dimension follows its axis. The adapter
sums lengths and finds the lowest reported insulation rating. The
group's `OregonDuctReview` set must carry the same identifier, `Route`
and `Service` labels and the booleans `NewWork` and `OutsideEnvelope`.
The reviewer classifies new work, the thermal envelope and service.
Supply `prescriptive` and `singleRoute` only after confirming the energy
path and complete single-route scope. Use `supplyReturn` when both
services occur. Separate `supply` or `return` groups are appropriate
only when the group covers the whole reviewed scope. Ventilation `intake` and
`exhaust` are outside these checks.

| Route | Additional record and survey inputs | Checks beyond segment insulation |
| --- | --- | --- |
| short | Aggregate length error | ductOutsideLength |
| attic | CoverMilliR, GapsFilled, MarkersApproved, marker survey | ductCover, ductFill, ductDepthMarkers |
| vented | CoverMilliR, GapsFilled, FloorMilliR | ductCover, ductFill, ductCrawlFloor |
| unvented | FloorMilliR, SeamUm, AllSealed, CrawlVerified, manifest basis of US or SI | ductCrawlFloor, ductSeamOverlap, ductSeamSeal |
| atticWrap or ventedWrap | VaporClass label and higher wrap rating | ductVapor |

For buried routes, `CoverMilliR` describes insulation on the unconditioned
side and `GapsFilled` covers the opposite cavity. `CrawlVerified` records
the R408.3 review. `SeamUm` is the smallest inspected lap. Confirm both
the separate sealing requirement and the unit basis. The higher wrap
alternative accepts labels `I`, `II`, `III` or `absent` for the vapor
retarder. Confirm exception applicability independently.

The ordinary attic marker profile requires a single straight duct.
Identify each `DuctDepthMarker` in `markers`. Place the survey reference
points on the duct axis, including both ends. These endpoints establish
survey coverage. The check uses the largest interval. An approved
alternative layout requires separate review. In `errors`, specify
nonnegative absolute bounds on each applicable quantity using
`ductMilliR`, `coverMilliR`, `floorMilliR`, `seamUm`, `lengthUm` and
`markerGapUm`. Include measurement and location uncertainty. Length
errors apply to the total or largest interval, as appropriate.

Review equipment and appliance placement inside the envelope separately.
The exterior duct exceptions cannot establish an exemption for that
equipment. Review floor insulation independently for `ventedWrap`.
Also verify batt placement, markings and compression, mechanical sealing
and material rules, building cavities and air barriers separately.
Mixed routes, alterations and other compliance paths require review.

**Efficiency measures.** For each route except `short`, the
`ductMeasures` screen requires an explicit `newBuilding` determination.
Use the `Measures` integer for the number of distinct qualifying measures
supported by compliance records. Set `measuresVerified` only after checking
those records and their eligibility. A list of proposed measures alone
is insufficient. Additions need separate review under N1101.3.

#### 2026 windows, skylights and doors

The [opening example](../../tools/fixtures/building/fenestration26.json)
uses `fenestrationReviews` keyed by the GlobalId of an `IfcWindow` or
`IfcDoor`. The `OregonFenestration` occurrence set identifies a reviewed
product on the prescriptive path. Use `window` or `skylight` on windows
and `slidingGlassDoor` or `swingingDoor` on doors. Confirm glass status
on swinging doors and check the untested door exception for opaque doors.
[The evaluator](Fenestration.lean) refers a swinging glass door to review
when applying the window and swinging door limits would give different
answers.

The test report supplies integer `Rate` and `RateError` in
`milliCfmPerFt2` for US or `mLPerSPerM2` for SI. Confirm laboratory
credentials, the manufacturer listing and label, and insulating glass
certification separately. Check installation using `table` or
`blowerDoor` with approved joints. The latter requires verified
`BlowerMilliAch50` and `BlowerMilliAch50Error` in thousandths of ACH50.
The product checks leave the rest of the envelope, any duct exception
tests and thermal labels for separate review.

#### 2026 supplemental heat

Use [the compressor example](../../tools/fixtures/building/backup26.json)
for `supplementalHeatReviews`. Each entry identifies an `IfcCompressor`
and its `OregonSupplementalHeat` inspection record. Confirm the heat pump
assignment and prescriptive path. The `Backup` label distinguishes
`resistance`, `fuelGas`, `liquidFuel` and `none`. Other values need review.

[Two separate decisions](SupplementalHeat.lean) cover the normal-load
lockout setting and a single logged event. Set `UtilityResponse` only
when the operation responded to the signal. One verified trigger supports
that event. Ruling out all triggers requires complete evidence. Neither
check establishes continuous operation or verifies split-system staging.

#### 2026 air barriers and dwelling tests

Use [the air barrier example](../../tools/fixtures/building/air-barrier26.json)
with one `OregonAirBarrier` record per surveyed dwelling on its
`IfcBuilding`. The `airBarrierReviews` entries identify the reviewed
inspection and complete component inventory. Each flag covers all relevant
locations in that dwelling. Refer mixed or incomplete observations for
review. The reader does not infer hidden construction from geometry.

[The checks](AirBarrier.lean) distinguish the `table` and `blowerDoor`
routes. The table requires a confirmed component survey. Its window row
uses the individual opening records below. Check exposed insulation,
joint sealing and vented attic wall connections on either route. Identify
any impermeable insulation exception with `ImpermeableLayer` set to
`none`, `part` or `all`. The dwelling test uses `BlowerMilliAch50` with
`BlowerMilliAch50Error`. A qualifying new dwelling with exterior ducts
requires separate evidence for the mandatory test even on the table route.
Reconcile this result with any individual duct and opening records.

For dwelling-level Chapter 11 profiles, the IFC reader rejects conflicting
prescriptive, rating and simulation elections on the same `IfcBuilding`.
Review alternative designs in separate manifests. Match individual
equipment and opening surveys to the correct dwelling independently.

#### 2026 simulated performance

The [simulation example](../../tools/fixtures/building/simulation26.json)
uses `simulationReviews` on `IfcBuilding` objects representing individual
new dwellings. The `OregonSimulation` occurrence set identifies the chosen
path and the verified model pair. Pair `ProposedAnnual`, `ReferenceAnnual`,
`ProposedMilliUa` and `ReferenceMilliUa` with corresponding `Error`
fields. Annual cost is in `USD-cent`. Site and source energy are in
`Btu` or `Btu/ft2` for conditioned floor area. Both UA values use
thousandths of the same unit, `W/K` or `Btu/h-F`.

[The comparison](Simulation.lean) applies the annual percentage to the
selected quantity, including an elected energy substitution. Verify
source multipliers, prices, time-of-use assumptions, reference design,
reports and tool capabilities independently. This check uses reviewed
simulation outputs. The unresolved reference to Table N1110.4.2(1)
and any trade-offs still require review.

#### 2026 alteration windows from standard IFC properties

The [window rating example](../../tools/fixtures/building/window-u26.json)
uses `alterationWindowReviews` with ordinary `IfcWindow` occurrences.
Each nominated window gets a separate decision. Verify that the selection
covers the applicable windows and that the rating is for the whole product.
The reader takes `ThermalTransmittance` from a single occurrence-level
`Pset_WindowCommon`. Use `IfcThermalTransmittanceMeasure` with an explicit
or project W/(m²·K) unit defined using watts, metres and kelvins.

Supply an absolute `errorMilliSI` in thousandths of W/(m²·K) and select
`table` or a separately justified `architectural` basis. The reader
bounds the rounded [NIST conversion factor](https://www.nist.gov/pml/special-publication-811/nist-guide-si-appendix-b-conversion-factors/nist-guide-si-appendix-b9)
before rounding the reading outward in thousandths of Btu IT/(h·ft²·°F).
Lean compares that interval with the selected limit. Type-only defaults,
glazing-only values and unsupported units need independent evidence.

#### 2026 opening labels, framing and slabs

Use [the envelope survey](../../tools/fixtures/building/envelope-openings26.json)
for `envelopeOpeningsReviews` with one `OregonEnvelopeOpenings` set per
`IfcBuilding`. [The survey](EnvelopeOpenings.lean) uses the worst case
across the reviewed dwelling. Separate mixed alteration bases. Confirm
any architectural exception and credit eligibility independently.
Supply U-factors and R-values in thousandths of US units and lengths
in thousandths of an inch, each with a matching absolute error. For
turned slab insulation use the minimum complete run along a single
path. Minima from unrelated locations cannot be combined.

#### 2026 insulation installation

The [installation survey](../../tools/fixtures/building/insulation26.json)
uses `insulationReviews` and the `OregonInsulation` occurrence set on an
`IfcBuilding`. Confirm one representative set of applicable conditions
and document the worst case across the surveyed dwelling. Mixed groups
that cannot be represented together need separate reviews.

[Installation checks](Insulation.lean) use integer readings and matching
absolute errors. Values with `Milli` in the name are thousandths of the
indicated unit. Roof slope is rise per twelve units of run. Marker count
is a whole number. Stair thermal ratings use inch-pound units. Confirm
the required ceiling and door ratings independently and keep each
comparison in a common system. The checks cannot establish a concealed
sleeve, material listing or seal from a modeled surface.

Treat the low-slope allowance as resolving the application method and
slope only. Review any request to waive headroom or ventilation. For
tested fixtures confirm the pressure and test method independently
before setting `TestVerified`. Evaluate pull-down stairs separately
from ordinary access hatches.

The [material and access checks](https://www.oregon.gov/bcd/codes-stand/Documents/26orsc-ch11.pdf#page=10)
use reviewed installation records. Identify any exposed insulation and
inspect both physical and solar protection. Document all equipment paths
where servicing could compress or damage insulation. A gap at the warm
face with unresolved feasibility needs further evidence or review.
For [moisture control](https://www.oregon.gov/bcd/codes-stand/Documents/26orsc-ch11.pdf#page=14),
record the independent R305 finding and Chapter 4 ground cover inspection.
This also covers insulation installations in existing crawl spaces within
the selected path. An unverified inspection cannot establish a pass.

#### 2026 window, door, skylight and sunroom records

The [IFC product examples](../../tools/fixtures/building/thermal-product26.ifc)
and [manifest](../../tools/fixtures/building/thermal-product26.json) use
`OregonThermalProduct` with a reviewed `thermalProductReviews` entry and
explicit `checks` for each GlobalId. Select a window or skylight with a
matching IfcWindow type, a confirmed glazed IfcDoor, or an IfcBuilding
representing the sunroom. These are inspection records. Confirm the
product class and any exemption independently of the IFC type.

For [Chapter 11](https://www.oregon.gov/bcd/codes-stand/Documents/26orsc-ch11.pdf#page=24),
use the project's selected edition. N1114 checks require new work or an
addition. Test volume, classification, exception eligibility, default
assignment, labeling and distribution separately. A failed eligibility
condition rules out that option only. It does not establish a code
violation. A label check covers the fields of a selected route and does
not certify eligibility, the approved design or compliance with other laws.

* Record each area total in square millimetres with its absolute error.
  `AreaBasis` must distinguish the structure's own glazing (`sunroomGlazing`),
  the complete feature schedule (`allFeatures`) and building-wide skylights
  (`allSkylights`). Use gross exterior walls plus roof, heated floor and
  all building glazing respectively as denominators. One record cannot
  substitute a single product area for these totals.
* `ProductionBasisConfirmed` covers Oregon installations in a calendar year
  for one product class across commonly controlled companies. Confirm
  N1114.2 skylight coverage separately. `SalesBasisConfirmed` covers one
  label lot for a single manufacturer, type and year. Review cumulative
  sales separately. Commercial counts and label numbers stay private.
* Select `lowVolume`, `construction`, `calculated` or `sunroom` after
  reviewing the route. Verify the content of required notices without
  supplying the text. Confirm a complete vinyl thermal break for
  `aluminumWithVinylBreak`. Resolve ambiguous acrylic spacing, handwriting
  and SI legend measurements between the two published limits by review.
  Record assigned U-factors in thousandths of Btu/(h·ft²·°F).
  Check the skylight area notice separately from actual area limits.

#### Geometry for the residential skylight testing exception

The [glazing model](../../tools/fixtures/building/skylight-geometry.ifc)
and [manifest](../../tools/fixtures/building/skylight-geometry.json)
measure the building-wide share for `thermalSkyShare26`. Use one building.
In `skylightGeometry`, identify every horizontal skylight, vertical window
and opaque door. Confirm the rectangles represent net glass, all door
panels are opaque and the inventory covers all glazing. Each pane needs
a unique containment path. Other glazing, cutouts, assemblies, overlapping
solids, unsupported geometry and missing disciplines require separate
review. Select this source only when those assumptions hold.

The reader propagates `spanErrorUm` through both spans of each pane and
rounds the area bounds outward in square millimetres. Lean checks the
skylight subtotal against all glass including those same skylights.
Uncertainty crossing the limit needs review. Use the inspection record
path separately for cases such as sloped skylights or glazed doors.

#### 2026 energy rating path

Use [the rating sample](../../tools/fixtures/building/energy-rating26.json)
with the matching IFC. Each `energyRatingReviews` entry identifies an
`IfcBuilding` representing one dwelling. Use the elected `2026 ORSC`
edition, confirmed scope, exceptions, inventory and record. The
`OregonEnergyRating` occurrence set must match the private `RecordRef`.
The [record fields](EnergyRating.lean) use an initial capital in IFC.
Booleans document reviewed facts. Labels identify the zone, UA unit,
verifier and report stage. Pair each integer `IndexMilli`,
`ProposedMilliUa` and `PrescriptiveMilliUa` with its own absolute
`Error` suffix field. Both UA readings use thousandths of the same unit,
`W/K` or `Btu/h-F`. The score uses thousandths of an index point.

The [Chapter 11 checks](https://www.oregon.gov/bcd/codes-stand/Documents/26orsc-ch11.pdf#page=17)
compare a supplied rating and two conductance totals. A reviewer still
needs to validate the reference model, version-specific tool approval,
certificate content and timely filing. For `permit`, confirm the site or
worst-case orientation and configuration. For `occupancy`, confirm the
site and address and verify installed features. Each stage has its own
report check. The proposed certificate cross-reference to Table N1109.3
remains unresolved. No such table is assumed.

#### 2026 exterior ducts and test records

Select `2026 ORSC` explicitly. Each route above uses the corresponding
rule name ending in `26`. The short route checks length and insulation only.
The other routes require a verified new dwelling and add separate findings
for test procedure, report delivery, outdoor leakage, building air leakage
and cooling exception compatibility. Run the [sample](../../tools/fixtures/building/ducts26.json)
to compare the six independent scenarios.

```sh
dist/ifc-env/bin/python tools/building_ifc.py tools/fixtures/building/ducts26.ifc tools/fixtures/building/ducts26.json --qualitative
```

Use `dwellingConfirmed` for verified new dwelling scope and its area
inventory. List all applicable `dwellingSpaces` by GlobalId. Nominate the
subset of conditioned rooms served by this system in `servedSpaces` and
verify it with `servedConfirmed`. This profile sums the horizontal areas
of upright rectangular IfcSpace solids. Reconcile boundaries with the
applicable area definitions first. Reject unsupported layouts, duplicate
rooms, overlapping volumes or incomplete inventories. The two totals
use separate absolute errors in square millimetres, `dwellingMm2` and
`servedMm2`. A dwelling size interval crossing the measure boundary
requires review. Count only independently verified measures.

Use an occurrence property set named `OregonDuctTest` on the group with
the same `RecordRef`. For direct JSON use lower camel case in
`ductReview.survey`. Represent measurements with `value` and `error`.
For IFC, put integer readings on the group and their lower camel case
absolute errors in the manifest's `errors` map.

| Check | Record fields | Review boundary |
| --- | --- | --- |
| ductTest26 | `Protocol` label of `ASTM E1554` or `ANSI/RESNET/ICC 380`, `Stage` of `rough` or `final`, differential, `SupplyReturn`, `TotalMeasured` | Verify the actual procedure. Confirm `EntireSystem` for final testing. |
| ductReport26 | `Signed`, `Delivered` | Confirm the tester signed the written report and sent it to the building official. |
| ductLeakage26 | `OutsideConfirmed`, outdoor flow and served area | Use only the result for leakage to outdoors. A total measurement alone cannot establish this result. |
| ductBlower26 | `BlowerConfirmed`, `MilliAch50` | Verify the dwelling test independently, including the N1104.8.2 procedure cross-reference. Use thousandths of ACH50. |
| ductCooling26 | `CoolingOptOut` | Identify election of the N1105.8 exception. Review the cooling design separately. |

Use one documented `basis` per group. For `US`, supply `PressureMilliIn`
in thousandths of an inch of water and `OutsideMilliCfm`. For `SI`,
supply `PressurePa` and `OutsideMlMin` in mL/min. These fields refer to
the prescribed test differential and measured outdoor flow respectively.
Lean uses the selected printed area and flow pair. It compares products
of integers, keeping both the flow and served area uncertainties.
The [proof](Duct.lean) bounds the resulting rate conditional on the
provided intervals. Field tests, IFC geometry and classification remain
external evidence.

### Residential ventilation fans

Run the [2026 fan example](../../tools/fixtures/building/fans26.json) with
the [prescriptive checks](ResidentialFan.lean) for [N1105.6 and N1105.7](https://www.oregon.gov/bcd/codes-stand/Documents/26orsc-ch11.pdf#page=16).

```sh
dist/ifc-env/bin/python tools/building_ifc.py tools/fixtures/building/fans26.ifc tools/fixtures/building/fans26.json --qualitative
```

Key `residentialFanReviews` by the GlobalId of an IfcFan,
IfcAirToAirHeatRecovery or IfcUnitaryEquipment occurrence representing
the reviewed unit. Include the common review flags, `prescriptive`,
`recordRef`, `recordConfirmed` and `inventoryConfirmed`. Verify that the
inventory includes every listed rating and all relevant fans.
The `OregonResidentialFan` occurrence set carries the matching `RecordRef`,
`Service` (`bathroom`, `wholeHouse` or `both`), `Kind` (`hrv`, `erv`,
`balanced` without recovery, `inline` or `otherExhaust`) and
`CentralSupply`. The last field records whether a central furnace or
air handler supplies whole-house ventilation. Confirm the actual role
from the system design. An IFC class alone cannot establish it.

For each listed operating point, provide a distinct `OregonFanPoint.<key>`
set with the same identifier, `Listed`, `Procedure` (`CSA C439` or
`AMCA 210/ASHRAE 51`), `FlowMilliCfm` and `PowerMilliW`. For balanced
units including heat and energy recovery, confirm `OutdoorTotal` only
after matching outdoor airflow with combined fan power. Each
`ratings` entry in the manifest maps the point key to absolute errors
`flowMilliCfm` and `powerMilliW`. Pair concurrent quantities from a
single rating. Lean compares exact integer products and requests review
if a range straddles an airflow band. One verified qualifying point
suffices. A failure requires a complete set of definite shortfalls.
Actual ventilation delivery and installation remain separate reviews.
The sample air handler also triggers the mechanical clearance check.
It lacks a service survey, so that finding remains open.

### Residential temperature and humidity controls

The [2026 control checks](Climate.lean) cover selected conditions on
[Chapter 11 page 15](https://www.oregon.gov/bcd/codes-stand/Documents/26orsc-ch11.pdf#page=15).
The [four example systems](../../tools/fixtures/building/controls26.json)
include combined and cooling-only thermostats and a system without controls.

```sh
dist/ifc-env/bin/python tools/building_ifc.py tools/fixtures/building/controls26.ifc tools/fixtures/building/controls26.json --qualitative
```

Each `climateReviews` key is the GlobalId of one separate HVAC
IfcDistributionSystem classified as HEATING, AIRCONDITIONING or VENTILATION.
Supply the common scope and coverage fields, `recordConfirmed`,
`recordRef`, `inventoryConfirmed` and `prescriptive`. List every assigned
distribution element in `members`. Key `controls` by the GlobalId of each
directly assigned IfcUnitaryControlElement. Give its `type` as THERMOSTAT
or HUMIDISTAT and include `errors` for each measured property. Resolve
shared, nested or unclassified controllers before using this profile.
Confirm that the export includes every relevant device. With a verified
inventory, an empty control list can establish an absence.

Use the same `RecordRef` identifier on the system's `OregonControlScope`
and each device's `OregonControlReview` occurrence set. The system records
`AddsMoisture` and `NewConstruction`. The adapter counts thermostats,
humidistats and the subset controlling addition. A missing assignment
record cannot establish that a controller is absent.

| Device | Properties | Evidence |
| --- | --- | --- |
| Thermostat | `Mode` of `heat`, `cool` or `both`, `Scale` of `F` or `C`, `MinMilli`, `MaxMilli` | Selectable endpoints in nonnegative thousandths of the indicated degree. Confirm full intervening capability separately. |
| Combined control | `Sequential`, `BandMilli`, `OutputVerified` | Sequencing and width of the interval in which output is off or minimized. Verify that function before entering the width. |
| Setback | `SetbackException`, `Automatic`, `Accessible`, `PassiveReset` | Verify automatic energy reduction and accessibility. Check separately that lowering a heating target consumes no energy to achieve the reduced setting. |
| Smart control | `SmartException`, `EnergyStarCriteria`, `Occupancy`, `Geofence`, `ApprovedEquivalent` | In new construction verify product criteria and at least one qualifying feature. Confirm integral sensing and actual approvals. |
| Humidistat | `ControlsAddition`, `ControlsRemoval`, `AdditionCutoff`, `RemovalCutoff` | Selectable energy cutoffs in thousandths of a relative humidity percentage point. Verify each device's assigned functions. |

Use lower camel case for absolute error keys. For direct JSON, use
`climateReview` with the corresponding lower camel case fields,
`thermostatCount`, `humidistatCount`, `additionCount` and integer
`value` and `error` pairs. Claimed smart or setback exceptions go to
review. Check supplemental heat, zone and floor coverage, exceptions,
product certifications and actual control sequences independently.

### Split system heating

The [2026 Chapter 11 checks](Split.lean) separate the [ordinary heating
sequence](https://www.oregon.gov/bcd/codes-stand/Documents/26orsc-ch11.pdf#page=16)
from the [elected envelope and measures route](https://www.oregon.gov/bcd/codes-stand/Documents/26orsc-ch11.pdf#page=1).
The [example](../../tools/fixtures/building/split26.json) contains four
independent scenarios. The last two claim the same measure count on
different sides of the dwelling size boundary.

```sh
dist/ifc-env/bin/python tools/building_ifc.py tools/fixtures/building/split26.ifc tools/fixtures/building/split26.json --qualitative
```

Key `splitReviews` by the GlobalId of an AIRCONDITIONING
IfcDistributionSystem with exactly one IfcCondenser and one DXCOOLINGCOIL
IfcCoil. Nominate the IDs as `condenser` and `coil`, respectively.
Verify the physical match, outdoor and indoor roles, applicable dwelling
and installation before setting `pairConfirmed`. Include the common
review fields, `prescriptive`, `inventoryConfirmed`, `recordRef` and
`recordConfirmed`. Multi-split systems and indirect connections need
separate review.

On the system, `OregonSplitReview` supplies the matching `RecordRef`,
`NewDwelling`, `SplitCooling` and `CoolingOptOut`.

* For ordinary operation, use the system's `FirstStage`, `DesignSource`
  and `RespondsToShortfall` to document heating priority, the design-day
  heat source and changeover if the space cannot maintain temperature.
  Each component's `OregonSplitCapability` supplies `RecordRef`, `Heating`
  and `Cooling`. Confirm both capabilities for the matched pair.
* For the exception, document `EnvelopeVerified`, `DuctsInside`,
  `EquipmentInside`, `ExteriorRoute` and `Measures` on the system.
  Check all new ductwork, air-handling equipment and appliances.
  Reconcile any exterior duct election for the same dwelling across
  separate reviews. Provide `basis` (`US` or `SI`), `dwellingSpaces`,
  `dwellingConfirmed`, `areaErrorMm2` and `measuresVerified` in the
  manifest. The adapter uses the same room geometry as the duct checks.

Neither path determines the dwelling's load, the required heat source
fuel or the eligibility of individual measures. A failed exception
leaves ordinary operation open for review.

### Residential pipe insulation

Run the [sample](../../tools/fixtures/building/pipe-r26.json) for selected
[2026 ORSC N1106](https://www.oregon.gov/bcd/codes-stand/Documents/26orsc-ch11.pdf#page=16)
[insulation checks](PipeInsulation.lean).

```sh
dist/ifc-env/bin/python tools/building_ifc.py tools/fixtures/building/pipe-r26.ifc tools/fixtures/building/pipe-r26.json --qualitative
```

Each `pipeInsulationReviews` entry refers to one IfcGroup of type
`InsulationRun`. Use the common review fields plus `recordRef`,
`recordConfirmed`, `inventoryConfirmed`, `prescriptive`, `service` and
`basis`. Supply a `segments` object keyed by every rigid IfcPipeSegment
GlobalId. Each must be a single circular sweep on the same straight
axis with identical radius. The adapter sorts the world coordinates
and checks for gaps and overlaps. Separate fittings, branches, elbows,
shared segments and hidden pipe lengths require review.

On the group, `OregonInsulationRun` carries `RecordRef` and a `Service`
label matching the manifest.

* For `mechanical`, specify the lowest and highest fluid temperatures
  the system can carry in `LowMilli` and `HighMilli`. Use signed
  thousandths of a degree Fahrenheit for `US` or Celsius for `SI`.
  Include absolute bounds in `errors.lowMilli` and `errors.highMilli`.
  The temperature triggers use strict inequalities.
* For domestic or service hot water systems (`domestic` or `service`),
  include `Recirculating` and `Connection` of `inlet`, `outlet` or
  `none`. Set `connectionVerified` only after reviewing the heater
  connection and completeness of the run. For a connection, designate
  the heater end by the smaller or larger world coordinate along the
  run (`heaterEnd` of `min` or `max`). Include `startErrorUm` for
  cumulative uncertainty in each start distance. Review both sides
  separately and verify coverage beyond the last modelled section.

Each segment's `OregonPipeInsulation` set carries the matching identifier,
`MilliR`, `OutsideConditioned`, `WeatherExposed`, `DamageProtected`,
`SolarShield` and `AdhesiveTape` as applicable. Confirm weather exposure
of the insulation and inspect all relevant damage mechanisms. Include
`errorMilliR` and `uniformConfirmed` for each rated segment. Split at
changes of insulation rating or location before assessing the initial
heater length. A segment that starts exactly at the distance boundary
has no positive length within it. Other insulation triggers still apply.

### Heating and water heating measures

[HeatMeasure.lean](HeatMeasure.lean) checks individual equipment options
for the first two additional measures in the
[2023 table](https://www.oregon.gov/bcd/codes-stand/Documents/23orsc-summaryofamendments.pdf#page=146)
with [May corrections](https://www.oregon.gov/bcd/codes-stand/Documents/23orsc-errata.pdf#page=3)
or the [2026 table](https://www.oregon.gov/bcd/codes-stand/Documents/26orsc-ch11.pdf#page=3).
The [archived 2023 chapter](https://web.archive.org/web/20240927152026/https://www.oregon.gov/bcd/codes-stand/Documents/23orsc/23orsc-ch11-oct2023.pdf#page=3)
helps distinguish deleted ratings from their replacements. The checks
treat the 2023 heating values as minima and the old and new air source
ratings as separate pairs. A mixed pair alone goes to review in 2023.
Only the newer pair counts in 2026.

Run the same synthetic equipment with either edition manifest.
The adapter also flags missing appliance access evidence for nine
unitary equipment objects. These examples have no service geometry.

```sh
cd tools/fixtures/building
for manifest in heat-measures.2023.json heat-measures.json
do
  ../../../dist/ifc-env/bin/python ../../building_ifc.py heat-measures.ifc "$manifest" --qualitative
done
```

Each `heatMeasureReviews` entry links one listed system to its equipment
GlobalId. Supply common scope and edition fields, `prescriptive`,
`recordRef`, `recordConfirmed`, `inventoryConfirmed` and `system`.
The occurrence set `OregonHeatMeasure` must have a matching `RecordRef`
(IfcIdentifier), `System` (IfcLabel) and `Selected` (IfcBoolean).
Use IfcInteger ratings in thousandths with absolute uncertainties in the
same units under `errors`, keyed by lower-case rating name without
`Milli`. For example, AFUE of 94% uses `AfueMilli` equal to 940.

| System | IFC occurrence | Evidence |
| --- | --- | --- |
| gasFurnace or gasBoiler | IfcUnitaryEquipment or IfcBoiler respectively | AfueMilli |
| airSource | IfcUnitaryEquipment | Hspf2Milli and Seer2Milli, or HspfMilli and SeerMilli for the earlier edition |
| groundSource | IfcUnitaryEquipment | CopMilli or EnergyStar |
| naturalGasWater or propaneWater | IfcBoiler WATER | UefMilli, ShowerRecovery and for the earlier recovery path Instantaneous |
| electricPumpWater | IfcUnitaryEquipment | UefMilli |

For the heating measure, separately verify `CombustionInside` across all
appliances in the envelope, including backup heat. Where applicable,
`Sealed` and `DirectOutdoor` describe every affected appliance.
`ShowerRecovery` requires installed recovery at a qualifying shower or
tub-shower. Use IfcBoolean for these findings and for `EnergyStar`.
The adapter reads recorded findings. Verify the installation and certified
equipment match, including every applicable rating alternative, before
confirming the inventory. Geometry alone cannot prove these claims.

Review eligibility, permit edition, the full appliance schedule and any
measure combinations separately. Passing one condition never awards a
measure, increases a duct exception count or certifies a dwelling.

### Residential lighting

The [residential lighting checks](HomeLight.lean) use the
[2026 ORSC source definition](https://www.oregon.gov/bcd/codes-stand/Documents/26orsc-ch11.pdf#page=7)
and [N1107](https://www.oregon.gov/bcd/codes-stand/Documents/26orsc-ch11.pdf#page=16).
The [fixture examples](../../tools/fixtures/building/home-light26.json)
have separate findings for light sources, manual operation and vacancy
controls. The building examples check the final written notification.

```sh
dist/ifc-env/bin/python tools/building_ifc.py tools/fixtures/building/home-light26.ifc tools/fixtures/building/home-light26.json --qualitative
```

Use `homeLightReviews` with the common scope fields, `prescriptive`,
`recordRef`, `recordConfirmed` and `inventoryConfirmed`. Match the
`RecordRef` in each occurrence property set to its manifest entry.

* On IfcBuilding, `OregonHomeLighting` records `FinalInspection` and
  `WrittenNotice`. Verify delivery to the official at that inspection.
* On IfcLightFixture, the same set records `Exterior`, `Permanent`,
  `Attached`, `Integrated` and `Room`. Use `garage`, `unfinishedBasement`,
  `laundry`, `utility` or a verified `other` room. Review classification,
  fixture-integrated sources and building attachment independently.
* Identify every aggregated or nested IfcLamp by GlobalId in `lamps`.
  The IFC predefined type identifies LED and compact fluorescent lamps.
  A fluorescent lamp's `OregonLinearLamp.LinearT8OrSmaller` records
  confirmation of the eligible linear form and diameter.
  For numeric alternatives use occurrence `OregonLightingRatings`
  with `Input` in watts and `Flux` in lumens, both with explicit SI units.
  Supply `errors` keyed by those names on the corresponding lamp or fixture
  in milliwatts and millilumens. Rate each lamp independently or check the
  whole luminaire. One deficient lamp alone cannot rule out the latter.
* For an interior fixture, list `controls` by GlobalId. Each connection
  must be an IfcRelConnectsElements named `ControlsLuminaire` from
  IfcSwitchingDevice or IfcController to the fixture. Use
  `OregonHomeControl` with `Dimmer`, `ManualSwitch` and `Automatic`.
  A manual dimmer uses DIMMERSWITCH. For automatic operation supply
  `ElapsedSeconds` from final vacancy to full shutoff and manifest
  `errorSeconds`. Review interacting timers separately.

Only confirm a complete installation inventory after checking the export,
source types, linked controls and actual functions. Control wiring alone
cannot demonstrate the vacancy sequence. The written notice check
does not verify the truth of a certification.

### Refrigerant risers

[Oregon SAM 25-01](https://www.oregon.gov/bcd/codes-stand/Documents/sam-25-01-refrigerant-pipe-shaft.pdf#page=2)
discusses 2025 OMSC §1109.2.5 and changes the §1101.1.1 design basis for an
elected alternate. The [six checks](Refrigerant.lean) evaluate only the
route named in the record. Failure of one route leaves the others open.
The tested route uses the alternate's discussion of ASHRAE 15-2024
Addendum a. Require independent confirmation of applicability and the
actual design review before relying on it. The implementation does not
add a general fourth exception to the Oregon code.

Run the [synthetic review](../../tools/fixtures/building/refrigerant.json)
to get six cited findings. Remove the flag to inspect the private geometry
trace. The fixture uses invented quantities and a synthetic allowance.

```sh
dist/ifc-env/bin/python tools/building_ifc.py tools/fixtures/building/refrigerant.ifc tools/fixtures/building/refrigerant.json --qualitative
```

Key `refrigerantReviews` by the GlobalId of an `IfcDistributionSystem`
classified as `REFRIGERATION`. Supply the standard evidence fields for
`2025 OMSC`, plus `recordRef`, `recordConfirmed`, `inventoryConfirmed`,
`route`, `segment`, `assemblies`, `assembliesConfirmed` and `surveyErrorUm`.
The system's occurrence set `OregonRefrigerantReview` must match the
`RecordRef` identifier and `Route` label. All other properties below are
IFC booleans except the two integer masses. An absent property carries no
affirmative evidence.

| Route | Lean check | Additional occurrence properties |
| --- | --- | --- |
| rated | shaftRated | Enclosed, RatingVerified (including OSSC §713 review) |
| water | shaftWater | WaterRefrigerant |
| charge | shaftCharge | DirectSystem, ChargeMg, LimitMg |
| exterior | shaftExterior | Exterior, OutdoorVent |
| tested | a2lStandard | Elected, A2l, StandardVerified plus manifest methodConfirmed |
| tested | shaftTested | Same evidence plus PipeOnly, Continuous, AllJoints, TestVerified for the §9.13 review |

The system must contain exactly the identified straight vertical circular
sweep. Each floor/ceiling assembly must be represented once as a rectangular
`IfcSlab` of type `FLOOR`. Reconcile every slab ID against `assemblies`.
These gross envelopes represent the assemblies even where a penetration
uses a void. The reviewer confirms that geometry represents actual
crossings. Include combined relative error in micrometres. Count only
full crossings within the envelope as definite. Partial or marginal
intersections contribute to the possible count. Lean screens the shaft
route when at least two crossings are definite, returns review if the
trigger is uncertain and treats a lower possible count as inapplicable.
The elected design standard has a separate scope. This profile cannot
resolve elbows, segmented floors, offsets, firestopping or shaft ratings.

For `charge`, supply `occupiedSpaceErrorsUm3` keyed by every occupied
space traversed. Account for all other model spaces in `excludedSpaces`
with private reasons. Confirm the classification and completeness with
`spaceInventoryConfirmed`. The adapter checks overlap and measures
rectangular room volumes. Identify the room used for the independent
Table 1103.1 lookup in `limitSpace` and confirm its allowance with
`limitConfirmed`. Provide absolute errors in milligrams in `errors.chargeMg`
and `errors.limitMg`. Lean compares the selected room against the other
volumes, then compares the largest possible charge to the smallest
supported allowance. Overlapping bounds that could affect either decision
require review. The public notice omits the room list and quantities.

### Mechanical pipe supports

The [Oregon mechanical sample](https://shop.iccsafe.org/media/wysiwyg/material/5130L25-Sample.pdf#page=5)
covers support loading, contact materials, attachment and spacing. Follow
Table 305.4 through [its continuation and notes](https://shop.iccsafe.org/media/wysiwyg/material/5130L25-Sample.pdf#page=6)
and check §301.18 separately. The [Lean implementation](PipeSupport.lean)
selects the table branch for the reviewed pipe. An ANSI/MSS SP-58 design
requires a separate review. Do not apply this profile to plumbing or
fuel gas piping without establishing the governing provisions.

To generate a notice for the [synthetic survey](../../tools/fixtures/building/supports.json), run

```sh
dist/ifc-env/bin/python tools/building_ifc.py tools/fixtures/building/supports.ifc tools/fixtures/building/supports.json --qualitative
```

For example, item 8 identifies a dynamic load that exceeds the support
rating, cites 2025 OMSC §305.2 and asks the engineer to check the loads
and revise the support or load distribution. Lean selects a reason from
a fixed list of failure types. The notice uses original messages and
omits the force values, inspection notes, IFC identifiers and record IDs.
Use `--findings-only` in place of `--qualitative` for the designer's
numerical report. Match the item number to the private run to locate
the actual support.

The [two segments](../../tools/fixtures/building/supports.ifc) share a
rotated placement and have opposite drawing directions. Their joint
is 820 mm along the run. The middle hanger is at 800 mm, leaving a
second span of 840 mm. Lean flags that span. It also finds a dynamic
capacity shortfall at one hanger and a galvanic issue at another.
The example tests different types of evidence. It does not establish
actual loads or validate a support design.

#### Run geometry and review

* Key `pipeRuns` by an IfcGroup with ObjectType `MechanicalPipeRun`.
  Use IfcRelAssignsToGroup to join its IfcPipeSegment occurrences and
  IfcDiscreteAccessory occurrences with ObjectType `PipeSupport`. Match
  the segment IDs to `segments` and the support IDs to the keys of
  `supportRefs`. Set `inventoryConfirmed` only after checking the full
  run and all actual supports. The model hash and general coverage
  confirmation still apply.
* Each pipe has one untrimmed IfcSweptDiskSolid on a two-point polyline.
  Segments must meet end to end with a common axis and radius. The
  profile accepts straight runs along world X, Y or Z in metres or
  millimetres with upright cardinal placements. Evaluate turns,
  offsets, fittings, transitions, overhangs and unsupported ends separately.
* Locate each support's placement origin on the pipe centerline at the
  actual support station. Confirm this convention in `stationsConfirmed`.
  Physical supports must bound both ends for the numerical spacing check.
  The adapter orders stations along the increasing world coordinate.
  Neither a joint nor a guide automatically contributes a support.
  These point references cannot establish clearance from other objects.
* Set `stationErrorUm` to a nonnegative integer bounding each station's
  location error in micrometres. The adapter allows another micrometre
  for fractional coordinates. Lean includes both endpoint errors, routes
  uncertain station ordering to review and compares the largest interval.
  The detailed report numbers failing spans from one at the low coordinate
  end. Its target assumes unchanged uncertainty.
* Attach an occurrence IfcPropertySet `OregonPipeRun` to the group.
  Match the IfcIdentifier `RecordRef` against the private manifest
  `recordRef`. Confirm `recordConfirmed` only with the applicable
  classification, survey and engineering records. All fields in these
  property sets use IfcPropertySingleValue without unit overrides.
  Use IfcLabel for `Method` (`table` for this comparison) and `Material`.
  Values are `abs`, `aluminum`, `castIron`, `copperPipe`, `copperTube`,
  `cpvc`, `lead`, `peRt`, `pex`, `pp`, `pvc`, `steelPipe` or `steelTube`.
  Copper includes the corresponding copper alloy classification.
* For CPVC, PE-RT, PEX and PP supply IfcInteger `NominalMilliInch`
  in thousandths of a nominal inch. Confirm the trade designation
  from the product schedule. Outside diameter alone cannot establish it.
  Intermediate sizes without a table entry require review. For horizontal
  cast iron supply IfcBoolean `TenFootLengths` from the installation
  record. A modeling segment can differ from the installed stock length.
* Horizontal lead uses a separate IfcBoolean `Continuous` observation.
  Where the vertical guide note applies, provide the ordered `stories`
  identifiers and `storyInventoryConfirmed` in the manifest. Record one
  IfcBoolean `MidStory.<id>` for each reviewed guide location. The
  reviewer confirms placement. The detailed report uses one-based story
  positions in the supplied order. Guide and spacing outcomes are independent.

#### Individual support records

Attach `OregonSupportReview` directly to each support. Match its
IfcIdentifier `RecordRef` against the corresponding value in
`supportRefs`. Use conservative engineering demand bounds and verified
capacities on the same basis. The four load quantities below are positive
IfcInteger newtons. The other observations use IfcBoolean. Omit unknown
observations. False represents a documented negative observation.

| Check | Evidence |
| --- | --- |
| `pipeLoads` | `StaticDemandN`, `StaticCapacityN`, `DynamicRequired` and, where applicable, `DynamicDemandN`, `DynamicCapacityN` and the engineer's `CombinationsOK` finding |
| `pipeContact` | `DirectContact` and, where applicable, `MaterialApproved`, `Compatible` and `GalvanicSafe` |
| `pipeAttachment` | `HangerOrAnchor` and the applicable `AttachmentApproved` determination |
| `pipeSeismic` | `SeismicRequired` and, where applicable, `SeismicDesign` and `SeismicInstalled` |

A verified station can still participate in the spacing comparison when
a capacity record is missing. Review the other findings and the private
evidence trace before accepting an installation.

### Pipe protection

Use the [IFC4 model](../../tools/fixtures/building/shield.ifc) and
[assertions](../../tools/fixtures/building/shield.json) to test a single
vertical pipe through a horizontal sole or top member. The sample uses
[OMSC §§305.5 and 305.5.1](https://shop.iccsafe.org/media/wysiwyg/material/5130L25-Sample.pdf#page=6).
For [OPSC §312.9](https://www.oregon.gov/bcd/codes-stand/Documents/26opsc-change-summary.pdf#page=24),
use `discipline` of `plumbing`, `edition` of `2026 OPSC` and confirm the
exposed face. Do not apply the plumbing check to fuel gas.

Key `pipeProtection` by IfcPipeSegment. Its single untrimmed circular disk
sweep must cross the entire gross IfcMember. Use a rectangular member with
its length along local X. Identify the mounted IfcPlate, member and face
(`+Y` or `-Y` relative to the member). The adapter checks flush mounting
and full coverage of the pipe projection. Verify the bore, placement,
material and coverage separately using `penetrationConfirmed`,
`steelConfirmed` and `projectionConfirmed`. Confirm that the modeled pipe
radius is the actual outside radius. This local measurement uses only the
three named elements. It cannot establish protection at every penetration
or assess structural adequacy. Cut solids and angled penetrations require
separate review.

Use `edgeErrorUm`, `extensionErrorUm` and `thicknessErrorNm` for the
combined uncertainties, including model precision. Nanometres preserve
fractional micrometres in the published conversions. The chosen US or SI
basis must apply to the whole check. At the exact plumbing trigger the
result is review. The mechanical trigger is strict and the nominated face
must remain nearest across the error range. An inconclusive result never
confirms protection.

For plumbing, the smaller projection past either side of the pipe along
the framing controls. Mechanical projection is measured above a sole member
or below a top member. With the same geometry as in the example, a plumbing
review on the SI basis would report a 3 mm shortfall on each side. A centered
plate would need 6 mm more total length to address this dimension.

### Storage heaters, relief drains and washer standpipes

See [the installation checks](PlumbingSafety.lean) and the Oregon
[amendment summary](https://www.oregon.gov/bcd/codes-stand/Documents/26opsc-change-summary.pdf#page=33)
on pages 33–34, 39 and 48. Confirm the 2026 OPSC edition and installation
scope. These checks use the marked amendments. Verify the integrated
book, manufacturer requirements and any applicable approvals separately.

Use [the property sets](../../tools/fixtures/building/plumbing-safety26.ifc)
and [manifest](../../tools/fixtures/building/plumbing-safety26.json) for
reviewed records. Key `plumbingSafetyReviews` by GlobalId, select the
individual `checks` and bind `RecordRef` to `OregonPlumbingSafety`.
Confirm every selected service. A tank type alone cannot identify a water
heater. Enter dimensions and absolute errors in micrometres. Confirm
`UnitBasis` as `US` or `SI` for the printed values being used.

* **Storage heater** — Use `storageHeater` on IfcTank or IfcBoiler. Select
  the dwelling class and site seismic category independently. Check
  restraint before relying on strap geometry. Supply elevations above the
  heater base, including uncertainty in the selected restraint point.
  Anchors require their own design review. Pan applicability depends on
  location or leak damage potential. On replacement, check for either
  an existing drain or pan. Set `BothExisting` only when both are verified.
  Resolve retained equipment and partial
  replacement cases with the reviewer.
* **Relief piping** — Use `reliefDischarge` on an IfcPipeSegment for the
  entire reviewed path of an installed relief valve. Supply comparable
  nominal designations through the receiving flood level. Confirm
  `drainAirGap`, `onGradeConcreteGarage`, `exterior` or a nonqualifying
  destination. A heater pan is prohibited. Confirm ASME A112.4.1
  conformity separately from the operating temperature and use approval
  route. No check decides whether a valve must be installed.
* **Clothes washer** — Use `washerStandpipe` on an IfcPipeSegment.
  Confirm the height of the receptor above the trap weir separately from
  the rough-in elevation above the floor. The reading alone cannot
  establish that no portion of the trap is below the floor. Confirm the
  physical trap location separately in `TrapAboveFloor`. Verify
  cabinet access and room classification independently.

When combining a geometry survey and an occurrence inspection on the same
tank, standpipe or receptacle space, select distinct checks. Bind any
corresponding Oregon inspection property set to its own review entry.
The private references may differ. Shared classifications, units, readings,
error bounds, edition, scope and exceptions must agree. Unresolved records
withhold findings for that subject until the reviewer reconciles them.
The private trace identifies the source of the conflict.

#### Storage heater strap geometry

The [storage heater model](../../tools/fixtures/building/tank-geometry.ifc)
and [survey](../../tools/fixtures/building/tank-geometry.json) use a
vertical IfcTank and markers for both straps and the controls on its
local +Y face. Identify each marker in `tankGeometry`. Confirm the base
and top, the full extent of each strap, and the vertical clearance
protocol for controls directly below the lower strap. Supply an absolute
error per reading. The reader excludes other solids placed relative to
the tank and checks all four side faces for competing solids out to the
deepest marker projection. Even an adjacent wall inside that distance
requires a separate survey. The interval includes each strap's full vertical
extent so a strap crossing a zone boundary goes to review. This does
not establish the strength of a fastening or determine the seismic
category from the model. Check those separately.

#### Washer standpipe geometry

The [standpipe model](../../tools/fixtures/building/standpipe-geometry.ifc)
and [survey](../../tools/fixtures/building/standpipe-geometry.json)
use a purpose-built IfcPipeFitting marker. Its lower face denotes the weir
and its upper face denotes the reviewed rough-in datum. The vertical pipe
starts on the upper face. An IfcSlab marks the finished floor. Confirm
these conventions, the combined error of each difference and the full
physical trap above the floor (`trapAboveFloor`) explicitly.
Ordinary fitting bounds cannot establish these elevations. Each measurement
must have one source. A separate property set can cover access and room use.

### 2026 plumbing fixture efficiency

The [fixture example](../../tools/fixtures/building/fixture-efficiency26.json)
uses `fixtureEfficiencyReviews` on `IfcSanitaryTerminal` occurrences.
Match the `OregonFixtureEfficiency` record to the terminal type and
check the statutory exceptions in [ORS 447.145](https://www.oregonlegislature.gov/bills_laws/ors/ors447.html)
before evaluation. Verify new-building scope and the published unit
basis. Use the flow and volume units in [FixtureEfficiency](FixtureEfficiency.lean),
plus a separate absolute error for each quantity. Rated pressure is a
whole number in psi or kPa and must match the selected test point.

The [marked Oregon summary](https://www.oregon.gov/bcd/codes-stand/Documents/26opsc-change-summary.pdf#page=25)
supports selected installation checks. Resolve conflicting classifications,
metering faucets and temporary boosts separately. For flushing urinals,
verify the matched product's WaterSense status and average water use.
These checks leave the integrated code, product test standards and
separate appliance sales requirements for independent review.

### Plumbing fixture setting

The [two-stall model](../../tools/fixtures/building/fixture-setting.ifc)
and [survey](../../tools/fixtures/building/fixture-setting.json) check
side clearance, front space and center spacing under
[2026 OPSC §402.5](https://www.oregon.gov/bcd/codes-stand/Documents/26opsc-change-summary.pdf#page=25).
Verify the integrated code, occupancy, exceptions and separate accessibility
requirements. The Lean records also accept bidets, lavatories and urinals
for the individual comparisons that apply to each.

The IFC profile covers same-row IfcSanitaryTerminal toilet pans. In
`fixtureSettings`, confirm both faces, fixture centers and front edges,
all surrounding solids and the nearest boundaries. The `objects` map
classifies every other solid. Explicitly verify any grab bar or paper
dispenser exclusion. Resolve uncertain accessories before comparing.
Set `floorOffsetUm` and `surveyTopUm` relative to the pan base and
affirm `verticalLimitsConfirmed` for the full obstruction survey. The
example height is a survey choice. Side accessories need an explicit
classification. A corner obstruction narrowing the approach, a pair
across a room wall or a mixed row needs separate review. A flush front
obstruction is a measured zero. Verify the `dwelling` flag before applying
the residential front limit. The `tight-stalls` variation moves the
second fixture and front wall to exercise failures in all three checks.

### Shower fittings and receptor tests

Run the [shower example](../../tools/fixtures/building/showers.ifc) with
its [inspection manifest](../../tools/fixtures/building/showers.json).

```sh
dist/ifc-env/bin/python tools/building_ifc.py tools/fixtures/building/showers.ifc tools/fixtures/building/showers.json --qualitative
```

In this example the outlet rating is too high. The flow reducer has a
documented rating but serves as the only temperature safeguard. The
installer recorded no leaks, yet the test was too short and the water
depth is uncertain. Each finding has a separate scope. Use
`--findings-only` for the measured intervals and limits.

[Shower.lean](Shower.lean) uses the marked BCD summary for
[OPSC §§408.3 and 408.4.3](https://www.oregon.gov/bcd/codes-stand/Documents/26opsc-change-summary.pdf#page=27)
and [§§408.6 and 408.8.5](https://www.oregon.gov/bcd/codes-stand/Documents/26opsc-change-summary.pdf#page=28).
Confirm the integrated edition, exceptions including §403.2, applicability
of the site-built test and published unit basis before use. The two printed
length bases differ at some boundaries. No check here decides accessibility,
flange construction, slope, threshold width or compliance of an entire
shower. The checks rely on product and field records supplied in IFC.
They cannot observe an actual water test or verify a product listing.

**IFC evidence.** Set the model hash and `coverageConfirmed`. Key
`showerReviews` by IfcSanitaryTerminal GlobalId. Each entry identifies
`profile`, `edition` of `2026 OPSC`, `source`, `scopeConfirmed`,
`exceptionsCleared`, `inventoryConfirmed`, `recordConfirmed` and
`recordRef` matching the occurrence property set
`OregonShowerReview.RecordRef` (IfcIdentifier). Set `basis` to `US` or
`SI` independently of the model geometry units. Include absolute errors
in `errors` for each measured quantity. Omit unknown observations.

* `outlet` uses USERDEFINED with ObjectType `ShowerOutlet`. Supply
  `Fitting` (IfcLabel `head` or `bodySpray`) and one IfcInteger pair,
  `PressurePsi` with `FlowMilliGpm` or `PressureKpa` with `FlowMlMin`.
  Give the error under the matching flow key. A different rating pressure
  needs review. No extrapolation is performed.
* `receptor` uses SHOWER. Supply IfcBoolean `ReductionInstalled`,
  `Asse1062`, `SeparateValve`, `HasCurb` (includes a dam), `HasDoor`,
  `HighPointConfirmed`, `TemporaryBarrierVerified`, `BothFaces` at the
  drain clamp and `Watertight`. Use IfcInteger `DurationSeconds` and
  the same error key. In `OregonShowerLengths` use IfcQuantityLength
  in metres or millimetres for `CurbDepth` from drain top to curb top,
  `Opening` for the unobstructed exit and `WaterDepth` above the highest
  floor point. The error keys are `CurbDepthUm`, `OpeningUm` and
  `WaterDepthUm` in micrometres.

### Plumbing cleanouts

The [plumbing inventory](../../audit/opsc-2026-selected.csv) tracks partial
checks from the [BCD summary, p. 43](https://www.oregon.gov/bcd/codes-stand/Documents/26opsc-change-summary.pdf#page=43).
Confirm the integrated edition and the project’s published unit basis. The
deleted five-foot limit is excluded. The amendment strikes the rounded
metric height for the path. Both unit settings therefore use exactly 457.2 mm
for path height. The front survey retains its own published SI dimensions.

See the [cleanout manifest](../../tools/fixtures/building/cleanout.json).
Key `cleanouts` by USERDEFINED IfcPipeFitting of ObjectType `Cleanout`.
Select the opening face with `+Y` or `-Y`. Confirm the entire available
survey, datum, orientation and endpoints via `footprintConfirmed` for each
requested space. Both survey prisms start at the fitting face and must be
centered across the opening. A failure applies only to the nominated strip.

* `front` uses a clear USERDEFINED IfcSpace of ObjectType `CleanoutFront`.
  The reviewer selects `plane` as `plan` or `vertical` and validates the
  remaining dimension. The fitting's occurrence property set `OregonCleanout`
  supplies an IfcInteger, either `NominalMillimetres` on the SI basis or
  `NominalInchThousandths` on the US basis. Supply the nominal designation
  from the applicable schedule. Outside diameter is unsuitable.
* `path` uses `CleanoutAccess` and checks a continuous floor-based rectangle
  reaching the opening midpoint. Width and headroom must coexist along the
  entire path. Review bends and alternative approaches separately.

For [extensions](../../tools/fixtures/building/extension.json) key the entry
by IfcPipeSegment. Confirm eligibility, location and approval using
`twoWayConfirmed`, the complete run using `fullLengthConfirmed`, and absence
of offsets at its connections using `alignmentConfirmed`. Only a single
untrimmed IfcSweptDiskSolid on a cardinal two-point polyline is supported.
Round pipes still block general box-only obstruction surveys.

### Portland fire access

The [Exhibit B index](../../audit/pfc-2026-locations.csv) lists 198 headings
from 31 pages for review. In `buildingInventory`, filter by discipline
`fire` and prefix `D103.4` to see the distinct table and subsection.
Every row under `Portland 2026 Exhibit B headings` has an empty rule list.
The marker `not-adopted` records a label printed in the exhibit. A plain
heading does not establish adoption. The separate access register maps
specific findings to their sources.

[Portland Ordinance 192231](https://www.portland.gov/council/documents/ordinance/passed/192231)
adopted [Exhibit B](https://efiles.portlandoregon.gov/record/18133808/file/document/#page=28)
on September 23, 2026. The attachment carries a draft watermark. Consult the
[city's integrated edition](https://www.portland.gov/fire/permits-inspections/fire-code-oregon-portland)
and verify the project, local adoption, Appendix D and any modifications
before asserting `adoptionConfirmed`. The [access register](../../audit/pfc-2026-access.csv)
tracks open questions. The existing `fireRoadWidth` and `fireRoadHeight`
checks remain specific to the Yamhill form.

```sh
dist/ifc-env/bin/python tools/building_ifc.py tools/fixtures/building/fire.ifc tools/fixtures/building/fire.json --findings-only
```

The [synthetic example](../../tools/fixtures/building/fire.json) supplies
`fireAccess` keyed by survey IfcSpace GlobalId. Select distinct `checks`
and set `widthAxis` in the extrusion frame. Use upright USERDEFINED spaces
for complete straight runs at a verified clear height. Confirm the usable
footprint excludes shoulders. For widths, the model must include all
obstructions. The adapter subtracts edge intrusions and stops at interior
obstructions. Verify every object association and the surveyed limits yourself.
A plan projection alone cannot establish which road serves a hydrant or sign.

* Use `FireApparatusAccess` with `hydrant` pointing to an
  IfcFireSuppressionTerminal of type FIREHYDRANT. For a dead end, survey
  the entire straight run. The adapter uses the longitudinal dimension and
  `lengthErrorUm`. Exactly 300 ft, the fractional gap above 500 and below
  501 ft, special approvals and uncertainty crossing bands need review.
  In this fixture, the road meets the dead-end width and falls 304.8 mm
  short at the hydrant. Check both conditions separately.
* For lane signs, use the same road space and its surveyed width with
  `widthErrorUm`. Supply `signs` as a complete list of IfcBuildingElementProxy
  IDs with ObjectType `FireLaneSign`. Confirm the list covers both sides,
  even when empty. Count distinct sides. Resolve widths touching 26 ft
  with the fire official. Only the signed-side count is screened.
* Use `FireGateClearance` across one opening with a `gate` IfcDoor of
  type GATE. Confirm the fully open snapshot with `fullyOpenConfirmed`.
  The operation enum determines motion. Ambiguous or custom movements
  need review. Confirm gate classification and any reduction independently.
  For a reduced single gate, verify no turn is required within 30 ft on
  either approach. Evaluate each divided-road gate separately.

The two vertical movements in the text layer on page 30 have a visible
strikeout in this exhibit. The motion check excludes them. Check the
adopted text and any official modification before relying on that result.

### Separation of required access roads

`pdxAccessSeparation` checks the ordinary Portland D104.3 branch for
a commercial or industrial development. Confirm that two access roads
are required, which boundary is served, the approved access points and
the applicable text. A claimed exception involving sprinklers and site
constraints requires review. This check cannot establish that the routes
are independent or that the required number of roads has been provided.

The [IFC example](../../tools/fixtures/building/fire-separation.ifc) and
[manifest](../../tools/fixtures/building/fire-separation.json) use a
rectangular `FireServedArea` IfcSpace. Key `fireSeparation` by its GlobalId.
Nominate two `FireAccessPoint` proxies whose base centers are on the
perimeter in the survey plane. These USERDEFINED types are local survey
conventions. The adapter calculates both lengths from the model. Enter
absolute error bounds on the completed distances in micrometres. Each
nonintegral length receives an extra micrometre of rounding uncertainty.
Use a separate survey for irregular areas.

[Lean](Fire.lean) compares twice the straight-line distance with the
maximum overall diagonal. A pass covers the largest diagonal and shortest
separation in the measured intervals. Failure requires a shortfall even
at the smallest diagonal and greatest separation. The first example is
exactly at the limit. The second needs another 501.5 mm at unchanged
uncertainty. Confirm a feasible layout with the fire official.

### Fire access grades

```sh
dist/ifc-env/bin/python tools/building_ifc.py tools/fixtures/building/grade.ifc tools/fixtures/building/grade.json --findings-only
```

Use one [fireProfiles entry](../../tools/fixtures/building/grade.json) per
longitudinal survey. Key it by IfcAnnotation GlobalId with ObjectType
`FireAccessProfile` and a single Axis / Curve3D IfcPolyline. The export must
include every grade break in order as an XYZ station in the supported project
context. Nested upright cardinal placements are supported. Segment headings
can be diagonal. Split the survey when the road classification or approval
changes. A reviewer must confirm that each straight segment follows the
actual grade and that the requested profiles cover the intended road.
An interpolated curve, endpoints alone on a varying grade, a cross slope or
an elevation from a nearby model element cannot establish that fact.

Set `profileConfirmed` and `coverageConfirmed` only after that review.
This comparison depends on the nominated survey alone. Physical obstruction
coverage is separate. Supply `riseErrorUm` and `runErrorUm` for differences
between consecutive stations, including survey, modeling and coordinate
precision. The reader takes the absolute vertical difference and horizontal
plan distance. It adds one micrometre of uncertainty for each dimension
truncated to whole micrometres. A vertical or duplicate pair needs review.

Before using either grade check, confirm the road authority. Under
[ORS 368.039](https://www.oregonlegislature.gov/bills_laws/ors/ors368.html)
a city or county's adopted standards for a road under its jurisdiction can
supersede fire code specifications. Set `roadStandardsCleared` true only
when the selected grade rule still controls. Confirm approval terms and
record the private reference for any increase. Independent verification
is required for the road class, paving, installed sprinkler system and
authority of the person who approved the design.

For [Portland Exhibit B, page 29](https://efiles.portlandoregon.gov/record/18133808/file/document/#page=29)
confirm local adoption as above. Separate intersection and turnaround
profiles from other portions. An increase for an ordinary road also
requires an approved automatic sprinkler installation.

The [Yamhill guide inventory](../../audit/yamhill-2026-guide.csv) covers
55 selected references. The [April guide](https://www.yamhillcounty.gov/DocumentCenter/View/20313/Fire-Access-and-Water-Supply-Fire-Conditions-Guide-PDF#page=7)
distinguishes ordinary roads from intersections, turnarounds and water
bars. The [May inspection form](https://www.yamhillcounty.gov/DocumentCenter/View/20312/Fire-Dept-Driveway-Inspection-Form-PDF)
confirms the ordinary limit. Verify the applicable revisions with the
fire district. The guide's final eight PDF pages carry draft dates and
remain review items. Grade calculations use PDF page 7, printed page 8.

The guide refers to ORS 455.610(5) for alternatives. In the
[2025 statute](https://www.oregonlegislature.gov/bills_laws/ors/ors455.html)
the alternate-construction language appears in subsection (6). Resolve
this discrepancy before confirming any decision. For qualifying dwellings,
check [OAR 918-480-0125](https://secure.sos.state.or.us/oard/viewSingleRule.action?ruleVrsnRsn=228419)
and the [state technical bulletin](https://www.oregon.gov/bcd/codes-stand/Documents/uacs-techb.pdf).
The fire official's site assessment and the building official's selection
of alternate construction standards are separate. The checker cannot
grant either. Route bespoke approvals, grades above the modeled approval
bands and alternate suppression methods to individual review.

[Lean](Fire.lean) compares each interval by integer cross multiplication.
The whole profile meets the selected grade only if every upper bound fits.
One definite failure suffices even if another segment needs remeasurement.
Otherwise an interval spanning the threshold goes to review. The example
ends at its starting elevation, yet segment 2 drops 160 mm over a 1,000 mm
run. With the supplied Portland assumptions it needs a 10 mm reduction
in absolute elevation change at the same run. Recheck adjacent grades,
drainage, vertical curves and apparatus approach angles after any adjustment.

### Parking and straight paths

Add a `spaces` object indexed by IfcSpace GlobalId to the same manifest.
Each entry has `source`, `edition`, `scopeConfirmed`, `exceptionsCleared`,
`uncertainty`, the `rule` below and `widthAxis` of X or Y in the solid frame.
The adapter only checks nominated spaces. The [tests](../../tools/test_building.py)
construct examples at and below the limits.

* `parkingWidth` reads the marked width of a PARKING space. Eligibility as
  accessible must be established separately. This dimension does not account
  for obstructions, aisle width or signs.
* `cleanoutWidth` and `fireRoadWidth` use USERDEFINED survey spaces with
  ObjectType `CleanoutAccess` and `FireApparatusAccess` respectively.
  Confirm the volume spans the complete straight route at the correct
  vertical range using `straightSurveyConfirmed`. The adapter projects
  intersecting physical boxes across the width and finds the widest
  continuous straight strip. It reports intersecting IDs. This requires
  coordinated discipline coverage and physical context. Bends, alternative
  paths and validation of the survey height are outside these checks.

* `cleanoutHeight` and `fireRoadHeight` use the same space roles with a
  separate fixed footprint. Assert `footprintConfirmed` only for the entire
  required width, length and correct walking or driving surface elevation.
  Include vegetation and overhead services. The space height is the probe
  limit. An undersized probe cannot establish a finding.
* `applianceWidth` uses a USERDEFINED `ApplianceWorkingSpace` with
  `straightSurveyConfirmed`, `appliance` (equipment GlobalId) and
  `controlSideConfirmed`. The volume must touch the asserted face and span
  its full height. Confirm controls are centered, the survey covers the
  required depth and the level surface is suitable. Measure the uninterrupted
  strip containing the face midpoint. Do not combine unrelated depth and
  width findings to infer a compliant working volume.

### Accessible aisles and obstructions

All Oregon parking rules, including `parkingWidth`, require an explicit `pdxLongTerm`
boolean. See the [parking example](../../tools/fixtures/building/parking.json)
and [IFC4 file](../../tools/fixtures/building/parking.ifc). Run them with

```sh
dist/ifc-env/bin/python tools/building_ifc.py tools/fixtures/building/parking.ifc tools/fixtures/building/parking.json
```

Declare each `parkingAisles` entry by GlobalId of a USERDEFINED IfcSpace
with ObjectType `ParkingAccessAisle`. List the served accessible PARKING
spaces by ID in `stalls`, using the classifications below. Supply the local
`widthAxis` (X or Y) for each volume. Set `layoutConfirmed` only after
checking all served spaces, exact adjacency and designation against the plan.
For a single stall, identify the passenger side in its solid frame, e.g.
`passengerSide` of `+X` or `-X` for X width. A directly adjoining aisle
must span the stall's length at the same level in this profile. Other
geometry needs review. Two accessible stalls on opposite sides trigger
the sharing exception for the passenger-side check. The width check still
applies, including the wider minimum for a van or wheelchair-only stall
under [ODOT §1.0](https://www.oregon.gov/odot/ada/technical/ADA_Standards-Accessible-Parking.pdf#page=5).

Use `uncertainty` in µm for width. Set `classificationUncertainty` to zero
only when side and intersection classifications are unambiguous. Confirm
all relevant physical objects, ramps and the vertical extent of each
survey volume via `obstacleSurveyConfirmed`. Tangent objects have no
positive intersection. The example has a column in a shared aisle.
Expect a width match, an inapplicable side check, and an intrusion failure
for the aisle alone. The checks do not simulate a parked vehicle blocking
a ramp or establish the adequacy of the accessible route.

### Manufactured dwelling underfloor HVAC ducts

[2010 OMDISC §8-5](https://www.oregon.gov/bcd/codes-stand/Documents/md-2010omdisc-codebook.pdf#page=61)
covers underfloor heating and air conditioning ducts. Select the installation
code independently from the park or residential code. The [Lean module](ManufacturedDuct.lean)
evaluates listing, insulation, vapor permeance, bore relative to the largest
connected plenum collar, clearance, support method and an inspection of route,
damage, sealing and connections. Liner construction, field continuity, fitting
details, turns, splices, specified joint fastening and additional installation
instructions still need review.

```sh
dist/ifc-env/bin/python tools/building_ifc.py tools/fixtures/building/md-ducts.ifc tools/fixtures/building/md-ducts.json --qualitative
```

Key `manufacturedDuctReviews` by `IfcDuctSegment` GlobalId as in the
[example](../../tools/fixtures/building/md-ducts.json). Confirm the installation
scope, underfloor HVAC use, project coverage and exceptions. Match `recordRef`
to an occurrence property set named `OregonManufacturedDuct`. It carries
`ListedUL181`, `Undamaged`, `PenetrationsSealed`, `InstructionsFollowed`
and `RouteUnrestricted` as reviewed booleans. Record `SupportMethod` as
`strap`, `masonryBlock`, `pressureTreatedBlock` or `none`. Other methods
need review. Use nonnegative integer `MilliR` and `MilliPerm` in thousandths
of the US ratings and `LargestCollarUm` in micrometres. Supply a separate
error bound for each in `errors`. Reviewers must verify the product evidence
and the collar inventory.

The geometry profile uses one straight horizontal hollow circular sweep.
The inner surface represents the bore. Confirm the outer radius includes
the installed jacket. Supply `geometryErrorUm` as a bound on each derived
dimension. For the gap check only, identify the single governing rectangular
slab and confirm complete coverage of the underlying surfaces. Multiple
slabs, footings, openings or incomplete coverage block this measurement.
The adapter cannot verify site conditions, concealed damage or a listing
from shape alone. A missing product record leaves an independently measured
gap available. A missing slab leaves the product checks available.

For JSON, put the scope flags and evidence under `manufacturedDuctReview`.
Use lower camel case and supply `{value,error}` for `milliR`, `milliPerm`,
`largestCollarUm`, `boreUm` and `clearanceUm`. The bore check compares both
uncertainty intervals. The qualifying example meets the boundaries exactly.

### Federal accessible ramps

[DOJ §§405.2, 405.3 and 405.6](https://www.ada.gov/assets/pdfs/2010-design-standards.pdf#page=131)
supply three independent checks for a straight, planar ramp run in new
construction. Confirm federal applicability and the entire run between
landings. Existing sites go to review. The checks leave clear width between
handrails, landings, drainage, surface quality, edge protection, curb ramps
and Oregon requirements open.

Run the example from the repository root.

```sh
dist/ifc-env/bin/python tools/building_ifc.py tools/fixtures/building/ramps.ifc tools/fixtures/building/ramps.json --qualitative
```

The [manifest](../../tools/fixtures/building/ramps.json) keys `adaRamps`
by `IfcRampFlight` GlobalId. For the selected flight, confirm `travelAxis`
as `localX`, `fullRunConfirmed`, `newConstruction`, `accessibleRoute`, the
usual scope and coverage fields and a nonnegative `dimensionErrorUm`.
This error bounds each **difference** between endpoints, including model
rounding and field error. The adapter measures a rectangular, inclined,
open `IfcTriangulatedFaceSet` with two triangles on a common diagonal.
It accepts upright cardinal placements and reads the walking surface from
the flight Body. No thickness or solid collision volume is inferred.
The general obstruction survey flags this surface as unsupported so it
cannot clear another object's workspace. A malformed or incomplete flight
cannot establish any of the three conditions.

For JSON, supply `rampReview` with the same three booleans, `straightPlanarRun`
and `{value,error}` readings in micrometres for horizontal `runUm` and
`spanUm`, longitudinal `riseUm` and transverse `crossRiseUm`. Use absolute
differences. For rise, include top-level `unitBasis` of `US` or `SI` to
choose the printed value. [Lean](Ramp.lean) compares ratios by integer
multiplication. Both dimensions contribute uncertainty. In the example
the first flight meets all three conditions exactly, the second exceeds
all three limits, and the last straddles the boundaries.

### Federal accessible parking

The [2010 ADA Standards](https://www.ada.gov/law-and-regs/design-standards/2010-stds/)
and the Oregon parking provisions have separate scope and tests. Confirm
the applicable title, facility type, dates, exceptions, alterations and
any transfers between facilities. Use the two sets of checks independently.
The [chapter index](../../audit/ada-2010-chapters.csv) covers numbered headings
and captions on DOJ PDF pages 41–256. The 1,297 locations span 118 distinct
sections across chapters 1–10, including 1,020 subsection headings, 18 table
captions and 140 figure captions. Counts include repeated labels. Page 106
prints 241 twice. Entries preserve both occurrences. Numbered lists, individual
exceptions in prose, front matter and the subject index remain outside this
inventory. Regenerate with `python tools/ada_locators.py path/to/2010-design-standards.pdf`
using PyMuPDF. It checks the source hash, section bookmarks and figure list.
A lookup supplies a starting page for review, without inferring applicability,
state equivalence or verification of a clause.

The [federal parking index](../../audit/ada-2010-parking.csv) gives PDF page
numbers for the [DOJ publication](https://www.ada.gov/assets/pdfs/2010-design-standards.pdf).
The [Access Board guide](https://www.access-board.gov/ada/guides/chapter-5-parking/)
explains mixed medical uses and resident parking.

Run both sets on the [shared example](../../tools/fixtures/building/ada.json).

```sh
dist/ifc-env/bin/python tools/building_ifc.py tools/fixtures/building/ada.ifc tools/fixtures/building/ada.json --findings-only
```

The van stall and shared aisle satisfy the federal alternative on the
customary basis. The stall is 304.8 mm short under the separate Oregon
width check. The vehicle route passes under a low beam and the van sign
is too low. These are independent findings. A designation in the count
schedule cannot establish that a stall qualifies in the built facility.

#### Federal facility counts

Use `adaFacilities` keyed by the same IfcGroup IDs and exact partition
described under [Oregon counts](#accessible-parking-counts). Treat each
facility separately. These counts compare **scheduled designations**.
Verify technical eligibility and any allocation permitted in another
facility outside this profile. Supply `inventoryConfirmed` for a complete
partition and `distributionConfirmed` for the use allocations and
assignment to mobility units. Map every member ID in `uses` to one pool.

| Pool | Scope |
| --- | --- |
| `general` | Ordinary spaces, including employees and residential nonresidents |
| `hospital` | Patient and visitor parking serving hospital outpatient care |
| `therapy` | Patient and visitor parking for qualifying mobility rehabilitation or outpatient physical therapy |
| `resident` | Resident parking up to one per dwelling unit |
| `extra` | Resident parking over the first space per unit |

Supply `dwellingUnits` and `mobilityUnits`, both zero for nonresidential
facilities. Verify the number of units required to have mobility features
separately. Below one resident space per unit this profile follows the
Access Board guide and uses the ordinary schedule for the resident pool.
For one or more per unit, verify that every unit actually receives a
space before choosing that branch. Mixed or ambiguous allocations need
review. [Lean](Parking.lean) rounds each pool independently, sums only
shortages, and computes the federal van minimum from the number **required**.
Oregon's separate van check uses the scheduled accessible count.
Location, dispersion and shortest accessible routes remain open.

#### Federal stalls and aisles

Use `adaAisles` keyed by IfcSpace IDs as for Oregon. Set `edition` to
`2010 ADA`. Confirm the plan layout, reference elevation and axes with
`layoutConfirmed`. Use `markingDatumConfirmed` for line centers or a
verified outside-edge exception. The reviewer selects `unitBasis`
(`US` or `SI`) and confirms the appropriate printed dimensions.
The adapter measures both widths and the aisle length needed to span the
stall at its measured midpoint offset. Provide `stallErrorUm`,
`aisleErrorUm` and a combined `lengthErrorUm` including the doubled offset.
These are survey uncertainties. Review permitted field tolerances separately.

- Set `aisleMarked`, `routeAdjoins` and `roadwayOverlap` on the aisle.
  Each stall carries `stallMarked`, `angled` and its actual
  `passengerSide` on the signed local width axis. A shared aisle requires
  separate checks for each stall. The adapter derives the adjoining side.
  The angle relative to traffic requires an assertion.
- For van headroom, nominate every serving vehicle route in `routes`
  as USERDEFINED IfcSpace volumes with ObjectType `VanVehicleRoute`.
  Use the six-discipline survey and verify continuity, coverage, finished
  ground and all obstructions with `routesConfirmed`. Specify the combined
  `clearanceErrorUm`. Each rectangular probe spans the full width and
  height under review. The private trace identifies each lowest obstruction.
  An unobstructed probe establishes clearance only to its surveyed top.
- Set `wholeSiteConfirmed` only if all site parking is present, across all
  facilities. The sign exception uses that count and `assignedResidential`.
  A verified missing sign uses `signPresent` false. Otherwise identify
  the panel in `sign` as a USERDEFINED IfcBuildingElementProxy with
  ObjectType `ParkingSign`. Identify the IfcSlab below it in `finish`
  and provide `signErrorUm`. Verify `symbol` and any `vanLegend`
  separately from panel geometry. Check state signs even when the ADA
  exception applies.

#### Parking surfaces and route protection

[DOJ §502.4 and §502.7](https://www.ada.gov/assets/pdfs/2010-design-standards.pdf#page=155)
cover the transfer surface and the adjacent route. The surface requirements
also refer to [§302](https://www.ada.gov/assets/pdfs/2010-design-standards.pdf#page=108).
The [example](../../tools/fixtures/building/surface.json) runs all five
checks for a stall and its aisle.

```sh
dist/ifc-env/bin/python tools/building_ifc.py tools/fixtures/building/surface.ifc tools/fixtures/building/surface.json --findings-only
```

The fixture's stall rises at 1:60 along each horizontal axis. Its steepest
grade is about 2.36%, above the 1:48 limit. The pavement still meets the
aisle without a step. A parked vehicle projects 100 mm into the required
route strip. Use `--qualitative` for explanations without dimensions.

Under `adaAisles`, put a `surface` object on the aisle and another on each
served stall. The space volumes share a reference elevation. They specify
plan boundaries. The grid elevations describe the actual finish.

- **Survey.** Set `grid` to a placed IfcAnnotation with ObjectType
  `ParkingFinishGrid` and one Axis/Curve3D representation. Each IfcPolyline
  is a transverse row of 3D points. Include both edges and every surveyed
  station. All rows must have the same columns. The outer rectangle must
  match the space footprint exactly. Use a common horizontal coordinate
  system, integral micrometre runs and elevations, and matching seam
  stations. Mismatched seam stations leave the level check unresolved.
- **Slope.** In the aisle frame, the adapter sorts rows by increasing
  length coordinate and points by increasing width coordinate. Each cell
  splits from its lower-left to upper-right corner in plan. Number the
  triangles starting at one, row by row, with the lower-right half first.
  The numerical report identifies deficient triangles separately for each
  surface. Lean compares the sum of the squared component grades with the
  squared limit. Set `gridConfirmed` only after verifying the full survey,
  diagonal convention, exact horizontal runs, grade breaks and absence of
  unrepresented features. Supply `riseErrorUm` as the maximum combined
  vertical error of a difference between endpoints. A coarse grid across
  a curb ramp cannot establish compliance.
- **Level.** On the stall supply `seamErrorUm` for the combined uncertainty
  across the seam and `noOtherSteps` for the reviewed remainder of both
  surfaces. Under linear interpolation, equal elevations at all matching
  stations imply equality along the seam. A nonzero error bound that
  includes zero offset calls for review. This is an exact design check.
- **Finish.** Supply a private `finishRef` and reviewed `stable`, `firm`,
  `slipResistant` and `nonCarpet` on each surface. The model cannot
  establish traction or material performance. Carpet needs separate review.
- **Openings.** Record all rectangular openings in `openings` as IDs of
  USERDEFINED IfcSpace projections tagged `ParkingSurfaceOpening`.
  Use `[]` only for a verified solid surface. Confirm the inventory with
  `openingsConfirmed`. For slots provide `travelAxis` (`width` or `length`
  in that space's transverse frame) and `slotErrorUm` for each dimension.
  Lean checks the smaller dimension and orientation together. Use distinct,
  separated slots with a verified dominant direction. Irregular, touching
  or cross-boundary openings require another survey.
- **Route protection.** On each stall list `protectedRoutes` and
  `parkedEnvelopes`. Use USERDEFINED IfcSpace rectangles tagged
  `RequiredRouteStrip` and `ParkedVehicleEnvelope` on the same plan datum.
  Nominate the required clear strip adjacent to the stall or aisle and
  every verified parked projection centered within the stall. Confirm
  coverage, vehicle positions, wheel stops and required route widths
  independently with `parkingConfirmed`. Supply the combined axis gap
  error `gapErrorUm`. Lean checks every pair. Touching edges alone leave
  the strip clear at zero uncertainty. The signed separation describes the
  best separating axis, not a Euclidean distance or a relocation target.

The adapter checks nominations against relevant tagged volumes. Untagged
or missing real-world features still require a coverage review. The
[proofs](Parking.lean) cover arithmetic on supplied evidence. They do
not certify IFC interpretation or site conditions.

### Accessible parking counts

Use `parkingLots` keyed by IfcGroup GlobalId. In this IFC4 profile set the
group ObjectType to `ParkingLot`. Assign every PARKING IfcSpace to exactly
one such group via IfcRelAssignsToGroup. Use the space ObjectType to declare
one of `Standard`, `Accessible`, `VanAccessible`, or `WheelchairUserOnly`.
The last category also counts as van accessible. Classification comes from
the schedule and requires verification against the markings and sign plan.

Supply the normal scope and exception evidence, `edition` of `2025 ORS`,
`uncertainty` of 0 for exact counts, `pdxLongTerm` for the
[ORS 447.233(6) exclusion](https://www.oregonlegislature.gov/bills_laws/ors/ors447.html),
and `inventoryConfirmed` for a complete inventory of distinct stalls.
A missing or unrecognized classification prevents a finding for that lot.
An unassigned stall blocks all nominated lots. The adapter reports the
member IDs and counts. It does not detect duplicated geometry under new IDs.

Lean applies the [Oregon count table](https://www.oregon.gov/lcd/CL/Documents/ADAParkingGuidance.pdf#page=2)
to one nonempty lot. Percentage minima round up to whole stalls. Above
1,000 stalls, set `partialHundredConfirmed` only if treating a partial
hundred as a full increment has been verified for the project. The van
minimum uses one per eight designated accessible stalls rounded up, with
a floor of one. At five or more accessible stalls every van stall must
be reserved for wheelchair users. Check the OSSC and federal rules separately.
Count results establish neither dimensional compliance nor required signage.

### Oregon energy inventory

Query `buildingInventory` with `discipline` of `energy` and `prefix` of
`E` for 55 indexed entries in the five-page Oregon amendment. The
locator gives the starting page and the source hash from the corpus
manifest. Follow continuations and check the marked PDF. For instance,
E301.5(a) starts on page 4 and continues on page 5. Entries marked
`partial` link to selected experimental rules. A `source-locator`
is a reference for further review. Counts include parent headings and
do not measure coverage of the underlying standards.

### Energy forms and blower door tests

Run the [mixed-use IFC](../../tools/fixtures/building/energy-forms.ifc) with
its [manifest](../../tools/fixtures/building/energy-forms.json).

```sh
dist/ifc-env/bin/python tools/building_ifc.py tools/fixtures/building/energy-forms.ifc tools/fixtures/building/energy-forms.json --qualitative
```

The synthetic building needs review of its leakage result. The correction
report has reached the official but has yet to reach the owner. The credit
subtotal counts monitoring twice. The entered total adds up, yet eligible
measures earn 48.50 against a recalculated requirement of 48.75. One
portion also lacks verified plan locations. Use `--findings-only` for
the numbers. The default trace includes private identifiers.

[EnergyForms.lean](EnergyForms.lean) checks entries on the Oregon
[leakage form](https://www.oregon.gov/bcd/codes-stand/Documents/oeesc-blower-door.pdf),
[compliance form](https://www.oregon.gov/bcd/codes-stand/Documents/oeesc-compliance-form.pdf),
[instructions](https://www.oregon.gov/bcd/codes-stand/Documents/oeesc-compliance-form-instructions.pdf#page=2)
and [credit checklist](https://www.oregon.gov/bcd/codes-stand/Documents/oeesc-supp-energy-credit.pdf#page=2).
Find page links and unresolved issues with `buildingInventory`, discipline
`energy`, prefix `Form `. Check the governing edition and amendments
independently. The checks assume a reviewer has established applicability,
including size exemptions, manufacturing areas, alternate compliance
paths and the treatment of small secondary uses. They cannot certify
field work, measure eligibility or final acceptance.

**Evidence.** Use `energyFormReviews.air` and/or `energyFormReviews.credits`,
each keyed by IfcBuilding GlobalId. Both use the model hash and
`coverageConfirmed`. Each entry needs `edition` of `2025 OEESC`, `source`,
`scopeConfirmed`, `exceptionsCleared`, `inventoryConfirmed`, `recordConfirmed`
and a private `recordRef` matching the occurrence property sets' `RecordRef`
(IfcIdentifier). Use IfcLabel for choices, IfcBoolean for reviewed
decisions, IfcInteger for scaled numbers and IfcQuantityArea for areas
in square metres or square millimetres. The IFC properties are a project
convention. Missing values are unknown. For direct JSON, use
`energyFormReview` with the lower camel case fields in the Lean record.

**Air.** Set `OregonAirForm.Path` to `measured` or `barrier`. The latter
uses the storey inventory and `OregonEnergyAreas` below to check gross
conditioned area. An interval straddling 10,000 ft² needs review.
Below that boundary, `OregonAirForm.NewBuilding` (IfcBoolean) must
confirm new construction before a size failure is reported. Missing
classification needs review. Additions and alterations require separate
verification of the affected air barrier. See
[BCD training p. 52](https://www.oregon.gov/bcd/codes-stand/Documents/25oeesc-codeupdatetraining.pdf#page=52). Provider
independence, the design and inspections, and the certified record and
delivery have separate findings. Check deferred testing against a
completion plan.

For measurements, confirm `ApprovedProcedure` and `areaBasisConfirmed`.
Supply the following `OregonLeakageAreas` quantities and
`OregonBlowerDoor` test prefixes for the chosen `Mode`.

| Mode | Envelope quantities | Test prefixes |
| --- | --- | --- |
| `conditioned` | Exterior | Test |
| `semiheated` | Semi | Test |
| `separate` | Exterior and Semi | Exterior and Semi, in that order |
| `combined` | Exterior plus Semi less Separating | Test |

Each prefix needs `.PressurePa`, `.FlowMilliCfm` and `.RateMicroCfmFt2`.
In the manifest, supply `areaErrorsUm2` by quantity and `testErrors` by
prefix for both flow and normalized rate. Lean checks both intervals
against the envelope area at 75 Pa. Inconsistent readings or uncertain
boundaries need review. A rate over 0.35 through 0.45 cfm/ft² opens a
separate check of detection, sealing, inspection and reporting. Completing
that check leaves the rate under review. Keep the vestibule exception
separate.

**Credits.** Use `OregonCreditForm` for climate zone, exception elections,
entries in thousandths of a credit, deferred documentation and COMcheck
settings. `OnSite` means the project seeks credit for on-site renewables.
The form checks use `ExceptionSetting` values `none`, `roofEquipment` or
`other` and a separate `R01Selected` flag. Confirm the schedule with
`scheduleConfirmed`. List leaf IfcSpace IDs in `portions` with `current`
and, for combined permits, `prior` measure codes. Space
`OregonCreditArea.GrossFloorArea` quantities must sum exactly to each
storey's gross area. Supply the storey manifest as below.

Use `OregonCreditPortion` for `UseType`, `Stage`, `LocationsVerified`,
`Current.<code>` and any `Prior.<code>` amounts in thousandths.
The [form](https://www.oregon.gov/bcd/codes-stand/Documents/oeesc-supp-energy-credit.pdf)
uses H01 where [BCD training p. 51](https://www.oregon.gov/bcd/codes-stand/Documents/25oeesc-codeupdatetraining.pdf#page=51)
uses E01. Either identifies the envelope entry. Supplying both in one
schedule is a duplicate.

For R01 the screen applies the [training example on pp. 25–26](https://www.oregon.gov/bcd/codes-stand/Documents/25oeesc-codeupdatetraining.pdf#page=25)
conservatively to each prorated base. Current and eligible prior amounts
share a 60% limit. A shortfall even without that limit fails. A result
that depends on counting more goes to review. Verify the project allocation,
proration and controlling standard independently. Decisive numeric reports
show both counted and uncapped totals.

Classify each portion as `ordinary`, `centralShell`, `otherShell`,
`buildOutGeneration`, `buildOutServed`, `combinedPermits`, `substantial`,
`unconditioned`, `semiheated` or `parking`. Shells need `PermanentOnly`
confirmed. The last three use the Other row. Lean filters excluded prior
measures, weights each portion by gross area and counts the monitoring
addition once. It compares exact products before rounding displayed
totals. Fractional thousandths on the base entry need review. A reviewer
must verify stage, award amounts and any overlap between permits.

### Envelope and project energy checks

Run the [four-storey example](../../tools/fixtures/building/energy-project.ifc)
and its [review manifest](../../tools/fixtures/building/energy-project.json).

```sh
dist/ifc-env/bin/python tools/building_ifc.py tools/fixtures/building/energy-project.ifc tools/fixtures/building/energy-project.json --qualitative
```

The example satisfies the leakage exception but lacks the separate report
submission. Its proposed solar allocation fits under the reviewed cap and
meets the initial rating criterion. The formula supports fewer credits than
the project claims. Use `--findings-only` to inspect the area, rating and
credit calculations. Share only the intended export. The default output
includes private references and a model trace.

[EnergyProject.lean](EnergyProject.lean) covers selected conditions from
[construction documents](https://www.oregon.gov/bcd/codes-stand/Documents/25oeesc.pdf#page=2),
[references and envelope](https://www.oregon.gov/bcd/codes-stand/Documents/25oeesc.pdf#page=3)
and [omissions and credits](https://www.oregon.gov/bcd/codes-stand/Documents/25oeesc.pdf#page=5).
Read the visible insertions and deletions on the marked pages. The allocation
check cites [Oregon training slide 26](https://www.oregon.gov/bcd/codes-stand/Documents/25oeesc-codeupdatetraining.pdf#page=26)
separately. A reviewer must confirm the applicable provision and share.

**IFC contract.** Group subject GlobalIds by profile in `energyProjectReviews`.
Use the model hash, top-level `coverageConfirmed`, and per-subject
`source`, `edition` of `2025 OEESC`, `scopeConfirmed`, `exceptionsCleared`,
`inventoryConfirmed`, `recordConfirmed` and private `recordRef`. Use
occurrence IfcPropertySingleValue records with matching `RecordRef`
(IfcIdentifier), IfcBoolean decisions, IfcLabel choices and nonnegative
IfcInteger scaled values. Omit unknown decisions. An independent reviewer
must confirm the legal scope, project boundary and complete export.

* **references** on IfcBuilding uses `OregonEnergyReferences`. For energy
  cross-references without further modifications, record `VentilationBasis`
  (`OMSC` or `alternate` with `AlternateApproved`) and `ElectricalBasis`
  (`OESC` or `unamended`). The four flags `ReliesCompressed`,
  `ReliesRenewables`, `ReliesOnSite` and `UsesAdjustmentE` record whether
  the analysis depends on an omitted provision under E301.6(a), (c), (d)
  or E301.7(a), respectively. Installing equipment alone never implies such
  reliance. Assess other mandatory provisions and adjustments separately.
* **classification** on IfcSpace uses `OregonEnvelopeSpace`. Record
  `Classification` (`conditioned`, `semiheated` or `unconditioned`),
  `OfficialApproved` and `LimitedRadiant`. When reviewing limited radiant
  heating, supply the same private reference on `OregonRadiantReview`
  and include the [radiant survey](#hvac-energy-amendments) spot IDs
  and errors. The decision recomputes both the union of heated areas
  and the control check. Unresolved heating conditions require review.
  The approval and heating decisions remain separate.
* **leakage** on IfcBuilding uses `OregonEnvelopeTest`. Supply the
  verified, normalized test result as `LeakageMicroCfmFt2` in millionths
  of cfm per square foot. Add `errorMicroCfmFt2` and `testBasisConfirmed`
  to the manifest. Verify the correct test area, pressure and procedure
  separately. Never normalize the flow by the gross conditioned floor
  area used for eligibility. Record `TestVerified` for procedure review.
  The area cutoff is strict and the leakage cutoff includes equality.
  At exact equality, flag the filing for human review. One checkbox in
  [Part IIB of the state form](https://www.oregon.gov/bcd/codes-stand/Documents/oeesc-compliance-form.pdf#page=3)
  uses a stricter comparison than both the form’s introduction to this
  exception and the amendment. This check evaluates the amendment.
  A failure rules out this exception only. The independent E104.2 check
  uses `ReportRequired` and `ReportSubmitted`.
* **renewable** on IfcBuilding uses `OregonRenewableClaim`. Record
  `CreditSelected`, `BaseMilliCredits`, `ClaimedMilliCredits` and
  `RequiredMilliCredits` in thousandths of a credit for the numeric fields.
  The last field is the project's adjusted total requirement. In the manifest,
  `electricBasisConfirmed` establishes an exclusively photovoltaic rating
  inventory. `creditBasisConfirmed` confirms the base amount, floor ranking
  basis and use of the unrounded comparison. `capConfirmed` independently
  confirms applicability of the training share and project total. No
  credit is automatically added to the project's earned credit schedule.

**Floor inventory.** For leakage and renewable calculations, provide
`stories`, `storiesConfirmed` and `floorErrorsUm2` keyed by storey.
Each direct IfcBuildingStorey needs one `OregonEnergyAreas`
IfcElementQuantity with `GrossFloorArea` and `ConditionedFloorArea`
as IfcQuantityArea in square metres or square millimetres. Supply absolute
errors under both keys in square micrometres. Include zero conditioned
area explicitly when applicable. Confirm the schedule independently,
including the treatment of mixed occupancy, mezzanines and shared spaces.

**Renewable calculation.** Use one building and all its on-site
IfcSolarDevice occurrences of type SOLARPANEL directly contained by
storeys. Key `panels` by GlobalId with `errorMilliW` for each. Record
`MinimumPower` in `OregonSolarRating` as an IfcPowerMeasure with an explicit
W or kW unit. Thermal systems, other generators and joint projects require
separate review. Total project gross area determines the initial threshold
and the formula denominator. The deduction uses the sum of up to three
largest conditioned floor areas. Lean ranks lower and upper bounds
separately, so uncertainty can change the selected floors. A negative
residual supports no positive claim. The tests reproduce the state
example's displayed credit figure while checking the exact unrounded
amount. Verify any permitted rounding before using the result.

### Lighting alterations and efficacy

Run the [synthetic lighting model](../../tools/fixtures/building/energy-lighting.ifc)
with its [manifest](../../tools/fixtures/building/energy-lighting.json).

```sh
dist/ifc-env/bin/python tools/building_ifc.py tools/fixtures/building/energy-lighting.ifc tools/fixtures/building/energy-lighting.json --qualitative
```

The example identifies increased interior power, lost exterior control
functionality, a deficient permanent fixture and an incorrectly included
floor area. The public notice contains original reasons, suggested actions
and source links. Use `--findings-only` for the designer's power bounds,
positions of deficient fixtures and measured floor area. The default
diagnostic output includes private inputs and the extraction trace.

[EnergyLighting.lean](EnergyLighting.lean) implements selected conditions
in [E301.5(a)](https://www.oregon.gov/bcd/codes-stand/Documents/25oeesc.pdf#page=4)
and [E301.5(b)](https://www.oregon.gov/bcd/codes-stand/Documents/25oeesc.pdf#page=5).
Read the amendment markings and [Oregon training slides 37–39](https://www.oregon.gov/bcd/codes-stand/Documents/25oeesc-codeupdatetraining.pdf#page=37).
The deleted percentage in the dwelling provision can survive PDF text
extraction. All permanent fixtures must qualify in this check. No average
can offset an individual deficiency.

**IFC inputs.** In `lightingReviews`, use `interior`, `exterior`, `efficacy`
or `area`, each keyed by IfcSpace GlobalId. Use the model hash and
`coverageConfirmed` at the top level. Each space entry needs `source`,
`edition` of `2025 OEESC`, `scopeConfirmed`, `exceptionsCleared`,
`inventoryConfirmed`, `recordConfirmed` and `recordRef`. Match
`RecordRef` (IfcIdentifier) in each occurrence review set. Use
IfcPropertySingleValue with IfcBoolean decisions and IfcLabel choices.
A reviewer must confirm the system boundary, occupancy, work category,
separate determinations and completeness of the export. Unknown
decisive facts block a positive determination.

For the first three profiles, nominate one LIGHTING IfcDistributionSystem
in `system` serving only this space in `sections`. List the GlobalIds of
all directly assigned IfcLightFixture objects in `members` and key
`fixtures` by the same IDs. Space containment must agree with the
system inventory. Fixture numbers in the designer report start at one
in sorted GlobalId order. Split, shared and nested systems require
separate review.

Provide quantities in `OregonLightingRatings` on the relevant system,
fixture or lamp. Use IfcPowerMeasure in watts or kilowatts and
IfcLuminousFluxMeasure in lumens or kilolumens with explicit IfcSIUnit.
Match every rating by name in that object's `errors` map, in milliwatts
or millilumens. Rounding expands the error bound. Lean compares opposite
interval endpoints and sends unresolved comparisons to review.

* **Alterations.** In `OregonLightingSystem` set `Exterior` and classify
  `Work` as `maintenance`, `luminaire` for the qualifying retrofit or
  `system`. Record the existing system total as `PreviousInput` and each
  proposed fixture's `Input`. Include all retained loads. Set
  `AllowanceClaim` and, when needed, provide the separately calculated
  `Allowance` and manifest `allowanceVerified`. The comparison assumes
  the system and altered area coincide. A power increase can qualify
  through the verified allowance. The evaluator contains no base allowance tables.
* **Interior.** Use `CreatesSpace` and `ChangesControls` to select
  independent reviews. Report `SpaceVerified` for the new space
  determination and `ControlsVerified` for changed controls. These
  findings relay a reviewer's decisions. The existing-space power
  comparison excludes new spaces and luminaire-only retrofits.
* **Exterior.** Set `UsesBaseSite` for an allowance claim. The separate
  allowance check flags an included site amount. Each
  `OregonLightingFixture` record identifies `NewOrReplacement`. For each
  changed fixture list `devices` matching the controllers or actuators
  linked by IfcRelFlowControlElements. Compare the system's
  `ExistingFunctions` with each fixture's `Functions` using distinct
  comma-separated keys. An empty string records a verified empty set.
  A reviewer confirms equivalent functionality and actual operation.
* **Efficacy.** Confirm interior dwelling scope with `Exterior` and
  `Dwelling`. Record `Permanent` on every fixture. For permanent ones
  match `LampCount` (IfcInteger) with the `lamps` map and all aggregated
  or nested IfcLamp children. An integrated fixture without separate lamps
  needs an explicit zero and empty map. Provide `Input` and `Flux` for
  lamps and for the whole fixture when relying on its rating. Either an
  affirmative fixture result or qualifying ratings for every lamp suffice.
  A failure requires both routes to be resolved.
* **Area.** On a single unsubdivided rectangular space record
  `BuildingAreaMethod`, `Dwelling` and `Included` in `OregonLightingArea`.
  Supply `areaErrorUm2` in square micrometres. The adapter measures the
  footprint and checks its recorded treatment. Reconcile the entire
  floor schedule and allowance calculation independently.

### Energy systems and exceptions

Run the [energy systems model](../../tools/fixtures/building/energy-systems.ifc)
with its [review manifest](../../tools/fixtures/building/energy-systems.json).

```sh
dist/ifc-env/bin/python tools/building_ifc.py tools/fixtures/building/energy-systems.ifc tools/fixtures/building/energy-systems.json --qualitative
```

The office example earns enough credits for both monitoring exceptions.
The same total falls short of the outlet exception. That outlet has a
linked controller and a positive functional review, so its control check
passes. The example also has a voltage drop citation error, shared power
distribution that fails the dedicated service test, and an adverse
electrical review. Replace `--qualitative` with `--findings-only` for
credit shortfalls, aggregate loads, areas and applicable review paths.

[EnergySystems.lean](EnergySystems.lean) evaluates individual conditions
from the [Oregon definitions](https://www.oregon.gov/bcd/codes-stand/Documents/25oeesc.pdf#page=3),
[HVAC and power amendments](https://www.oregon.gov/bcd/codes-stand/Documents/25oeesc.pdf#page=4)
and [monitoring amendment](https://www.oregon.gov/bcd/codes-stand/Documents/25oeesc.pdf#page=5).
An exception failure means the reviewer must consider the underlying
requirement and any other available exception. It does not establish a
building violation.

**Inputs.** Group the subject GlobalIds under `energySystemReviews`
using the profile names below. Use the example's top-level hash and
`coverageConfirmed`. Each subject needs `source`, `edition` of
`2025 OEESC`, `scopeConfirmed`, `exceptionsCleared`, `inventoryConfirmed`,
`recordConfirmed` and `recordRef`. Clear alternate methods and exceptions
outside each test separately. For each review property set, match
`RecordRef` (IfcIdentifier) exactly to the private record reference.
Use occurrence-level single values. Decisions are IfcBoolean, choices
are IfcLabel and ratings and credits are IfcInteger. Omit unknown fields.
The adapter verifies the declared inventory against exported relationships.
An independent reviewer must confirm the export reflects the project.

**Doors and adopted provisions**

* `door` uses `OregonDoorEnergy` on IfcDoor. Match the manifest
  `building` to the parent of the directly containing IfcBuildingStorey.
  `energyDoorException` evaluates only Oregon's additions under E301.3(f).
  For `Dwelling`, supply the complete list of storey GlobalIds in
  `stories`. Set `storiesConfirmed` only after confirming one complete
  storey per legal story, including the treatment of mezzanines and
  basements. This branch covers buildings with at most three stories.
  The other branch requires `NormallyLocked`, negative `BuildingEntry`
  and explicit `Approved`. No lock or egress change follows from this test.
* `basis` uses `OregonEnergyBasis` on IfcBuilding. `UsesComputerPath`
  means reliance on §6.6.1, `UsesVoltageDrop` means treating §8.4.1 as
  a mandatory energy provision, and `UsesPowerAlternative` means using
  the general alternative removed by E301.4(e). Each is an independent
  review of the submitted compliance basis. The March 4 correction retains
  §6.6 and excludes §6.6.1. Distinguish the replacement data center power
  rule from the excluded general alternative. Review voltage drop under
  applicable installation codes independently.

**Credit exceptions and outlet control**

Use the building's `OregonEnergyCredits` schedule with `BuildingUse`,
`ClimateZone`, and whole `Credit.<measure>` values. Confirm
`creditScheduleConfirmed` only for an eligible single-use schedule
with the table footnotes checked and no unresolved adjustments. Confirm
credit allocation separately for the specific exception. An omitted
schedule cannot establish a credit claim.

* `monitoring` uses `OregonMonitoring.AllocationConfirmed` on the
  IfcBuilding. `electricMonitoring` and `buildingMonitoring` compare
  the schedule against the applicable minimum plus two credits.
  E301.4(d) and E301.6(b) allow the same two additional credits for
  both monitoring exceptions. Neither check verifies a metering design.
* `outlet` uses `OregonOutletReview` on an IfcOutlet of type POWEROUTLET.
  Match `building` via storey containment and list all linked controller
  and actuator GlobalIds in `devices` from IfcRelFlowControlElements.
  Use `DesignatedContinuous` only for a specifically designated load
  requiring uninterrupted operation throughout the year. `ControlHazard`
  records the independent safety or security determination. For
  `CreditClaim`, confirm `allocationConfirmed` in the manifest. The
  threshold is five credits above the applicable minimum. Confirm any
  proposed reuse across different exception types independently.
  `outletException` checks eligibility. For a receptacle independently
  identified as requiring control when no exception applies,
  `outletControl` requires both a device link and the reviewed
  `Automatic` finding. A missing link alone cannot prove a violation.

**Data center and computer room service**

For `hvac` and `power`, use the IfcDistributionSystem GlobalId and
`OregonDataSystem`. Specify `system`, an `anchor` computer room,
all served `sections` from IfcRelServicesBuildings and all direct
`members` from IfcRelAssignsToGroup. The anchor accepts one system
in the selected family. The adapter supports AIRCONDITIONING,
CHILLEDWATER, HEATING or VENTILATION for HVAC and ELECTRICAL for
power. Resolve nested or ambiguous groups separately.

Include all computer rooms sharing the relevant systems in `rooms`.
Each IfcSpace needs `OregonComputerRoom` with `PrimaryIT`, `Conditioned`,
and `LoadW` for the room's IT equipment load in watts. The entry carries
`recordRef`, `loadErrorW` and `areaErrorUm2` for absolute uncertainty.
The adapter sums nonoverlapping, cardinal rectangular room footprints.
Confirm `groupConfirmed` only if the group is complete and other served
spaces represent other loads. Reconcile off-model loads and independently
check that each room's net conditioned area matches its modeled footprint.

Lean compares the total load against 100 kW and the density against
20 W/ft² or 215 W/m². Both comparisons are strict. Confirm the reviewed
`DensityBasis` choice of `US` or `SI` with matching `densityBasis`
and `basisConfirmed` in the manifest. Bounded readings that could change
classification require review. The example combines two rooms, neither
of which would reach the load trigger independently.

* For a data center, `dataHVAC` checks the separate `ReviewedPath`
  and `Verified` determination. Dedicated service requires `90.4`.
  Service including other loads uses `6.5`. For one computer room
  outside the data center definition and above 10 kW, explicitly record
  `ComputerElection` for the optional path. Resolve a nonqualifying
  group room by room.
* `dedicatedPower` tests only the exclusive service exception in
  E301.4(a). Under the marked replacement in E301.4(f), `dataPower`
  checks the separate `90.4` review for distribution serving the data
  center, including shared distribution. Verify the actual boundaries
  of that review. These checks do not calculate underlying system
  efficiencies or establish the adequacy of electrical equipment.

### HVAC energy amendments

Run [the energy survey](../../tools/fixtures/building/energy-hvac.ifc)
with its [review manifest](../../tools/fixtures/building/energy-hvac.json).

```sh
dist/ifc-env/bin/python tools/building_ifc.py tools/fixtures/building/energy-hvac.ifc tools/fixtures/building/energy-hvac.json --qualitative
```

The first item records missing evidence for the separate appliance access
check. The eight energy findings follow. Three fail in this example.
The packaged unit lacks heat pump operation on its first stage and has
the wrong selection table. One of two supply outlets is still delivering
air at the test point. Two overlapping heating footprints cover 60 m²
together, exactly at this room's limit. Use `--findings-only` to see
the designer's values, including upper bounds where applicable.

[EnergyHVAC.lean](EnergyHVAC.lean) implements individual conditions in
the [marked Oregon amendment, page 3](https://www.oregon.gov/bcd/codes-stand/Documents/25oeesc.pdf#page=3)
and [page 4](https://www.oregon.gov/bcd/codes-stand/Documents/25oeesc.pdf#page=4).
Confirm the 2025 OEESC, scope of the parent provision, compliance path,
exceptions and referenced documents with the reviewer. The checks rely
on the engineering records for system function and applicable categories.

**Common inputs.** In `energyHVACReviews`, key the entries under
`packaged`, `zone`, `dwelling` and `radiant` by subject GlobalId.
Use the fixture's `source`, `edition`, `scopeConfirmed`, `exceptionsCleared`,
`recordConfirmed`, `inventoryConfirmed` and top-level `coverageConfirmed`
fields. Confirm inventory only after reconciling every relevant system,
outlet, served unit or heated area with the actual project. Match each
entry's `recordRef` to the occurrence property set's `RecordRef`
(IfcIdentifier). The occurrence fields below use IfcBoolean for decisions,
IfcLabel for choices and IfcInteger for explicitly scaled readings.
Do not add unit overrides. Supply nonnegative absolute bounds under
`errors`, keyed by each reading's property name in the same units.
Include error from rounding. Omit unknowns. Invalid records cannot pass.

**E301.3(b) — Packaged equipment.** Use `OregonPackagedHeat` on
IfcUnitaryEquipment. Record `NewBuilding`, `CoolingBtuH`, `HeatBasis`,
`PumpFirst` and `SelectionTable`. Confirm the table independently.
This profile covers new construction below 241,000 Btu/h cooling.
Existing building cases require review. Evaluate the two heating
ratings separately. The published alternatives differ when converted,
so the reviewer must set a matching `heatBasis` and `basisConfirmed`
on the manifest. Never infer a common basis from project units.

| Heating basis | Supplemental rating | Resistance rating | Upper boundary |
| --- | --- | --- | --- |
| `Btu/h` | `SupplementalBtuH` | `ResistanceBtuH` | 21,500 Btu/h |
| `W` | `SupplementalW` | `ResistanceW` | 6,000 W |

For selection under `6.8.1-1`, `packagedSupplemental` checks the upper
bound. Above the resistance boundary, `packagedFirstStage` examines
the first heating stage and `packagedSelection` checks for `6.8.1-2`.
An interval crossing a decisive boundary requires review. No equipment
performance table or selection calculation is included.

**Zone and dwelling systems.** In both profiles, `SystemId` is an
IfcIdentifier pointing to one VENTILATION IfcDistributionSystem.
Reconcile the manifest's `air.system`, `air.sections` and `air.members`
against IfcRelServicesBuildings and IfcRelAssignsToGroup. Only direct
membership of fans, ducts, fittings, dampers, terminals and
IfcAirToAirHeatRecovery is supported.

* **E301.3(c)** uses `OregonZoneTest` on the one served IfcSpace.
  `Uses621` confirms the ventilation design basis. Give active
  `HeatingMK`, `CoolingMK` and `SpaceMK` in millikelvin. Each supply
  IfcAirTerminal must carry `OregonSupplySample` with the same
  `RecordRef` and `FlowMlps` in mL/s. Supply absolute errors by terminal
  GlobalId under `outletErrorsMlps`. Verify a simultaneous sample and
  a complete supply-only inventory. `zoneShutoff` checks each outlet
  when temperature is strictly between the set points. Endpoint cases
  need review. A single sample cannot verify continuous operation.
* **E301.3(d)** uses `OregonDwellingVentilation` on a served IfcSpace.
  Confirm one space per dwelling and `Nontransient`. For a single unit,
  use the design requirement `RequiredMilliCfm` in thousandths of cfm.
  Above 60 cfm, `dwellingRecovery` checks for recovery equipment and
  the reviewed `OutdoorRecovery` finding. Represent even integrated
  recovery devices individually. The marked Oregon text deletes the
  cooling ratio sentence. Verify the unchanged provisions separately.
  For multiple dwellings, `sharedRecovery` uses the reviewer's
  `SharedVerified` result under §6.5.6.1.2 independently of the single
  dwelling trigger.

**E301.3(e) — Radiant spot heating.** Apply `OregonRadiantReview` to
the enclosed unconditioned IfcSpace with overhead heating. Confirm
`OccupiedSpot`. Use IfcRelAggregates for all heated subspaces and
list their GlobalIds under `spots`. Use USERDEFINED IfcSpace with
ObjectType `RadiantSpot` and a common floor datum. The adapter accepts
upright cardinal rectangular extrusions and measures the union of
the heated rectangles in the room frame. Confirm these footprints
against the heat distribution study. Supply `FloorUm2` and `HeatedUm2`
in `errors` as aggregate uncertainties in square micrometres. The
adapter adds one square micrometre for any fractional truncation.
`radiantFootprint` compares the combined area with the larger of
500 ft² and one tenth of the floor area. `radiantControls` checks
`Automatic` and the separate `ControlVerified` review of `ControlPath`
(`6.4.3.3.1(b)` or `6.4.3.3.1(c)`). Geometry cannot establish this
control behavior.

### Garage ventilation and fan power

Run the [garage model](../../tools/fixtures/building/garage.ifc) with
its [manifest](../../tools/fixtures/building/garage.json).

```sh
dist/ifc-env/bin/python tools/building_ifc.py tools/fixtures/building/garage.ifc tools/fixtures/building/garage.json --qualitative
```

The example has separate air and control systems for the reviewed
section. Its automatic response fails review. The programmed airflow is
exactly at the limit. Combined motor input exceeds the part-load limit
by one milliwatt at zero uncertainty. The mechanical reviewer recorded
an affirmative finding. Replace `--qualitative` with `--findings-only`
to inspect the engineering values and maximum upper bounds.

[Oregon E301.3(a)](https://www.oregon.gov/bcd/codes-stand/Documents/25oeesc.pdf#page=3)
amends garage ventilation requirements. Check the exception's strikeout
against the [state training notes](https://www.oregon.gov/bcd/codes-stand/Documents/25oeesc-codeupdatetraining.pdf#page=59).
The deleted heating and cooling qualifier does not enter the calculation.
The energy exception applies to a system serving a single section whose
combined motor nameplate ratings at design conditions total at most 5 hp.
Each of the five energy checks returns `inapplicable` in that case.
Evaluate independent mechanical requirements separately even when
the energy exception applies.

| Check | Evidence |
| --- | --- |
| `garageSystems` | Count the sections served by the ventilation and control systems and verify the controls linked to the fans. |
| `garageDetection` | Check contaminant sensor links and reviewed automatic detection and response. |
| `garageLowFlow` | Compare both the lowest achievable and the programmed flow with 20% of design capacity. |
| `garageFanPower` | At half the section design airflow, compare total motor demand with 30% of combined design wattage. |
| `garageMechanical` | Check the reviewer's separate 2025 OMSC §404 determination. This requires the applicable mechanical code and an independent review. |

**IFC setup.** Use one IfcSpace for each verified garage section. Have the
reviewer identify section boundaries, including walls restricting airflow.
An entry in `garageReviews` is keyed by the space GlobalId. Supply `source`,
`edition` of `2025 OEESC`, `recordRef`, `recordConfirmed`, `scopeConfirmed`,
`exceptionsCleared` and `inventoryConfirmed`. Set `coverageConfirmed`
on the manifest. Clear unrelated exceptions separately. Confirm inventory
only after checking all spaces served, motors at the design condition,
controls and relevant systems against the actual design. Unresolved
grouping or an omitted supply or exhaust system needs review.

* Use one IfcDistributionSystem of type EXHAUST or VENTILATION and one of
  type CONTROL. Supply the complete `air` and `controls` inventories, each
  with a `system` GlobalId, a `sections` list from IfcRelServicesBuildings and
  a `members` list from IfcRelAssignsToGroup. The adapter checks actual
  membership in both directions. It cannot establish what was left out
  of the export. Systems spanning multiple sections fail the separation
  check. Resolve shared systems before using section performance data.
* The air system supports IfcFan and passive duct segments, fittings,
  dampers and air terminals. Associate each IfcFan with its IfcController
  through IfcRelFlowControlElements. Include IfcSensor occurrences of
  type COSENSOR or GASSENSOR in the control group and link them to fans.
  Other layouts need separate analysis. Equipment links alone cannot
  establish calibration, automatic operation or contaminant coverage.
* Attach `OregonGarageReview` to the space. Use IfcIdentifier for
  `RecordRef`, `AirSystemId` and `ControlSystemId`. Use IfcLabel for
  `MechanicalEdition`. Document `MechanicalVerified`, `AutomaticDetection`,
  `AutomaticControl`, `FlowBasisConfirmed` and `HalfFlowConfirmed` as
  IfcBoolean. The last two attest to comparable section airflow data
  and a simultaneous motor test at half design airflow. Omit unknown
  fields. A negative determination records a deficiency.
* Match every fan GlobalId to a `fanRefs` entry. Its `recordRef` must
  match `OregonFanRating.RecordRef` on the fan. Use `MilliHp` as an
  IfcInteger giving the exact rating in thousandths of horsepower.
  An incomplete motor schedule cannot establish an exception. This
  profile represents all motors through their fans.
* On each fan, `OregonFanPower` gives `Design` and `HalfFlow` as
  IfcPowerMeasure in W or kW. Give their absolute errors in mW in the
  fan's `errorsMilliW` object. On the air system, `OregonGarageFlow`
  gives `DesignFlow`, `CapableFlow` and `ConfiguredFlow` as
  IfcVolumetricFlowRateMeasure with a derived m³/s unit. Give their
  absolute errors in mL/s under `errorsMlps` on the section entry.
  Property units take priority over project defaults. The adapter
  adds one unit of rounding error for each fractional mW or mL/s.

[Lean](Garage.lean) compares opposite interval endpoints using integer
products. The designer report's `maximumUpperFlowMlps` applies to
each tested low-flow point and `maximumUpperPowerMilliW` applies to
total demand. Both cap the upper endpoint including uncertainty.
The program requests review if uncertainty leaves the result unresolved.
Safety overrides and required ventilation remain independent constraints.

### Structural repairs and capacity changes

Run the synthetic [repair model](../../tools/fixtures/building/repair.ifc)
and [private manifest](../../tools/fixtures/building/repair.json).

```sh
dist/ifc-env/bin/python tools/building_ifc.py tools/fixtures/building/repair.ifc tools/fixtures/building/repair.json --qualitative
```

The first beam has a verified snow design and a deficient critical repair
review. The second beam carries its assigned demand, but one receiving
footing is short of capacity. The third beam loses capacity and falls
one newton short of its reviewed demand. Use `--findings-only` for the
third beam's existing capacity, proposed capacity and required force.

These checks implement selected branches of the [April 2026 OSSC
amendment](https://www.oregon.gov/bcd/codes-stand/Documents/25ossc-ch34-amendments.pdf).
Read the change markings. The critical damage triggers moved to
§3404.5.2.1.2. The §3404.5.2.4 exception continues on the second page.
Keep the [separate errata](https://www.oregon.gov/bcd/codes-stand/Documents/25ossc-errata.pdf#page=4)
for §3408.5.2 distinct. Confirm each exception by its substance and
effective edition. Searching the structural inventory for `34` returns
both sets of locators.

Use `repairReviews` keyed by GlobalId for IfcBeam, IfcColumn, IfcMember,
IfcSlab, IfcWall, IfcFooting or IfcPile. List the applicable selectors in
`checks`. Set `coverageConfirmed` at the top level. Each entry needs
`source`, `edition`, `scopeConfirmed`, `exceptionsCleared`, `recordRef`,
`recordConfirmed` and `basisConfirmed`. Confirm the latter only after
the engineer verifies applicability, load combinations, units and a
governing pair of positive force magnitudes for the same limit state.
Repeat for independent limit states. Refer moments, interactions,
nonlinear cases and competing load paths for engineering analysis.

On the occurrence, match `OregonRepairReview.RecordRef` to the manifest.
References are IfcIdentifier, `Method` and `SnowBasis` are IfcLabel and
the other review fields are IfcBoolean. Omit unknown answers. A false
verification records an adverse review. Supply forces separately in
`OregonGravityForces` as IfcForceMeasure with N or kN on the property or
project. Give each force a matching absolute error in whole newtons
under `errorsN`. Truncation adds a newton of uncertainty. `Existing` and
`Proposed` are capacities. `PriorDemand` and `Demand` are the predamage
and required design forces respectively.

* `snowRepair` checks `SnowVerified` under §1608 for lesser damage with
  `SnowRelated` true. Also evaluate `criticalRepair` for lesser damage.
* `criticalRepair` applies when the engineer identifies `Dangerous`
  damage or the predamage ratio exceeds the threshold for `Method`
  (ASD or LRFD). Verify the §§1605–1607 calculations independently.
  A trigger calls for `NewConstructionVerified`. Equality alone does
  not trigger this branch.
* `gravityRetrofit` checks `Substantial` damage to a `GravityMember`,
  the `Retrofit` record, post-retrofit capacity and affected supports.
* `alteredCapacity` compares capacities and checks remaining capacity
  against demand if reduced. Give `alterationSection` as `3405.3.3`
  or `3408.5.2`. Evaluate the separate `gravityLoad` check even when
  capacity stays constant.

Use `SnowBasis` of `current` or `certificate`. The latter requires a
private `CertificateRef`, `CertificateValid` and `CertificateBasisVerified`
for the applicable design snow provisions at certificate issuance.
For repairs, confirm that damage was unrelated to snow before using
this option. It does not change the basis for other loads.

For a substantial retrofit, map each directly connected element's
GlobalId in `receiverRefs` to its `recordRef` and applicable `errorsN`.
Use one IfcRelConnectsElements per pair. On each neighbor supply an
`OregonGravityReceiver` with `RecordRef`, `SourceId` (the damaged
member's GlobalId) and `Receives`. For a receiver, provide `Undamaged`,
`Retrofit`, total `Demand` including transferred loads, and `Proposed`
capacity if retrofitted or `Existing` otherwise. Check damaged receivers
separately. The adapter cannot infer load direction or discover missing
connections. Set `inventoryConfirmed` only when the engineer has checked
the complete path including foundations and all affected elements are
represented. Leave it unset for unresolved indirect transfers.

[Lean](Repair.lean) proves the interval comparisons and requires a
confirmed inventory for a positive retrofit finding. A result applies
only to the supplied evidence. The engineer remains responsible for the
design, damage classification, load path and completeness of the model.

### Quantity checks

Use `quantities` keyed by GlobalId, with the same source, scope, exception,
uncertainty and edition fields as spaces. Only direct occurrence definitions
are read. The following names are project conventions. The report identifies
the definition and contributing STEP entities. Missing physical geometry
still blocks obstruction checks when both kinds of evidence are in one file.

* `panelLighting` and `highVoltageLighting` screen the indoor floor average
  under [Oregon §§110.26(D) and 110.34(D)](https://www.oregon.gov/bcd/codes-stand/Documents/26oesc-table1-E.pdf#page=3).
  Select the applicable section independently. Scope under §110.26(D) covers
  the listed indoor service, switching, panelboard and motor-control equipment.
  Use the [lighting fixture](../../tools/fixtures/building/lighting.ifc) and
  [manifest](../../tools/fixtures/building/lighting.json) for an example.
  Supply one IfcSpace property set `OregonWorkingLight` containing
  `AverageFloorIlluminance` as an IfcPropertySingleValue of type
  IfcIlluminanceMeasure. Specify lux on the property or in the project.
  Confirm the report measures the entire working area at floor level with
  `floorAverageConfirmed`. The adapter multiplies lux by 0.3048² and then
  by 1,000 for thousandths of a foot-candle. It adds one unit of uncertainty
  for fractional results. Lean compares against 10,000 milli-fc. See the separate
  [control and maintenance checks](#electrical-door-and-lighting-records). Verify lighting outlets independently. Fixture
  locations alone cannot establish floor illuminance.

* `gravityLoad` screens the increase in design gravity load for one existing
  element under [OSSC §§3405.3.3, 3407.6.2 or 3408.5.2](https://www.oregon.gov/bcd/codes-stand/Documents/25ossc-ch34-amendments.pdf#page=2).
  Have the engineer choose the applicable section, verify the load
  combinations, snow basis and exceptions, and confirm the two forces
  refer to the same element on a comparable basis. Use an IfcBeam,
  IfcColumn, IfcMember, IfcSlab or IfcWall with one `OregonDesignGravity`
  occurrence property set. Both `ExistingLoad` and `ProposedLoad` must be
  IfcPropertySingleValue entries of type IfcForceMeasure with N or kN
  specified on the property or inherited from the project.
  The [example IFC](../../tools/fixtures/building/gravity.ifc) and
  [manifest](../../tools/fixtures/building/gravity.json) use 20 kN before
  and 21,001 N after. This calls for engineering review. With zero error,
  21,000 N is exactly at the threshold. The adapter adds 1 N to each
  affected error bound when truncating fractional newtons. Lean compares
  the highest proposed load with 105% of the lowest existing load, and
  distinguishes a definite increase above the trigger from overlap.
  `gravity_never_failed` proves the trigger alone cannot return
  `conditionFailed`. Use [alteredCapacity](#structural-repairs-and-capacity-changes)
  for capacity reductions where applicable. Separately verify
  new-structure loads and all affected elements. IFC geometry alone
  cannot establish the design loads.

* `roofLayerWeight` expects an IfcCovering of type ROOFING with one
  IfcElementQuantity named `OregonRoofLayer`. Provide `NetWeight` as
  IfcQuantityWeight (g or kg) and `NetArea` as IfcQuantityArea (m² or mm²).
  Quantity units override project units. Confirm a uniform second layer
  isolated from the existing covering and a matching area basis with
  `layerBasisConfirmed`. An average across dissimilar assemblies is unsafe.
  The adapter converts to thousandths of a pound per square foot and adds
  one unit of uncertainty if conversion requires rounding.

* `energyCredits` expects one IfcBuilding occurrence property set
  `OregonEnergyCredits`. Use unitless IfcPropertySingleValue entries.
  Supply IfcLabel `BuildingUse` (Multifamily, HealthCare, HotelMotel, Office,
  Restaurant, Retail, Education, Warehouse or Other) and IfcLabel `ClimateZone`
  (4C or 5B). Each `Credit.<measure>` is a distinct nonnegative IfcInteger.
  Confirm eligibility, completeness, the applicable table footnotes and the
  absence of further adjustments with `creditScheduleConfirmed`. Lean selects
  the threshold from [Oregon's table](https://www.oregon.gov/bcd/codes-stand/Documents/25oeesc.pdf#page=5).
  IFC supplies a declared schedule. The adapter cannot verify that the installed
  measures earned the credits. `officeCredits` accepts only the Office/4C branch.

## Related work

A December 28, 2026 search of public GitHub repository metadata, READMEs and
Lean source files found [StructLean](https://github.com/lambdaclass/stabileo/tree/975242ef39826f2c2b6f12ece1e3bdd28d9379ad/lean)
and statutory references in [lean-us-law](https://github.com/lexifina/lean-us-law).
Searches included NEC, NFPA 70, 110.26(A), ASHRAE, IFC, IfcOpenShell, building,
mechanical, electrical, plumbing, fire and accessibility terms. No end-to-end
Oregon equivalent was identified. Index coverage, ambiguous abbreviations and
private repositories limit that conclusion.

## Group R-3 design expansion

[Statewide Alternate Method 26-02](https://www.oregon.gov/bcd/codes-stand/Documents/sam-26-02-r3expansion.pdf)
is optional. Pin the 2025 OSSC, verify its applicability and record the
applicant's election for this project. The [21 checks](R3Expansion.lean)
address individual conditions. Even a complete set of positive findings
leaves other requirements open, including egress, sprinkler design, fire
assemblies, the full accessibility analysis and structural capacity.

See the [IFC4 example](../../tools/fixtures/building/r3-expansion.ifc)
and [review file](../../tools/fixtures/building/r3-expansion.json).
For each IfcBuilding, supply an OregonR3Expansion occurrence property set
with a matching RecordRef and a r3ExpansionReviews entry. Use whole
IfcBuildingStorey children, each with direct IfcSpace children where present.
Use USERDEFINED spaces with ObjectType R3Dwelling for individual units.
Confirm all stories, the aboveGrade subset and the unit-to-record mapping.
The importer compares these with aggregation relationships. Legal grade,
unit boundaries and occupancy remain reviewer decisions. Represent each
dwelling once. Route split or nested representations to review.

The building record supplies height and controlling fire separation in
micrometres, aggregate areas in square micrometres and design live loads in
thousandths of a pound per square foot. Each integer requires a matching
Error property in the same units. Review the controlling values over the
entire building. The floor and shared load checks treat the specified load
as a minimum. The exterior distance condition applies only to claimed relief.
The alarm, separation and opening flags require documented inspections.

For the ORSC11 energy option, attach one OregonR3Measure record to each
dwelling, matched to its private reference. Select one qualifying measure
per unit. Confirm even a record documenting no selection. See
[SAM pages 2–3](https://www.oregon.gov/bcd/codes-stand/Documents/sam-26-02-r3expansion.pdf#page=2)
for applicability and [ORSC Table N1102.3(2), footnote a](https://www.oregon.gov/bcd/codes-stand/Documents/26orsc-ch11.pdf#page=3)
for the combustion air condition. A documented load or possibly positive
shared area conflicts with a claim that no shared loads apply.
Rating inputs use thousandths, including AFUE as a fraction.
The reported dwelling ordinal follows sorted GlobalId order in the private
trace. A missing energy record leaves the count usable. The standard OSSC13
path requires separate review. StructuralPath selects ORSC or engineered.
Neither path verifies the underlying engineering calculations.

## Oregon accessibility scope

[AccessScope](AccessScope.lean) distinguishes affected-building status,
the state elevator requirement and verified elevator presence. For the first
two checks, conditionMet means the requirement applies. Use the third check
to screen for a missing required elevator. An unresolved exception blocks
that decision. An asserted exception needs further review.

The [example](../../tools/fixtures/building/access-scope.json) binds
accessScopeReviews to OregonAccessScope properties on each IfcBuilding.
The use classification, number of levels, elevator inventory and legal
measurement basis are reviewed inputs. Use ground area in square millimetres
and the statute's interior height in micrometres, with absolute errors.
PrivateEntity denotes the specific providers defined by statute. Classify
overlapping uses separately. Church cases require a confirmed Group A use.
The affected-building and elevator tests use different thresholds for some
private uses. Do not infer elevator absence from an incomplete IFC export.
The presence check leaves accessible routes and equipment design open.

## Corrected structural provisions

[StructuralErrata](StructuralErrata.lean) uses building-level inspection
records. See [the IFC example](../../tools/fixtures/building/structural-errata.ifc)
and its [manifest](../../tools/fixtures/building/structural-errata.json).
Bind structuralErrataReviews to an OregonStructuralErrata occurrence set on
IfcBuilding. Confirm the 2025 OSSC in both the review entry and the set.
Pair each reading with its absolute Error property.

* osscAssemblyPrimary flags an assembly majority by design occupant load
  or floor area. Use persons and square millimetres. A positive result
  establishes a classification trigger only.
* osscSfrmThickness checks one reading in micrometres against its approved
  design thickness. Select US or SI before comparing. Verify ASTM E605
  and sampling independently. Repeat for other samples and review the average.
* osscErcesBackbone and osscErcesConnection compare separate protection
  ratings in minutes. Confirm the story category, installation and method.
  Review any alternative connection protection separately.
* osscWeldInspection checks the periodic inspection record for a qualifying
  single-pass fillet or deck weld. Resolve the special inspection scope
  first. Supply fillet size in micrometres with its uncertainty.

The model binds evidence to a reviewed building. It cannot substitute for
sampling, a field inspection or the complete special inspection schedule.

### Direct elevator evidence

For positive elevator evidence, set elevatorsConfirmed and list the reviewed
GlobalIds under elevators on the building entry. The [adapter](../../tools/access_elevators.py)
verifies each IfcTransportElement's ELEVATOR designation and traces a unique
containment path to the building. Missing, ambiguous or conflicting evidence
blocks the presence finding without changing the independent scope triggers.
An empty list cannot establish absence. Use an explicit inspected inventory
for negative evidence. Presence alone says nothing about floors served.

## Local approval of alternatives

Use [alternativeApprovalReviews](../../tools/fixtures/building/alternative-approval.json)
for one decision, jurisdiction, application and discipline at a time.
Bind the local determination to the IfcBuilding using OregonAlternativeApproval
and match CodeEdition to the manifest. The supported editions are 2025 OMSC,
2025 OSSC and 2023 ORSC. AuthorityConfirmed and SameUse must establish
that the responsible official's decision applies to this project and use.
Decision takes approved or denied. An open ruling or an approval with
contradictory supporting findings needs review. Neither a manufacturer's
claim nor the existence of a listing establishes local approval.

The [Lean evaluator](AlternativeApproval.lean) requires the recorded findings
on suitability, intent and equivalence. It cannot waive another check.
An approval in a different jurisdiction or for a different use needs its own
evidence. An unresolved statewide ruling remains outside this check.

## Instantaneous domestic water heaters

[Tankless](Tankless.lean) checks trade permit coverage and approved circuit
separation for the reviewed installation. For the [IFC example](../../tools/fixtures/building/tankless.json),
bind tanklessReviews to OregonTankless records on WATER IfcBoiler objects.
Confirm instantaneous operation and whether the unit heats stored water.
A small unheated buffer alone does not establish heated storage.

Record the domestic service, space heating use, fuel and permit inventory.
For combination systems classify the heating loop as potable or nonpotable.
The isolated loop mechanical check is limited to gas-fired equipment with
confirmed approved separation. Missing permit evidence leaves a check open.
Only verified negative evidence can establish a coverage deficiency.
Review electrical work, boiler jurisdiction and other permits separately.

### Storage heater strap hardware

The [strap examples](../../tools/fixtures/building/tank-straps.json) extend
plumbingSafetyReviews for a confirmed storage heater and the selected BCD
strap method. Reuse the dwelling and seismic category gates from tankRestraint.
BcdStrapMethod confirms the specific detail under review. Document material
equivalence and washers across all connectors. For woodScrew12 use the
shallowest actual framing penetration across both ends of all straps. For
concreteAnchorQuarter use the shortest anchor length. These are the two
nominal connector designations in the reviewed detail. Supply readings and
errors in micrometres. The comparison uses the interpretation's inch basis.

Mixed attachments and other connector types need separate review. Confirm
the agency's conflicting reference numbers before relying on this detail.
These checks leave the primary restraint, its positioning and structural
capacity to separate checks.

## Horizontal wet vent connection order

The [IFC example](../../tools/fixtures/building/wet-vent.ifc) starts at an
IfcSanitaryTerminal marked TOILETPAN. Its [review file](../../tools/fixtures/building/wet-vent.json)
lists the path in drainage order, excluding the toilet and including the
final pipe segment at the reviewed boundary. List all junctions on this
path in the same order. Confirm both lists and the completeness of the
model. Use a single toilet and a nonbranching downstream path with one
outlet at each step and a second inlet at each reviewed junction.

The OregonWetVent property set records a confirmed horizontal system, the
boundary and the reviewer's finding that each junction represents a fixture
connection. Verify the closet fitting (wye or combination) and its inlet
(run or branch) independently. The importer follows directed IFC4 drainage
ports. It cannot infer the legal system boundary or fitting geometry from a
junction class. Count the first junction as the closet connection. The
[Lean evaluator](WetVent.lean) checks whether another fixture connects
downstream. The result does not address sizing, fixture eligibility, trap
protection or vent routing.

Use [buildingSMART's directed port convention](https://standards.buildingsmart.org/IFC/RELEASE/IFC4_1/FINAL/HTML/schema/views/general-usage/index.htm)
with a source RelatingPort and a sink RelatedPort. This adapter accepts only
drainage ports. Combined supply and drainage port inventories, reversing
flows, parallel outlets and complex assemblies need a separate review.

## Boiler and pressure vessel exemption claims

[ORS 480.525](https://www.oregonlegislature.gov/bills_laws/ors/ors480.html)
has its own 2025 ORS inventory entry alongside the 2024 OBPVSC. Each
[Vessel](Vessel.lean) finding concerns one claimed route. A failed
criterion may mean the ordinary requirements apply. Never adjust pressure
or safety equipment to obtain an exemption. Confirm jurisdiction with the
responsible inspector. Construction, installation, alteration, repair and
installation permit duties remain under subsection (3).

The [example](../../tools/fixtures/building/vessel.json) binds vesselReviews
to OregonVessel inspection records on IfcTank and IfcBoiler. Select individual
claims under checks and confirm the equipment classification, supporting
records and complete inventory. A model class alone cannot establish a
statutory equipment category. Both occurrence and type classifications
constrain the claim. Use a WATER boiler for on-demand units. Explicit
STORAGE tanks may support only the domestic storage route. Reconcile
other tank classifications with the selected route before proceeding.

* Use domesticHeater for the domestic rating and on-demand branches.
  Document the maximum relevant design values. Capacity uses thousandths
  of a US gallon, water temperature thousandths of a degree Fahrenheit,
  gauge pressure thousandths of psi and heat input whole Btu per hour.
* Use pressureVessel for the small volume, public assembly and low-pressure
  branches. Supply volume in thousandths of a cubic foot. Distinguish
  operating pressure, maximum setting, relief opening setting and permitted
  working pressure. Pair every reading with an absolute error in the same
  units. The low-pressure route models one relief device and requires a
  strict operating bound. A setting may equal the smaller applicable ceiling.
  Supply ReliefValve for (1)(g) and (h). ReliefDevice alone only addresses
  the device type for (3)(d). Known board action under subsection (2)
  sends overlapping pressure vessel claims to review.
* For the [beverage tank examples](../../tools/fixtures/building/beverage-tank.json)
  use pressureVessel. The `vesselBeverageSmall` and `vesselBeverageLarge`
  claims require BeverageServiceTank and ProductVolumeMilliFt3 with
  ProductVolumeMilliFt3Error, both in thousandths of a cubic foot.
  Total vessel volume cannot establish product volume. Exactly five cubic
  feet belongs to the smaller route. The larger route also requires
  PortableBeverageTank to be false and retains installation permit and
  inspection duties. Use `vesselBeveragePortable` for a separately reviewed
  portable tank classification regardless of volume.
* Use boiler or airTank for the farm routes. Document exclusive agricultural
  use, farm location and, for a boiler, greenhouse service and operating
  pressure. The boiler limit includes equality.

These checks use inspection evidence and ratings. They cannot validate
equipment condition, instrumentation, an inspector's determination or the
complete exemption statute.

## Fire alarm branch circuits

[Five checks](FireAlarm.lean) screen a confirmed 2026 OESC §760.41(B)
branch. Confirm the scope separately from §760.121 and review exceptions.
The [IFC example](../../tools/fixtures/building/alarm-circuit.ifc)
and [schedule](../../tools/fixtures/building/alarm-circuit.json) include
a dedicated branch and one with an unrelated light.

Use a fireAlarmReviews entry keyed by the IfcProtectiveDevice GlobalId.
The supported profile has one breaker or fused disconnector, one
ALARMPANEL and an explicit list of surveyed unrelated loads (otherLoads).
Identify the electrical IfcDistributionCircuit in circuit and the control
unit in alarmPanel. The importer checks the direct assignments of each
member and requires an exact match to the reviewed inventory. Multiple
feeds, nested groups, unclassified members or conflicting declarations
require more evidence. In this profile noOtherLoads is derived. Supply it
as a reviewed fact for a direct JSON fireAlarmReview.

The OregonFireAlarm property set supplies inspection findings on the
protective device. Verify permanent location information at the control
unit, identification of the disconnect, condition of the protective
device, legibility of manufacturer markings and the upstream protection
scheme. Confirm the required wording privately. The model alone cannot
establish those conditions or completeness of the actual load schedule.

## Service equipment fault current

[Oregon Table 1-E, page 3](https://www.oregon.gov/bcd/codes-stand/Documents/26oesc-table1-E.pdf#page=3)
and the [Lean checks](FaultCurrent.lean) cover selected records under
§110.24(A) and (B). Use the [switchboard IFC](../../tools/fixtures/building/service-current.ifc)
and [manifest](../../tools/fixtures/building/service-current.json) as examples.
Both boards lack geometry for the separate panel clearance check.

Bind faultCurrentReviews by IfcElectricDistributionBoard GlobalId to a
reviewed OregonFaultCurrent occurrence record. Scope11024Confirmed means
a reviewer verified service equipment outside a dwelling unit. Record
temporary service status, use of a utility value and whether a modification
affects the available fault current. Temporary energization and utility
labeling claims require review of the applicable exception. An assertion
of the unadopted §110.24(B) exception cannot waive the modification check.

The marking check covers presence, legibility, calculation date and a
separate attestation under §110.21(B). Documentation and access to the
calculation are distinct from the label. After a relevant modification
verify the revised current, ratings at the line terminals and updated
marking. Keep the calculation and equipment records private. This workflow
checks attestations and leaves the engineering analysis with the designer.

## New dwelling additional measures

[2026 ORSC N1102.3.1–2 and Table N1102.3(2)](https://www.oregon.gov/bcd/codes-stand/Documents/26orsc-ch11.pdf#page=1)
apply here only to a reviewed new dwelling on the prescriptive path.
[MeasurePackage](MeasurePackage.lean) counts each distinct measure once.
The [example](../../tools/fixtures/building/dwelling-measures.ifc)
and [manifest](../../tools/fixtures/building/dwelling-measures.json) use one
IfcBuilding per dwelling. Match an OregonMeasurePackage record to its
measurePackageReviews entry. Direct API facts use measurePackageReview.

* Set Claim1 through Claim8 explicitly. For any of the first four
  selections require EarlierClaimsVerified after a separate review of every
  such selection. Do not infer eligibility for a wall or envelope upgrade
  from its label. The heat loss credit cannot combine with either upgrade.
* Confirm RouteVerified independently of the credit count. Check duct
  placement and HVAC exception eligibility separately. Use Basis US or SI,
  DwellingMm2 for the dwelling size branch and ConditionedMm2 for renewable
  sizing. These are separate area determinations, in square millimetres.
* Use thousandths for heating efficiency (MilliHspf2), heat recovery as a
  fraction (MilliSre), combined fan performance (MilliCfmPerWatt) and
  tested air changes (MilliAch50). Confirm whole-house heat recovery,
  combined fan coverage and independent testing. Confirm the primary-zone
  ductless replacement and all bedroom zonal controls.
* For heat loss, verify the reference and proposed calculations under
  Table N1104.1(1) before setting UaBasisConfirmed. Use the same units
  scaled by a thousand for ReferenceMilliUa and ProposedMilliUa.
* RenewableMilliW is installed on-site power in milliwatts. The evaluator
  compares both the fixed and area-dependent minimums and rounds the
  required power up to a whole milliwatt. Additional capacity earns no
  additional credit. All readings need an absolute Error in the same units.

The count check requires sufficient selections and evidence for each one.
Resolve any failed or ambiguous individual credit before relying on that
count. The separate duct and split-system records retain their own reviewed
counts. Use a consistent schedule across all three records.

## Heating and cooling input controls

[ZoneControl](ZoneControl.lean) covers a second part of
[2026 ORSC N1105.4.3](https://www.oregon.gov/bcd/codes-stand/Documents/26orsc-ch11.pdf#page=15).
Use the [IFC model](../../tools/fixtures/building/zone-control.ifc)
and [manifest](../../tools/fixtures/building/zone-control.json) as examples.
The thermostat inventory remains a separate system check.

Supply one OregonZoneControl occurrence survey on each entire IfcBuildingStorey
or IfcSpace representing a confirmed whole zone. List the GlobalIds of the
directly serving HVAC systems under systems in each zoneControlReviews
entry. Verify the boundary and complete system inventory independently.
Split representations, indirect connections and multi-space zones need
further review. Confirm that the selected survey covers every input to
that floor or zone. The importer reconciles IfcRelServicesBuildings
assignments. It cannot establish the installed controls' behavior.

Use Location ordinary, basement or garage. Confirm Heated and Cooled.
For each active service record HeatMode or CoolMode as manual, automatic,
both or absent. Confirm ready accessibility and the ability to restrict
or stop that input in HeatAccessible and HeatRestricted or their cooling
counterparts. Partially conditioned basements and garages require review.

## New dwelling energy summaries

[EnergySummary](EnergySummary.lean) screens the posting and disclosures in
[2026 ORSC R109.1.7](https://www.oregon.gov/bcd/codes-stand/Documents/26orsc-ch01.pdf#page=13).
See the [four dwelling model](../../tools/fixtures/building/energy-summary.ifc)
and [manifest](../../tools/fixtures/building/energy-summary.json).

Use one IfcBuilding per dwelling with an OregonEnergySummary occurrence
survey and an energySummaryReviews entry. When Posted is true, link the
building through IfcRelAssociatesDocument to one IfcDocumentReference named
OregonEnergySummary. Its Identification must match the private summaryRef
and be unique across dwellings. The importer never opens the document.
Verify the site, preparer, visibility, durability and content independently.
A confirmed absent posting fails the posting check alone. Missing evidence
cannot establish absence.

Record Chapter11Selected from the permit. For applicable measures confirm
TableReferenceResolved only after reconciling the printed reference with
the approved schedule. Check multiple values across the whole envelope.
Keep TypesAndSizes for the equipment inventory and report efficiencies for
ordinary equipment, including in mixed installations. SpecialHeaters covers
unvented gas room heaters, electric furnaces and electric baseboard units.
Verify their count and locations. Refer disputed sizing requirements for review.
Use Path prescriptive, eri or simulated. Report both ratings whenever determined
and both reporting stages for a simulated design. Check the underlying test
results, calculations and other required disclosures separately.

## Portland fire access turns

[FireTurn](FireTurn.lean) compares the inside and outside radii of one
reviewed turn under [D103.3](https://efiles.portlandoregon.gov/record/18133808/file/document/#page=29).
The [example](../../tools/fixtures/building/fire-turn.ifc) and
[manifest](../../tools/fixtures/building/fire-turn.json) demonstrate adequate
radii, short radii, different centers and uncertainty at the limits.

Supply a FireAccessTurn IfcAnnotation directly contained in the reviewed
IfcSite. Each fireTurnReviews entry names the site GlobalId in site and
provides a nonnegative integer surveyErrorUm for each radius. The
OregonFireTurn occurrence survey identifies the applicable road, the
center and both drivable edges. Use a single Axis / Curve2D representation
with two circular arcs trimmed by parameters in radians, identical angular
extents and sense, cardinal axes and upright placements. The importer
orders the arcs geometrically and checks center agreement. It rejects
unresolved endpoints and adds declared precision and numeric rounding
to the survey error. Use metres or millimetres with explicit precision.
A property value cannot substitute for the radius geometry.

Confirm the inventory, integrated language, accepted minimum interpretation
and applicable road standards independently. A modification, exception,
uncertain comparison or conflicting center needs review. The findings
cover only the two radii. Check roadway width, vehicle travel, grade,
approach, departure and alternative designs separately.

## Default ratings for low-volume glazed doors

[DoorDefault](DoorDefault.lean) screens column selection, pane spacing
and fill, coating, thermal break and adjustments for a reviewed
[2026 ORSC Table N1114.3(2)](https://www.oregon.gov/bcd/codes-stand/Documents/26orsc-ch11.pdf#page=28)
entry. Use the [IFC doors](../../tools/fixtures/building/door-default.ifc)
and [manifest](../../tools/fixtures/building/door-default.json) as examples.

Use an IfcDoor with PredefinedType DOOR, an OregonDoorDefault occurrence
record and a doorDefaultReviews entry. Confirm the low-volume count for the
entire manufacturer group in Oregon for that calendar year. Confirm the
whole-door fraction basis. Supply Pset_DoorCommon.GlazingAreaFraction as
a unitless IfcPositiveRatioMeasure and glazingErrorPpm as the absolute
survey error in parts per million. The reader adds conversion uncertainty.
A fraction spanning the column boundary requires review. Resolve separate
panel areas, assemblies or type overrides before using the fraction.
Its absence leaves the independent product checks available.

Use full or half for SelectedLite. Supply the smallest pane gap in GapUm.
Gas accepts air, argon, co2, sf6, argonSf6 and krypton. SelectedGas is the
air or argon row category. SelectedGapUm is the exact tabulated spacing.
Use clear, lowE1, lowE2 or lowE4 for Coating and parts per million for
emissivity. Confirm the row exists for the pane count and construction.
Material is wood or foamCore. For a claimed break, record conductivity
in thousandths of Btu·in/(h·ft²·°F) and thickness in micrometres.
Divider is none, trueDivided or between. For between, measure the
smallest clearance to either pane. Verify spacer eligibility separately.

RowVerified confirms an independent reading of the applicable unadjusted
entry, including product eligibility. Use exact thousandths of customary
U-factor for BaseMilliU and AssignedMilliU. Only the private record carries
those inputs. The comparison checks the adjustments, without determining
whether the installed assembly satisfies a project envelope target.

## Portland aerial access

[Aerial](Aerial.lean) screens a selected route under
[Portland D105.1](https://efiles.portlandoregon.gov/record/18133808/file/document/#page=31).
See the [survey](../../tools/fixtures/building/aerial.ifc) and its
[manifest](../../tools/fixtures/building/aerial.json). Verify the adoption,
jurisdiction, special approvals and applicability for each IfcBuilding.

Provide an OregonAerial occurrence survey. In its aerialReviews entry,
list each AerialAccessHeight IfcAnnotation GlobalId in heightSurveys.
Confirm the established grade plane and complete roof feature inventory
in gradeAndFeaturesConfirmed. Supply a nonnegative integer heightErrorUm
covering the surveyed span. Directly contain the dimensions in the building
and share its upright placement. Use Name Eave for a pitched-roof eave,
WallIntersection for an exterior roof-wall junction or Parapet for the top
of a parapet. Each Axis / Curve3D representation must hold one upward
two-point vertical IfcPolyline starting at the common grade elevation.
The importer takes the greatest span and includes model precision and
conversion uncertainty. It cannot identify missing real-world features
or determine the legal grade plane from an incomplete model.

A height interval spanning the strict trigger needs review. Above the
trigger use Route aerial for a decision on documented road approval, or
exception for separate conditions and a combined result. The latter needs
the complete building survey, including exit enclosure ratings, the
steepest roof slope in hundredths of a percent, stair access, signage and
standpipe requirements. Confirm all required stairs and access devices.
For the unoccupied roof device option, record the narrowest clear rail
spacing and clear hatch dimensions in micrometres. Verify the shorter side
as width. Review measurements that meet only one of the conflicting printed
values. An unsuccessful exception does not decide compliance by other routes.

## Park lot electrical service

[ParkService](ParkService.lean) covers parts of
[2002 OMD&P 10-4.2](https://www.oregon.gov/bcd/codes-stand/Documents/md-2002-mdparks-code.pdf#page=287).
The [sample](../../tools/fixtures/building/park-service.ifc) and
[manifest](../../tools/fixtures/building/park-service.json) use one
IfcProtectiveDevice circuit breaker per reviewed lot. The breaker is
directly contained in the IfcSite named by lot in parkServiceReviews.
Provide the OregonParkService occurrence survey and confirm the applicable
park scope and amendments. Use Work newPark or newPortion for the lot
checks. Work marked existingPark goes to separate review
except for the replacement energization history.

A breaker alone cannot establish available service. Independently confirm
the fixed rating as the lot service capacity in fixedServiceRatingConfirmed.
The importer reads Pset_ElectricalDeviceCommon.RatedCurrent in whole
amperes and rejects separate settings and type overrides. Confirm the
additional equipment connection independently. In a flood hazard area,
use the lowest surveyed electrical connection relative to the verified
base flood level, in micrometres. Record zero for a confirmed connection
at or below that level. Cover every connection including common equipment
before drawing any inference beyond the surveyed lot.

For a newer dwelling in an older park, compare the demand to the original
service independently and verify the sequence of upgrades and energization.
Missing dates or uncertain sequence require follow-up. No finding authorizes
energization or replaces electrical review.

## Park pedestrian segments

[ParkWalk](ParkWalk.lean) screens selected sidewalk and street walkway
conditions in [10-5.4](https://www.oregon.gov/bcd/codes-stand/Documents/md-2002-mdparks-code.pdf#page=293).
Use the [surface model](../../tools/fixtures/building/park-walk.ifc) and
[manifest](../../tools/fixtures/building/park-walk.json). Confirm new
park work, amendment review and the complete segment inventory. Kind
is sidewalk or streetWalkway. Shared vehicle routes, temporary parks,
alternative designs and existing conditions need separate review.

For an OregonParkWalk survey use a USERDEFINED IfcSlab with ObjectType
ParkWalkSurface. Supply one open IfcTriangulatedFaceSet containing two
triangles spanning a single rectangular plane. In parkWalkReviews declare
travelAxis as localX and dimensionErrorUm as the absolute measured error
for each dimension. Verify the orientation in AxesConfirmed. The reader
allows level segments and adds model precision and conversion uncertainty.
Lean compares the two slopes without rounding ratios. A warped surface,
missing axis or unsupported geometry leaves the dimension checks unanswered.

Inspect slip resistance, reductions in usable width and, for street
walkways, traffic separation and remaining vehicle width. A wide slab
alone cannot establish those conditions. Check continuity between every
lot, common facilities and the public way, pavement construction and
applicable OSSC accessibility provisions separately.

## Park lighting surveys

[ParkLighting](ParkLighting.lean) checks [10-3.4](https://www.oregon.gov/bcd/codes-stand/Documents/md-2002-mdparks-code.pdf#page=286)
against the [lighting example](../../tools/fixtures/building/park-lighting.ifc)
and [manifest](../../tools/fixtures/building/park-lighting.json). Separate each
surface into an IfcSpace of type USERDEFINED with ObjectType ParkLightingZone.
Use OregonParkLighting for the inspection and classify Area as connector
for the street linking the park to the public way, or as street, alley,
abuttingPath or separatePath. Confirm the entire surface and maintained
lighting basis. A fixture count does not establish illuminance.

Provide one OregonParkIlluminance occurrence set with MaintainedAverage
and MaintainedMinimum as IfcIlluminanceMeasure in lux. Supply the absolute
error per measurement in lightingErrorMlx in parkLightingReviews.
The importer adds conversion uncertainty. Lean checks the distribution
by cross multiplication. An entirely dark surface cannot meet the ratio
check. Separately confirm photocell operation at dusk and dawn and verify
the restrictions on resident access and maintenance overrides.

## Park lot coverage

[ParkLot](ParkLot.lean) checks [10-3.5](https://www.oregon.gov/bcd/codes-stand/Documents/md-2002-mdparks-code.pdf#page=286)
against a [rectangular survey](../../tools/fixtures/building/park-lot.ifc)
and [manifest](../../tools/fixtures/building/park-lot.json). Use one IfcSite
per lot with an OregonParkLot record. Directly contain a ParkLotBoundary,
each ParkDwellingFootprint and each ParkAccessoryFootprint as IfcAnnotation
objects. Use one Axis / Curve3D representation with a closed five-point
IfcPolyline in a common horizontal plane. Only cardinal rectangles are
supported. Resolve overhangs, legal boundaries and footprint definitions
independently. Keep unrelated annotations separate.

Supply lotBoundary, dwellingFootprints and accessoryFootprints by GlobalId in
parkLotReviews. Explicitly list an empty accessory inventory where appropriate.
Confirm lotAndFootprintsConfirmed after checking the entire site. Provide
absolute lotErrorMm2 and occupiedErrorMm2. The importer calculates the union
of the footprints, bounds the areas for model precision and rejects footprints
outside the surveyed lot. Lean compares the resulting intervals without
rounding percentages. Verify other land use and setback limits separately.

### Alterations and accessible paths

[AccessTravel](AccessTravel.lean) evaluates six separate 2025 ORS 447.241
conditions for one affected primary function area. Set `alteration` for
confirmed covered work and `primaryFunctionAffected` for actual or potential
impact on access or usability. Confirm affected-building scope independently.
Set `planRoute` to select barrier removal plan evidence instead of the ordinary
cost and priority checks. The [example](../../tools/fixtures/building/access-travel.json)
binds each IfcBuilding's OregonAccessTravel occurrence properties to its
`accessTravelReviews` entry. Direct requests use `accessTravelReview`.

* For costs, confirm the eligible primary function scope, full access estimate,
  and the preceding three years of same-path work. A reviewer determines
  `aggregationRequired` including whether prior work left the path inaccessible.
  Require `costScheduleConfirmed` and map `costItems` to distinct IfcCostItem IDs
  assigned only to this building. Name each item for its role (`currentCents`,
  `claimedBasisCents`, `pathCents` and, when required, `priorCents`). IFC values
  are single unconditional USD lump sums **in dollars**. The adapter checks
  whole cents on decoded values. Lean uses integer cents. The claim requires
  four times the full access cost to exceed the verified basis. Equality fails.
  This does not grant relief or determine the work feasible within the limit.
* For prioritization, review greatest access and compare the first outstanding
  feasible category with the first selected one. Use parking, entrance, route,
  restroom, telephone, fountain or additional. Review the remaining order by hand.
* For a plan, check document presence, equivalent removal and evidence of a
  due review separately. Confirm authority acceptance before judging review
  records. A reviewer determines whether completion or the three-year interval
  triggers review. No schedule dates are inferred from the model.

Keep IFC, assertions, traces and extracted facts private. The report and notice
omit cost amounts, item IDs and project references. See [source notes](SOURCES.md#alterations-and-accessible-paths).

### Park play areas under state law

[ParkPlay](ParkPlay.lean) checks dedication, the smallest separate area and
the combined area independently under the 2025 ORS. Confirm park scope,
historical exclusions and whether the park accommodates children under 14.
Supply a separately reviewed count of manufactured dwellings occupied by
children. Count dwellings once. Lot capacity and the number of children
cannot substitute for this count. A zero count with a positive trigger
requires review for the combined-area screen.

The [survey example](../../tools/fixtures/building/park-play.json) links each
IfcSite to an OregonParkPlay occurrence record and its `parkPlayReviews`
manifest. Store the aggregate `OccupiedDwellings` as an IfcInteger with
`CountConfirmed`. Do not include household identifiers. Confirm
`playAreasConfirmed`, list each directly contained ParkPlayArea IfcAnnotation
ID in `playAreas` and state the additional absolute survey error per rectangle
in `areaErrorMm2`. A verified absence needs an empty list. Positive surveys
use separate closed rectangular Axis polylines on one plane, in metres or
millimetres with cardinal placements. The adapter rejects potential overlap,
unlisted markers and area overrides. Keep the model and raw evidence private.

For `parkPlayReview` in the direct API, provide `smallestMm2` and `totalMm2`
as area readings with integer value and error. Both area checks use exact
square-foot conversion and return review when the interval straddles the
applicable minimum. [Source notes](SOURCES.md#statutory-park-play-areas)
describe the distinct park code inquiry.

### Park street segments and dwelling spaces

[ParkExtent](ParkExtent.lean) covers a surveyed internal street segment or
manufactured dwelling space under the 2025 ORS. Select `kind` as `street`
or `space` in the direct `parkExtentReview` record. Confirm whether the work
is covered after reviewing construction history and exceptions. For streets,
verify the owner's parking policy, surface, drainage, obstructions and traffic
access independently. An empty street cannot establish the parking policy.

The [IFC4 example](../../tools/fixtures/building/park-extent.json) uses one
IfcSite per survey, OregonParkExtent occurrence properties and a directly
contained ParkStreetBoundary or ParkSpaceBoundary IfcAnnotation. The
`parkExtentReviews` entry identifies its `boundary`, confirms it with
`boundaryConfirmed`, states the world `widthAxis` (X or Y), and adds
`distanceErrorUm` to uncertainty in both dimensions. Use a closed rectangular
Axis survey in metres or millimetres. The adapter derives perpendicular
dimensions from the declared axes. Each decision applies only to the
nominated extent. Review other segments, curved edges, local requirements,
fire routes and [other park rules](SOURCES.md#park-streets-and-spaces) separately.

### Accessibility alternatives under SAM 17-01

[AccessAlternate](AccessAlternate.lean) applies the public ruling to a proposed
alternative involving a Chapter 11 technical feasibility question. All five
checks in this group come from [the ruling](SOURCES.md#accessibility-alternatives).
Use `buildingInventory` with prefix `SAM 17-01` to see pages and source hashes.
The integrated chapter and its technical dimensions still need separate review.

The [IFC4 example](../../tools/fixtures/building/access-alternate.json) links
an IfcBuilding's OregonAccessAlternate occurrence record to a single
IfcDocumentReference named OregonAccessReview. Its Identification must match
the private `recordRef` in the properties and `accessAlternateReviews` entry.
Use IfcRelAssociatesDocument to bind the review to this building alone.
The importer checks the link without reading or fetching document contents.

For direct requests use `accessAlternateReview`. Supply a verified comparison
against the applicable 2010 ADA technical requirements, the local official's
equivalence determination and a separate assessment of statutory duties.
An affirmative local finding cannot change a failed baseline comparison.
For alterations, document whether full compliance is unlikely because
an essential load-bearing frame member would need alteration or removal,
or because site constraints prevent the necessary compliant work. An
unsupported claim cannot establish maximum feasible access. The latter
check also requires confirmation of technical infeasibility. None of
these findings approves a proposed alternative.

### Accessible parking signs in Oregon

[ParkingSign](ParkingSign.lean) reviews individual accessible stalls serving
affected buildings under the 2025 ORS. Confirm the new construction or
restriping scope, stall designation and airport exception. The Oregon
sign checks apply independently of the federal parking sign screens.

Use the [IFC4 sign manifest](../../tools/fixtures/building/parking-sign.json)
with OregonParkingSign occurrence properties on each reviewed PARKING
IfcSpace. Set `designation` to accessible, van or wheelchair. A supplied
space ObjectType must match Accessible, VanAccessible or WheelchairUserOnly.
Confirm the panel inventory with `signPanelsConfirmed` and map designations
R7-8, R7-8P and OR7-8c to their respective GlobalIds under `signPanels`.
Use an empty mapping only after verifying absence. Each surveyed panel
is a directly contained USERDEFINED IfcBuildingElementProxy with ObjectType
ParkingSign and the corresponding sign code as its Name. Supply upright
rectangular extrusions in metres or millimetres and nonnegative elevations.

The importer derives panel presence and compares elevations through Lean.
For direct `parkingSignReview` facts, `vanTopUm` and `baseBottomUm` are
the upper van edge and lower primary edge. Each has absolute uncertainty
`signErrorUm`, including model precision in IFC mode. Touching edges are
accepted only when the entire supported interval preserves vertical order.
Verify identification, visibility, legends, reflectivity and post use by
inspection. Check [mounting and other duties](SOURCES.md#oregon-parking-signs)
separately.

### Local exhaust fans in new 2023 ORSC dwellings

[ExhaustFan](ExhaustFan.lean) checks one reviewed local fan serving one
bath or spa room, toilet room without bathing or spa facilities, or domestic
kitchen hood or downdraft. Use `service` values bathSpa, toilet or kitchen,
and `mode` continuous or intermittent. Verify natural ventilation under
R303.3.2 for the toilet-room route. Refer remote fans, ductless exceptions,
shared systems and existing work for review.

The [IFC4 manifest](../../tools/fixtures/building/exhaust-fan.json) uses
`exhaustFanReviews` and an OregonExhaustFan occurrence record. Confirm
`servedSpace` and `serviceConfirmed` against direct containment of an
IfcFan in one IfcSpace. The project-specific Pset_OregonFanRatings
stores RatedFlowRate as an IfcVolumetricFlowRateMeasure in m³/s.
`flowErrorMilliCfm` adds survey uncertainty to the conversion bound.
Direct `exhaustFanReview` records use `capacityMilliCfm` in thousandths of
a cubic foot per minute. Confirm the chosen rating point independently,
including static pressure for intermittent bath fans.

Sound uses `soundMilliSone` in thousandths of a sone. For an intermittent
fan supply a separate maximum rating as `maxMilliCfm`. A controller, product
rating, duct route or outdoor termination requires separate reviewed
evidence. [Source limits](SOURCES.md#residential-exhaust-and-ventilation)
include energy certification and the scope of whole-house service.

### Whole-house ventilation in new 2023 ORSC dwellings

[HouseAir](HouseAir.lean) reviews control access, simultaneous balance,
distribution for a claimed credit, intermittent runtime and adjusted supply.
Use one dwelling per IfcBuilding. The [example](../../tools/fixtures/building/house-air.json)
pairs `houseAirReviews` with OregonHouseAir properties. Confirm that the
occurrence Qto_BuildingBaseQuantities GrossFloorArea in square metres is
the applicable house area. Set `areaBasisConfirmed` and supply additional
absolute uncertainty in `areaErrorMilliFt2`. List the unique GlobalIds of
all Bedroom IfcSpaces in `bedrooms` and confirm `bedroomsConfirmed` against
the floor plan. Spaces must be aggregated directly or through one storey.

For direct `houseAirReview` records, provide `areaMilliFt2` as a reading in
thousandths of a square foot and `bedroomCount` as a count. Measure outdoor
supply and exhaust in thousandths of a cubic foot per minute. The mean
is used only for balance. `method` selects equation or table. The latter
requires an independently verified unadjusted `tableMilliCfm`. Confirm
direct duct delivery to all bedrooms and at least one qualifying living,
dining or kitchen space. Resolve inconsistent credit claims before using
the rate. For intermittent operation verify `leastSeconds` across every
four-hour window and an independently checked multiplier in thousandths
(`factorMilli`). The example uses synthetic factor evidence. The software
does not infer a factor from runtime. Keep the model, private measurements
and bedroom schedule local. Separate [source notes](SOURCES.md#whole-house-ventilation)
describe the limits of the comparison.

### Wiring supports on straight runs

[WiringSupport](WiringSupport.lean) uses separate 2026 OESC conditions for
support spacing and end fastening. The [IFC4 example](../../tools/fixtures/building/wiring-support.json)
uses OregonWiringSupport on IfcCableSegment (MV, MI, NM) or a conduit
IfcCableCarrierSegment (FMC, LFMC, ENT). Identify the wiring method and
explicit SI or US basis. For MV confirm the equipment termination, pull
box or vault condition. For NM verify protective raceways, cable shape
and staple orientation separately.

Supply the complete straight Axis as a two-point 3D polyline. Assign
each WiringSupport IfcDiscreteAccessory to the run with IfcRelAssignsToProduct.
Its placement origin must be on the axis. List the marker IDs in `supports`
and provide `supportsConfirmed` and additional absolute `stationErrorUm`
per station in `wiringSupportReviews`. Confirm each marker actually secures
the run and both endpoints are the relevant entries or terminations.
The adapter measures consecutive gaps and both end gaps, including nested
placements, diagonals and conversion uncertainty. With one marker the
inter-support interval requires review.

For direct `wiringSupportReview` records use `longestGapUm` and
`furthestEndUm` readings. For a surveyed straight NM run without slack
the entry separation and intervening cable length coincide but have
distinct limits. Curves, loops, slack, protected portions and other
exceptions require review. See [source notes](SOURCES.md#wiring-supports).

### Fire code circulation paths

[2025 OFC §1003](EgressVolume.lean) screens ordinary flat paths on reviewed
projects. Confirm the authority, new-work scope, applicable edition and
coordination with the building code before setting `authorityConfirmed`.
All OFC §§1003–1005 records require `newConstruction` and
`residentialException` under §1001.1. Existing work needs review. Route
qualifying residential projects to the residential provisions. For any
published unit pair, supply the selected basis and `basisConfirmed`
(including OSSC area claims).
Select `ordinaryFlatPath` only after checking the location exclusions in
[the sample source notes](SOURCES.md#oregon-fire-code-sample). Resolve
door hardware, accessible elevators and any alternate or exception separately.

The [example](../../tools/fixtures/building/egress-volume.json) uses one
IFC4 USERDEFINED IfcSpace of ObjectType EgressVolume per surveyed path.
The rectangular extrusion extends from finished floor to the flat ceiling.
Directly contain only USERDEFINED OverheadProjection IfcBuildingElementProxy
boxes. List all of them in `projections` and supply `projectionsConfirmed`
and a per-face `errorUm`. An empty list requires the same confirmation.
Delineate the complete ceiling area and coordinate all disciplines before
confirming it. The reader cannot detect omissions outside this survey.

The adapter supplies `ceilingUm`, the lowest `headroomUm`, `ceilingMm2`,
the plan union `reducedMm2` and `hasProjections` to `egressVolumeReview`.
A barrier does not erase a headroom shortfall. Confirm that every low
location is guarded and report the highest leading edge with uncertainty
and an explicit SI or US basis. When claiming a barrier is present, include
`barrierReviews` in the sidecar, mapping every surveyed projection ID to
true after verifying its barrier status, including those above the trigger.
This sets `barriersConfirmed` for a complete review. Evaluate accessible
width even if the overhead list is empty. The OregonEgressVolume properties for
accessible width, walking surfaces, continuity and conveyances record
reviewer observations. No automatic route tracing is assumed.

### Egress component capacity

[EgressWidth](EgressWidth.lean) keeps the referenced component minimum
separate from the OFC capacity calculation. An [IFC4 width survey](../../tools/fixtures/building/egress-width.json)
uses one empty USERDEFINED IfcSpace with ObjectType EgressWidth per
reviewed bottleneck. Local X gives the clear width. Confirm this orientation
and narrowest location with `widthConfirmed` and provide a per-face
`errorUm`. The adapter supplies `clearWidthUm` for `egressWidthReview`.

OregonEgressWidth holds the assigned occupant count, explicit SI or US
basis, verified component limit, numeric dotted `ComponentSection`
citation and reviewed scope. The reviewer verifies the cited minimum. Confirm each stair
story separately. Group H or I-2 excludes the protected-building reduction.
Set the sprinkler and voice flags only after verifying the referenced
systems. Review continuity all the way to the public way independently.
Inspect assembly aisles, special seating, convergence and any alternate
outside this calculation.

### Occupant load and assembly signs

[OccupantLoad](OccupantLoad.lean) checks a single indoor use with a
reviewer-confirmed numeric factor, area basis and design population.
Supply the verified `factorFt2` from the applicable row. The evaluator rejects unsupported factor and area basis
pairs. Verify the function independently. Reconcile possible increases
with a separate occupiable-area survey. Fixed seating,
hybrid functions, exceptions and cumulative path loads need separate
review. Avoid applying a space result directly as a stair load.

Each [survey](../../tools/fixtures/building/occupant-load.json) uses an
empty USERDEFINED IFC4 OccupancyArea space and OregonOccupantLoad.
Confirm the reviewed boundary with `areaConfirmed` and supply per-face
`errorUm`. The rectangular plan yields `areaMm2`. Confirm its meaning
with `AreaBasisConfirmed`. Use separate surveys for gross or net area
and for occupiable area when reviewing an increase. The latter record
needs separate confirmation of other conditions at the higher load.
Official diagram requirements, assembly postings and maintenance are
inspection inputs. No sign text or private references are needed in notices.

### Structural occupancy claims

[Occupancy](Occupancy.lean) tests one quantitative condition for a use
the reviewer identifies. The [example](../../tools/fixtures/building/occupancy.json)
uses the same OccupancyArea boundary as the occupant load reader with an
OregonOccupancy property set. Supply a `Claim` matching the selector
suffix in lower camel case, for example `roomArea`. Confirm the use and
scope, all nonnumeric predicates, the authority and the unit basis. Test
alternative grounds independently. Failing either accessory assembly claim
alone cannot rule out the other ground.

Area comes from the model. Supply occupant load, simultaneous headcount
or alcohol in hundredths of a percent as an integer reading with absolute
error. Confirm the alcohol measurement basis separately. Round uncertainty
outward, including any rounding of the reading. The reported bounds are
inclusive at the precision of the integer unit. Review zero or ambiguous
readings. No check assigns a final occupancy group.

### Objects projecting into egress paths

[EgressProjection](EgressProjection.lean) uses one [survey prism](../../tools/fixtures/building/egress-projection.json)
per reviewed configuration. In an empty IFC4 USERDEFINED EgressProjection
space, start at finished floor and extrude to the lowest edge. Set local X
to the maximum overhang from a post (`post`), clear separation of posts
(`between`), maximum intrusion into the path (`horizontal`) or handrail
reach from a wall or guard (`rail`). Local Y is survey thickness. Confirm
the measurement with `projectionConfirmed` and supply `errorUm` per face.
The adapter supplies `spanUm` and `edgeUm` for `egressProjectionReview`.
Independent conditions may require separate surveys. Review sloped rails,
exceptions and minimum accessible width independently.

### Simplified commercial energy worksheets

[SimpleEnergy](SimpleEnergy.lean) screens selected conditions on the
[Oregon worksheets](SOURCES.md#simplified-building-method).
Select `envelope`, `hvac` or `lighting` and confirm the applicable
checklist, project scope and exceptions. A worksheet eligibility failure
calls for review of the chosen path. Passing these conditions does not
establish that the entire method is available.

The [IFC4 example](../../tools/fixtures/building/simple-energy.json)
uses OregonSimpleEnergy on IfcBuilding and one GrossFloorArea quantity
in Qto_BuildingBaseQuantities. Use square metres in project units.
List all directly aggregated whole storeys in `storeys`, confirm the
inventory with `storeysConfirmed` and the gross area with
`areaBasisConfirmed`. Include `areaErrorMilliFt2` in thousandths of a
square foot. Verify that model levels correspond to counted stories
before using this adapter.

The adapter computes `stories` and `grossMilliFt2`. The remaining
measurements are reviewed occurrence properties with matching Error
fields. Supply wall, vertical fenestration, roof and skylight areas in
square millimetres, the lowest curb insulation rating in thousandths of
R and the lighting use and total floor areas in thousandths of a square
foot. Confirm the worksheet denominators separately in AreaBasisConfirmed.
Use one qualifying use class, office, retail or school. Mixed or unusual
uses need review. A trade-off calculation belongs outside this envelope
worksheet.

### Simplified commercial HVAC controls

[SimpleHvac](SimpleHvac.lean) checks selected HVAC conditions after
confirming the BCD simplified method. The [IFC example](../../tools/fixtures/building/simple-hvac.json)
identifies a rooftop unit and an air system. Use a single untyped
IFC4 IfcUnitaryEquipment rooftop unit or air handler directly assigned
alongside the controlled IfcZone objects to an IfcDistributionSystem.
The reviewer supplies `system`, `zones`, `zonesConfirmed` and
`flowErrorMilliCfm`. DesignFlowRate in the dedicated OregonSupplyDesign
property set is an IfcVolumetricFlowRateMeasure in cubic metres per second.
The adapter checks assignments, counts zones and converts the design
flow with a rounding allowance. Service space needs separate evidence.

OregonSimpleHvac records the reviewed control sequence. Use the larger
of heating and cooling capacities in Btu/h for `PeakCapacityBtuH`.
Confirm nonresidential service without continuous operation before using
the off-hours check. For humidity control, `HumidityReheat` includes any
simultaneous heating and cooling for that purpose. Verify that the selected
heat source alone qualifies. Review all steady and recovery conditions
apart from permitted defrost for `SupplementalLockout`. For a multistage
controller supply the outdoor cutoff in nonnegative thousandths of °F
and indicate whether the threshold itself disables auxiliary heat
(`ExclusiveCutoff`). Review negative settings, digital control sequences
and unresolved exceptions separately.

### Simplified interior lighting power

[SimpleLighting](SimpleLighting.lean) compares total interior lighting
input with the BCD Part I limit for a new single-use office, retail building
or school. Confirm new work with NewBuilding and route additions or
alterations to review. The [office](../../tools/fixtures/building/simple-lighting.json)
and [higher power variant](../../tools/fixtures/building/simple-lighting-over.json)
have the same gross floor area. The upper estimate must be strictly below
the allowed power at the lowest estimated area. Review intervals that
straddle the boundary.

Use one IFC4 building with Qto_BuildingBaseQuantities.GrossFloorArea
in square metres and OregonSimpleLighting on the building occurrence.
Set UseClass to office, retail or school. Confirm the method and resolve
exceptions. Directly contain each untyped IfcLightFixture in an interior
space under a whole storey. Use a dedicated OregonLightingInput.InputPower
of type IfcPowerMeasure in project watts for each occurrence. Include
drivers and all other applicable connected power in the reviewed input.
Reviewers must verify that the IFC inventory covers the complete design.

In `simpleLightingReviews`, supply the complete `fixtures` list,
`fixturesConfirmed`, `singleInteriorUseConfirmed`,
`noGarageOrExteriorConfirmed`, `areaBasisConfirmed`, absolute total
`inputErrorMilliW` and `areaErrorMilliFt2`. The adapter counts fixtures,
sums power before rounding and converts gross floor area. A direct
`simpleLightingReview` uses `fixtureCount`, `inputMilliW` and
`grossMilliFt2` with the same scope confirmations. Mixed uses, garage
allocations, exterior loads and unresolved eligibility need separate review.

### Simplified lighting controls

[RoomLighting](RoomLighting.lean) checks the control sequence for one
reviewed room in a new office, retail or school building. A covered garage
survey covers the entire area served by one device. Confirm the method,
room classification, completeness of the lighting schedule and accuracy
of control settings independently. The [example](../../tools/fixtures/building/room-lighting.json)
combines independent test cases for all three uses.

* Use an upright rectangular IFC4 IfcSpace with ObjectType
  `LightingControlArea`, PredefinedType USERDEFINED and the
  `OregonRoomLighting` property set. Directly contain the complete fixture
  inventory with the same occurrence inputs as the interior power check.
* Each `roomLightingReviews` entry needs the standard review fields,
  `fixtures`, `fixturesConfirmed`, `areaConfirmed`, absolute per-face
  `errorUm` and total `inputErrorMilliW`. Extraction supplies the
  `roomLightingReview` fields `areaMm2`, `fixtureCount` and `inputMilliW`.
* Supply `NewBuilding`, `MethodConfirmed`, `AlternateOrException`,
  `UseClass` (office, retail or school) and `Room`. Room names follow
  `ordinary` in Lean plus stair, corridor and coveredGarage. Distinguish
  retail stock rooms from storage. Route uncovered decks to exterior review.
* `AutomaticSpaceOff` covers all lights under actual or scheduled vacancy.
  A low load can satisfy only that check. Use `SensorMode` of manual, auto
  or none. Verify `ManualOff` for ordinary office-building rooms,
  `BuildingVacancyOff` for circulation, and `SingleDeviceConfirmed` for garages.
* `ReductionBps` is the guaranteed reduction in basis points under the
  relevant sequence (manual, inactivity or retail after-hours general
  lighting). `DelaySeconds` measures inactivity. Both require an integer
  Error companion. Retail sales also need `SalesAutomatic` and
  `OtherLightingOff`. For ordinary retail rooms verify `Toplighting`
  and where applicable `ContinuousDimming`.

The model measures the survey footprint and power. It cannot establish
sensor operation, design intent or commissioning from those quantities.

### Occupant load from an exported space

Use a separate [space-loads manifest](../../tools/fixtures/ifc-reference/space-loads.json)
to review individual IFC4 rooms without adding Oregon properties to the file.
The example pairs an [unmodified buildingSMART export](../../tools/fixtures/ifc-reference/README.md)
with **fictional** use, factor and permit assertions for regression testing.
Its two outcomes have no legal significance for that sample building.

```sh
python tools/building_ifc.py tools/fixtures/ifc-reference/Building-Architecture.ifc \
  tools/fixtures/ifc-reference/space-loads.json --qualitative
```

Bind the manifest to the file SHA-256. In `exportedSpaceLoads`, key each
entry by the IfcSpace GlobalId. Supply the independently reviewed context,
factor, gross or net basis, proposed load, and `errorUm` for each local
vertex coordinate and end face. Set `boundaryConfirmed` only after verifying
the actual area boundary, including the closing edge for an implicitly
closed polyline. Confirm that no alternate, overlapping or omitted rooms
affect this selection. The [profile reader](../../tools/space_profile_ifc.py)
supports upright simple polygon extrusions with straight edges, rotations
about vertical and a Body subcontext. It compares supported declared gross
area, volume and height quantities to geometry and withholds contradictory
measurements. A modeled extrusion height alone cannot establish headroom.

This mode runs only `ofcLoadMinimum`. It never sums spaces or derives a
use from a room label. Check increased load, cumulative egress, assembly
posting and other obligations separately. Use `--qualitative` for a cited
notice without room identifiers or measurements. The default output includes
private assertions and extraction details.

### Simplified exterior lighting

[ExteriorLighting](ExteriorLighting.lean) checks a complete single-use
exterior zone. Review the base allowance and transfers separately. If the
base is claimed, the power check routes to review. At equality the exterior
worksheet leaves the comparison unclear, so Lean requests review. Entry
door allowances use length and need separate assessment. Check stairs
for daylight shutoff even when the power allowance does not apply.

Use the [exterior example](../../tools/fixtures/building/exterior-lighting.json)
with the same survey manifest fields as interior rooms in
`exteriorLightingReviews`. Use `ExteriorLightingArea` and
`OregonExteriorLighting`. The survey is a rectangular footprint, except
that a facade uses the vertical face along the global X axis. Check
`AreaType` against `AreaType.parse`, confirm the entire zone, its single
use, area basis and separation from interior loads. Verify the parking
grade datum and the fixture mounting points with `mountPointsConfirmed`.
Locate each parking fixture directly relative to the space origin at grade.
The full range of mounting elevations including uncertainty must lie on
one side of the control trigger for a definite result.

The adapter measures area, connected load, fixture count and applicable
mounting heights. Supply the reviewed operation inputs, including
`NonoperatingInputMilliW` or `InactiveInputMilliW` and `TimeoutSeconds`
with integer Error companions where needed. For multiple fixtures confirm
the same sequence and proportional reduction across all of them with
`UniformControlsConfirmed`. Mixed controls need individual review.

### Portland dryer outlet louvers

[DryerLouver](DryerLouver.lean) screens the optional Portland louver
arrangement under BOD 19-08 for a reviewed 2025 OMSC permit. Confirm
jurisdiction, appliance, continued applicability of this determination,
the selected alternative, and whether an appeal or other method governs.
A failed condition means the proposal misses this particular alternative.
Condition G and any appeal need separate review.

The [survey](../../tools/fixtures/building/dryer-louver.json) names an
IfcAirTerminal with PredefinedType LOUVRE. Place its origin on the louver
plane with local +Y inward. Link it to one IfcDuctSegment using
IfcRelConnectsElements named DryerVentEnd, with the terminal as
RelatingElement. Place the duct origin at the outlet relative to that
terminal. Confirm both datums and the axis with `datumsConfirmed`, name
the segment in `ductEnd` and supply the absolute `errorUm` per datum.
The adapter derives `recessUm` from normal displacement. It never treats a
duct centerline length as this clearance.

Use `OregonDryerLouver` on the terminal for the remaining inspection
fields in `dryerLouverReview`. Include the smallest clear fin gap in
micrometres and the greatest absolute inclination from horizontal in
thousandths of a degree with Error companions. Inspect the facade
alignment, damper, all adjacent services, partition continuity, material
and gauge, cleaning provisions, plan details and extra screens separately.

### Portland garage stall headroom

[StallHead](StallHead.lean) checks six conditions of Portland BOD 06-01
for a reviewed garage obstruction below ordinary headroom. This local
alternative requires explicit permit applicability. Check every obstruction
independently. A clearance finding does not resolve van access, circulation,
construction materials or vehicle protection.

The [example](../../tools/fixtures/building/stall-head.json) uses one
rectangular `StallHeadSurvey` IfcSpace per case. The bottom is the parking
floor and local negative Y is the head edge of the space solid. Directly
contain one upright rectangular IfcDuctSegment, IfcPipeSegment or
USERDEFINED IfcBuildingElementProxy with ObjectType shelf, storage or cabinet.
Name its GlobalId in `obstruction`, confirm the edge with `headConfirmed`,
and set the absolute per-face `errorUm` in `stallHeadReviews`. The adapter
measures the furthest intrusion and underside elevation relative to the
floor. It identifies the obstruction category from the contained element.

Use the `OregonStallHead` property set for the reviewed facts, including
whether the obstruction is at the head, mounting of storage, construction
type, fire protection, van and circulation conflicts and approved vehicle
protection. Use `stallHeadReview` for direct Lean inputs. Unsupported
obstructions and unresolved geometry require further evidence.

### Portland electrical service separation

[ServiceBarrier](ServiceBarrier.lean) evaluates the barrier alternative
for multiple electrical services under Portland BOD 97-01. Select the
2026 OESC permit context explicitly and confirm which OSSC edition and
assembly details apply. A fire wall follows its own requirements.
Confirm the fire resistance and installation details from independent
evidence. No result authorizes a second electrical service.

In the [survey](../../tools/fixtures/building/service-barrier.json),
link an IfcWall to the `base` (IfcFooting or BASESLAB) and `sheathing`
(ROOF slab) in `serviceBarrierReviews`. Use whole upright rectangular
extrusions, a level base and roof covering the wall footprint, and a
per-face `errorUm`. The occurrence rating in Pset_WallCommon.FireRating
must be an IfcLabel with explicit integer units such as `120 min` or `2 h`.
Confirm the actual on-grade support and roof sheathing through
OregonServiceBarrier. Slab types alone cannot establish either role.

The adapter reports elevations on a shared local datum below the interfaces.
The continuity screen combines these bounds with independent confirmation
of uninterrupted vertical construction. Exact contact within uncertainty
requires review. The positive geometry fixture uses slightly overlapping
survey volumes to demonstrate interval coverage. This does not prescribe
construction joints or approve intersections.

### Existing Portland commercial and industrial air admittance valves

[CommercialAAV](CommercialAAV.lean) checks the BOD 19-09 alternative
for new fixtures in an existing commercial or industrial building. Confirm
the determination applies to this permit. Supply `BuildingClass` as
commercial or industrial and `WorkScope` as alteration, remodel, addition
or fixtureInstallation. Separately document why normal venting is
precluded, the product listing and agency, standards and test evidence,
and whether the service and location are eligible.

Use [commercialAAVReviews](../../tools/fixtures/building/commercial-aav.json)
with a USERDEFINED IfcValve of ObjectType AirAdmittanceValve.
The OregonCommercialAAV property set holds the inspection inputs.
Directly contain the valve in one reviewed USERDEFINED IfcSpace with
ObjectType SupplyAirPlenum, ReturnAirPlenum or ReviewedNonPlenum.
Match the space GlobalId in `host` and affirm `hostConfirmed`.
Extraction supplies `inAirPlenum` for `commercialAAVReview`. This uses
the reviewed host assignment and does not infer service from proximity.

Specify `ValveApplication` as stack, individualOrBranch or dual. A
confirmed listing requires independent evidence. The public report omits
free-text agency and application strings. Explicit failure of the applicable
standard is distinct from missing documentation. Check other OPSC,
manufacturer and access requirements independently.

### Residential air admittance valves

[HomeAAV](HomeAAV.lean) screens nine conditions under the plumbing
[SAM 07-01](https://www.oregon.gov/bcd/codes-stand/Documents/sam-07-01-airadmittancevalves.pdf#page=3)
when the applicant selects the method on a confirmed 2026 OPSC project.
Items 1 and 2 share an installation review. Confirm the dwelling category,
story limit, egress, type of work and permit evidence. Accessory structures
and separate appeals need individual review.

Use [homeAAVReviews](../../tools/fixtures/building/home-aav.json) with a
valve and host classified as above and an OregonHomeAAV property set.
List every served IfcSanitaryTerminal by GlobalId and PredefinedType in
`fixtures`. Each valve-to-terminal IfcRelConnectsElements must be named
AAVServes. The extractor reconciles all links with this list. It compares
the fixtures' storeys within a single building. The plumbing group within
the dwelling needs separate confirmation.

Only affirm `datumsConfirmed` when the placement origins represent the
valve and drain datums. Supply the survey error per datum as `errorUm`.
The least rise governs. Its interval includes allowance for both datums,
model precision and rounding. Resolve the difference between the printed
units by review if the interval cannot establish agreement. Capacity,
developed length, access, outside venting, waste service and performance
listings require independent evidence. In particular, fixture positions
alone cannot establish how the vent is routed.

### New residential thermostat controls under the 2023 edition

[SmartStat](SmartStat.lean) evaluates `thermostat23Smart` for the
2023 ORSC thermostat provision shown in SAM 24-02. Confirm the permit
edition and section. For the separate 2026 screen use `smartThermostat26`.

The [example](../../tools/fixtures/building/smart-stat.json) binds
`smartStatReviews` to IfcUnitaryEquipment occurrences. OregonSmartStat
records control evidence and scope. Supply a separate OregonRatedCapacity
property set with Heating and/or Cooling as IfcPowerMeasure values with
explicit watt or kilowatt units. Match `modesConfirmed` to heating,
cooling or both and provide `ratingsConfirmed` and `errorW`.
The extractor adds rounding and STEP parsing uncertainty. Confirm the SI
comparison basis separately before using the individual unit exception.
A rating exactly at a boundary with nonzero uncertainty may need review.

The ordinary control and the selected manufacturer alternative are
evaluated together. Product criteria, qualifying features, compressor
type, installation requirements, the installed product and official
approval remain review evidence. A missing approval record cannot
establish that the official denied the request.

### Graywater pipe marking

[GrayMark](GrayMark.lean) checks marking quality, identification and
repeat intervals separately. Confirm the plumbing method, end use,
collection sources and occupancy before setting `SamConfirmed`. The
commercial or industrial flag addresses marking quality only. It cannot
establish occupancy eligibility. A reviewer must inspect the identification
method and resolve how to treat a continuously colored pipe.

The [survey](../../tools/fixtures/building/gray-mark.json) pairs each
IfcPipeSegment with its OregonGrayMark property set and a complete
`marks` list. Use a straight 3D Axis polyline. Place GrayWaterMark
annotations at surveyed stations relative to the pipe, including both
endpoints. This endpoint convention establishes the survey extent.
It imposes no additional marking rule. Provide `errorUm` per station
and confirm `marksConfirmed`. The largest gap controls the result.
Unsupported geometry, incomplete runs and missing evidence require review.

### Graywater holding tanks and system inspections

[GrayWater](GrayWater.lean) uses one record per holding tank. Review
the entire system and repeat for every tank. Confirm residential or
commercial occupancy, the exclusions for apartments and specified
commercial uses, and toilet or urinal flushing service. Route alternate
materials and other collection or distribution arrangements to review.
These checks cannot authorize water reuse or establish other OPSC duties.

In the [example](../../tools/fixtures/building/gray-water.json),
`grayWaterReviews` identifies a USERDEFINED IfcTank with ObjectType
GrayWaterHoldingTank. Name the tank-to-pipe IfcRelConnectsElements
GrayWaterInlet and GrayWaterOverflow. Match each IfcPipeSegment GlobalId
to `inlet` and `overflow`. Supply the occurrence property
Pset_PipeSegmentTypeCommon.NominalDiameter with explicit metre or
millimetre units. Confirm these are nominal designations with
`sizesConfirmed` and supply `errorUm` per size. A confirmed whole
millimetre designation can support equality. Outside diameter is not
a substitute. Multiple inlets or overflow branches need separate review.

OregonGrayWater holds independent evidence of source isolation, listings,
component approvals, discharge, testing, inspection and access. Reviewers
must verify drainage routing, backflow protection and vent calculations
separately. IFC pipe connections only link the size readings. See also
the [pipe marking review](#graywater-pipe-marking).

### Rooftop elevator access

[LiftRoof](LiftRoof.lean) screens routes over a roof to elevator equipment
spaces. Either a steep roof or inadequate perimeter protection can trigger
the walkway checks. Verify both before ruling those checks out. Lighting
is reviewed independently for every covered route. Confirm `UnitBasis`
as si or customary for the walkway dimensions.

Use [liftRoofReviews](../../tools/fixtures/building/lift-roof.json)
with a USERDEFINED IfcSlab of ObjectType LiftRoofWalkway. Its upright
rectangular Body represents the reviewed clear envelope. Local Y must
represent the minimum passage width. Link `roof` to one IfcRoof with
a two-point 3D Axis polyline along the steepest applicable fall line.
Confirm both conventions in `surveyConfirmed`. Provide `widthErrorUm`
and `slopeErrorMilliDegrees` in addition to the reader's own precision
allowances. This convention supports surveyed envelopes only. An ordinary
slab width cannot establish clear width.

OregonLiftRoof records the route scope, perimeter protection, walkway
continuity, railing conformance and illumination evidence. When relying
on perimeter protection, record PerimeterHeightUm and its Error companion
for the best complete barrier around the roof or passage. Confirm the
railing design under the referenced standard separately.

### Boiler batteries and top manholes

[BoilerBank](BoilerBank.lean) screens the ordinary power boiler side
clearance, power and heating boiler battery spacing and heating boiler
manhole clearance in Oregon Table 2-B. Confirm BoilerSection as power or
heating and OperatingBtuClass as atOrBelow2000000 or above2000000 from
reviewed operating evidence. Neither the IFC subtype nor the nameplate
determines these classifications. Use si or customary for UnitBasis and
refer manufacturer or alternate arrangements for separate review.

Use [boilerBankReviews](../../tools/fixtures/building/boiler-bank.json)
with OregonBoilerBank records, all six disciplines and a complete inventory
of upright rectangular solids. Provide a combined distance error in
`errorUm` and attest to the survey with `geometryConfirmed`. Group the
boilers on a common base in an IfcGroup of ObjectType BoilerBattery with
a single IfcRelAssignsToGroup. Each subject lists every other member in
`peers`. Standalone boilers use an empty list. The reader compares the
nearest horizontally adjacent solid with the nearest battery member
separately. A missing obstacle gives no measured distance.

For a single upward entry, `topOpening` identifies an IfcAnnotation
of ObjectType BoilerTopManhole placed relative to the boiler. The
rectangular base on the top surface must cover the entire required entry
footprint. Confirm that the vertical prism captures every obstruction to
entry. The reader uses the lowest overlapping solid above it. Use null
for boilers without a manhole. Side openings, multiple openings,
offset approaches and complex obstructions need individual review.

### Elevator equipment rooms and access doors

[LiftRoom](LiftRoom.lean) covers signs, sign materials, floor lighting,
equipment use and security components. It excludes hoistways. Review
drains separately with `elevatorDrains`. Enter the surveyed room as an
IfcSpace with PredefinedType USERDEFINED and ObjectType MachineRoom,
MachinerySpace, ControlSpace or ControlRoom. For the latter three,
confirm whether the space lies inside the machine room. See the
[model](../../tools/fixtures/building/lift-room.ifc) and
[review](../../tools/fixtures/building/lift-room.json).

In `liftRoomReviews`, supply a complete list of door GlobalIds matched
by physical IfcRelSpaceBoundary records. Assign each LiftRoomSign
IfcAnnotation to one IfcDoor via IfcRelAssignsToProduct and contain it
outside the room. Confirm the survey with `doorsConfirmed` and
`signsConfirmed`. A reviewer must check the actual mounting face, wording,
materials including any frame and insert, and lighting distribution. The
reader does not extract the wording or infer illumination from fixtures.

List every directly contained element under `equipment` by id and role,
and affirm `equipmentConfirmed`. The supported roles are elevator,
unrelated, security, exclusiveElevatorSecurityInterface and
exclusiveElevatorSecurityRelay. The last two require documented exclusive
use for elevator control. An unclassified or incomplete inventory cannot
support a pass. Assess specific BCD approvals independently. A claimed
approval for unrelated equipment cannot clear the security check.

### Private residence elevators

[HomeLift](HomeLift.lean) checks each surveyed space independently.
A lift with a machine room and a controller in the hoistway needs both
records. A separate machine room is optional. Select `privateResidence`
as LiftKind. For `inclinedResidence`, only a machine room with
InclinedApplicationVerified can use these checks. Refer other spaces
for review. The electrical clearance check requires an independent
review of the applicable Oregon electrical code and working space.

See the [model](../../tools/fixtures/building/home-lift.ifc) and
[manifest](../../tools/fixtures/building/home-lift.json). Each
`homeLiftReviews` entry identifies an untyped USERDEFINED IfcSpace
with ObjectType HomeLiftMachineRoom or HomeLiftHoistway. Set
`accessConfirmed` after checking that `access` lists every physical
access door or panel by GlobalId. A confirmed empty list is meaningful.
Match each to a physical IfcRelSpaceBoundary. Give each untyped IfcDoor
its own OregonHomeLiftAccess set containing one IfcBoolean.

- Record Lockable on each machine room door. Mixed lockability needs
  additional evidence about securing the room.
- Use USERDEFINED LiftAccessPanel for each hoistway service panel and
  record InCeiling. Exclude only explicit USERDEFINED LiftLandingDoor
  doors from this inventory. All classified doors must bound a space.

The OregonHomeLift set on the space records the independent equipment,
lighting and service review. Test the electrical contact with each
panel open and again with it closed but unlocked. The model alone
cannot establish either interlock behavior. A claimed division approval
for a hoistway installation requires review. Check other appeals and
alternate arrangements separately.

### Dumbwaiter machinery routes

[Dumbwaiter](Dumbwaiter.lean) screens outside access, permanent ascent
and the separate inspection records for stairs and fixed ladders.
Use one record per panel. The [model](../../tools/fixtures/building/dumbwaiter.ifc)
and [manifest](../../tools/fixtures/building/dumbwaiter.json) show how
`dumbwaiterReviews` ties a USERDEFINED DumbwaiterAccessPanel IfcDoor
to its finished IfcSlab LANDING. A DumbwaiterRoute IfcGroup lists that
pair and all serving IfcStair objects and USERDEFINED DumbwaiterLadder
IfcBuildingElementProxy objects. Enter their GlobalIds under `group`,
`landing`, `stairs` and `ladders` and confirm the full route with
`surveyConfirmed`. Use empty arrays for confirmed absence.

The reader subtracts the landing top from the panel top. Use intact,
upright rectangular extrusions in metres or millimetres, with cardinal
placements. Supply a nonnegative integer `errorUm` for the survey.
The reader adds modelling precision, conversion and rounding allowances.
The panel height trigger is inclusive and uses the reviewed UnitBasis
(`si` or `customary`). A straddling interval needs review. Confirm the
equipment location and service route separately. An inventory entry
alone establishes neither permanence nor compliance with the referenced
stair or occupational safety standards.

### Elevator recall detectors

[LiftRecall](LiftRecall.lean) checks detector presence, selection,
installation review and outdoor lobby operation separately. A device
can be present and still fail selection or testing. Use one reviewed
record per associated space. Confirm all served lobbies and equipment
locations independently. The reader cannot discover an omitted space.

See the [model](../../tools/fixtures/building/lift-recall.ifc)
and [manifest](../../tools/fixtures/building/lift-recall.json).
Each `liftRecallReviews` entry targets an untyped USERDEFINED IfcSpace.
Use LiftLobby, MachineRoom, MachinerySpace, ControlSpace, ControlRoom or
LiftHoistway as ObjectType. Under `devices`, list every directly contained
IfcSensor and IfcFireSuppressionTerminal by GlobalId. Only SMOKESENSOR,
HEATSENSOR and SPRINKLER are supported. Nested or referenced devices
and conflicting classifications invalidate the inventory. Set
`devicesConfirmed` after verifying the survey, including empty lists.

List only the sensors confirmed to initiate Phase I recall under `recall`.
A smoke sensor serving another system does not satisfy the location check.
The OregonLiftRecall property set records jurisdiction, association with
the elevator, direct outdoor exposure, machinery classification, smoke
detection suitability and independent installation and operational tests.
An exposed lobby without detectors has no location duty under this check.
Where a detector is installed for recall, verify its operation separately.
The hoistway trigger uses the sprinkler inventory. A sprinkler itself
cannot be counted as a recall detector.

### Elevator recall controls

[RecallControl](RecallControl.lean) reviews a complete Phase I recall
installation for one elevator. The omission and separate-unit checks
evaluate claimed exceptions. A failed claim calls for review of the
design under the general requirements. Verify each detector location
with LiftRecall independently.

Use `recallControlReviews` as in the
[manifest](../../tools/fixtures/building/recall-control.json) and
[model](../../tools/fixtures/building/recall-control.ifc). Assign one
IfcTransportElement ELEVATOR and its components directly to a single
LiftRecallCircuit IfcGroup. Set `group` to its GlobalId. Reconcile every
component under `components` using its `id` and reviewed `role` and set
`componentsConfirmed` after checking the full inventory.

| Role | IFC4 evidence |
| --- | --- |
| detector | IfcSensor SMOKESENSOR or HEATSENSOR. Include every initiating device, even at outdoor lobbies. At least one is required for this profile. |
| panel, interfacePanel, controlUnit, separateUnit, annunciator | IfcController PROGRAMMABLE. Include all annunciators supervising recall. |
| relay, interfaceRelay | IfcSwitchingDevice USERDEFINED with ObjectType Relay. |
| wiring | IfcCableSegment CABLESEGMENT. Split segments by room. |

Each component must be directly contained in one designated IfcSpace.
Use the LiftRecall designations or OtherSpace. Keep ControlRoom distinct
from ControlSpace and MachinerySpace distinct from MachineRoom. Reserve
the interface roles for confirmed necessary direct elevator interfaces.
A placement pass also requires RestrictedSpacesSurveyed. Check every
machine room and control space, including pass-through alarm wiring.
Review shared circuits, indirect containment and uncertain roles separately.

OregonRecallControl on the elevator records the building panel survey,
claimed exceptions, existing system capabilities, both fault responses,
approval status and visibility and audibility of all relevant annunciators.
Confirm these independently. IFC silence cannot establish panel absence.

### Vessel installation and nozzle connections

[VesselInstall](VesselInstall.lean) reviews working space, plate access
and the engineering review of loads on pressure vessel nozzles. Confirm
jurisdiction and the applicable work before screening. This profile
does not calculate nozzle stresses or set a uniform clearance distance.

Use one untyped IfcTank PRESSUREVESSEL per record, as shown in the
[model](../../tools/fixtures/building/vessel-install.ifc) and
[manifest](../../tools/fixtures/building/vessel-install.json). The
`vesselInstallReviews` entry maps every nozzle port GlobalId under
`nozzles` to the GlobalId of its directly attached equipment. Verify
all nozzles, relief devices and connections before setting
`connectionsConfirmed`. Model each connection using two IfcDistributionPort
objects classified PIPE and one IfcRelConnectsPorts from source to sink
on the same system. The reader supports rigid and flexible pipe segments
and directly mounted PRESSURERELIEF valves. Refer intervening fittings,
indirect relief devices, shared connections and discharge piping on relief
valves for a separate review.

Give the vessel and each relief valve an individual OregonVesselPlate
property set with one IfcBoolean AvailableForReview. Verify access on
site, including after insulation work. A missing observation cannot
establish access. No plate text is collected.

OregonVesselInstall on the tank records work scope, access for operation,
maintenance and both inspection types, and a separate piping review.
Document the weight of the pipe and contents, expansion from temperature
and pressure, wind, seismic and vibration effects at all connected
nozzles. A considered effect can have a documented negligible contribution.
Verify installation conformity independently.

### Pressure inspection and rating history

[PressureHistory](PressureHistory.lean) checks identification on scrapped
equipment, cycle records, remote visual examination and reductions in maximum
allowable working pressure (MAWP). See the [IFC4 model](../../tools/fixtures/building/pressure-history.ifc)
and [manifest](../../tools/fixtures/building/pressure-history.json).

Use one IfcTank PRESSUREVESSEL or IfcBoiler WATER or STEAM per record.
The `pressureHistoryReviews` entry and the two occurrence property sets
OregonPressureHistory and OregonPressureRatings must share the same
private record reference. Set `ratingsConfirmed` after reviewing the
gauge or absolute basis of each reading and confirming comparable old
and new ratings.

- Record PreviousMawp, RevisedMawp and InspectionPressure independently
  in OregonPressureRatings. Use only the pairs relevant to the record.
  Each value needs a companion property with the suffix Error.
- Use IfcPressureMeasure with the same explicit unit for each pair.
  The reader accepts Pa, kPa, MPa or a verified psi conversion. It
  widens the measurement bounds for conversion and rounding and passes
  integer thousandths of psi to Lean. Never substitute a working pressure
  rating for missing inspection evidence.
- OregonPressureHistory records the disposition, cycle design, pressure
  basis and inspection findings. For remote visual inspection, confirm
  owner agreement, inspector acceptance, any required jurisdictional
  acceptance and the results from all equipment used.
- A definite MAWP decrease triggers separate checks of alteration
  classification and independent conformity review. If the intervals
  allow both a reduction and no reduction, resolve the uncertainty.
  A missing comparison does not establish that the rating stayed the same.

### Boiler and pressure vessel inspection intervals

[InspectionCycle](InspectionCycle.lean) and [InspectionDates](InspectionDates.lean)
compare the latest pair of accepted internal or external inspection dates.
See the [IFC4 fixture](../../tools/fixtures/building/inspection-cycle.ifc),
[manifest](../../tools/fixtures/building/inspection-cycle.json) and
[source notes](SOURCES.md#boiler-and-pressure-vessel-inspection-schedules).
A passing pair says nothing about earlier gaps, current status, the quality
of the examination, other tests or the next due date.

- Use `inspectionCycleReviews` keyed by IfcBoiler WATER or STEAM or
  IfcTank PRESSUREVESSEL. Match the private RecordRef in OregonInspectionCycle.
  Include every classified task GlobalId in `inspections`, even open tasks.
  Set `inspectionsConfirmed` only after reconciling the work log and site time.
- Assign each USERDEFINED IfcTask to that occurrence alone via
  IfcRelAssignsToProcess. Use ObjectType InternalInspection or ExternalInspection.
  Completed tasks require Status Completed and a separate IfcTaskTime
  with ActualFinish in local `YYYY-MM-DDThh:mm:ss`. Forecasts, offset times,
  shared tasks and conflicting assignments cannot establish a pair. A
  same-day repeat counts once. Scheduled dates do not count.
- Supply PeriodicRequired after checking statutory and rule exemptions.
  For each vessel, separately document BeverageServiceTank and
  PortableBeverageTank. A positive answer precludes an automatic interval
  verdict even outside the beverage schedule's pressure and volume limits.
  Reconcile any OregonVessel classification on the same occurrence.
- If beverage-service CO2 or hydro-pneumatic equipment remains subject to
  periodic inspection, document the authority's determination that it
  falls outside the statutory tank exemptions. Use a separate private
  `determinationRef` matching the Identification of one IfcDocumentReference
  named OregonPeriodicDetermination and linked by IfcRelAssociatesDocument
  to that occurrence alone. Confirm the decision independently. The adapter
  checks the link and cannot authenticate the document or read its decision.
  The example decisions are synthetic.
- Record ServiceInterrupted for the period. Confirm InternalAnchorConfirmed
  or ExternalAnchorConfirmed only if the earlier completion starts that
  inspection cycle. An early visit, installation, accident investigation or
  reinspection may leave the scheduled date unchanged. Keep unverified
  timing and service interruptions open for review.
- Set InternalPairAccepted or ExternalPairAccepted only after verifying
  two completed, consecutive, qualifying dates as of the review. Check all
  intervening work and the effective rules for the whole period. Direct
  facts use `internalPrevious` and `internalNext` or their external equivalents
  in YYYY-MM-DD format. Next means the later completion. No clock is read.
- Confirm classification and the inclusive calendar anniversary basis.
  Leap-day anniversaries falling in a common year need review on February 28
  and March 1. Identify any special permission, additional orders, internal
  extension or inspector waiver. Review the resulting variations separately.
- For boilers document all four legal classifications independently. Verify
  construction access for internal checks and normal pressurized operation
  at both external exams. A cast iron boiler that also meets a service class
  needs classification review.
- For vessels document use, public assembly location, firing, corrosion and
  erosion exposure. Base SeriousShortExposureRisk on the safety data sheet.
  For eligible fixed air or beverage candidates, provide VolumeMilliFt3 and
  OperatingMilliPsig in thousandths of a cubic foot and thousandths of
  operating gauge psi with an integer Error companion for each reading.
  Resolve overlapping classes and uncertainty at a decisive limit. The
  four-year check concerns external inspection only. Confirm any internal
  duty with BCD before relying on a schedule.

### Pressure piping work and owner-user welding

[PipeWork](PipeWork.lean) screens one completed fabrication, installation,
repair or alteration on an IfcPipeSegment. [OwnerWelding](OwnerWelding.lean)
checks a separate owner-user welding record for installations and repairs.
See the [IFC example](../../tools/fixtures/building/pipe-work.ifc),
[manifest](../../tools/fixtures/building/pipe-work.json) and
[source limits](SOURCES.md#pressure-piping-work).

- Add a `pipeWorkReviews` entry keyed by segment GlobalId. Match its
  RecordRef in OregonPipeWork. Identify the sole directly assigned
  IfcDistributionSystem by `system`. Use REFRIGERATION for refrigerant
  or USERDEFINED with ObjectType Steam or PressurizedCondensate. Confirm
  the actual line service, especially the pressure status of condensate.
- List one `workTask` and all `inspections` by GlobalId. Use an individual
  IfcRelAssignsToProcess from each task to this segment alone. The work
  task can use INSTALLATION without ObjectType, or USERDEFINED with
  Fabrication, Installation, Repair or Alteration. Use USERDEFINED and
  PipingInspection for inspections. Multiple work events need separate
  review. Set `eventsConfirmed` only for a complete log including open
  visits and records held outside the model.
- Use Completed status and actual local civil times in IfcTaskTime
  (YYYY-MM-DDThh:mm:ss). Confirm common time basis and event boundaries.
  A qualifying inspection must fall inside the recorded work period,
  including endpoints. A finish alone represents an inspection instant.
  A visit spanning a boundary needs review. An empty, confirmed history
  can identify a missed inspection. A missing inventory cannot.
- Supply PressurePiping, PipingCode (B31.1, B31.3, B31.5 or B31.9),
  NonboilerExternal, SpecialPermission and the reviewed joint methods.
  For refrigeration use NominalMilliInch and NominalMilliInchError
  (thousandths of NPS inches), OneOrTwoFamily, ComfortOnly and
  RefrigerantOtherThanA1B1. Confirm the governing size for the piping
  and fittings in scope. Never substitute measured outside diameter.
  For process piping verify CategoryMConfirmed and ProcessBoundaryConfirmed.
  Confirm ProcessInspectionScopeConfirmed after reconciling inspection
  responsibilities with the process inspector. For the support check also
  confirm SupportScopeConfirmed after separating structural code duties.
  Both routes require ScopeResolutionConfirmed after resolving the
  mismatched adoption references with the authority.
- Confirm QualifiedInspector and record material, support, welding,
  brazing and ordered test findings from the applicable work inspection.
  These are reviewed determinations. Neither a weld mesh nor a task time
  can establish the quality of a joint.
- Confirm OwnerEmployees and explicitly classify OwnerRepairException
  for repairs. Only use that exclusion for work wholly within the
  owner-user welded repair route. The separate OregonOwnerWelding
  occurrence record uses the same private RecordRef. Record the program,
  inspector review, material suitability, notification, recipient roles
  and identity comparisons there. A positive CompletedWorkInspected
  requires CompletionTask as an IfcIdentifier matching an inspection
  that finished at or after completion. Verify the actual recipient,
  work sequence and findings independently. A process inspector role
  alone is insufficient outside the Category M route.

### Oregon electrical exceptions for mini-splits and panelboards

Use the 2026 OESC edition and the reviewed project context. Each decision
covers one condition of a selected path. A failed exception leaves other
paths open. See the [source checklist](SOURCES.md#electrical-exceptions).

[DuctlessDisconnect](DuctlessDisconnect.lean) checks a shared outdoor
disconnect claim for one indoor component under 440.14 Exception 3.
See the [model](../../tools/fixtures/building/ductless-disconnect.ifc)
and [manifest](../../tools/fixtures/building/ductless-disconnect.json).

- Key `ductlessDisconnectReviews` by the SPLITSYSTEM IfcUnitaryEquipment.
  Name its AIRCOOLED IfcCondenser in `outdoor` and SWITCHDISCONNECTOR
  IfcSwitchingDevice in `disconnect`. Confirm the feed inventory with
  `wiringConfirmed`. The indoor OregonDuctlessDisconnect record carries
  ZonalDuctless, ExceptionClaimed and DesignConfirmed. Match its RecordRef
  on the switch's OregonOutdoorSwitch record with AtOutdoor, Lockable
  and OutdoorComplianceVerified. Location, locking and the underlying
  outdoor installation require independent review.
- Model direct SOURCE to SINK CABLE ports from switch to condenser
  (ELECTRICAL) and condenser to indoor component (ELECTRICAL and CONTROL).
  An independent distribution board or controller can disprove a feed.
  Missing, ambiguous or intermediate connections need further evidence.
  Only the eligibility result combines all conditions.

[PanelProtection](PanelProtection.lean) checks 408.36 on one protection
path. See the [model](../../tools/fixtures/building/panel-protection.ifc)
and [manifest](../../tools/fixtures/building/panel-protection.json).

- Key `panelProtectionReviews` by a DISTRIBUTIONBOARD occurrence. In its
  OregonPanelProtection set confirm Panelboard, ApplicableDate (ISO date)
  and ApplicableDateConfirmed. Verify the governing date separately.
  The amendment window includes October 1, 2026 and excludes October 1, 2028.
- Set `group` to the PanelProtection IfcGroup containing just that board
  and its IfcProtectiveDevices. Reconcile the ordered `mains` and
  `branches` arrays with all members and confirm `devicesConfirmed`.
  Each CIRCUITBREAKER or FUSEDISCONNECTOR has an OregonOvercurrent set
  with the same RecordRef, Poles, RatingMilliA and RatingMilliAError.
  Confirm roles and circuit topology separately. A group by itself
  cannot establish the actual connections or model completeness.
- For Route `individual`, record IndividualProtection, IndividualLocation
  (inside, upstream or other) and PanelRatingMilliA with its Error. For
  `service`, supply ServiceEquipment, MultipleDisconnects, Complies23071
  and SuppliesSecondBus when applicable. For `dual`, supply the panel
  rating with its error, SupplySideProtection and MainLocation (inside,
  upstream, firstInside or secondInside). The count includes all branches
  and only the mains inside the panel. Multipole fuse sets inside need
  review. For `existingResidential`, supply ExistingPanelboard,
  ServiceEquipment and IndividualResidentialOccupancy.

### Pump protection and receptacle products

[PumpProtection](PumpProtection.lean) checks Class A protection for one sump
or sewage pump and separately tests a claim about its receptacle. See the
[model](../../tools/fixtures/building/pump-protection.ifc) and
[manifest](../../tools/fixtures/building/pump-protection.json).

- Key `pumpProtectionReviews` by IfcPump (SUMPPUMP or USERDEFINED with
  ObjectType SewagePump). Confirm `wiringConfirmed` and identify `feed`.
  One nested ELECTRICAL cable sink must connect directly to the named
  POWEROUTLET or DISTRIBUTIONBOARD source. The latter represents a
  confirmed hardwired connection. Verify the complete wiring diagram.
- OregonPumpProtection carries Phase (single or three), MilliVoltsToGround
  and MilliAmps with their Error values, ExceptionClaimed and
  ClassAProtected. Match the RecordRef at the outlet's OregonPumpOutlet
  with SingleReceptacle and LabelVerified. Check the exact warning against
  the amendment. An unprotected pump with a claimed exception needs review
  even when the receptacle condition is met.

[OutletProduct](OutletProduct.lean) screens a surveyed POWEROUTLET in an
IfcSpace. See the [model](../../tools/fixtures/building/outlet-product.ifc)
and [manifest](../../tools/fixtures/building/outlet-product.json).

- Match `space` in `outletProductReviews` to the room containing that outlet.
  The room's OregonOutletLocation supplies WeatherScope (damp, wet or
  other), Occupancy (library, museum, agricultural or other), PublicAccess
  and CommonArea. A reviewer confirms the specific location and exposure
  provisions. Use the same RecordRef on room and outlet. Set
  OccupancyApproved only after matching use and classification to the
  approved design documents under 90.4(D). Restricted shared rooms need
  a separate CommonAreaScopeConfirmed determination.
- OregonOutletProduct supplies ApplicableDate, ApplicableDateConfirmed,
  RatedAmps, RatedVolts, both Error values and Nonlocking. Verify product
  evidence for CertifiedWeatherResistant, IdentifiedWeatherResistant and
  CertifiedTamperResistant. Resolve TamperExceptionsCleared explicitly.
  Nameplate uncertainties require review. The two weather amendments stop
  on October 1, 2027. Recheck the underlying provisions at that point.

### Motor protection and PV rapid shutdown

The [interim amendment register](../../audit/oesc-2026-tias.csv) links to
NFPA 70 amendments 26-1 through 26-3. Oregon adopts these on page 1 of
[Table 1-E](https://www.oregon.gov/bcd/codes-stand/Documents/26oesc-table1-E.pdf).
Select the 2026 OESC edition explicitly. The following are individual
conditions. An outlet, a converter output and an exception can receive
different results for the same motor.

[MotorProtection](MotorProtection.lean) examines one IfcElectricMotor
with one reviewed power path. Compare the [model](../../tools/fixtures/building/motor-protection.ifc)
and [manifest](../../tools/fixtures/building/motor-protection.json).

- In `motorProtectionReviews`, name the `supply`, list `devices` in order
  from supply output to motor, and affirm `wiringConfirmed`. Model the
  direct chain with nested ELECTRICAL CABLE ports and SOURCE to SINK
  connections. A FREQUENCY or INVERTER IfcTransformer represents power
  conversion equipment. A VOLTAGE transformer or a DISTRIBUTIONBOARD
  supports the separate pool review. Use USERDEFINED IfcProtectiveDevice
  with reviewed ObjectType GFCI, SPGFCI or GroundFaultProtection. The
  last category excludes both named interrupter types. Unsupported
  devices, branches on the drive output and incomplete lists block scoring.
- In OregonMotorProtection confirm PoolMotor, VariableSpeed,
  AdjustableSpeedDrive and DriveRoleConfirmed. The converter check looks
  for the two named interrupter types. The variable-speed pool drive check
  includes all three protection categories.
- Identify the serving outlet with OutletConfirmed and independently
  review OutletProtected under the applicable part of 680.5, including
  upstream protection. For ExceptionClaimed, confirm LowVoltageMotor,
  MotorListed, GroundingRequired, WithinContactLimit, SupplyListed and
  SupplyCompliant under 680.23(A)(2). The exception screen supports a
  transformer supply. Other supplies need separate review.

[SolarShutdown](SolarShutdown.lean) checks one PV system at a time.
Compare the [model](../../tools/fixtures/building/solar-shutdown.ifc)
and [manifest](../../tools/fixtures/building/solar-shutdown.json).

- In `solarShutdownReviews` nominate one SOLARPANEL IfcSolarDevice
  carrying OregonSolarShutdown. Specify the `group` (IfcGroup ObjectType
  RapidShutdown), confirm `groupConfirmed` and reconcile the `panels`
  and `initiators` arrays against the complete direct membership. Include
  one record for every affected existing system and the addition. The
  grouping records reviewed function and membership. Verify physical
  connections, equipment instructions and operation separately.
- Record BuildingCircuits, Work (new, addition or existing),
  AdditionConfirmed where relevant, FunctionProvided, Dwelling (one or
  two family) and InitiationRequired. Determine the latter from the
  applicable 690.12(A) and (B) requirements. On an existing system
  affected by an addition, verify the Oregon exclusion for (B)(2) and
  record ExistingScopeConfirmed before scoring initiation conditions.
  This exclusion alone does not establish the shutdown function.
- Each IfcSwitchingDevice carries OregonInitiator with the same RecordRef,
  Role (service, pv, switch or other), Listed, Specified and
  ReadilyAccessible. Both disconnect roles require SWITCHDISCONNECTOR.
  For switch certification apply Oregon 90.4(D). Only direct containment
  in a reviewed EXTERNAL or INTERNAL IfcSpace supplies location evidence.
  Inspect omitted (C)(2), (C)(3), labeling, voltage and timing separately.

### Classified conduit exits and bonding points

Select the 2026 OESC and confirm the classification and exceptions for
each location. The two [interim amendments](SOURCES.md#nec-interim-amendments)
address distinct hazards. A boundary determination under Article 501
does not establish the scope of Article 506. Both examples use IFC4
IfcCableCarrierSegment occurrences of type CONDUITSEGMENT.

**Class I Division 2 exits.** [ConduitSeal](ConduitSeal.lean) screens
one surveyed straight run and one exit. Compare the [IFC model](../../tools/fixtures/building/conduit-seal.ifc)
with its [manifest](../../tools/fixtures/building/conduit-seal.json).

- In `conduitSealReviews`, identify the `boundary` and list `seals`.
  Affirm `runConfirmed` for one straight axis with a complete inventory.
  Use an empty list only after verifying the absence of a seal.
  Supply `stationErrorUm` as a nonnegative integer allowance per marker.
- Supply one two-point 3D Axis polyline. Use one IfcRelAssignsToProduct
  to assign the DivisionTwoBoundary IfcDiscreteAccessory and, if present,
  one BoundarySeal IfcCableCarrierFitting. Both use USERDEFINED. Place
  each origin on the finite axis. Multiple seals and curved runs need
  separate review. The [extractor](../../tools/conduit_seal_ifc.py)
  measures separation on either side, allowing for project precision,
  coordinate conversion and both station errors.
- Record DivisionTwoExit, ExceptionClaimed and Basis in OregonConduitSeal.
  The distance check applies the selected published limit independently.
  SI uses 3.05 m and US uses 10 ft. A failure concerns the selected basis.
  Confirm the applicable units before acting. At 3,049 mm with 21 µm
  uncertainty the first example meets the SI limit and the last exceeds
  the US limit. An interval straddling the limit requires review.
- On the same segment, confirm Method (RMC, IMC, RTRC-XW, PVC-coated RMC,
  PVC-coated IMC or PVC80 for Schedule 80 PVC), MethodPermitted under
  501.10(B)(1), Continuous, ProhibitedFitting and ReducerClaimed.
  The last two refer to the interval between seal and exit. Check
  listing, explosion protection and placement of claimed reducers manually.
  The fitting's OregonSealFitting survey uses the matching RecordRef and
  records Accessible, Identified, MigrationMinimized and Threaded.
  These are inspection findings. Geometry supplies only the distance.

**Metal raceway bonding.** [HazardBond](HazardBond.lean) screens the
presence and qualification of bonding means at one point. Compare the
[IFC model](../../tools/fixtures/building/hazard-bond.ifc) with its
[manifest](../../tools/fixtures/building/hazard-bond.json).

- Use OregonHazardBond to record ZoneScope for the reviewed portion of the
  grounding path, MetalRaceway for normally non-current-carrying metal
  and ExceptionClaimed for a potential 506.19 exclusion.
- In `hazardBondReviews`, identify the HazardBond IfcGroup as `group`,
  list `methods` and affirm `groupConfirmed`. Group one segment with
  every BondMethod USERDEFINED IfcCableCarrierFitting at that point.
  A wire equipment grounding conductor alone leaves this list empty.
- Use OregonBondMethod with matching RecordRef on each fitting.
  Kind threadedCoupling or threadedEntry requires WrenchTight.
  A threadedHub on an enclosure also requires Listed. Use Tight for
  threadlessCoupling or threadlessConnector and Listed for listedDevice.
  Reserve other for a confirmed nonqualifying means. Unknown kinds
  block both checks. One verified method can qualify when another lacks
  quality evidence. Check all other points and continuity independently.

### 2023 residential dryer exhaust and nearby openings

Use these checks only after confirming 2023 ORSC scope and the elected
edition. The [marked Oregon summary](https://www.oregon.gov/bcd/codes-stand/Documents/23orsc-summaryofamendments.pdf#page=168)
covers selected changes. Verify the integrated provisions, later changes
and appliance instructions. All lengths below use micrometres.

**Dryer exhaust.** [DryerExhaust](DryerExhaust.lean) evaluates a survey of
one conventional electric dryer. Compare the [fixture](../../tools/fixtures/building/dryer-exhaust.ifc)
and [manifest](../../tools/fixtures/building/dryer-exhaust.json).

- Key `dryerExhaustReviews` by the TUMBLEDRYER IfcElectricAppliance.
  Record the reviewed conditions on its own OregonDryerExhaust property
  set with matching RecordRef. Explicitly confirm ConventionalDryer,
  ExceptionClaimed and Basis (US or SI). Inspect the outlet, damper,
  screen, supports, restraint, joint direction, tape, fasteners, cavities
  and devices that could obstruct flow. Use the largest surveyed interval
  for SupportSpacingUm. Check termination location independently.
- Confirm the path with `pathConfirmed`. The `transition` value is either
  null for verified absence or the GlobalId of one directly assigned
  FLEXIBLESEGMENT IfcDuctSegment. Use IfcRelAssignsToProduct and one 3D
  Axis polyline covering the entire transition. The [adapter](../../tools/dryer_exhaust_ifc.py)
  sums segment lengths and bounds their combined error. Set
  `positionErrorUm` per vertex to account for survey and representation
  accuracy, including bends. Confirm physical continuity (SingleLength)
  and concealment separately. An invalid path yields no measured length.
- Supply ExhaustCfm in cubic feet per minute and ClosetOpeningSqIn
  in square inches, each with an integer Error companion. Use the largest
  individual enclosure opening. Do not combine several undersized openings.
  Review alternative units and interpretations separately.

**Exhaust openings.** [ExhaustOpening](ExhaustOpening.lean) evaluates
M1504.3 items 1 and 2. See the [model](../../tools/fixtures/building/exhaust-opening.ifc)
and [sidecar](../../tools/fixtures/building/exhaust-opening.json).

- Key `exhaustOpeningReviews` by the GRILLE IfcAirTerminal. Record
  ApplicableOutlet, ExceptionClaimed and Basis on OregonExhaustOpening.
  Verify independently that this general rule applies. Keep dryer-specific
  outlet and manufacturer requirements separate. The model never grants a
  dryer-specific allowance from a general combination fitting.
- List `openings` by GlobalId, confirm `openingsConfirmed` and supply
  `positionErrorUm` per opening. Assign the set directly to the outlet
  with IfcRelAssignsToProduct. A verified empty set requires no link and
  yields inapplicable results. Include all relevant neighboring openings.
  The adapter cannot discover an omitted building or unrecorded window.
- Each OregonNearbyOpening occurrence record shares the survey RecordRef.
  Kind is gravity or mechanical on a GRILLE IfcAirTerminal, door on an
  IfcDoor or window on an operable IfcWindow. For a mechanical intake,
  Combination identifies a factory combination fitting. Verify Instructions
  against the fan manufacturer and LivingSpace against the applicable
  definition. Missing evidence for a needed alternative blocks a decision.
- The [adapter](../../tools/exhaust_opening_ifc.py) requires exact rectangular
  extrusions and orthogonal placements. Model the actual openings. It
  measures closest 3D box separation and the vertical gap from intake top
  to exhaust bottom. The reviewer confirms this measurement convention,
  whether the window operates, R303.5.2 and R303.6, and all other rules.
  Where declared, door and window overall dimensions must match the
  opening body in local coordinates. The position error must bound each
  tagged opening, including those in other surveys. Lean requests review
  if the lower bound to a differently assigned opening falls below the
  longest separation tested here. This conservative screen can flag a
  neighboring opening that would qualify after classification. A confirmed
  failure in the assigned set takes precedence over missing readings
  for another opening of the same kind.

### 2023 residential cooking exhaust

[CookingExhaust](CookingExhaust.lean) checks equipment provision, open-top
broiler hood details, ducted discharge, the ductless allowance and makeup
air under selected parts of M1503. Start with the
[IFC4 example](../../tools/fixtures/building/cooking-exhaust.ifc) and its
[manifest](../../tools/fixtures/building/cooking-exhaust.json).

- Key `cookingExhaustReviews` by an ELECTRICCOOKER IfcElectricAppliance.
  Assign the cooker, exhaust equipment and applicable overhead surfaces
  directly to one IfcGroup with ObjectType CookingExhaust. List the
  `group`, `equipment` and `overhead` GlobalIds. Use null for absent
  equipment and an empty list for no applicable surfaces. Set
  `layoutConfirmed` only after verifying completeness, surface relevance
  and alignment of appliance width with world X.
- Use a USERDEFINED IfcFan with ObjectType Hood, DuctlessHood, Downdraft
  or Integral and USERDEFINED IfcBuildingElementProxy occurrences with
  ObjectType HoodClearanceSurface for cabinets and combustible surfaces.
  The [adapter](../../tools/cooking_exhaust_ifc.py) measures both widths,
  plan coverage and the smallest vertical gap above the hood top from
  rectangular boxes. Include absolute position uncertainty for each
  box in `positionErrorUm`. Ambiguous edges can leave a measurement
  unresolved even when equipment provision is known.
- Record DomesticCooking, OtherException, OpenTopBroiler and the applicable
  inspection facts on OregonCookingExhaust. Confirm the listing and label
  specifically for hoodless use when relying on integral broiler exhaust.
  For a ductless hood, verify natural ventilation under R303.1 without
  exceptions and continuous mechanical exhaust in that space. Review the
  separate room exhaust equipment independently.
- Basis US uses milli-CFM and SI uses mL/s for ContinuousFlow and
  ExhaustCapacity. Use nanometres for ThicknessNm. Include reading
  uncertainties in the same units. Establish capacity independently of
  the operating flow. The reviewer confirms approximate balance, damper
  qualification, duct construction and installation from project records.

### 2023 residential duct installation

The [above-ground checks](DuctInstallation.lean) screen selected M1601.4
conditions and the M1603.1 referral. See the [model](../../tools/fixtures/building/duct-installation.ifc)
and [sidecar](../../tools/fixtures/building/duct-installation.json).
Use separate untyped RIGIDSEGMENT IfcDuctSegment occurrences for
above-ground and underground work. Each needs its own occurrence record
with a matching RecordRef and the applicable review confirmations.

- Key `ductInstallationReviews` by the duct. The `group` is one IfcGroup
  with ObjectType DuctInstallation, directly assigning the run, all
  `supports` and the `earth` surface if present. List supports by GlobalId.
  Use an empty list for no supports and null for no earth survey.
- The [adapter](../../tools/duct_installation_ifc.py) uses exact rectangular
  boxes with the horizontal run along world X. USERDEFINED IfcDiscreteAccessory
  contact patches span the run across Y and touch its lower face. Use
  DuctStrap or DuctWire as ObjectType. Model level earth under the entire
  duct as a USERDEFINED IfcBuildingElementProxy of ObjectType EarthSurface.
  Set `positionErrorUm` per box and confirm `layoutConfirmed` after reviewing
  actual contact, completeness and orientation. Mixed supports, bends,
  uneven terrain and hanger end conditions need separate review.
- Lean compares the largest adjacent centre spacing, smallest strap width
  and vertical earth gap with the selected US or SI limits. One support
  cannot establish an interval. Record the material, alternate approval
  route and gauge separately on OregonDuctInstallation. Confirm
  SpecialSupportRule is false before relying on generic metal hanger
  limits. For example, check dryer exhaust under M1502.4.2. Overlapping
  factory or fiberglass support classifications need review. Set
  ApprovedCoverBetween only for approved groundcover under the run.
- Record metal sealing tape and its use exclusively at replaceable equipment
  connections separately from tape-only transitions. Verify fastening,
  sealing products and listed or fabricated duct support standards on site.
  LocationVerified, FloodCompliance and MechanicalProtectionVerified
  document separate reviews of N1105.3, R322.1.6 and OMSC 607. Apply
  BeyondResidentialScope only to the rated penetrations referred to OMSC
  by M1603.1. These flags do not evaluate those referenced provisions.

The [underground checks](BuriedDuct.lean) use the
[model](../../tools/fixtures/building/buried-duct.ifc) and
[manifest](../../tools/fixtures/building/buried-duct.json) for M1601.1.2.
Key `buriedDuctReviews` by the run and record the evidence on
OregonBuriedDuct. Material is concrete, clay, metal, plastic or other.
Record PlasticFittings separately on nonplastic runs. DesignTemperature
is a nonnegative reading in thousandths of °F (US) or °C (SI).
ConcreteThicknessUm is the minimum verified thickness of the complete
enclosure. Report uncertainties in the same units. Verify protection
approval, the applicable installation instructions, drainage, materials
and records of sealing, securing and testing before cover independently.
This adapter extracts those inspection records from the IFC. Geometry
alone cannot establish the construction sequence or product approvals.

### 2023 residential cavities and return air

[CavityAir](CavityAir.lean) screens M1601.1.1.1, M1601.1.1.2 and M1601.5.
See the [IFC4 model](../../tools/fixtures/building/cavity-air.ifc) and
[sidecar](../../tools/fixtures/building/cavity-air.json).

- Key `cavityAirReviews` by a USERDEFINED IfcSpace with ObjectType
  StudCavity, SolidFloorJoistCavity, Crawlspace or OtherBuildingCavity.
  Record Work as new, addition, alteration or remodel. Service describes
  the cavity itself. Choose supplyDuct, returnDuct, supplyPlenum,
  returnPlenum or none. A separate duct crossing the space does not make
  that space a plenum. Flag OtherException for claimed M1601.1.1 allowances
  and refer those cases for review. Check crawlspace plenum use independently
  of the construction date.
- Assign the cavity and all its source rooms to one CavitySources IfcGroup.
  List source room GlobalIds under `sources` and verify `sourcesConfirmed`.
  The [reader](../../tools/cavity_air_ifc.py) counts distinct parent
  IfcBuildingStorey occurrences for these rooms. Confirm that each floor
  has a single storey and that each room is assigned directly to one
  storey in the same building. Missing source floors cannot satisfy the
  single-floor check.
- Supply OregonCavityAir inspection evidence for gypsum, condensation,
  required ratings, penetration protection, fireblocking and air isolation.
  AirTemperature is the maximum nonnegative temperature in thousandths of
  °F (US) or °C (SI), with AirTemperatureError in the same units.

[ReturnAir](ReturnAir.lean) screens M1602.2 items 3 and 6.
See the [grille example](../../tools/fixtures/building/return-air.ifc) and
[manifest](../../tools/fixtures/building/return-air.json).

- Use `returnAirReviews` on an IfcAirTerminal GRILLE. In OregonReturnAir
  identify ApplicableOpening and ReturnPath separately. ManufacturerSizing,
  ManualD and ApprovedDesign are independent sizing routes. One confirmed
  method suffices. Reject sizing only after ruling out all three.
- Confirm `pathsConfirmed` for one connected path. Use ReturnSources and
  ReturnDestinations IfcGroups to assign the grille and each role's rooms.
  List the corresponding IfcSpace IDs under `sources` and `destinations`.
  The [adapter](../../tools/return_air_ifc.py) requires one direct DwellingUnit
  IfcZone per room. Lean checks whether all ends share a single dwelling.
  Review independent circuits separately. Verify zones, path continuity
  and omitted spaces against the actual installation. Airflow, prohibited
  locations and combustion equipment clearances require separate checks.

### 2023 residential combustion air and vent safety

These IFC4 surveys use confirmed occurrence records and the 2023 ORSC
edition. Confirm scope, alternative methods, listing conflicts and the
completeness of the installation inventory before using a result.

- [Combustion air](../../tools/fixtures/building/combustion-air.json)
  uses an IfcAirTerminal GRILLE and one directly assigned FloodDatum
  proxy. Confirm the grille bottom represents the lowest entry point
  and the proxy **top** represents the administrator's required elevation
  under R322.2.1 or R322.3.2 in the same vertical datum. The proxy must
  cover the full grille footprint with error allowance. Signed world Z
  permits negative elevations. Lean compares the margin with the combined
  uncertainty. Establish fuel and chapter applicability separately.
- [Vent enclosure](../../tools/fixtures/building/vent-enclosure.json)
  surveys a rigid IfcDuctSegment against every IfcSpace tagged OccupiedRoom
  or StorageRoom. Both geometry checks accept axis-aligned rectangular
  bodies and use positionErrorUm per box plus precision and conversion
  allowances. An uncertain crossing requires review. Verify room use,
  correct tagging, complete coverage of all vent components and continuous
  protection against contact and damage by inspection.
- [Oil furnaces](../../tools/fixtures/building/oil-vent.json) use a
  USERDEFINED IfcUnitaryEquipment tagged OilFurnace. Confirm
  ResidentialFurnace after checking jurisdiction. State boiler review is
  separate. Assign one BlockedVentSwitch IfcSensor with matching RecordRef
  and OregonBlockedVentSwitch inspection properties. A null device with
  confirmed complete inventory and no assignment records verified absence.
  Resolve integral protection and alternative devices before asserting
  absence. Shutdown, manual reset and installation require field evidence.
- [Powered equipment](../../tools/fixtures/building/powered-equipment.json)
  uses an IfcElectricGenerator with one assigned IfcEngine. The adapter
  recognizes INTERNALCOMBUSTION or a GasTurbine on a STANDALONE generator.
  Verify permanence, listing, labeling and installation for the generator
  itself. Review R330.1 separately for stationary engine generators.

Both equipment surveys require exclusive IfcRelAssignsToProduct links
when a component is present. Resolve additional control, port and element
connections separately before relying on this assignment-only profile.
A linked component alone cannot establish
operation. Missing, conflicting or unsupported evidence prevents a
positive finding.

### Stationary engine generators

[StationaryGenerator](StationaryGenerator.lean) checks 2023 ORSC R330.1
separately from the general M1903.1 product checks. Use the
[IFC4 example](../../tools/fixtures/building/stationary-generator.ifc)
and [manifest](../../tools/fixtures/building/stationary-generator.json).
Each stationaryGeneratorReviews entry names one generator and its assigned
engine. Supply OregonStationaryGenerator on the generator occurrence.
Verify StationaryEngineGenerator and document any alternative installation.
The engine assignment supplies the drive type. A turbine requires review
under this profile even when its M1903.1 evidence is complete.

Record LocationApproved, InstalledPerListing, InstalledPerInstructions
and ElectricalVerified independently. The last field records the outcome
of a separate electrical review against the applicable edition. Omit the
field when that review is unavailable. A negative determination means
that review identified a discrepancy. Retain the underlying findings
under the record reference. This check does not run the electrical code
against the model.

### Indoor ceramic kiln ventilation

[Kiln](Kiln.lean) applies the 2023 ORSC M1904.1 volume and listing
screen before the indoor conventional hood checks in M1904.4.2 through
M1904.4.5. See the [model](../../tools/fixtures/building/kiln.ifc) and
[manifest](../../tools/fixtures/building/kiln.json). Confirm the US or SI
basis used for the project. Published volume and thickness pairs differ
after exact conversion. Lean uses the selected basis throughout.

- Use an OregonKiln inspection on a CeramicKiln proxy and a single
  directly assigned KilnHoodOpening proxy. Both are IFC4 USERDEFINED
  IfcBuildingElementProxy occurrences. Confirm the horizontal top and
  lower opening faces. The [reader](../../tools/kiln_ifc.py) measures the
  gap in µm and both areas in mm² from rectangular bodies. It checks for
  a shared footprint. A reviewer must still verify direct canopy placement.
- Supply InteriorVolumeCm3 from an interior survey. The external body
  cannot establish that volume. Supply DuctAreaMm2 at the narrowest
  section, SheetThicknessNm for galvanized steel and MakeupFlowMlS and
  ExhaustFlowMlS from the same operating condition. Each reading requires
  an absolute Error companion in the same units.
- OutletSeparationUm is the minimum separation to openable windows,
  other openings and adjacent property lines. For NearbyBuildingPart,
  survey the entire 4 ft (US) or 1219 mm (SI) radius, including its edge.
  OutletRiseUm is the least rise above those building portions. Record zero
  if the outlet is at or below the highest portion. Resolve uncertain
  inclusion before confirming the inventory. CombustibleGapUm is the
  minimum across both hood and duct for a fuel-burning kiln.
- Flag any clearance reduction or alternative under OtherException.
  BlowerExceptionClaimed routes the assembly to review. Electrical work,
  fuel controls, base and kiln clearances, and exterior installations
  require separate analysis. Do not infer protection from a missing hood,
  duct or inspection record.

For a failed numeric kiln check, buildingReport suggests a correction
with the other measurements and error bounds held fixed. Rerun the
whole survey after a change. Increasing hood area can also change the
required duct area. The combustion opening report uses the same error
assumption for a suggested rise. buildingNotice omits the measurements
and numeric adjustments.

### Common vents and existing masonry chimneys

[CommonVent](CommonVent.lean) screens one 2023 ORSC M1804.3.2 assembly.
See the [IFC example](../../tools/fixtures/building/common-vent.ifc) and
[manifest](../../tools/fixtures/building/common-vent.json). Identify a rigid
IfcDuctSegment with an OregonCommonVent occurrence survey. Assign every
served IfcUnitaryEquipment in one IfcRelAssignsToProduct and list their
GlobalIds under appliances. Confirm appliancesConfirmed after comparing the
assignment to the actual appliance schedule. The
[reader](../../tools/common_vent_ifc.py) counts the direct containing
IfcBuildingStorey occurrences and requires a common building. Verify that
each storey represents one distinct dwelling floor. The engineered
exception affects only the floor check.

Review the pressure regime, opposed inlets, product authorizations and
controls separately. Set ConnectorOrder to single, equal or unequal after
reviewing the entering connectors. For unequal connectors confirm the
highest feasible location against headroom and combustible clearances.
The shared gas and liquid fuel checks also cite M1804.3.2.1 item 4.
Use separate for individual openings and supply GasMinUm and LiquidMaxUm
with errors, measured from a common lower benchmark. Equality fails the
strict ordering test. For a single opening set Openings to single and
verify fitting suitability and location. Use other for a different route.

[Chimney](Chimney.lean) uses [the masonry example](../../tools/fixtures/building/chimney.ifc)
and [manifest](../../tools/fixtures/building/chimney.json) for M1804.3.2.1.
An ExistingMasonry IfcChimney has one OregonChimney inspection and one
product assignment to a ChimneyPassage and one or more ConnectorOpening
proxies. Use rectangular horizontal sections representing effective
areas. Confirm areasConfirmed and positionErrorUm per box. The
[reader](../../tools/chimney_ifc.py) measures the proxy footprints in
mm². Verify their correspondence to the physical passages and all
entering connectors separately. CommonOilGas confirms shared service
to multiple oil and gas appliances, even when connectors join before
entry. Also run CommonVent for the connection checks.

- [ChimneyArea](ChimneyArea.lean) proves interval bounds for the combined
  and largest areas. It permits a different largest connector at each
  endpoint and retains fractional square millimetres in the comparison.
- Confirm initial lining, exposed sides, the official's condensate
  determination and the inspection for the intended use. An unsafe
  chimney can still satisfy an isolated sizing check. Resolve the
  safety finding before relying on the assembly.
- EntryHeightUm is the minimum connector height above the chimney
  bottom. Review each constrained entry and its adjacent capped tee.
  Confirm whether ordinary clearance is physically available independently
  of the measured height. Retain the separate M1801.3.2 assessment under
  the inspection reference. Omit PassageReviewedConforming if unavailable.
  Mixed routes or alternative approvals require review.

### Residential water heating, hydronic piping and fuel oil

These 2023 ORSC checks use reviewed IFC4 occurrences. Supply the project
edition, scope, exception review and inventory confirmations for each
manifest entry. Each property set must have its own matching RecordRef.
The [source notes](SOURCES.md#residential-heating-sources) describe the
scope of the underlying amendments.

- [Heaters](../../tools/fixtures/building/residential-heater.json) use
  IfcUnitaryEquipment USERDEFINED with WaterHeater, PoolHeater or SpaHeater
  as ObjectType. Confirm classification and name the directly containing
  IfcSpace in `room`. Attic and NonAtticRoom are explicit room roles.
  OregonResidentialHeater supplies the heating method and applicable
  product and installation reviews. Omit unrelated standards. Resolve
  state boiler jurisdiction before using the results. A portable spa
  or unclear heat pump classification needs separate review.
- [Pipes](../../tools/fixtures/building/hydronic.json) use an IfcPipeSegment
  assigned to one confirmed IfcDistributionSystem. Hydronic and FloorHeating
  use HEATING. GroundSourceLoop uses USERDEFINED. OregonHydronic carries
  the administrator's finding, design flood elevation review and resistance
  determinations. For embedded floor heat, supply the prior test review
  separately from the complete pour log. Record the proposed operating
  pressure, minimum and maximum in Pa, each with an absolute error bound.
  Only confirmed equality throughout the pour meets this pressure check.
- [Individual tanks](../../tools/fixtures/building/oil-tank.json) use
  IfcTank STORAGE with IndoorFuelOil or UndergroundFuelOil. Confirm the
  classification and document listing, labeling and the relevant support,
  product or excavation review in OregonOilTank.
- [Building inventory](../../tools/fixtures/building/oil-storage.json)
  uses OregonOilStorage on the only IfcBuilding. Confirm and list every
  directly contained indoor fuel oil tank. Each OregonOilQuantity reports
  StoredMl and StoredMlError for the same survey. The adapter adds actual
  stored volumes and absolute errors. Unresolved storage tanks block the
  survey. Separate models for [excess](../../tools/fixtures/building/oil-storage-over.json)
  and [uncertain volume](../../tools/fixtures/building/oil-storage-uncertain.json)
  show how findings differ. Use SI for the printed litre limit or US for
  the gallon limit. Above it, confirm exclusive space or water heating
  use and provide an independent NFPA 31 determination. Refer mixed or
  alternative arrangements for review.

### Solar thermal loops

The [IFC4 example](../../tools/fixtures/building/solar-loop.json)
pairs each IfcSolarDevice SOLARCOLLECTOR with one IfcValve PRESSURERELIEF.
Use a single IfcRelAssignsToGroup for the pair, with a HEATING
IfcDistributionSystem named by ObjectType DirectSolarLoop or
IndirectSolarLoop. Supply `system` and `valve` GlobalIds and confirm the
assignment with `loopConfirmed`. The collector's OregonSolarLoop and
the valve's OregonReliefSetting share the review reference.

- Record RatingPa on the collector and SettingPa on the valve, each with
  its absolute error in Pa. Lean compares the lowest possible rating with
  the highest possible setting. A definite shortfall requires even the
  highest rating to fall below the lowest setting. Overlap that leaves
  the result uncertain requires review.
- The assignment identifies the valve. A reviewer still has to confirm
  effective protection and whether any piping arrangement can isolate a
  section. Assess each remaining component separately.
- Verify the local winter design temperature and freeze protection.
  Record drain-back and freeze valve determinations separately whenever
  those methods apply. Record the applicable equipment and installation
  standards reviews independently.

This [amendment survey](SOURCES.md#solar-thermal-sources) covers one
fluid-bearing collector at a time. Missing or ambiguous assignments
cannot establish a deficiency or a pass. Use a separate review for
potable service, other components and photovoltaic installations.

### Solar-ready main panels and attic raceways

The [IFC4 example](../../tools/fixtures/building/solar-ready.json)
uses a dedicated IfcGroup with ObjectType SolarReady. Its only assignment
contains an IfcElectricDistributionBoard DISTRIBUTIONBOARD and two
IfcJunctionBox USERDEFINED occurrences with roles PanelBox and AtticBox.
Confirm the three members with the manifest IDs and `groupConfirmed`.
Additional group assignments, unsupported geometry and unresolved
identities leave the survey incomplete.

- Confirm the permit edition and qualifying new R-3 dwelling or townhouse.
  Include the official's exception findings and the reviewed plan area
  oriented from 90 to 270 degrees relative to true north in OrientedRoofMm2.
  Document the treatment of boundary orientations. Use US or SI as
  reviewed for the entire survey. The small-area exception is strict.
- Use OregonSolarReady on the main panel. The adapter measures both box
  faces from the local rectangular extrusion profiles. Give a conservative
  `dimensionErrorUm` for all four dimensions. Confirm those faces represent
  the relevant dimensions. Check the square panel box shape separately.
- Record the verified horizontal or vertical separation, nominal raceway
  size, vertical clearance and height above insulation in micrometres
  with absolute errors. The example uses measured center spacing for
  the separation. Confirm the measurement convention for the project.
  Materials, access, continuity, markings and reservations need inspection.
- The [corrected panel checks](SOURCES.md#solar-ready-sources) are
  independent of the raceway path in Lean. Verify the label only after
  confirming the reservation. The IFC adapter needs a complete group
  even for panel checks. For a panel without the two modeled boxes, use
  the reviewed JSON record directly. Roof terminations, the metal-clad
  cable exception and alternate approved panels need separate review.

### Rooftop PV siting and mechanical clearances

The [PV location survey](../../tools/fixtures/building/pv-location.json)
pairs one IfcSolarDevice SOLARPANEL with a rectangular PvEnvelope
IfcBuildingElementProxy and all reviewed serviceable IfcUnitaryEquipment
on the same roof. Assign them together in a dedicated PvLocation group.
Supply the IDs, `equipmentConfirmed` and a conservative combined
`clearanceErrorUm`. Confirm the envelope represents the actual occupied
plan area of the system including attachments. Oversized bounds can
create a spurious shortfall. Use separate review for nonrectangular
footprints or equipment that the adapter cannot represent.

The adapter checks that the footprint contains the panel in plan. It
compares all assigned equipment rectangles with the footprint and
reports the shortest horizontal gap. Lean requires PlanDistanceVerified
before deciding clearance. An omitted group member invalidates the
survey. A verified empty equipment list makes the check inapplicable.
The reviewer remains responsible for finding equipment omitted from
both the group and the manifest. Inspect egress, openings, drainage,
valleys and the other [siting criteria](SOURCES.md#rooftop-pv-siting-sources)
independently. Supply the closest support or penetration distance on
either side of each valley and the smallest verified vertical gap under
an allowed extension. Use the worst case across the surveyed roof.

### Rooftop PV firefighter access

The [pathway manifest](../../tools/fixtures/building/pv-path.json)
links one IfcSolarDevice SOLARPANEL to two IfcBuildingElementProxy
USERDEFINED plan projections in a PvPath group. The ArrayPlan and
RoofPlan rectangles must accurately represent the single array and the
whole relevant roof over a common attic. An enclosing rectangle around
an irregular footprint can give the wrong area. Confirm both projections
and supply `dimensionErrorUm` for each plan extent. Use a separate review
for mixed arrays, divided attics, grouping or unverified geometry.

- OregonPvPath records the reviewed measurement basis. ArrayAreaMm2
  and LongestUm are the applicable array size measurements, including
  offsets and angled work. Never substitute projected area automatically.
  Set Steep only for a slope greater than two in twelve. Claim a reduced
  route only after confirming an intersecting adjacent plane free of PV.
  For this route Lean compares four times the array projection with the
  roof projection using interval bounds. Uncertain eligibility or area
  share requires review.
- ThirdSideUm is the third widest continuous clear side measured to
  any part of the array. Count a missing side as zero only after a
  complete survey. Exclude the bottom edge of a steep plane. Record
  the minimum on both sides of every horizontal ridge and the clear
  ridge-to-eave width separately. Review support throughout the paths.
- Record the narrowest intermediate path, the largest uninterrupted
  span and area, and the farthest distance from a path point to an
  adjacent cutout. Verify the nearest valley, electrical enclosures,
  gutters and raceways across all required paths. Use explicit field
  determinations for bridges and roof classification.
- The [pathway rules](SOURCES.md#pv-firefighter-access-sources) report
  each condition for the selected route. The model does not determine
  official waivers, inspect structural support or find every path.

### Residential PV products and roof attachments

The [PV roof fixture](../../tools/fixtures/building/pv-roof.json) groups
one IfcSolarDevice SOLARPANEL and every supporting IfcMember RAFTER in
one PvRoof group. Confirm the complete rafter list, common run, relationship
to the panel and combined error in adjacent centerline spacing. The IFC4
adapter accepts simple horizontal parallel rectangular extrusions aligned
with the world axes. It sorts the members across the run and uses the
largest adjacent gap. A framing finding does not verify capacity or bracing.

- For product checks, each module standard field records both listing
  and labeling. Review both parts of the paired standard. RackCertified
  records the laboratory certification route and requires a separate
  installation review. Other independent routes are professional design,
  an approved field evaluation and official approval. Missing alternatives
  cannot support a negative finding unless every route is ruled out.
- PrescriptiveExisting selects the existing roof exception. Confirm
  conventional construction, the dwelling type and the US checklist basis.
  Record ground snow and installed weight in thousandths of a pound per
  square foot, wind in thousandths of a mile per hour, and lengths in
  micrometres. Document the exposure category, nearest attachment distance
  from any relevant edge, hip, eave or ridge and maximum spacing in any
  direction. A distance exactly on the edge boundary needs review if the
  choice affects the outcome.
- Select `direct` for attachment to framing or blocking and `seam` for
  standing seam clamps. Use one record per uniform clamp arrangement.
  AlongUm and AcrossUm refer to the same clamp bay. UpliftMilliLb is
  allowable capacity in thousandths of a pound. Verify all layouts and
  conditions independently. A failed [prescriptive condition](SOURCES.md#residential-pv-roof-sources)
  calls for a revised detail or an appropriate design review.

### Residential LP regulator discharge and vent piping

Use the [2023 ORSC scope and jurisdiction references](SOURCES.md#residential-lp-regulator-sources)
and [four synthetic installations](../../tools/fixtures/building/gas-regulator.json).
For each untyped IfcValve PRESSUREREDUCING attach OregonGasRegulator.
Confirm ChapterApplies, FirstStageConfirmed, LpSegment `downstream`,
LpClass `secondStage` or `twoPsi` and whether another exception applies.
The reviewer establishes these classifications. Use `upstream` or
`regulator` for the fire side and `mixed` for an unresolved boundary.

In gasRegulatorReviews name the exclusive GasRegulator group, a discharge
IfcPipeSegment RIGIDSEGMENT and two complete GlobalId lists. Use `openings`
for doors and windows wholly below discharge. Use `hazards` for exterior
ignition sources, direct-vent openings and mechanical ventilation intakes.
See [supported IFC classes](../../tools/gas_regulator_ifc.py). Confirm
surveyConfirmed only when the rectangular bodies represent the actual
discharge and receptor extents and all relevant disciplines were reviewed.
Set distanceErrorUm to the combined measurement allowance in micrometres.
Explicit empty lists mean the reviewer found no receptors in that category.
An omitted member, ambiguous elevation or unsupported shape invalidates the survey.

Lean compares the nearest plan gap for lower openings and the nearest 3D
gap for hazards using the selected US or SI basis. It uses separate
inspection records for impact protection and the referenced vent review.
For VentKind `relief` or `combination`, compare the minimum vent size to
the device connection on a confirmed common sizing basis, and the total
run to the limit for the installed product. These four readings and their
absolute errors are in micrometres. Review material, exterior discharge
and dedicated routing separately. Breather-only lines need separate review.

### Completed residential fuel gas inspection records

The [inspection screens](GasHold.lean) review existing evidence for one
homogeneous permanent segment under the [2023 ORSC](SOURCES.md#residential-fuel-gas-inspection-records).
They cannot authorize gas service or prescribe a testing procedure.

Link an untyped IfcPipeSegment RIGIDSEGMENT with OregonGasHold to one
completed IfcTask of type USERDEFINED with ObjectType PressureHold. Its
private IfcTaskTime supplies ActualStart and ActualFinish as UTC timestamps
with whole seconds and a final Z. In [gasHoldReviews](../../tools/fixtures/building/gas-hold.json)
supply the task GlobalId and combined absolute timeErrorSeconds. Set
holdConfirmed only after checking that the actual times delimit the
continuous hold on this segment. Missing, shared, scheduled-only or
conflicting task evidence blocks a finding.

- Verify ChapterApplies, Permanent, fuel type and the LP delivery boundary
  where applicable. Confirm the NFPA 58 and other exception determinations.
- Verify the visual examination, prior meter approval, rough and final
  inspection sequence against official records. RoughSequence covers
  permitted installation before concealment and attachments. FinalSequence
  covers the applicable concealment and attachment milestones. Leave
  ambiguous records unanswered for inspector review.
- Use the US basis. ServiceMilliInWC is the service reading in thousandths
  of an inch of water column. MinimumMilliPsi is the recorded minimum in
  thousandths of a pound per square inch. Supply each absolute error.
  For mechanical gauges in the upper band, ScalePsi distinguishes a
  documented `100` scale from a confirmed `other` scale. Leave it absent
  when unknown. Review listing, calibration and isolation separately.

### Residential fuel gas pipe segments

See [GasPipe](GasPipe.lean), the [source notes](SOURCES.md#residential-fuel-gas-pipe-sources)
and [example manifest](../../tools/fixtures/building/gas-pipe.json).
For each homogeneous permanent segment use one OregonGasPipe occurrence
on a rigid IfcPipeSegment. Select Fuel `natural` or `lp`. Establish the LP
boundary as for regulators. Confirm ChapterApplies and screen exceptions.
Use a separate record for each different joint and concealed fitting.

The IFC4 survey requires a direct IfcMaterial whose Category agrees with
the reviewed materialClass (`plastic`, `steel` or `other`). Use an exclusive
GasPipe group for the pipe and all base or floor slabs in footprints. The
pipe body must be a straight horizontal outer envelope with a square cross
section. The reviewed rectangular slab projections must together represent
all relevant building and slab footprints. Confirm this with surveyConfirmed
and bound relative positional error on each axis using positionErrorUm.
The reader verifies the run lies below every slab before comparing plan
intervals. Ambiguous edge contact, assigning a different material or
omitting a group member blocks a decision.

- For plastic pipe, OperatingMilliPsi is the maximum operating gauge pressure
  in thousandths of a psi on the US basis. OperatingPa uses pascals for SI.
  Supply only the selected reading and its error. The footprint comparison
  is separate from the outdoor and burial determinations.
- JointMethod accepts `threaded`, `brazed`, `welded` or `other`. FittingKind
  distinguishes `elbow`, `tee`, `coupling`, `plug`, `cap` and `other`.
  Check LC1 and LC4 listings against the referenced editions. A confirmed
  negative requires ruling out every alternative. The sizing review
  follows the same principle.
- For exposed underground steel, verify that any material relied upon is
  corrosion resistant in its actual environment. The coating route needs
  factory insulation and confirmation of joint protection. The cathodic
  route needs the system, an approved program, monitoring and maintenance.
  A finding on reliance on zinc alone leaves these routes to their own check.

### Garage heating appliances

Use the [2023 ORSC source notes](SOURCES.md#residential-garage-heating-equipment)
and [example survey](../../tools/fixtures/building/garage-appliance.json).
For each heater, establish MechanicalApplies and GasApplies separately.
StateBoilerJurisdiction must be resolved independently even for an
IfcBoiler WATER. A positive determination sends the survey for state
review. A missing determination blocks a decision.
Select Location `privateGarage`, `garage` for another garage,
`communicatingNonliving` for a nonliving space directly connected to a
private garage, or `other`. Set MechanicalException and GasException only
after reviewing the corresponding ignition provisions. Keep ImpactProtected
separate from the ignition evidence and from the approved barrier review.
InsideOrMounted records whether the appliance is inside or mounted to
the regulated structure. Use the US or SI basis for each comparison.

In garageApplianceReviews, name the exclusive GarageAppliance group,
floor and ignition proxy. Attach OregonGarageAppliance to one untyped
IfcUnitaryEquipment USERDEFINED GasFurnace or IfcBoiler WATER. The
IfcSlab FLOOR or BASESLAB top must represent the actual floor. Use an
IfcBuildingElementProxy USERDEFINED IgnitionSource for the lowest
reviewed ignition source. Confirm these meanings with surveyConfirmed
and give the combined relative error on each axis in positionErrorUm.

The reader checks rectangular envelopes and containment with uncertainty.
Contact with the floor or casing that cannot be resolved requires a
separate survey. It computes both lower faces relative to the floor.
The clearance check uses the appliance. Each ignition check uses the
source. Product labels, approval, structure, ventilation and vehicle
exposure remain reviewed inputs. Separate service access evidence can
still be missing on a unit with known heights.

### Fuel gas makeup air

See the [source and scope notes](SOURCES.md#residential-fuel-gas-makeup-air)
and [example survey](../../tools/fixtures/building/gas-makeup.json).
Set GasApplies after chapter review. Record Interferes separately from
QualifyingCombustion, the building-level determination for the special
condition. IndividualVerified confirms matching operating conditions for
one exhaust device. Report ExhaustFlow and SupplyFlow with their Error
fields in thousandths of a cubic foot per minute for US or millilitres
per second for SI. The special trigger is strict. At exact equality the
interference check remains independent. A delivery issue blocks credit
for capacity and duct size until the supply serves the affected area.

Use gasMakeupReviews with an exclusive GasMakeup group containing an
untyped IfcFan USERDEFINED IndividualExhaust carrying OregonGasMakeup
and one untyped IfcDuctSegment RIGIDSEGMENT MakeupAir. Identify the group
and duct by GlobalId. Set surveyConfirmed only after verifying the duct
represents the limiting clear inside air passage. The reader measures the
diameter of a single solid circular extrusion in a metre or millimetre
model. Keep the placements aligned to coordinate axes. The reported
error includes dimensionErrorUm plus model and rounding uncertainty.
The reviewer supplies the flow evidence. An absent or unreadable survey
blocks the IFC batch for this fan. Direct facts support interference
review without geometry and route equivalent areas to separate review.

### Flood elevations for services and tanks

Use the [survey example](../../tools/fixtures/building/flood-service.json)
and [source notes](SOURCES.md#flood-elevations-for-services-and-tanks).
Bind a local OregonFloodService occurrence record to one floodServiceReviews
entry per item. The accepted untyped IFC4 subjects are a GasFurnace
IfcUnitaryEquipment USERDEFINED, a water boiler,
distribution board, rigid duct, wash hand basin and storage tank.
Assign one exclusive FloodDatum proxy directly to each item using
IfcRelAssignsToProduct. Name the proxy in datum and confirm its top face
represents the required elevation across the entire item in datumConfirmed.
Use rectangular extrusions with cardinal placements. Give positionErrorUm
per box. The reader derives the asset class, bottom and datum heights
from IFC and combines positional, conversion and model uncertainties.
Public findings can show a signed relative margin without absolute heights.

WorkCovered records the reviewed project and replacement scope. FloodHazard
and RequiredElevationVerified record separate determinations. ElevationSource
identifies R322.2.1 or R322.3.2. Set ProtectedAlternative only after checking
whether the low installation claims protection. A claim leaves the overall
elevation decision open even if both narrower protection checks are met.
Assess breakaway wall mounting and penetrations independently. Identify
fuel gas scope and exception claims explicitly for furnaces. Boiler
elevations can be measured but always route to jurisdiction review here.

For tanks, verify regulated scope and aboveground placement. Under
R322.2.4, a low tank
with incomplete anchorage evidence has no definitive failure unless a
required restraint is known to be deficient. A verified anchorage route
can resolve an uncertain elevation. For R322.3.9 the separate coastal
check requires elevation even with anchorage. For an elevated platform,
confirm cantilever support from the building, knee bracing to the building
or a qualifying foundation. The alternative checks depend on
reviewed evidence. The model cannot establish installed anchorage strength.
