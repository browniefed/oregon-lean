import Oregon.Building.Garage

/-! 2023 ORSC, Oregon BCD SAM 24-02 (January 2024), p. 2.
    The memo uses two section numbers. Confirm the governing provision
    for the permit before applying the rule printed under N1105.4.1.2.
    https://www.oregon.gov/bcd/codes-stand/Documents/sam-24-02-smartthermostat.pdf -/
namespace Oregon.Building.SmartStat
open Lean Equipment
open Garage (Reading)

inductive Check where
  | smart
  deriving DecidableEq

/-- One reviewed control and the equipment it serves. Only mode and
    rated capacities come from the model. -/
structure Record where
  recordRef : Option String := none
  recordConfirmed : Option Bool := none
  inventoryConfirmed : Option Bool := none
  newConstruction : Option Bool := none
  provisionConfirmed : Option Bool := none
  appealOrAlternate : Option Bool := none
  individualUnit : Option Bool := none
  /-- The reviewer confirmed that the printed kW limits govern this comparison.
      A rating expressed in watts alone does not establish that choice. -/
  siBasisConfirmed : Option Bool := none
  /-- heating, cooling or both. Omit the rating for an absent mode. -/
  mode : Option String := none
  heatingW : Option Reading := none
  coolingW : Option Reading := none
  energyStarCriteria : Option Bool := none
  integralOccupancy : Option Bool := none
  geofence : Option Bool := none
  approvedEquivalent : Option Bool := none
  samChosen : Option Bool := none
  samConfirmed : Option Bool := none
  variableSpeedCompressor : Option Bool := none
  /-- The installation instructions mandate the manufacturer's programmable control. -/
  instructionsRequireProgrammable : Option Bool := none
  officialApproval : Option Bool := none
  /-- The installed product is the programmable model required by those instructions. -/
  manufacturerProgrammableInstalled : Option Bool := none
  deriving FromJson, ToJson, Inhabited

def heatingLimitW : Nat := 2000
def coolingLimitW : Nat := 5300

/-- True throughout the interval, false throughout, or unresolved. -/
def smallHeating (d : Reading) : Option Bool :=
  if d.high ≤ heatingLimitW then some true
  else if d.low > heatingLimitW then some false else none

def smallCooling (d : Reading) : Option Bool :=
  if d.high < coolingLimitW then some true
  else if d.low ≥ coolingLimitW then some false else none

theorem capacity_sound (d : Reading) (x : Nat) (hx : d.low ≤ x ∧ x ≤ d.high) :
    (smallHeating d = some true → x ≤ 2000) ∧
    (smallHeating d = some false → 2000 < x) ∧
    (smallCooling d = some true → x < 5300) ∧
    (smallCooling d = some false → 5300 ≤ x) := by
  unfold smallHeating smallCooling heatingLimitW coolingLimitW
  repeat' split
  all_goals simp_all <;> omega

/-- A positive alternative suffices. Excluding every alternative requires
    a reviewed negative for each. -/
private def anyConfirmed (xs : List (Option Bool)) : Option Bool :=
  if xs.contains (some true) then some true
  else if xs.all (· == some false) then some false else none

private def controls (r : Record) : Option Finding := do
  let elected ← r.samChosen
  let feature := anyConfirmed [r.integralOccupancy, r.geofence, r.approvedEquivalent]
  if r.energyStarCriteria == some true && feature == some true then
    return .met "The installed thermostat meets ENERGY STAR criteria and has a qualifying control feature."
  if elected then
    if !(← r.samConfirmed) then return .review "Verify that SAM 24-02 applies to this permit."
    let facts ← [r.variableSpeedCompressor, r.instructionsRequireProgrammable,
      r.officialApproval, r.manufacturerProgrammableInstalled].mapM id
    if facts.all id then
      return .met "The installed programmable control meets the approved variable-speed exception."
  -- A rejected or unselected exception alone cannot establish a deficiency.
  if r.energyStarCriteria == some false then
    return .failed "The product misses ENERGY STAR criteria and no selected exception applies."
  if feature == some false then
    return .failed "The thermostat lacks a qualifying control feature and no selected exception applies."
  none

