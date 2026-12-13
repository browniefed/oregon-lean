import Metro

open Portland.Corpus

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
  let allBooks := Metro.localities.foldl (fun a c => a ++ c.books)
    (((Oregon.collection).books.push octoberRules) ++ Oregon.courtDocuments.books)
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
      (.city "portland","PCC 33.110.010","Purpose"),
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
  let h ← IO.ofExcept (Metro.lookup (.city "hillsboro") "2.04.010")
  unless h.size == 1 && h.any (·.kind == "missing_body") do
    throw (IO.userError "revisit missing Hillsboro text")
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
