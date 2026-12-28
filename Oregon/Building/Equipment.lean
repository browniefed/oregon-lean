import Lean

/-! OMSC §301. Evidence for one installed item. Only reviewed observations
    enter the comparison. An unknown answer is distinct from a deficiency. -/
namespace Oregon.Building.Equipment
open Lean

inductive Finding where
  | met (reason : String)
  | failed (reason : String)
  | review (reason : String)
  | outside (reason : String)
  deriving DecidableEq

def Finding.value : Finding → Option Nat
  | .met _ => some 1
  | .failed _ => some 0
  | _ => none

def Finding.reason : Finding → String
  | .met s | .failed s | .review s | .outside s => s

/-- Field descriptions are fixed by the evaluator. No source excerpts,
    asset identifiers or free-form review text enter the explanation. -/
def assess (success : String) (fields : List (Option Bool × String)) : Option Finding := do
  let known ← fields.mapM fun (v, label) => do return (← v, label)
  let issues := known.filterMap fun (v, label) => if v then none else some label
  if issues.isEmpty then return .met success
  return .failed ("The record identifies deficiencies in " ++ String.intercalate ", " issues ++ ".")

structure Program where
  refrigeration : Option Bool := none
  alternateApproval : Option Bool := none
  listedForUse : Option Bool := none
  labeledForUse : Option Bool := none
  agencyApproved : Option Bool := none
  sampleRepresentative : Option Bool := none
  standardsCovered : Option Bool := none
  testsArchived : Option Bool := none
  detailAdequate : Option Bool := none
  periodicInspection : Option Bool := none
  productionMatches : Option Bool := none
  plantRequired : Option Bool := none
  plantInspected : Option Bool := none
  objective : Option Bool := none
  competent : Option Bool := none
  conflictsDisclosed : Option Bool := none
  instrumentsAdequate : Option Bool := none
  calibrationCurrent : Option Bool := none
  experienced : Option Bool := none
  trainedTesting : Option Bool := none
  trainedSupervision : Option Bool := none
  trainedEvaluation : Option Bool := none
  deriving FromJson, ToJson, Inhabited

def Program.listing (p : Program) : Option Finding := do
  if ← p.refrigeration then return .outside "Check the separate refrigeration provision."
  if ← p.alternateApproval then return .outside "Verify the scope and conditions of the alternate approval."
  assess "The listing and label cover the recorded use."
    [(p.listedForUse, "listing for this use"), (p.labeledForUse, "labeling for this use")]

def Program.testing (p : Program) :=
  assess "The test record covers the approved agency, sample, standards and supporting records."
    [(p.agencyApproved, "agency approval"), (p.sampleRepresentative, "sample selection"),
     (p.standardsCovered, "applicable test standards"), (p.testsArchived, "test retention"),
     (p.detailAdequate, "evidence needed to verify the results")]

def Program.inspection (p : Program) : Option Finding := do
  let plant ← p.plantRequired
  assess "The inspection record covers production consistency and any required factory visit."
    ([(p.agencyApproved, "agency approval"), (p.periodicInspection, "inspection frequency"),
      (p.productionMatches, "production consistency")] ++
     if plant then [(p.plantInspected, "factory inspection")] else [])

def Program.independence (p : Program) :=
  assess "Agency qualifications, objectivity and disclosures are confirmed."
    [(p.objective, "agency objectivity"), (p.competent, "competence"),
     (p.conflictsDisclosed, "conflict disclosure")]

def Program.lab (p : Program) :=
  assess "The testing equipment and calibration program are confirmed."
    [(p.instrumentsAdequate, "instrument capability"), (p.calibrationCurrent, "periodic calibration")]

def Program.staff (p : Program) :=
  assess "The personnel record confirms experience and training across all test roles."
    [(p.experienced, "staff experience"), (p.trainedTesting, "test training"),
     (p.trainedSupervision, "supervision training"), (p.trainedEvaluation, "evaluation training")]

structure Component where
  volts : Option Bool := none
  phase : Option Bool := none
  amps : Option Bool := none
  watts : Option Bool := none
  deriving FromJson, ToJson, Inhabited

def Component.complete (c : Component) : Option Bool := do
  let volts ← c.volts
  let phase ← c.phase
  let power ← if c.amps == some true || c.watts == some true then some true
              else if c.amps.isSome && c.watts.isSome then some false else none
  return volts && phase && power

structure Plate where
  permanent : Option Bool := none
  factoryApplied : Option Bool := none
  attached : Option Bool := none
  readable : Option Bool := none
  maker : Option Bool := none
  model : Option Bool := none
  serial : Option Bool := none
  agencyMark : Option Bool := none
  electrical : Option Bool := none
  absorption : Option Bool := none
  fuelBurning : Option Bool := none
  electricHeat : Option Bool := none
  volts : Option Bool := none
  amps : Option Bool := none
  phase : Option Bool := none
  output : Option Bool := none
  clearances : Option Bool := none
  combustibleClearances : Option Bool := none
  hourlyRating : Option Bool := none
  stagedOrModulating : Option Bool := none
  minimumRating : Option Bool := none
  fuelType : Option Bool := none
  refrigerant : Option Bool := none
  coolingCapacity : Option Bool := none
  approvedFuel : Option Bool := none
  inventoryConfirmed : Option Bool := none
  components : Option (List Component) := none
  deriving FromJson, ToJson, Inhabited

