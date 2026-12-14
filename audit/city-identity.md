# Oregon city identity review

On December 14, 2026 we matched all **241 incorporated places** in the
[Oregon Blue Book](https://sos.oregon.gov/blue-book/government/Pages/cities.aspx)
to the incorporated cities and towns in the [2025 Census Oregon place file](https://www2.census.gov/geo/docs/maps-data/data/gazetteer/2025_Gazetteer/2025_gaz_place_41.txt).
The [reference list](oregon-places.csv) stores state, GEOID, GNIS and state
profile. Each GEOID begins with 41. We checked both municipal indexes
against the GNIS assignments and the separate LOCUS city index against
the Census GEOIDs. A correct identifier can accompany the wrong text.

## Corrections

* **The Dalles.** A directory link led to Dallas, Texas. We removed the
  119-page Chapter 51P comparison table, its five unmatched rows and its
  publication book. The [Oregon code](https://ecode360.com/TH5023)
  remains. Dallas, Oregon has its own separate collection.
* **Cove.** All 672 records in the earlier Cove book repeated Shady Cove,
  including the title in § 10.01. Shady Cove keeps its code. Cove now
  contains [12 city publications](cove-files.csv) from the
  [city ordinance directory](https://cityofcove.org/city-ordinances/).
  They include the charter, zoning, subdivisions, council rules and utility
  ordinances. This is partial document coverage. Eleven scans use OCR and
  one PDF has native text. The 142 pages need comparison with the images,
  especially the printed ordinance numbers. The keys follow the city's
  directory labels. Check amendments before relying on a particular edition.
* **Baker County.** Five county publications previously filed under Unity
  and one under Haines now belong to the [county book](../Portland/Corpus/LocalBakerCounty).
  Unity retains two city-specific documents hosted by the county. Haines
  retains its own charter. A county website can publish both kinds.
* **Directory corrections.** The active roster excludes the Hines code
  previously listed for Haines, the West Virginia Huntington code, the
  Dallas, Texas links, the stale Clatskanie homepage and Unity's generic
  county landing page. The [original browser survey](city-access.csv)
  retains rejected URLs for audit purposes. Use the [current roster](cities.csv)
  or the [task list](local-todo.csv) to resume collection.
* **Previous corrections.** Lakeside and Pendleton use the
  [Oregon source register](issuer-files.csv). Earlier releases and local
  indexes can still contain superseded records. Rebuild the search index
  before using these changes.

## How to interpret the evidence

The [city report](city-identity.csv) has one row per place. The
[book report](city-book-identity.csv) covers 868 groups of municipal
records, including core, expansion, archive, transportation, publisher
recovery, supporting publications and the separate LOCUS collection.
Counts overlap. Sample locations are repository paths with one-based
JSON Lines positions.

* In **226** city collections a record includes both the city name and
  an Oregon marker such as the state name or ORS. This is a screening
  signal. A reference to another place or a cited law can also match.
* For **four** clipped collections we traced the source documents.
  Greenhorn uses a [charter archived by the League of Oregon Cities](https://www.orcities.org/application/files/1115/7420/7324/Greenhorn_05.pdf).
  Long Creek and Monument use historical University of Oregon packets.
  Mosier uses its city-hosted municipal code PDF. See the sample column.
* **Nehalem and Sisters** have supporting publisher and directory evidence
  but limited standalone text. Nehalem has two overlapping copies of a
  [charter provision](https://nehalem.municipal.codes/Charter/30).
  Sisters has headings, contents and edition notes in the secondary extract.
  Compare it with the [Sisters, Oregon publisher](https://ecode360.com/SI4643).
  Neither extract supports a claim of complete code coverage.
* **Nine** places still lack a dedicated code book. See the [remaining
  cities](expansion-remaining.csv). Their Oregon identity is established.

We compared whole books across city names, inspected out-of-state place
and law references, and reviewed potential cross-city matches. Examples
include namesakes in local histories, references to Idaho standards,
corporate registrations, notary blocks and US 197
(The Dalles–California Highway). Those mentions alone cannot identify the
issuer. [Four Hillsboro LOCUS records](../supplements/locus/review/city-identity-flags.csv)
contain questionable map labels for North Carolina, Maryland or New Hampshire.
Check the original images before using these passages. They remain in the
separate supplement. The Scappoose franchise text also mentions a New Mexico
insurance requirement. Check Ordinance 918 against the signed text before
treating that language as a drafting issue.

The [offline verifier](../tools/city_identity.py) checks the reference
joins, source routes, city names, document evidence and hashes of the
ordered sources and texts. It compares text fingerprints independently
of publisher URL and record order to detect repeated books. No identical
city books remain. An identity review cannot certify every section,
attachment, OCR reading or adoption date.
