import Oregon.Building.Garage

/-! 2023 ORSC M1802.4. A switch assignment cannot prove burner operation. -/
namespace Oregon.Building.OilVent
open Lean Equipment

inductive Check where
  | device | cutoff | reset | installation
  deriving DecidableEq

structure Record where
  recordRef : Option String := none
  recordConfirmed : Option Bool := none
  inventoryConfirmed : Option Bool := none
  residentialFurnace : Option Bool := none
  oilFired : Option Bool := none
  otherException : Option Bool := none
  devicePresent : Option Bool := none
  stopsBurner : Option Bool := none
  manualReset : Option Bool := none
  installedPerInstructions : Option Bool := none
  deriving FromJson, ToJson, Inhabited

def evaluate (k : Check) (r : Record) : Option Finding := do
  guard (r.recordConfirmed == some true && r.inventoryConfirmed == some true &&
    r.recordRef.any (fun ref => !ref.trimAscii.isEmpty))
  if !(← r.residentialFurnace) then return .review "Verify appliance jurisdiction and the applicable code."
  if !(← r.oilFired) then return .outside "The appliance is outside the oil firing check."
  if ← r.otherException then return .review "Resolve the alternative installation."
  if k == .device then
    return ← assess "A blocked vent safety device is assigned." [(r.devicePresent,"blocked vent safety device")]
  if !(← r.devicePresent) then return .review "Resolve the absent device before reviewing its operation."
  match k with
  | .cutoff =>
    assess "The verified interlock stops the burner on vent obstruction."
      [(r.stopsBurner,"burner shutdown on vent obstruction")]
  | .reset =>
    assess "Manual reset is confirmed." [(r.manualReset,"manual reset")]
  | .installation =>
    assess "Installation instructions are satisfied."
      [(r.installedPerInstructions,"installation per manufacturer instructions")]
  | .device => none

def metrics (_ : Check) (_ : Record) : Json := Json.mkObj []

theorem incomplete (k : Check) (r : Record) (h : r.inventoryConfirmed ≠ some true) :
    evaluate k r = none := by simp [evaluate,guard,h]
end Oregon.Building.OilVent
