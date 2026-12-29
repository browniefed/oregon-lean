import Oregon.Building.Garage

/-! M2201.2. Whole-building indoor fuel oil volume at the surveyed condition. -/
namespace Oregon.Building.OilStorage
open Lean Equipment
open Garage (Reading)

inductive Check where
  | quantity
  deriving DecidableEq

structure Record where
  recordRef : Option String := none
  recordConfirmed : Option Bool := none
  inventoryConfirmed : Option Bool := none
  otherException : Option Bool := none
  basis : Option String := none
  spaceOrWaterHeatingOnly : Option Bool := none
  nfpa31Conforming : Option Bool := none
  storedMl : Option Reading := none
  tankCount : Option Nat := none
  deriving FromJson, ToJson, Inhabited

/-- Nanolitres retain the exact US gallon alongside the separate printed litres. -/
def cap : Option String → Option Nat
  | some "US" => some (660 * 3785411784)
  | some "SI" => some (2498 * 1000000000)
  | _ => none

def evaluate (_ : Check) (r : Record) : Option Finding := do
  guard (r.recordConfirmed == some true && r.inventoryConfirmed == some true &&
    r.recordRef.any (fun ref => !ref.trimAscii.isEmpty))
  guard ((← r.tankCount) > 0)
  if ← r.otherException then return .review "Resolve the alternative fuel storage arrangement."
  let n ← cap r.basis
  let x ← r.storedMl
  if x.high * 1000000 ≤ n then return .met "The surveyed indoor fuel oil total stays within the ordinary limit."
  if x.low * 1000000 ≤ n then return .review "Resolve the aggregate volume uncertainty at the limit."
  if !(← r.spaceOrWaterHeatingOnly) then return .failed "The total exceeds the ordinary limit outside the space or water heating route."
  assess "The documented NFPA 31 review confirms the heating storage exception."
    [(r.nfpa31Conforming, "NFPA 31 review for excess space or water heating storage")]

def metrics (_ : Check) (r : Record) : Json :=
  Json.mkObj [("storedMl", toJson r.storedMl), ("tankCount", toJson r.tankCount),
    ("ordinaryCapNl", toJson (cap r.basis))]

theorem conversion_exact : 3785411784 = 231 * 254 ^ 3 := by decide

theorem incomplete (k : Check) (r : Record) (h : r.inventoryConfirmed ≠ some true) :
    evaluate k r = none := by simp [evaluate, guard, h]

end Oregon.Building.OilStorage
