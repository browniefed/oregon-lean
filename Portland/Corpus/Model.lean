import Lean.Data.Json

/-! Source records are a snapshot of publications, with no presumption of legal effect. -/

namespace Portland.Corpus

structure Entry where
  citation : String
  heading : String
  source : String
  text : String
  kind : String
  deriving Repr, Lean.FromJson, Lean.ToJson

structure Chunk where
  first : String
  last : String
  count : Nat
  data : String

structure Book where
  name : String
  chunks : Array Chunk

def Book.size (b : Book) : Nat := b.chunks.foldl (fun n c => n + c.count) 0

/-- Keep every published version, including duplicate numbers and historical notes. -/
def Book.lookup (b : Book) (citation : String) : Except String (Array Entry) := do
  let keyPrefix := "{\"citation\":" ++ (Lean.toJson citation).compress ++ ","
  let mut found := #[]
  for c in b.chunks do
    if c.first ≤ citation && citation ≤ c.last then
      for line in c.data.splitOn "\n" do
        if line.startsWith keyPrefix then
          let entry : Entry ← Lean.fromJson? (← Lean.Json.parse line)
          found := found.push entry
  return found

end Portland.Corpus

namespace Portland.Corpus

/-- Slugs distinguish cities and counties with the same name. -/
inductive Jurisdiction where
  | oregon
  | federal
  | district (slug : String)
  | city (slug : String)
  | county (slug : String)
  deriving Repr, DecidableEq

structure Collection where
  jurisdiction : Jurisdiction
  books : Array Book

def Collection.lookup (s : Collection) (citation : String) : Except String (Array Entry) := do
  let mut hits := #[]
  for b in s.books do hits := hits ++ (← b.lookup citation)
  return hits

/-- An unregistered place is different from a missing citation in a known place. -/
def lookupIn (catalogue : Array Collection) (place : Jurisdiction) (key : String) :
    Except String (Array Entry) := do
  let some c := catalogue.find? (·.jurisdiction == place)
    | throw s!"Unknown jurisdiction {repr place}"
  c.lookup key

end Portland.Corpus
