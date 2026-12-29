import Oregon.Building.Ramp

/-! 2002 Oregon park code 10-5.4(b)–(g), PDF pp. 293–294.
    Ordinary sidewalks and designated street walkways in new park work.
    Separate OSSC route, pavement, fire access and network checks remain. -/
namespace Oregon.Building.ParkWalk
open Lean Equipment
open Garage (Reading)

inductive Check where
  | width | running | cross | surface | obstruction | separation | road
  deriving DecidableEq

structure Record where
  recordRef : Option String := none
  recordConfirmed : Option Bool := none
  inventoryConfirmed : Option Bool := none
  parkScope : Option Bool := none
  amendmentsConfirmed : Option Bool := none
  newWork : Option Bool := none
  alternateOrException : Option Bool := none
  kind : Option String := none
  fullSegmentConfirmed : Option Bool := none
  axesConfirmed : Option Bool := none
  runUm : Option Reading := none
  spanUm : Option Reading := none
  riseUm : Option Reading := none
  crossRiseUm : Option Reading := none
  slipResistant : Option Bool := none
  widthUndiminished : Option Bool := none
  pedestrianMarkings : Option Bool := none
  trafficBarrier : Option Bool := none
  requiredRoadWidthPreserved : Option Bool := none
  deriving FromJson, ToJson, Inhabited

def width (x : Reading) : Finding :=
  if x.low ≥ 1220000 then .met "The walking surface reaches both published widths."
  else if x.high < 1219200 then .failed "The walking surface falls short in both unit systems."
  else .review "Confirm the controlling width and measurement uncertainty."

theorem width_sound (x : Reading) :
    ((width x).value = some 1 → 1220000 ≤ x.low) ∧
    ((width x).value = some 0 → x.high < 1219200) := by
  unfold width
  repeat' split
  all_goals simp_all [Finding.value]

def separated (mark barrier : Option Bool) : Option Finding :=
  if mark == some true || barrier == some true then
    some (.met "Pedestrian markings or physical separation are confirmed.")
  else if mark == some false && barrier == some false then
    some (.failed "The designated walkway lacks both markings and separation.")
  else none

def evaluate (k : Check) (r : Record) : Option Finding := do
  guard (r.recordConfirmed == some true && r.inventoryConfirmed == some true &&
    r.recordRef.any (fun x => !x.trimAscii.isEmpty))
  if !(← r.parkScope) then return .outside "This is outside the park construction scope."
  if !(← r.amendmentsConfirmed) then return .review "Confirm the applicable park amendments."
  if !(← r.newWork) then return .review "Review existing park conditions and affected work."
  if ← r.alternateOrException then return .review "Review the alternative route or exception."
  let kind ← r.kind
  if !["sidewalk","streetWalkway"].contains kind then
    return .review "Classify the path and review shared or temporary routes separately."
  guard (r.fullSegmentConfirmed == some true)
  match k with
  | .surface => assess "Slip resistance is confirmed." [(r.slipResistant,"surface slip resistance")]
  | .obstruction => assess "The full width remains available." [(r.widthUndiminished,"obstruction clearance")]
  | .road | .separation =>
    if kind != "streetWalkway" then return .outside "This segment is a separate sidewalk."
    if k == .road then
      return ← assess "The required road width remains available." [(r.requiredRoadWidthPreserved,"required street or alley width")]
    separated r.pedestrianMarkings r.trafficBarrier
  | .width | .running | .cross =>
    guard (r.axesConfirmed == some true)
    let span ← r.spanUm
    guard (span.low > 0)
    if k == .width then return width span
    if k == .cross then return Ramp.slope 50 (← r.crossRiseUm) span
    let run ← r.runUm
    guard (run.low > 0)
    return Ramp.slope 20 (← r.riseUm) run

theorem incomplete (k : Check) (r : Record) (h : r.recordConfirmed ≠ some true) :
    evaluate k r = none := by simp [evaluate, guard, h]

def metrics (k : Check) (r : Record) : Json :=
  Json.mkObj (match k with
    | .running => [("runUm", toJson r.runUm),("riseUm", toJson r.riseUm),("slopeDenominator", toJson 20)]
    | .cross => [("spanUm", toJson r.spanUm),("crossRiseUm", toJson r.crossRiseUm),("slopeDenominator", toJson 50)]
    | .width => [("spanUm", toJson r.spanUm)]
    | _ => [])

end Oregon.Building.ParkWalk
