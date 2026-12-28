import Oregon.Building.Garage

/-! Partial OPSC §408 screens. Evidence describes one fitting or one receptor.
    US and SI are the two printed pairs. Never infer a legal basis from IFC units. -/
namespace Oregon.Building.Shower
open Lean Equipment
open Garage (Reading)

inductive Check where
  | flow | device | valve | curb | door | depth | time | barrier | plug | tight
  deriving DecidableEq

structure Record where
  recordRef : Option String := none
  recordConfirmed : Option Bool := none
  inventoryConfirmed : Option Bool := none
  basis : Option String := none
  fitting : Option String := none
  pressurePsi : Option Nat := none
  pressureKpa : Option Nat := none
  flowMilliGpm : Option Reading := none
  flowMlMin : Option Reading := none
  reductionInstalled : Option Bool := none
  asse1062 : Option Bool := none
  separateValve : Option Bool := none
  hasCurb : Option Bool := none
  curbDepthUm : Option Reading := none
  hasDoor : Option Bool := none
  openingUm : Option Reading := none
  highPointConfirmed : Option Bool := none
  waterDepthUm : Option Reading := none
  durationSeconds : Option Reading := none
  temporaryBarrierVerified : Option Bool := none
  bothFaces : Option Bool := none
  watertight : Option Bool := none
  deriving FromJson, ToJson, Inhabited

structure Range where
  reading : Reading
  unit : String
  minimum : Nat
  maximum : Option Nat
  deriving ToJson

def Range.decideReading (x : Range) : Finding :=
  if x.reading.high < x.minimum || x.maximum.any (· < x.reading.low) then
    .failed "The entire measured interval lies outside the permitted range."
  else if x.minimum ≤ x.reading.low && x.maximum.all (x.reading.high ≤ ·) then
    .met "The entire measured interval meets the selected limit."
  else .review "Resolve the measurement uncertainty at the limit."

theorem interval_sound (x : Range) (reason : String) (h : x.decideReading = .met reason)
    (n : Nat) (hl : x.reading.low ≤ n) (hh : n ≤ x.reading.high) :
    x.minimum ≤ n ∧ ∀ upper, x.maximum = some upper → n ≤ upper := by
  unfold Range.decideReading at h
  split at h
  · contradiction
  split at h
  · rename_i cond
    simp only [Bool.and_eq_true, decide_eq_true_eq] at cond
    refine ⟨Nat.le_trans cond.1 hl, ?_⟩
    intro upper hu
    have bound := cond.2
    simp [hu] at bound
    exact Nat.le_trans hh bound
  · contradiction

def limits (k : Check) (r : Record) : Option Range := do
  if k == .time then return ⟨← r.durationSeconds, "s", 900, none⟩
  let basis ← r.basis
  guard (basis == "US" || basis == "SI")
  let us := basis == "US"
  match k with
  | .flow =>
    guard (["head", "bodySpray"].contains (← r.fitting))
    if us then
      guard (r.pressureKpa.isNone && r.flowMlMin.isNone)
      return ⟨← r.flowMilliGpm, "milli-gpm", 0, some 1800⟩
    guard (r.pressurePsi.isNone && r.flowMilliGpm.isNone)
    return ⟨← r.flowMlMin, "mL/min", 0, some 6800⟩
  | .curb => return ⟨← r.curbDepthUm, "um", if us then 50800 else 51000,
      some (if us then 228600 else 229000)⟩
  | .door => return ⟨← r.openingUm, "um", if us then 558800 else 559000, none⟩
  | .depth =>
    guard (r.highPointConfirmed == some true)
    return ⟨← r.waterDepthUm, "um", if us then 50800 else 51000, none⟩
  | _ => none

def evaluate (k : Check) (r : Record) : Option Finding := do
  guard (r.recordConfirmed == some true && r.inventoryConfirmed == some true &&
    r.recordRef.any (fun ref => !ref.trimAscii.isEmpty))
  match k with
  | .device | .valve =>
    if !(← r.reductionInstalled) then return .outside "No temperature-actuated flow reducer is installed."
    if k == .device then assess "Device compliance is documented." [(r.asse1062, "device compliance")]
    else assess "The reducer is not the only safeguard." [(r.separateValve, "separate valve")]
  | .barrier =>
    if ← r.hasCurb then return .outside "A permanent dam or curb is present."
    assess "The temporary barrier was verified." [(r.temporaryBarrierVerified, "temporary barrier")]
  | .plug => assess "Both faces were tested at the clamp." [(r.bothFaces, "test plug position")]
  | .tight => assess "No leakage was recorded." [(r.watertight, "watertightness")]
  | _ =>
    if k == .curb && r.hasCurb == some false then return .outside "No dam or curb is present."
    if k == .door && r.hasDoor == some false then return .outside "The shower has no door."
    if k == .curb then guard (r.hasCurb == some true)
    if k == .door then guard (r.hasDoor == some true)
    let x ← limits k r
    if k == .flow then
      let correct ← if r.basis == some "US" then r.pressurePsi.map (· == 80) else r.pressureKpa.map (· == 552)
      if !correct then return .review "Verify the flow rating at the specified pressure."
    return x.decideReading

def metrics (k : Check) (r : Record) : Json :=
  match limits k r with
  | some x => Json.mkObj [("comparison", toJson x)]
  | none => Json.mkObj []

end Oregon.Building.Shower
