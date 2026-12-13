import Metro

open Metro.Expansion Portland.Corpus

def main : IO Unit := do
  unless cities.size == 100 do throw (IO.userError "Unexpected expansion cohort size")
  let mut provisions := 0
  let mut checked := 0
  let mut ranges := 0
  for city in cities do
    let place := Jurisdiction.city city.slug
    let some (_, book) := Metro.Expansion.books.find? (·.1 == city.slug)
      | throw (IO.userError s!"No dedicated book for {city.slug}")
    let #[chunk] := book.chunks | throw (IO.userError "Unexpected city book layout")
    unless chunk.data == (← IO.FS.readFile s!"Metro/Expansion/Books/{city.slug}.jsonl") do
      throw (IO.userError s!"Stale book for {city.slug}")
    let some first := (chunk.data.splitOn "\n").head? | throw (IO.userError city.slug)
    let e : Entry ← IO.ofExcept (Lean.Json.parse first >>= Lean.fromJson?)
    let standard ← IO.ofExcept (Metro.lookup place e.citation)
    unless standard.any (fun item => item.source == e.source && item.text == e.text &&
        item.kind == e.kind && !item.text.isEmpty) do
      throw (IO.userError s!"Standard lookup missed {city.slug} {e.citation}")
    provisions := provisions + book.size
    unless city.index == (← IO.FS.readFile s!"Metro/Expansion/Index/{city.slug}.jsonl") do
      throw (IO.userError s!"Stale index for {city.slug}")
    if city.documents.isEmpty || city.index.isEmpty then
      throw (IO.userError s!"No indexed source for {city.slug}")
    for chunk in city.captures.chunks do
      unless chunk.data == (← IO.FS.readFile s!"Metro/Expansion/Sources/{city.slug}.jsonl") do
        throw (IO.userError s!"Stale source for {city.slug}")
    let mut sources : Std.HashMap String (String × Nat) := {}
    for key in city.documents do
      let e ← IO.ofExcept (document place key)
      if e.citation != key || e.text.isEmpty || e.source.isEmpty || sources.contains key then
        throw (IO.userError s!"Invalid source {city.slug} {key}")
      sources := sources.insert key (e.kind, e.text.length)
      checked := checked + 1
    let mut sample := ""
    for line in city.index.splitOn "\n" do
      if line.isEmpty then continue
      let r : Range ← IO.ofExcept (Lean.Json.parse line >>= Lean.fromJson?)
      let some (kind, size) := sources[r.document]? | throw (IO.userError r.document)
      unless kind == r.kind && r.start < r.stop && r.stop ≤ size && !r.number.isEmpty do
        throw (IO.userError s!"Invalid range {city.slug} {r.document} {r.number}")
      if sample.isEmpty then sample := r.number
      ranges := ranges + 1
    let results ← IO.ofExcept (Metro.Expansion.lookup place sample)
    if results.isEmpty || results.any (fun (r,e) => r.number != sample || e.text.length != r.stop - r.start) then
      throw (IO.userError s!"Failed lookup for {city.slug} {sample}")
  let ashland ← IO.ofExcept (Metro.Expansion.lookup (.city "ashland") "1.04.010")
  unless ashland.any (fun (_, e) => e.text.contains "Definitions" && e.source.contains "ashland.municipal.codes") do
    throw (IO.userError "Missing Ashland definition")
  if let .ok _ := Metro.Expansion.lookup (.county "ashland") "1.04.010" then
    throw (IO.userError "County incorrectly accepted as a city")
  if let .ok _ := document (.city "bend") "UO 1794/15467" then
    throw (IO.userError "Cross-city document leak")
  IO.println s!"Checked {cities.size} cities, {checked} documents, {ranges} candidate ranges and {provisions} standard entries"
