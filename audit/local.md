# Oregon city, county and land-use sources

[Cities](cities.csv) and [counties](counties.csv) give the Lean slug and book names for each place. Empty book fields mean the corresponding collection has no imported publication. The [coverage report](coverage.md) counts jurisdictions with at least some text. No row certifies a complete code.

For the latest [combined city inventory](city-code-coverage.csv), see the
[100-city supplement](expansion.md). The original city and county spreadsheets
above remain the core release inventory.

## Finding a source

* Look up a printed city section with `Metro.lookup (.city "eugene") "9.0500"`. The book and key together determine the result. Duplicate numbers remain separate records. A heading with `missing_body` has no usable text.
* For individual enactments use the [city source register](city-sources.csv). Copy a nonempty `citation` into the same lookup. An `Index` key identifies a numbered link with no downloaded body. Its identifier comes from the URL. A `Publication` key comes from the first 16 hexadecimal digits of the PDF's SHA-256. The referring page, link label, URL, full digest and page counts support review.
* Use the [planning archive](planning-documents.csv) for dated development codes, comprehensive plans, zoning materials, adopted amendments and related records. Look up the full `UO 1794/…` key within the listed place. A `link` contains catalog information only. See [transportation](transportation.csv) for ODOT document keys. Dates in filenames and catalog entries can differ from adoption and effective dates.
* The [city PDF headings](city-headings.csv) point into the parent record's normalized text. Start offsets are inclusive and stop offsets exclusive, in Unicode characters. The reader matches repeated line-start numbers and opening words in selected code documents. It rejects short extracts and likely tables of contents. A `section_candidate` can include adjacent sections or miss part of the section. Inspect page images before relying on it.

## Gaps to check first

Salem has 2,375 numbered entries without body text in this snapshot. Lebanon has 1,119 and Ontario has 980. In the Salem archive even §1.010 has an empty content block. Verify the [heading gaps](city-code-gaps.csv) against the publisher before reporting a missing law. [Local citations to state law](local-priority.csv) is a smaller queue for readers comparing a city or county source to Oregon law.

The [source register](city-sources.csv) is broader than the Lean collection. For instance, numbered Albany ordinance and resolution links can be found with `Metro.findHeadings (.city "albany") "Ordinance 0001"`. A hit with kind `link` contains the title and URL only. Neither those links nor municipal home pages count toward text coverage.

## Who published what

