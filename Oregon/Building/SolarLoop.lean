import Oregon.Building.Garage

/-! 2023 ORSC M2301.2.3 and M2301.2.6. One fluid-bearing collector and
    one relief device in a reviewed nonpotable solar thermal installation. -/
namespace Oregon.Building.SolarLoop
open Lean Equipment
open Garage (Reading)

inductive Check where
  | relief | isolation | indirectValve | pressure | winter | freezeStandard | drainBack | freezeValve
  deriving DecidableEq

structure Record where
  recordRef : Option String := none
  recordConfirmed : Option Bool := none
  inventoryConfirmed : Option Bool := none
  otherException : Option Bool := none
  nonpotableThermal : Option Bool := none
  fluidBearing : Option Bool := none
  indirect : Option Bool := none
  reliefProtected : Option Bool := none
  noIsolation : Option Bool := none
  valveStandard : Option Bool := none
  ratingPa : Option Reading := none
  settingPa : Option Reading := none
  winterDesignVerified : Option Bool := none
  freezeProtected : Option Bool := none
  freezeStandard : Option Bool := none
  drainBack : Option Bool := none
  drainBackConforming : Option Bool := none
  freezeValve : Option Bool := none
  freezeValveConforming : Option Bool := none
  deriving FromJson, ToJson, Inhabited

def comparePressure (rating setting : Reading) : Option Finding := do
  guard (rating.low > 0 && setting.low > 0)
  if rating.low ≥ setting.high then
    return .met "The collector working pressure rating covers the relief setting."
  if rating.high < setting.low then
    return .failed "Even the upper bound on the collector rating falls below the relief setting."
  return .review "Tighten the pressure bounds before comparing the rating and relief setting."

def evaluate (k : Check) (r : Record) : Option Finding := do
  guard (r.recordConfirmed == some true && r.inventoryConfirmed == some true &&
    r.recordRef.any (fun ref => !ref.trimAscii.isEmpty))
  if !(← r.nonpotableThermal) then return .outside "Review this service under the applicable installation code."
  if !(← r.fluidBearing) then return .outside "This survey concerns fluid-bearing collectors."
  if ← r.otherException then return .review "Resolve the claimed alternate method."
  match k with
  | .relief =>
    assess "The review confirms relief protection for this collector."
      [(r.reliefProtected, "relief protection for the collector")]
  | .isolation =>
    assess "The piping review confirms continuous relief access throughout this loop."
      [(r.noIsolation, "relief access under every valve configuration")]
  | .indirectValve =>
    if !(← r.indirect) then return .outside "This provision concerns indirect systems."
    assess "The solar loop valve review confirms ICC 900/SRCC 300 conformity."
      [(r.valveStandard, "the indirect loop relief valve review")]
  | .pressure => comparePressure (← r.ratingPa) (← r.settingPa)
  | .winter =>
    guard (r.winterDesignVerified == some true)
    assess "Freeze protection was verified at the local winter design temperature."
      [(r.freezeProtected, "protection at the verified winter design temperature")]
  | .freezeStandard =>
    assess "The freeze protection review confirms ICC 900/SRCC 300 conformity."
      [(r.freezeStandard, "the freeze protection standard review")]
  | .drainBack =>
    if !(← r.drainBack) then return .outside "This design does not use drain-back protection."
    assess "The independent review confirms M2301.2.6.1."
      [(r.drainBackConforming, "the drain-back installation")]
  | .freezeValve =>
    if !(← r.freezeValve) then return .outside "This design does not use freeze protection valves."
    assess "The independent review confirms M2301.2.6.2."
      [(r.freezeValveConforming, "the freeze protection valve installation")]

def metrics (k : Check) (r : Record) : Json :=
  if k == .pressure then Json.mkObj [("ratingPa", toJson r.ratingPa), ("settingPa", toJson r.settingPa)]
  else Json.mkObj []

theorem incomplete (k : Check) (r : Record) (h : r.inventoryConfirmed ≠ some true) :
    evaluate k r = none := by simp [evaluate, guard, h]

theorem pressure_bounds (r s : Reading) (rating setting : Nat)
    (hr : r.low ≤ rating ∧ rating ≤ r.high) (hs : s.low ≤ setting ∧ setting ≤ s.high) :
    ((comparePressure r s).bind Finding.value = some 1 → setting ≤ rating) ∧
    ((comparePressure r s).bind Finding.value = some 0 → rating < setting) := by
  unfold comparePressure
  by_cases h : r.low > 0 && s.low > 0
  · simp [guard, h]
    repeat' split
    all_goals simp_all [Finding.value] <;> omega
  · simp [guard, h, failure, Alternative.failure]

end Oregon.Building.SolarLoop
