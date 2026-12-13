import Metro.Catalog
import Metro.Expansion.Data

namespace Metro.Expansion
open Portland.Corpus

/-- Character offsets into one version of one publication, including the heading.
    A candidate is evidence for review, with no claim of currency or legal effect. -/
structure Range where
  number : String
  document : String
  kind : String
  start : Nat
  stop : Nat
  deriving Lean.FromJson, Lean.ToJson, Repr

def findCity (place : Jurisdiction) : Except String City := do
  let .city slug := place | throw "Expected city jurisdiction"
  let some city := cities.find? (·.slug == slug) | throw s!"Outside the expansion cohort: {slug}"
  return city

/-- Original source text, restricted to the documents selected for this city. -/
def document (place : Jurisdiction) (key : String) : Except String Entry := do
  let city ← findCity place
  unless city.documents.contains key do throw "Document outside city inventory"
  let entries ← if key.startsWith "Expansion " then city.captures.lookup key
                else lookupIn localities place key
  if entries.size != 1 then throw s!"Expected one source for {key}, got {entries.size}"
  let some entry := entries[0]? | throw "Missing source"
  return entry

def excerpt (r : Range) (entry : Entry) : Except String Entry := do
  unless entry.citation == r.document && entry.kind == r.kind do throw "Source mismatch"
  if r.start ≥ r.stop || r.stop > entry.text.length then throw "Invalid candidate range"
  return {entry with text := ((entry.text.drop r.start).take (r.stop - r.start)).toString}

/-- Look up the printed key within one city. Multiple sources and duplicate headings
    remain separate. Historical documents retain their original source kind. -/
def lookup (place : Jurisdiction) (number : String) : Except String (Array (Range × Entry)) := do
  let city ← findCity place
  let key := "{\"number\":" ++ (Lean.toJson number).compress ++ ","
  let mut results := #[]
  let mut cached : Option Entry := none
  for line in city.index.splitOn "\n" do
    if !line.startsWith key then continue
    let r : Range ← Lean.fromJson? (← Lean.Json.parse line)
    let entry ← match cached with
      | some prior => if prior.citation == r.document then pure prior else document place r.document
      | none => document place r.document
    cached := some entry
    results := results.push (r, ← excerpt r entry)
  return results

end Metro.Expansion
