import Oregon.Building.Garage

/-! Oregon 2002 OMD&P with April 2005 amendments, 10-4.2, PDF p. 287.
    One reviewed lot, including the lowest electrical connection in the
    surveyed scope. The installation code and electrical permits remain separate. -/
namespace Oregon.Building.ParkService
open Lean Equipment
open Garage (Reading)

inductive Check where
  | capacity | accessory | flood | upgrade
  deriving DecidableEq

structure Record where
  recordRef : Option String := none
  recordConfirmed : Option Bool := none
  inventoryConfirmed : Option Bool := none
  parkScope : Option Bool := none
  amendmentsConfirmed : Option Bool := none
  alternateOrException : Option Bool := none
  work : Option String := none
  serviceAmps : Option Nat := none
  accessoryConnection : Option Bool := none
  floodHazard : Option Bool := none
  datumConfirmed : Option Bool := none
  /-- Lower and upper bounds are for the lowest connection above base flood
      level. Use zero for a confirmed connection at or below the datum. -/
  minimumRiseUm : Option Reading := none
  newerDwellingInOlderPark : Option Bool := none
  exceedsOriginalService : Option Bool := none
  energized : Option Bool := none
  upgradedBeforeEnergizing : Option Bool := none
  deriving FromJson, ToJson, Inhabited

/-- The customary and metric values diverge. Decide only where both agree. -/
def flood (rise : Reading) : Finding :=
  if rise.low ≥ 304800 then .met "The lowest connection meets both printed elevations."
  else if rise.high < 300000 then .failed "The lowest connection falls below both printed elevations."
  else .review "Confirm the elevation measurement and governing unit with the authority."

theorem flood_sound (x : Reading) :
    ((flood x).value = some 1 → 304800 ≤ x.low) ∧
    ((flood x).value = some 0 → x.high < 300000) := by
  unfold flood
  repeat' split
  all_goals simp_all [Finding.value]

def upgrade (r : Record) : Option Finding := do
  if !(← r.newerDwellingInOlderPark) then return .outside "This record does not involve the older park replacement condition."
  if !(← r.exceedsOriginalService) then return .outside "The replacement did not exceed the original service capacity."
  if !(← r.energized) then return .review "Verify the service upgrade before energizing the dwelling."
  if !(← r.upgradedBeforeEnergizing) then
    return .failed "The dwelling was energized before the necessary service upgrade."
  return .met "The required service upgrade preceded energization."

def evaluate (k : Check) (r : Record) : Option Finding := do
  guard (r.recordConfirmed == some true && r.inventoryConfirmed == some true &&
    r.recordRef.any (fun x => !x.trimAscii.isEmpty))
  if !(← r.parkScope) then return .outside "The project is outside the reviewed park scope."
  if !(← r.amendmentsConfirmed) then return .review "Confirm the governing park amendments."
  if ← r.alternateOrException then return .review "Verify the applicable exception or separate approval."
  let work ← r.work
  if !["newPark","newPortion","existingPark"].contains work then
    return .review "Identify the affected portion of the park."
  if k == .upgrade then
    if work == "newPark" then return .outside "This is a newly built park."
    return ← upgrade r
  if work == "existingPark" then return .review "Review existing park scope and any required upgrades separately."
  match k with
  | .capacity =>
    let amps ← r.serviceAmps
    guard (amps > 0)
    if amps < 100 then return .failed "The verified lot service rating is below the required minimum."
    return .met "The verified lot service rating reaches the required minimum."
  | .accessory =>
    assess "The lot includes a connection provision for additional equipment."
      [(r.accessoryConnection,"connection provision for additional equipment")]
  | .flood =>
    if !(← r.floodHazard) then return .outside "The park is outside the surveyed flood hazard area."
    if !(← r.datumConfirmed) then return .review "Verify the base flood datum and connection elevations."
    return flood (← r.minimumRiseUm)
  | .upgrade => none

theorem no_rating (r : Record) (h : r.serviceAmps = none) (msg : String) :
    evaluate .capacity r ≠ some (.met msg) := by
  simp [evaluate, guard, h, Option.bind_eq_some_iff]
  grind

theorem no_early_power (r : Record) (h : r.upgradedBeforeEnergizing ≠ some true) (msg : String) :
    upgrade r ≠ some (.met msg) := by
  simp [upgrade, Option.bind_eq_some_iff]
  grind

def metrics (k : Check) (r : Record) : Json :=
  Json.mkObj (match k with
    | .capacity => [("serviceAmps",toJson r.serviceAmps),("minimumAmps",toJson 100)]
    | .flood => [("minimumRiseUm",toJson r.minimumRiseUm)]
    | .accessory => [("accessoryConnection",toJson r.accessoryConnection)]
    | .upgrade => [("upgradedBeforeEnergizing",toJson r.upgradedBeforeEnergizing)])

end Oregon.Building.ParkService
