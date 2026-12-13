import Oregon
import Portland.Corpus.CityCode
import Portland.Corpus.Charter
import Portland.Corpus.Zoning
import Portland.Corpus.ZoningSections
import Portland.Corpus.PolicyIndex
import Portland.Corpus.PolicyDocuments

namespace Portland.Corpus

def portland : Collection := ⟨.city "portland", #[cityCode, charter, zoning, zoningSections, policyIndex, policyDocuments]⟩

/-- Backwards-compatible Portland and Oregon lookup. The October OAR is opt-in. -/
def books : Array Book := portland.books ++ (Oregon.collection).books

def lookup (citation : String) : Except String (Array Entry) := do
  return (← portland.lookup citation) ++ (← Oregon.lookup citation)

/-- A match is about a printed identifier. Its legal effect requires separate review. -/
inductive MatchStatus where
  | absent | historical | multiple | present | missingBody | sectionCandidate
  deriving Repr, DecidableEq

def classify (hits : Array Entry) : MatchStatus :=
  if hits.isEmpty then .absent
  else if hits.all (·.kind == "history") then .historical
  else if hits.size > 1 then .multiple
  else if hits.all (·.kind == "missing_body") then .missingBody
  else if hits.all (·.kind == "section_candidate") then .sectionCandidate
  else .present

theorem absent_iff_empty (hits : Array Entry) :
    classify hits = .absent ↔ hits.isEmpty = true := by
  unfold classify
  split
  · simp_all
  · split
    · simp_all
    · split
      · simp_all
      · split
        · simp_all
        · split <;> simp_all

/-- Check that the cited string still occurs in the specified source snapshot
before classifying its target. A changed source is a separate failure. -/
def checkReference (origin printed target : String) : Except String MatchStatus := do
  let sources ← lookup origin
  unless sources.any (fun row => row.text.contains printed) do
    throw s!"Cannot reproduce reference {printed} in {origin}"
  return classify (← lookup target)

end Portland.Corpus
