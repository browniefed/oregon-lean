import Oregon.Building.Alternatives
import Oregon.Building.Garage

/-! Independent 2023 ORSC mechanical and fuel gas screens. A reviewer selects
    the applicable chapters and identifies the lowest source of ignition. -/
namespace Oregon.Building.GarageAppliance
open Lean Equipment Alternatives
open Garage (Reading)

inductive Check where
  | anchorage | mechanicalIgnition | barrier | designedVentilation
  | listing | trussDesign | trussCapacity | wood | designedAir | gasIgnition | clearance
  deriving DecidableEq

structure Record where
  recordRef : Option String := none
  recordConfirmed : Option Bool := none
  inventoryConfirmed : Option Bool := none
  mechanicalApplies : Option Bool := none
  gasApplies : Option Bool := none
  stateBoilerJurisdiction : Option Bool := none
  heatingAppliance : Option Bool := none
  otherException : Option Bool := none
  location : Option String := none
  insideOrMounted : Option Bool := none
  fixedDesign : Option Bool := none
  anchorageApproved : Option Bool := none
  hasIgnition : Option Bool := none
  vaporCapable : Option Bool := none
  mechanicalException : Option Bool := none
  gasException : Option Bool := none
  ignitionUm : Option Reading := none
  applianceUm : Option Reading := none
  basis : Option String := none
  subjectToDamage : Option Bool := none
  approvedBarrier : Option Bool := none
  impactProtected : Option Bool := none
  ventilationAlternative : Option Bool := none
  ventilationApproved : Option Bool := none
  ventilationAdequate : Option Bool := none
  listedForUse : Option Bool := none
  labeledForUse : Option Bool := none
  alternativeApproved : Option Bool := none
  evaluationApproved : Option Bool := none
  trussAltered : Option Bool := none
  designApproved : Option Bool := none
  addedLoad : Option Bool := none
  capacityVerified : Option Bool := none
  woodCut : Option Bool := none
  manufacturerAllows : Option Bool := none
  alterationDesigned : Option Bool := none
  designedAirSystem : Option Bool := none
  methodApproved : Option Bool := none
  combustionAdequate : Option Bool := none
  ventilationAdequateGas : Option Bool := none
  dilutionAdequate : Option Bool := none
  deriving FromJson, ToJson, Inhabited

def mechanical (k : Check) : Bool :=
  match k with
  | .anchorage | .mechanicalIgnition | .barrier | .designedVentilation => true
  | _ => false

def minimum (k : Check) (basis : Option String) : Option Nat :=
  match k, basis with
  | .mechanicalIgnition, some "US" | .gasIgnition, some "US" => some 457200
  | .mechanicalIgnition, some "SI" | .gasIgnition, some "SI" => some 457000
  | .clearance, some "US" => some 1828800
  | .clearance, some "SI" => some 1829000
  | _, _ => none

def height (x : Reading) (n : Nat) : Finding :=
  if x.low ≥ n then .met "The lowest plausible elevation meets the applicable minimum."
  else if x.high < n then .failed "Even the highest plausible elevation falls short."
  else .review "The elevation interval crosses the applicable minimum."

theorem height_sound (x : Reading) (n actual : Nat) (h : x.low ≤ actual ∧ actual ≤ x.high) :
    ((height x n).value = some 1 → n ≤ actual) ∧
    ((height x n).value = some 0 → actual < n) := by
  unfold height
  repeat' split
  all_goals simp [Finding.value] <;> omega

def elevation (k : Check) (r : Record) : Option Finding := do
  let location ← r.location
  guard (["privateGarage", "garage", "communicatingNonliving", "other"].contains location)
  if location == "other" then return .outside "This location falls outside the garage elevation check."
  if k == .clearance then
    if location != "privateGarage" then return .outside "This clearance covers private garages only."
    if ← r.impactProtected then
      if r.subjectToDamage == some true && r.approvedBarrier == some false then
        return .review "Reconcile the impact protection and barrier records."
      return .outside "Verified vehicle protection excludes the private garage height condition."
    if r.approvedBarrier == some true then
      return .review "Resolve the recorded barrier and the claim of no impact protection."
  else
    if k == .gasIgnition then
      if location == "communicatingNonliving" then
        return .outside "The gas location check covers the garage itself."
      if !(← r.vaporCapable) then return .outside "The reviewer excluded the vapor ignition trigger."
      if ← r.gasException then return .review "Verify the ignition exception under the fuel gas chapter."
    else
      if ← r.mechanicalException then return .review "Verify the mechanical ignition exception."
    if !(← r.hasIgnition) then
      if r.ignitionUm.isSome || r.vaporCapable == some true then
        return .review "Resolve the conflicting ignition evidence."
      return .outside "No ignition source was identified."
  if let some a := r.applianceUm then
    if let some i := r.ignitionUm then
      if i.high < a.low then return .review "Reconcile the source and appliance elevations."
  let reading ← if k == .clearance then r.applianceUm else r.ignitionUm
  return height reading (← minimum k r.basis)

