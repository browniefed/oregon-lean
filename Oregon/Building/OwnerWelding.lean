import Oregon.Building.Equipment

/-! OAR 918-225-0720(1)–(4), OctoberRules/077. The caller establishes that
    an owner-user uses its own employees for welded pressure piping repair
    or installation. Each check uses reviewed evidence for one job. -/
namespace Oregon.Building.OwnerWelding
open Lean Equipment

inductive Check where
  | program | programReview | repairMaterials | notice | proposedReview | completedInspection
  deriving DecidableEq

structure Record where
  programDeveloped : Option Bool := none
  programCertified : Option Bool := none
  programMaintained : Option Bool := none
  programMeetsSectionIXPartQW : Option Bool := none
  programReviewedForConformance : Option Bool := none
  programReviewerAuthorized : Option Bool := none
  programReviewerPerformsWeldingInspections : Option Bool := none
  codeRepair : Option Bool := none
  properRepairMaterials : Option Bool := none
  codeMaterials : Option Bool := none
  noticeGiven : Option Bool := none
  noticeBeforeWelding : Option Bool := none
  -- All three roles and both identity comparisons refer to one notice recipient.
  recipientDeputyInspector : Option Bool := none
  recipientSpecialInspector : Option Bool := none
  recipientProcessPipingInspector : Option Bool := none
  proposedWorkReviewed : Option Bool := none
  reviewerIsRecipient : Option Bool := none
  workCompleted : Option Bool := none
  completedWorkInspected : Option Bool := none
  inspectorIsRecipient : Option Bool := none
  deriving FromJson, ToJson, Inhabited

/-- One confirmed role suffices. Ruling out all roles requires three negatives. -/
def recipientQualified (r : Record) : Option Bool :=
  match r.recipientDeputyInspector, r.recipientSpecialInspector, r.recipientProcessPipingInspector with
  | some true, _, _ | _, some true, _ | _, _, some true => some true
  | some false, some false, some false => some false
  | _, _, _ => none

private def recipientCheck (r : Record) (action : Option Bool) (same : Option Bool)
    (success missing mismatch : String) : Option Finding := do
  if !(← action) then return .failed missing
  if !(← r.noticeGiven) then
    return .review "No notice was recorded. Reconcile the inspector's identity with the notice record."
  if !(← recipientQualified r) then
    return .failed "The notice recipient was neither a deputy, special inspector nor process piping inspector."
  if !(← same) then return .failed mismatch
  return .met success

private def onCodeMaterials (r : Record) (result : Option Finding) : Option Finding := do
  if !(← r.codeMaterials) then return .outside "The welding does not involve code materials."
  result

def evaluate (k : Check) (repair : Bool) (r : Record) : Option Equipment.Finding := do
  match k with
  | .program =>
    assess "The owner-user developed, certified and maintains a welding program meeting ASME Section IX, Part QW."
      [(r.programDeveloped, "program development"), (r.programCertified, "program certification"),
       (r.programMaintained, "program maintenance"),
       (r.programMeetsSectionIXPartQW, "Boiler Specialty Code conformity under ASME Section IX, Part QW")]
  | .programReview =>
    if !(← r.programReviewedForConformance) then
      return .failed "The welding program was not reviewed for conformance."
    assess "The authorized inspector performing welding inspections reviewed the program for conformance."
      [(r.programReviewerAuthorized, "the program reviewer's authorization"),
       (r.programReviewerPerformsWeldingInspections, "review by the inspector performing welding inspections")]
  | .repairMaterials =>
    if !repair then
      if r.codeRepair == some true then return .review "Reconcile installation with the code repair classification."
      return .outside "The work is installation."
    if !(← r.codeRepair) then return .outside "The repair is outside the code repair provision."
    assess "The owner-user used proper materials for the code repair."
      [(r.properRepairMaterials, "material suitability for the code repair")]
  | .notice => onCodeMaterials r do
    if !(← r.noticeGiven) then
      if r.noticeBeforeWelding == some true || recipientQualified r == some true then
        return .review "Reconcile the reported lack of notice with the timing or recipient evidence."
      return .failed "The owner-user gave no notice of the welding."
    assess "The owner-user notified a deputy, special inspector or process piping inspector before welding."
      [(r.noticeBeforeWelding, "notice before welding"),
       (recipientQualified r, "notice to a deputy, special inspector or process piping inspector")]
  | .proposedReview => onCodeMaterials r do
    recipientCheck r r.proposedWorkReviewed r.reviewerIsRecipient
      "The notified inspector reviewed the proposed work."
      "The proposed work was not reviewed."
      "Someone other than the notified inspector reviewed the proposed work."
  | .completedInspection => onCodeMaterials r do
    if !(← r.workCompleted) then
      if r.completedWorkInspected == some true then
        return .review "Reconcile the completion inspection with the unfinished work."
      return .outside "The work is still in progress. Check inspection at completion."
    recipientCheck r r.completedWorkInspected r.inspectorIsRecipient
      "The notified inspector inspected the work at completion."
      "The completed work was not inspected."
      "Someone other than the notified inspector inspected the completed work."

