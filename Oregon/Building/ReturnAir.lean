import Oregon.Building.Garage

/-! 2023 ORSC M1602.2 items 3 and 6. A reviewer identifies one connected
    return path. The IFC reader identifies dwelling memberships. -/
namespace Oregon.Building.ReturnAir
open Lean Equipment

inductive Check where
  | sizing | dwelling
  deriving DecidableEq

structure Record where
  recordRef : Option String := none
  recordConfirmed : Option Bool := none
  inventoryConfirmed : Option Bool := none
  applicableOpening : Option Bool := none
  otherException : Option Bool := none
  manufacturerSizing : Option Bool := none
  manualD : Option Bool := none
  approvedDesign : Option Bool := none
  returnPath : Option Bool := none
  sourceUnits : Option (List String) := none
  destinationUnits : Option (List String) := none
  deriving FromJson, ToJson, Inhabited

def sizing (r : Record) : Option Finding := do
  let choices := [r.manufacturerSizing, r.manualD, r.approvedDesign]
  if choices.contains (some true) then return .met "The reviewer confirmed a qualifying sizing method."
  guard (choices.all (· == some false))
  return .failed "The opening has no verified qualifying design under any of the three reviewed methods."

def units (r : Record) : Option (List String) := do
  let sources ← r.sourceUnits
  let targets ← r.destinationUnits
  guard (!sources.isEmpty && !targets.isEmpty)
  let ids := sources ++ targets
  guard (ids.all fun s => !s.trimAscii.isEmpty && s == s.trimAscii.toString)
  return ids.eraseDups

def path (r : Record) : Option Finding := do
  if !(← r.returnPath) then return .outside "No return air discharge is under review."
  let ids ← units r
  if ids.length == 1 then return .met "Every end of the reviewed path belongs to the same dwelling."
  return .failed "The return path connects different dwelling units."

def evaluate (k : Check) (r : Record) : Option Finding := do
  guard (r.recordConfirmed == some true && r.inventoryConfirmed == some true &&
    r.recordRef.any (fun ref => !ref.trimAscii.isEmpty))
  if !(← r.applicableOpening) then return .outside "The surveyed opening is outside the return and transfer check."
  if ← r.otherException then return .review "Resolve the proposed exception or alternate."
  match k with
  | .sizing => sizing r
  | .dwelling => path r

def metrics (k : Check) (r : Record) : Json := Id.run do
  if k != .dwelling || r.returnPath != some true then return Json.mkObj []
  let some ids := units r | return Json.mkObj []
  return Json.mkObj [("dwellingCount", toJson ids.length)]

theorem incomplete (k : Check) (r : Record) (h : r.inventoryConfirmed ≠ some true) :
    evaluate k r = none := by simp [evaluate,guard,h]

theorem single_dwelling (r : Record) (ids : List String) (h : units r = some ids)
    (p : (path r).bind Finding.value = some 1) : ids.length = 1 := by
  cases hr : r.returnPath with
  | none => simp [path,hr] at p
  | some b => cases b <;> simp [path,hr,h,Finding.value] at p <;> grind [Finding.value]

#guard (sizing {manualD := some true}).bind Finding.value == some 1
#guard sizing {manualD := some false, approvedDesign := some false} == none
#guard (path {returnPath := some true, sourceUnits := some ["a"], destinationUnits := some ["a","b"]}).bind Finding.value == some 0
#guard path {returnPath := some true, sourceUnits := some [], destinationUnits := some ["a"]} == none
end Oregon.Building.ReturnAir
