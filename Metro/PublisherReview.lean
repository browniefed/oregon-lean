import Lean.Data.Json

/-! Publisher observations for missing municipal entries. An observation
does not establish that the text is complete or governs any fact pattern. -/
namespace Metro.PublisherReview

structure Observation where
  book : String
  document : String
  citation : String
  expected : String
  heading : String
  characters : Nat
  body : String
  source : String
  status : String
  deriving Lean.FromJson

def classify (r : Observation) : String :=
  if r.source.isEmpty then "unchecked"
  else if r.heading.isEmpty then "id_unconfirmed"
  else if r.heading != r.expected then "heading_differs"
  else if r.characters == 0 || r.body.isEmpty then "heading_only"
  else "body_observed"

theorem observed_requires_evidence (r : Observation)
    (h : classify r = "body_observed") :
    r.source.isEmpty = false ∧ r.heading.isEmpty = false ∧ r.heading = r.expected ∧
      0 < r.characters ∧ r.body.isEmpty = false := by
  simp [classify] at h
  split at h <;> simp_all
  split at h <;> simp_all
  split at h <;> simp_all
  omega

def index : String := include_str "../audit/publisher-review.jsonl"

/-- Keep every document sharing a printed citation in this book. -/
def lookup (book citation : String) : Except String (Array Observation) := do
  let mut rows := #[]
  let key := "{\"book\":" ++ (Lean.toJson book).compress ++ ","
  for line in index.splitOn "\n" do
    if !line.startsWith key then continue
    let r : Observation ← Lean.Json.parse line >>= Lean.fromJson?
    if r.book == book && r.citation == citation then rows := rows.push r
  return rows

end Metro.PublisherReview
