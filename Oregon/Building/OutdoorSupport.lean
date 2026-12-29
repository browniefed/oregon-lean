import Oregon.Building.Equipment

/-! Oregon BCD Interpretation 25-02, answer 1. The 2023 ORSC branch
    distinguishes independent outdoor ground support from fastening.
    No wind or seismic conclusion follows from either result. -/
namespace Oregon.Building.OutdoorSupport
open Lean Equipment

inductive Check where
  | support | attachment
  deriving DecidableEq

structure Record where
  recordRef : Option String := none
  recordConfirmed : Option Bool := none
  inventoryConfirmed : Option Bool := none
  outdoors : Option Bool := none
  groundSupported : Option Bool := none
  independentOfStructure : Option Bool := none
  supportProvided : Option Bool := none
  instructionsConfirmed : Option Bool := none
  attachmentRequired : Option Bool := none
  attachmentMatches : Option Bool := none
  deriving FromJson, ToJson, Inhabited

def attachment (r : Record) : Option Finding := do
  guard (r.instructionsConfirmed == some true)
  if !(← r.attachmentRequired) then
    return .outside "The reviewed instructions do not require attachment to the support."
  if !(← r.supportProvided) then
    return .failed "The support needed for the specified attachment is missing."
  if ← r.attachmentMatches then
    return .met "The inspected attachment matches the reviewed installation instructions."
  return .failed "The inspected attachment does not match the reviewed installation instructions."

theorem attachment_evidence (r : Record) (reason : String)
    (h : attachment r = some (.met reason)) :
    r.instructionsConfirmed = some true ∧ r.attachmentRequired = some true ∧
    r.supportProvided = some true ∧ r.attachmentMatches = some true := by
  simp [attachment, guard, Option.bind_eq_some_iff] at h
  grind

def evaluate (k : Check) (r : Record) : Option Finding := do
  guard (r.recordRef.any (fun s => !s.trimAscii.isEmpty) && r.recordConfirmed == some true &&
    r.inventoryConfirmed == some true)
  let outdoors ← r.outdoors
  let ground ← r.groundSupported
  let independent ← r.independentOfStructure
  if !(outdoors && ground && independent) then
    return .outside "Use the rules for the actual mounting and location of this equipment."
  if k == .attachment then return ← attachment r
  if ← r.supportProvided then
    return .met "The inspection identifies a foundation or supporting pad."
  return .failed "The inspection found no foundation or supporting pad."

theorem missing_scope (k : Check) (r : Record) (h : r.independentOfStructure = none) :
    evaluate k r = none := by
  simp [evaluate, h, guard]

end Oregon.Building.OutdoorSupport
