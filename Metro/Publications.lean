import Metro.Catalog

namespace Metro.Publications
open Portland.Corpus

/-- A candidate in a published municipal PDF. OCR errors and uncertain section
boundaries remain possible. Check the linked edition before legal use. -/
structure Range where
  place : String
  document : String
  number : String
  method : String
  kind : String
  start : Nat
  stop : Nat
  url : String
  deriving Lean.FromJson, Lean.ToJson, Repr

private def index : String := include_str "Publications.jsonl"

def lookup (jurisdiction : Jurisdiction) (number : String) : Except String (Array (Range × Entry)) := do
  let some c := localities.find? (·.jurisdiction == jurisdiction) | throw "Unknown jurisdiction"
  let place ← match jurisdiction with
    | .city slug => pure ("city/" ++ slug)
    | .county slug => pure ("county/" ++ slug)
    | _ => throw "Expected city or county"
  let key := "{\"place\":" ++ (Lean.toJson place).compress ++ ","
  let mut hits := #[]
  for line in index.splitOn "\n" do
    if !line.startsWith key then continue
    let r : Range ← Lean.fromJson? (← Lean.Json.parse line)
    if r.number != number then continue
    let docs := (← c.lookup r.document).filter (fun e => e.source == r.url && e.kind == r.kind)
    if docs.size != 1 then throw "Unresolved publication"
    for e in docs do
      if r.start ≥ r.stop || r.stop > e.text.length then throw "Invalid publication range"
      let text := ((e.text.drop r.start).take (r.stop - r.start)).toString
      hits := hits.push (r, {e with text, kind := "publication_candidate"})
  return hits
end Metro.Publications
