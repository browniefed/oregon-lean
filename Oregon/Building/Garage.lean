import Oregon.Building.Equipment

/-! Oregon energy amendment E301.3(a). One reviewed garage section per
    space. Nameplate ratings use exact thousandths of horsepower. Measured
    airflow uses mL/s and motor input uses mW, with absolute error bounds. -/
namespace Oregon.Building.Garage
open Lean Equipment

inductive Check where
  | separation | detection | airflow | power | mechanical
  deriving DecidableEq

structure Reading where
  value : Nat
  error : Nat
  deriving FromJson, ToJson, Inhabited

def Reading.low (x : Reading) := x.value - x.error
def Reading.high (x : Reading) := x.value + x.error

structure Fan where
  milliHp : Option Nat := none
  design : Option Reading := none
  halfFlow : Option Reading := none
  deriving FromJson, ToJson, Inhabited

structure Record where
  recordRef : Option String := none
  recordConfirmed : Option Bool := none
  inventoryConfirmed : Option Bool := none
  airSections : Option Nat := none
  controlSections : Option Nat := none
  fans : Option (List Fan) := none
  controlsLinked : Option Bool := none
  sensorsLinked : Option Bool := none
  automaticDetection : Option Bool := none
  automaticControl : Option Bool := none
  mechanicalEdition : Option String := none
  mechanicalVerified : Option Bool := none
  flowBasisConfirmed : Option Bool := none
  designFlow : Option Reading := none
  capableFlow : Option Reading := none
  configuredFlow : Option Reading := none
  halfFlowConfirmed : Option Bool := none
  deriving FromJson, ToJson, Inhabited

def rated (fans : List Fan) : Option Nat := do
  guard (!fans.isEmpty)
  let ratings ← fans.mapM fun fan => do
    let hp ← fan.milliHp
    guard (hp > 0)
    return hp
  return ratings.sum

def exceptionApplies (sections hp : Nat) : Bool :=
  sections == 1 && hp > 0 && hp ≤ 5000

theorem exception_exact (sections hp : Nat) :
    exceptionApplies sections hp = true ↔ sections = 1 ∧ 0 < hp ∧ hp ≤ 5000 := by
  simp [exceptionApplies, and_assoc]

/-- Compare at opposite ends of the two intervals. No division or
    rounding of a proportion enters a decision. -/
def atMost (n actualLow actualHigh designLow designHigh : Nat) : Option Bool :=
  if designLow == 0 then none
  else if 10 * actualHigh ≤ n * designLow then some true
  else if 10 * actualLow > n * designHigh then some false
  else none

theorem met_bound (n a b c d x y : Nat) (h : atMost n a b c d = some true)
    (hx : x ≤ b) (hy : c ≤ y) : 10 * x ≤ n * y := by
  unfold atMost at h
  split at h
  · contradiction
  split at h
  · exact Nat.le_trans (Nat.mul_le_mul_left 10 hx)
      (Nat.le_trans (by assumption) (Nat.mul_le_mul_left n hy))
  · split at h <;> contradiction

theorem failed_bound (n a b c d x y : Nat) (h : atMost n a b c d = some false)
    (hx : a ≤ x) (hy : y ≤ d) : n * y < 10 * x := by
  unfold atMost at h
  split at h
  · contradiction
  split at h
  · contradiction
  split at h
  · exact Nat.lt_of_le_of_lt (Nat.mul_le_mul_left n hy)
      (Nat.lt_of_lt_of_le (by assumption) (Nat.mul_le_mul_left 10 hx))
  · contradiction

def flowTenths := 2
def powerTenths := 3

/-- Maximum upper endpoint at the lowest supported design value.
    The allowed nominal setting must still accommodate the actual error. -/
def maximumHigh (k : Check) (r : Record) : Option Nat := do
  match k with
  | .airflow => return flowTenths * (← r.designFlow).low / 10
  | .power =>
    let ds ← (← r.fans).mapM Fan.design
    return powerTenths * (ds.map Reading.low).sum / 10
  | _ => none

theorem maximum_exact (n actual design : Nat) :
    actual ≤ n * design / 10 ↔ 10 * actual ≤ n * design := by omega

