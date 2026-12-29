import Oregon.Building.Alternatives

/-! 2023 ORSC R322 and G2404.7. The administrator and reviewer supply
    the flood classification and applicable elevation. Heights can be negative. -/
namespace Oregon.Building.FloodService
open Lean Equipment Alternatives

inductive Check where
  | elevation | mount | penetration | water | loads | gasElevation | tank | coastalTank | platform
  deriving DecidableEq

structure Record where
  recordRef : Option String := none
  recordConfirmed : Option Bool := none
  inventoryConfirmed : Option Bool := none
  asset : Option String := none
  workCovered : Option Bool := none
  otherException : Option Bool := none
  floodHazard : Option Bool := none
  elevationSource : Option String := none
  requiredElevationVerified : Option Bool := none
  bottomZUm : Option Int := none
  datumZUm : Option Int := none
  verticalErrorUm : Option Nat := none
  mountedOnBreakaway : Option Bool := none
  penetratesBreakaway : Option Bool := none
  protectedAlternative : Option Bool := none
  waterEntryPrevented : Option Bool := none
  waterAccumulationPrevented : Option Bool := none
  hydrostaticResistance : Option Bool := none
  hydrodynamicResistance : Option Bool := none
  buoyancyResistance : Option Bool := none
  gasApplies : Option Bool := none
  gasException : Option Bool := none
  regulatedTank : Option Bool := none
  aboveGround : Option Bool := none
  onPlatform : Option Bool := none
  cantilevered : Option Bool := none
  kneeBraced : Option Bool := none
  compliantFoundation : Option Bool := none
  floatAnchorage : Option Bool := none
  collapseAnchorage : Option Bool := none
  lateralAnchorage : Option Bool := none
  deriving FromJson, ToJson, Inhabited

def elevated (z datum : Int) (error : Nat) : Option Bool :=
  if z - error ≥ datum then some true
  else if z + error < datum then some false
  else none

theorem elevated_sound (z datum actual : Int) (err : Nat)
    (h : z - err ≤ actual ∧ actual ≤ z + err) :
    (elevated z datum err = some true → actual ≥ datum) ∧
    (elevated z datum err = some false → actual < datum) := by
  unfold elevated
  repeat' split
  all_goals simp_all <;> omega

def tankRoute (above anchored : Option Bool) : Option Finding :=
  match above, anchored with
  | _, some true => some (.met "The review confirms the base flood anchorage route.")
  | some true, _ => some (.met "The tank clears the required elevation.")
  | none, _ => some (.review "Resolve the tank elevation interval or confirm the anchorage route.")
  | some false, none => none
  | some false, some false =>
    some (.failed "The tank is low and its recorded anchorage does not provide all required restraints.")

theorem tank_failure (above anchored : Option Bool) (reason : String)
    (h : tankRoute above anchored = some (.failed reason)) :
    above = some false ∧ anchored = some false := by
  unfold tankRoute at h
  split at h <;> simp_all

def evaluate (k : Check) (r : Record) : Option Finding := do
  guard (r.recordConfirmed == some true && r.inventoryConfirmed == some true &&
    r.recordRef.any (fun ref => !ref.trimAscii.isEmpty))
  let asset ← r.asset
  guard (["boiler","furnace","electrical","duct","plumbing","tank"].contains asset)
  let tankCheck := k == .tank || k == .coastalTank || k == .platform
  if asset == "boiler" then return .review "Resolve state boiler jurisdiction and the separate equipment provisions."
  if asset == "tank" && !tankCheck then
    return .review "Review the tank and its connected services separately for the applicable service provisions."
  if tankCheck && asset != "tank" then return .outside "This check covers storage tanks."
  if k == .gasElevation && asset != "furnace" then
    return .outside "This gas equipment survey is limited to furnaces."
  if !(← r.workCovered) then return .outside "The reviewer excluded this work from the flood provision."
  if !(← r.floodHazard) then return .outside "The administrator identified no applicable flood hazard."
  if ← r.otherException then return .review "Resolve the other flood provision or exception."
  if k == .mount then
    return ← assess "The item avoids breakaway wall mounting."
      [(r.mountedOnBreakaway.map (!·), "mounting clear of breakaway walls")]
  if k == .penetration then
    return ← assess "The item avoids breakaway wall penetrations."
      [(r.penetratesBreakaway.map (!·), "routing clear of breakaway walls")]
  if k == .gasElevation then
    if !(← r.gasApplies) then return .outside "The furnace is outside the gas provision."
    if ← r.gasException then return .review "Verify the exception in the integrated gas chapter."
  if tankCheck then
    if !(← r.regulatedTank) then return .outside "The reviewer excluded the tank from regulated scope."
    if !(← r.aboveGround) then return .outside "This tank route is limited to aboveground installations."
  let source ← r.elevationSource
  guard (["R322.2.1","R322.3.2"].contains source)
  if k == .tank && source != "R322.2.1" then return .outside "Review the coastal tank provisions separately."
  if k == .platform || k == .coastalTank then
    if source != "R322.3.2" then return .outside "The coastal tank provisions do not govern this route."
    if k == .platform then
      if !(← r.onPlatform) then return .outside "The tank is not elevated on a platform."
      return ← eitherRoute [r.cantilevered, r.kneeBraced, r.compliantFoundation] "coastal tank platform support"
  guard (r.requiredElevationVerified == some true)
  let above := elevated (← r.bottomZUm) (← r.datumZUm) (← r.verticalErrorUm)
  if k == .tank then
    return ← tankRoute above (both r.floatAnchorage (both r.collapseAnchorage r.lateralAnchorage))
  if above.isNone then return .review "Resolve vertical uncertainty at the required flood elevation."
  if k == .water || k == .loads then
    if above == some true then return .outside "The item meets the elevation route."
    if !(← r.protectedAlternative) then return .outside "No below-elevation protection route was claimed."
    if k == .water then
      return ← assess "The review confirms water protection to the required elevation."
        [(r.waterEntryPrevented,"water entry prevention"),
         (r.waterAccumulationPrevented,"water accumulation prevention")]
    return ← assess "The load review addresses flooding to the required elevation."
      [(r.hydrostaticResistance,"hydrostatic resistance"),
       (r.hydrodynamicResistance,"hydrodynamic resistance"), (r.buoyancyResistance,"buoyancy resistance")]
  if above == some true then return .met "The item clears the verified elevation throughout the interval."
  if k == .coastalTank then return .failed "The tank is low under the coastal elevation route."
  if ← r.protectedAlternative then
    if k == .gasElevation then return .review "Resolve the distinct gas and service equipment exceptions."
    return .review "Review the low installation against the full ASCE 24 and applicable exception requirements."
  return .failed "The item is below the required elevation even with the survey uncertainty."

def metrics (k : Check) (r : Record) : Json := Id.run do
  if k == .mount || k == .penetration || k == .platform then return Json.mkObj []
  let some z := r.bottomZUm | return Json.mkObj []
  let some datum := r.datumZUm | return Json.mkObj []
  return Json.mkObj [("elevationMarginUm",toJson (z - datum)), ("verticalErrorUm",toJson r.verticalErrorUm)]

theorem incomplete (k : Check) (r : Record) (h : r.inventoryConfirmed ≠ some true) :
    evaluate k r = none := by simp [evaluate, guard, h]

end Oregon.Building.FloodService
