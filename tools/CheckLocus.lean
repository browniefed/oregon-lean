import LocusOR

open LocusOR

def main : IO Unit := do
  let mut n := 0
  for place in places do
    for book in place.books do
      for chunk in book.chunks do
        let mut count := 0
        for row in chunk.data.splitOn "\n" do
          if row.isEmpty then continue
          let e : Entry ← IO.ofExcept (Lean.Json.parse row >>= Lean.fromJson?)
          unless chunk.first ≤ e.citation && e.citation ≤ chunk.last && !e.source.isEmpty do
            throw (IO.userError s!"Invalid entry in {book.name}")
          count := count + 1
        unless count == chunk.count do throw (IO.userError s!"Incorrect count in {book.name}")
        n := n + count
  let salem ← IO.ofExcept (lookup (.city "salem") "1.010")
  unless salem.any (·.kind == "secondary") do throw (IO.userError "Missing Salem 1.010")
  IO.println s!"Checked {n} supplemental records across {places.size} places"
