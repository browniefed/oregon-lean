import Lean

/-! Experimental, single-condition checks. See Oregon/Building/README.md for
scope, source verification and the limits of the evidence supplied by callers. -/
namespace Oregon.Building
open Lean

inductive Rule where
  | panelDepth | applianceDepth | cleanoutWidth | parkingWidth | fireRoadWidth
  | officeCredits | roofLayerWeight
  deriving FromJson, ToJson, DecidableEq, Repr

structure Spec where
  edition : String
  citation : String
  scope : String
  excluded : String
  unit : String
  limit : Nat
  maximum : Bool := false
  deriving ToJson

def inches (n : Nat) := n * 25400

/-- Each rule selects a single branch. Scope confirmation includes the entire
printed scope below. A threshold is never supplied by the geometry adapter. -/
def spec : Rule → Spec
  | .panelDepth => ⟨"2026 OESC", "110.26(A)(1), Table 110.26(A)(1)",
    "Ordinary new enclosed panel, energized service, US customary basis, 1–150 V to ground",
    "Width, height, doors, dedicated space, replacements, elevators and special installations",
    "um", inches 36, false⟩
  | .applianceDepth => ⟨"2025 OMSC", "306.1",
    "Commercial appliance, level working space in front of control side, outside ORSC",
    "Width, removal path, listing, manufacturer instructions and location-specific rules",
    "um", inches 30, false⟩
  | .cleanoutWidth => ⟨"2026 OPSC", "707.9",
    "Unobstructed path from access to underfloor cleanout",
    "Height, front clearance, extension alternatives and other cleanout requirements",
    "um", inches 30, false⟩
  | .parkingWidth => ⟨"2025 ORS", "447.233(2)(c)",
    "Accessible parking stall at an affected building",
    "Access aisle, count, signs, obstructions and federal accessibility requirements",
    "um", inches 108, false⟩
  | .fireRoadWidth => ⟨"2025 OFC", "503.2.1, Yamhill County fire agencies inspection form",
    "Yamhill commercial fire access road, ordinary straight segment, no hydrant or aerial requirement",
    "Local changes, gates, turns, vertical clearance and alternative approvals",
    "um", inches 240, false⟩
  | .officeCredits => ⟨"2025 OEESC", "E301.7(b), Table 11.5.1-1",
    "Unadjusted office row, climate zone 4C, single use, whole credits",
    "Credit eligibility, adjustments, alterations, mixed uses and other energy requirements",
    "credits", 43, false⟩
  | .roofLayerWeight => ⟨"2025 OSSC (April 2026)", "3407.6.2 exception 2",
    "Sole increase from adding a second covering over a single layer, exception weight test only",
    "Load trigger, structural capacity, other exceptions and permission to reroof",
    "milli-lb/ft2", 3000, true⟩

structure Facts where
  rule : Rule
  subject : String
  evidenceRef : Option String := none
  edition : Option String := none
  scopeConfirmed : Option Bool := none
  exceptionsCleared : Option Bool := none
  coverageConfirmed : Option Bool := none
  unit : Option String := none
  measured : Option Nat := none
  uncertainty : Option Nat := none
  probeUm : Option Nat := none
  voltsToGround : Option Nat := none
  deriving FromJson, ToJson

inductive Status where
  | conditionMet | conditionFailed | missingEvidence | inapplicable | requiresReview
  deriving ToJson, DecidableEq, Repr

open Status

/-- Compare the entire closed interval, avoiding truncated subtraction. -/
def compareInterval (maximum : Bool) (limit value error : Nat) : Status :=
  if maximum then
    if value + error ≤ limit then conditionMet
    else if limit + error < value then conditionFailed else requiresReview
  else
    if limit + error ≤ value then conditionMet
    else if value + error < limit then conditionFailed else requiresReview

def needsProbe (r : Rule) := r == .panelDepth || r == .applianceDepth

inductive Stop where
  | missing | outside | review

def Stop.status : Stop → Status
  | .missing => missingEvidence
  | .outside => inapplicable
  | .review => requiresReview

