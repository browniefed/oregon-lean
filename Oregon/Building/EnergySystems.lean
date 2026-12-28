import Oregon.Building.Garage

/-! Oregon energy amendments E301.3(f)–(h), E301.4 and E301.6(b).
    Exception eligibility and review of the underlying system are distinct.
    Measurements use whole watts and square micrometres with absolute errors. -/
namespace Oregon.Building.EnergySystems
open Lean Equipment
open Garage (Reading)

inductive Check where
  | door | cooling | computerPath | dedicatedPower | voltageBasis
  | outletException | outletControl | electricalMonitoring | powerPath
  | powerReview | buildingMonitoring
  deriving DecidableEq

structure Room where
  loadW : Reading
  areaUm2 : Reading
  deriving FromJson, ToJson, Inhabited

structure Record where
  recordRef : Option String := none
  recordConfirmed : Option Bool := none
  inventoryConfirmed : Option Bool := none
  dwelling : Option Bool := none
  stories : Option Nat := none
  normallyLocked : Option Bool := none
  buildingEntry : Option Bool := none
  approved : Option Bool := none
  rooms : Option (List Room) := none
  densityBasis : Option String := none
  basisConfirmed : Option Bool := none
  otherLoads : Option Bool := none
  computerElection : Option Bool := none
  reviewedPath : Option String := none
  verified : Option Bool := none
  usesComputerPath : Option Bool := none
  usesVoltageDrop : Option Bool := none
  usesPowerAlternative : Option Bool := none
  designatedContinuous : Option Bool := none
  controlHazard : Option Bool := none
  automatic : Option Bool := none
  linked : Option Bool := none
  creditClaim : Option Bool := none
  earnedCredits : Option Nat := none
  useType : Option String := none
  climateZone : Option String := none
  scheduleConfirmed : Option Bool := none
  allocationConfirmed : Option Bool := none
  deriving FromJson, ToJson, Inhabited

def door (r : Record) : Option Finding := do
  let lowRise := r.dwelling == some true && r.stories.any (fun n => n > 0 && n ≤ 3)
  let restricted := r.normallyLocked == some true && r.buildingEntry == some false &&
    r.approved == some true
  if lowRise || restricted then return .met "An Oregon door exception is supported."
  let excluded := r.dwelling == some false || r.stories.any (· > 3)
  let unrestricted := r.normallyLocked == some false || r.buildingEntry == some true ||
    r.approved == some false
  guard (excluded && unrestricted)
  return .failed "Neither added door exception is supported. Check the underlying rule separately."

def load (rooms : List Room) : Reading :=
  ⟨(rooms.map (·.loadW.value)).sum, (rooms.map (·.loadW.error)).sum⟩

def area (rooms : List Room) : Reading :=
  ⟨(rooms.map (·.areaUm2.value)).sum, (rooms.map (·.areaUm2.error)).sum⟩

/-- Multiplying by unit area avoids premature density rounding. -/
def isCenter (unitArea density watts floor : Nat) : Bool :=
  watts > 100000 && watts * unitArea > density * floor

theorem center_exact (u d w f : Nat) :
    isCenter u d w f = true ↔ 100000 < w ∧ d * f < w * u := by
  simp [isCenter]

theorem center_mono {u d w f w' f' : Nat} (h : isCenter u d w f = true)
    (hw : w ≤ w') (hf : f' ≤ f) : isCenter u d w' f' = true := by
  obtain ⟨h1, h2⟩ := (center_exact ..).mp h
  exact (center_exact ..).mpr ⟨Nat.lt_of_lt_of_le h1 hw,
    Nat.lt_of_le_of_lt (Nat.mul_le_mul_left d hf)
      (Nat.lt_of_lt_of_le h2 (Nat.mul_le_mul_right u hw))⟩

def reviewPath (k : Check) (shared : Bool) :=
  if k == .cooling && shared then "6.5" else "90.4"

