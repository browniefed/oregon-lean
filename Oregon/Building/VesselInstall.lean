import Oregon.Building.Equipment

/-! Oregon BCD, 2024 OBPVSC Table 2-B, Part 1 §4.3.2(a) (p. 1) and
    §4.3.3 (p. 2). Clearance is qualitative. Only the plate check depends
    on the work being performed. The piping checks report the reviewer's
    determinations and do not establish approval of the vessel.
    https://www.oregon.gov/bcd/codes-stand/Documents/24obpvsc-table2B.pdf -/
namespace Oregon.Building.VesselInstall
open Lean Equipment

inductive Check where
  | clearance | plates | weights | expansion | vibration | installation
  deriving DecidableEq

structure Record where
  recordRef : Option String := none
  recordConfirmed : Option Bool := none
  inventoryConfirmed : Option Bool := none
  appealOrAlternate : Option Bool := none
  pressureVessel : Option Bool := none
  -- IFC observations for the vessel and its complete device and piping inventory.
  nameplateAvailable : Option Bool := none
  reliefPresent : Option Bool := none
  reliefPlatesAvailable : Option Bool := none
  nozzlePipingPresent : Option Bool := none
  -- Independent review of the work and access to the installed vessel.
  installationWork : Option Bool := none
  insulationAdded : Option Bool := none
  operationClearance : Option Bool := none
  maintenanceClearance : Option Bool := none
  internalInspectionClearance : Option Bool := none
  externalInspectionClearance : Option Bool := none
  -- Independent review of effects at all connected nozzles and piping installation.
  pipeWeightConsidered : Option Bool := none
  contentsWeightConsidered : Option Bool := none
  temperatureExpansionConsidered : Option Bool := none
  pressureExpansionConsidered : Option Bool := none
  windConsidered : Option Bool := none
  seismicConsidered : Option Bool := none
  vibrationConsidered : Option Bool := none
  obpvscInstallationConforms : Option Bool := none
  deriving FromJson, ToJson, Inhabited

/-- Either confirmed activity triggers the check. Exclusion needs two negatives. -/
def plateWork (r : Record) : Option Bool :=
  match r.installationWork, r.insulationAdded with
  | some true, _ | _, some true => some true
  | some false, some false => some false
  | _, _ => none

theorem plateWork_scope (r : Record) :
    (plateWork r = some true ↔ r.installationWork = some true ∨ r.insulationAdded = some true) ∧
    (plateWork r = some false ↔ r.installationWork = some false ∧ r.insulationAdded = some false) := by
  unfold plateWork
  cases r.installationWork with
  | none => cases r.insulationAdded with
    | none => decide
    | some b => cases b <;> decide
  | some a =>
    cases r.insulationAdded with
    | none => cases a <;> decide
    | some b => cases a <;> cases b <;> decide

def evaluate (k : Check) (r : Record) : Option Finding := do
  guard (r.recordConfirmed == some true && r.inventoryConfirmed == some true &&
    r.recordRef.any (fun ref => !ref.trimAscii.isEmpty))
  if ← r.appealOrAlternate then return .review "Review the appeal or alternate arrangement."
  if !(← r.pressureVessel) then return .outside "The equipment is outside the pressure vessel checks."
  if k != .clearance && k != .plates then
    if !(← r.nozzlePipingPresent) then return .outside "No piping connects to the vessel nozzles."
  match k with
  | .clearance =>
    assess "The reviewer confirmed working space and access for both kinds of inspection."
      [(r.operationClearance, "operating space"), (r.maintenanceClearance, "maintenance access"),
       (r.internalInspectionClearance, "internal inspection access"),
       (r.externalInspectionClearance, "external inspection access")]
  | .plates =>
    if !(← plateWork r) then return .outside "The work involves neither installation nor added insulation."
    if !(← r.reliefPresent) then
      return .review "No relief device is recorded. Verify the protection arrangement and plate inventory."
    assess "The vessel nameplate and data plates for all recorded relief devices are accessible."
      [(r.nameplateAvailable, "vessel nameplate access"),
       (r.reliefPlatesAvailable, "access to all relief device data plates")]
  | .weights =>
    assess "The nozzle load review accounts for the piping and its contents."
      [(r.pipeWeightConsidered, "pipe weight"), (r.contentsWeightConsidered, "weight of pipe contents")]
  | .expansion =>
    assess "The review covers thermal and pressure-induced expansion, wind and seismic loads at the nozzles."
      [(r.temperatureExpansionConsidered, "thermal expansion"),
       (r.pressureExpansionConsidered, "pressure-induced expansion"),
       (r.windConsidered, "wind loads"), (r.seismicConsidered, "seismic loads")]
  | .vibration =>
    assess "The reviewer considered how piping vibration affects the nozzles."
      [(r.vibrationConsidered, "vibration effects at vessel nozzles")]
  | .installation =>
    assess "The independent review documents OBPVSC conformity for the piping installation."
      [(r.obpvscInstallationConforms, "piping installation under the OBPVSC")]

