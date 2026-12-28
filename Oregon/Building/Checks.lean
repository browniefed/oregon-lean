import Lean

/-! Experimental, single-condition checks. See Oregon/Building/README.md for
scope, source verification and the limits of the evidence supplied by callers. -/
namespace Oregon.Building
open Lean

inductive Rule where
  | panelDepth | applianceDepth | cleanoutWidth | parkingWidth | fireRoadWidth
  | cleanoutHeight | fireRoadHeight | applianceWidth
  | officeCredits | energyCredits | roofLayerWeight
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
  | .applianceWidth => ⟨"2025 OMSC", "306.1",
    "Commercial appliance, level control-side working space outside ORSC, width only",
    "Depth, removal path, listing, manufacturer instructions and location-specific rules",
    "um", inches 30, false⟩
  | .cleanoutHeight => ⟨"2026 OPSC", "707.9",
    "Vertical clearance on the specified underfloor cleanout route, customary basis",
    "Horizontal path, front clearance and extension alternatives",
    "um", inches 18, false⟩
  | .fireRoadHeight => ⟨"2025 OFC", "503.2.1, Yamhill County fire agencies inspection form",
    "Yamhill commercial fire access road, approved straight footprint, customary basis",
    "Width, local modifications, special apparatus, turns and alternative approvals",
    "um", inches 162, false⟩
  | .officeCredits => ⟨"2025 OEESC", "E301.7(b), Table 11.5.1-1",
    "Unadjusted office row, climate zone 4C, single use, whole credits",
    "Credit eligibility, adjustments, alterations, mixed uses and other energy requirements",
    "credits", 43, false⟩
  | .energyCredits => ⟨"2025 OEESC", "E301.7(b), Table 11.5.1-1",
    "Confirmed single use and climate zone, table footnotes checked, whole credits",
    "Credit eligibility, adjustments, alterations, mixed uses and other energy requirements",
    "credits", 0, false⟩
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
  useType : Option String := none
  climateZone : Option String := none
  deriving FromJson, ToJson

/-- 2025 OEESC E301.7(b). "Other" is a positive classification, never a fallback. -/
def energyCredits (useType zone : String) : Option Nat := do
  let pair ← match useType with
    | "Multifamily" => some (32, 41)
    | "HealthCare" => some (47, 47)
    | "HotelMotel" => some (42, 34)
    | "Office" => some (43, 42)
    | "Restaurant" => some (49, 49)
    | "Retail" => some (38, 36)
    | "Education" => some (41, 39)
    | "Warehouse" => some (30, 30)
    | "Other" => some (23, 23)
    | _ => none
  match zone with
  | "4C" => some pair.1
  | "5B" => some pair.2
  | _ => none

def energySelection (f : Facts) : Option Nat := do
  energyCredits (← f.useType) (← f.climateZone)

def selectedSpec (f : Facts) : Spec :=
  let s := spec f.rule
  if f.rule == Rule.energyCredits then
    { s with limit := (energySelection f).getD 0 }
  else s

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

def needsProbe (r : Rule) := r == .panelDepth || r == .applianceDepth ||
  r == .cleanoutHeight || r == .fireRoadHeight

inductive Stop where
  | missing | outside | review

def Stop.status : Stop → Status
  | .missing => missingEvidence
  | .outside => inapplicable
  | .review => requiresReview

def gate (f : Facts) : Option (Stop × String) :=
  let s := selectedSpec f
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
  else if f.rule == Rule.energyCredits && (f.useType.isNone || f.climateZone.isNone) then
    some (.missing, "Supply the building use and climate zone.")
  else if f.rule == Rule.energyCredits && (energySelection f).isNone then
    some (.review, "Unknown building use or climate zone.")
  else if f.rule == .officeCredits &&
      (f.useType.any (· != "Office") || f.climateZone.any (· != "4C")) then
    some (.review, "Conflicting office branch classification.")
  else if f.coverageConfirmed != some true || f.unit.isNone then
    some (.missing, "Confirm evidence coverage and units.")
  else if f.unit != some s.unit then some (.review, "Unexpected units.")
  else if needsProbe f.rule && !f.probeUm.any (fun p => s.limit ≤ p) then
    some (.missing, "Probe does not establish the required clearance.")
  else if needsProbe f.rule && f.measured.any (fun m => m > f.probeUm.getD 0) then
    some (.review, "Measurement exceeds probe.")
  else none

def evaluate (f : Facts) : Status × String :=
  match gate f with
  | some (stop, reason) => (stop.status, reason)
  | none =>
    match f.measured, f.uncertainty with
    | some m, some e =>
      let s := selectedSpec f
      let result := compareInterval s.maximum s.limit m e
      (result, if result == requiresReview then "Uncertainty spans the threshold."
               else "Only the listed numerical condition was compared.")
    | _, _ => (missingEvidence, "Supply measurement and uncertainty.")

theorem met_requires_evidence (f : Facts) (h : (evaluate f).1 = conditionMet) :
    gate f = none ∧ ∃ m e, f.measured = some m ∧ f.uncertainty = some e ∧
      (if (selectedSpec f).maximum then m + e ≤ (selectedSpec f).limit
       else (selectedSpec f).limit + e ≤ m) := by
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
      (if (selectedSpec f).maximum then (selectedSpec f).limit + e < m
       else m + e < (selectedSpec f).limit) := by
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
    let metadata := toJson (selectedSpec f)
    let metadata := if f.rule == Rule.energyCredits && (energySelection f).isNone then
      metadata.setObjVal! "limit" Json.null else metadata
    Json.mkObj [("subject", toJson f.subject), ("rule", toJson f.rule),
      ("spec", metadata), ("status", toJson status), ("reason", toJson reason),
      ("measured", toJson f.measured), ("uncertainty", toJson f.uncertainty),
      ("evidenceRef", toJson f.evidenceRef)]
  return Json.mkObj [("findings", toJson findings), ("warning", toJson
    "Experimental. Caller verifies scope and evidence. No certification or permit decision.")]

end Oregon.Building
