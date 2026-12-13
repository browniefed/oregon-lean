import Metro.Catalog

namespace Metro.Historical
open Portland.Corpus

structure Range where
  place : String
  document : String
  number : String
  issued : String
  start : Nat
  stop : Nat
  deriving Lean.FromJson, Lean.ToJson, Repr

private def index : String := include_str "Historical.jsonl"

/-- A catalogue date is not an effective date. Keep every candidate for a printed number. -/
def lookup (where_ : Jurisdiction) (number : String) : Except String (Array (Range × Entry)) := do
  let some c := localities.find? (·.jurisdiction == where_) | throw "Unknown local jurisdiction"
  let place ← match where_ with
    | .city slug => pure ("city/" ++ slug)
    | .county slug => pure ("county/" ++ slug)
    | _ => throw "Expected city or county"
  let keyPrefix := "{\"place\":" ++ (Lean.toJson place).compress ++ ","
  let mut hits := #[]
  for line in index.splitOn "\n" do
    if !line.startsWith keyPrefix then continue
    let range : Range ← Lean.fromJson? (← Lean.Json.parse line)
    if range.number != number then continue
    for e in ← c.lookup range.document do
      let text := ((e.text.drop range.start).take (range.stop - range.start)).toString
      hits := hits.push (range, { e with text, kind := "historical_candidate" })
  return hits
end Metro.Historical