def listing (r : Record) : Option Finding := do
  let listed ← r.listedForUse
  if listed then
    return ← eitherRoute [r.labeledForUse, r.alternativeApproved] "the application"
  if !(← r.alternativeApproved) then return .failed "The unlisted appliance lacks alternate approval."
  if !(← r.evaluationApproved) then return .review "Reconcile the approval and its supporting evaluation."
  return .met "The review confirms the alternative approval and supporting evaluation."

def evaluate (k : Check) (r : Record) : Option Finding := do
  guard (r.recordConfirmed == some true && r.inventoryConfirmed == some true &&
    r.recordRef.any (fun ref => !ref.trimAscii.isEmpty))
  if !(← r.heatingAppliance) then return .outside "This survey covers heating appliances only."
  if ← r.stateBoilerJurisdiction then return .review "Refer the installation to the state boiler program."
  let applies ← if mechanical k then r.mechanicalApplies else r.gasApplies
  if !applies then return .outside "The reviewer excluded this chapter for the appliance."
  if ← r.otherException then return .review "Verify the additional exception before relying on this record."
  match k with
  | .anchorage =>
    if !(← r.insideOrMounted) then
      return .outside "Review independent outdoor support under BCD interpretation 25-02."
    if !(← r.fixedDesign) then return .outside "The appliance is not designed for fixed installation."
    assess "The fastening review confirms approval." [(r.anchorageApproved, "approved fastening or anchorage")]
  | .mechanicalIgnition | .gasIgnition | .clearance => elevation k r
  | .barrier =>
    if !(← r.subjectToDamage) then return .outside "The reviewer found no exposure to vehicle damage."
    assess "The barrier review confirms approval." [(r.approvedBarrier, "an approved vehicle barrier")]
  | .designedVentilation =>
    if !(← r.ventilationAlternative) then return .outside "The special mechanical design route was not selected."
    assess "The review confirms design approval and air supply."
      [(r.ventilationApproved,"approved ventilation design"), (r.ventilationAdequate,"ventilation and dilution air")]
  | .listing => listing r
  | .trussDesign =>
    if !(← r.trussAltered) then return .outside "No alteration to a truss was reported."
    assess "The truss alteration has an approved design." [(r.designApproved,"nonprescriptive design approval")]
  | .trussCapacity =>
    if !(← r.addedLoad) then return .outside "No added truss load was reported."
    assess "The additional load is verified." [(r.capacityVerified,"truss load capacity")]
  | .wood =>
    if !(← r.woodCut) then return .outside "No covered engineered wood modification was reported."
    eitherRoute [r.manufacturerAllows, r.alterationDesigned] "the reviewed engineered wood alteration"
  | .designedAir =>
    if !(← r.designedAirSystem) then return .outside "Review other combustion air arrangements separately."
    assess "The review confirms the method and air supply."
      [(r.methodApproved,"approved method"), (r.combustionAdequate,"combustion air"),
       (r.ventilationAdequateGas,"ventilation air"), (r.dilutionAdequate,"dilution air")]

def metrics (k : Check) (r : Record) : Json :=
  match minimum k r.basis with
  | none => Json.mkObj []
  | some n => Json.mkObj [("minimumUm", toJson n),
      ("heightUm", toJson (if k == .clearance then r.applianceUm else r.ignitionUm))]

theorem incomplete (k : Check) (r : Record) (h : r.inventoryConfirmed ≠ some true) :
    evaluate k r = none := by simp [evaluate, guard, h]

end Oregon.Building.GarageAppliance