def airflow (r : Record) : Option Finding := do
  guard (r.flowBasisConfirmed == some true)
  let d ← r.designFlow
  let minFlow ← r.capableFlow
  let setFlow ← r.configuredFlow
  if minFlow.low > setFlow.high || setFlow.low > d.high || minFlow.low > d.high then
    return .review "Reconcile the minimum achievable flow, programmed setting and design airflow."
  let result := fun (x : Reading) => atMost flowTenths x.low x.high d.low d.high
  if d.low == 0 then return .review "Establish positive design airflow."
  if result minFlow == some false || result setFlow == some false then
    return .failed "The achievable minimum or programmed airflow is above the allowed fraction."
  if result minFlow == some true && result setFlow == some true then
    return .met "Both achievable and programmed airflow are within the reviewed limit."
  return .review "Resolve uncertainty around the required airflow reduction."

def power (r : Record) (fans : List Fan) : Option Finding := do
  guard (r.halfFlowConfirmed == some true)
  let ds ← fans.mapM Fan.design
  let xs ← fans.mapM Fan.halfFlow
  if ds.any (·.low == 0) then return .review "Verify positive design power for every motor."
  match atMost powerTenths (xs.map Reading.low).sum (xs.map Reading.high).sum
      (ds.map Reading.low).sum (ds.map Reading.high).sum with
  | some true => return .met "Combined motor demand meets the part-load limit."
  | some false => return .failed "Combined motor demand is too high at half design airflow."
  | none => return .review "Resolve uncertainty in the combined motor demand."

def evaluate (k : Check) (r : Record) : Option Finding := do
  guard (r.recordConfirmed == some true && r.inventoryConfirmed == some true &&
      r.recordRef.any (fun s => !s.trimAscii.isEmpty))
  let air ← r.airSections
  guard (air > 0)
  let fans ← r.fans
  let hp ← rated fans
  if exceptionApplies air hp then
    return .outside "The single-section motor rating exception applies to this energy check."
  if air > 1 then
    if k == .separation then return .failed "Multiple garage sections share a ventilation system."
    return .review "Resolve the shared system and establish each section's performance."
  match k with
  | .separation =>
    let controls ← r.controlSections
    guard (controls > 0)
    if controls > 1 then return .failed "Multiple garage sections share the control system."
    guard (r.controlsLinked == some true)
    return .met "The reviewed ventilation and control systems serve only this section."
  | .mechanical =>
    if (← r.mechanicalEdition) != "2025 OMSC" then
      return .review "Confirm the applicable mechanical edition."
    if ← r.mechanicalVerified then return .met "The mechanical ventilation review is affirmative."
    return .failed "The mechanical ventilation review identified a deficiency."
  | _ =>
    if (← r.controlSections) != 1 then return .review "Verify section-specific control evidence."
    guard (r.controlsLinked == some true)
    match k with
    | .detection =>
      guard (r.sensorsLinked == some true)
      assess "Automatic detection and response were verified."
        [(r.automaticDetection, "automatic detection"), (r.automaticControl, "automatic response")]
    | .airflow => airflow r
    | .power => power r fans
    | _ => none

/-- Only pass fixed diagnostic identifiers to notice templates. -/
def issues (k : Check) (r : Record) : List String :=
  match k with
  | .separation => if r.airSections.any (· > 1) then ["ventilation"] else ["controls"]
  | .detection =>
    [if r.automaticDetection == some false then some "detection" else none,
     if r.automaticControl == some false then some "response" else none].filterMap id
  | .airflow =>
    let over := fun (v : Option Reading) =>
      v.any fun x => r.designFlow.any fun d => atMost flowTenths x.low x.high d.low d.high == some false
    [if over r.capableFlow then some "minimum" else none,
     if over r.configuredFlow then some "setting" else none].filterMap id
  | _ => []

theorem unconfirmed_inventory (k : Check) (r : Record)
    (h : r.inventoryConfirmed ≠ some true) : evaluate k r = none := by
  simp [evaluate, h, guard]

end Oregon.Building.Garage
