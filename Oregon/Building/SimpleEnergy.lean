import Oregon.Building.Garage

/-! Oregon BCD simplified building method worksheets. Failure of a
    worksheet eligibility condition leaves other methods open. -/
namespace Oregon.Building.SimpleEnergy
open Lean Equipment
open Garage (Reading)

inductive Check where
  | envelopeStories | envelopeGross | envelopeCurb | envelopeWindow | envelopeSky
  | hvacStories | hvacGross | lightingGross | lightingUse
  deriving DecidableEq

structure Record where
  recordRef : Option String := none
  recordConfirmed : Option Bool := none
  inventoryConfirmed : Option Bool := none
  checklistConfirmed : Option Bool := none
  projectConfirmed : Option Bool := none
  method : Option String := none
  alternateOrException : Option Bool := none
  tradeOff : Option Bool := none
  stories : Option Nat := none
  grossMilliFt2 : Option Reading := none
  useClass : Option String := none
  areaBasisConfirmed : Option Bool := none
  floorMilliFt2 : Option Reading := none
  useMilliFt2 : Option Reading := none
  curbsPresent : Option Bool := none
  minimumCurbMilliR : Option Reading := none
  verticalMm2 : Option Reading := none
  wallMm2 : Option Reading := none
  skylightMm2 : Option Reading := none
  roofMm2 : Option Reading := none
  deriving FromJson, ToJson, Inhabited

def method : Check → String
  | .hvacStories | .hvacGross => "hvac"
  | .lightingGross | .lightingUse => "lighting"
  | _ => "envelope"

def gross (x : Reading) : Finding :=
  if x.high < 25000000 then .met "The gross area is below the worksheet limit."
  else if x.low ≥ 25000000 then .failed "The gross area reaches or exceeds the worksheet limit."
  else .review "Resolve area uncertainty at the strict eligibility limit."

def proportion (part total : Reading) (pct : Nat) (minimum : Bool) : Finding :=
  if total.low == 0 || part.low > total.high then .review "Reconcile the reported areas."
  else if (if minimum then 100 * part.low ≥ pct * total.high else 100 * part.high ≤ pct * total.low)
    then .met "The full area interval satisfies the worksheet ratio."
  else if (if minimum then 100 * part.high < pct * total.low else 100 * part.low > pct * total.high)
    then .failed "The area interval falls outside the worksheet ratio."
  else .review "Resolve uncertainty at the area ratio."

theorem gross_sound (x : Reading) (a : Nat) (h : x.low ≤ a ∧ a ≤ x.high) :
    ((gross x).value = some 1 → a < 25000000) ∧
    ((gross x).value = some 0 → a ≥ 25000000) := by
  unfold gross
  repeat' split
  all_goals simp_all [Finding.value] <;> omega

theorem ratio_sound (x y : Reading) (a b pct : Nat) (m : Bool)
    (ha : x.low ≤ a ∧ a ≤ x.high) (hb : y.low ≤ b ∧ b ≤ y.high) :
    ((proportion x y pct m).value = some 1 →
      if m then 100*a ≥ pct*b else 100*a ≤ pct*b) ∧
    ((proportion x y pct m).value = some 0 →
      if m then 100*a < pct*b else 100*a > pct*b) := by
  have h₁ := Nat.mul_le_mul_left pct hb.1
  have h₂ := Nat.mul_le_mul_left pct hb.2
  cases m <;> simp [proportion]
  all_goals repeat' split
  all_goals simp_all [Finding.value] <;> omega

def evaluate (k : Check) (r : Record) : Option Finding := do
  guard (r.recordConfirmed == some true && r.inventoryConfirmed == some true &&
    r.checklistConfirmed == some true && r.recordRef.any (fun ref => !ref.trimAscii.isEmpty))
  let m ← r.method
  if !["hvac","envelope","lighting"].contains m then return .review "Select a BCD worksheet."
  if m != method k then return .outside "This is a different simplified method."
  if !(← r.projectConfirmed) then return .review "Verify the project and applicable method."
  if ← r.alternateOrException then return .review "Resolve alternative paths and exceptions."
  if m == "envelope" then
    if ← r.tradeOff then return .outside "Use the separate envelope trade-off review."
  let a ← r.grossMilliFt2
  guard (a.low > 0)
  if k == .hvacGross || k == .lightingGross || k == .envelopeGross then return gross a
  if k == .lightingUse then
    guard (r.areaBasisConfirmed == some true)
    if !["office","retail","school"].contains (← r.useClass) then
      return .review "Confirm one qualifying use without pooling categories."
    return proportion (← r.useMilliFt2) (← r.floorMilliFt2) 80 true
  let n ← r.stories
  guard (n > 0)
  if k == .hvacStories || k == .envelopeStories then
    if n > 2 then return .failed "The building exceeds the method story limit."
    return .met "The building fits the method story limit."
  if n > 2 || a.high ≥ 25000000 then return .review "Resolve method eligibility before reviewing the envelope."
  if k == .envelopeCurb then
    if !(← r.curbsPresent) then return .outside "No reviewed roof or skylight curbs."
    let x ← r.minimumCurbMilliR
    if x.low ≥ 5000 then return .met "The least insulated curb meets the worksheet minimum."
    if x.high < 5000 then return .failed "A curb falls below the worksheet insulation minimum."
    return .review "Verify the curb insulation rating."
  guard (r.areaBasisConfirmed == some true)
  if k == .envelopeWindow then return proportion (← r.verticalMm2) (← r.wallMm2) 40 false
  return proportion (← r.skylightMm2) (← r.roofMm2) 3 false

def metrics (k : Check) (r : Record) : Json :=
  match k with
  | .envelopeStories | .hvacStories => Json.mkObj [("stories",toJson r.stories), ("maximumStories",toJson 2)]
  | .envelopeCurb => Json.mkObj [("minimumCurbMilliR",toJson r.minimumCurbMilliR), ("requiredMilliR",toJson 5000)]
  | .envelopeWindow => Json.mkObj [("verticalMm2",toJson r.verticalMm2), ("wallMm2",toJson r.wallMm2), ("maximumPercent",toJson 40)]
  | .envelopeSky => Json.mkObj [("skylightMm2",toJson r.skylightMm2), ("roofMm2",toJson r.roofMm2), ("maximumPercent",toJson 3)]
  | .lightingUse => Json.mkObj [("useMilliFt2",toJson r.useMilliFt2), ("floorMilliFt2",toJson r.floorMilliFt2), ("minimumPercent",toJson 80)]
  | _ => Json.mkObj [("grossMilliFt2",toJson r.grossMilliFt2), ("exclusiveLimitMilliFt2",toJson 25000000)]

end Oregon.Building.SimpleEnergy
