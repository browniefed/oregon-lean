import Oregon.Building.Garage

/-! OESC 2026. Selected conditions at one reviewed Class I Division 2 exit,
    NFPA 70 TIA 26-5. Exceptions and classification require independent review. -/
namespace Oregon.Building.ConduitSeal
open Lean Equipment
open Garage (Reading)

inductive Check where
  | presence | distance | access | identification | migration | continuity | thread | fittings
  deriving DecidableEq

structure Record where
  recordRef : Option String := none
  recordConfirmed : Option Bool := none
  inventoryConfirmed : Option Bool := none
  divisionTwoExit : Option Bool := none
  exceptionClaimed : Option Bool := none
  basis : Option String := none
  method : Option String := none
  methodPermitted : Option Bool := none
  continuous : Option Bool := none
  sealPresent : Option Bool := none
  separationUm : Option Reading := none
  accessible : Option Bool := none
  identified : Option Bool := none
  migrationMinimized : Option Bool := none
  threaded : Option Bool := none
  prohibitedFitting : Option Bool := none
  reducerClaimed : Option Bool := none
  deriving FromJson, ToJson, Inhabited

def limit (r : Record) : Option Nat :=
  match r.basis with
  | some "SI" => some 3050000
  | some "US" => some 3048000
  | _ => none

def distance (x : Reading) (n : Nat) : Finding :=
  if x.high ≤ n then .met "The surveyed seal lies within the selected distance limit."
  else if n < x.low then .failed "The entire distance interval exceeds the selected limit."
  else .review "Resolve measurement uncertainty at the seal distance limit."

private def installation (r : Record) (k : Check) : Option Finding := do
  let m ← r.method
  if !["RMC", "IMC", "RTRC-XW", "PVC-coated RMC", "PVC-coated IMC", "PVC80"].contains m ||
      r.methodPermitted != some true then
    return .review "Verify the wiring method and its permission under 501.10(B)(1)."
  if k == .thread then
    assess "The seal connection is threaded." [(r.threaded, "threaded connection at the seal")]
  else
    assess "The verified wiring method continues to the boundary."
      [(r.continuous, "wiring method continuity between the seal and the exit")]

def evaluate (k : Check) (r : Record) : Option Finding := do
  guard (r.recordConfirmed == some true && r.inventoryConfirmed == some true &&
    r.recordRef.any (fun ref => !ref.trimAscii.isEmpty))
  if !(← r.divisionTwoExit) then return .outside "This run is outside the reviewed exit class."
  if ← r.exceptionClaimed then return .review "Resolve the claimed exception for this exit."
  let present ← r.sealPresent
  if k == .presence then
    if present then return .met "The reviewed run includes a seal."
    return .failed "The inventoried exit has no seal."
  if !present then return .review "Identify a seal before assessing its installation."
  match k with
  | .distance => return distance (← r.separationUm) (← limit r)
  | .access => assess "The seal is accessible." [(r.accessible, "seal access")]
  | .identification =>
    assess "The reviewed identification covers normal gas passage control."
      [(r.identified, "identification for limiting gas passage under normal conditions")]
  | .migration =>
    assess "The reviewed installation minimizes gas or vapor transfer."
      [(r.migrationMinimized, "design and installation to minimize gas or vapor transfer")]
  | .thread | .continuity => installation r k
  | .fittings =>
    if ← r.reducerClaimed then return .review "Verify reducer listing, explosion protection and position at the seal."
    if ← r.prohibitedFitting then return .failed "The surveyed interval contains an intervening fitting."
    return .met "The surveyed interval contains no intervening fittings."
  | .presence => none

def metrics (k : Check) (r : Record) : Json := Id.run do
  if k != .distance || r.sealPresent != some true then return Json.mkObj []
  let some n := limit r | return Json.mkObj []
  let some x := r.separationUm | return Json.mkObj []
  return Json.mkObj [("surveyUm", toJson x), ("maximumUm", toJson n)]

theorem incomplete (k : Check) (r : Record) (h : r.inventoryConfirmed ≠ some true) :
    evaluate k r = none := by simp [evaluate, guard, h]

theorem interval_sound (x : Reading) (n d : Nat) (h : x.low ≤ d ∧ d ≤ x.high) :
    ((distance x n).value = some 1 → d ≤ n) ∧
    ((distance x n).value = some 0 → d > n) := by
  unfold distance
  repeat' split
  all_goals simp_all [Finding.value] <;> omega

theorem distance_requires_seal (r : Record) (h : r.sealPresent ≠ some true) :
    (evaluate .distance r).bind Finding.value = none := by
  simp [evaluate, guard, Option.bind_eq_some_iff]
  grind [Finding.value]

#guard (distance ⟨3050000,0⟩ 3050000).value == some 1
#guard (distance ⟨3050001,0⟩ 3050000).value == some 0
#guard (distance ⟨3048000,1⟩ 3048000).value == none

end Oregon.Building.ConduitSeal
