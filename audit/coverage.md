# Snapshot inventory

The core collection contains **417,329 records in 802 books**. A record may be a heading, link, historical entry, different edition, probable PDF section or complete document. Do not add these counts to estimate the number of laws.

The bundled [LOCUS collection](../supplements/locus/README.md) adds **42,106 records in 32 books** under CC BY-NC 4.0. Its [separate audit](../supplements/locus/unmatched.csv) contains 8,144 unmatched occurrences. Editions overlap. The counts below describe the core collection.

The [municipal comparison](../supplements/locus/review/README.md) found candidate text for **5,118 of 10,679 distinct missing section keys**. The [citation leads](../supplements/locus/review/citation-leads.csv) point to 1,126 unmatched occurrences. The core audit keeps all original detections.

The Legislature lists 12,448 chapters in 40 sessions from 1999 through 2026. The snapshot includes 12,448 of those chapter texts. See the [session counts](sessions.csv), [individual chapters](session-chapters.csv) and [extraction issues](session-issues.csv).

The [unmatched export](unmatched.csv) has **177,796 rows**, including 176,088 detected occurrences in these books and 1,708 separately labeled findings from lean-us-law. The two sources can overlap.

## Coverage by place

The [city inventory](cities.csv) covers 241 cities. The [county inventory](counties.csv) covers 36 counties. Each jurisdiction has a distinct Lean collection, which can be empty.

| Measure | Cities |
|---|---:|
| Municipal code text, including partial snapshots | 132 |
| Local publications with extracted text | 75 |
| One or both of the above | 179 |
| Historical planning text from the university archive | 215 |
| ODOT transportation planning text | 230 |
| Any of the four text sources | 239 |
| At least one GIS classification | 209 |

Cities without their own embedded document text include Granite, Lonerock. See the [county research leads](../Metro/Planning.lean).

The categories overlap. A single section qualifies for the first row. Plans, resolutions and a chapter of a code do not establish complete or current municipal law. Zone labels have no parcel geometry.

The repeated-heading subset of the [municipal publication index](publication-sections.csv) includes 1,271 [candidate sections](city-headings.csv). The [zoning crosswalk](zoning.csv) contains 2,761 distinct combinations of published attributes. Consult the [source guide](local.md) for methods and limitations.

Of 36 counties, **32** have some code or ordinance text in a dedicated book. The remaining counties are Deschutes County, Douglas County, Harney County, Polk County. Historical plans are listed separately. Review [county sources](county-sources.csv) and [county extraction gaps](county-gaps.csv).

## Additional publications

The [reporter index](opinions.csv) and [authority register](authorities.csv) distinguish text from links. A case can have several citations and separate appellate proceedings. Review dates, OCR, later treatment and source quality before relying on a decision.

| Publication | Text records | Metadata or history only |
|---|---:|---:|
| OregonReports | 23,871 | 14 |
| OregonAppeals | 30,578 | 269 |
| CourtIndex | 0 | 3,107 |
| LandAppeals | 3,635 | 0 |
| BuildingAppeals | 116 | 1 |
| BuildingStandards | 14 | 0 |
| MetroRegional | 5 | 0 |
| TriMetCode | 27 | 1 |
| CleanWater | 1 | 0 |
| FederalHousing | 36 | 0 |
| FederalHousingRules | 4,920 | 52 |

## Books

