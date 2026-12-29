import Oregon.Building.Garage

/-! 2023 ORSC R324.6.1–7. One reviewed rooftop photovoltaic installation. -/
namespace Oregon.Building.PvLocation
open Lean Equipment
open Garage (Reading)

inductive Check where
  | zoning | flood | egress | escape | light | ventilation | features
  | equipment | mechanical | drainage | valleySupports | valleyHeight
  deriving DecidableEq

structure Record where
  recordRef : Option String := none
  recordConfirmed : Option Bool := none
  inventoryConfirmed : Option Bool := none
  rooftopPv : Option Bool := none
  otherException : Option Bool := none
  basis : Option String := none
  zoningVerified : Option Bool := none
  floodHazard : Option Bool := none
  floodCompliant : Option Bool := none
  egressClear : Option Bool := none
  escapeClear : Option Bool := none
  lightPreserved : Option Bool := none
  ventilationPreserved : Option Bool := none
  featuresFunctional : Option Bool := none
  hasEquipment : Option Bool := none
  clearanceUm : Option Reading := none
  planDistanceVerified : Option Bool := none
  mechanicalVerified : Option Bool := none
  drainageClear : Option Bool := none
  valleyPresent : Option Bool := none
  supportsOrPenetrations : Option Bool := none
  nearestSupportUm : Option Reading := none
  valleyExtension : Option Bool := none
  extensionLimitVerified : Option Bool := none
  verticalGapUm : Option Reading := none
  deriving FromJson, ToJson, Inhabited

def minimum (x : Reading) (n : Nat) : Finding :=
  if x.low ≥ n then .met "The measured interval meets the clearance minimum."
  else if x.high < n then .failed "Even the largest plausible clearance falls below the minimum."
  else .review "The measured interval crosses the required minimum."

/-- At the boundary, verify the interpretation of the exclusion zone. -/
def exclusion (x : Reading) (n : Nat) : Finding :=
  if x.low > n then .met "All reviewed locations lie beyond the valley exclusion zone."
  else if x.high < n then .failed "A surveyed location lies inside the valley exclusion zone."
  else .review "Resolve the boundary interpretation and survey error at the valley."

def threshold (k : Check) (basis : Option String) : Option Nat := do
  if k == .equipment then return 762000
  let b ← basis
  guard (b == "US" || b == "SI")
  match k with
  | .valleySupports => return if b == "US" then 304800 else 305000
  | .valleyHeight => return if b == "US" then 76200 else 76000
  | _ => none

def evaluate (k : Check) (r : Record) : Option Finding := do
  guard (r.recordConfirmed == some true && r.inventoryConfirmed == some true &&
    r.recordRef.any (fun ref => !ref.trimAscii.isEmpty))
  if !(← r.rooftopPv) then return .outside "This survey covers rooftop photovoltaic systems."
  if ← r.otherException then return .review "Resolve the alternate installation with the official."
  match k with
  | .zoning => assess "The local zoning review confirms the location." [(r.zoningVerified, "municipal zoning")]
  | .flood =>
    if !(← r.floodHazard) then return .outside "The flood administrator identified no applicable hazard."
    assess "The flood review confirms R322 conformity." [(r.floodCompliant, "the R322 flood review")]
  | .egress => assess "Required egress remains available." [(r.egressClear, "egress access")]
  | .escape => assess "Emergency openings remain usable." [(r.escapeClear, "escape and rescue opening access")]
  | .light => assess "The installation preserves required light." [(r.lightPreserved, "required light")]
  | .ventilation =>
    assess "The installation preserves required ventilation." [(r.ventilationPreserved, "required ventilation")]
  | .features =>
    assess "The reviewed rooftop features remain functional." [(r.featuresFunctional, "rooftop feature function")]
  | .equipment =>
    if !(← r.hasEquipment) then
      if r.clearanceUm.isSome then return .review "Reconcile the clearance with the equipment inventory."
      return .outside "The reviewed roof has no equipment needing service or maintenance."
    guard (r.planDistanceVerified == some true)
    return minimum (← r.clearanceUm) (← threshold k r.basis)
  | .mechanical =>
    assess "The separate mechanical review is satisfactory." [(r.mechanicalVerified, "mechanical requirements")]
  | .drainage => assess "Roof drainage remains unobstructed." [(r.drainageClear, "roof drainage")]
  | .valleySupports | .valleyHeight =>
    if !(← r.valleyPresent) then
      if r.valleyExtension == some true || r.nearestSupportUm.isSome || r.verticalGapUm.isSome then
        return .review "Reconcile the valley observations with the roof inventory."
      return .outside "The reviewed roof has no valley."
    if k == .valleySupports then
      if !(← r.supportsOrPenetrations) then
        if r.nearestSupportUm.isSome then return .review "Reconcile the valley support inventory."
        return .outside "No vertical supports or roof penetrations were identified."
      return exclusion (← r.nearestSupportUm) (← threshold k r.basis)
    if !(← r.valleyExtension) then
      if r.verticalGapUm.isSome then return .review "Reconcile the valley extension inventory."
      return .outside "No modules or racking extend into the valley."
    guard (r.extensionLimitVerified == some true)
    return minimum (← r.verticalGapUm) (← threshold k r.basis)

def metrics (k : Check) (r : Record) : Json :=
  let measured := match k with
    | .equipment => r.clearanceUm
    | .valleySupports => r.nearestSupportUm
    | .valleyHeight => r.verticalGapUm
    | _ => none
  if measured.isSome then Json.mkObj [("clearanceUm",toJson measured),("limitUm",toJson (threshold k r.basis))]
  else Json.mkObj []

theorem incomplete (k : Check) (r : Record) (h : r.inventoryConfirmed ≠ some true) :
    evaluate k r = none := by simp [evaluate, guard, h]

theorem minimum_bounds (x : Reading) (n actual : Nat) (h : x.low ≤ actual ∧ actual ≤ x.high) :
    ((minimum x n).value = some 1 → n ≤ actual) ∧
    ((minimum x n).value = some 0 → actual < n) := by
  unfold minimum
  repeat' split
  all_goals simp [Finding.value] <;> omega

end Oregon.Building.PvLocation
