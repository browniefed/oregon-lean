import Oregon.Building.Garage

/-! R324.7.2–4, 2023 ORSC with issued corrections. Main service panel
    and attic raceway path only. All distance observations are in µm. -/
namespace Oregon.Building.SolarReady
open Lean Equipment
open Garage (Reading)

inductive Check where
  | panelSize | panelMetal | distance | raceway | size | atticAccess | clearance
  | atticSize | atticMetal | insulation | marking | reservation | label
  deriving DecidableEq

structure Record where
  recordRef : Option String := none
  recordConfirmed : Option Bool := none
  inventoryConfirmed : Option Bool := none
  qualifyingNewDwelling : Option Bool := none
  renewableException : Option Bool := none
  lowResourceApproved : Option Bool := none
  infeasibilityApproved : Option Bool := none
  otherException : Option Bool := none
  basis : Option String := none
  orientedRoofMm2 : Option Reading := none
  mainService : Option Bool := none
  dualPoleReserved : Option Bool := none
  reservationLabel : Option Bool := none
  atticRaceway : Option Bool := none
  boxMeasurementVerified : Option Bool := none
  panelXUm : Option Reading := none
  panelYUm : Option Reading := none
  atticXUm : Option Reading := none
  atticYUm : Option Reading := none
  panelMetalBox : Option Bool := none
  panelMetalCover : Option Bool := none
  axisVerified : Option Bool := none
  separationUm : Option Reading := none
  nonflexibleMetal : Option Bool := none
  pullString : Option Bool := none
  continuousRun : Option Bool := none
  tradeSizeUm : Option Reading := none
  accessible : Option Bool := none
  verticalUm : Option Reading := none
  atticMetalBox : Option Bool := none
  atticCovered : Option Bool := none
  aboveInsulationUm : Option Reading := none
  atticMarked : Option Bool := none
  deriving FromJson, ToJson, Inhabited

def limit (k : Check) (us : Bool) : Nat :=
  match k with
  | .panelSize | .atticSize => if us then 101600 else 102000
  | .distance => if us then 609600 else 610000
  | .size => if us then 19050 else 19000
  | .clearance => if us then 914400 else 914000
  | .insulation => if us then 152400 else 152000
  | _ => 0

def box (x y : Reading) (n : Nat) : Finding :=
  if x.low ≥ n && y.low ≥ n then .met "Both box dimensions meet the minimum."
  else if x.high < n || y.high < n then .failed "A box dimension falls below the minimum."
  else .review "Resolve uncertainty in the box dimensions."

def length (d : Reading) (n : Nat) (upper : Bool) : Finding :=
  if (if upper then d.high ≤ n else d.low ≥ n) then
    .met "The dimension satisfies the selected limit."
  else if (if upper then d.low > n else d.high < n) then
    .failed "The dimension lies beyond the selected limit."
  else .review "Resolve measurement uncertainty at the limit."

def evaluate (k : Check) (r : Record) : Option Finding := do
  guard (r.recordConfirmed == some true && r.inventoryConfirmed == some true &&
    r.recordRef.any (fun ref => !ref.trimAscii.isEmpty))
  if !(← r.qualifyingNewDwelling) then return .outside "Outside the reviewed new residential construction scope."
  if ← r.otherException then return .review "Resolve the proposed exception or alternate design."
  if ← r.renewableException then return .outside "The official confirmed the renewable system exception."
  if ← r.lowResourceApproved then return .outside "The official approved the low solar resource documentation."
  if ← r.infeasibilityApproved then return .outside "The official approved the documented design constraints."
  let basis ← r.basis
  guard (basis == "US" || basis == "SI")
  let us := basis == "US"
  let threshold := if us then 55741824 else 55740000
  let roof ← r.orientedRoofMm2
  if roof.high < threshold then return .outside "The qualifying roof area is below the applicability threshold."
  if roof.low < threshold then return .review "Confirm the qualifying roof area relative to true north."
  guard (r.mainService == some true)
  if k == .reservation then
    return ← assess "The main panel has the required future solar breaker space."
      [(r.dualPoleReserved, "space for a future dual-pole solar breaker")]
  if k == .label then
    guard (r.dualPoleReserved == some true)
    return ← assess "The reserved breaker space has the verified future solar label."
      [(r.reservationLabel, "the future solar panel label")]
  if !(← r.atticRaceway) then return .review "Review the roof termination, cable exception or other pathway separately."
  let n := limit k us
  match k with
  | .panelSize | .atticSize =>
    guard (r.boxMeasurementVerified == some true)
    if k == .panelSize then return box (← r.panelXUm) (← r.panelYUm) n
    return box (← r.atticXUm) (← r.atticYUm) n
  | .panelMetal =>
    assess "The panel-side box and cover are metal."
      [(r.panelMetalBox, "panel-side box material"), (r.panelMetalCover, "panel-side cover material")]
  | .distance =>
    guard (r.axisVerified == some true)
    return length (← r.separationUm) n true
  | .raceway =>
    assess "The metal raceway and pull string connect the reviewed endpoints."
      [(r.nonflexibleMetal, "nonflexible metal raceway"), (r.pullString, "pull string"),
       (r.continuousRun, "raceway continuity")]
  | .size => return length (← r.tradeSizeUm) n false
  | .atticAccess => assess "The attic endpoint is accessible." [(r.accessible, "attic endpoint access")]
  | .clearance => return length (← r.verticalUm) n false
  | .atticMetal =>
    assess "The attic endpoint has a covered metal box."
      [(r.atticMetalBox, "attic box material"), (r.atticCovered, "attic box cover")]
  | .insulation => return length (← r.aboveInsulationUm) n false
  | .marking => assess "The attic box carries the reviewed solar marking." [(r.atticMarked, "attic box identification")]
  | _ => none

def metrics (k : Check) (r : Record) : Json := Id.run do
  let some b := r.basis | return Json.mkObj []
  if b != "US" && b != "SI" then return Json.mkObj []
  let n := limit k (b == "US")
  if n == 0 then return Json.mkObj []
  let (x,y) := match k with
    | .panelSize => (r.panelXUm,r.panelYUm)
    | .atticSize => (r.atticXUm,r.atticYUm)
    | .distance => (r.separationUm,none)
    | .size => (r.tradeSizeUm,none)
    | .clearance => (r.verticalUm,none)
    | _ => (r.aboveInsulationUm,none)
  return Json.mkObj [("limitUm",toJson n),("dimensionUm",toJson x),("secondDimensionUm",toJson y)]

theorem incomplete (k : Check) (r : Record) (h : r.inventoryConfirmed ≠ some true) :
    evaluate k r = none := by simp [evaluate, guard, h]

theorem box_met (x y : Reading) (n a b : Nat) (hx : x.low ≤ a) (hy : y.low ≤ b)
    (h : (box x y n).value = some 1) : n ≤ a ∧ n ≤ b := by
  unfold box at h
  split at h
  · rename_i both
    simp at both
    omega
  · split at h <;> simp [Finding.value] at h

end Oregon.Building.SolarReady
