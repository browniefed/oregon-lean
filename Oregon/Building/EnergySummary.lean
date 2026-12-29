import Oregon.Building.Equipment

/-! 2026 ORSC R109.1.7, BCD Chapter 1 p. 13. Review a single dwelling's
    posted summary. Presence and content findings do not certify the design. -/
namespace Oregon.Building.EnergySummary
open Lean Equipment

inductive Check where
  | posting | location | permit | insulation | glazing | equipment
  | leakage | solar | ready | rating | simulated
  deriving DecidableEq

structure Record where
  recordRef : Option String := none
  recordConfirmed : Option Bool := none
  inventoryConfirmed : Option Bool := none
  newDwelling : Option Bool := none
  chapter11Selected : Option Bool := none
  exceptionOrAlternate : Option Bool := none
  posted : Option Bool := none
  builderPrepared : Option Bool := none
  preparerApproved : Option Bool := none
  durable : Option Bool := none
  conspicuous : Option Bool := none
  nearFurnace : Option Bool := none
  nearPrimaryPanel : Option Bool := none
  controlsClear : Option Bool := none
  directoryClear : Option Bool := none
  disconnectsClear : Option Bool := none
  otherElementsClear : Option Bool := none
  permitEditionShown : Option Bool := none
  pathShown : Option Bool := none
  measuresApply : Option Bool := none
  tableReferenceResolved : Option Bool := none
  selectionsShown : Option Bool := none
  envelopeRValues : Option Bool := none
  ductsOutsideConditioned : Option Bool := none
  ductRValues : Option Bool := none
  glazingPresent : Option Bool := none
  glazingU : Option Bool := none
  solarGain : Option Bool := none
  multipleValues : Option Bool := none
  largestAreaShown : Option Bool := none
  weightedAvailable : Option Bool := none
  weightedShown : Option Bool := none
  typesAndSizes : Option Bool := none
  ordinaryEquipment : Option Bool := none
  efficienciesShown : Option Bool := none
  specialHeaters : Option Bool := none
  heaterCountsShown : Option Bool := none
  heaterLocationsShown : Option Bool := none
  ductTestRequired : Option Bool := none
  ductFinalShown : Option Bool := none
  envelopeTestRequired : Option Bool := none
  envelopeFinalShown : Option Bool := none
  solarInstalled : Option Bool := none
  solarLocations : Option Bool := none
  arrayCapacity : Option Bool := none
  inverterEfficiency : Option Bool := none
  tiltAndOrientation : Option Bool := none
  readyZoneProvided : Option Bool := none
  readyLocation : Option Bool := none
  readyDimensions : Option Bool := none
  path : Option String := none
  eriDetermined : Option Bool := none
  eriWithGeneration : Option Bool := none
  eriWithoutGeneration : Option Bool := none
  simulationPermitDetails : Option Bool := none
  simulationOccupancyDetails : Option Bool := none
  deriving FromJson, ToJson, Inhabited

/-- A verified alternative is sufficient even if the unused option is unknown. -/
def either (a b : Option Bool) : Option Bool :=
  if a == some true || b == some true then some true
  else if a == some false && b == some false then some false else none

