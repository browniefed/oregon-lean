import Oregon.Building.Garage

/-! 2023 ORSC M2101.29.1, M2103.5 and M2105.22.1. The pressure survey
    covers the full pour. Flood resistance is an engineering determination. -/
namespace Oregon.Building.Hydronic
open Lean Equipment
open Garage (Reading)

inductive Check where
  | staticLoad | dynamicLoad | buoyancy | loopStatic | loopDynamic | loopBuoyancy
  | priorTest | pour
  deriving DecidableEq

structure Record where
  recordRef : Option String := none
  recordConfirmed : Option Bool := none
  inventoryConfirmed : Option Bool := none
  service : Option String := none
  otherException : Option Bool := none
  administratorHazard : Option Bool := none
  floodElevationVerified : Option Bool := none
  staticResistance : Option Bool := none
  dynamicResistance : Option Bool := none
  buoyancyResistance : Option Bool := none
  embeddedInConcrete : Option Bool := none
  testBeforePour : Option Bool := none
  testConforming : Option Bool := none
  fullPourLog : Option Bool := none
  operatingPa : Option Reading := none
  minimumPa : Option Reading := none
  maximumPa : Option Reading := none
  deriving FromJson, ToJson, Inhabited

/-- Check the measured extrema against a single proposed pressure.
    No unstated pressure tolerance or test duration is assumed. -/
def pressure (target lo hi : Reading) : Option Finding := do
  guard (target.low > 0)
  if lo.value > hi.value then return .review "Reconcile the pressure log extrema."
  if lo.high < target.low || hi.low > target.high then
    return .failed "The pressure log records a departure from the proposed operating pressure."
  if lo.low ≥ target.high && hi.high ≤ target.low then
    return .met "The full pressure log confirms the proposed operating pressure during placement."
  return .review "Resolve measurement uncertainty or obtain an accepted pressure interpretation."

def evaluate (k : Check) (r : Record) : Option Finding := do
  guard (r.recordConfirmed == some true && r.inventoryConfirmed == some true &&
    r.recordRef.any (fun ref => !ref.trimAscii.isEmpty))
  let service ← r.service
  guard (["hydronic", "floor", "ground"].contains service)
  if ← r.otherException then return .review "Verify the alternative installation."
  if k == .priorTest || k == .pour then
    if service != "floor" then return .outside "This is not floor heating."
    if !(← r.embeddedInConcrete) then return .outside "This floor heating circuit is outside the concrete pour."
    if k == .priorTest then
      if !(← r.testBeforePour) then return .failed "The pressure test did not precede the concrete pour."
      return ← assess "The prior test conforms to the reviewed M2103.4 procedure."
        [(r.testConforming, "pressure testing under M2103.4")]
    guard (r.fullPourLog == some true)
    return ← pressure (← r.operatingPa) (← r.minimumPa) (← r.maximumPa)
  let loop := k == .loopStatic || k == .loopDynamic || k == .loopBuoyancy
  if loop != (service == "ground") then return .outside "Use the flood check for this piping system."
  if !(← r.administratorHazard) then return .outside "The administrator identifies no applicable flood hazard."
  guard (r.floodElevationVerified == some true)
  match k with
  | .staticLoad | .loopStatic =>
    assess "The design review confirms hydrostatic resistance." [(r.staticResistance, "hydrostatic resistance")]
  | .dynamicLoad | .loopDynamic =>
    assess "The design review confirms hydrodynamic resistance." [(r.dynamicResistance, "hydrodynamic resistance")]
  | .buoyancy | .loopBuoyancy =>
    assess "The design review accounts for buoyancy." [(r.buoyancyResistance, "resistance to buoyancy")]
  | _ => none

def metrics (k : Check) (r : Record) : Json :=
  if k == .pour then Json.mkObj [("operatingPa", toJson r.operatingPa),
    ("minimumPa", toJson r.minimumPa), ("maximumPa", toJson r.maximumPa)]
  else Json.mkObj []

theorem incomplete (k : Check) (r : Record) (h : r.inventoryConfirmed ≠ some true) :
    evaluate k r = none := by simp [evaluate, guard, h]

theorem pressure_met (t l h : Reading) (target low high : Nat)
    (ht : t.low ≤ target ∧ target ≤ t.high) (hl : l.low ≤ low ∧ low ≤ l.high)
    (hh : h.low ≤ high ∧ high ≤ h.high) (ord : low ≤ high)
    (ok : (pressure t l h).bind Finding.value = some 1) :
    low = target ∧ high = target := by
  simp [pressure, guard] at ok
  split at ok
  · simp at ok
    repeat' split at ok
    all_goals simp_all [Finding.value] <;> omega
  · contradiction

end Oregon.Building.Hydronic
