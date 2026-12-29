import Oregon.Building.Equipment

/-! BCD 14-01, 2026 OPSC 501.1. Reviewed trade coverage for a domestic
    instantaneous heater. An unheated buffer alone is not heated storage.
    A separate permit inventory is needed for electrical and other work. -/
namespace Oregon.Building.Tankless
open Lean Equipment

inductive Check where
  | domestic | combustion | potableLoop | isolatedLoop | backflow
  deriving DecidableEq

structure Record where
  recordRef : Option String := none
  recordConfirmed : Option Bool := none
  inventoryConfirmed : Option Bool := none
  instantaneous : Option Bool := none
  heatedStorage : Option Bool := none
  domesticPotable : Option Bool := none
  spaceHeating : Option Bool := none
  fuel : Option String := none
  loop : Option String := none
  plumbingCoverage : Option Bool := none
  mechanicalCoverage : Option Bool := none
  loopPlumbingCoverage : Option Bool := none
  loopMechanicalCoverage : Option Bool := none
  isolationApproved : Option Bool := none
  deriving FromJson, ToJson, Inhabited

def evaluate (k : Check) (r : Record) : Option Finding := do
  guard (r.recordConfirmed == some true && r.inventoryConfirmed == some true &&
    r.recordRef.any (fun s => !s.trimAscii.isEmpty))
  if !(← r.instantaneous) then return .outside "Review the applicable storage or other heater provisions."
  if ← r.heatedStorage then return .review "Reconcile the instantaneous classification with heated storage."
  if !(← r.domesticPotable) then return .outside "This check requires domestic potable water service."
  let combination ← r.spaceHeating
  if k == .domestic then
    return ← assess "The plumbing permit covers the domestic work."
      [(r.plumbingCoverage, if combination then "heater installation and domestic plumbing coverage"
        else "domestic supply piping coverage")]
  if k == .combustion then
    let fuel ← r.fuel
    if fuel == "electric" then return .outside "Review electrical and other mechanical work independently."
    if fuel != "gas" then return .review "Confirm the fuel and mechanical permit scope."
    return ← assess "Mechanical permit coverage for the gas installation is documented."
      [(r.mechanicalCoverage, "mechanical permit coverage for gas, combustion air and vent work")]
  if !combination then return .outside "No space heating loop serves this installation."
  let loop ← r.loop
  if loop == "potable" then
    if k != .potableLoop then return .outside "Review the potable circuit under plumbing."
    return ← assess "The plumbing permit includes the potable heating circuit."
      [(r.loopPlumbingCoverage, "potable heating circuit permit coverage")]
  if loop != "nonpotable" then return .review "Resolve the heating loop classification."
  if k == .potableLoop then return .outside "Check isolation and mechanical scope for the nonpotable loop."
  if k == .backflow then
    return ← assess "The record confirms an approved isolation method."
      [(r.isolationApproved, "approved backflow protection or other approved separation")]
  if !(← r.isolationApproved) then return .review "Resolve the circuit separation before reviewing permit scope."
  if (← r.fuel) != "gas" then return .review "Verify permit scope for this other combination heater."
  assess "The mechanical permit includes the isolated heating circuit."
    [(r.loopMechanicalCoverage, "isolated heating circuit permit coverage")]

theorem missing_inventory (k : Check) (r : Record) (h : r.inventoryConfirmed ≠ some true) :
    evaluate k r = none := by simp [evaluate, h, guard]

theorem unresolved_storage (k : Check) (r : Record) (h : r.heatedStorage = none)
    (e : r.instantaneous = some true) : evaluate k r = none := by
  simp [evaluate, h, e, guard]

def metrics (_ : Check) (r : Record) : Json :=
  Json.mkObj [("spaceHeating", toJson r.spaceHeating)]

end Oregon.Building.Tankless
