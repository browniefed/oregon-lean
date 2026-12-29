import Oregon.Building.Garage

/-! 2023 ORSC M1903.1. Listing and labeling concern the powered equipment. -/
namespace Oregon.Building.PoweredEquipment
open Lean Equipment

inductive Check where
  | listed | labeled | installation
  deriving DecidableEq

structure Record where
  recordRef : Option String := none
  recordConfirmed : Option Bool := none
  inventoryConfirmed : Option Bool := none
  permanent : Option Bool := none
  otherException : Option Bool := none
  drive : Option String := none
  equipmentListed : Option Bool := none
  equipmentLabeled : Option Bool := none
  installedPerInstructions : Option Bool := none
  deriving FromJson, ToJson, Inhabited

def evaluate (k : Check) (r : Record) : Option Finding := do
  guard (r.recordConfirmed == some true && r.inventoryConfirmed == some true &&
    r.recordRef.any (fun ref => !ref.trimAscii.isEmpty))
  if !(← r.permanent) then return .outside "The installation is not permanent."
  if ← r.otherException then return .review "Resolve the alternative installation."
  guard (["internalCombustion","turbine"].contains (← r.drive))
  match k with
  | .listed =>
    assess "The equipment listing is confirmed." [(r.equipmentListed,"equipment listing")]
  | .labeled =>
    assess "The equipment label is confirmed." [(r.equipmentLabeled,"equipment labeling")]
  | .installation =>
    assess "The installation follows the manufacturer instructions."
      [(r.installedPerInstructions,"installation per manufacturer instructions")]

def metrics (_ : Check) (_ : Record) : Json := Json.mkObj []

theorem incomplete (k : Check) (r : Record) (h : r.inventoryConfirmed ≠ some true) :
    evaluate k r = none := by simp [evaluate,guard,h]
end Oregon.Building.PoweredEquipment
