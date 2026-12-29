import Oregon.Building.Garage

/-! M1701.2. Signed world heights share a reviewer-confirmed datum. -/
namespace Oregon.Building.CombustionAir
open Lean Equipment

inductive Check where
  | elevation
  deriving DecidableEq

structure Record where
  recordRef : Option String := none
  recordConfirmed : Option Bool := none
  inventoryConfirmed : Option Bool := none
  combustionOpening : Option Bool := none
  otherException : Option Bool := none
  floodHazard : Option Bool := none
  elevationSource : Option String := none
  requiredElevationVerified : Option Bool := none
  openingZUm : Option Int := none
  datumZUm : Option Int := none
  verticalErrorUm : Option Nat := none
  deriving FromJson, ToJson, Inhabited

def compareHeight (z datum : Int) (err : Nat) : Finding :=
  if z - err ≥ datum then .met "The opening stays at or above the verified elevation."
  else if z + err < datum then .failed "The bottom of the opening falls below the verified flood elevation."
  else .review "Resolve vertical uncertainty at the flood elevation."

def evaluate (_ : Check) (r : Record) : Option Finding := do
  guard (r.recordConfirmed == some true && r.inventoryConfirmed == some true &&
    r.recordRef.any (fun ref => !ref.trimAscii.isEmpty))
  if !(← r.combustionOpening) then return .outside "This opening is outside the combustion air check."
  if ← r.otherException then return .review "Resolve the alternative installation."
  if !(← r.floodHazard) then return .outside "The administrator identifies no applicable flood hazard."
  guard (r.requiredElevationVerified == some true)
  guard (["R322.2.1","R322.3.2"].contains (← r.elevationSource))
  return compareHeight (← r.openingZUm) (← r.datumZUm) (← r.verticalErrorUm)

def metrics (_ : Check) (r : Record) : Json := Id.run do
  let some z := r.openingZUm | return Json.mkObj []
  let some datum := r.datumZUm | return Json.mkObj []
  return Json.mkObj [("elevationMarginUm",toJson (z - datum)),("verticalErrorUm",toJson r.verticalErrorUm)]

theorem sound (z datum actual : Int) (err : Nat)
    (h : z - err ≤ actual ∧ actual ≤ z + err) :
    ((compareHeight z datum err).value = some 1 → actual ≥ datum) ∧
    ((compareHeight z datum err).value = some 0 → actual < datum) := by
  unfold compareHeight
  repeat' split
  all_goals simp_all [Finding.value] <;> omega

#guard (compareHeight (-120) (-120) 0).value == some 1
#guard (compareHeight (-122) (-120) 1).value == some 0
#guard (compareHeight (-121) (-120) 1).value == none
end Oregon.Building.CombustionAir
