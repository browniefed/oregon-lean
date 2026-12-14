import Metro

open Portland.Corpus

example : Metro.Sections.CityEugene.«s1.005».id ≠
    Metro.Sections.CityDallas.«s1.005».id := by decide

def verifyBook (b : Book) : IO Unit := do
  let mut last := ""
  for c in b.chunks do
    let mut count := 0
    for line in c.data.splitOn "\n" do
      if line.isEmpty then continue
      let entry : Entry ← IO.ofExcept (Lean.fromJson? (← IO.ofExcept (Lean.Json.parse line)))
      if count == 0 && c.first != entry.citation then throw (IO.userError "Incorrect first key")
      if entry.citation < last || entry.text.isEmpty || !entry.source.startsWith "https://" then
        throw (IO.userError s!"Bad record {entry.citation}")
      if !line.startsWith ("{\"citation\":" ++ (Lean.toJson entry.citation).compress ++ ",") then
        throw (IO.userError s!"Noncanonical key for {entry.citation}")
      count := count + 1
      last := entry.citation
    if last != c.last || count != c.count then throw (IO.userError s!"Bad chunk {c.first}")

/-- Reproduce the unusual increasing sequence without inferring a correction. -/
def verifyFeeTable : IO Unit := do
  let entries ← IO.ofExcept (clackamas.lookup "CCC Appendix A")
  let #[fees] := entries | throw (IO.userError "Missing Clackamas fee schedule")
  let mut numbers := #[]
  for line in fees.text.splitOn "\n" do
    let _ :: tail := line.splitOn "Code §1.01." | continue
    for suffix in tail do
      let digits := (suffix.takeWhile Char.isDigit).toString
      let some n := digits.toNat? | continue
      if n > 90 then numbers := numbers.push n
  unless numbers.size == 1393 && numbers[0]? == some 91 && numbers.back? == some 1540 do
    throw (IO.userError "Recheck fee schedule sequence")
  let mut previous := 90
  for n in numbers do
    unless n > previous && n != 100 do throw (IO.userError "Recheck Title 1 citations")
    previous := n
  for c in clackamas.chunks do
    for line in c.data.splitOn "\n" do
      unless line.startsWith "{\"citation\":\"1.01." do continue
      let r : Entry ← IO.ofExcept (Lean.fromJson? (← IO.ofExcept (Lean.Json.parse line)))
      if let some n := (r.citation.drop 5).toString.toNat? then
        if numbers.contains n then throw (IO.userError s!"Found fee authority {r.citation}")