def gate (f : Facts) : Option (Stop × String) :=
  let s := spec f.rule
  if f.subject.trimAscii.isEmpty || !f.evidenceRef.any (fun e => !e.trimAscii.isEmpty) then
    some (.missing, "Identify the subject and evidence source.")
  else if f.edition.isNone || f.scopeConfirmed.isNone then
    some (.missing, "Establish the applicable edition and listed scope.")
  else if f.edition != some s.edition then
    some (.review, "Edition outside the supported branch.")
  else if f.scopeConfirmed == some false then
    some (.outside, "Confirmed outside this branch.")
  else if f.exceptionsCleared.isNone then
    some (.missing, "Check exceptions and alternate methods.")
  else if f.exceptionsCleared != some true then
    some (.review, "Possible exception or alternate method.")
  else if f.rule == .panelDepth && f.voltsToGround.isNone then
    some (.missing, "Supply nominal voltage to ground.")
  else if f.rule == .panelDepth && !f.voltsToGround.any (fun v => 1 ≤ v && v ≤ 150) then
    some (.review, "Unsupported voltage range.")
  else if f.coverageConfirmed != some true || f.unit.isNone then
    some (.missing, "Confirm evidence coverage and units.")
  else if f.unit != some s.unit then some (.review, "Unexpected units.")
  else if needsProbe f.rule && !f.probeUm.any (fun p => s.limit ≤ p) then
    some (.missing, "Probe does not establish the required depth.")
  else if needsProbe f.rule && f.measured.any (fun m => m > f.probeUm.getD 0) then
    some (.review, "Measurement exceeds probe.")
  else none

def evaluate (f : Facts) : Status × String :=
  match gate f with
  | some (stop, reason) => (stop.status, reason)
  | none =>
    match f.measured, f.uncertainty with
    | some m, some e =>
      let s := spec f.rule
      let result := compareInterval s.maximum s.limit m e
      (result, if result == requiresReview then "Uncertainty spans the threshold."
               else "Only the listed numerical condition was compared.")
    | _, _ => (missingEvidence, "Supply measurement and uncertainty.")

theorem met_requires_evidence (f : Facts) (h : (evaluate f).1 = conditionMet) :
    gate f = none ∧ ∃ m e, f.measured = some m ∧ f.uncertainty = some e ∧
      (if (spec f.rule).maximum then m + e ≤ (spec f.rule).limit
       else (spec f.rule).limit + e ≤ m) := by
  unfold evaluate at h
  split at h
  · rename_i stop reason _
    cases stop <;> contradiction
  · rename_i hg
    refine ⟨hg, ?_⟩
    split at h
    · rename_i m e hm he
      refine ⟨m, e, hm, he, ?_⟩
      simp only [compareInterval] at h
      split at h <;> simp_all
      all_goals split at h <;> simp_all
    · contradiction

theorem failure_outside_interval (f : Facts) (h : (evaluate f).1 = conditionFailed) :
    gate f = none ∧ ∃ m e, f.measured = some m ∧ f.uncertainty = some e ∧
      (if (spec f.rule).maximum then (spec f.rule).limit + e < m
       else m + e < (spec f.rule).limit) := by
  unfold evaluate at h
  split at h
  · rename_i stop reason _
    cases stop <;> contradiction
  · rename_i hg
    refine ⟨hg, ?_⟩
    split at h
    · rename_i m e hm he
      refine ⟨m, e, hm, he, ?_⟩
      simp only [compareInterval] at h
      split at h <;> simp_all
      all_goals split at h <;> simp_all
      all_goals split at h <;> simp_all
    · contradiction

theorem minimum_monotone (limit a b e : Nat) (hab : a ≤ b)
    (h : compareInterval false limit a e = conditionMet) :
    compareInterval false limit b e = conditionMet := by
  simp only [compareInterval, Bool.false_eq_true, ↓reduceIte] at *
  split at h
  · rw [ite_eq_left (by omega)]
  · split at h <;> contradiction

def report (facts : Array Facts) : Except String Json := do
  if facts.isEmpty then throw "Supply at least one building check"
  let findings := facts.map fun f =>
    let (status, reason) := evaluate f
    Json.mkObj [("subject", toJson f.subject), ("rule", toJson f.rule),
      ("spec", toJson (spec f.rule)), ("status", toJson status), ("reason", toJson reason),
      ("measured", toJson f.measured), ("uncertainty", toJson f.uncertainty),
      ("evidenceRef", toJson f.evidenceRef)]
  return Json.mkObj [("findings", toJson findings), ("warning", toJson
    "Experimental. Caller verifies scope and evidence. No certification or permit decision.")]

end Oregon.Building
