import Oregon.Building.Garage
import Oregon.Building.MechanicalRecord

/-! Retrospective 2023 ORSC inspection records. No authorization to test,
    activate service or accept a system follows from an individual finding. -/
namespace Oregon.Building.GasHold
open Lean Equipment
open Garage (Reading)

inductive Check where
  | activation | visual | rough | finalStage | instrument | isolation
  | gauge | listing | pressure | duration | drop
  deriving DecidableEq

structure Record where
  recordRef : Option String := none
  recordConfirmed : Option Bool := none
  inventoryConfirmed : Option Bool := none
  chapterApplies : Option Bool := none
  permanent : Option Bool := none
  lpGas : Option Bool := none
  firstStageConfirmed : Option Bool := none
  lpSegment : Option String := none
  nfpa58 : Option Bool := none
  otherException : Option Bool := none
  meterActivated : Option Bool := none
  approvalBeforeActivation : Option Bool := none
  visualVerified : Option Bool := none
  roughSequence : Option Bool := none
  sizeVerified : Option Bool := none
  materialVerified : Option Bool := none
  installationVerified : Option Bool := none
  finalSequence : Option Bool := none
  deviceVerified : Option Bool := none
  calibrationVerified : Option Bool := none
  sourceIsolated : Option Bool := none
  mechanicalGauge : Option Bool := none
  listingVerified : Option Bool := none
  scalePsi : Option String := none
  basis : Option String := none
  homogeneous : Option Bool := none
  welded : Option Bool := none
  serviceMilliInWC : Option Reading := none
  minimumMilliPsi : Option Reading := none
  heldSeconds : Option Reading := none
  perceptibleDrop : Option Bool := none
  deriving FromJson, ToJson, Inhabited

def band (r : Record) : Option MechanicalRecord.Service := do
  let s ← r.serviceMilliInWC
  guard (s.low > 0)
  return MechanicalRecord.band s.value s.error

def limit (k : Check) (r : Record) : Option Nat := do
  guard (r.basis == some "US" && r.homogeneous == some true)
  let b ← band r
  guard (b != .unresolved)
  let high := (← r.welded) || b == .high
  match k with
  | .pressure => return if high then 60000 else 10000
  | .duration => return if high then 1800 else 900
  | _ => none

def compareMinimum (x : Reading) (n : Nat) : Finding :=
  if x.low ≥ n then .met "The documented interval meets the minimum."
  else if x.high < n then .failed "Even the upper endpoint of the recorded interval is insufficient."
  else .review "The record does not resolve which side of the minimum applies."

theorem minimum_sound (x : Reading) (n actual : Nat) (h : x.low ≤ actual ∧ actual ≤ x.high) :
    ((compareMinimum x n).value = some 1 → n ≤ actual) ∧
    ((compareMinimum x n).value = some 0 → actual < n) := by
  unfold compareMinimum
  repeat' split
  all_goals simp [Finding.value] <;> omega

def numeric (k : Check) (r : Record) : Option Finding := do
  if (← r.basis) != "US" || !(← r.homogeneous) then
    return .review "Resolve the unit basis or split the record into homogeneous segments."
  let b ← band r
  if b == .unresolved then return .review "The service interval touches the unresolved band boundary."
  let welded ← r.welded
  match k with
  | .gauge =>
    if !(← r.mechanicalGauge) then return .outside "Other instruments need a separate assessment."
    if b != .high then return .review "Resolve the gauge classification for lower service pressures."
    let scale ← r.scalePsi
    guard (scale == "100" || scale == "other")
    assess "The documented upper-band gauge scale matches." [(some (scale == "100"), "mechanical gauge scale")]
  | .drop =>
    if welded || b != .low then return .review "Review pressure-loss observations on this branch separately."
    assess "The lower-band record reports no observable loss." [(some (!(← r.perceptibleDrop)), "observed pressure loss")]
  | .duration => return compareMinimum (← r.heldSeconds) (← limit k r)
  | .pressure => return compareMinimum (← r.minimumMilliPsi) (← limit k r)
  | _ => none

def evaluate (k : Check) (r : Record) : Option Finding := do
  guard (r.recordConfirmed == some true && r.inventoryConfirmed == some true &&
    r.recordRef.any (fun ref => !ref.trimAscii.isEmpty))
  if !(← r.chapterApplies) then return .outside "The record falls outside the reviewed Chapter 24 scope."
  if !(← r.permanent) then return .review "Review temporary service and temporary piping independently."
  let lp ← r.lpGas
  match MechanicalRecord.authority {
    lpGas := some lp, firstStageConfirmed := r.firstStageConfirmed, lpSegment := r.lpSegment
  } with
  | .missing => none
  | .fire => return .outside "Refer the upstream record to the fire authority."
  | .unresolved => return .review "Resolve the fuel and delivery boundary."
  | .mechanical => pure ()
  if ← r.nfpa58 then
    if lp then return .outside "Evaluate the documented NFPA 58 route separately."
    return .review "Reconcile the claimed LP alternative with the fuel classification."
  if ← r.otherException then return .review "Resolve additional exceptions independently."
  match k with
  | .activation =>
    if !(← r.meterActivated) then return .outside "The survey records no permanent meter activation."
    assess "Approval preceded activation." [(r.approvalBeforeActivation, "prior rough inspection approval")]
  | .visual => assess "The visual examination is documented." [(r.visualVerified, "visual examination")]
  | .rough =>
    assess "The rough review confirms timing and the three installation findings."
      [(r.roughSequence, "inspection sequence"), (r.sizeVerified, "sizing"),
       (r.materialVerified, "materials"), (r.installationVerified, "installation")]
  | .finalStage => assess "The final inspection sequence is confirmed." [(r.finalSequence, "final inspection sequence")]
  | .instrument =>
    assess "The record confirms the instrument and calibration."
      [(r.deviceVerified, "instrument suitability"), (r.calibrationVerified, "calibration")]
  | .isolation => assess "The record confirms source isolation." [(r.sourceIsolated, "source isolation")]
  | .listing =>
    if !(← r.mechanicalGauge) then return .outside "This listing review covers mechanical gauges."
    assess "The recorded gauge use follows the listing." [(r.listingVerified, "gauge listing and labeling")]
  | _ => numeric k r

def metrics (k : Check) (r : Record) : Json :=
  match k with
  | .pressure => Json.mkObj [("minimumMilliPsi", toJson r.minimumMilliPsi), ("requiredMilliPsi", toJson (limit k r))]
  | .duration => Json.mkObj [("heldSeconds", toJson r.heldSeconds), ("requiredSeconds", toJson (limit k r))]
  | _ => Json.mkObj []

theorem incomplete (k : Check) (r : Record) (h : r.inventoryConfirmed ≠ some true) :
    evaluate k r = none := by simp [evaluate, guard, h]

theorem no_boundary_limit (k : Check) (r : Record) (h : band r = some .unresolved) :
    limit k r = none := by
  simp [limit, h, guard]

end Oregon.Building.GasHold
