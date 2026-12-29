import Oregon.Building.Garage

/-! Selected controls in the BCD simplified HVAC checklist. The reviewer
    confirms the building method, applicable systems and ordinary scope. -/
namespace Oregon.Building.SimpleHvac
open Lean Equipment
open Garage (Reading)

inductive Check where
  | zone | thermostat | humidity | setback | optimum | balance | interlock
  | supplemental | outdoor
  deriving DecidableEq

structure Record where
  recordRef : Option String := none
  recordConfirmed : Option Bool := none
  inventoryConfirmed : Option Bool := none
  methodConfirmed : Option Bool := none
  alternateOrException : Option Bool := none
  zoneCount : Option Nat := none
  designMilliCfm : Option Reading := none
  manualChangeover : Option Bool := none
  dualSetpoint : Option Bool := none
  humidityReheat : Option Bool := none
  hotGasOnly : Option Bool := none
  entirelyRecoveredOnSite : Option Bool := none
  intermittentNonresidential : Option Bool := none
  peakCapacityBtuH : Option Reading := none
  offHoursVerified : Option Bool := none
  optimumStart : Option Bool := none
  ducted : Option Bool := none
  balancingSpecified : Option Bool := none
  separateHeatCool : Option Bool := none
  thermostatsInterlocked : Option Bool := none
  internalResistancePump : Option Bool := none
  supplementalLockout : Option Bool := none
  pumpControl : Option String := none
  lastStageOnly : Option Bool := none
  outdoorCutoffMilliF : Option Reading := none
  exclusiveCutoff : Option Bool := none
  deriving FromJson, ToJson, Inhabited

def verify (flag : Option Bool) (why : String) : Option Finding := do
  if ← flag then return .met "The reviewer verified the selected worksheet condition."
  return .failed why

def triggered (x : Reading) (n : Nat) (flag : Option Bool) (why : String) : Option Finding := do
  guard (x.low > 0)
  if x.high ≤ n then return .outside "The measured interval does not trigger this control."
  if x.low ≤ n then return .review "Resolve the capacity interval at the control trigger."
  verify flag why

theorem trigger_sound (x : Reading) (n d : Nat) (f : Option Bool) (why : String)
    (h : x.low ≤ d ∧ d ≤ x.high) (result : Finding)
    (hr : triggered x n f why = some result) (decided : result.value ≠ none) :
    n < d := by
  by_cases hz : x.low > 0
  · by_cases hm : x.high ≤ n
    · simp [triggered, guard, hz, hm] at hr
      subst result
      simp [Finding.value] at decided
    by_cases hl : x.low ≤ n
    · simp [triggered, guard, hz, hm, hl] at hr
      subst result
      simp [Finding.value] at decided
    omega
  · have no : triggered x n f why = none := by
      simp [triggered, guard, hz]
    simp [no] at hr

def evaluate (k : Check) (r : Record) : Option Finding := do
  guard (r.recordConfirmed == some true && r.inventoryConfirmed == some true &&
    r.methodConfirmed == some true && r.recordRef.any (fun ref => !ref.trimAscii.isEmpty))
  if ← r.alternateOrException then return .review "Review another method or unresolved exception."
  match k with
  | .zone =>
    let n ← r.zoneCount
    guard (n > 0)
    if n == 1 then return .met "The surveyed system serves one zone."
    return .failed "The system serves multiple zones."
  | .thermostat =>
    if r.manualChangeover == some true || r.dualSetpoint == some true then
      return .met "A qualifying thermostat arrangement is documented."
    guard (r.manualChangeover == some false && r.dualSetpoint == some false)
    return .failed "Neither thermostat arrangement is provided."
  | .humidity =>
    if !(← r.humidityReheat) then return .met "No simultaneous conditioning for humidity control."
    if r.hotGasOnly == some true || r.entirelyRecoveredOnSite == some true then
      return .met "The reviewer documented a qualifying humidity control heat source."
    guard (r.hotGasOnly == some false && r.entirelyRecoveredOnSite == some false)
    return .failed "Simultaneous humidity control lacks a qualifying heat source."
  | .setback =>
    if !(← r.intermittentNonresidential) then return .outside "Review residential or continuous service separately."
    triggered (← r.peakCapacityBtuH) 7000 r.offHoursVerified "The off-hours control requirements are unmet."
  | .optimum =>
    triggered (← r.designMilliCfm) 10000000 r.optimumStart "Optimum start control is absent."
  | .balance =>
    if !(← r.ducted) then return .outside "No ducted distribution."
    verify r.balancingSpecified "The documents omit required air balancing."
  | .interlock =>
    if !(← r.separateHeatCool) then return .outside "No separate heating and cooling equipment for this zone."
    verify r.thermostatsInterlocked "The separate thermostats lack an interlock."
  | .supplemental | .outdoor =>
    if !(← r.internalResistancePump) then return .outside "No applicable internal resistance backup."
    if k == .supplemental then
      return ← verify r.supplementalLockout "Backup heat can run while the pump alone meets demand."
    let control ← r.pumpControl
    if control == "digital" then return .outside "Review the digital control sequence separately."
    if control != "multistage" then return .review "Check the heat pump control arrangement."
    if !(← r.lastStageOnly) then return .failed "Auxiliary heat can run before the last stage."
    let x ← r.outdoorCutoffMilliF
    let exclusive ← r.exclusiveCutoff
    let n := if exclusive then 40000 else 39999
    if x.high ≤ n then return .met "The last stage and outdoor lockout conditions are met."
    if x.low > n then return .failed "The outdoor control permits auxiliary heat at excessive temperatures."
    return .review "Verify the outdoor lockout threshold."

def metrics (k : Check) (r : Record) : Json :=
  match k with
  | .zone => Json.mkObj [("zoneCount",toJson r.zoneCount)]
  | .setback => Json.mkObj [("peakCapacityBtuH",toJson r.peakCapacityBtuH),("triggerBtuH",toJson 7000)]
  | .optimum => Json.mkObj [("designMilliCfm",toJson r.designMilliCfm),("triggerMilliCfm",toJson 10000000)]
  | .outdoor => Json.mkObj [("outdoorCutoffMilliF",toJson r.outdoorCutoffMilliF),
    ("exclusiveCutoff",toJson r.exclusiveCutoff),("upperExclusiveMilliF",toJson 40000)]
  | _ => Json.mkObj []

end Oregon.Building.SimpleHvac