theorem missing_approval (r : Record) (h : r.officialApproval = none)
    (chosen : r.samChosen = some true) (applicable : r.samConfirmed = some true)
    (product : r.energyStarCriteria = some false) : controls r = none := by
  simp [controls, chosen, applicable, product, List.mapM, List.mapM.loop, h]

def evaluate (_k : Check) (r : Record) : Option Finding := do
  guard (r.recordConfirmed == some true && r.inventoryConfirmed == some true &&
    r.recordRef.any (fun ref => !ref.trimAscii.isEmpty))
  if ← r.appealOrAlternate then return .review "Review the separate appeal or alternate method."
  if !(← r.newConstruction) then return .outside "This check covers new construction."
  if !(← r.provisionConfirmed) then return .review "Verify the applicable 2023 ORSC thermostat provision."
  if ← r.individualUnit then
    if r.siBasisConfirmed != some true then
      return .review "Confirm that the printed SI capacity limits govern this unit."
    let mode ← r.mode
    let ratings ← match mode, r.heatingW, r.coolingW with
      | "heating", some h, none => pure [(h, smallHeating h)]
      | "cooling", none, some c => pure [(c, smallCooling c)]
      | "both", some h, some c => pure [(h, smallHeating h), (c, smallCooling c)]
      | _, _, _ => none
    guard (ratings.all fun (d, _) => d.error ≤ d.value)
    match anyConfirmed (ratings.map Prod.snd) with
    | some true => return .outside "An individual unit qualifies for the capacity exception."
    | none => return .review "Measurement uncertainty prevents resolving the capacity exception."
    | some false => pure ()
  controls r

theorem missing_inventory (k : Check) (r : Record) (h : r.inventoryConfirmed ≠ some true) :
    evaluate k r = none := by simp [evaluate, guard, h]

def metrics (_k : Check) (r : Record) : Json :=
  Json.mkObj [
    ("newConstruction", toJson r.newConstruction), ("provisionConfirmed", toJson r.provisionConfirmed),
    ("appealOrAlternate", toJson r.appealOrAlternate), ("individualUnit", toJson r.individualUnit),
    ("siBasisConfirmed", toJson r.siBasisConfirmed),
    ("heatingW", toJson r.heatingW), ("coolingW", toJson r.coolingW),
    ("heatingLimitW", toJson heatingLimitW), ("coolingLimitW", toJson coolingLimitW),
    ("energyStarCriteria", toJson r.energyStarCriteria), ("integralOccupancy", toJson r.integralOccupancy),
    ("geofence", toJson r.geofence), ("approvedEquivalent", toJson r.approvedEquivalent),
    ("samChosen", toJson r.samChosen), ("samConfirmed", toJson r.samConfirmed),
    ("variableSpeedCompressor", toJson r.variableSpeedCompressor),
    ("instructionsRequireProgrammable", toJson r.instructionsRequireProgrammable),
    ("officialApproval", toJson r.officialApproval),
    ("manufacturerProgrammableInstalled", toJson r.manufacturerProgrammableInstalled)]

theorem metrics_ignore_strings (k : Check) (r : Record) (ref mode : Option String) :
    metrics k { r with recordRef := ref, mode := mode } = metrics k r := rfl

section Tests

private def tag (r : Record) : String :=
  match evaluate .smart r with
  | some (.met _) => "met" | some (.failed _) => "failed"
  | some (.review _) => "review" | some (.outside _) => "outside" | none => "missing"

private def base : Record :=
  { recordRef := some "T-1", recordConfirmed := some true, inventoryConfirmed := some true,
    newConstruction := some true, provisionConfirmed := some true, appealOrAlternate := some false,
    individualUnit := some true, siBasisConfirmed := some true,
    mode := some "both", heatingW := some ⟨2001, 0⟩, coolingW := some ⟨5300, 0⟩,
    samChosen := some false, energyStarCriteria := some true, geofence := some true }