theorem missing_record (k : Check) (r : Record) (h : r.recordConfirmed ≠ some true) :
    evaluate k r = none := by simp [evaluate, guard, h]

theorem missing_inventory (k : Check) (r : Record) (h : r.inventoryConfirmed ≠ some true) :
    evaluate k r = none := by simp [evaluate, guard, h]

theorem missing_reference (k : Check) (r : Record) (h : r.recordRef = none) :
    evaluate k r = none := by simp [evaluate, guard, h]

theorem missing_nozzle_piping (k : Check) (r : Record) (ha : r.appealOrAlternate = some false)
    (hv : r.pressureVessel = some true) (hk : k ≠ .clearance) (hp : k ≠ .plates)
    (h : r.nozzlePipingPresent = none) : evaluate k r = none := by
  simp [evaluate, guard, ha, hv, hk, hp, h]

def metrics (k : Check) (r : Record) : Json :=
  match k with
  | .clearance => Json.mkObj [("operationClearance", toJson r.operationClearance),
      ("maintenanceClearance", toJson r.maintenanceClearance),
      ("internalInspectionClearance", toJson r.internalInspectionClearance),
      ("externalInspectionClearance", toJson r.externalInspectionClearance)]
  | .plates => Json.mkObj [("installationWork", toJson r.installationWork),
      ("insulationAdded", toJson r.insulationAdded), ("nameplateAvailable", toJson r.nameplateAvailable),
      ("reliefPresent", toJson r.reliefPresent), ("reliefPlatesAvailable", toJson r.reliefPlatesAvailable)]
  | .weights => Json.mkObj [("nozzlePipingPresent", toJson r.nozzlePipingPresent),
      ("pipeWeightConsidered", toJson r.pipeWeightConsidered),
      ("contentsWeightConsidered", toJson r.contentsWeightConsidered)]
  | .expansion => Json.mkObj [("nozzlePipingPresent", toJson r.nozzlePipingPresent),
      ("temperatureExpansionConsidered", toJson r.temperatureExpansionConsidered),
      ("pressureExpansionConsidered", toJson r.pressureExpansionConsidered),
      ("windConsidered", toJson r.windConsidered), ("seismicConsidered", toJson r.seismicConsidered)]
  | .vibration => Json.mkObj [("nozzlePipingPresent", toJson r.nozzlePipingPresent),
      ("vibrationConsidered", toJson r.vibrationConsidered)]
  | .installation => Json.mkObj [("nozzlePipingPresent", toJson r.nozzlePipingPresent),
      ("obpvscInstallationConforms", toJson r.obpvscInstallationConforms)]

theorem metrics_ignore_strings (k : Check) (r : Record) (ref : Option String) :
    metrics k { r with recordRef := ref } = metrics k r := rfl

section Tests