| Jurisdiction | Book | Records | Distinct keys | Detected unmatched occurrences |
|---|---|---:|---:|---:|
| Adair Village, OR | [PlansAdairVillage](../Portland/Corpus/PlansAdairVillage/manifest.json) | 6 | 6 | 637 |
| Adair Village, OR | [TransportAdairVillage](../Portland/Corpus/TransportAdairVillage/manifest.json) | 1 | 1 | 0 |
| Adams, OR | [LocalAdams](../Portland/Corpus/LocalAdams/manifest.json) | 142 | 142 | 126 |
| Adams, OR | [PlansAdams](../Portland/Corpus/PlansAdams/manifest.json) | 4 | 4 | 8 |
| Adams, OR | [TransportAdams](../Portland/Corpus/TransportAdams/manifest.json) | 1 | 1 | 0 |
| Adrian, OR | [PlansAdrian](../Portland/Corpus/PlansAdrian/manifest.json) | 2 | 2 | 0 |
| Adrian, OR | [TransportAdrian](../Portland/Corpus/TransportAdrian/manifest.json) | 1 | 1 | 0 |
| Albany, OR | [LocalAlbany](../Portland/Corpus/LocalAlbany/manifest.json) | 13,555 | 13,555 | 1427 |
| Albany, OR | [PlansAlbany](../Portland/Corpus/PlansAlbany/manifest.json) | 17 | 17 | 204 |
| Albany, OR | [TransportAlbany](../Portland/Corpus/TransportAlbany/manifest.json) | 2 | 2 | 15 |
| Amity, OR | [CityAmity](../Portland/Corpus/CityAmity/manifest.json) | 902 | 902 | 31 |
| Amity, OR | [PlansAmity](../Portland/Corpus/PlansAmity/manifest.json) | 7 | 7 | 1 |
| Amity, OR | [TransportAmity](../Portland/Corpus/TransportAmity/manifest.json) | 1 | 1 | 0 |
| Antelope, OR | [PlansAntelope](../Portland/Corpus/PlansAntelope/manifest.json) | 1 | 1 | 0 |
| Antelope, OR | [TransportAntelope](../Portland/Corpus/TransportAntelope/manifest.json) | 1 | 1 | 0 |
| Arlington, OR | [LocalArlington](../Portland/Corpus/LocalArlington/manifest.json) | 2 | 2 | 0 |
| Arlington, OR | [PlansArlington](../Portland/Corpus/PlansArlington/manifest.json) | 8 | 8 | 13 |
| Arlington, OR | [TransportArlington](../Portland/Corpus/TransportArlington/manifest.json) | 1 | 1 | 9 |
| Ashland, OR | [PlansAshland](../Portland/Corpus/PlansAshland/manifest.json) | 30 | 30 | 330 |
| Ashland, OR | [TransportAshland](../Portland/Corpus/TransportAshland/manifest.json) | 1 | 1 | 2 |
| Astoria, OR | [CityAstoria](../Portland/Corpus/CityAstoria/manifest.json) | 1,013 | 1,009 | 41 |
| Astoria, OR | [LocalAstoria](../Portland/Corpus/LocalAstoria/manifest.json) | 1 | 1 | 0 |
| Astoria, OR | [PlansAstoria](../Portland/Corpus/PlansAstoria/manifest.json) | 31 | 31 | 281 |
| Astoria, OR | [TransportAstoria](../Portland/Corpus/TransportAstoria/manifest.json) | 2 | 2 | 61 |
| Athena, OR | [LocalAthena](../Portland/Corpus/LocalAthena/manifest.json) | 46 | 46 | 34 |
| Athena, OR | [PlansAthena](../Portland/Corpus/PlansAthena/manifest.json) | 3 | 3 | 9 |
| Aumsville, OR | [PlansAumsville](../Portland/Corpus/PlansAumsville/manifest.json) | 13 | 13 | 24 |
| Aumsville, OR | [TransportAumsville](../Portland/Corpus/TransportAumsville/manifest.json) | 1 | 1 | 1 |
| Aurora, OR | [CityAurora](../Portland/Corpus/CityAurora/manifest.json) | 1,058 | 1,058 | 231 |
| Aurora, OR | [PlansAurora](../Portland/Corpus/PlansAurora/manifest.json) | 11 | 11 | 186 |
| Aurora, OR | [TransportAurora](../Portland/Corpus/TransportAurora/manifest.json) | 1 | 1 | 19 |
| Baker City, OR | [CityBakerCity](../Portland/Corpus/CityBakerCity/manifest.json) | 737 | 737 | 56 |
| Baker City, OR | [PlansBakerCity](../Portland/Corpus/PlansBakerCity/manifest.json) | 10 | 10 | 150 |
| Baker City, OR | [TransportBakerCity](../Portland/Corpus/TransportBakerCity/manifest.json) | 1 | 1 | 1 |
| Baker County, OR | [CountyCodeBaker](../Portland/Corpus/CountyCodeBaker/manifest.json) | 200 | 200 | 764 |
| Baker County, OR | [CountyPlansBaker](../Portland/Corpus/CountyPlansBaker/manifest.json) | 12 | 12 | 19 |
| Baker County, OR | [CountyTransportBaker](../Portland/Corpus/CountyTransportBaker/manifest.json) | 3 | 3 | 6 |
| Bandon, OR | [LocalBandon](../Portland/Corpus/LocalBandon/manifest.json) | 1 | 1 | 218 |
| Bandon, OR | [PlansBandon](../Portland/Corpus/PlansBandon/manifest.json) | 15 | 15 | 126 |
| Bandon, OR | [TransportBandon](../Portland/Corpus/TransportBandon/manifest.json) | 1 | 1 | 45 |
| Banks, OR | [CityBanks](../Portland/Corpus/CityBanks/manifest.json) | 876 | 876 | 11 |
| Banks, OR | [PlansBanks](../Portland/Corpus/PlansBanks/manifest.json) | 4 | 4 | 341 |
| Banks, OR | [TransportBanks](../Portland/Corpus/TransportBanks/manifest.json) | 1 | 1 | 16 |
| Barlow, OR | [PlansBarlow](../Portland/Corpus/PlansBarlow/manifest.json) | 1 | 1 | 4 |
| Barlow, OR | [TransportBarlow](../Portland/Corpus/TransportBarlow/manifest.json) | 1 | 1 | 0 |
| Bay City, OR | [PlansBayCity](../Portland/Corpus/PlansBayCity/manifest.json) | 5 | 5 | 531 |
| Bay City, OR | [TransportBayCity](../Portland/Corpus/TransportBayCity/manifest.json) | 1 | 1 | 15 |
| Beaverton, OR | [Beaverton](../Portland/Corpus/Beaverton/manifest.json) | 1,581 | 1,581 | 272 |
| Beaverton, OR | [LocalBeaverton](../Portland/Corpus/LocalBeaverton/manifest.json) | 1 | 1 | 0 |
| Beaverton, OR | [PlansBeaverton](../Portland/Corpus/PlansBeaverton/manifest.json) | 150 | 150 | 691 |
| Beaverton, OR | [TransportBeaverton](../Portland/Corpus/TransportBeaverton/manifest.json) | 1 | 1 | 0 |
| Bend, OR | [PlansBend](../Portland/Corpus/PlansBend/manifest.json) | 99 | 99 | 281 |
| Bend, OR | [TransportBend](../Portland/Corpus/TransportBend/manifest.json) | 1 | 1 | 9 |
| Benton County, OR | [CountyCodeBenton](../Portland/Corpus/CountyCodeBenton/manifest.json) | 1,552 | 1,551 | 15 |
| Benton County, OR | [CountyPlansBenton](../Portland/Corpus/CountyPlansBenton/manifest.json) | 27 | 27 | 13 |
| Benton County, OR | [CountyTransportBenton](../Portland/Corpus/CountyTransportBenton/manifest.json) | 1 | 1 | 8 |
| Boardman, OR | [CityBoardman](../Portland/Corpus/CityBoardman/manifest.json) | 641 | 640 | 51 |
| Boardman, OR | [LocalBoardman](../Portland/Corpus/LocalBoardman/manifest.json) | 15 | 15 | 24 |
| Boardman, OR | [PlansBoardman](../Portland/Corpus/PlansBoardman/manifest.json) | 15 | 15 | 192 |
| Boardman, OR | [TransportBoardman](../Portland/Corpus/TransportBoardman/manifest.json) | 2 | 2 | 0 |
| Bonanza, OR | [TransportBonanza](../Portland/Corpus/TransportBonanza/manifest.json) | 1 | 1 | 0 |
| Brookings, OR | [CityBrookings](../Portland/Corpus/CityBrookings/manifest.json) | 1,383 | 1,383 | 28 |
| Brookings, OR | [PlansBrookings](../Portland/Corpus/PlansBrookings/manifest.json) | 90 | 90 | 255 |
| Brookings, OR | [TransportBrookings](../Portland/Corpus/TransportBrookings/manifest.json) | 1 | 1 | 1 |
| Brownsville, OR | [CityBrownsville](../Portland/Corpus/CityBrownsville/manifest.json) | 919 | 919 | 153 |
| Brownsville, OR | [PlansBrownsville](../Portland/Corpus/PlansBrownsville/manifest.json) | 4 | 4 | 9 |
| Brownsville, OR | [TransportBrownsville](../Portland/Corpus/TransportBrownsville/manifest.json) | 1 | 1 | 0 |
| Burns, OR | [CityBurns](../Portland/Corpus/CityBurns/manifest.json) | 1,075 | 1,075 | 70 |
| Burns, OR | [PlansBurns](../Portland/Corpus/PlansBurns/manifest.json) | 5 | 5 | 0 |
| Burns, OR | [TransportBurns](../Portland/Corpus/TransportBurns/manifest.json) | 3 | 3 | 1 |
| Butte Falls, OR | [LocalButteFalls](../Portland/Corpus/LocalButteFalls/manifest.json) | 62 | 62 | 12 |
| Butte Falls, OR | [TransportButteFalls](../Portland/Corpus/TransportButteFalls/manifest.json) | 1 | 1 | 0 |
| Canby, OR | [CityCanby](../Portland/Corpus/CityCanby/manifest.json) | 1,628 | 1,627 | 452 |
| Canby, OR | [PlansCanby](../Portland/Corpus/PlansCanby/manifest.json) | 15 | 15 | 4 |
| Canby, OR | [TransportCanby](../Portland/Corpus/TransportCanby/manifest.json) | 1 | 1 | 2 |
| Cannon Beach, OR | [CityCannonBeach](../Portland/Corpus/CityCannonBeach/manifest.json) | 1,332 | 1,332 | 429 |
| Cannon Beach, OR | [PlansCannonBeach](../Portland/Corpus/PlansCannonBeach/manifest.json) | 34 | 34 | 193 |
| Cannon Beach, OR | [TransportCannonBeach](../Portland/Corpus/TransportCannonBeach/manifest.json) | 1 | 1 | 0 |
| Canyon City, OR | [PlansCanyonCity](../Portland/Corpus/PlansCanyonCity/manifest.json) | 1 | 1 | 0 |
| Canyon City, OR | [TransportCanyonCity](../Portland/Corpus/TransportCanyonCity/manifest.json) | 1 | 1 | 5 |
| Canyonville, OR | [CityCanyonville](../Portland/Corpus/CityCanyonville/manifest.json) | 1,106 | 1,106 | 270 |
| Canyonville, OR | [LocalCanyonville](../Portland/Corpus/LocalCanyonville/manifest.json) | 1 | 1 | 0 |
| Canyonville, OR | [PlansCanyonville](../Portland/Corpus/PlansCanyonville/manifest.json) | 13 | 13 | 192 |
| Canyonville, OR | [TransportCanyonville](../Portland/Corpus/TransportCanyonville/manifest.json) | 1 | 1 | 0 |
| Carlton, OR | [CityCarlton](../Portland/Corpus/CityCarlton/manifest.json) | 1,299 | 1,298 | 523 |
| Carlton, OR | [PlansCarlton](../Portland/Corpus/PlansCarlton/manifest.json) | 20 | 20 | 268 |
| Carlton, OR | [TransportCarlton](../Portland/Corpus/TransportCarlton/manifest.json) | 1 | 1 | 19 |
| Cascade Locks, OR | [CityCascadeLocks](../Portland/Corpus/CityCascadeLocks/manifest.json) | 532 | 532 | 5 |
| Cascade Locks, OR | [PlansCascadeLocks](../Portland/Corpus/PlansCascadeLocks/manifest.json) | 12 | 12 | 0 |
| Cascade Locks, OR | [TransportCascadeLocks](../Portland/Corpus/TransportCascadeLocks/manifest.json) | 1 | 1 | 12 |
| Cave Junction, OR | [CityCaveJunction](../Portland/Corpus/CityCaveJunction/manifest.json) | 1,026 | 1,026 | 32 |
| Cave Junction, OR | [PlansCaveJunction](../Portland/Corpus/PlansCaveJunction/manifest.json) | 13 | 13 | 1 |
| Cave Junction, OR | [TransportCaveJunction](../Portland/Corpus/TransportCaveJunction/manifest.json) | 1 | 1 | 0 |
| Central Point, OR | [CityCentralPoint](../Portland/Corpus/CityCentralPoint/manifest.json) | 1,790 | 1,790 | 427 |
| Central Point, OR | [PlansCentralPoint](../Portland/Corpus/PlansCentralPoint/manifest.json) | 30 | 30 | 10 |
| Central Point, OR | [TransportCentralPoint](../Portland/Corpus/TransportCentralPoint/manifest.json) | 1 | 1 | 0 |
| Chiloquin, OR | [CityChiloquin](../Portland/Corpus/CityChiloquin/manifest.json) | 458 | 458 | 12 |
| Chiloquin, OR | [PlansChiloquin](../Portland/Corpus/PlansChiloquin/manifest.json) | 1 | 1 | 0 |
| Chiloquin, OR | [TransportChiloquin](../Portland/Corpus/TransportChiloquin/manifest.json) | 2 | 2 | 1 |
| Clackamas County, OR | [Clackamas](../Portland/Corpus/Clackamas/manifest.json) | 885 | 885 | 1475 |
| Clackamas County, OR | [CountyPlansClackamas](../Portland/Corpus/CountyPlansClackamas/manifest.json) | 70 | 70 | 0 |
| Clackamas County, OR | [CountyTransportClackamas](../Portland/Corpus/CountyTransportClackamas/manifest.json) | 1 | 1 | 0 |
| Clatskanie, OR | [CityClatskanie](../Portland/Corpus/CityClatskanie/manifest.json) | 725 | 725 | 472 |
| Clatskanie, OR | [PlansClatskanie](../Portland/Corpus/PlansClatskanie/manifest.json) | 14 | 14 | 6 |
| Clatskanie, OR | [TransportClatskanie](../Portland/Corpus/TransportClatskanie/manifest.json) | 1 | 1 | 1 |
| Clatsop County, OR | [CountyCodeClatsop](../Portland/Corpus/CountyCodeClatsop/manifest.json) | 566 | 566 | 25 |
| Clatsop County, OR | [CountyPlansClatsop](../Portland/Corpus/CountyPlansClatsop/manifest.json) | 44 | 44 | 1586 |
| Clatsop County, OR | [CountyTransportClatsop](../Portland/Corpus/CountyTransportClatsop/manifest.json) | 1 | 1 | 0 |
| Clean Water Services, OR | [CleanWater](../Portland/Corpus/CleanWater/manifest.json) | 1 | 1 | 2 |
| Coburg, OR | [PlansCoburg](../Portland/Corpus/PlansCoburg/manifest.json) | 13 | 13 | 2 |
| Coburg, OR | [TransportCoburg](../Portland/Corpus/TransportCoburg/manifest.json) | 1 | 1 | 1 |
| Columbia City, OR | [LocalColumbiaCity](../Portland/Corpus/LocalColumbiaCity/manifest.json) | 60 | 60 | 145 |
| Columbia City, OR | [PlansColumbiaCity](../Portland/Corpus/PlansColumbiaCity/manifest.json) | 20 | 20 | 98 |
| Columbia City, OR | [TransportColumbiaCity](../Portland/Corpus/TransportColumbiaCity/manifest.json) | 1 | 1 | 1 |
| Columbia County, OR | [CountyCodeColumbia](../Portland/Corpus/CountyCodeColumbia/manifest.json) | 7 | 7 | 29 |
| Columbia County, OR | [CountyPlansColumbia](../Portland/Corpus/CountyPlansColumbia/manifest.json) | 24 | 24 | 23 |
| Columbia County, OR | [CountyTransportColumbia](../Portland/Corpus/CountyTransportColumbia/manifest.json) | 1 | 1 | 0 |
| Condon, OR | [PlansCondon](../Portland/Corpus/PlansCondon/manifest.json) | 3 | 3 | 3 |
| Condon, OR | [TransportCondon](../Portland/Corpus/TransportCondon/manifest.json) | 1 | 1 | 16 |
| Coos Bay, OR | [CityCoosBay](../Portland/Corpus/CityCoosBay/manifest.json) | 1,412 | 1,412 | 112 |
| Coos Bay, OR | [PlansCoosBay](../Portland/Corpus/PlansCoosBay/manifest.json) | 24 | 24 | 0 |
| Coos Bay, OR | [TransportCoosBay](../Portland/Corpus/TransportCoosBay/manifest.json) | 1 | 1 | 0 |
| Coos County, OR | [CountyCodeCoos](../Portland/Corpus/CountyCodeCoos/manifest.json) | 48 | 48 | 639 |
| Coos County, OR | [CountyPlansCoos](../Portland/Corpus/CountyPlansCoos/manifest.json) | 53 | 53 | 1541 |
| Coos County, OR | [CountyTransportCoos](../Portland/Corpus/CountyTransportCoos/manifest.json) | 1 | 1 | 0 |
| Coquille, OR | [CityCoquille](../Portland/Corpus/CityCoquille/manifest.json) | 1,025 | 1,025 | 136 |
| Coquille, OR | [PlansCoquille](../Portland/Corpus/PlansCoquille/manifest.json) | 7 | 7 | 0 |
| Cornelius, OR | [Cornelius](../Portland/Corpus/Cornelius/manifest.json) | 1,237 | 1,237 | 520 |
| Cornelius, OR | [PlansCornelius](../Portland/Corpus/PlansCornelius/manifest.json) | 16 | 16 | 446 |
| Cornelius, OR | [TransportCornelius](../Portland/Corpus/TransportCornelius/manifest.json) | 1 | 1 | 1 |
| Corvallis, OR | [CityCorvallis](../Portland/Corpus/CityCorvallis/manifest.json) | 1,267 | 1,267 | 1386 |
| Corvallis, OR | [PlansCorvallis](../Portland/Corpus/PlansCorvallis/manifest.json) | 29 | 29 | 2587 |
| Corvallis, OR | [TransportCorvallis](../Portland/Corpus/TransportCorvallis/manifest.json) | 1 | 1 | 61 |
| Cottage Grove, OR | [CityCottageGrove](../Portland/Corpus/CityCottageGrove/manifest.json) | 1,308 | 1,308 | 532 |
| Cottage Grove, OR | [PlansCottageGrove](../Portland/Corpus/PlansCottageGrove/manifest.json) | 87 | 87 | 485 |
| Cottage Grove, OR | [TransportCottageGrove](../Portland/Corpus/TransportCottageGrove/manifest.json) | 1 | 1 | 0 |
| Cove, OR | [CityCove](../Portland/Corpus/CityCove/manifest.json) | 672 | 672 | 25 |
| Cove, OR | [PlansCove](../Portland/Corpus/PlansCove/manifest.json) | 1 | 1 | 4 |
| Cove, OR | [TransportCove](../Portland/Corpus/TransportCove/manifest.json) | 2 | 2 | 4 |
| Creswell, OR | [CityCreswell](../Portland/Corpus/CityCreswell/manifest.json) | 1,207 | 1,207 | 13 |
| Creswell, OR | [PlansCreswell](../Portland/Corpus/PlansCreswell/manifest.json) | 14 | 14 | 158 |
| Creswell, OR | [TransportCreswell](../Portland/Corpus/TransportCreswell/manifest.json) | 1 | 1 | 0 |
| Crook County, OR | [CountyCodeCrook](../Portland/Corpus/CountyCodeCrook/manifest.json) | 1,212 | 1,212 | 448 |
| Crook County, OR | [CountyPlansCrook](../Portland/Corpus/CountyPlansCrook/manifest.json) | 47 | 47 | 75 |
| Crook County, OR | [CountyTransportCrook](../Portland/Corpus/CountyTransportCrook/manifest.json) | 1 | 1 | 0 |
| Culver, OR | [CityCulver](../Portland/Corpus/CityCulver/manifest.json) | 583 | 583 | 42 |
| Culver, OR | [PlansCulver](../Portland/Corpus/PlansCulver/manifest.json) | 2 | 2 | 0 |
| Culver, OR | [TransportCulver](../Portland/Corpus/TransportCulver/manifest.json) | 1 | 1 | 0 |
| Curry County, OR | [CountyCodeCurry](../Portland/Corpus/CountyCodeCurry/manifest.json) | 2 | 2 | 1770 |
| Curry County, OR | [CountyPlansCurry](../Portland/Corpus/CountyPlansCurry/manifest.json) | 21 | 21 | 725 |
| Curry County, OR | [CountyTransportCurry](../Portland/Corpus/CountyTransportCurry/manifest.json) | 1 | 1 | 0 |
| Dallas, OR | [CityDallas](../Portland/Corpus/CityDallas/manifest.json) | 1,084 | 1,083 | 37 |
| Dallas, OR | [PlansDallas](../Portland/Corpus/PlansDallas/manifest.json) | 24 | 24 | 71 |
| Dallas, OR | [TransportDallas](../Portland/Corpus/TransportDallas/manifest.json) | 1 | 1 | 18 |
| Dayton, OR | [CityDayton](../Portland/Corpus/CityDayton/manifest.json) | 1,087 | 1,087 | 122 |
| Dayton, OR | [LocalDayton](../Portland/Corpus/LocalDayton/manifest.json) | 1 | 1 | 0 |
| Dayton, OR | [PlansDayton](../Portland/Corpus/PlansDayton/manifest.json) | 14 | 14 | 32 |
| Dayville, OR | [PlansDayville](../Portland/Corpus/PlansDayville/manifest.json) | 5 | 5 | 2 |
| Dayville, OR | [TransportDayville](../Portland/Corpus/TransportDayville/manifest.json) | 1 | 1 | 2 |
| Depoe Bay, OR | [CityDepoeBay](../Portland/Corpus/CityDepoeBay/manifest.json) | 665 | 665 | 8 |
| Depoe Bay, OR | [PlansDepoeBay](../Portland/Corpus/PlansDepoeBay/manifest.json) | 6 | 6 | 249 |
| Depoe Bay, OR | [TransportDepoeBay](../Portland/Corpus/TransportDepoeBay/manifest.json) | 1 | 1 | 0 |
| Deschutes County, OR | [CountyPlansDeschutes](../Portland/Corpus/CountyPlansDeschutes/manifest.json) | 99 | 99 | 3069 |
| Deschutes County, OR | [CountyTransportDeschutes](../Portland/Corpus/CountyTransportDeschutes/manifest.json) | 1 | 1 | 18 |
| Detroit, OR | [LocalDetroit](../Portland/Corpus/LocalDetroit/manifest.json) | 1 | 1 | 0 |
| Detroit, OR | [PlansDetroit](../Portland/Corpus/PlansDetroit/manifest.json) | 4 | 4 | 34 |
| Detroit, OR | [TransportDetroit](../Portland/Corpus/TransportDetroit/manifest.json) | 1 | 1 | 0 |
| Donald, OR | [LocalDonald](../Portland/Corpus/LocalDonald/manifest.json) | 5 | 5 | 638 |
| Donald, OR | [PlansDonald](../Portland/Corpus/PlansDonald/manifest.json) | 9 | 9 | 48 |
| Donald, OR | [TransportDonald](../Portland/Corpus/TransportDonald/manifest.json) | 1 | 1 | 1 |
| Douglas County, OR | [CountyPlansDouglas](../Portland/Corpus/CountyPlansDouglas/manifest.json) | 77 | 77 | 934 |
| Douglas County, OR | [CountyTransportDouglas](../Portland/Corpus/CountyTransportDouglas/manifest.json) | 1 | 1 | 7 |
| Drain, OR | [CityDrain](../Portland/Corpus/CityDrain/manifest.json) | 713 | 713 | 141 |
| Drain, OR | [PlansDrain](../Portland/Corpus/PlansDrain/manifest.json) | 2 | 2 | 0 |
| Drain, OR | [TransportDrain](../Portland/Corpus/TransportDrain/manifest.json) | 1 | 1 | 0 |
| Dufur, OR | [PlansDufur](../Portland/Corpus/PlansDufur/manifest.json) | 1 | 1 | 0 |
| Dufur, OR | [TransportDufur](../Portland/Corpus/TransportDufur/manifest.json) | 1 | 1 | 0 |
| Dundee, OR | [CityDundee](../Portland/Corpus/CityDundee/manifest.json) | 1,030 | 1,030 | 26 |
| Dundee, OR | [PlansDundee](../Portland/Corpus/PlansDundee/manifest.json) | 34 | 34 | 436 |
| Dundee, OR | [TransportDundee](../Portland/Corpus/TransportDundee/manifest.json) | 2 | 2 | 12 |
| Dunes City, OR | [LocalDunesCity](../Portland/Corpus/LocalDunesCity/manifest.json) | 3 | 3 | 260 |
| Dunes City, OR | [PlansDunesCity](../Portland/Corpus/PlansDunesCity/manifest.json) | 11 | 11 | 206 |
| Dunes City, OR | [TransportDunesCity](../Portland/Corpus/TransportDunesCity/manifest.json) | 1 | 1 | 186 |
| Durham, OR | [LocalDurham](../Portland/Corpus/LocalDurham/manifest.json) | 22 | 22 | 164 |
| Durham, OR | [PlansDurham](../Portland/Corpus/PlansDurham/manifest.json) | 14 | 14 | 7 |
| Durham, OR | [TransportDurham](../Portland/Corpus/TransportDurham/manifest.json) | 1 | 1 | 0 |
| Eagle Point, OR | [CityEaglePoint](../Portland/Corpus/CityEaglePoint/manifest.json) | 1,491 | 1,491 | 207 |
| Eagle Point, OR | [PlansEaglePoint](../Portland/Corpus/PlansEaglePoint/manifest.json) | 20 | 20 | 88 |
| Eagle Point, OR | [TransportEaglePoint](../Portland/Corpus/TransportEaglePoint/manifest.json) | 1 | 1 | 26 |
| Echo, OR | [LocalEcho](../Portland/Corpus/LocalEcho/manifest.json) | 9 | 9 | 93 |
| Echo, OR | [PlansEcho](../Portland/Corpus/PlansEcho/manifest.json) | 8 | 8 | 52 |
| Echo, OR | [TransportEcho](../Portland/Corpus/TransportEcho/manifest.json) | 1 | 1 | 1 |
| Elgin, OR | [LocalElgin](../Portland/Corpus/LocalElgin/manifest.json) | 1 | 1 | 0 |
| Elgin, OR | [PlansElgin](../Portland/Corpus/PlansElgin/manifest.json) | 6 | 6 | 8 |
| Elgin, OR | [TransportElgin](../Portland/Corpus/TransportElgin/manifest.json) | 2 | 2 | 0 |
| Elkton, OR | [LocalElkton](../Portland/Corpus/LocalElkton/manifest.json) | 1 | 1 | 138 |
| Elkton, OR | [PlansElkton](../Portland/Corpus/PlansElkton/manifest.json) | 1 | 1 | 0 |
| Elkton, OR | [TransportElkton](../Portland/Corpus/TransportElkton/manifest.json) | 1 | 1 | 0 |
| Enterprise, OR | [CityEnterprise](../Portland/Corpus/CityEnterprise/manifest.json) | 907 | 891 | 28 |
| Enterprise, OR | [PlansEnterprise](../Portland/Corpus/PlansEnterprise/manifest.json) | 7 | 7 | 31 |
| Enterprise, OR | [TransportEnterprise](../Portland/Corpus/TransportEnterprise/manifest.json) | 2 | 2 | 1 |
| Estacada, OR | [CityEstacada](../Portland/Corpus/CityEstacada/manifest.json) | 988 | 988 | 480 |
| Estacada, OR | [LocalEstacada](../Portland/Corpus/LocalEstacada/manifest.json) | 4 | 4 | 10 |
| Estacada, OR | [PlansEstacada](../Portland/Corpus/PlansEstacada/manifest.json) | 37 | 37 | 5 |
| Estacada, OR | [TransportEstacada](../Portland/Corpus/TransportEstacada/manifest.json) | 1 | 1 | 0 |
| Eugene, OR | [CityEugene](../Portland/Corpus/CityEugene/manifest.json) | 1,652 | 1,652 | 111 |
| Eugene, OR | [PlansEugene](../Portland/Corpus/PlansEugene/manifest.json) | 60 | 60 | 0 |
| Fairview, OR | [Fairview](../Portland/Corpus/Fairview/manifest.json) | 1,522 | 1,522 | 29 |
| Fairview, OR | [PlansFairview](../Portland/Corpus/PlansFairview/manifest.json) | 27 | 27 | 29 |
| Fairview, OR | [TransportFairview](../Portland/Corpus/TransportFairview/manifest.json) | 2 | 2 | 2 |
| Falls City, OR | [CityFallsCity](../Portland/Corpus/CityFallsCity/manifest.json) | 563 | 563 | 180 |
| Falls City, OR | [LocalFallsCity](../Portland/Corpus/LocalFallsCity/manifest.json) | 1 | 1 | 136 |
| Falls City, OR | [PlansFallsCity](../Portland/Corpus/PlansFallsCity/manifest.json) | 4 | 4 | 151 |
| Falls City, OR | [TransportFallsCity](../Portland/Corpus/TransportFallsCity/manifest.json) | 1 | 1 | 0 |
| Florence, OR | [CityFlorence](../Portland/Corpus/CityFlorence/manifest.json) | 1,465 | 1,455 | 42 |
| Florence, OR | [LocalFlorence](../Portland/Corpus/LocalFlorence/manifest.json) | 2 | 2 | 22 |
| Florence, OR | [PlansFlorence](../Portland/Corpus/PlansFlorence/manifest.json) | 35 | 35 | 31 |
| Florence, OR | [TransportFlorence](../Portland/Corpus/TransportFlorence/manifest.json) | 1 | 1 | 1 |
| Forest Grove, OR | [ForestGrove](../Portland/Corpus/ForestGrove/manifest.json) | 797 | 797 | 42 |
| Forest Grove, OR | [PlansForestGrove](../Portland/Corpus/PlansForestGrove/manifest.json) | 14 | 14 | 0 |
| Forest Grove, OR | [TransportForestGrove](../Portland/Corpus/TransportForestGrove/manifest.json) | 1 | 1 | 1 |
| Fossil, OR | [LocalFossil](../Portland/Corpus/LocalFossil/manifest.json) | 6 | 6 | 17 |
| Fossil, OR | [PlansFossil](../Portland/Corpus/PlansFossil/manifest.json) | 4 | 4 | 0 |
| Fossil, OR | [TransportFossil](../Portland/Corpus/TransportFossil/manifest.json) | 1 | 1 | 0 |
| Garibaldi, OR | [CityGaribaldi](../Portland/Corpus/CityGaribaldi/manifest.json) | 1,146 | 1,146 | 30 |
| Garibaldi, OR | [LocalGaribaldi](../Portland/Corpus/LocalGaribaldi/manifest.json) | 20 | 20 | 0 |
| Garibaldi, OR | [PlansGaribaldi](../Portland/Corpus/PlansGaribaldi/manifest.json) | 6 | 6 | 92 |
| Garibaldi, OR | [TransportGaribaldi](../Portland/Corpus/TransportGaribaldi/manifest.json) | 1 | 1 | 1 |
| Gaston, OR | [LocalGaston](../Portland/Corpus/LocalGaston/manifest.json) | 8 | 8 | 38 |
| Gaston, OR | [PlansGaston](../Portland/Corpus/PlansGaston/manifest.json) | 7 | 7 | 54 |
| Gaston, OR | [TransportGaston](../Portland/Corpus/TransportGaston/manifest.json) | 1 | 1 | 0 |
| Gates, OR | [LocalGates](../Portland/Corpus/LocalGates/manifest.json) | 2 | 2 | 1224 |
| Gates, OR | [PlansGates](../Portland/Corpus/PlansGates/manifest.json) | 2 | 2 | 11 |
| Gates, OR | [TransportGates](../Portland/Corpus/TransportGates/manifest.json) | 1 | 1 | 0 |
| Gearhart, OR | [PlansGearhart](../Portland/Corpus/PlansGearhart/manifest.json) | 5 | 5 | 13 |
| Gearhart, OR | [TransportGearhart](../Portland/Corpus/TransportGearhart/manifest.json) | 1 | 1 | 0 |
| Gervais, OR | [CityGervais](../Portland/Corpus/CityGervais/manifest.json) | 758 | 758 | 120 |
| Gervais, OR | [PlansGervais](../Portland/Corpus/PlansGervais/manifest.json) | 5 | 5 | 3 |
| Gervais, OR | [TransportGervais](../Portland/Corpus/TransportGervais/manifest.json) | 1 | 1 | 0 |
| Gilliam County, OR | [CountyCodeGilliam](../Portland/Corpus/CountyCodeGilliam/manifest.json) | 1 | 1 | 21 |
| Gilliam County, OR | [CountyPlansGilliam](../Portland/Corpus/CountyPlansGilliam/manifest.json) | 8 | 8 | 37 |
| Gilliam County, OR | [CountyTransportGilliam](../Portland/Corpus/CountyTransportGilliam/manifest.json) | 2 | 2 | 8 |
| Gilliam County, OR | [LocalGilliamCounty](../Portland/Corpus/LocalGilliamCounty/manifest.json) | 1 | 1 | 188 |
| Gladstone, OR | [Gladstone](../Portland/Corpus/Gladstone/manifest.json) | 80 | 80 | 780 |
| Gladstone, OR | [PlansGladstone](../Portland/Corpus/PlansGladstone/manifest.json) | 15 | 15 | 32 |
| Gladstone, OR | [TransportGladstone](../Portland/Corpus/TransportGladstone/manifest.json) | 1 | 1 | 0 |
| Glendale, OR | [CityGlendale](../Portland/Corpus/CityGlendale/manifest.json) | 535 | 535 | 3 |
| Glendale, OR | [PlansGlendale](../Portland/Corpus/PlansGlendale/manifest.json) | 6 | 6 | 235 |
| Glendale, OR | [TransportGlendale](../Portland/Corpus/TransportGlendale/manifest.json) | 1 | 1 | 0 |
| Gold Beach, OR | [LocalGoldBeach](../Portland/Corpus/LocalGoldBeach/manifest.json) | 3 | 3 | 98 |
| Gold Beach, OR | [PlansGoldBeach](../Portland/Corpus/PlansGoldBeach/manifest.json) | 5 | 5 | 1 |
| Gold Hill, OR | [LocalGoldHill](../Portland/Corpus/LocalGoldHill/manifest.json) | 126 | 126 | 272 |
| Gold Hill, OR | [PlansGoldHill](../Portland/Corpus/PlansGoldHill/manifest.json) | 2 | 2 | 0 |
| Gold Hill, OR | [TransportGoldHill](../Portland/Corpus/TransportGoldHill/manifest.json) | 1 | 1 | 0 |
| Grant County, OR | [CountyCodeGrant](../Portland/Corpus/CountyCodeGrant/manifest.json) | 31 | 27 | 290 |
| Grant County, OR | [CountyPlansGrant](../Portland/Corpus/CountyPlansGrant/manifest.json) | 5 | 5 | 200 |
| Grant County, OR | [CountyTransportGrant](../Portland/Corpus/CountyTransportGrant/manifest.json) | 1 | 1 | 1 |
| Grants Pass, OR | [PlansGrantsPass](../Portland/Corpus/PlansGrantsPass/manifest.json) | 57 | 57 | 495 |
| Grass Valley, OR | [PlansGrassValley](../Portland/Corpus/PlansGrassValley/manifest.json) | 4 | 4 | 3 |
| Grass Valley, OR | [TransportGrassValley](../Portland/Corpus/TransportGrassValley/manifest.json) | 1 | 1 | 0 |
| Greenhorn, OR | [LocalGreenhorn](../Portland/Corpus/LocalGreenhorn/manifest.json) | 1 | 1 | 0 |
| Greenhorn, OR | [TransportGreenhorn](../Portland/Corpus/TransportGreenhorn/manifest.json) | 1 | 1 | 1 |
| Gresham, OR | [Gresham](../Portland/Corpus/Gresham/manifest.json) | 12 | 12 | 47 |
| Gresham, OR | [PlansGresham](../Portland/Corpus/PlansGresham/manifest.json) | 70 | 70 | 143 |
| Gresham, OR | [TransportGresham](../Portland/Corpus/TransportGresham/manifest.json) | 1 | 1 | 10 |
| Haines, OR | [LocalHaines](../Portland/Corpus/LocalHaines/manifest.json) | 2 | 2 | 1 |
| Haines, OR | [PlansHaines](../Portland/Corpus/PlansHaines/manifest.json) | 2 | 2 | 15 |
| Haines, OR | [TransportHaines](../Portland/Corpus/TransportHaines/manifest.json) | 1 | 1 | 5 |
| Halfway, OR | [CityHalfway](../Portland/Corpus/CityHalfway/manifest.json) | 5 | 5 | 15 |
| Halfway, OR | [LocalHalfway](../Portland/Corpus/LocalHalfway/manifest.json) | 4 | 4 | 70 |
| Halfway, OR | [PlansHalfway](../Portland/Corpus/PlansHalfway/manifest.json) | 7 | 7 | 11 |
| Halfway, OR | [TransportHalfway](../Portland/Corpus/TransportHalfway/manifest.json) | 1 | 1 | 3 |
| Halsey, OR | [CityHalsey](../Portland/Corpus/CityHalsey/manifest.json) | 842 | 842 | 94 |
| Halsey, OR | [LocalHalsey](../Portland/Corpus/LocalHalsey/manifest.json) | 1 | 1 | 2 |
| Halsey, OR | [PlansHalsey](../Portland/Corpus/PlansHalsey/manifest.json) | 3 | 3 | 0 |
| Halsey, OR | [TransportHalsey](../Portland/Corpus/TransportHalsey/manifest.json) | 1 | 1 | 0 |
| Happy Valley, OR | [HappyValley](../Portland/Corpus/HappyValley/manifest.json) | 949 | 949 | 192 |
| Happy Valley, OR | [PlansHappyValley](../Portland/Corpus/PlansHappyValley/manifest.json) | 103 | 103 | 152 |
| Happy Valley, OR | [TransportHappyValley](../Portland/Corpus/TransportHappyValley/manifest.json) | 1 | 1 | 1 |
| Harney County, OR | [CountyPlansHarney](../Portland/Corpus/CountyPlansHarney/manifest.json) | 13 | 13 | 902 |
| Harney County, OR | [CountyTransportHarney](../Portland/Corpus/CountyTransportHarney/manifest.json) | 1 | 1 | 0 |
| Harrisburg, OR | [CityHarrisburg](../Portland/Corpus/CityHarrisburg/manifest.json) | 977 | 977 | 140 |
| Harrisburg, OR | [PlansHarrisburg](../Portland/Corpus/PlansHarrisburg/manifest.json) | 12 | 12 | 601 |
| Harrisburg, OR | [TransportHarrisburg](../Portland/Corpus/TransportHarrisburg/manifest.json) | 1 | 1 | 0 |
| Helix, OR | [PlansHelix](../Portland/Corpus/PlansHelix/manifest.json) | 2 | 2 | 0 |
| Helix, OR | [TransportHelix](../Portland/Corpus/TransportHelix/manifest.json) | 1 | 1 | 0 |
| Heppner, OR | [CityHeppner](../Portland/Corpus/CityHeppner/manifest.json) | 588 | 588 | 70 |
| Heppner, OR | [PlansHeppner](../Portland/Corpus/PlansHeppner/manifest.json) | 3 | 3 | 0 |
| Heppner, OR | [TransportHeppner](../Portland/Corpus/TransportHeppner/manifest.json) | 1 | 1 | 0 |
| Hermiston, OR | [CityHermiston](../Portland/Corpus/CityHermiston/manifest.json) | 1,292 | 1,292 | 8 |
| Hermiston, OR | [PlansHermiston](../Portland/Corpus/PlansHermiston/manifest.json) | 24 | 24 | 0 |
| Hermiston, OR | [TransportHermiston](../Portland/Corpus/TransportHermiston/manifest.json) | 2 | 2 | 2 |
| Hillsboro, OR | [Hillsboro](../Portland/Corpus/Hillsboro/manifest.json) | 1,008 | 1,008 | 2228 |
| Hillsboro, OR | [PlansHillsboro](../Portland/Corpus/PlansHillsboro/manifest.json) | 98 | 98 | 5 |
| Hillsboro, OR | [TransportHillsboro](../Portland/Corpus/TransportHillsboro/manifest.json) | 2 | 2 | 3 |
| Hines, OR | [CityHines](../Portland/Corpus/CityHines/manifest.json) | 814 | 813 | 73 |
| Hines, OR | [PlansHines](../Portland/Corpus/PlansHines/manifest.json) | 7 | 7 | 16 |
| Hines, OR | [TransportHines](../Portland/Corpus/TransportHines/manifest.json) | 1 | 1 | 5 |
| Hood River County, OR | [CountyCodeHoodRiver](../Portland/Corpus/CountyCodeHoodRiver/manifest.json) | 88 | 80 | 310 |
| Hood River County, OR | [CountyPlansHoodRiver](../Portland/Corpus/CountyPlansHoodRiver/manifest.json) | 18 | 18 | 776 |
| Hood River County, OR | [CountyTransportHoodRiver](../Portland/Corpus/CountyTransportHoodRiver/manifest.json) | 4 | 4 | 6 |
| Hood River, OR | [LocalHoodRiver](../Portland/Corpus/LocalHoodRiver/manifest.json) | 1 | 1 | 2 |
| Hood River, OR | [PlansHoodRiver](../Portland/Corpus/PlansHoodRiver/manifest.json) | 55 | 55 | 44 |
| Hood River, OR | [TransportHoodRiver](../Portland/Corpus/TransportHoodRiver/manifest.json) | 1 | 1 | 2 |
| Hubbard, OR | [CityHubbard](../Portland/Corpus/CityHubbard/manifest.json) | 929 | 929 | 14 |
| Hubbard, OR | [PlansHubbard](../Portland/Corpus/PlansHubbard/manifest.json) | 14 | 14 | 274 |
| Hubbard, OR | [TransportHubbard](../Portland/Corpus/TransportHubbard/manifest.json) | 1 | 1 | 14 |
| Huntington, OR | [PlansHuntington](../Portland/Corpus/PlansHuntington/manifest.json) | 1 | 1 | 9 |
| Idanha, OR | [LocalIdanha](../Portland/Corpus/LocalIdanha/manifest.json) | 2 | 2 | 371 |
| Idanha, OR | [PlansIdanha](../Portland/Corpus/PlansIdanha/manifest.json) | 3 | 3 | 21 |
| Idanha, OR | [TransportIdanha](../Portland/Corpus/TransportIdanha/manifest.json) | 2 | 2 | 12 |
| Imbler, OR | [PlansImbler](../Portland/Corpus/PlansImbler/manifest.json) | 3 | 3 | 3 |
| Imbler, OR | [TransportImbler](../Portland/Corpus/TransportImbler/manifest.json) | 2 | 2 | 0 |
| Independence, OR | [CityIndependence](../Portland/Corpus/CityIndependence/manifest.json) | 1,432 | 1,432 | 1837 |
| Independence, OR | [LocalIndependence](../Portland/Corpus/LocalIndependence/manifest.json) | 33 | 33 | 303 |
| Independence, OR | [PlansIndependence](../Portland/Corpus/PlansIndependence/manifest.json) | 14 | 14 | 159 |
| Independence, OR | [TransportIndependence](../Portland/Corpus/TransportIndependence/manifest.json) | 1 | 1 | 42 |
| Ione, OR | [LocalIone](../Portland/Corpus/LocalIone/manifest.json) | 1 | 1 | 26 |
| Ione, OR | [PlansIone](../Portland/Corpus/PlansIone/manifest.json) | 3 | 3 | 7 |
| Ione, OR | [TransportIone](../Portland/Corpus/TransportIone/manifest.json) | 1 | 1 | 7 |
| Irrigon, OR | [CityIrrigon](../Portland/Corpus/CityIrrigon/manifest.json) | 10 | 10 | 141 |
| Irrigon, OR | [LocalIrrigon](../Portland/Corpus/LocalIrrigon/manifest.json) | 182 | 182 | 93 |
| Irrigon, OR | [PlansIrrigon](../Portland/Corpus/PlansIrrigon/manifest.json) | 8 | 8 | 3 |
| Irrigon, OR | [TransportIrrigon](../Portland/Corpus/TransportIrrigon/manifest.json) | 1 | 1 | 0 |
| Island City, OR | [LocalIslandCity](../Portland/Corpus/LocalIslandCity/manifest.json) | 3 | 3 | 12 |
| Island City, OR | [PlansIslandCity](../Portland/Corpus/PlansIslandCity/manifest.json) | 3 | 3 | 2 |
| Island City, OR | [TransportIslandCity](../Portland/Corpus/TransportIslandCity/manifest.json) | 1 | 1 | 47 |
| Jackson County, OR | [CountyCodeJackson](../Portland/Corpus/CountyCodeJackson/manifest.json) | 4 | 4 | 94 |
| Jackson County, OR | [CountyPlansJackson](../Portland/Corpus/CountyPlansJackson/manifest.json) | 60 | 60 | 474 |
| Jackson County, OR | [CountyTransportJackson](../Portland/Corpus/CountyTransportJackson/manifest.json) | 1 | 1 | 0 |
| Jacksonville, OR | [CityJacksonville](../Portland/Corpus/CityJacksonville/manifest.json) | 667 | 664 | 725 |
| Jacksonville, OR | [PlansJacksonville](../Portland/Corpus/PlansJacksonville/manifest.json) | 12 | 12 | 78 |
| Jacksonville, OR | [TransportJacksonville](../Portland/Corpus/TransportJacksonville/manifest.json) | 1 | 1 | 6 |
| Jefferson County, OR | [CountyCodeJefferson](../Portland/Corpus/CountyCodeJefferson/manifest.json) | 807 | 807 | 900 |
| Jefferson County, OR | [CountyPlansJefferson](../Portland/Corpus/CountyPlansJefferson/manifest.json) | 36 | 36 | 1 |
| Jefferson County, OR | [CountyTransportJefferson](../Portland/Corpus/CountyTransportJefferson/manifest.json) | 1 | 1 | 0 |
| Jefferson, OR | [CityJefferson](../Portland/Corpus/CityJefferson/manifest.json) | 1,125 | 1,125 | 236 |
| Jefferson, OR | [PlansJefferson](../Portland/Corpus/PlansJefferson/manifest.json) | 9 | 9 | 244 |
| Jefferson, OR | [TransportJefferson](../Portland/Corpus/TransportJefferson/manifest.json) | 1 | 1 | 3 |
| John Day, OR | [CityJohnDay](../Portland/Corpus/CityJohnDay/manifest.json) | 535 | 535 | 126 |
| John Day, OR | [PlansJohnDay](../Portland/Corpus/PlansJohnDay/manifest.json) | 5 | 5 | 1 |
| John Day, OR | [TransportJohnDay](../Portland/Corpus/TransportJohnDay/manifest.json) | 2 | 2 | 5 |
| Johnson City, OR | [TransportJohnsonCity](../Portland/Corpus/TransportJohnsonCity/manifest.json) | 1 | 1 | 2 |
| Jordan Valley, OR | [LocalJordanValley](../Portland/Corpus/LocalJordanValley/manifest.json) | 5 | 5 | 7 |
| Jordan Valley, OR | [PlansJordanValley](../Portland/Corpus/PlansJordanValley/manifest.json) | 2 | 2 | 19 |
| Jordan Valley, OR | [TransportJordanValley](../Portland/Corpus/TransportJordanValley/manifest.json) | 1 | 1 | 1 |
| Joseph, OR | [CityJoseph](../Portland/Corpus/CityJoseph/manifest.json) | 754 | 754 | 22 |
| Joseph, OR | [PlansJoseph](../Portland/Corpus/PlansJoseph/manifest.json) | 5 | 5 | 0 |
| Joseph, OR | [TransportJoseph](../Portland/Corpus/TransportJoseph/manifest.json) | 2 | 2 | 124 |
| Josephine County, OR | [CountyCodeJosephine](../Portland/Corpus/CountyCodeJosephine/manifest.json) | 1,033 | 1,033 | 668 |
| Josephine County, OR | [CountyPlansJosephine](../Portland/Corpus/CountyPlansJosephine/manifest.json) | 26 | 26 | 677 |
| Josephine County, OR | [CountyTransportJosephine](../Portland/Corpus/CountyTransportJosephine/manifest.json) | 1 | 1 | 16 |
| Junction City, OR | [CityJunctionCity](../Portland/Corpus/CityJunctionCity/manifest.json) | 1,331 | 1,331 | 88 |
| Junction City, OR | [PlansJunctionCity](../Portland/Corpus/PlansJunctionCity/manifest.json) | 16 | 16 | 2 |
| Junction City, OR | [TransportJunctionCity](../Portland/Corpus/TransportJunctionCity/manifest.json) | 1 | 1 | 0 |
| Keizer, OR | [CityKeizer](../Portland/Corpus/CityKeizer/manifest.json) | 1,564 | 1,564 | 391 |
| Keizer, OR | [PlansKeizer](../Portland/Corpus/PlansKeizer/manifest.json) | 40 | 40 | 317 |
| Keizer, OR | [TransportKeizer](../Portland/Corpus/TransportKeizer/manifest.json) | 1 | 1 | 0 |
| King City, OR | [CityKingCity](../Portland/Corpus/CityKingCity/manifest.json) | 1,146 | 1,144 | 119 |
| King City, OR | [LocalKingCity](../Portland/Corpus/LocalKingCity/manifest.json) | 2 | 2 | 0 |
| King City, OR | [PlansKingCity](../Portland/Corpus/PlansKingCity/manifest.json) | 3 | 3 | 0 |
| King City, OR | [TransportKingCity](../Portland/Corpus/TransportKingCity/manifest.json) | 1 | 1 | 1 |
| Klamath County, OR | [CountyCodeKlamath](../Portland/Corpus/CountyCodeKlamath/manifest.json) | 1 | 1 | 15 |
| Klamath County, OR | [CountyPlansKlamath](../Portland/Corpus/CountyPlansKlamath/manifest.json) | 64 | 64 | 270 |
| Klamath County, OR | [CountyTransportKlamath](../Portland/Corpus/CountyTransportKlamath/manifest.json) | 1 | 1 | 0 |
| Klamath Falls, OR | [CityKlamathFalls](../Portland/Corpus/CityKlamathFalls/manifest.json) | 1,474 | 1,474 | 155 |
| Klamath Falls, OR | [PlansKlamathFalls](../Portland/Corpus/PlansKlamathFalls/manifest.json) | 64 | 64 | 52 |
| Klamath Falls, OR | [TransportKlamathFalls](../Portland/Corpus/TransportKlamathFalls/manifest.json) | 2 | 2 | 30 |
| La Grande, OR | [CityLaGrande](../Portland/Corpus/CityLaGrande/manifest.json) | 1,253 | 1,253 | 808 |
| La Grande, OR | [PlansLaGrande](../Portland/Corpus/PlansLaGrande/manifest.json) | 18 | 18 | 1005 |
| La Grande, OR | [TransportLaGrande](../Portland/Corpus/TransportLaGrande/manifest.json) | 2 | 2 | 37 |
| La Pine, OR | [CityLaPine](../Portland/Corpus/CityLaPine/manifest.json) | 1,486 | 1,486 | 134 |
| La Pine, OR | [PlansLaPine](../Portland/Corpus/PlansLaPine/manifest.json) | 1 | 1 | 0 |
| La Pine, OR | [TransportLaPine](../Portland/Corpus/TransportLaPine/manifest.json) | 1 | 1 | 0 |
| Lafayette, OR | [LocalLafayette](../Portland/Corpus/LocalLafayette/manifest.json) | 274 | 273 | 722 |
| Lafayette, OR | [PlansLafayette](../Portland/Corpus/PlansLafayette/manifest.json) | 12 | 12 | 365 |
| Lafayette, OR | [TransportLafayette](../Portland/Corpus/TransportLafayette/manifest.json) | 1 | 1 | 12 |
| Lake County, OR | [CountyCodeLake](../Portland/Corpus/CountyCodeLake/manifest.json) | 5 | 5 | 76 |
| Lake County, OR | [CountyPlansLake](../Portland/Corpus/CountyPlansLake/manifest.json) | 7 | 7 | 288 |
| Lake County, OR | [CountyTransportLake](../Portland/Corpus/CountyTransportLake/manifest.json) | 1 | 1 | 0 |
| Lake Oswego, OR | [LakeOswego](../Portland/Corpus/LakeOswego/manifest.json) | 1,469 | 1,468 | 1222 |
| Lake Oswego, OR | [PlansLakeOswego](../Portland/Corpus/PlansLakeOswego/manifest.json) | 52 | 52 | 17 |
| Lake Oswego, OR | [TransportLakeOswego](../Portland/Corpus/TransportLakeOswego/manifest.json) | 1 | 1 | 0 |
| Lakeside, OR | [CityLakeside](../Portland/Corpus/CityLakeside/manifest.json) | 1,006 | 1,006 | 100 |
| Lakeside, OR | [PlansLakeside](../Portland/Corpus/PlansLakeside/manifest.json) | 5 | 5 | 1 |
| Lakeside, OR | [TransportLakeside](../Portland/Corpus/TransportLakeside/manifest.json) | 1 | 1 | 0 |
| Lakeview, OR | [LocalLakeview](../Portland/Corpus/LocalLakeview/manifest.json) | 1 | 1 | 229 |
| Lakeview, OR | [PlansLakeview](../Portland/Corpus/PlansLakeview/manifest.json) | 3 | 3 | 3 |
| Lakeview, OR | [TransportLakeview](../Portland/Corpus/TransportLakeview/manifest.json) | 1 | 1 | 8 |
| Lane County, OR | [CountyCodeLane](../Portland/Corpus/CountyCodeLane/manifest.json) | 58 | 58 | 3435 |
| Lane County, OR | [CountyPlansLane](../Portland/Corpus/CountyPlansLane/manifest.json) | 84 | 84 | 11 |
| Lane County, OR | [CountyTransportLane](../Portland/Corpus/CountyTransportLane/manifest.json) | 1 | 1 | 2 |
| Lebanon, OR | [CityLebanon](../Portland/Corpus/CityLebanon/manifest.json) | 1,554 | 1,553 | 753 |
| Lebanon, OR | [PlansLebanon](../Portland/Corpus/PlansLebanon/manifest.json) | 32 | 32 | 351 |
| Lebanon, OR | [TransportLebanon](../Portland/Corpus/TransportLebanon/manifest.json) | 1 | 1 | 9 |
| Lexington, OR | [PlansLexington](../Portland/Corpus/PlansLexington/manifest.json) | 4 | 4 | 5 |
| Lexington, OR | [TransportLexington](../Portland/Corpus/TransportLexington/manifest.json) | 1 | 1 | 0 |
| Lincoln City, OR | [CityLincolnCity](../Portland/Corpus/CityLincolnCity/manifest.json) | 1,759 | 1,759 | 509 |
| Lincoln City, OR | [PlansLincolnCity](../Portland/Corpus/PlansLincolnCity/manifest.json) | 54 | 54 | 1 |
| Lincoln City, OR | [TransportLincolnCity](../Portland/Corpus/TransportLincolnCity/manifest.json) | 2 | 2 | 19 |
| Lincoln County, OR | [CountyCodeLincoln](../Portland/Corpus/CountyCodeLincoln/manifest.json) | 41 | 41 | 352 |
| Lincoln County, OR | [CountyPlansLincoln](../Portland/Corpus/CountyPlansLincoln/manifest.json) | 12 | 12 | 58 |
| Lincoln County, OR | [CountyTransportLincoln](../Portland/Corpus/CountyTransportLincoln/manifest.json) | 1 | 1 | 24 |
| Linn County, OR | [CountyCodeLinn](../Portland/Corpus/CountyCodeLinn/manifest.json) | 32 | 32 | 26 |
| Linn County, OR | [CountyPlansLinn](../Portland/Corpus/CountyPlansLinn/manifest.json) | 39 | 39 | 20 |
| Linn County, OR | [CountyTransportLinn](../Portland/Corpus/CountyTransportLinn/manifest.json) | 1 | 1 | 1 |
| Long Creek, OR | [PlansLongCreek](../Portland/Corpus/PlansLongCreek/manifest.json) | 1 | 1 | 0 |
| Long Creek, OR | [TransportLongCreek](../Portland/Corpus/TransportLongCreek/manifest.json) | 1 | 1 | 2 |
| Lostine, OR | [LocalLostine](../Portland/Corpus/LocalLostine/manifest.json) | 2 | 2 | 250 |
| Lostine, OR | [PlansLostine](../Portland/Corpus/PlansLostine/manifest.json) | 1 | 1 | 1 |
| Lostine, OR | [TransportLostine](../Portland/Corpus/TransportLostine/manifest.json) | 1 | 1 | 0 |
| Lowell, OR | [CityLowell](../Portland/Corpus/CityLowell/manifest.json) | 801 | 800 | 13 |
| Lowell, OR | [PlansLowell](../Portland/Corpus/PlansLowell/manifest.json) | 2 | 2 | 235 |
| Lowell, OR | [TransportLowell](../Portland/Corpus/TransportLowell/manifest.json) | 1 | 1 | 86 |
| Lyons, OR | [CityLyons](../Portland/Corpus/CityLyons/manifest.json) | 598 | 598 | 180 |
| Lyons, OR | [LocalLyons](../Portland/Corpus/LocalLyons/manifest.json) | 3 | 3 | 28 |
| Lyons, OR | [PlansLyons](../Portland/Corpus/PlansLyons/manifest.json) | 2 | 2 | 0 |
| Lyons, OR | [TransportLyons](../Portland/Corpus/TransportLyons/manifest.json) | 1 | 1 | 0 |
| Madras, OR | [CityMadras](../Portland/Corpus/CityMadras/manifest.json) | 3 | 2 | 8 |
| Madras, OR | [PlansMadras](../Portland/Corpus/PlansMadras/manifest.json) | 38 | 38 | 30 |
| Madras, OR | [TransportMadras](../Portland/Corpus/TransportMadras/manifest.json) | 1 | 1 | 0 |
| Malheur County, OR | [CountyCodeMalheur](../Portland/Corpus/CountyCodeMalheur/manifest.json) | 668 | 668 | 79 |
| Malheur County, OR | [CountyPlansMalheur](../Portland/Corpus/CountyPlansMalheur/manifest.json) | 19 | 19 | 16 |
| Malheur County, OR | [CountyTransportMalheur](../Portland/Corpus/CountyTransportMalheur/manifest.json) | 1 | 1 | 1 |
| Malin, OR | [PlansMalin](../Portland/Corpus/PlansMalin/manifest.json) | 7 | 7 | 0 |
| Malin, OR | [TransportMalin](../Portland/Corpus/TransportMalin/manifest.json) | 1 | 1 | 0 |
| Manzanita, OR | [LocalManzanita](../Portland/Corpus/LocalManzanita/manifest.json) | 17 | 17 | 49 |
| Manzanita, OR | [PlansManzanita](../Portland/Corpus/PlansManzanita/manifest.json) | 8 | 8 | 384 |
| Manzanita, OR | [TransportManzanita](../Portland/Corpus/TransportManzanita/manifest.json) | 1 | 1 | 12 |
| Marion County, OR | [CountyCodeMarion](../Portland/Corpus/CountyCodeMarion/manifest.json) | 12 | 12 | 254 |
| Marion County, OR | [CountyPlansMarion](../Portland/Corpus/CountyPlansMarion/manifest.json) | 56 | 56 | 1424 |
| Marion County, OR | [CountyTransportMarion](../Portland/Corpus/CountyTransportMarion/manifest.json) | 1 | 1 | 5 |
| Maupin, OR | [LocalMaupin](../Portland/Corpus/LocalMaupin/manifest.json) | 1 | 1 | 15 |
| Maupin, OR | [PlansMaupin](../Portland/Corpus/PlansMaupin/manifest.json) | 8 | 8 | 0 |
| Maupin, OR | [TransportMaupin](../Portland/Corpus/TransportMaupin/manifest.json) | 1 | 1 | 2 |
| Maywood Park, OR | [LocalMaywoodPark](../Portland/Corpus/LocalMaywoodPark/manifest.json) | 1 | 1 | 0 |
| Maywood Park, OR | [TransportMaywoodPark](../Portland/Corpus/TransportMaywoodPark/manifest.json) | 1 | 1 | 0 |
| McMinnville, OR | [PlansMcMinnville](../Portland/Corpus/PlansMcMinnville/manifest.json) | 34 | 34 | 86 |
| McMinnville, OR | [TransportMcMinnville](../Portland/Corpus/TransportMcMinnville/manifest.json) | 1 | 1 | 1 |
| Medford, OR | [CityMedford](../Portland/Corpus/CityMedford/manifest.json) | 1,823 | 1,818 | 40 |
| Medford, OR | [PlansMedford](../Portland/Corpus/PlansMedford/manifest.json) | 158 | 158 | 3 |
| Medford, OR | [TransportMedford](../Portland/Corpus/TransportMedford/manifest.json) | 1 | 1 | 0 |
| Merrill, OR | [LocalMerrill](../Portland/Corpus/LocalMerrill/manifest.json) | 30 | 30 | 565 |
| Merrill, OR | [PlansMerrill](../Portland/Corpus/PlansMerrill/manifest.json) | 1 | 1 | 0 |
| Merrill, OR | [TransportMerrill](../Portland/Corpus/TransportMerrill/manifest.json) | 1 | 1 | 0 |
| Metolius, OR | [PlansMetolius](../Portland/Corpus/PlansMetolius/manifest.json) | 3 | 3 | 150 |
| Metolius, OR | [TransportMetolius](../Portland/Corpus/TransportMetolius/manifest.json) | 1 | 1 | 0 |
| Metro, OR | [MetroRegional](../Portland/Corpus/MetroRegional/manifest.json) | 5 | 5 | 6 |
| Mill City, OR | [CityMillCity](../Portland/Corpus/CityMillCity/manifest.json) | 947 | 947 | 263 |
| Mill City, OR | [PlansMillCity](../Portland/Corpus/PlansMillCity/manifest.json) | 17 | 17 | 0 |
| Mill City, OR | [TransportMillCity](../Portland/Corpus/TransportMillCity/manifest.json) | 1 | 1 | 0 |
| Millersburg, OR | [CityMillersburg](../Portland/Corpus/CityMillersburg/manifest.json) | 876 | 876 | 163 |
| Millersburg, OR | [PlansMillersburg](../Portland/Corpus/PlansMillersburg/manifest.json) | 4 | 4 | 115 |
| Millersburg, OR | [TransportMillersburg](../Portland/Corpus/TransportMillersburg/manifest.json) | 2 | 2 | 2 |
| Milton-Freewater, OR | [CityMiltonFreewater](../Portland/Corpus/CityMiltonFreewater/manifest.json) | 912 | 912 | 32 |
| Milton-Freewater, OR | [PlansMiltonFreewater](../Portland/Corpus/PlansMiltonFreewater/manifest.json) | 13 | 13 | 5 |
| Milton-Freewater, OR | [TransportMiltonFreewater](../Portland/Corpus/TransportMiltonFreewater/manifest.json) | 1 | 1 | 0 |
| Milwaukie, OR | [LocalMilwaukie](../Portland/Corpus/LocalMilwaukie/manifest.json) | 4 | 4 | 39 |
| Milwaukie, OR | [Milwaukie](../Portland/Corpus/Milwaukie/manifest.json) | 1,866 | 1,866 | 160 |
| Milwaukie, OR | [PlansMilwaukie](../Portland/Corpus/PlansMilwaukie/manifest.json) | 36 | 36 | 31 |
| Milwaukie, OR | [TransportMilwaukie](../Portland/Corpus/TransportMilwaukie/manifest.json) | 1 | 1 | 1 |
| Mitchell, OR | [TransportMitchell](../Portland/Corpus/TransportMitchell/manifest.json) | 1 | 1 | 0 |
| Molalla, OR | [CityMolalla](../Portland/Corpus/CityMolalla/manifest.json) | 1,187 | 1,187 | 186 |
| Molalla, OR | [LocalMolalla](../Portland/Corpus/LocalMolalla/manifest.json) | 1 | 1 | 1 |
| Molalla, OR | [PlansMolalla](../Portland/Corpus/PlansMolalla/manifest.json) | 11 | 11 | 8 |
| Molalla, OR | [TransportMolalla](../Portland/Corpus/TransportMolalla/manifest.json) | 1 | 1 | 0 |
| Monmouth, OR | [CityMonmouth](../Portland/Corpus/CityMonmouth/manifest.json) | 1,446 | 1,446 | 1087 |
| Monmouth, OR | [PlansMonmouth](../Portland/Corpus/PlansMonmouth/manifest.json) | 37 | 37 | 150 |
| Monmouth, OR | [TransportMonmouth](../Portland/Corpus/TransportMonmouth/manifest.json) | 1 | 1 | 0 |
| Monroe, OR | [CityMonroe](../Portland/Corpus/CityMonroe/manifest.json) | 448 | 448 | 78 |
| Monroe, OR | [PlansMonroe](../Portland/Corpus/PlansMonroe/manifest.json) | 4 | 4 | 0 |
| Monroe, OR | [TransportMonroe](../Portland/Corpus/TransportMonroe/manifest.json) | 1 | 1 | 0 |
| Monument, OR | [PlansMonument](../Portland/Corpus/PlansMonument/manifest.json) | 3 | 3 | 2 |
| Monument, OR | [TransportMonument](../Portland/Corpus/TransportMonument/manifest.json) | 1 | 1 | 2 |
| Moro, OR | [PlansMoro](../Portland/Corpus/PlansMoro/manifest.json) | 5 | 5 | 0 |
| Moro, OR | [TransportMoro](../Portland/Corpus/TransportMoro/manifest.json) | 1 | 1 | 0 |
| Morrow County, OR | [CountyCodeMorrow](../Portland/Corpus/CountyCodeMorrow/manifest.json) | 878 | 876 | 289 |
| Morrow County, OR | [CountyPlansMorrow](../Portland/Corpus/CountyPlansMorrow/manifest.json) | 53 | 53 | 89 |
| Morrow County, OR | [CountyTransportMorrow](../Portland/Corpus/CountyTransportMorrow/manifest.json) | 1 | 1 | 0 |
| Mosier, OR | [LocalMosier](../Portland/Corpus/LocalMosier/manifest.json) | 2 | 2 | 14 |
| Mosier, OR | [PlansMosier](../Portland/Corpus/PlansMosier/manifest.json) | 2 | 2 | 26 |
| Mosier, OR | [TransportMosier](../Portland/Corpus/TransportMosier/manifest.json) | 1 | 1 | 12 |
| Mount Angel, OR | [PlansMountAngel](../Portland/Corpus/PlansMountAngel/manifest.json) | 6 | 6 | 1 |
| Mount Angel, OR | [TransportMountAngel](../Portland/Corpus/TransportMountAngel/manifest.json) | 1 | 1 | 1 |
| Mount Vernon, OR | [PlansMountVernon](../Portland/Corpus/PlansMountVernon/manifest.json) | 1 | 1 | 1 |
| Mount Vernon, OR | [TransportMountVernon](../Portland/Corpus/TransportMountVernon/manifest.json) | 1 | 1 | 1 |
| Multnomah County, OR | [CountyCodeMultnomah](../Portland/Corpus/CountyCodeMultnomah/manifest.json) | 63 | 63 | 3621 |
| Multnomah County, OR | [CountyPlansMultnomah](../Portland/Corpus/CountyPlansMultnomah/manifest.json) | 50 | 50 | 54 |
| Multnomah County, OR | [CountyTransportMultnomah](../Portland/Corpus/CountyTransportMultnomah/manifest.json) | 2 | 2 | 0 |
| Myrtle Creek, OR | [CityMyrtleCreek](../Portland/Corpus/CityMyrtleCreek/manifest.json) | 1,052 | 1,052 | 329 |
| Myrtle Creek, OR | [LocalMyrtleCreek](../Portland/Corpus/LocalMyrtleCreek/manifest.json) | 1 | 1 | 1 |
| Myrtle Creek, OR | [PlansMyrtleCreek](../Portland/Corpus/PlansMyrtleCreek/manifest.json) | 18 | 18 | 601 |
| Myrtle Creek, OR | [TransportMyrtleCreek](../Portland/Corpus/TransportMyrtleCreek/manifest.json) | 1 | 1 | 91 |
| Myrtle Point, OR | [CityMyrtlePoint](../Portland/Corpus/CityMyrtlePoint/manifest.json) | 576 | 567 | 17 |
| Myrtle Point, OR | [PlansMyrtlePoint](../Portland/Corpus/PlansMyrtlePoint/manifest.json) | 8 | 8 | 121 |
| Myrtle Point, OR | [TransportMyrtlePoint](../Portland/Corpus/TransportMyrtlePoint/manifest.json) | 2 | 2 | 26 |
| Nehalem, OR | [CityNehalem](../Portland/Corpus/CityNehalem/manifest.json) | 2 | 2 | 0 |
| Nehalem, OR | [PlansNehalem](../Portland/Corpus/PlansNehalem/manifest.json) | 1 | 1 | 0 |
| Nehalem, OR | [TransportNehalem](../Portland/Corpus/TransportNehalem/manifest.json) | 1 | 1 | 14 |
| Newberg, OR | [CityNewberg](../Portland/Corpus/CityNewberg/manifest.json) | 1,540 | 1,540 | 1146 |
| Newberg, OR | [PlansNewberg](../Portland/Corpus/PlansNewberg/manifest.json) | 68 | 68 | 9 |
| Newberg, OR | [TransportNewberg](../Portland/Corpus/TransportNewberg/manifest.json) | 2 | 2 | 20 |
| Newport, OR | [CityNewport](../Portland/Corpus/CityNewport/manifest.json) | 1,266 | 1,266 | 118 |
| Newport, OR | [PlansNewport](../Portland/Corpus/PlansNewport/manifest.json) | 58 | 58 | 8 |
| Newport, OR | [TransportNewport](../Portland/Corpus/TransportNewport/manifest.json) | 2 | 2 | 66 |
| North Bend, OR | [CityNorthBend](../Portland/Corpus/CityNorthBend/manifest.json) | 1 | 1 | 0 |
| North Bend, OR | [PlansNorthBend](../Portland/Corpus/PlansNorthBend/manifest.json) | 12 | 12 | 71 |
| North Bend, OR | [TransportNorthBend](../Portland/Corpus/TransportNorthBend/manifest.json) | 1 | 1 | 0 |
| North Plains, OR | [CityNorthPlains](../Portland/Corpus/CityNorthPlains/manifest.json) | 969 | 969 | 1517 |
| North Plains, OR | [LocalNorthPlains](../Portland/Corpus/LocalNorthPlains/manifest.json) | 170 | 170 | 202 |
| North Plains, OR | [PlansNorthPlains](../Portland/Corpus/PlansNorthPlains/manifest.json) | 23 | 23 | 77 |
| North Plains, OR | [TransportNorthPlains](../Portland/Corpus/TransportNorthPlains/manifest.json) | 1 | 1 | 0 |
| North Powder, OR | [LocalNorthPowder](../Portland/Corpus/LocalNorthPowder/manifest.json) | 5 | 5 | 32 |
| North Powder, OR | [PlansNorthPowder](../Portland/Corpus/PlansNorthPowder/manifest.json) | 1 | 1 | 0 |
| North Powder, OR | [TransportNorthPowder](../Portland/Corpus/TransportNorthPowder/manifest.json) | 3 | 3 | 8 |
| Nyssa, OR | [CityNyssa](../Portland/Corpus/CityNyssa/manifest.json) | 900 | 900 | 374 |
| Nyssa, OR | [LocalNyssa](../Portland/Corpus/LocalNyssa/manifest.json) | 1 | 1 | 0 |
| Nyssa, OR | [PlansNyssa](../Portland/Corpus/PlansNyssa/manifest.json) | 8 | 8 | 10 |
| Nyssa, OR | [TransportNyssa](../Portland/Corpus/TransportNyssa/manifest.json) | 3 | 3 | 10 |
| Oakland, OR | [PlansOakland](../Portland/Corpus/PlansOakland/manifest.json) | 5 | 5 | 11 |
| Oakridge, OR | [PlansOakridge](../Portland/Corpus/PlansOakridge/manifest.json) | 5 | 5 | 38 |
| Oakridge, OR | [TransportOakridge](../Portland/Corpus/TransportOakridge/manifest.json) | 2 | 2 | 55 |
| Ontario, OR | [CityOntario](../Portland/Corpus/CityOntario/manifest.json) | 1,398 | 1,398 | 276 |
| Ontario, OR | [PlansOntario](../Portland/Corpus/PlansOntario/manifest.json) | 19 | 19 | 2 |
| Ontario, OR | [TransportOntario](../Portland/Corpus/TransportOntario/manifest.json) | 2 | 2 | 1 |
| Oregon | [AdministrativeRules](../Portland/Corpus/AdministrativeRules/manifest.json) | 40,768 | 40,763 | 10438 |
| Oregon | [AdmissionActs](../Portland/Corpus/AdmissionActs/manifest.json) | 1 | 1 | 0 |
| Oregon | [BuildingAppeals](../Portland/Corpus/BuildingAppeals/manifest.json) | 117 | 101 | 3 |
| Oregon | [BuildingStandards](../Portland/Corpus/BuildingStandards/manifest.json) | 14 | 14 | 4 |
| Oregon | [CivilProcedure](../Portland/Corpus/CivilProcedure/manifest.json) | 81 | 81 | 0 |
| Oregon | [Constitution](../Portland/Corpus/Constitution/manifest.json) | 41 | 40 | 0 |
| Oregon | [CourtArchive](../Portland/Corpus/CourtArchive/manifest.json) | 2,144 | 2,144 | 500 |
| Oregon | [CourtIndex](../Portland/Corpus/CourtIndex/manifest.json) | 3,107 | 3,101 | 0 |
| Oregon | [CourtRules](../Portland/Corpus/CourtRules/manifest.json) | 32 | 32 | 18 |
| Oregon | [ExecutiveOrders](../Portland/Corpus/ExecutiveOrders/manifest.json) | 540 | 536 | 21 |
| Gresham, OR | [GreshamSections](../Portland/Corpus/GreshamSections/manifest.json) | 1,085 | 1,085 | — |
| Oregon | [LandAppeals](../Portland/Corpus/LandAppeals/manifest.json) | 3,635 | 3,545 | 3477 |
| Oregon | [OctoberRules](../Portland/Corpus/OctoberRules/manifest.json) | 40,824 | 40,819 | 10915 |
| Oregon | [OregonAppeals](../Portland/Corpus/OregonAppeals/manifest.json) | 30,847 | 30,809 | 26569 |
| Oregon | [OregonReports](../Portland/Corpus/OregonReports/manifest.json) | 23,885 | 23,819 | 5318 |
| Oregon | [PlanningGoals](../Portland/Corpus/PlanningGoals/manifest.json) | 21 | 21 | 1 |
| Oregon | [PlanningModels](../Portland/Corpus/PlanningModels/manifest.json) | 12 | 12 | 3 |
| Oregon | [SessionArchive](../Portland/Corpus/SessionArchive/manifest.json) | 12,306 | 12,306 | 845 |
| Oregon | [SessionLaws](../Portland/Corpus/SessionLaws/manifest.json) | 144 | 144 | 21 |
| Oregon | [Statutes](../Portland/Corpus/Statutes/manifest.json) | 73,688 | 73,343 | 199 |
| Oregon City, OR | [OregonCity](../Portland/Corpus/OregonCity/manifest.json) | 1,951 | 1,951 | 275 |
| Oregon City, OR | [PlansOregonCity](../Portland/Corpus/PlansOregonCity/manifest.json) | 25 | 25 | 65 |
| Oregon City, OR | [TransportOregonCity](../Portland/Corpus/TransportOregonCity/manifest.json) | 2 | 2 | 48 |
| Paisley, OR | [TransportPaisley](../Portland/Corpus/TransportPaisley/manifest.json) | 1 | 1 | 0 |
| Pendleton, OR | [CityPendleton](../Portland/Corpus/CityPendleton/manifest.json) | 681 | 681 | 68 |
| Pendleton, OR | [PlansPendleton](../Portland/Corpus/PlansPendleton/manifest.json) | 24 | 24 | 1 |
| Pendleton, OR | [TransportPendleton](../Portland/Corpus/TransportPendleton/manifest.json) | 3 | 3 | 38 |
| Philomath, OR | [CityPhilomath](../Portland/Corpus/CityPhilomath/manifest.json) | 928 | 928 | 170 |
| Philomath, OR | [PlansPhilomath](../Portland/Corpus/PlansPhilomath/manifest.json) | 14 | 14 | 144 |
| Philomath, OR | [TransportPhilomath](../Portland/Corpus/TransportPhilomath/manifest.json) | 1 | 1 | 0 |
| Phoenix, OR | [CityPhoenix](../Portland/Corpus/CityPhoenix/manifest.json) | 946 | 946 | 44 |
| Phoenix, OR | [LocalPhoenix](../Portland/Corpus/LocalPhoenix/manifest.json) | 1 | 1 | 405 |
| Phoenix, OR | [PlansPhoenix](../Portland/Corpus/PlansPhoenix/manifest.json) | 15 | 15 | 258 |
| Phoenix, OR | [TransportPhoenix](../Portland/Corpus/TransportPhoenix/manifest.json) | 1 | 1 | 0 |
| Pilot Rock, OR | [CityPilotRock](../Portland/Corpus/CityPilotRock/manifest.json) | 967 | 967 | 148 |
| Pilot Rock, OR | [PlansPilotRock](../Portland/Corpus/PlansPilotRock/manifest.json) | 11 | 11 | 45 |
| Pilot Rock, OR | [TransportPilotRock](../Portland/Corpus/TransportPilotRock/manifest.json) | 2 | 2 | 4 |
| Polk County, OR | [CountyPlansPolk](../Portland/Corpus/CountyPlansPolk/manifest.json) | 42 | 42 | 2455 |
| Polk County, OR | [CountyTransportPolk](../Portland/Corpus/CountyTransportPolk/manifest.json) | 1 | 1 | 25 |
| Port Orford, OR | [CityPortOrford](../Portland/Corpus/CityPortOrford/manifest.json) | 849 | 849 | 88 |
| Port Orford, OR | [PlansPortOrford](../Portland/Corpus/PlansPortOrford/manifest.json) | 7 | 7 | 7 |
| Port Orford, OR | [TransportPortOrford](../Portland/Corpus/TransportPortOrford/manifest.json) | 1 | 1 | 0 |
| Portland, OR | [Charter](../Portland/Corpus/Charter/manifest.json) | 362 | 362 | 0 |
| Portland, OR | [CityCode](../Portland/Corpus/CityCode/manifest.json) | 3,525 | 3,525 | 65 |
| Portland, OR | [PlansPortland](../Portland/Corpus/PlansPortland/manifest.json) | 88 | 88 | 792 |
| Portland, OR | [PolicyDocuments](../Portland/Corpus/PolicyDocuments/manifest.json) | 2,414 | 1,514 | 1246 |
| Portland, OR | [PolicyIndex](../Portland/Corpus/PolicyIndex/manifest.json) | 1,518 | 1,514 | — |
| Portland, OR | [TransportPortland](../Portland/Corpus/TransportPortland/manifest.json) | 1 | 1 | 0 |
| Portland, OR | [Zoning](../Portland/Corpus/Zoning/manifest.json) | 185 | 179 | 76 |
| Portland, OR | [ZoningSections](../Portland/Corpus/ZoningSections/manifest.json) | 1,471 | 1,471 | — |
| Powers, OR | [TransportPowers](../Portland/Corpus/TransportPowers/manifest.json) | 1 | 1 | 0 |
| Prairie City, OR | [PlansPrairieCity](../Portland/Corpus/PlansPrairieCity/manifest.json) | 2 | 2 | 2 |
| Prairie City, OR | [TransportPrairieCity](../Portland/Corpus/TransportPrairieCity/manifest.json) | 1 | 1 | 1 |
| Prescott, OR | [PlansPrescott](../Portland/Corpus/PlansPrescott/manifest.json) | 1 | 1 | 0 |
| Prescott, OR | [TransportPrescott](../Portland/Corpus/TransportPrescott/manifest.json) | 1 | 1 | 0 |
| Prineville, OR | [CityPrineville](../Portland/Corpus/CityPrineville/manifest.json) | 1,168 | 1,168 | 131 |
| Prineville, OR | [LocalPrineville](../Portland/Corpus/LocalPrineville/manifest.json) | 1,245 | 1,245 | 4 |
| Prineville, OR | [PlansPrineville](../Portland/Corpus/PlansPrineville/manifest.json) | 12 | 12 | 78 |
| Prineville, OR | [TransportPrineville](../Portland/Corpus/TransportPrineville/manifest.json) | 2 | 2 | 0 |
| Rainier, OR | [CityRainier](../Portland/Corpus/CityRainier/manifest.json) | 1,381 | 1,381 | 135 |
| Rainier, OR | [LocalRainier](../Portland/Corpus/LocalRainier/manifest.json) | 20 | 20 | 6 |
| Rainier, OR | [PlansRainier](../Portland/Corpus/PlansRainier/manifest.json) | 8 | 8 | 34 |
| Rainier, OR | [TransportRainier](../Portland/Corpus/TransportRainier/manifest.json) | 1 | 1 | 7 |
| Redmond, OR | [CityRedmond](../Portland/Corpus/CityRedmond/manifest.json) | 1,656 | 1,656 | 21 |
| Redmond, OR | [PlansRedmond](../Portland/Corpus/PlansRedmond/manifest.json) | 37 | 37 | 226 |
| Redmond, OR | [TransportRedmond](../Portland/Corpus/TransportRedmond/manifest.json) | 1 | 1 | 0 |
| Reedsport, OR | [PlansReedsport](../Portland/Corpus/PlansReedsport/manifest.json) | 12 | 12 | 224 |
| Reedsport, OR | [TransportReedsport](../Portland/Corpus/TransportReedsport/manifest.json) | 2 | 2 | 0 |
| Richland, OR | [PlansRichland](../Portland/Corpus/PlansRichland/manifest.json) | 2 | 2 | 2 |
| Richland, OR | [TransportRichland](../Portland/Corpus/TransportRichland/manifest.json) | 1 | 1 | 3 |
| Riddle, OR | [PlansRiddle](../Portland/Corpus/PlansRiddle/manifest.json) | 2 | 2 | 11 |
| Riddle, OR | [TransportRiddle](../Portland/Corpus/TransportRiddle/manifest.json) | 1 | 1 | 0 |
| Rivergrove, OR | [LocalRivergrove](../Portland/Corpus/LocalRivergrove/manifest.json) | 8 | 8 | 185 |
| Rivergrove, OR | [PlansRivergrove](../Portland/Corpus/PlansRivergrove/manifest.json) | 4 | 4 | 3 |
| Rivergrove, OR | [TransportRivergrove](../Portland/Corpus/TransportRivergrove/manifest.json) | 1 | 1 | 0 |
| Rockaway Beach, OR | [CityRockawayBeach](../Portland/Corpus/CityRockawayBeach/manifest.json) | 608 | 608 | 3 |
| Rockaway Beach, OR | [LocalRockawayBeach](../Portland/Corpus/LocalRockawayBeach/manifest.json) | 8 | 8 | 492 |
| Rockaway Beach, OR | [PlansRockawayBeach](../Portland/Corpus/PlansRockawayBeach/manifest.json) | 7 | 7 | 357 |
| Rockaway Beach, OR | [TransportRockawayBeach](../Portland/Corpus/TransportRockawayBeach/manifest.json) | 1 | 1 | 13 |
| Rogue River, OR | [CityRogueRiver](../Portland/Corpus/CityRogueRiver/manifest.json) | 1,299 | 1,299 | 14 |
| Rogue River, OR | [PlansRogueRiver](../Portland/Corpus/PlansRogueRiver/manifest.json) | 22 | 22 | 0 |
| Rogue River, OR | [TransportRogueRiver](../Portland/Corpus/TransportRogueRiver/manifest.json) | 1 | 1 | 233 |
| Roseburg, OR | [CityRoseburg](../Portland/Corpus/CityRoseburg/manifest.json) | 918 | 918 | 559 |
| Roseburg, OR | [PlansRoseburg](../Portland/Corpus/PlansRoseburg/manifest.json) | 54 | 54 | 704 |
| Roseburg, OR | [TransportRoseburg](../Portland/Corpus/TransportRoseburg/manifest.json) | 2 | 2 | 11 |
| Rufus, OR | [PlansRufus](../Portland/Corpus/PlansRufus/manifest.json) | 7 | 7 | 0 |
| Rufus, OR | [TransportRufus](../Portland/Corpus/TransportRufus/manifest.json) | 1 | 1 | 0 |
| Salem, OR | [CitySalem](../Portland/Corpus/CitySalem/manifest.json) | 2,963 | 2,962 | 7 |
| Salem, OR | [PlansSalem](../Portland/Corpus/PlansSalem/manifest.json) | 181 | 181 | 0 |
| Salem, OR | [TransportSalem](../Portland/Corpus/TransportSalem/manifest.json) | 2 | 2 | 0 |
| Sandy, OR | [CitySandy](../Portland/Corpus/CitySandy/manifest.json) | 1,515 | 1,515 | 301 |
| Sandy, OR | [PlansSandy](../Portland/Corpus/PlansSandy/manifest.json) | 38 | 38 | 75 |
| Sandy, OR | [TransportSandy](../Portland/Corpus/TransportSandy/manifest.json) | 1 | 1 | 1 |
| Scappoose, OR | [PlansScappoose](../Portland/Corpus/PlansScappoose/manifest.json) | 36 | 36 | 151 |
| Scappoose, OR | [TransportScappoose](../Portland/Corpus/TransportScappoose/manifest.json) | 1 | 1 | 3 |
| Scio, OR | [CityScio](../Portland/Corpus/CityScio/manifest.json) | 748 | 704 | 58 |
| Scio, OR | [PlansScio](../Portland/Corpus/PlansScio/manifest.json) | 15 | 15 | 0 |
| Scio, OR | [TransportScio](../Portland/Corpus/TransportScio/manifest.json) | 1 | 1 | 0 |
| Scotts Mills, OR | [PlansScottsMills](../Portland/Corpus/PlansScottsMills/manifest.json) | 4 | 4 | 8 |
| Scotts Mills, OR | [TransportScottsMills](../Portland/Corpus/TransportScottsMills/manifest.json) | 1 | 1 | 0 |
| Seaside, OR | [PlansSeaside](../Portland/Corpus/PlansSeaside/manifest.json) | 8 | 8 | 1010 |
| Seaside, OR | [TransportSeaside](../Portland/Corpus/TransportSeaside/manifest.json) | 1 | 1 | 6 |
| Seneca, OR | [LocalSeneca](../Portland/Corpus/LocalSeneca/manifest.json) | 154 | 154 | 24 |
| Seneca, OR | [PlansSeneca](../Portland/Corpus/PlansSeneca/manifest.json) | 2 | 2 | 1 |
| Seneca, OR | [TransportSeneca](../Portland/Corpus/TransportSeneca/manifest.json) | 1 | 1 | 1 |
| Shady Cove, OR | [CityShadyCove](../Portland/Corpus/CityShadyCove/manifest.json) | 672 | 672 | 25 |
| Shady Cove, OR | [LocalShadyCove](../Portland/Corpus/LocalShadyCove/manifest.json) | 2 | 2 | 1 |
| Shady Cove, OR | [PlansShadyCove](../Portland/Corpus/PlansShadyCove/manifest.json) | 7 | 7 | 0 |
| Shady Cove, OR | [TransportShadyCove](../Portland/Corpus/TransportShadyCove/manifest.json) | 1 | 1 | 1 |
| Shaniko, OR | [PlansShaniko](../Portland/Corpus/PlansShaniko/manifest.json) | 1 | 1 | 0 |
| Shaniko, OR | [TransportShaniko](../Portland/Corpus/TransportShaniko/manifest.json) | 1 | 1 | 0 |
| Sheridan, OR | [CitySheridan](../Portland/Corpus/CitySheridan/manifest.json) | 447 | 447 | 164 |
| Sheridan, OR | [LocalSheridan](../Portland/Corpus/LocalSheridan/manifest.json) | 1 | 1 | 0 |
| Sheridan, OR | [PlansSheridan](../Portland/Corpus/PlansSheridan/manifest.json) | 8 | 8 | 24 |
| Sheridan, OR | [TransportSheridan](../Portland/Corpus/TransportSheridan/manifest.json) | 1 | 1 | 24 |
| Sherman County, OR | [CountyCodeSherman](../Portland/Corpus/CountyCodeSherman/manifest.json) | 1 | 1 | 14 |
| Sherman County, OR | [CountyPlansSherman](../Portland/Corpus/CountyPlansSherman/manifest.json) | 15 | 15 | 15 |
| Sherman County, OR | [CountyTransportSherman](../Portland/Corpus/CountyTransportSherman/manifest.json) | 1 | 1 | 0 |
| Sherwood, OR | [PlansSherwood](../Portland/Corpus/PlansSherwood/manifest.json) | 15 | 15 | 254 |
| Sherwood, OR | [Sherwood](../Portland/Corpus/Sherwood/manifest.json) | 607 | 606 | 119 |
| Sherwood, OR | [TransportSherwood](../Portland/Corpus/TransportSherwood/manifest.json) | 1 | 1 | 1 |
| Siletz, OR | [CitySiletz](../Portland/Corpus/CitySiletz/manifest.json) | 536 | 534 | 81 |
| Siletz, OR | [PlansSiletz](../Portland/Corpus/PlansSiletz/manifest.json) | 3 | 3 | 0 |
| Siletz, OR | [TransportSiletz](../Portland/Corpus/TransportSiletz/manifest.json) | 1 | 1 | 0 |
| Silverton, OR | [CitySilverton](../Portland/Corpus/CitySilverton/manifest.json) | 1,652 | 1,652 | 44 |
| Silverton, OR | [PlansSilverton](../Portland/Corpus/PlansSilverton/manifest.json) | 22 | 22 | 266 |
| Silverton, OR | [TransportSilverton](../Portland/Corpus/TransportSilverton/manifest.json) | 1 | 1 | 0 |
| Sisters, OR | [CitySisters](../Portland/Corpus/CitySisters/manifest.json) | 18 | 18 | 0 |
| Sisters, OR | [PlansSisters](../Portland/Corpus/PlansSisters/manifest.json) | 43 | 43 | 228 |
| Sisters, OR | [TransportSisters](../Portland/Corpus/TransportSisters/manifest.json) | 1 | 1 | 2 |
| Sodaville, OR | [PlansSodaville](../Portland/Corpus/PlansSodaville/manifest.json) | 6 | 6 | 93 |
| Sodaville, OR | [TransportSodaville](../Portland/Corpus/TransportSodaville/manifest.json) | 1 | 1 | 0 |
| Spray, OR | [PlansSpray](../Portland/Corpus/PlansSpray/manifest.json) | 1 | 1 | 0 |
| Spray, OR | [TransportSpray](../Portland/Corpus/TransportSpray/manifest.json) | 1 | 1 | 0 |
| Springfield, OR | [CitySpringfield](../Portland/Corpus/CitySpringfield/manifest.json) | 1,805 | 1,805 | 482 |
| Springfield, OR | [LocalSpringfield](../Portland/Corpus/LocalSpringfield/manifest.json) | 2 | 2 | 77 |
| Springfield, OR | [PlansSpringfield](../Portland/Corpus/PlansSpringfield/manifest.json) | 72 | 72 | 972 |
| Springfield, OR | [TransportSpringfield](../Portland/Corpus/TransportSpringfield/manifest.json) | 2 | 2 | 3 |
| St. Helens, OR | [PlansStHelens](../Portland/Corpus/PlansStHelens/manifest.json) | 66 | 66 | 518 |
| St. Helens, OR | [TransportStHelens](../Portland/Corpus/TransportStHelens/manifest.json) | 1 | 1 | 9 |
| St. Paul, OR | [PlansStPaul](../Portland/Corpus/PlansStPaul/manifest.json) | 2 | 2 | 17 |
| St. Paul, OR | [TransportStPaul](../Portland/Corpus/TransportStPaul/manifest.json) | 1 | 1 | 1 |
| Stanfield, OR | [CityStanfield](../Portland/Corpus/CityStanfield/manifest.json) | 652 | 652 | 69 |
| Stanfield, OR | [LocalStanfield](../Portland/Corpus/LocalStanfield/manifest.json) | 175 | 131 | 194 |
| Stanfield, OR | [PlansStanfield](../Portland/Corpus/PlansStanfield/manifest.json) | 4 | 4 | 2 |
| Stanfield, OR | [TransportStanfield](../Portland/Corpus/TransportStanfield/manifest.json) | 1 | 1 | 2 |
| Stayton, OR | [LocalStayton](../Portland/Corpus/LocalStayton/manifest.json) | 934 | 934 | 1299 |
| Stayton, OR | [PlansStayton](../Portland/Corpus/PlansStayton/manifest.json) | 44 | 44 | 10 |
| Stayton, OR | [TransportStayton](../Portland/Corpus/TransportStayton/manifest.json) | 1 | 1 | 0 |
| Sublimity, OR | [CitySublimity](../Portland/Corpus/CitySublimity/manifest.json) | 523 | 523 | 9 |
| Sublimity, OR | [PlansSublimity](../Portland/Corpus/PlansSublimity/manifest.json) | 5 | 5 | 186 |
| Summerville, OR | [TransportSummerville](../Portland/Corpus/TransportSummerville/manifest.json) | 1 | 1 | 0 |
| Sumpter, OR | [LocalSumpter](../Portland/Corpus/LocalSumpter/manifest.json) | 2 | 2 | 18 |
| Sumpter, OR | [PlansSumpter](../Portland/Corpus/PlansSumpter/manifest.json) | 1 | 1 | 3 |
| Sumpter, OR | [TransportSumpter](../Portland/Corpus/TransportSumpter/manifest.json) | 1 | 1 | 3 |
| Sutherlin, OR | [CitySutherlin](../Portland/Corpus/CitySutherlin/manifest.json) | 1,011 | 1,011 | 180 |
| Sutherlin, OR | [PlansSutherlin](../Portland/Corpus/PlansSutherlin/manifest.json) | 15 | 15 | 191 |
| Sutherlin, OR | [TransportSutherlin](../Portland/Corpus/TransportSutherlin/manifest.json) | 1 | 1 | 1 |
| Sweet Home, OR | [CitySweetHome](../Portland/Corpus/CitySweetHome/manifest.json) | 1,332 | 1,332 | 53 |
| Sweet Home, OR | [PlansSweetHome](../Portland/Corpus/PlansSweetHome/manifest.json) | 5 | 5 | 50 |
| Sweet Home, OR | [TransportSweetHome](../Portland/Corpus/TransportSweetHome/manifest.json) | 1 | 1 | 5 |
| Talent, OR | [PlansTalent](../Portland/Corpus/PlansTalent/manifest.json) | 19 | 19 | 11 |
| Talent, OR | [TransportTalent](../Portland/Corpus/TransportTalent/manifest.json) | 1 | 1 | 0 |
| Tangent, OR | [PlansTangent](../Portland/Corpus/PlansTangent/manifest.json) | 10 | 10 | 929 |
| Tangent, OR | [TransportTangent](../Portland/Corpus/TransportTangent/manifest.json) | 1 | 1 | 0 |
| The Dalles, OR | [CityTheDalles](../Portland/Corpus/CityTheDalles/manifest.json) | 1,529 | 1,529 | 69 |
| The Dalles, OR | [LocalTheDalles](../Portland/Corpus/LocalTheDalles/manifest.json) | 1 | 1 | 5 |
| The Dalles, OR | [PlansTheDalles](../Portland/Corpus/PlansTheDalles/manifest.json) | 15 | 15 | 1191 |
| The Dalles, OR | [TransportTheDalles](../Portland/Corpus/TransportTheDalles/manifest.json) | 1 | 1 | 0 |
| Tigard, OR | [PlansTigard](../Portland/Corpus/PlansTigard/manifest.json) | 52 | 52 | 301 |
| Tigard, OR | [Tigard](../Portland/Corpus/Tigard/manifest.json) | 1,780 | 1,780 | 191 |
| Tigard, OR | [TransportTigard](../Portland/Corpus/TransportTigard/manifest.json) | 2 | 2 | 1 |
| Tillamook County, OR | [CountyCodeTillamook](../Portland/Corpus/CountyCodeTillamook/manifest.json) | 50 | 50 | 1 |
| Tillamook County, OR | [CountyPlansTillamook](../Portland/Corpus/CountyPlansTillamook/manifest.json) | 25 | 25 | 629 |
| Tillamook, OR | [CityTillamook](../Portland/Corpus/CityTillamook/manifest.json) | 936 | 936 | 210 |
| Tillamook, OR | [PlansTillamook](../Portland/Corpus/PlansTillamook/manifest.json) | 9 | 9 | 15 |
| Tillamook, OR | [TransportTillamook](../Portland/Corpus/TransportTillamook/manifest.json) | 2 | 2 | 1 |
| Toledo, OR | [CityToledo](../Portland/Corpus/CityToledo/manifest.json) | 1,273 | 1,270 | 251 |
| Toledo, OR | [PlansToledo](../Portland/Corpus/PlansToledo/manifest.json) | 17 | 17 | 25 |
| Toledo, OR | [TransportToledo](../Portland/Corpus/TransportToledo/manifest.json) | 1 | 1 | 1 |
| TriMet, OR | [TriMetCode](../Portland/Corpus/TriMetCode/manifest.json) | 28 | 28 | 0 |
| Troutdale, OR | [PlansTroutdale](../Portland/Corpus/PlansTroutdale/manifest.json) | 14 | 14 | 0 |
| Troutdale, OR | [TransportTroutdale](../Portland/Corpus/TransportTroutdale/manifest.json) | 1 | 1 | 0 |
| Troutdale, OR | [Troutdale](../Portland/Corpus/Troutdale/manifest.json) | 1,054 | 1,053 | 253 |
| Tualatin, OR | [PlansTualatin](../Portland/Corpus/PlansTualatin/manifest.json) | 57 | 57 | 10 |
| Tualatin, OR | [TransportTualatin](../Portland/Corpus/TransportTualatin/manifest.json) | 1 | 1 | 0 |
| Tualatin, OR | [Tualatin](../Portland/Corpus/Tualatin/manifest.json) | 1,060 | 1,059 | 17 |
| Turner, OR | [LocalTurner](../Portland/Corpus/LocalTurner/manifest.json) | 12 | 12 | 97 |
| Turner, OR | [PlansTurner](../Portland/Corpus/PlansTurner/manifest.json) | 7 | 7 | 2 |
| Turner, OR | [TransportTurner](../Portland/Corpus/TransportTurner/manifest.json) | 1 | 1 | 2 |
| Ukiah, OR | [PlansUkiah](../Portland/Corpus/PlansUkiah/manifest.json) | 4 | 4 | 20 |
| Ukiah, OR | [TransportUkiah](../Portland/Corpus/TransportUkiah/manifest.json) | 1 | 1 | 1 |
| Umatilla County, OR | [CountyCodeUmatilla](../Portland/Corpus/CountyCodeUmatilla/manifest.json) | 900 | 808 | 3289 |
| Umatilla County, OR | [CountyPlansUmatilla](../Portland/Corpus/CountyPlansUmatilla/manifest.json) | 55 | 55 | 321 |
| Umatilla County, OR | [CountyTransportUmatilla](../Portland/Corpus/CountyTransportUmatilla/manifest.json) | 4 | 4 | 18 |
| Umatilla, OR | [CityUmatilla](../Portland/Corpus/CityUmatilla/manifest.json) | 932 | 932 | 78 |
| Umatilla, OR | [PlansUmatilla](../Portland/Corpus/PlansUmatilla/manifest.json) | 7 | 7 | 12 |
| Umatilla, OR | [TransportUmatilla](../Portland/Corpus/TransportUmatilla/manifest.json) | 3 | 3 | 9 |
| Union County, OR | [CountyCodeUnion](../Portland/Corpus/CountyCodeUnion/manifest.json) | 312 | 312 | 227 |
| Union County, OR | [CountyPlansUnion](../Portland/Corpus/CountyPlansUnion/manifest.json) | 20 | 20 | 19 |
| Union County, OR | [CountyTransportUnion](../Portland/Corpus/CountyTransportUnion/manifest.json) | 2 | 2 | 1 |
| Union, OR | [CityUnion](../Portland/Corpus/CityUnion/manifest.json) | 873 | 873 | 8 |
| Union, OR | [PlansUnion](../Portland/Corpus/PlansUnion/manifest.json) | 8 | 8 | 16 |
| Union, OR | [TransportUnion](../Portland/Corpus/TransportUnion/manifest.json) | 1 | 1 | 2 |
| United States | [FederalHousing](../Portland/Corpus/FederalHousing/manifest.json) | 36 | 36 | 6 |
| United States | [FederalHousingRules](../Portland/Corpus/FederalHousingRules/manifest.json) | 4,972 | 4,972 | 675 |
| Unity, OR | [LocalUnity](../Portland/Corpus/LocalUnity/manifest.json) | 5 | 5 | 1 |
| Unity, OR | [PlansUnity](../Portland/Corpus/PlansUnity/manifest.json) | 2 | 2 | 2 |
| Unity, OR | [TransportUnity](../Portland/Corpus/TransportUnity/manifest.json) | 1 | 1 | 2 |
| Vale, OR | [LocalVale](../Portland/Corpus/LocalVale/manifest.json) | 12 | 12 | 530 |
| Vale, OR | [PlansVale](../Portland/Corpus/PlansVale/manifest.json) | 8 | 8 | 101 |
| Vale, OR | [TransportVale](../Portland/Corpus/TransportVale/manifest.json) | 2 | 2 | 5 |
| Veneta, OR | [CityVeneta](../Portland/Corpus/CityVeneta/manifest.json) | 1,007 | 1,007 | 76 |
| Veneta, OR | [PlansVeneta](../Portland/Corpus/PlansVeneta/manifest.json) | 22 | 22 | 123 |
| Veneta, OR | [TransportVeneta](../Portland/Corpus/TransportVeneta/manifest.json) | 1 | 1 | 7 |
| Vernonia, OR | [PlansVernonia](../Portland/Corpus/PlansVernonia/manifest.json) | 13 | 13 | 15 |
| Vernonia, OR | [TransportVernonia](../Portland/Corpus/TransportVernonia/manifest.json) | 1 | 1 | 3 |
| Waldport, OR | [CityWaldport](../Portland/Corpus/CityWaldport/manifest.json) | 671 | 671 | 18 |
| Waldport, OR | [PlansWaldport](../Portland/Corpus/PlansWaldport/manifest.json) | 14 | 14 | 5 |
| Waldport, OR | [TransportWaldport](../Portland/Corpus/TransportWaldport/manifest.json) | 1 | 1 | 0 |
| Wallowa County, OR | [CountyCodeWallowa](../Portland/Corpus/CountyCodeWallowa/manifest.json) | 53 | 53 | 251 |
| Wallowa County, OR | [CountyPlansWallowa](../Portland/Corpus/CountyPlansWallowa/manifest.json) | 5 | 5 | 184 |
| Wallowa County, OR | [CountyTransportWallowa](../Portland/Corpus/CountyTransportWallowa/manifest.json) | 2 | 2 | 13 |
| Wallowa, OR | [LocalWallowa](../Portland/Corpus/LocalWallowa/manifest.json) | 194 | 194 | 297 |
| Wallowa, OR | [PlansWallowa](../Portland/Corpus/PlansWallowa/manifest.json) | 2 | 2 | 0 |
| Wallowa, OR | [TransportWallowa](../Portland/Corpus/TransportWallowa/manifest.json) | 2 | 2 | 0 |
| Warrenton, OR | [CityWarrenton](../Portland/Corpus/CityWarrenton/manifest.json) | 1,235 | 1,235 | 58 |
| Warrenton, OR | [PlansWarrenton](../Portland/Corpus/PlansWarrenton/manifest.json) | 26 | 26 | 17 |
| Warrenton, OR | [TransportWarrenton](../Portland/Corpus/TransportWarrenton/manifest.json) | 1 | 1 | 16 |
| Wasco County, OR | [CountyCodeWasco](../Portland/Corpus/CountyCodeWasco/manifest.json) | 1 | 1 | 1447 |
| Wasco County, OR | [CountyPlansWasco](../Portland/Corpus/CountyPlansWasco/manifest.json) | 21 | 21 | 433 |
| Wasco County, OR | [CountyTransportWasco](../Portland/Corpus/CountyTransportWasco/manifest.json) | 1 | 1 | 0 |
| Wasco, OR | [LocalWasco](../Portland/Corpus/LocalWasco/manifest.json) | 2 | 2 | 11 |
| Wasco, OR | [PlansWasco](../Portland/Corpus/PlansWasco/manifest.json) | 5 | 5 | 16 |
| Wasco, OR | [TransportWasco](../Portland/Corpus/TransportWasco/manifest.json) | 1 | 1 | 0 |
| Washington County, OR | [CountyCodeWashington](../Portland/Corpus/CountyCodeWashington/manifest.json) | 1,489 | 1,489 | 157 |
| Washington County, OR | [CountyPlansWashington](../Portland/Corpus/CountyPlansWashington/manifest.json) | 116 | 116 | 14 |
| Washington County, OR | [CountyTransportWashington](../Portland/Corpus/CountyTransportWashington/manifest.json) | 2 | 2 | 1 |
| Waterloo, OR | [PlansWaterloo](../Portland/Corpus/PlansWaterloo/manifest.json) | 3 | 3 | 57 |
| Waterloo, OR | [TransportWaterloo](../Portland/Corpus/TransportWaterloo/manifest.json) | 1 | 1 | 0 |
| West Linn, OR | [PlansWestLinn](../Portland/Corpus/PlansWestLinn/manifest.json) | 41 | 41 | 9 |
| West Linn, OR | [TransportWestLinn](../Portland/Corpus/TransportWestLinn/manifest.json) | 2 | 2 | 0 |
| West Linn, OR | [WestLinn](../Portland/Corpus/WestLinn/manifest.json) | 1,596 | 1,596 | 66 |
| Westfir, OR | [LocalWestfir](../Portland/Corpus/LocalWestfir/manifest.json) | 8 | 8 | 4 |
| Westfir, OR | [PlansWestfir](../Portland/Corpus/PlansWestfir/manifest.json) | 2 | 2 | 16 |
| Westfir, OR | [TransportWestfir](../Portland/Corpus/TransportWestfir/manifest.json) | 1 | 1 | 0 |
| Weston, OR | [PlansWeston](../Portland/Corpus/PlansWeston/manifest.json) | 4 | 4 | 7 |
| Weston, OR | [TransportWeston](../Portland/Corpus/TransportWeston/manifest.json) | 1 | 1 | 3 |
| Wheeler County, OR | [CountyCodeWheeler](../Portland/Corpus/CountyCodeWheeler/manifest.json) | 1 | 1 | 43 |
| Wheeler County, OR | [CountyPlansWheeler](../Portland/Corpus/CountyPlansWheeler/manifest.json) | 5 | 5 | 13 |
| Wheeler County, OR | [CountyTransportWheeler](../Portland/Corpus/CountyTransportWheeler/manifest.json) | 2 | 2 | 5 |
| Wheeler, OR | [PlansWheeler](../Portland/Corpus/PlansWheeler/manifest.json) | 2 | 2 | 7 |
| Wheeler, OR | [TransportWheeler](../Portland/Corpus/TransportWheeler/manifest.json) | 1 | 1 | 7 |
| Willamina, OR | [PlansWillamina](../Portland/Corpus/PlansWillamina/manifest.json) | 7 | 7 | 28 |
| Willamina, OR | [TransportWillamina](../Portland/Corpus/TransportWillamina/manifest.json) | 1 | 1 | 0 |
| Wilsonville, OR | [PlansWilsonville](../Portland/Corpus/PlansWilsonville/manifest.json) | 50 | 50 | 170 |
| Wilsonville, OR | [TransportWilsonville](../Portland/Corpus/TransportWilsonville/manifest.json) | 1 | 1 | 0 |
| Wilsonville, OR | [Wilsonville](../Portland/Corpus/Wilsonville/manifest.json) | 987 | 987 | 207 |
| Winston, OR | [LocalWinston](../Portland/Corpus/LocalWinston/manifest.json) | 31 | 31 | 1152 |
| Winston, OR | [PlansWinston](../Portland/Corpus/PlansWinston/manifest.json) | 14 | 14 | 164 |
| Winston, OR | [TransportWinston](../Portland/Corpus/TransportWinston/manifest.json) | 1 | 1 | 0 |
| Wood Village, OR | [LocalWoodVillage](../Portland/Corpus/LocalWoodVillage/manifest.json) | 1 | 1 | 0 |
| Wood Village, OR | [PlansWoodVillage](../Portland/Corpus/PlansWoodVillage/manifest.json) | 10 | 10 | 249 |
| Wood Village, OR | [TransportWoodVillage](../Portland/Corpus/TransportWoodVillage/manifest.json) | 1 | 1 | 0 |
| Woodburn, OR | [PlansWoodburn](../Portland/Corpus/PlansWoodburn/manifest.json) | 19 | 19 | 2646 |
| Woodburn, OR | [TransportWoodburn](../Portland/Corpus/TransportWoodburn/manifest.json) | 1 | 1 | 41 |
| Yachats, OR | [CityYachats](../Portland/Corpus/CityYachats/manifest.json) | 670 | 670 | 133 |
| Yachats, OR | [PlansYachats](../Portland/Corpus/PlansYachats/manifest.json) | 10 | 10 | 29 |
| Yachats, OR | [TransportYachats](../Portland/Corpus/TransportYachats/manifest.json) | 1 | 1 | 0 |
| Yamhill County, OR | [CountyCodeYamhill](../Portland/Corpus/CountyCodeYamhill/manifest.json) | 284 | 283 | 1547 |
| Yamhill County, OR | [CountyPlansYamhill](../Portland/Corpus/CountyPlansYamhill/manifest.json) | 70 | 70 | 150 |
| Yamhill County, OR | [CountyTransportYamhill](../Portland/Corpus/CountyTransportYamhill/manifest.json) | 2 | 2 | 0 |
| Yamhill, OR | [CityYamhill](../Portland/Corpus/CityYamhill/manifest.json) | 1,336 | 1,336 | 78 |
| Yamhill, OR | [PlansYamhill](../Portland/Corpus/PlansYamhill/manifest.json) | 8 | 8 | 7 |
| Yamhill, OR | [TransportYamhill](../Portland/Corpus/TransportYamhill/manifest.json) | 1 | 1 | 0 |
| Yoncalla, OR | [PlansYoncalla](../Portland/Corpus/PlansYoncalla/manifest.json) | 2 | 2 | 15 |
| Yoncalla, OR | [TransportYoncalla](../Portland/Corpus/TransportYoncalla/manifest.json) | 1 | 1 | 0 |

