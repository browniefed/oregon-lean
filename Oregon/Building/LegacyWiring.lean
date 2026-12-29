import Oregon.Building.Measurement

/-! 2026 OESC Table 1-E p. 13, 394.12 exception.
    One complete survey per insulation work area containing existing concealed
    knob-and-tube wiring. An item finding does not establish the whole exception. -/
namespace Oregon.Building.LegacyWiring
open Lean Equipment
open Garage (Reading)

inductive Check where
  | survey | repairs | electricalWork | material | flame | smoke
  | enclosure | sides | vertical | protection
  deriving DecidableEq

structure Record where
  recordRef : Option String := none
  recordConfirmed : Option Bool := none
  inventoryConfirmed : Option Bool := none
  existingConcealed : Option Bool := none
  insulationWork : Option Bool := none
  visibleInspected : Option Bool := none
  inspector : Option String := none
  contractorEmployerLicensed : Option Bool := none
  defectsFound : Option Bool := none
  repairedBeforeInsulation : Option Bool := none
  electricalChanges : Option Bool := none
  certifiedInspection : Option Bool := none
  form : Option String := none
  astmE84EditionConfirmed : Option Bool := none
  flameSpread : Option Reading := none
  smokeDensity : Option Reading := none
  exposedConnections : Option Bool := none
  protectiveEnclosures : Option Bool := none
  flameResistant : Option Bool := none
  nonconducting : Option Bool := none
  openTop : Option Bool := none
  minSideUm : Option Reading := none
  maxSideUm : Option Reading := none
  minAboveInsulationUm : Option Reading := none
  devices : Option String := none
  ampacityVerified : Option Bool := none
  adaptersVerified : Option Bool := none
  deriving FromJson, ToJson, Inhabited

/-- Both edges matter. The extrema are taken across all sides and enclosures. -/
def sides (lo hi : Reading) : Finding :=
  if lo.value > hi.value then .review "Reconcile the side clearance extrema."
  else if lo.high < 76200 || hi.low > 101600 then
    .failed "A side clearance falls outside the allowed band."
  else if lo.low ≥ 76200 && hi.high ≤ 101600 then
    .met "The complete side clearance interval is inside the band."
  else .review "Refine the survey at the side clearance limit."

theorem sides_sound (lo hi : Reading) (x : Nat) (hl : lo.low ≤ x) (hh : x ≤ hi.high)
    (h : (sides lo hi).value = some 1) : 76200 ≤ x ∧ x ≤ 101600 := by
  unfold sides at h
  split at h
  · contradiction
  split at h
  · contradiction
  split at h
  · rename_i ok
    simp at ok
    omega
  · contradiction

def limit (k : Check) (r : Record) : Option Measurement.Range := do
  match k with
  | .flame => return ⟨← r.flameSpread,"index",0,some 25⟩
  | .smoke => return ⟨← r.smokeDensity,"index",0,some 450⟩
  | .vertical => return ⟨← r.minAboveInsulationUm,"um",101600,none⟩
  | _ => none

def evaluate (k : Check) (r : Record) : Option Finding := do
  guard (r.inventoryConfirmed == some true && r.recordConfirmed == some true &&
    r.recordRef.any (fun x => !x.trimAscii.isEmpty))
  if !(← r.existingConcealed) then return .outside "Review the wiring type separately."
  if !(← r.insulationWork) then return .outside "No insulation installation is proposed."
  match k with
  | .survey =>
    if !(← r.visibleInspected) then return .failed "The visible wiring was not inspected."
    match ← r.inspector with
    | "certifiedElectricalInspector" => return .met "A certified inspector reviewed the visible wiring."
    | "generalSupervisingElectrician" =>
      assess "The supervising electrician and employer are verified."
        [(r.contractorEmployerLicensed,"electrical contractor employment")]
    | "other" => return .failed "The recorded inspector does not meet the qualification."
    | _ => none
  | .repairs =>
    if !(← r.defectsFound) then return .outside "No defects were found in the inspection."
    if !(← r.electricalChanges) && r.repairedBeforeInsulation == some true then
      return .review "Reconcile the repair and electrical work records."
    assess "The identified defects were corrected before insulation."
      [(r.repairedBeforeInsulation,"repair timing")]
  | .electricalWork =>
    if !(← r.electricalChanges) then
      if r.repairedBeforeInsulation == some true then return .review "Reconcile the work history."
      return .outside "No electrical repairs, alterations or extensions were identified."
    assess "The electrical work received a certified inspection."
      [(r.certifiedInspection,"certified inspection")]
  | .material =>
    match ← r.form with
    | "loose" | "rolled" => return .met "The insulation form is eligible for this exception."
    | "foamedInPlace" | "other" => return .failed "The insulation form is outside this exception."
    | _ => none
  | .flame | .smoke =>
    guard (r.astmE84EditionConfirmed == some true)
    return (← limit k r).decideReading
  | .enclosure | .sides | .vertical =>
    if !(← r.exposedConnections) then return .outside "No exposed connections were identified."
    if !(← r.protectiveEnclosures) then
      if k == .enclosure then return .failed "An exposed connection lacks an enclosure."
      return .review "Establish the enclosures before evaluating clearances."
    if k == .sides then return sides (← r.minSideUm) (← r.maxSideUm)
    if k == .vertical then return (← limit k r).decideReading
    assess "The reviewed enclosures meet the selected construction conditions."
      [(r.flameResistant,"flame resistance"),(r.nonconducting,"electrical isolation"),
       (r.openTop,"open top")]
  | .protection =>
    let devices ← r.devices
    if devices == "other" then return .failed "The circuit inventory includes a disallowed protective device."
    guard (["breakers","typeS","mixed"].contains devices)
    let checks := [(r.ampacityVerified,"ampacity review")]
    assess "The device inventory and independent rating review are documented."
      (if devices == "breakers" then checks else checks ++ [(r.adaptersVerified,"fuse adapter limits")])

theorem missing_inventory (k : Check) (r : Record) (h : r.inventoryConfirmed ≠ some true) :
    evaluate k r = none := by simp [evaluate,guard,h]

def metrics (k : Check) (r : Record) : Json :=
  if k == .sides then
    Json.mkObj [("minSideUm",toJson r.minSideUm),("maxSideUm",toJson r.maxSideUm),
      ("minimumUm",toJson 76200),("maximumUm",toJson 101600)]
  else match limit k r with
    | some x => Json.mkObj [("reading",toJson x.reading),("readingUnit",toJson x.unit),
        ("lowerLimit",toJson x.minimum),("upperLimit",toJson x.maximum)]
    | none => Json.mkObj []

#guard (sides ⟨76200,0⟩ ⟨101600,0⟩).value == some 1
#guard (sides ⟨76199,0⟩ ⟨101600,0⟩).value == some 0
#guard (sides ⟨76200,0⟩ ⟨101601,0⟩).value == some 0
#guard (sides ⟨76200,1⟩ ⟨101600,0⟩).value == none
#guard (sides ⟨90000,0⟩ ⟨80000,0⟩).value == none

end Oregon.Building.LegacyWiring
