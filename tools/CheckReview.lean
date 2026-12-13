import MunicipalReview

open MunicipalReview

def main : IO Unit := do
  unless index == (← IO.FS.readFile "supplements/locus/review/evidence.jsonl") do
    throw (IO.userError "Rebuild MunicipalReview with the current municipal evidence")
  let mut n := 0
  let mut core := 0
  let mut candidates := 0
  for line in index.splitOn "\n" do
    if line.isEmpty then continue
    let e : Evidence ← IO.ofExcept (Lean.Json.parse line >>= Lean.fromJson?)
    unless !e.core.isEmpty && classify e == e.status do
      throw (IO.userError s!"Classification failed at {e.place} {e.citation}")
    n := n + 1
    core := core + e.core.size
    candidates := candidates + e.candidates.size
  unless n == 10663 && core == 10669 && candidates == 4145 do
    throw (IO.userError "Recheck edition totals")
  let some salem ← IO.ofExcept (lookup (.city "salem") "47.205")
    | throw (IO.userError "Salem duplicate missing")
  unless salem.secondary.size == 2 && classify salem.evidence == "duplicate" do
    throw (IO.userError "Duplicate was hidden")
  let some entry ← IO.ofExcept (lookup (.city "lebanon") "16.25.020")
    | throw (IO.userError "Missing Lebanon evidence")
  unless entry.secondary.size == 1 && !entry.evidence.ordinanceOverlap.isEmpty do
    throw (IO.userError "Missing ordinance evidence")
  let some archived ← IO.ofExcept (lookup (.city "aurora") "16.02.010")
    | throw (IO.userError "Missing Aurora evidence")
  unless archived.secondary.isEmpty && !archived.historical.isEmpty do
    throw (IO.userError "Missing archive text")
  IO.println s!"Checked {n} municipal keys, {core} missing entries, {candidates} secondary candidates"
