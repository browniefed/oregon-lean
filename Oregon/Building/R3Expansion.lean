import Oregon.Building.HeatMeasure
import Oregon.Building.Measurement

/-! Oregon BCD Statewide Alternate Method 26-02 (November 2026).
    Each finding describes one condition of the elected design option.
    It cannot assign an occupancy or approve a departure from the OSSC. -/
namespace Oregon.Building.R3Expansion
open Lean Equipment
open Garage (Reading)
open Measurement (Range)

inductive Check where
  | stories | height | roof | dwellings | multifamily | totalArea
  | occupancy | sharedArea | partitions | horizontal | sameLot | residence
  | alarms | exterior | escape | energyBasis | energyMeasure
  | prescriptive | floorLoad | sharedLoad | conversion
  deriving DecidableEq

structure Dwelling where
  selection : Option String := none
  equipment : Option HeatMeasure.Record := none
  allElectric : Option Bool := none
  primaryZoneReplacement : Option Bool := none
  bedroomControls : Option Bool := none
  deriving FromJson, ToJson, Inhabited

structure Record where
  recordRef : Option String := none
  recordConfirmed : Option Bool := none
  inventoryConfirmed : Option Bool := none
  elected : Option Bool := none
  storiesAboveGrade : Option Nat := none
  unitCount : Option Nat := none
  heightUm : Option Reading := none
  occupiedRoofAboveThird : Option Bool := none
  typeBAddressed : Option Bool := none
  totalAreaUm2 : Option Reading := none
  otherOccupancy : Option Bool := none
  garageOrCarport : Option Bool := none
  sharedAreaUm2 : Option Reading := none
  partitions708 : Option Bool := none
  horizontal711 : Option Bool := none
  otherBuildingOnLot : Option Bool := none
  sameBuildingAnalysis : Option Bool := none
  lotSeparationAddressed : Option Bool := none
  residentialOnly : Option Bool := none
  publicAccommodation : Option Bool := none
  alarmsReviewed : Option Bool := none
  wallReliefClaimed : Option Bool := none
  minFireDistanceUm : Option Reading := none
  escapeReviewed : Option Bool := none
  energyPath : Option String := none
  dwellingBasis : Option Bool := none
  splitSystemsHeatPumps : Option Bool := none
  conditionedDuctsInside : Option Bool := none
  units : Option (List Dwelling) := none
  structuralPath : Option String := none
  prescriptiveLimits : Option Bool := none
  floorMilliPsf : Option Reading := none
  sharedLoadsApply : Option Bool := none
  sharedMilliPsf : Option Reading := none
  conversion : Option Bool := none
  legallyExisting : Option Bool := none
  chapter34Prescriptive : Option Bool := none
  deriving FromJson, ToJson, Inhabited

def ft := 304800
def sqft := ft * ft

def comparison (k : Check) (r : Record) : Option Range := do
  match k with
  | .stories => return ⟨⟨← r.storiesAboveGrade, 0⟩, "stories", 0, some 3⟩
  | .dwellings => return ⟨⟨← r.unitCount, 0⟩, "units", 1, some 4⟩
  | .height => return ⟨← r.heightUm, "um", 0, some (35 * ft)⟩
  | .totalArea => return ⟨← r.totalAreaUm2, "um2", 0, some (7000 * sqft)⟩
  | .sharedArea => return ⟨← r.sharedAreaUm2, "um2", 0, some (200 * sqft)⟩
  | .exterior => return ⟨← r.minFireDistanceUm, "um", 5 * ft, none⟩
  | .floorLoad => return ⟨← r.floorMilliPsf, "milli-lb/ft2", 40000, none⟩
  | .sharedLoad => return ⟨← r.sharedMilliPsf, "milli-lb/ft2", 40000, none⟩
  | _ => none

/-- Reuse the 2026 table comparisons. An unselected system cannot supply credit.
    An unconfirmed dwelling record cannot establish that no measure was selected. -/
def measure (d : Dwelling) : Option Finding := do
  let choice ← d.selection
  let e ← d.equipment
  guard (e.recordConfirmed == some true && e.inventoryConfirmed == some true &&
    e.recordRef.any (fun x => !x.trimAscii.isEmpty))
  if choice == "none" || choice == "other" then
    return .failed "No eligible additional measure is documented."
  guard (e.prescriptive == some true && e.selected == some true)
  if choice == "5" then
    guard (e.system == some "ductless")
    let criteria ← assess "Ductless configuration verified."
      [(d.allElectric,"all-electric heating"), (d.primaryZoneReplacement,"primary zone substitution"),
       (d.bedroomControls,"bedroom thermostats")]
    if criteria.value != some 1 then return criteria
    return HeatMeasure.verdict (HeatMeasure.compareRating (← e.hspf2) 9000)
  let system ← e.system
  let kind ← match choice, system with
    | "1", "gasFurnace" | "1", "gasBoiler" => some HeatMeasure.Kind.gas
    | "1", "groundSource" => some .ground
    | "1", "airSource" => some .air
    | "2", "naturalGasWater" | "2", "propaneWater" => some .gasWater
    | "2", "electricPumpWater" => some .pumpWater
    | _, _ => none
  let performance ← HeatMeasure.evaluate ⟨kind, true⟩ e
  if performance.value != some 1 then return performance
  if choice == "1" then
    let air ← HeatMeasure.evaluate ⟨.combustion, true⟩ e
    if air.value == some 0 then return air
  return performance

