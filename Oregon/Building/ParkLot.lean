import Oregon.Building.Garage

/-! 2002 Oregon park code 10-3.5, printed page 145.
    Reviewed horizontal area in mm². Count overlapping footprints once. -/
namespace Oregon.Building.ParkLot
open Lean Equipment
open Garage (Reading)

inductive Check where
  | coverage
  deriving DecidableEq

structure Record where
  recordRef : Option String := none
  recordConfirmed : Option Bool := none
  inventoryConfirmed : Option Bool := none
  parkScope : Option Bool := none
  amendmentsConfirmed : Option Bool := none
  alternateOrException : Option Bool := none
  newWork : Option Bool := none
  areaBasisConfirmed : Option Bool := none
  lotMm2 : Option Reading := none
  occupiedMm2 : Option Reading := none
  deriving FromJson, ToJson, Inhabited

def coverage (lot used : Reading) : Finding :=
  if lot.low == 0 || used.low == 0 || used.high > lot.low then
    .review "Reconcile the lot boundary, footprint inventory and measurement errors."
  else if 4 * used.high ≤ 3 * lot.low then
    .met "The occupied area remains within the allowed lot share."
  else if 4 * used.low > 3 * lot.high then
    .failed "Even the smallest supported occupied share exceeds the limit."
  else .review "Resolve uncertainty at the lot coverage limit."

theorem coverage_sound (lot used : Reading) (l u : Nat)
    (hl : lot.low ≤ l ∧ l ≤ lot.high) (hu : used.low ≤ u ∧ u ≤ used.high) :
    ((coverage lot used).value = some 1 → 4 * u ≤ 3 * l) ∧
    ((coverage lot used).value = some 0 → 4 * u > 3 * l) := by
  unfold coverage
  repeat' split
  all_goals simp_all [Finding.value] <;> omega

def evaluate (_ : Check) (r : Record) : Option Finding := do
  guard (r.recordConfirmed == some true && r.inventoryConfirmed == some true &&
    r.recordRef.any (fun x => !x.trimAscii.isEmpty))
  if !(← r.parkScope) then return .outside "The lot is outside the reviewed park types."
  if !(← r.amendmentsConfirmed) then return .review "Confirm the governing park amendments."
  if !(← r.newWork) then return .review "Verify existing park scope and any required upgrades."
  if ← r.alternateOrException then return .review "Review the alternate or exception."
  guard (r.areaBasisConfirmed == some true)
  return coverage (← r.lotMm2) (← r.occupiedMm2)

theorem incomplete (r : Record) (h : r.inventoryConfirmed ≠ some true) :
    evaluate .coverage r = none := by simp [evaluate, guard, h]

def metrics (_ : Check) (r : Record) : Json :=
  Json.mkObj [("lotMm2",toJson r.lotMm2), ("occupiedMm2",toJson r.occupiedMm2),
    ("maximumPercent",toJson 75)]

end Oregon.Building.ParkLot
