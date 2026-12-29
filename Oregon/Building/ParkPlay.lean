import Oregon.Building.Garage

/-! ORS 446.095(3)-(4). One surveyed park. Preserve the distinction between
    each separate play area and the total provision for occupied dwellings. -/
namespace Oregon.Building.ParkPlay
open Lean Equipment
open Garage (Reading)

inductive Check where
  | dedicated | smallest | aggregate
  deriving DecidableEq

structure Record where
  recordRef : Option String := none
  recordConfirmed : Option Bool := none
  inventoryConfirmed : Option Bool := none
  parkScope : Option Bool := none
  historyConfirmed : Option Bool := none
  exempt : Option Bool := none
  alternateOrException : Option Bool := none
  accommodatesUnder14 : Option Bool := none
  separateArea : Option Bool := none
  exclusiveUse : Option Bool := none
  countConfirmed : Option Bool := none
  occupiedDwellings : Option Nat := none
  smallestMm2 : Option Reading := none
  totalMm2 : Option Reading := none
  deriving FromJson, ToJson, Inhabited

/-- Exact square millimetres per hundred square feet. -/
def hundred : Nat := 3048 * 3048

def minimum (r : Reading) (required : Nat) : Finding :=
  if r.low ≥ required then .met "The surveyed area meets the applicable minimum."
  else if r.high < required then .failed "Even the upper area estimate falls short."
  else .review "Resolve survey uncertainty at the required area."

theorem minimum_sound (r : Reading) (n a : Nat) (h : r.low ≤ a ∧ a ≤ r.high) :
    ((minimum r n).value = some 1 → a ≥ n) ∧
    ((minimum r n).value = some 0 → a < n) := by
  unfold minimum
  repeat' split
  all_goals simp_all [Finding.value] <;> omega

def evaluate (k : Check) (r : Record) : Option Finding := do
  guard (r.recordConfirmed == some true && r.inventoryConfirmed == some true &&
    r.recordRef.any (fun x => !x.trimAscii.isEmpty))
  if !(← r.parkScope) then return .outside "Outside the surveyed park classes."
  if !(← r.historyConfirmed) then return .review "Check construction, tenancy and alteration history."
  if ← r.alternateOrException then return .review "Resolve special decisions and disputed exceptions."
  if ← r.exempt then return .outside "A verified exclusion applies to this work."
  if !(← r.accommodatesUnder14) then return .outside "The reviewed child accommodation trigger is absent."
  if !(← r.separateArea) then
    if k == .dedicated then return .failed "The required separate play area is absent."
    return .review "Establish separate play areas before surveying their size."
  if k == .dedicated then
    assess "The separate areas are reserved for play." [(r.exclusiveUse,"dedicated play use")]
  else
    if !(← r.exclusiveUse) then return .review "Resolve shared uses before crediting the area."
    let smallest ← r.smallestMm2
    let total ← r.totalMm2
    if smallest.value == 0 || total.value < smallest.value then
      return .review "Reconcile individual and combined areas."
    if k == .smallest then return minimum smallest (25 * hundred)
    guard (r.countConfirmed == some true)
    let count ← r.occupiedDwellings
    if count == 0 then return .review "Confirm the occupied dwelling count and scope."
    return minimum total (count * hundred)

theorem missing_count (r : Record) (h : r.occupiedDwellings = none) (msg : String) :
    evaluate .aggregate r ≠ some (.met msg) := by
  simp [evaluate, guard, h, Option.bind_eq_some_iff]

/-- Keep occupancy information out of exported reports. -/
def metrics (_ : Check) (_ : Record) : Json := Json.mkObj []

end Oregon.Building.ParkPlay