def allMeasures (n : Nat) (units : List Dwelling) : Option Finding := do
  guard (n > 0 && units.length == n)
  let refs ← units.mapM fun d => do (← d.equipment).recordRef
  guard (refs.Nodup && refs.all fun s => !s.trimAscii.isEmpty)
  let findings ← units.mapM measure
  for (finding, i) in findings.zipIdx do
    if finding.value == some 0 then return .failed s!"Dwelling {i+1}. {finding.reason}"
  if findings.all (fun f => f.value == some 1) then
    return .met "Each surveyed dwelling has a qualifying additional measure."
  return .review "Resolve the equipment evidence for each dwelling."

def evaluate (k : Check) (r : Record) : Option Finding := do
  guard (r.recordConfirmed == some true && r.inventoryConfirmed == some true &&
    r.recordRef.any (fun s => !s.trimAscii.isEmpty))
  if !(← r.elected) then return .outside "The applicant did not elect the R-3 expansion option."
  match k with
  | .roof =>
    assess "No occupied roof is above the third story."
      [((← r.occupiedRoofAboveThird) == false, "occupied roof location")]
  | .multifamily =>
    let n ← r.unitCount
    guard (n > 0)
    if n > 4 then return .review "Resolve the dwelling count before applying the four-unit branch."
    if n < 4 then return .outside "The four-unit design review is outside this check."
    assess "The four-unit accessibility design has been addressed."
      [(r.typeBAddressed, "covered multifamily and Type B review")]
  | .occupancy =>
    assess "The reviewed uses exclude prohibited mixed occupancies."
      [((← r.otherOccupancy) == false, "other occupancies"),
       ((← r.garageOrCarport) == false, "private garage or carport")]
  | .partitions =>
    assess "The vertical boundary inspection was affirmative."
      [(r.partitions708, "one-hour fire partitions and their continuity")]
  | .horizontal =>
    assess "The horizontal boundary inspection was affirmative."
      [(r.horizontal711, "one-hour horizontal assemblies and their continuity")]
  | .sameLot =>
    if !(← r.otherBuildingOnLot) then
      if r.sameBuildingAnalysis == some true || r.lotSeparationAddressed == some true then
        return .review "Resolve the conflicting evidence about other buildings on this lot."
      return .outside "There is no other building on this lot."
    assess "The buildings were reviewed separately for fire separation."
      [((← r.sameBuildingAnalysis) == false, "combined building analysis"),
       (r.lotSeparationAddressed, "fire separation on the same lot")]
  | .residence =>
    assess "Only residential use is documented."
      [(r.residentialOnly, "nonresidential use"),
       ((← r.publicAccommodation) == false, "public accommodation or transient use")]
  | .alarms =>
    assess "The dwelling alarm review was affirmative."
      [(r.alarmsReviewed, "smoke and carbon monoxide alarm provision in all dwellings")]
  | .escape =>
    assess "The emergency opening review was affirmative."
      [(r.escapeReviewed, "emergency escape and rescue openings")]
  | .energyBasis | .energyMeasure =>
    let path ← r.energyPath
    if path == "OSSC13" then return .outside "Review the standard energy pathway separately."
    if path != "ORSC11" then return .review "Confirm the elected energy path."
    if k == .energyBasis then
      return ← assess "The simplified energy assumptions are documented."
        [(r.dwellingBasis, "separate dwelling review"), (r.splitSystemsHeatPumps, "split systems"),
         (r.conditionedDuctsInside, "conditioned-air ducts outside the envelope")]
    allMeasures (← r.unitCount) (← r.units)
  | .prescriptive | .floorLoad | .sharedLoad =>
    let path ← r.structuralPath
    if path == "ORSC" then
      if k != .prescriptive then return .outside "This load check applies to nonprescriptive design."
      return ← assess "The prescriptive design limitations were verified."
        [(r.prescriptiveLimits, "ORSC prescriptive limitations")]
    if path != "engineered" then return .review "Confirm the structural design path."
    if k == .prescriptive then return .outside "Review the engineered structural design separately."
    if k == .sharedLoad then
      if !(← r.sharedLoadsApply) then
        if r.sharedAreaUm2.any (·.high > 0) || r.sharedMilliPsf.isSome then
          return .review "Resolve the conflicting evidence about shared spaces and their loads."
        return .outside "No applicable corridor, stair or shared space."
    return (← comparison k r).decideReading
  | .conversion =>
    if !(← r.conversion) then
      if r.chapter34Prescriptive == some true then
        return .review "Resolve the conflicting evidence about conversion of this building."
      return .outside "This building is not a conversion."
    if !(← r.legallyExisting) then return .review "Resolve the legal status of the existing building."
    assess "The Chapter 34 prescriptive method is documented."
      [(r.chapter34Prescriptive, "conversion compliance method")]
  | _ =>
    if k == .exterior then
      if !(← r.wallReliefClaimed) then return .outside "No wall or opening relief is claimed."
    let x ← comparison k r
    if k == .height || k == .totalArea || k == .dwellings then guard (x.reading.low > 0)
    return x.decideReading

theorem missing_election (k : Check) (r : Record) (h : r.elected = none) :
    evaluate k r = none := by simp [evaluate, guard, h]

/-- A documented shared load cannot coexist with an exclusion from the load check. -/
theorem shared_load_exclusion (r : Record) (reason : String)
    (h : evaluate .sharedLoad r = some (.outside reason)) (apply : r.sharedLoadsApply = some false)
    (path : r.structuralPath = some "engineered") (elected : r.elected = some true) :
    r.sharedMilliPsf = none := by
  cases load : r.sharedMilliPsf with
  | none => rfl
  | some x =>
    simp [evaluate, guard, apply, path, elected, load] at h
    split at h
    · cases h
    · cases h

def metrics (k : Check) (r : Record) : Json :=
  Json.mkObj [("comparison",toJson (comparison k r))]

end Oregon.Building.R3Expansion