theorem missing_code_materials (r : Record) (repair : Bool) (h : r.codeMaterials = none) :
    evaluate .notice repair r = none ∧ evaluate .proposedReview repair r = none ∧
    evaluate .completedInspection repair r = none := by
  simp [evaluate, onCodeMaterials, h]

theorem independent_of_code_materials (r : Record) (repair : Bool) (v : Option Bool) :
    let s := { r with codeMaterials := v }
    evaluate .program repair r = evaluate .program repair s ∧
    evaluate .programReview repair r = evaluate .programReview repair s ∧
    evaluate .repairMaterials repair r = evaluate .repairMaterials repair s := by
  exact ⟨rfl, rfl, rfl⟩

private theorem recipient_met (r : Record) (action same : Option Bool)
    (success missing mismatch why : String)
    (h : recipientCheck r action same success missing mismatch = some (.met why)) :
    action = some true ∧ r.noticeGiven = some true ∧ recipientQualified r = some true ∧
    same = some true := by
  simp [recipientCheck, Option.bind_eq_some_iff] at h
  grind

theorem same_recipient (r : Record) (repair : Bool) (a b : String)
    (ha : evaluate .proposedReview repair r = some (.met a))
    (hb : evaluate .completedInspection repair r = some (.met b)) :
    r.noticeGiven = some true ∧ recipientQualified r = some true ∧
    r.reviewerIsRecipient = some true ∧ r.inspectorIsRecipient = some true := by
  cases h : r.codeMaterials
  · simp [evaluate, onCodeMaterials, h] at ha
  rename_i x
  cases x <;> simp [evaluate, onCodeMaterials, h] at ha hb
  cases hw : r.workCompleted
  · simp [hw] at hb
  rename_i y
  cases y <;> simp [hw] at hb
  · split at hb <;> simp at hb
  have p := recipient_met _ _ _ _ _ _ _ ha
  have q := recipient_met _ _ _ _ _ _ _ hb
  exact ⟨p.2.1, p.2.2.1, p.2.2.2, q.2.2.2⟩

namespace Tests

private def tag (k : Check) (r : Record) (repair := true) : String :=
  match evaluate k repair r with
  | none => "missing"
  | some (.met _) => "met"
  | some (.failed _) => "failed"
  | some (.review _) => "review"
  | some (.outside _) => "outside"

private def job : Record :=
  { programDeveloped := some true, programCertified := some true, programMaintained := some true,
    programMeetsSectionIXPartQW := some true, programReviewedForConformance := some true,
    programReviewerAuthorized := some true, programReviewerPerformsWeldingInspections := some true,
    codeRepair := some true, properRepairMaterials := some true, codeMaterials := some true,
    noticeGiven := some true, noticeBeforeWelding := some true, recipientSpecialInspector := some true,
    proposedWorkReviewed := some true, reviewerIsRecipient := some true, workCompleted := some true,
    completedWorkInspected := some true, inspectorIsRecipient := some true }

#guard [Check.program, .programReview, .repairMaterials, .notice, .proposedReview, .completedInspection].all
  fun k => tag k job == "met" && tag k {} == "missing"
#guard tag .program { job with programCertified := none } == "missing"
#guard tag .program { job with programMaintained := some false } == "failed"
#guard tag .programReview { job with programReviewerPerformsWeldingInspections := some false } == "failed"
#guard tag .programReview { programReviewedForConformance := some false } == "failed"
#guard tag .repairMaterials {} false == "outside"
#guard tag .repairMaterials { codeRepair := some false } == "outside"
#guard tag .repairMaterials { codeRepair := some true, properRepairMaterials := some false } == "failed"
#guard [Check.notice, .proposedReview, .completedInspection].all fun k =>
  tag k { codeMaterials := some false } == "outside" && tag k job false == "met"

private def partialRole : Record := { job with recipientSpecialInspector := some false }
#guard tag .notice partialRole == "missing"
#guard tag .notice { partialRole with recipientDeputyInspector := some true } == "met"
#guard tag .notice { partialRole with recipientProcessPipingInspector := some true } == "met"
private def noRole : Record :=
  { partialRole with recipientDeputyInspector := some false, recipientProcessPipingInspector := some false }
#guard [Check.notice, .proposedReview, .completedInspection].all fun k => tag k noRole == "failed"
#guard tag .notice { codeMaterials := some true, noticeGiven := some false } == "failed"
#guard tag .notice { job with noticeGiven := some false } == "review"
#guard tag .notice { job with noticeBeforeWelding := some false } == "failed"
#guard tag .proposedReview { job with noticeBeforeWelding := some false } == "met"
#guard tag .proposedReview { job with reviewerIsRecipient := none } == "missing"
#guard tag .proposedReview { job with reviewerIsRecipient := some false } == "failed"
#guard tag .completedInspection { job with inspectorIsRecipient := some false } == "failed"
#guard tag .completedInspection { job with workCompleted := some false } == "review"
#guard tag .completedInspection { codeMaterials := some true, workCompleted := some false } == "outside"
#guard tag .completedInspection { job with proposedWorkReviewed := none } == "met"
#guard (fromJson? (α := Record) (toJson job)).toOption.map (fun r => tag .notice r) == some "met"

end Tests
end Oregon.Building.OwnerWelding