The [Oregon Blue Book](https://sos.oregon.gov/blue-book/government/Pages/cities.aspx), [Census place gazetteer](https://www.census.gov/geographies/reference-files/time-series/geo/gazetteer-files.html) and [PSU municipal directory](https://www.pdx.edu/center-for-public-service/municipal-research-database) supply the roster and starting points. Directory URLs are leads. Some are stale or point to another site. Code identity comes from the Oregon GNIS place identifier in the archived partition. The [original regional index](municipal-index.csv) and [additional code index](city-code-index.csv) record document IDs and metadata for the pinned [American Municipal Law archive](https://huggingface.co/datasets/endomorphosis/american_municipal_law/tree/dfc6ba0b3f5c7aa556a8f7888e7471674ecbceda). General web-crawl rows are excluded. Dataset timestamps do not establish enactment. Consult [original gaps](municipal-gaps.csv) and [additional gaps](city-code-gaps.csv).

The site survey follows labeled public links through two levels, with selected additional starting points. Portland and Gresham have dedicated official readers. Large collections of individual resolutions and ordinances receive selective downloads. An `indexed_only` row is a lead with no retrieved file. HTML rows include directories and pages that require manual review. Unavailable URLs include timeouts, site restrictions and missing pages. A failed request says nothing about whether a law exists. Documents include charters, resolutions, fees, plans, code chapters and amendments from different dates. The label and content filters can miss documents or retain supporting material. OCR may misread a section number, a negation or a table. Image and blank page counts flag possible omissions.

The University of Oregon's [city](https://scholarsbank.uoregon.edu/communities/648c1146-3e19-4a74-b274-1352d2c92a98) and [county](https://scholarsbank.uoregon.edu/communities/e1ad1708-dcf0-4528-bdc6-6f808d3215a2) collections are historical. The index records selected titles, issue dates and item URLs. Text comes from repository derivatives, with a PDF fallback for selected scans. Some files contain cover pages, poor OCR or multiple volumes. `check_attachments` flags a mismatch between original and retained text counts. `rights_link`, `context_link` and `notice_link` are metadata-only entries. Unassigned items such as shared planning areas or former municipalities stay in the CSV. [ODOT's planning library](https://www.oregon.gov/ODOT/Planning/Pages/Local-Planning.aspx) adds transportation elements, system plans, drafts and related studies. Publications can overlap. Historical texts and plans retain document keys and cannot supply a missing current section by number.

Two county records merit follow-up. The [1996 Grant County plan](https://scholarsbank.uoregon.edu/items/23892794-ac0b-4a96-a3b2-ee97abf94d2c) cites Granite Ordinance 85-1 in a discussion of delegated planning authority. The [Gilliam County ordinance, section 4.040](https://cms3.revize.com/revize/gilliamnew/7.26.2022-GILLIAM%20COUNTY%20ZONING%20AND%20LAND%20DEVELOPMENT%20ORDINANCE.pdf#page=72) discusses Lonerock. [Planning leads](../Metro/Planning.lean) identify the county publications without assuming current delegation, geographic coverage or city adoption.

## Zoning and state materials

The [zoning crosswalk](zoning.csv) combines distinct published attributes from the [Oregon GIS Framework zoning layer](https://services8.arcgis.com/8PAo5HGmvRMlF2eU/arcgis/rest/services/Zoning/FeatureServer/0) and [Metro RLIS zoning layer](https://services2.arcgis.com/McQ0OlIABe29rJJy/arcgis/rest/services/Zoning/FeatureServer/1). Each layer defines its own classes. State records often lack a local code. Empty fields stay empty and blank codes cannot be looked up. A local label may have several matches. These data exclude boundaries, parcel assignments and overlay analysis. Check the current jurisdiction map and applicable ordinances for a site.

[Oregon's statewide goals](https://www.oregon.gov/lcd/OP/Pages/Goals.aspx) use the [July 2019 compilation](https://www.oregon.gov/lcd/Publications/compilation_of_statewide_planning_goals_July2019.pdf) split by its bookmarks. Goals include guidelines and supporting material. [DLCD model codes and guidance](https://www.oregon.gov/lcd/About/Pages/Model-Code.aspx) have a separate Lean collection. A model's presence supplies no evidence of adoption by a particular jurisdiction.

## Retrieval checks

The [2013 Tualatin transportation PDF](https://www.oregon.gov/odot/Planning/TPOD/tsp/city/city_of_tualatin_tsp_2013.pdf) yielded zero readable pages. The download matched the library's listed byte count. The [2025 plan](https://www.oregon.gov/odot/Planning/TPOD/tsp/city/city_of_tualatin_tsp_2025.pdf) has a separate record. The [city's amended plan exhibit](https://www.tualatinoregon.gov/sites/default/files/fileattachments/planning/page/4509/exhibit_9_-_amended_tualatin_transportation_system_plan.pdf) is another lead to check for the required edition. The two transportation items for Damascus and Pacific City remain unassigned in this incorporated-city catalog.

## County publications

[County sources](county-sources.csv) records direct documents, discovery
pages, secondary records and exclusions. [County index](county-index.csv)
preserves the archive's document IDs and [gaps](county-gaps.csv) identifies
missing or unverifiable entries. Clackamas uses the dedicated reader.
Other counties receive a separate book when text is available. A book can
contain individual ordinances, a dated compilation or parts of a code.
The [links used for discovery](../tools/county-links.json) cover all 36
counties. Deschutes, Douglas, Harney and Polk have historical planning
material but no dedicated code text in this edition.

* The archived Marion partition points to Banff, Alberta. Both attachments
  were excluded. The Marion book uses county-published documents.
* The [Sherman ordinance](https://www.shermancountyor.gov/DocumentCenter/View/449/Sherman-County-Zoning-Ordinance-DOCX)
  identifies a 1994 ordinance with a June 2003 revision. The download is
  a binary Word file despite the link label. Check subsequent amendments.
* [Wallowa's articles](https://www.wallowacounty.gov/240/Ordinance-Articles)
  include plans and technical standards. Article 32 did not yield sufficient
  readable text. Inspect the drawing and check later revisions.
* In county records, `secondary` means an archive import. `county_pdf`,
  `county_ocr` and `county_doc` distinguish direct documents and extraction
  methods. Documents are deduplicated by byte digest within each county.
  The text filters can retain supporting documents or proposed wording.
  Verify the signed ordinance, maps and operative dates independently.

For point and Portland parcel evidence see [live queries](../API.md#live-map-evidence).
They run separately from the static classification table. Intersection
results are dated observations and can change between service requests.

## Irrigon and published sections

[Irrigon's code directory](https://ci.irrigon.or.us/city-code/) links Title 1
through Title 10. The [title inventory](irrigon-titles.csv) identifies the
unavailable business licensing title and PDF extraction warnings in the
development code. Check the linked originals and any later ordinances. The
[charter](https://ci.irrigon.or.us/irrigon-charter/),
[ordinances](https://ci.irrigon.or.us/ordinances/) and
[resolutions](https://ci.irrigon.or.us/resolutions/) have their own
publication keys in `LocalIrrigon`. The city directory labels and page
counts are evidence of what was collected. They do not establish which
version applies today.

The [publication section table](publication-sections.csv) includes the
older repeated-heading candidates, numbered headings followed by likely
body text, and Irrigon title headings. A section can include neighboring
material when headings are missing. Verify the cited range against the PDF,
especially for OCR and tables. The [directory check](local-directories.csv)
and its [links](local-directory-links.csv) retain the original December 13
source search. Links require review before inclusion.