def main (args : List String) : IO Unit := do
  verifyFeeTable
  let old ← IO.ofExcept (Oregon.Printed.lookup "ORS 105.136" 740251)
  let current ← IO.ofExcept (Oregon.Printed.lookup "ORS 105.136" 740252)
  unless old.isSome && current.isSome && old.map (·.text) != current.map (·.text) do
    throw (IO.userError "Printed transition failed")
  for (key, first, stop, i) in Oregon.Printed.intervals do
    unless Oregon.Printed.index? key first == some i &&
        (stop == 0 || (first < stop &&
         Oregon.Printed.index? key (stop - 1) == some i &&
         (Oregon.Printed.index? key stop).isSome &&
         Oregon.Printed.index? key stop != some i)) do
      throw (IO.userError s!"Invalid printed interval for {key} at {first}")
  for (place, book) in Metro.Recovered.books do
    let some part := book.chunks[0]? | throw (IO.userError book.name)
    let localHits ← IO.ofExcept (Metro.lookup place part.first)
    let recovered ← IO.ofExcept (book.lookup part.first)
    unless !recovered.isEmpty && recovered.all (fun e => localHits.any (fun x =>
        x.kind == e.kind && x.source == e.source && x.text == e.text)) do
      throw (IO.userError s!"Recovered body lookup failed for {book.name}")
  let historical ← IO.ofExcept (Metro.Historical.lookup (.county "deschutes") "18.04.010")
  unless historical.any (fun (range,e) => range.issued == "2008-02" &&
      e.kind == "historical_candidate" && e.text.contains "Deschutes County Zoning Ordinance") do
    throw (IO.userError "Historical Deschutes section or date changed")
  let allBooks := (Metro.localities ++ Oregon.additionalAuthorities).foldl (fun a c => a ++ c.books)
    (((Oregon.collection).books.push octoberRules) ++ Oregon.courtDocuments.books ++ Oregon.planningGuidance.books)
  unless Metro.localities.size == 277 &&
      (Metro.localities.toList.map (·.jurisdiction)).eraseDups.length == 277 do
    throw (IO.userError "Expected separate collections for 241 cities and 36 counties")
  unless allBooks.size == (allBooks.toList.map (·.name)).eraseDups.length do
    throw (IO.userError "Duplicate book registration")
  if args.contains "--all" then
    let mut listed := 0
    for item in ← System.FilePath.readDir "Portland/Corpus" do
      if ← (item.path / "manifest.json").pathExists then
        listed := listed + 1
        unless allBooks.any (·.name == item.fileName) do
          throw (IO.userError s!"Unregistered book {item.fileName}")
    for item in ← System.FilePath.readDir "Metro/Expansion/Books" do
      if item.path.extension == some "jsonl" then
        let name := "CitySupplement/" ++ (item.fileName.dropEnd 6).toString
        unless allBooks.any (·.name == name) do
          throw (IO.userError s!"Unregistered supplemental book {name}")
        listed := listed + 1
    for item in ← System.FilePath.readDir "Metro/Recovered" do
      if item.path.extension == some "jsonl" then
        let name := "Recovered/" ++ (item.fileName.dropEnd 6).toString
        let some b := allBooks.find? (·.name == name) | throw (IO.userError name)
        let #[chunk] := b.chunks | throw (IO.userError name)
        unless chunk.data == (← IO.FS.readFile item.path) do throw (IO.userError s!"Stale {name}")
        listed := listed + 1
    unless listed == allBooks.size do throw (IO.userError "Missing book manifest or supplement")
  for b in allBooks do
    if args.contains "--all" then verifyBook b
    IO.println s!"{b.name} {b.size}"
  for (key, needle) in [("PCC 30.01.085", "relocation assistance"), ("Charter 1-101", "Portland"),
                        ("ORS 90.300", "security deposit"), ("OAR 101-001-0000", "Notice"),
                        ("Or Const ARTICLE I", "Natural rights"), ("ORCP 1", "Scope"),
                        ("Or Laws 2026 c.1", "1599"), ("PCC 33.110", "Zone"),
                        ("Policy HOU-3.05", "Relocation")] do
    let entries ← IO.ofExcept (lookup key)
    unless entries.any (fun e => e.citation == key && e.text.contains needle) do
      throw (IO.userError s!"Missing expected text in {key}")
  unless (← IO.ofExcept (lookup "PCC 33.830")).size == 2 do
    throw (IO.userError "lost duplicate zoning citation")
  unless (← IO.ofExcept (lookup "ORS 999.999")).isEmpty do
    throw (IO.userError "unexpected match")
  for (origin, printed, target) in [
      ("PCC 29.60.070", "22.20.030", "PCC 22.20.030"),
      ("PCC 30.01.095", "3.102.090", "PCC 3.102.090"),
      ("PCC 16.30.310", "16.30.400", "PCC 16.30.400"),
      ("PCC 16.30.530", "16.30.400", "PCC 16.30.400"),
      ("ORS 109.287", "107.767", "ORS 107.767"),
      ("ORS 459A.321", "359A.320", "ORS 359A.320"),
      ("ORS 701.529", "703.532", "ORS 703.532")] do
    unless (← IO.ofExcept (checkReference origin printed target)) == .absent do
      throw (IO.userError s!"Revisit {origin} in the review memo")
  for (origin, printed, target) in [
      ("PCC 30.01.087", "90.300", "ORS 90.300"),
      ("PCC 30.01.087", "30.01.086", "PCC 30.01.086")] do
    unless (← IO.ofExcept (checkReference origin printed target)) == .present do
      throw (IO.userError s!"Expected one match for {target}")

  for (place,key,needle) in [
      (Jurisdiction.city "beaverton","1.01.010","Beaverton Code"),
      (.city "hillsboro","1.01.010","Hillsboro Municipal Code"),
      (.city "happy-valley","1.04.010","Definitions"),
      (.county "clackamas","1.01.090","Fees"),
      (.city "gresham","1.05.010","Definitions"),
      (.city "sisters","Charter 2","Deschutes County, Oregon"),
      (.city "sisters","1.05.010","city of Sisters, Oregon"),
      (.city "sisters","2.2.100","Residential District"),
      (.city "portland","PCC 33.110.010","Purpose"),
      (.city "eugene","9.0500","Definitions"),
      (.city "north-bend","18.04.030","definitions"),
      (.county "grant","UO 1794/8738","Granite"),
      (.oregon,"Planning Goal 10","Housing"),
      (.oregon,"UTCR 2026","UNIFORM TRIAL COURT RULES"),
      (.oregon,"SLR 2026 Clackamas","Fifth Judicial District"),
      (.oregon,"Or Laws 2025S1 c.1","CHAPTER 1")] do
    let results ← IO.ofExcept (Metro.lookup place key)
    unless results.size == 1 && results.any (·.text.contains needle) do
      throw (IO.userError s!"Check jurisdiction or citation {repr place} {key}")
  if let .ok _ := Metro.lookup (.city "clackamas") "1.01.090" then
    throw (IO.userError "county matched as a city")
  unless (← IO.ofExcept (Metro.lookup .oregon "PCC 30.01.085")).isEmpty do
    throw (IO.userError "municipal result in state lookup")
  for (city, key, marker) in [
      ("cove", "Charter 2020", "Cove, Union County, Oregon"),
      ("cove", "Ordinance 1984-3", "City of Cove, Oregon"),
      ("shady-cove", "10.01", "Shady Cove City Code"),
      ("lakeside", "10.01", "Lakeside City Code"),
      ("pendleton", "3.10", "Middle Housing Options"),
      ("pendleton", "3.08", "Temporary Storage"),
      ("pendleton", "16.01", "Purpose. This Section"),
      ("eugene", "4.080", "Noise Disturbance"),
      ("eugene", "4.125", "section 4.135"),
      ("eugene", "4.979", "Motor Assisted Scooter Sales"),
      ("eugene", "4.990", "500 fine or 30 days")] do
    let actual ← IO.ofExcept (Metro.lookup (.city city) key)
    unless actual.any (fun e => e.text.contains marker && e.kind != "missing_body") do
      throw (IO.userError s!"Review corrected Oregon source {city} {key}")
  for (city, key) in [("cove", "10.01"), ("the-dalles", "Publication 55f71bf8895cb55f"),
                      ("unity", "Publication 3573496d8a08237c"), ("haines", "Publication 022ca433d20878e0")] do
    unless (← IO.ofExcept (Metro.lookup (.city city) key)).isEmpty do
      throw (IO.userError s!"Wrong issuer at {city} {key}")
  unless (← IO.ofExcept (Metro.lookup (.county "baker") "Publication 022ca433d20878e0")).size == 1 do
    throw (IO.userError "Baker County ordinance missing")
  let bakerRanges ← IO.ofExcept (Metro.Publications.lookup (.county "baker") "4.1")
  unless bakerRanges.any (fun (r, _) => r.document == "Publication 022ca433d20878e0") &&
      (← IO.ofExcept (Metro.Publications.lookup (.city "haines") "4.1")).isEmpty do
    throw (IO.userError "Rebuild the publication index for Baker County")
  let h ← IO.ofExcept (Metro.lookup (.city "hillsboro") "2.04.010")
  unless h.size == 2 && h.any (·.kind == "missing_body") &&
      h.any (fun e => e.kind == "publisher_match" && e.text.contains "Municipal Judge") do
    throw (IO.userError "Check Hillsboro publisher text and original gap")
  for city in ["granite", "lonerock"] do
    let #[lead] := Metro.planningLeads (.city city) | throw (IO.userError "Missing county lead")
    let docs ← IO.ofExcept (Metro.lookup lead.publisher lead.key)
    unless docs.any (·.text.contains lead.passage) &&
        (← IO.ofExcept (Metro.lookup (.city city) lead.key)).isEmpty do
      throw (IO.userError s!"Check county source for {city}")
  let irr ← IO.ofExcept (Metro.Publications.lookup (.city "irrigon") "10-2A-1")
  unless irr.any (fun (r,e) => r.document == "Title 10" && e.text.contains "10-2A-1") do
    throw (IO.userError "Check Irrigon development code")
  let unavailable ← IO.ofExcept (Metro.lookup (.city "irrigon") "Title 3")
  unless unavailable.size == 1 && unavailable.all (·.kind == "link") do
    throw (IO.userError "Recheck Irrigon Title 3 source coverage")
  let published ← IO.ofExcept (Metro.Publications.lookup (.city "adams") "1.2.100")
  unless published.any (fun (r,e) => r.method == "repeated_heading" &&
      e.kind == "publication_candidate" && e.text.startsWith "1.2.100") do
    throw (IO.userError "Check Adams municipal publication range")
  let stayton ← IO.ofExcept (Metro.lookup (.city "stayton") "1.04.210")
  unless stayton.any (fun e => e.kind == "section_candidate" && e.text.contains "DEFINITIONS") do
    throw (IO.userError "Stayton section candidate")
  for (place,key,kind) in [(Jurisdiction.federal,"42 USC 3604","federal_text"),
      (.federal,"24 CFR 100.50","federal_rule"),
      (.county "wallowa","County document 7f5ed9c5e7cde8f8","county_pdf"),
      (.oregon,"360 Or 1","opinion"), (.oregon,"LUBA 2026-042","opinion"),
      (.district "trimet","TriMet Chapter 1","district_document")] do
    unless (← IO.ofExcept (Metro.lookup place key)).any (·.kind == kind) do
      throw (IO.userError s!"Missing evidence {key}")
  let albany ← IO.ofExcept (Metro.findHeadings (.city "albany") "Ordinance 0001")
  unless albany.any (·.kind == "link") do throw (IO.userError "Missing Albany index link")
  let matchesFound ← IO.ofExcept (Metro.findHeadings (.city "eugene") " DEFINITIONS " 1)
  unless matchesFound.size == 1 &&
      (← IO.ofExcept (Metro.findHeadings (.city "eugene") " ")).isEmpty do
    throw (IO.userError "Heading search or result bound")
  for n in [1:20] do
    let goal ← IO.ofExcept (Oregon.lookup s!"Planning Goal {n}")
    unless goal.size == 1 && goal.any (·.kind == "goal_compilation") do
      throw (IO.userError s!"Missing statewide goal {n}")
  unless (← IO.ofExcept (Oregon.lookup "DLCD Small cities")).isEmpty &&
      (← IO.ofExcept (Oregon.planningGuidance.lookup "DLCD Small cities")).size == 1 do
    throw (IO.userError "Planning guidance scope")
  unless (Oregon.Zoning.lookup (.city "portland") "CE").any (·.classCode == "MUR6") &&
      (Oregon.Zoning.lookup (.city "dundee") "CBD").any (·.classCode == "CC") &&
      (Oregon.Zoning.lookup (.city "dundee") "").isEmpty do
    throw (IO.userError "Review local zoning classifications")
  let policies ← IO.ofExcept (policyDocuments.lookup "Policy HOU-3.05")
  unless policies.any (·.kind == "policy_page") && policies.any (fun e => e.kind == "pdf" || e.kind == "ocr") do
    throw (IO.userError "Check HOU-3.05 page and attachment")
  let jan ← IO.ofExcept (Oregon.lookup "OAR 101-001-0000")
  let oct ← IO.ofExcept (Oregon.lookup "OAR 101-001-0000" .october2026)
  unless jan.size == 1 && oct.size == 1 && jan.any (·.kind == "pdf") && oct.any (·.kind == "secondary") do
    throw (IO.userError "editions were merged")
  unless (← IO.ofExcept (Oregon.lookup "OAR 165-020-0125" .october2026)).size == 5 do
    throw (IO.userError "lost repeated printed OAR identifier")
  IO.println s!"Checked {allBooks.size} books, {allBooks.foldl (fun n b => n + b.size) 0} records"
