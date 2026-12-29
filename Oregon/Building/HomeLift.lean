import Oregon.Building.Equipment

/-! Oregon Elevator Specialty Code (2024), Table 2-L p. 3.
    Private residence machines and controllers. The inclined elevator
    referral is limited here to confirmed machine room applications. -/
namespace Oregon.Building.HomeLift
open Lean Equipment

inductive Check where
  | clearance | lighting | lock | outsideAccess | reach | ceiling | interlock
  deriving DecidableEq

structure Record where
  recordRef : Option String := none
  recordConfirmed : Option Bool := none
  inventoryConfirmed : Option Bool := none
  appealOrAlternate : Option Bool := none
  liftKind : Option String := none
  inclinedApplicationVerified : Option Bool := none
  roomKind : Option String := none
  hasDoor : Option Bool := none
  doorsLockable : Option Bool := none
  electricalClearanceVerified : Option Bool := none
  workingSpaceVerified : Option Bool := none
  permanentElectricLight : Option Bool := none
  allEquipmentLit : Option Bool := none
  machineOrControllerInstalled : Option Bool := none
  bcdApproval : Option Bool := none
  outsideServiceAccess : Option Bool := none
  panelsPresent : Option Bool := none
  ceilingPanel : Option Bool := none
  serviceWithoutFullEntry : Option Bool := none
  electricalContact : Option Bool := none
  preventsOperationIfOpen : Option Bool := none
  preventsOperationIfUnlocked : Option Bool := none
  deriving FromJson, ToJson, Inhabited

def room (k : Check) (r : Record) : Option Finding := do
  match k with
  | .clearance =>
    assess "The electrical review covers the enclosure and working space."
      [(r.electricalClearanceVerified, "electrical clearance"),
       (r.workingSpaceVerified, "working space")]
  | .lighting =>
    assess "Permanent electric lighting covers the equipment inventory."
      [(r.permanentElectricLight, "permanent electric lighting"),
       (r.allEquipmentLit, "illumination of all equipment")]
  | .lock =>
    if !(← r.hasDoor) then return .failed "The surveyed machine room lacks a door."
    assess "The surveyed entrance can be locked while the room is vacant."
      [(r.doorsLockable, "ability to lock the room when vacant")]
  | _ => return .outside "Check installations in the hoistway separately."

def shaft (k : Check) (r : Record) : Option Finding := do
  if [.clearance, .lighting, .lock].contains k then
    return .outside "This check applies to a separate machine room."
  if !(← r.machineOrControllerInstalled) then
    return .outside "The hoistway contains neither a machine nor a controller."
  if ← r.bcdApproval then
    return .review "Verify the division approval and its conditions for this installation."
  if k == .outsideAccess then
    assess "Service personnel can reach the equipment from outside the hoistway."
      [(r.outsideServiceAccess, "external access for service and repair")]
  else
    if !(← r.panelsPresent) then
      return .review "Review the service arrangement without access panels."
    if k == .reach then
      assess "The panel arrangement allows servicing without full entry."
        [(r.serviceWithoutFullEntry, "panel size and location for service without full entry")]
    else if k == .ceiling then
      if ← r.ceilingPanel then return .failed "An access panel occupies the hoistway ceiling."
      return .met "The reviewed access panels are clear of the hoistway ceiling."
    else
      assess "The test covers operation with any panel open or unlocked."
        [(r.electricalContact, "electric contact"),
         (r.preventsOperationIfOpen, "operation inhibited with an open panel"),
         (r.preventsOperationIfUnlocked, "operation inhibited with an unlocked panel")]

def evaluate (k : Check) (r : Record) : Option Finding := do
  guard (r.recordConfirmed == some true && r.inventoryConfirmed == some true &&
    r.recordRef.any (fun ref => !ref.trimAscii.isEmpty))
  if ← r.appealOrAlternate then return .review "Review the alternate arrangement or appeal."
  let kind ← r.roomKind
  match ← r.liftKind with
  | "privateResidence" => pure ()
  | "inclinedResidence" =>
    if kind != "machineRoom" || r.inclinedApplicationVerified != some true then
      return .review "Check how the inclined elevator referral applies to this space."
  | _ => return .review "Verify that the elevator falls under the private residence provisions."
  match kind with
  | "machineRoom" => room k r
  | "hoistway" => shaft k r
  | _ => return .review "Confirm the role of this space."

theorem missing_inventory (k : Check) (r : Record) (h : r.inventoryConfirmed ≠ some true) :
    evaluate k r = none := by simp [evaluate, guard, h]

theorem missing_lock_test (r : Record) (hm : r.machineOrControllerInstalled = some true)
    (hb : r.bcdApproval = some false) (hp : r.panelsPresent = some true)
    (h : r.preventsOperationIfUnlocked = none) :
    shaft .interlock r = none := by
  cases he : r.electricalContact <;> cases ho : r.preventsOperationIfOpen <;>
    simp [shaft, hm, hb, hp, assess, he, ho, h, List.mapM, List.mapM.loop] <;> decide

def metrics (k : Check) (r : Record) : Json :=
  Json.mkObj <| match k with
  | .clearance => [("electricalClearanceVerified", toJson r.electricalClearanceVerified),
                    ("workingSpaceVerified", toJson r.workingSpaceVerified)]
  | .lighting => [("permanentElectricLight", toJson r.permanentElectricLight),
                   ("allEquipmentLit", toJson r.allEquipmentLit)]
  | .lock => [("hasDoor", toJson r.hasDoor), ("doorsLockable", toJson r.doorsLockable)]
  | .outsideAccess => [("outsideServiceAccess", toJson r.outsideServiceAccess)]
  | .reach => [("serviceWithoutFullEntry", toJson r.serviceWithoutFullEntry)]
  | .ceiling => [("ceilingPanel", toJson r.ceilingPanel)]
  | .interlock => [("electricalContact", toJson r.electricalContact),
      ("preventsOperationIfOpen", toJson r.preventsOperationIfOpen),
      ("preventsOperationIfUnlocked", toJson r.preventsOperationIfUnlocked)]

theorem metrics_ignore_strings (k : Check) (r : Record) (ref kind space : Option String) :
    metrics k {r with recordRef := ref, liftKind := kind, roomKind := space} = metrics k r := rfl

end Oregon.Building.HomeLift
