import MunicipalReview

open Metro.PublisherReview

def main : IO Unit := do
  unless index == (← IO.FS.readFile "audit/publisher-review.jsonl") &&
      MunicipalReview.fingerprints == (← IO.FS.readFile "supplements/locus/review/publisher-comparison.jsonl") do
    throw (IO.userError "Rebuild the Lean modules with the current publisher indexes")
  let mut count := 0
  let mut observed := 0
  for line in index.splitOn "\n" do
    if line.isEmpty then continue
    let r : Observation ← IO.ofExcept (Lean.Json.parse line >>= Lean.fromJson?)
    unless classify r == r.status && (r.characters == 0) == r.body.isEmpty do
      throw (IO.userError s!"Inconsistent publisher evidence at {r.book} {r.document}")
    count := count + 1
    if r.status == "body_observed" then observed := observed + 1
  let repeated ← IO.ofExcept (lookup "CityToledo" "17.24.020")
  unless repeated.size == 2 && count == 10695 && observed == 4783 do
    throw (IO.userError "Recheck municipal gap coverage and duplicate IDs")
  let mut candidates := 0
  for line in MunicipalReview.fingerprints.splitOn "\n" do
    if line.isEmpty then continue
    let r : MunicipalReview.Fingerprint ← IO.ofExcept (Lean.Json.parse line >>= Lean.fromJson?)
    unless MunicipalReview.compareText r == r.status do
      throw (IO.userError s!"Inconsistent digest comparison at {r.book} {r.citation}")
    candidates := candidates + 1
  unless candidates == 4145 do throw (IO.userError "Review LOCUS candidate coverage")
  IO.println s!"Checked {count} publisher review records, {observed} with matching headings and body evidence"
