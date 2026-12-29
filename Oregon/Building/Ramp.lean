import Oregon.Building.Garage

/-! DOJ 2010 ADA §§405.2, 405.3, 405.6. A single straight planar run
    in new construction. All distances and absolute errors are in µm. -/
namespace Oregon.Building.Ramp
open Lean Equipment
open Garage (Reading)

inductive Check where
  | running | cross | rise
  deriving DecidableEq

structure Record where
  newConstruction : Option Bool := none
  accessibleRoute : Option Bool := none
  straightPlanarRun : Option Bool := none
  fullRunConfirmed : Option Bool := none
  runUm : Option Reading := none
  spanUm : Option Reading := none
  riseUm : Option Reading := none
  crossRiseUm : Option Reading := none
  deriving FromJson, ToJson, Inhabited

def slope (factor : Nat) (vertical horizontal : Reading) : Finding :=
  if factor * vertical.high ≤ horizontal.low then
    .met "The slope stays within the limit across both measurement intervals."
  else if factor * vertical.low > horizontal.high then
    .failed "Even the lowest supported slope exceeds the limit."
  else .review "Resolve the horizontal and vertical uncertainty near the slope limit."

theorem slope_sound (factor : Nat) (v h : Reading) (x y : Nat)
    (hv : x ≤ v.high) (hh : h.low ≤ y)
    (met : (slope factor v h).value = some 1) : factor * x ≤ y := by
  unfold slope at met
  split at met
  · exact Nat.le_trans (Nat.mul_le_mul_left factor hv) (Nat.le_trans (by assumption) hh)
  · split at met <;> contradiction

def riseLimit (basis : String) := if basis == "SI" then 760000 else 762000

def evaluate (k : Check) (r : Record) (basis : Option String) : Option Finding := do
  if !(← r.accessibleRoute) then return .outside "Review routes outside the federal accessible route separately."
  if !(← r.newConstruction) then return .review "Review the existing facility and any space constraints."
  if !(← r.straightPlanarRun) then return .review "Survey individual paths across the changing surface."
  guard (r.fullRunConfirmed == some true)
  let run ← r.runUm
  let span ← r.spanUm
  let rise ← r.riseUm
  guard (run.low > 0 && span.low > 0)
  if k == .running then return slope 12 rise run
  if k == .cross then return slope 48 (← r.crossRiseUm) span
  let choice ← basis
  if choice != "US" && choice != "SI" then return .review "Select the published dimensional basis."
  let limit := riseLimit choice
  if rise.high ≤ limit then return .met "The rise stays within the single-run limit."
  if rise.low > limit then return .failed "The rise exceeds the single-run limit."
  return .review "Resolve the elevation difference near the rise limit."

def metrics (k : Check) (r : Record) (basis : Option String) : Json :=
  match k with
  | .running => Json.mkObj [("runUm",toJson r.runUm), ("riseUm",toJson r.riseUm),
      ("slopeDenominator",toJson 12)]
  | .cross => Json.mkObj [("spanUm",toJson r.spanUm), ("crossRiseUm",toJson r.crossRiseUm),
      ("slopeDenominator",toJson 48)]
  | .rise => Json.mkObj [("riseUm",toJson r.riseUm), ("riseLimitUm",toJson (basis.map riseLimit)),
      ("unitBasis",toJson basis)]

end Oregon.Building.Ramp
