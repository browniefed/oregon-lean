import Oregon.Building.Equipment

/-! BCD SAM 17-01 (2025 update). Review a documented alternate for a
    Chapter 11 requirement. Findings describe evidence for the stated
    conditions only. No authority to grant an alternate or waive a duty. -/
namespace Oregon.Building.AccessAlternate
open Lean Equipment

inductive Check where
  | floor | equivalent | statutes | grounds | feasible
  deriving DecidableEq

structure Record where
  recordRef : Option String := none
  recordConfirmed : Option Bool := none
  inventoryConfirmed : Option Bool := none
  chapterEleven : Option Bool := none
  alternateRequested : Option Bool := none
  technicalQuestion : Option Bool := none
  specialRuling : Option Bool := none
  federalComparisonConfirmed : Option Bool := none
  adaBaselineMet : Option Bool := none
  officialDecisionConfirmed : Option Bool := none
  equivalentFacilitation : Option Bool := none
  statutesReviewed : Option Bool := none
  stateDutiesPreserved : Option Bool := none
  federalDutiesPreserved : Option Bool := none
  alteration : Option Bool := none
  infeasibilityClaimed : Option Bool := none
  limitedProspect : Option Bool := none
  essentialFrameChange : Option Bool := none
  prohibitiveSiteConstraint : Option Bool := none
  infeasibilityConfirmed : Option Bool := none
  maximumAccess : Option Bool := none
  deriving FromJson, ToJson, Inhabited

/-- Evidence for one ground suffices. Exclude both only on two explicit negatives. -/
def grounds (r : Record) : Option Finding := do
  if !(← r.limitedProspect) then return .failed "The reviewed likelihood does not support the claim."
  match r.essentialFrameChange, r.prohibitiveSiteConstraint with
  | some true, _ | _, some true => return .met "A reviewed structural or site constraint supports the claim."
  | some false, some false => return .failed "Neither qualifying constraint was identified."
  | _, _ => none

def evaluate (k : Check) (r : Record) : Option Finding := do
  guard (r.recordConfirmed == some true && r.inventoryConfirmed == some true &&
    r.recordRef.any (fun x => !x.trimAscii.isEmpty))
  if !(← r.chapterEleven) then return .outside "Outside the reviewed accessibility chapter."
  if !(← r.alternateRequested) then return .outside "No accessibility alternative was proposed."
  if !(← r.technicalQuestion) then return .outside "Outside the reviewed technical feasibility question."
  if ← r.specialRuling then return .review "Review the separate decision with the authority."
  match k with
  | .floor =>
    guard (r.federalComparisonConfirmed == some true)
    assess "The verified comparison preserves the federal technical baseline."
      [(r.adaBaselineMet,"federal accessibility baseline")]
  | .equivalent =>
    if !(← r.officialDecisionConfirmed) then return .review "Obtain the local official's determination."
    assess "The local official found equivalent facilitation."
      [(r.equivalentFacilitation,"equivalent facilitation")]
  | .statutes =>
    guard (r.statutesReviewed == some true)
    assess "The proposal preserves the reviewed statutory duties."
      [(r.stateDutiesPreserved,"state duties"), (r.federalDutiesPreserved,"federal duties")]
  | .grounds | .feasible =>
    if !(← r.alteration) then return .outside "The proposal does not concern an alteration."
    if !(← r.infeasibilityClaimed) then return .outside "No technical infeasibility claim is being reviewed."
    if k == .grounds then grounds r
    else
      if !(← r.infeasibilityConfirmed) then return .review "Resolve the claim before using the reduced scope."
      match ← grounds r with
      | .met _ =>
        assess "The review confirms the greatest technically feasible access."
          [(r.maximumAccess,"maximum technically feasible access")]
      | _ => return .review "Reconcile the determination with the recorded constraints."

theorem floor_requires_evidence (r : Record) (msg : String)
    (h : evaluate .floor r = some (.met msg)) :
    r.federalComparisonConfirmed = some true ∧ r.adaBaselineMet = some true := by
  simp [evaluate, guard, assess, Option.bind_eq_some_iff] at h
  grind

theorem unknown_grounds (r : Record) (h : r.essentialFrameChange = none)
    (s : r.prohibitiveSiteConstraint = none) (msg : String) :
    grounds r ≠ some (.met msg) := by
  simp [grounds, h, s, Option.bind_eq_some_iff]

def metrics (_ : Check) (_ : Record) : Json := Json.mkObj []

end Oregon.Building.AccessAlternate
