import Metro.Catalog

namespace Metro
open Portland.Corpus

/-- Small local search results. Use the citation with Metro.lookup to read the record.
Multiple documents can share a citation, so retain the book and source for review. -/
structure Hit where
  book : String
  citation : String
  heading : String
  kind : String
  source : String
  deriving Repr

/-- Case-insensitive heading search in one local, district or federal collection. Includes historical and
link-only entries. An empty query gives no results. Limit the result size for large codes. -/
def findHeadings (place : Jurisdiction) (term : String) (limit : Nat := 50) :
    Except String (Array Hit) := do
  let some c := (localities ++ Oregon.additionalAuthorities).find? (·.jurisdiction == place)
    | throw s!"Unknown search jurisdiction {repr place}"
  let needle := term.trimAscii.toString.toLower
  if needle.isEmpty || limit == 0 then return #[]
  let mut hits := #[]
  for book in c.books do
    for chunk in book.chunks do
      for line in chunk.data.splitOn "\n" do
        if line.isEmpty then continue
        let row : Entry ← Lean.fromJson? (← Lean.Json.parse line)
        if row.heading.toLower.contains needle then
          hits := hits.push ⟨book.name, row.citation, row.heading, row.kind, row.source⟩
          if hits.size == limit then return hits
  return hits

end Metro