def data (k : Check) (r : Record) : Option Finding := do
  let rooms ← r.rooms
  guard (!rooms.isEmpty && r.basisConfirmed == some true)
  if rooms.any (·.areaUm2.low == 0) then return .review "Confirm positive conditioned areas."
  let (u, d) ← match ← r.densityBasis with
    | "US" => some (304800 ^ 2, 20)
    | "SI" => some (1000000 ^ 2, 215)
    | _ => none
  let w := load rooms
  let a := area rooms
  let center := isCenter u d w.low a.high
  if !center && isCenter u d w.high a.low then
    return .review "Resolve the data center load and density boundaries."
  if !center then
    if k != .cooling then return .outside "The verified rooms are below the data center trigger."
    if rooms.length != 1 then return .review "Check voluntary HVAC eligibility for each room separately."
    if w.high ≤ 10000 then return .outside "The optional computer room trigger is not met."
    if w.low ≤ 10000 then return .review "Resolve the optional computer room load boundary."
    if !(← r.computerElection) then return .outside "The optional HVAC path was not selected."
  let shared ← r.otherLoads
  if k == .dedicatedPower then
    if shared then return .failed "The distribution system also serves other loads."
    return .met "The distribution system serves only the reviewed data center."
  let expected := reviewPath k shared
  let path ← r.reviewedPath
  if path != "6.5" && path != "90.4" then return .review "Verify the referenced review path."
  if path != expected then return .failed "The review used a different system path."
  if ← r.verified then return .met "The applicable system review is affirmative."
  return .failed "The applicable system review records a deficiency."

abbrev CreditTable := String → String → Option Nat

def increment (k : Check) : Nat :=
  match k with
  | .electricalMonitoring | .buildingMonitoring => 2
  | _ => 5

theorem shared_increment : increment .electricalMonitoring = increment .buildingMonitoring := rfl

def creditTarget (table : CreditTable) (k : Check) (r : Record) : Option Nat := do
  guard (r.scheduleConfirmed == some true && r.allocationConfirmed == some true)
  let base ← table (← r.useType) (← r.climateZone)
  return base + increment k

def exceptionByCredits (table : CreditTable) (k : Check) (r : Record) : Option Bool := do
  let target ← creditTarget table k r
  return decide (target ≤ (← r.earnedCredits))

def controls (table : CreditTable) (k : Check) (r : Record) : Option Finding := do
  if k == .electricalMonitoring || k == .buildingMonitoring then
    if ← exceptionByCredits table k r then return .met "The schedule supports the monitoring credit exception."
    return .failed "The schedule lacks sufficient surplus credits for this monitoring exception."
  let mut exempt := r.designatedContinuous == some true || r.controlHazard == some true
  if !exempt then
    if ← r.creditClaim then exempt ← exceptionByCredits table k r
    if !exempt then guard (r.designatedContinuous == some false && r.controlHazard == some false)
  if k == .outletException then
    if exempt then return .met "An automatic control exception is supported."
    return .failed "No reviewed receptacle exception qualifies."
  if exempt then return .outside "A receptacle control exception applies."
  if !(← r.automatic) then return .failed "Automatic operation was explicitly found absent."
  guard (r.linked == some true)
  return .met "The controller connection and automatic operation are verified."

def excluded (used : Option Bool) : Option Finding := do
  if ← used then return .failed "The design relies on a provision excluded by Oregon."
  return .met "The submitted basis avoids this excluded provision."

def evaluate (table : CreditTable) (k : Check) (r : Record) : Option Finding := do
  guard (r.recordConfirmed == some true && r.inventoryConfirmed == some true &&
    r.recordRef.any (fun ref => !ref.trimAscii.isEmpty))
  match k with
  | .door => door r
  | .cooling | .dedicatedPower | .powerReview => data k r
  | .computerPath => excluded r.usesComputerPath
  | .voltageBasis => excluded r.usesVoltageDrop
  | .powerPath => excluded r.usesPowerAlternative
  | _ => controls table k r

theorem missing_inventory (table : CreditTable) (k : Check) (r : Record)
    (h : r.inventoryConfirmed ≠ some true) : evaluate table k r = none := by
  simp [evaluate, h, guard]

end Oregon.Building.EnergySystems