def evaluate (k : Check) (r : Record) : Option Finding := do
  guard (r.recordConfirmed == some true && r.inventoryConfirmed == some true &&
    r.recordRef.any (fun x => !x.trimAscii.isEmpty))
  if !(← r.newDwelling) then return .outside "This posting check covers newly built dwellings."
  if !(← r.chapter11Selected) then return .outside "The dwelling does not use the selected energy chapter."
  if ← r.exceptionOrAlternate then return .review "Review the approved alternative or exception."
  if !(← r.posted) then
    if k == .posting then return .failed "The required summary is not posted."
    return .review "Locate the posting before evaluating its content or placement."
  let ok := "The reviewed posting satisfies the selected disclosure check."
  match k with
  | .posting =>
    assess ok [(either r.builderPrepared r.preparerApproved,"preparer authorization"),
               (r.durable,"durability")]
  | .location =>
    assess ok [(r.conspicuous,"visibility"),(either r.nearFurnace r.nearPrimaryPanel,"posting location"),
      (r.controlsClear,"control access"),(r.directoryClear,"directory visibility"),
      (r.disconnectsClear,"disconnect access"),(r.otherElementsClear,"other obstructions")]
  | .permit =>
    let applies ← r.measuresApply
    if applies && r.tableReferenceResolved != some true then
      return .review "Reconcile the printed table reference with the approved measure schedule."
    assess ok [(r.permitEditionShown,"permit edition"),(r.pathShown,"energy path"),
               (if applies then r.selectionsShown else some true,"selected measures")]
  | .insulation =>
    let outside ← r.ductsOutsideConditioned
    assess ok [(r.envelopeRValues,"predominant installed insulation values"),
               (if outside then r.ductRValues else some true,"exterior duct insulation")]
  | .glazing =>
    let glass ← r.glazingPresent
    let multiple ← r.multipleValues
    if !glass && !multiple then return .outside "Neither glazing nor a multi-value component was reported."
    let weighted ← if multiple then r.weightedAvailable else pure false
    assess ok [(if glass then r.glazingU else some true,"fenestration thermal transmittance"),
               (if glass then r.solarGain else some true,"solar gain coefficient"),
               (if multiple then r.largestAreaShown else some true,"largest-area value"),
               (if weighted then r.weightedShown else some true,"available area-weighted value")]
  | .equipment =>
    let standard ← r.ordinaryEquipment
    let special ← r.specialHeaters
    if !standard && !special then return .review "Reconcile the missing equipment inventory."
    assess ok [(r.typesAndSizes,"equipment types and sizes"),
               (if standard then r.efficienciesShown else some true,"equipment efficiencies"),
               (if special then r.heaterCountsShown else some true,"special heater counts"),
               (if special then r.heaterLocationsShown else some true,"special heater locations")]
  | .leakage =>
    let duct ← r.ductTestRequired
    let envelope ← r.envelopeTestRequired
    if !duct && !envelope then return .outside "No required leakage test was identified."
    assess ok [(if duct then r.ductFinalShown else some true,"final duct test result"),
               (if envelope then r.envelopeFinalShown else some true,"final envelope test result")]
  | .solar =>
    if !(← r.solarInstalled) then return .outside "No installed on-site solar system was identified."
    assess ok [(r.solarLocations,"installed solar locations"),(r.arrayCapacity,"array capacity"),
               (r.inverterEfficiency,"inverter efficiency"),(r.tiltAndOrientation,"tilt and orientation")]
  | .ready =>
    if !(← r.readyZoneProvided) then return .outside "No solar-ready zone was provided."
    assess ok [(r.readyLocation,"solar-ready zone location"),(r.readyDimensions,"solar-ready zone dimensions")]
  | .rating | .simulated =>
    let path ← r.path
    if !["prescriptive","eri","simulated"].contains path then return .review "Confirm the approved energy path."
    if k == .rating then
      if path == "eri" && r.eriDetermined == some false then
        return .review "Reconcile the chosen energy rating path with the absent rating."
      if path != "eri" then
        if !(← r.eriDetermined) then return .outside "No energy rating was determined."
      assess ok [(r.eriWithGeneration,"rating including generation"),
                 (r.eriWithoutGeneration,"rating excluding generation")]
    else
      if path != "simulated" then return .outside "This dwelling does not use simulated performance."
      assess ok [(r.simulationPermitDetails,"permit-stage performance report details"),
                 (r.simulationOccupancyDetails,"occupancy-stage performance report details")]

theorem unconfirmed (k : Check) (r : Record) (h : r.inventoryConfirmed ≠ some true) :
    evaluate k r = none := by simp [evaluate, guard, h]

theorem no_posting (k : Check) (r : Record) (h : r.posted ≠ some true) (msg : String) :
    evaluate k r ≠ some (.met msg) := by
  rcases hp : r.posted with _ | ⟨_ | _⟩
  · simp [evaluate, hp, guard, Option.bind_eq_some_iff]
  · simp [evaluate, hp, guard, Option.bind_eq_some_iff]
    grind
  · contradiction

def metrics (k : Check) (r : Record) : Json :=
  let branch := match k with
    | .leakage => [("ductTestRequired",toJson r.ductTestRequired),
                   ("envelopeTestRequired",toJson r.envelopeTestRequired)]
    | .equipment => [("ordinaryEquipment",toJson r.ordinaryEquipment),
                     ("specialHeaters",toJson r.specialHeaters)]
    | .permit => [("measuresApply",toJson r.measuresApply)]
    | _ => []
  Json.mkObj (("posted",toJson r.posted) :: branch)

end Oregon.Building.EnergySummary