private def vessel : Record :=
  { recordRef := some "V-1", recordConfirmed := some true, inventoryConfirmed := some true,
    appealOrAlternate := some false, pressureVessel := some true, installationWork := some true,
    insulationAdded := some false, nameplateAvailable := some true, reliefPresent := some true,
    reliefPlatesAvailable := some true, nozzlePipingPresent := some true,
    operationClearance := some true, maintenanceClearance := some true,
    internalInspectionClearance := some true, externalInspectionClearance := some true,
    pipeWeightConsidered := some true, contentsWeightConsidered := some true,
    temperatureExpansionConsidered := some true, pressureExpansionConsidered := some true,
    windConsidered := some true, seismicConsidered := some true, vibrationConsidered := some true,
    obpvscInstallationConforms := some true }

private def tag (k : Check) (r : Record) : String :=
  match evaluate k r with
  | some (.met _) => "met" | some (.failed _) => "failed"
  | some (.review _) => "review" | some (.outside _) => "outside" | none => "missing"

#guard [Check.clearance, .plates, .weights, .expansion, .vibration, .installation].all fun k =>
  tag k vessel == "met" && tag k { vessel with recordRef := some "  " } == "missing" &&
  tag k { vessel with recordConfirmed := some false } == "missing" &&
  tag k { vessel with inventoryConfirmed := none } == "missing" &&
  tag k { vessel with appealOrAlternate := some true } == "review" &&
  tag k { vessel with appealOrAlternate := none } == "missing" &&
  tag k { vessel with pressureVessel := none } == "missing" &&
  tag k { vessel with pressureVessel := some false } == "outside"

private def existing : Record :=
  { vessel with installationWork := some false, nozzlePipingPresent := some false }

#guard tag .clearance existing == "met" && tag .plates existing == "outside"
#guard tag .plates { existing with insulationAdded := some true } == "met"
#guard tag .plates { existing with insulationAdded := none } == "missing"
#guard tag .plates { existing with installationWork := none } == "missing"
#guard tag .plates { existing with
  installationWork := none, insulationAdded := some true, nameplateAvailable := some false } == "failed"
#guard tag .plates { vessel with insulationAdded := none } == "met"
#guard tag .plates { vessel with reliefPresent := none } == "missing"
#guard tag .plates { vessel with reliefPresent := some false, reliefPlatesAvailable := none } == "review"
#guard tag .plates { vessel with reliefPresent := some false } == "review"

#guard [Check.weights, .expansion, .vibration, .installation].all fun k =>
  tag k existing == "outside" && tag k { vessel with nozzlePipingPresent := none } == "missing"

-- An omitted observation and a documented deficiency have different outcomes.
private def required (k : Check) (setField : Option Bool → Record) : Bool :=
  tag k (setField none) == "missing" && tag k (setField (some false)) == "failed"

#guard required .clearance fun v => { vessel with operationClearance := v }
#guard required .clearance fun v => { vessel with maintenanceClearance := v }
#guard required .clearance fun v => { vessel with internalInspectionClearance := v }
#guard required .clearance fun v => { vessel with externalInspectionClearance := v }
#guard required .plates fun v => { vessel with nameplateAvailable := v }
#guard required .plates fun v => { vessel with reliefPlatesAvailable := v }
#guard required .weights fun v => { vessel with pipeWeightConsidered := v }
#guard required .weights fun v => { vessel with contentsWeightConsidered := v }
#guard required .expansion fun v => { vessel with temperatureExpansionConsidered := v }
#guard required .expansion fun v => { vessel with pressureExpansionConsidered := v }
#guard required .expansion fun v => { vessel with windConsidered := v }
#guard required .expansion fun v => { vessel with seismicConsidered := v }
#guard required .vibration fun v => { vessel with vibrationConsidered := v }
#guard required .installation fun v => { vessel with obpvscInstallationConforms := v }
#guard (fromJson? (α := Record) (toJson vessel)).toOption.map (tag .expansion) == some "met"

end Tests
end Oregon.Building.VesselInstall