private def alternate : Record :=
  { base with
    samChosen := some true, samConfirmed := some true, energyStarCriteria := some false,
    variableSpeedCompressor := some true, instructionsRequireProgrammable := some true,
    officialApproval := some true, manufacturerProgrammableInstalled := some true }

#guard tag { base with recordRef := some " " } == "missing"
#guard tag { base with recordConfirmed := some false } == "missing"
#guard tag { base with inventoryConfirmed := none } == "missing"
#guard tag { base with appealOrAlternate := none } == "missing"
#guard tag { base with appealOrAlternate := some true } == "review"
#guard tag { base with newConstruction := some false } == "outside"
#guard tag { base with provisionConfirmed := some false } == "review"
#guard tag { base with siBasisConfirmed := none } == "review"
#guard tag { base with siBasisConfirmed := some false } == "review"
#guard tag { base with individualUnit := none } == "missing"
#guard tag { base with mode := none } == "missing"
#guard tag { base with mode := some "heating" } == "missing"
#guard tag { base with coolingW := none } == "missing"
#guard tag { base with heatingW := some ⟨1, 2⟩ } == "missing"

private def heating (d : Reading) := { base with mode := some "heating", heatingW := some d, coolingW := none }
private def cooling (d : Reading) := { base with mode := some "cooling", heatingW := none, coolingW := some d }

#guard tag (heating ⟨2000, 0⟩) == "outside"
#guard tag (heating ⟨1999, 1⟩) == "outside"
#guard tag (heating ⟨2001, 1⟩) == "review"
#guard tag (heating ⟨2001, 0⟩) == "met"
#guard tag (cooling ⟨5299, 0⟩) == "outside"
#guard tag (cooling ⟨5299, 1⟩) == "review"
#guard tag (cooling ⟨5300, 0⟩) == "met"
#guard tag (cooling ⟨5301, 1⟩) == "met"
#guard tag { base with heatingW := some ⟨2000, 0⟩, samChosen := none } == "outside"
#guard tag { base with heatingW := some ⟨2000, 1⟩ } == "review"
#guard tag { base with heatingW := some ⟨2000, 1⟩, coolingW := some ⟨5299, 0⟩ } == "outside"
#guard tag { base with individualUnit := some false, heatingW := some ⟨1000, 0⟩ } == "met"

#guard tag base == "met"
#guard tag { base with geofence := none, integralOccupancy := some true } == "met"
#guard tag { base with geofence := none, approvedEquivalent := some true } == "met"
#guard tag { base with geofence := some false, integralOccupancy := some false } == "missing"
#guard tag { base with
  geofence := some false, integralOccupancy := some false, approvedEquivalent := some false } == "failed"
#guard tag { base with energyStarCriteria := none } == "missing"
#guard tag { base with samChosen := none, energyStarCriteria := some false } == "missing"
#guard tag alternate == "met"
#guard tag { alternate with energyStarCriteria := none, geofence := none } == "met"
#guard tag { alternate with samChosen := some false } == "failed"
#guard tag { alternate with samConfirmed := some false } == "review"
#guard tag { alternate with samConfirmed := none } == "missing"
#guard tag { alternate with officialApproval := none } == "missing"
#guard tag { alternate with manufacturerProgrammableInstalled := none } == "missing"
#guard tag { alternate with variableSpeedCompressor := some false } == "failed"
#guard tag { alternate with instructionsRequireProgrammable := some false } == "failed"
#guard tag { alternate with officialApproval := some false } == "failed"
#guard tag { alternate with manufacturerProgrammableInstalled := some false } == "failed"
#guard tag { alternate with officialApproval := some false, energyStarCriteria := none } == "missing"
#guard tag { alternate with officialApproval := some false, energyStarCriteria := some true } == "met"
#guard (fromJson? (α := Record) (toJson alternate)).toOption.map tag == some "met"

end Tests
end Oregon.Building.SmartStat
