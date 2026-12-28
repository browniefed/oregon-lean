import Oregon.Building.Duct

/-! 2026 ORSC N1105.8 and N1102.3.1–2 item 3. Separate decisions for
    a verified equipment pair or the elected prescriptive exception. -/
namespace Oregon.Building.Split
open Lean Equipment
open Garage (Reading)

inductive Check where
  | operation | stage | backup | exceptionPath
  deriving DecidableEq

structure Record where
  recordRef : Option String := none
  recordConfirmed : Option Bool := none
  inventoryConfirmed : Option Bool := none
  prescriptive : Option Bool := none
  newDwelling : Option Bool := none
  splitCooling : Option Bool := none
  pairConfirmed : Option Bool := none
  coolingOptOut : Option Bool := none
  heating : Option Bool := none
  cooling : Option Bool := none
  firstStage : Option Bool := none
  designSource : Option Bool := none
  respondsToShortfall : Option Bool := none
  envelopeVerified : Option Bool := none
  ductsInside : Option Bool := none
  equipmentInside : Option Bool := none
  exteriorRoute : Option Bool := none
  dwellingConfirmed : Option Bool := none
  dwellingMm2 : Option Reading := none
  basis : Option String := none
  measuresVerified : Option Bool := none
  measures : Option Nat := none
  deriving FromJson, ToJson, Inhabited

def target (r : Record) : Option Nat := do
  guard (r.dwellingConfirmed == some true)
  let large ← Duct.largeDwelling (← r.dwellingMm2) r.basis
  return if large then 4 else 3

def exceptionFields (r : Record) : Option (List (Option Bool × String)) := do
  let count ← r.measures
  let required ← target r
  return [(r.envelopeVerified,"envelope"),(r.ductsInside,"ducts"),
          (r.equipmentInside,"equipment"),(r.exteriorRoute.map (!·),"conflict"),
          (some (decide (required ≤ count)),"measures")]

def evaluate (k : Check) (r : Record) : Option Finding := do
  guard (r.recordConfirmed == some true && r.inventoryConfirmed == some true &&
    r.recordRef.any (fun ref => !ref.trimAscii.isEmpty))
  if !(← r.prescriptive) then return .review "Confirm the energy compliance path."
  if !(← r.newDwelling) then return .outside "This screen covers new dwellings."
  if !(← r.splitCooling) then return .outside "The residence has no split-system cooling."
  guard (r.pairConfirmed == some true)
  let elected ← r.coolingOptOut
  if elected != (k == .exceptionPath) then
    if elected then return .review "Verify the claimed exception before excluding heat pump operation."
    return .outside "The exception was not elected."
  match k with
  | .operation =>
    assess "The matched equipment provides heating and cooling."
      [(r.heating,"heat pump heating"),(r.cooling,"cooling")]
  | .stage =>
    assess "The heat pump supplies the initial heating stage."
      [(r.firstStage,"first-stage operation")]
  | .backup =>
    assess "The design heat source responds to a heating shortfall."
      [(r.designSource,"design heating source"),(r.respondsToShortfall,"changeover")]
  | .exceptionPath =>
    guard (r.dwellingConfirmed == some true && r.measuresVerified == some true)
    let area ← r.dwellingMm2
    guard (area.low > 0 && (r.basis == some "US" || r.basis == some "SI"))
    if (target r).isNone then return .review "Verify dwelling size at the measure boundary."
    assess "The verified measures and envelope conditions support this exception." (← exceptionFields r)

def metrics (k : Check) (r : Record) : Json :=
  if k == .exceptionPath then
    let issues := ((exceptionFields r).getD []).filterMap fun (v,k) =>
      if v == some false then some k else none
    Json.mkObj [("measures",toJson r.measures),("requiredMeasures",toJson (target r)),
      ("issues",toJson issues)]
  else Json.mkObj []

end Oregon.Building.Split