A dash means the index or derived sections were excluded from the scan. A zero means no missing targets were detected with the supported patterns. See [audit methods](README.md) for the limits.

## Extraction and source review

| Report | Review rows |
|---|---:|
| [Local jurisdiction inventory](jurisdictions.csv) | 277 |
| [Local code or body gaps](jurisdiction-review.csv) | 150 |
| [Local references with a published heading candidate](publication-leads.csv) | 9,405 |
| [Municipal PDF section candidates](publication-sections.csv) | 10,064 |
| [Ambiguous or county map symbols](portland-map-review.csv) | 7 |
| [Statutory changes with chapter date evidence](ors-timeline.csv) | 52,366 |
| [Statutory numbering paths](ors-numbering.csv) | 8,594 |
| [Unmatched core occurrences with additional evidence](citation-leads.csv) | 3,149 |
| [Headings in archived development and zoning publications](historical-sections.csv) | 42,259 |
| [Chapters needing date review](commencement-gaps.csv) | 26 |
| [Printed chapter dates and operative clauses](commencements.csv) | 27,109 |
| [Quoted definition candidates](defined-terms.csv) | 111,310 |
| [Explicit definition references](definition-links.csv) | 3,847 |
| [County extraction issues](county-gaps.csv) | 40 |
| [Possible reporter volume transcription errors](reporter-leads.csv) | 166 |
| [Follow-up on definitions, exceptions, fees and historical numbers](findings.csv) | 9,731 |
| [Amendment, history and timing language](amendments.csv) | 104,322 |
| [Same-number rule comparison](rule-changes.csv) | 9,196 |
| [Original municipal source gaps](municipal-gaps.csv) | 530 |
| [Additional city code gaps](city-code-gaps.csv) | 10,141 |
| [Ambiguous numbers excluded from unmatched citations](document-numbers.csv) | 105,679 |
| [Clackamas Health Centers authority sequence](clackamas-fees.csv) | 1,393 |
| [Portland policy retrieval or extraction issues](policy-gaps.csv) | 6 |
| [Portland list items and duplicate labels](portland-structure.csv) | 2,239 |
| [October rule placeholders](october-rule-gaps.csv) | 91 |
| [Identifier or status differences from lean-us-law](structure-gaps.csv) | 1,656 |
| [Rule numbers found in just one edition](rule-editions.csv) | 1,143 |
| [ExecutiveOrders documents with a recorded issue](ExecutiveOrders-sources.csv) | 0 |
| [CourtRules documents with a recorded issue](CourtRules-sources.csv) | 0 |
| [CourtArchive documents with a recorded issue](CourtArchive-sources.csv) | 0 |