def Plate.identity (p : Plate) :=
  assess "The appliance identification and condition of the plate are confirmed."
    [(p.permanent, "permanence"), (p.factoryApplied, "factory application"),
     (p.attached, "attachment"), (p.readable, "legibility"), (p.maker, "manufacturer identification"),
     (p.model, "model identification"), (p.serial, "serial identification"), (p.agencyMark, "agency mark")]

def Plate.ratings (p : Plate) : Option Finding := do
  let electric ← p.electrical
  let heat ← p.electricHeat
  let absorption ← p.absorption
  let fuel ← p.fuelBurning
  if !(electric || heat || absorption || fuel) then
    return .review "Identify the applicable appliance rating categories."
  let mut fields := []
  if electric || heat then
    fields := [(p.volts, "voltage"), (p.amps, "current"), (p.phase, "phase"), (p.output, "rated output")]
  if electric || absorption || fuel then fields := (p.clearances, "clearances") :: fields
  if heat then fields := (p.combustibleClearances, "clearance to combustibles") :: fields
  if fuel || absorption then fields := (p.hourlyRating, "hourly rating") :: fields
  if fuel then fields := (p.approvedFuel, "authorized fuel") :: fields
  if absorption then
    fields := [(p.fuelType, "fuel type"), (p.refrigerant, "refrigerant"),
               (p.coolingCapacity, "cooling capacity")] ++ fields
    if ← p.stagedOrModulating then fields := (p.minimumRating, "minimum rating") :: fields
  assess "The recorded rating fields cover all selected appliance categories." fields

def Plate.componentMarks (p : Plate) : Option Finding := do
  let electrical ← p.electrical
  let heat ← p.electricHeat
  if !(electrical || heat) then return .outside "This component check covers electrical categories."
  guard (p.inventoryConfirmed == some true)
  let cs ← p.components
  guard (!cs.isEmpty)
  let ok ← cs.mapM Component.complete
  if ok.all id then return .met "The reviewed components each have a complete electrical marking."
  if !heat then return .review "Verify the applicable rating format for ordinary electrical components."
  return .failed "An electric heating component lacks voltage, phase or both current and power information."

structure Fuel where
  fuelFired : Option Bool := none
  fuelSuitable : Option Bool := none
  altitudeSuitable : Option Bool := none
  converted : Option Bool := none
  conversionApproved : Option Bool := none
  instructionsFollowed : Option Bool := none
  altitudeLimitsVerified : Option Bool := none
  minimumW : Option Nat := none
  maximumW : Option Nat := none
  inputW : Option Nat := none
  errorW : Option Nat := none
  deriving FromJson, ToJson, Inhabited

def Fuel.suitability (f : Fuel) : Option Finding := do
  if !(← f.fuelFired) then return .outside "No fuel-fired appliance is involved."
  assess "Equipment suitability is confirmed for both the fuel and elevation."
    [(f.fuelSuitable, "fuel compatibility"), (f.altitudeSuitable, "site altitude suitability")]

def Fuel.conversion (f : Fuel) : Option Finding := do
  if !(← f.converted) then return .outside "No change of fuel was recorded."
  if f.fuelFired == some false then return .review "Reconcile the fuel conversion and equipment classification."
  assess "The change of fuel has approval and documented conformity with the instructions."
    [(f.conversionApproved, "conversion approval"), (f.instructionsFollowed, "manufacturer instructions")]

inductive Band where
  | within | below | above | uncertain
  deriving DecidableEq

def band (lo hi m e : Nat) : Band :=
  if lo + e ≤ m && m + e ≤ hi then .within
  else if m + e < lo then .below
  else if hi + e < m then .above
  else .uncertain

theorem band_sound (lo hi m e actual : Nat) (a : actual ≤ m + e) (b : m ≤ actual + e) :
    (band lo hi m e = .within → lo ≤ actual ∧ actual ≤ hi) ∧
    (band lo hi m e = .below → actual < lo) ∧ (band lo hi m e = .above → hi < actual) := by
  unfold band
  split <;> simp_all
  · omega
  split <;> simp_all
  · omega
  split <;> simp_all <;> omega

def Fuel.rate (f : Fuel) : Option Finding := do
  if !(← f.fuelFired) then return .outside "No fuel-fired appliance is involved."
  guard (f.altitudeLimitsVerified == some true)
  let lo ← f.minimumW
  let hi ← f.maximumW
  let m ← f.inputW
  let e ← f.errorW
  if hi == 0 || lo > hi || m ≤ e then return .review "Reconcile the operating input and certified rating interval."
  match band lo hi m e with
  | .within => return .met "The operating input stays within the verified altitude-specific range."
  | .above => return .failed "The operating input exceeds the altitude-specific maximum."
  | .below => return .failed "The operating input falls below the altitude-specific minimum."
  | .uncertain => return .review "Input uncertainty crosses a rating boundary."

