import Oregon.Building.Equipment

/-! 2026 OESC 440.14 Exception 3. A claim for one indoor component.
    The ordinary disconnect rules are a separate review. -/
namespace Oregon.Building.DuctlessDisconnect
open Lean Equipment

inductive Check where
  | power | control | location | locking | eligibility
  deriving DecidableEq

structure Record where
  recordRef : Option String := none
  recordConfirmed : Option Bool := none
  inventoryConfirmed : Option Bool := none
  zonalDuctless : Option Bool := none
  exceptionClaimed : Option Bool := none
  designConfirmed : Option Bool := none
  powerFromOutdoor : Option Bool := none
  controlFromOutdoor : Option Bool := none
  atOutdoor : Option Bool := none
  lockable : Option Bool := none
  outdoorComplianceVerified : Option Bool := none
  deriving FromJson, ToJson, Inhabited

private def ready (r : Record) : Bool :=
  r.recordConfirmed == some true && r.inventoryConfirmed == some true &&
  r.recordRef.any (fun id => !id.trimAscii.isEmpty) && r.designConfirmed == some true

def eligible (r : Record) : Option Bool := do
  let power ← r.powerFromOutdoor
  let control ← r.controlFromOutdoor
  let location ← r.atOutdoor
  let locking ← r.lockable
  let verified ← r.outdoorComplianceVerified
  return power && control && location && locking && verified

def evaluate (k : Check) (r : Record) : Option Finding := do
  guard (ready r)
  if !(← r.exceptionClaimed) then return .outside "The design does not rely on this exception."
  if !(← r.zonalDuctless) then return .outside "Review the disconnect under the rules for this system type."
  match k with
  | .power =>
    if ← r.powerFromOutdoor then return .met "The outdoor unit supplies the indoor power feed."
    return .failed "A different source supplies indoor power, defeating the shared disconnect claim."
  | .control =>
    if ← r.controlFromOutdoor then return .met "The outdoor unit supplies the indoor control wiring."
    return .failed "The control wiring originates elsewhere, defeating the shared disconnect claim."
  | .location =>
    if ← r.atOutdoor then return .met "The disconnect is at the outdoor unit."
    return .failed "The proposed disconnect is away from the outdoor unit."
  | .locking =>
    if ← r.lockable then return .met "The outdoor disconnect can be locked."
    return .failed "The proposed disconnect lacks the locking provision."
  | .eligibility =>
    let ok ← eligible r
    if r.outdoorComplianceVerified != some true then
      return .review "Resolve the independent outdoor disconnect review before relying on the exception."
    if ok then return .met "The verified outdoor disconnect and both feeds support the claimed exception."
    return .failed "The proposed shared disconnect fails a supply, location or locking condition."

def metrics (_ : Check) (r : Record) : Json :=
  Json.mkObj [("powerFromOutdoor", toJson r.powerFromOutdoor),
    ("controlFromOutdoor", toJson r.controlFromOutdoor),
    ("atOutdoor", toJson r.atOutdoor), ("lockable", toJson r.lockable),
    ("outdoorComplianceVerified", toJson r.outdoorComplianceVerified)]

theorem missing_design (r : Record) (k : Check) (h : r.designConfirmed ≠ some true) :
    evaluate k r = none := by simp [evaluate, ready, h, guard]

theorem eligibility_requires_all (r : Record) (h : eligible r = some true) :
    r.powerFromOutdoor = some true ∧ r.controlFromOutdoor = some true ∧
    r.atOutdoor = some true ∧ r.lockable = some true ∧
    r.outdoorComplianceVerified = some true := by
  simp [eligible, Option.bind_eq_some_iff] at h
  grind

end Oregon.Building.DuctlessDisconnect
