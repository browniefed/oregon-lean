import Metro
import LocusOR

/-! Explicit import for comparing local editions. LOCUS data is CC BY-NC 4.0.
See supplements/locus/README.md for attribution and scope. -/
namespace MunicipalReview

open Portland.Corpus

structure Archive where
  document : String
  start : Nat
  stop : Nat
  deriving Lean.FromJson

structure Evidence where
  place : String
  citation : String
  core : Array Lean.Json
  candidates : Array String
  archive : Array Archive
  ordinanceOverlap : Array Lean.Json
  check2026 : Array Lean.Json
  chapterReview : Array Lean.Json
  chapterUrl : String
  status : String
  deriving Lean.FromJson

/-- A review category never asserts that a text is current or legally controlling. -/
def classify (e : Evidence) : String :=
  if e.core.size > 1 || e.candidates.size > 1 then "duplicate"
  else if !e.check2026.isEmpty then "check_2026_table"
  else if !e.chapterReview.isEmpty then "chapter_review"
  else if !e.ordinanceOverlap.isEmpty then "ordinance_overlap"
  else if !e.candidates.isEmpty then "heading_match"
  else if !e.archive.isEmpty then "archive_only"
  else "no_match"

theorem duplicate_first (e : Evidence) (h : e.candidates.size > 1) :
    classify e = "duplicate" := by simp [classify, h]

theorem alert_precedes_overlap (e : Evidence) (h : e.check2026.isEmpty = false) :
    classify e ≠ "ordinance_overlap" := by
  simp [classify, h]
  split <;> decide

def index : String := include_str "supplements/locus/review/evidence.jsonl"

structure Comparison where
  evidence : Evidence
  secondary : Array LocusOR.Entry
  historical : Array (Metro.Historical.Range × Entry)

/-- Preserve source identity and jurisdiction, including duplicate section numbers. -/
def lookup (place : Jurisdiction) (number : String) : Except String (Option Comparison) := do
  let (key, other) ← match place with
    | .city slug => pure ("city/" ++ slug, LocusOR.Jurisdiction.city slug)
    | .county slug => pure ("county/" ++ slug, LocusOR.Jurisdiction.county slug)
    | _ => throw "Expected city or county"
  unless Metro.localities.any (·.jurisdiction == place) do throw "Unknown local jurisdiction"
  let p := "{\"place\":" ++ (Lean.toJson key).compress ++ ",\"citation\":" ++ (Lean.toJson number).compress ++ ","
  for line in index.splitOn "\n" do
    if !line.startsWith p then continue
    let e : Evidence ← Lean.fromJson? (← Lean.Json.parse line)
    unless e.place == key && e.citation == number && classify e == e.status do
      throw "Inconsistent review row"
    let mut secondary := #[]
    if !e.candidates.isEmpty then
      secondary := (← LocusOR.lookup other number).filter (fun r => e.candidates.contains r.source)
      unless secondary.size == e.candidates.size do throw "Missing supplemental record"
    let mut historical := #[]
    if !e.archive.isEmpty then
      historical := (← Metro.Historical.lookup place number).filter fun (r, _) =>
        e.archive.any fun a => a.document == r.document && a.start == r.start && a.stop == r.stop
      unless historical.size == e.archive.size do throw "Missing archive record"
    return some ⟨e, secondary, historical⟩
  return none

/-- SHA-256 comparisons of whitespace-normalized text in two publications. -/
structure Fingerprint where
  book : String
  citation : String
  source : String
  publisher : String
  ambiguous : Bool
  published : String
  supplemental : String
  status : String
  deriving Lean.FromJson

def compareText (r : Fingerprint) : String :=
  if r.ambiguous then "ambiguous"
  else if r.published.isEmpty then "unavailable"
  else if r.published == r.supplemental then "same_text"
  else "different_text"

theorem same_requires_unique_digest (r : Fingerprint)
    (h : compareText r = "same_text") :
    r.ambiguous = false ∧ r.published.isEmpty = false ∧ r.published = r.supplemental := by
  simp [compareText] at h
  split at h <;> simp_all
  split at h <;> simp_all

def fingerprints : String := include_str "supplements/locus/review/publisher-comparison.jsonl"

def comparePublisher (book citation : String) : Except String (Array Fingerprint) := do
  let mut rows := #[]
  let key := "{\"book\":" ++ (Lean.toJson book).compress ++ ",\"citation\":" ++
    (Lean.toJson citation).compress ++ ","
  for line in fingerprints.splitOn "\n" do
    if !line.startsWith key then continue
    let r : Fingerprint ← Lean.Json.parse line >>= Lean.fromJson?
    unless r.book == book && r.citation == citation && r.status == compareText r do
      throw "Inconsistent publisher comparison"
    rows := rows.push r
  return rows

end MunicipalReview
