import Oregon.Building.Garage

/-! Oregon 2002 OMD&P 10-3.4, printed page 145. Maintained lighting over
    one complete classified surface, in millilux. No fixture-count proxy. -/
namespace Oregon.Building.ParkLighting
open Lean Equipment
open Garage (Reading)

inductive Check where
  | average | uniformity | automatic | resident | maintenance
  deriving DecidableEq

structure Record where
  recordRef : Option String := none
  recordConfirmed : Option Bool := none
  inventoryConfirmed : Option Bool := none
  parkScope : Option Bool := none
  amendmentsConfirmed : Option Bool := none
  alternateOrException : Option Bool := none
  newWork : Option Bool := none
  area : Option String := none
  maintainedSurvey : Option Bool := none
  averageMlx : Option Reading := none
  minimumMlx : Option Reading := none
  photocell : Option Bool := none
  duskOn : Option Bool := none
  dawnOff : Option Bool := none
  residentControl : Option Bool := none
  manualOverride : Option Bool := none
  maintenanceOnly : Option Bool := none
  authorizedOperatorsOnly : Option Bool := none
  deriving FromJson, ToJson, Inhabited

def limits : String → Option (Nat × Nat)
  | "connector" => some (6000, 4)
  | "street" | "alley" | "abuttingPath" | "separatePath" => some (4000, 6)
  | _ => none

def uniformity (avg darkest : Reading) (limit : Nat) : Finding :=
  if darkest.low > 0 && avg.high ≤ limit * darkest.low then
    .met "The worst supported average to minimum ratio is within the limit."
  else if avg.low > limit * darkest.high then
    .failed "Even the most favorable illumination ratio exceeds the limit."
  else .review "Resolve uncertainty or a zero minimum before relying on the ratio."

theorem uniformity_sound (avg darkest : Reading) (limit a d : Nat)
    (ha : a ≤ avg.high) (hd : darkest.low ≤ d)
    (h : (uniformity avg darkest limit).value = some 1) : 0 < d ∧ a ≤ limit * d := by
  unfold uniformity at h
  split at h
  · rename_i good
    simp only [Bool.and_eq_true, decide_eq_true_eq] at good
    exact ⟨Nat.lt_of_lt_of_le good.1 hd,
      Nat.le_trans ha (Nat.le_trans good.2 (Nat.mul_le_mul_left limit hd))⟩
  · split at h <;> contradiction

def evaluate (k : Check) (r : Record) : Option Finding := do
  guard (r.recordConfirmed == some true && r.inventoryConfirmed == some true &&
    r.recordRef.any (fun x => !x.trimAscii.isEmpty))
  if !(← r.parkScope) then return .outside "This surface is outside the park scope."
  if !(← r.amendmentsConfirmed) then return .review "Confirm the governing park amendments."
  if !(← r.newWork) then return .review "Check existing park scope and maintenance duties."
  if ← r.alternateOrException then return .review "Verify the applicable alternative or exception."
  let area ← r.area
  let some (target, ratio) := limits area | return .review "Identify the entire surface and any public way connection."
  match k with
  | .average | .uniformity =>
    guard (r.maintainedSurvey == some true)
    let avg ← r.averageMlx
    let darkest ← r.minimumMlx
    if darkest.value > avg.value then return .review "The reported minimum exceeds the average."
    if k == .uniformity then return uniformity avg darkest ratio
    if avg.low ≥ target then return .met "The maintained average meets the selected surface minimum."
    if avg.high < target then return .failed "The maintained average falls short for this surface."
    return .review "Resolve measurement uncertainty near the illumination minimum."
  | .automatic =>
    assess "Automatic photocell operation is documented."
      [(r.photocell,"photocell"), (r.duskOn,"dusk operation"), (r.dawnOff,"dawn operation")]
  | .resident =>
    assess "Individual residents cannot operate the park lighting."
      [(r.residentControl.map not,"resident control restriction")]
  | .maintenance =>
    if !(← r.manualOverride) then return .outside "No separate manual control was identified."
    assess "Manual control is limited to authorized maintenance."
      [(r.maintenanceOnly,"purpose restriction"), (r.authorizedOperatorsOnly,"operator restriction")]

theorem no_survey (r : Record) (h : r.maintainedSurvey ≠ some true) (msg : String) :
    evaluate .uniformity r ≠ some (.met msg) := by
  simp [evaluate, guard, h, Option.bind_eq_some_iff, show (failure : Option Unit) = none from rfl]
  grind

def metrics (k : Check) (r : Record) : Json :=
  if k == .average || k == .uniformity then
    let selected := r.area.bind limits
    Json.mkObj [("averageMlx",toJson r.averageMlx), ("minimumMlx",toJson r.minimumMlx),
      ("targetMlx",toJson (selected.map Prod.fst)), ("maximumRatio",toJson (selected.map Prod.snd))]
  else Json.mkObj []

end Oregon.Building.ParkLighting
