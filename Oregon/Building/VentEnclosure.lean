import Oregon.Building.Garage

/-! M1801.1.1. Review continuous protection of one surveyed vent segment. -/
namespace Oregon.Building.VentEnclosure
open Lean Equipment

inductive Check where
  | enclosed | contact | damage
  deriving DecidableEq

structure Record where
  recordRef : Option String := none
  recordConfirmed : Option Bool := none
  inventoryConfirmed : Option Bool := none
  ventSystem : Option Bool := none
  otherException : Option Bool := none
  intersectedRooms : Option Nat := none
  uncertainRooms : Option Nat := none
  enclosedThroughout : Option Bool := none
  contactPrevented : Option Bool := none
  damagePrevented : Option Bool := none
  deriving FromJson, ToJson, Inhabited

def evaluate (k : Check) (r : Record) : Option Finding := do
  guard (r.recordConfirmed == some true && r.inventoryConfirmed == some true &&
    r.recordRef.any (fun ref => !ref.trimAscii.isEmpty))
  if !(← r.ventSystem) then return .outside "The segment is outside the venting system."
  if ← r.otherException then return .review "Resolve the alternative protection method."
  let n ← r.intersectedRooms
  if (← r.uncertainRooms) > 0 then return .review "Resolve uncertain room boundaries before relying on the enclosure survey."
  if n == 0 then return .outside "The segment misses the surveyed occupied and storage spaces."
  if k == .enclosed then
    return ← assess "All surveyed vent crossings are enclosed." [(r.enclosedThroughout,"continuous enclosure")]
  if !(← r.enclosedThroughout) then return .review "Address the missing enclosure before checking its performance."
  if k == .contact then
    assess "The verified enclosure prevents contact." [(r.contactPrevented,"contact prevention")]
  else
    assess "The verified enclosure protects the vent from damage." [(r.damagePrevented,"damage protection")]

def metrics (_ : Check) (r : Record) : Json :=
  Json.mkObj [("intersectedRooms",toJson r.intersectedRooms),("uncertainRooms",toJson r.uncertainRooms)]

theorem incomplete (k : Check) (r : Record) (h : r.inventoryConfirmed ≠ some true) :
    evaluate k r = none := by simp [evaluate,guard,h]
end Oregon.Building.VentEnclosure
