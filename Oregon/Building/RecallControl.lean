import Oregon.Building.Equipment

/-! Oregon Elevator Specialty Code (2024), Table 2-L page 3, §2.27.3.2.8(b–e).
    The omission and separate-unit branches test claims of eligibility.
    These findings do not establish that any control unit is required. -/
namespace Oregon.Building.RecallControl
open Lean Equipment

inductive Check where
  | omission | placement | separate | annunciator
  deriving DecidableEq

structure Record where
  recordRef : Option String := none
  recordConfirmed : Option Bool := none
  inventoryConfirmed : Option Bool := none
  appealOrAlternate : Option Bool := none
  phaseOneRecall : Option Bool := none
  -- Derived from the reviewed circuit membership, locations and roles.
  devicesConfined : Option Bool := none
  controlUnitPresent : Option Bool := none
  separateUnitPresent : Option Bool := none
  annunciatorPresent : Option Bool := none
  restrictedEquipment : Option Bool := none
  -- Scope, design records and witnessed tests.
  omissionClaimed : Option Bool := none
  buildingAlarmPanel : Option Bool := none
  defaultsOnDeviceFault : Option Bool := none
  defaultsOnCircuitFault : Option Bool := none
  restrictedSpacesSurveyed : Option Bool := none
  bcdApproval : Option Bool := none
  separateClaimed : Option Bool := none
  existingBuilding : Option Bool := none
  existingAlarmSystem : Option Bool := none
  supervisionUnavailable : Option Bool := none
  recallOnlyDevices : Option Bool := none
  readilyVisible : Option Bool := none
  readilyAudible : Option Bool := none
  deriving FromJson, ToJson, Inhabited

def omissionResult (r : Record) : Option Finding := do
  if !(← r.omissionClaimed) then return .outside "No control unit omission is claimed."
  if ← r.controlUnitPresent then
    return .review "The circuit inventory conflicts with the omission claim."
  if !(← r.devicesConfined) then
    return .failed "The omission claim includes devices outside the machine room and hoistway."
  if ← r.buildingAlarmPanel then
    return .failed "The building alarm panel rules out this omission provision."
  assess "The claimed omission meets the location, panel and fault response criteria."
    [(r.defaultsOnDeviceFault, "automatic Phase I recall on a device fault"),
     (r.defaultsOnCircuitFault, "automatic Phase I recall on a circuit fault")]

def separateResult (r : Record) : Option Finding := do
  if !(← r.separateClaimed) then return .outside "No existing-system exception is claimed."
  if !(← r.separateUnitPresent) then
    return .review "Reconcile the separate unit claim with the circuit inventory."
  assess "The separate unit claim meets the reviewed existing-system criteria."
    [(r.existingBuilding, "existing building status"),
     (r.existingAlarmSystem, "existing alarm system status"),
     (r.supervisionUnavailable, "inability of the existing system to supervise recall detection"),
     (r.recallOnlyDevices, "devices specific to elevator recall")]

def evaluate (k : Check) (r : Record) : Option Finding := do
  guard (r.recordConfirmed == some true && r.inventoryConfirmed == some true &&
    r.recordRef.any (fun ref => !ref.trimAscii.isEmpty))
  if !(← r.phaseOneRecall) then return .outside "Confirm the applicable alarm system provisions."
  if ← r.appealOrAlternate then return .review "Review the alternate arrangement or appeal."
  match k with
  | .omission | .separate =>
    if (r.omissionClaimed == some true && r.separateClaimed == some true) ||
        (r.separateUnitPresent == some true && r.controlUnitPresent != some true) then
      return .review "Reconcile conflicting control unit records and claims."
    if k == .omission then omissionResult r else separateResult r
  | .placement =>
    if !(← r.restrictedEquipment) then
      guard (r.restrictedSpacesSurveyed == some true)
      return .met "The circuit inventory identifies no restricted equipment in the reviewed spaces."
    if ← r.bcdApproval then
      return .review "Verify which components and locations the division approval covers."
    return .failed "The machine room or control space contains alarm equipment or wiring outside the direct interface allowance."
  | .annunciator =>
    if !(← r.annunciatorPresent) then return .outside "No recall supervisory annunciator is recorded."
    assess "The reviewed annunciators are both visible and audible."
      [(r.readilyVisible, "annunciator visibility"), (r.readilyAudible, "annunciator audibility")]

theorem missing_inventory (k : Check) (r : Record) (h : r.inventoryConfirmed ≠ some true) :
    evaluate k r = none := by simp [evaluate, guard, h]

theorem missing_circuit_test (r : Record) (hc : r.omissionClaimed = some true)
    (hu : r.controlUnitPresent = some false) (hd : r.devicesConfined = some true)
    (hp : r.buildingAlarmPanel = some false) (ht : r.defaultsOnCircuitFault = none) :
    omissionResult r = none := by
  cases h : r.defaultsOnDeviceFault <;>
    simp [omissionResult, hc, hu, hd, hp, ht, h, assess, List.mapM, List.mapM.loop] <;> decide

def metrics (k : Check) (r : Record) : Json :=
  Json.mkObj <| match k with
  | .omission => [("devicesConfined", toJson r.devicesConfined),
      ("controlUnitPresent", toJson r.controlUnitPresent),
      ("buildingAlarmPanel", toJson r.buildingAlarmPanel),
      ("defaultsOnDeviceFault", toJson r.defaultsOnDeviceFault),
      ("defaultsOnCircuitFault", toJson r.defaultsOnCircuitFault)]
  | .placement => [("restrictedEquipment", toJson r.restrictedEquipment)]
  | .separate => [("separateUnitPresent", toJson r.separateUnitPresent),
      ("existingBuilding", toJson r.existingBuilding),
      ("existingAlarmSystem", toJson r.existingAlarmSystem),
      ("supervisionUnavailable", toJson r.supervisionUnavailable),
      ("recallOnlyDevices", toJson r.recallOnlyDevices)]
  | .annunciator => [("annunciatorPresent", toJson r.annunciatorPresent),
      ("readilyVisible", toJson r.readilyVisible), ("readilyAudible", toJson r.readilyAudible)]

theorem metrics_ignore_ref (k : Check) (r : Record) (ref : Option String) :
    metrics k {r with recordRef := ref} = metrics k r := rfl

end Oregon.Building.RecallControl
