import Oregon.Building.Garage
import Oregon.Building.MechanicalRecord

/-! 2023 ORSC G2421.3 and G2421.4.1. A reviewed LP regulator, its
    discharge survey and, when present, a relief or combination vent line. -/
namespace Oregon.Building.GasRegulator
open Lean Equipment
open Garage (Reading)

inductive Check where
  | impact | opening | hazard | ventReview | material | size | outlet | independent | length
  deriving DecidableEq

structure Record where
  recordRef : Option String := none
  recordConfirmed : Option Bool := none
  inventoryConfirmed : Option Bool := none
  chapterApplies : Option Bool := none
  firstStageConfirmed : Option Bool := none
  lpSegment : Option String := none
  lpClass : Option String := none
  otherException : Option Bool := none
  outdoors : Option Bool := none
  impactProtected : Option Bool := none
  basis : Option String := none
  hasBelow : Option Bool := none
  hasHazard : Option Bool := none
  belowUm : Option Reading := none
  hazardUm : Option Reading := none
  ventVerified : Option Bool := none
  ventKind : Option String := none
  materialVerified : Option Bool := none
  connectionSizeUm : Option Reading := none
  ventSizeUm : Option Reading := none
  sizeBasisConfirmed : Option Bool := none
  terminatesOutside : Option Bool := none
  independentRoute : Option Bool := none
  singleDevice : Option Bool := none
  runUm : Option Reading := none
  listedMaximumUm : Option Reading := none
  instructionsConfirmed : Option Bool := none
  deriving FromJson, ToJson, Inhabited

/-- Both the capacity and the required value may have uncertainty. -/
def adequate (capacity need : Reading) : Finding :=
  if capacity.low ≥ need.high then .met "The available amount covers the requirement throughout both intervals."
  else if capacity.high < need.low then .failed "The available amount falls short even at the favorable endpoints."
  else .review "The intervals leave the comparison unresolved."

theorem adequate_bounds (a b : Reading) (x y : Nat)
    (ha : a.low ≤ x ∧ x ≤ a.high) (hb : b.low ≤ y ∧ y ≤ b.high) :
    ((adequate a b).value = some 1 → y ≤ x) ∧ ((adequate a b).value = some 0 → x < y) := by
  unfold adequate
  repeat' split
  all_goals simp [Finding.value] <;> omega

def minimumUm (k : Check) (basis : Option String) : Option Nat :=
  match k, basis with
  | .opening, some "US" => some 914400
  | .opening, some "SI" => some 914000
  | .hazard, some "US" | .hazard, some "SI" => some 1524000
  | _, _ => none

def evaluate (k : Check) (r : Record) : Option Finding := do
  guard (r.recordConfirmed == some true && r.inventoryConfirmed == some true &&
    r.recordRef.any (fun ref => !ref.trimAscii.isEmpty))
  if !(← r.chapterApplies) then return .outside "The reviewer excluded this installation from Chapter 24."
  let c ← r.lpClass
  if c == "other" then return .outside "This screen covers only the two specified LP regulator classes."
  guard (c == "secondStage" || c == "twoPsi")
  match MechanicalRecord.authority {
    lpGas := some true, firstStageConfirmed := r.firstStageConfirmed, lpSegment := r.lpSegment
  } with
  | .missing => none
  | .fire => return .outside "Refer the first-stage regulator and upstream piping to the fire authority."
  | .unresolved => return .review "Resolve a mixed or ambiguous delivery boundary with the authorities."
  | .mechanical => pure ()
  if ← r.otherException then return .review "Resolve the alternate installation with the official."
  match k with
  | .impact =>
    if !(← r.outdoors) then return .outside "The regulator is indoors."
    assess "The inspection confirms impact protection." [(r.impactProtected, "vehicle impact protection")]
  | .opening | .hazard =>
    let (present, measurement) := if k == .opening then (r.hasBelow, r.belowUm) else (r.hasHazard, r.hazardUm)
    if !(← present) then
      if measurement.isSome then return .review "Reconcile the receptor inventory with the survey."
      return .outside "The reviewed inventory contains no receptors in this category."
    return adequate (← measurement) ⟨← minimumUm k r.basis, 0⟩
  | .ventReview =>
    assess "The reviewer confirmed the referenced vent provisions." [(r.ventVerified, "the separate regulator vent review")]
  | .material | .size | .outlet | .independent | .length =>
    let kind ← r.ventKind
    if kind == "breatherOnly" || kind == "noLine" then
      return .outside "Review other vent arrangements separately."
    guard (kind == "relief" || kind == "combination")
    match k with
    | .material => assess "The material review is satisfactory." [(r.materialVerified, "the piping material review")]
    | .size =>
      guard (r.sizeBasisConfirmed == some true)
      let connection ← r.connectionSizeUm
      let vent ← r.ventSizeUm
      guard (connection.low > 0 && vent.low > 0)
      return adequate vent connection
    | .outlet => assess "The discharge terminates outside." [(r.terminatesOutside, "outdoor termination")]
    | .independent =>
      assess "The reviewed line is independent and dedicated."
        [(r.independentRoute, "independent routing"), (r.singleDevice, "dedicated service")]
    | .length =>
      guard (r.instructionsConfirmed == some true)
      let run ← r.runUm
      let limit ← r.listedMaximumUm
      guard (run.low > 0 && limit.low > 0)
      return adequate limit run
    | _ => none

def metrics (k : Check) (r : Record) : Json :=
  match k with
  | .opening | .hazard =>
    Json.mkObj [("clearanceUm", toJson (if k == .opening then r.belowUm else r.hazardUm)),
                ("minimumUm", toJson (minimumUm k r.basis))]
  | .size => Json.mkObj [("ventSizeUm", toJson r.ventSizeUm), ("connectionSizeUm", toJson r.connectionSizeUm)]
  | .length => Json.mkObj [("runUm", toJson r.runUm), ("listedMaximumUm", toJson r.listedMaximumUm)]
  | _ => Json.mkObj []

theorem incomplete (k : Check) (r : Record) (h : r.inventoryConfirmed ≠ some true) :
    evaluate k r = none := by simp [evaluate, guard, h]

end Oregon.Building.GasRegulator
