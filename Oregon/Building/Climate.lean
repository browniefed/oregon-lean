import Oregon.Building.Measurement

/-! Selected 2026 ORSC N1105.4 controls. System inventory and individual
    control capabilities are separate determinations. -/
namespace Oregon.Building.Climate
open Lean Equipment
open Garage (Reading)
open Measurement (Range)

inductive Check where
  | presence | low | high | sequence | band | setback | reset | smart | humidity | upper | lower
  deriving DecidableEq

structure Record where
  recordRef : Option String := none
  recordConfirmed : Option Bool := none
  inventoryConfirmed : Option Bool := none
  prescriptive : Option Bool := none
  thermostatCount : Option Nat := none
  humidistatCount : Option Nat := none
  additionCount : Option Nat := none
  addsMoisture : Option Bool := none
  newConstruction : Option Bool := none
  mode : Option String := none
  scale : Option String := none
  minMilli : Option Reading := none
  maxMilli : Option Reading := none
  bandMilli : Option Reading := none
  outputVerified : Option Bool := none
  sequential : Option Bool := none
  setbackException : Option Bool := none
  accessible : Option Bool := none
  automatic : Option Bool := none
  passiveReset : Option Bool := none
  smartException : Option Bool := none
  energyStarCriteria : Option Bool := none
  occupancy : Option Bool := none
  geofence : Option Bool := none
  approvedEquivalent : Option Bool := none
  controlsAddition : Option Bool := none
  controlsRemoval : Option Bool := none
  additionCutoff : Option Reading := none
  removalCutoff : Option Reading := none
  deriving FromJson, ToJson, Inhabited

def limits (k : Check) (r : Record) : Option Range := do
  match k with
  | .presence => return ⟨⟨← r.thermostatCount,0⟩,"thermostats",1,none⟩
  | .humidity => return ⟨⟨← r.additionCount,0⟩,"humidistats",1,none⟩
  | .upper => return ⟨← r.additionCutoff,"milli-percent RH",0,some 30000⟩
  | .lower => return ⟨← r.removalCutoff,"milli-percent RH",60000,none⟩
  | _ =>
    let scale ← r.scale
    guard (scale == "F" || scale == "C")
    let us := scale == "F"
    let unit := if us then "milli-F" else "milli-C"
    let mode ← r.mode
    match k with
    | .low =>
      let limit := if mode == "cool" then (if us then 70000 else 21000)
                   else (if us then 55000 else 13000)
      return ⟨← r.minMilli,unit,0,some limit⟩
    | .high =>
      let limit := if mode == "heat" then (if us then 75000 else 24000)
                   else (if us then 85000 else 29000)
      return ⟨← r.maxMilli,unit,limit,none⟩
    | .band => return ⟨← r.bandMilli,unit,if us then 5000 else 2800,none⟩
    | _ => none

def evaluate (k : Check) (r : Record) : Option Finding := do
  guard (r.recordConfirmed == some true && r.inventoryConfirmed == some true &&
    r.recordRef.any (fun ref => !ref.trimAscii.isEmpty))
  if !(← r.prescriptive) then return .review "Verify the applicable energy path."
  if k == .humidity then
    if !(← r.addsMoisture) then return .outside "No humidity addition was identified."
    guard ((← r.additionCount) ≤ (← r.humidistatCount))
  else if k == .upper || k == .lower then
    guard ((← r.humidistatCount) > 0)
    if k == .upper then
      if !(← r.controlsAddition) then return .outside "This controller does not regulate addition."
      if !(← r.addsMoisture) then return .review "Reconcile the system and humidistat assignments."
    else
      if !(← r.controlsRemoval) then return .outside "This controller does not regulate removal."
    let x ← limits k r
    if x.reading.high > 100000 then return .review "Verify the relative humidity scale."
    return x.decideReading
  else if k != .presence then
    guard ((← r.thermostatCount) > 0)
    let mode ← r.mode
    if !["heat","cool","both"].contains mode then return .review "Identify the thermostat function."
    if (k == .sequence || k == .band) && mode != "both" then
      return .outside "The thermostat serves a single mode."
    match k with
    | .sequence => return ← assess "Sequential control is available." [(r.sequential,"sequential operation")]
    | .band => guard (r.outputVerified == some true)
    | .low | .high =>
      if let some lo := r.minMilli then
        if let some hi := r.maxMilli then
          if hi.high < lo.low then return .review "Reconcile the reversed thermostat limits."
    | .setback =>
      if ← r.setbackException then return .review "Review the claimed setback exception."
      return ← assess "Automatic energy reduction is accessible."
        [(r.automatic,"automatic reduction"),(r.accessible,"accessibility")]
    | .reset =>
      if mode == "cool" then return .outside "No heating target is controlled."
      return ← assess "The heating setback uses no active energy to reach its lower target."
        [(r.passiveReset,"passive reset")]
    | .smart =>
      if !(← r.newConstruction) then return .outside "Review existing controls separately."
      if ← r.smartException then return .review "Verify the approved smart control exception."
      let features := [r.occupancy,r.geofence,r.approvedEquivalent]
      let suitable := if features.contains (some true) then some true
                      else if features.all (· == some false) then some false else none
      return ← assess "Smart thermostat criteria and control feature were confirmed."
        [(r.energyStarCriteria,"product criteria"),(suitable,"control feature")]
    | _ => return ← none
  return (← limits k r).decideReading

def metrics (k : Check) (r : Record) : Json :=
  match limits k r with
  | some x => Json.mkObj [("comparison",toJson x)]
  | none => Json.mkObj []

end Oregon.Building.Climate