structure Site where
  isolation : Option Bool := none
  approvedRestraint : Option Bool := none
  defective : Option Bool := none
  corrected : Option Bool := none
  approvalPreserved : Option Bool := none
  windExposed : Option Bool := none
  windDesign : Option Bool := none
  windInstalled : Option Bool := none
  seismicRequired : Option Bool := none
  seismicDesign : Option Bool := none
  seismicInstalled : Option Bool := none
  floodHazard : Option Bool := none
  datumConfirmed : Option Bool := none
  bottomUm : Option Int := none
  bottomErrorUm : Option Nat := none
  utilityLevelUm : Option Int := none
  protectionUsed : Option Bool := none
  watertight : Option Bool := none
  noAccumulation : Option Bool := none
  hydrostatic : Option Bool := none
  hydrodynamic : Option Bool := none
  buoyancy : Option Bool := none
  coastalWaveZone : Option Bool := none
  mountedOnBreakaway : Option Bool := none
  throughBreakaway : Option Bool := none
  deriving FromJson, ToJson, Inhabited

def Site.restraint (s : Site) : Option Finding := do
  if !(← s.isolation) then return .outside "No vibration isolation is recorded."
  assess "The reviewed support includes an approved supplemental restraint."
    [(s.approvedRestraint, "approved supplemental restraint")]

def Site.repair (s : Site) : Option Finding := do
  if !(← s.defective) then return .outside "No defective item is under review."
  if !(← s.corrected) then return .failed "The recorded defect remains unresolved."
  assess "The correction preserves the equipment approval or listing."
    [(s.approvalPreserved, "retention of the original approval or listing")]

def Site.wind (s : Site) : Option Finding := do
  if !(← s.windExposed) then return .outside "No wind exposure is recorded."
  assess "Wind resistance is confirmed for the design and installation."
    [(s.windDesign, "wind design"), (s.windInstalled, "installed wind resistance")]

def Site.seismic (s : Site) : Option Finding := do
  if !(← s.seismicRequired) then return .outside "No applicable seismic loading is recorded."
  assess "Seismic support and anchorage are confirmed for design and installation."
    [(s.seismicDesign, "seismic design"), (s.seismicInstalled, "installed seismic anchorage")]

def Site.protection (s : Site) : Option Finding := do
  if !(← s.protectionUsed) then return .failed "The equipment is below the utility level without the protection alternative."
  assess "The below-level design and installation record covers all reviewed flood effects."
    [(s.watertight, "water entry prevention"), (s.noAccumulation, "water accumulation prevention"),
     (s.hydrostatic, "static water loads"), (s.hydrodynamic, "moving water loads"), (s.buoyancy, "buoyancy")]

def Site.flood (s : Site) : Option Finding := do
  if !(← s.floodHazard) then
    if s.coastalWaveZone == some true then return .review "Resolve contradictory hazard classifications."
    return .outside "Outside the confirmed flood hazard area."
  guard (s.datumConfirmed == some true)
  let z ← s.bottomUm
  let e : Int := Int.ofNat (← s.bottomErrorUm)
  let level ← s.utilityLevelUm
  if level ≤ z - e then return .met "The lower elevation bound reaches the administrator's utility level."
  if z + e < level then s.protection
  else return .review "The surveyed elevation interval straddles the utility level."

def Site.coastal (s : Site) : Option Finding := do
  if !(← s.coastalWaveZone) then return .outside "Outside the confirmed coastal wave hazard branch."
  if s.floodHazard == some false then return .review "Resolve contradictory hazard classifications."
  assess "The review records no mounting or penetration at a breakaway wall."
    [(s.mountedOnBreakaway.map (!·), "mounting at a breakaway wall"),
     (s.throughBreakaway.map (!·), "penetration of a breakaway wall")]

theorem flood_without_protection (s : Site) (hazard : s.floodHazard = some true)
    (datum : s.datumConfirmed = some true) (z level : Int) (e : Nat)
    (a : s.bottomUm = some z) (b : s.bottomErrorUm = some e) (c : s.utilityLevelUm = some level)
    (noProtection : s.protectionUsed = some false) :
    ((s.flood.bind Finding.value) = some 1 ↔ level ≤ z - Int.ofNat e) := by
  simp [Site.flood, Site.protection, hazard, datum, a, b, c, noProtection, guard]
  split
  · simp_all [Finding.value]
  split <;> simp_all [Finding.value]

structure Record where
  recordConfirmed : Option Bool := none
  recordRef : Option String := none
  program : Option Program := none
  plate : Option Plate := none
  fuel : Option Fuel := none
  site : Option Site := none
  deriving FromJson, ToJson, Inhabited

end Oregon.Building.Equipment
