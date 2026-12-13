import Lean.Data.Json

/-! Lebanon Development Code, chapter 16.25 as amended November 12, 2025.
https://www.lebanonoregon.gov/DocumentCenter/View/209/Chapter-1625-Code-Interpretations-PDF
Screens the initial interpretation decision, before any appeal hearing.
The caller establishes whether this is a formal interpretation under .010,
including the exception for use-type interpretations. -/
namespace Metro.Lebanon

structure Facts where
  formal : Option Bool
  propertySpecific : Option Bool
  applicant : Option Bool
  writtenNoticeRequest : Option Bool
  subjectOwner : Option Bool
  nearbyRollOwner : Option Bool
  otherNoticeEntitlement : Option Bool
  deriving Lean.FromJson

/-- Positive evidence for one route suffices. Missing evidence stays unknown. -/
def either (a b : Option Bool) : Option Bool :=
  if a == some true || b == some true then some true
  else if a == some false && b == some false then some false
  else none

def both (a b : Option Bool) : Option Bool :=
  if a == some false || b == some false then some false
  else if a == some true && b == some true then some true
  else none

/-- LMC 16.25.020(e)(1) and 16.25.030(a)(2). The owner on the latest tax
assessment roll must own property within the stated 250-foot area. A mailing
address alone does not establish the identity of a person entitled to notice.
The caller checks representation and any other basis of notice independently. -/
def standing (f : Facts) : Option Bool :=
  if f.formal != some true then none
  else either f.applicant (either f.writtenNoticeRequest (either f.otherNoticeEntitlement
    (both f.propertySpecific (either f.subjectOwner f.nearbyRollOwner))))

def nearbyMailing (f : Facts) : Option Bool :=
  if f.formal == some true then f.propertySpecific else none

theorem applicant_standing (f : Facts) (h : f.formal = some true) (a : f.applicant = some true) :
    standing f = some true := by simp [standing, h, either, a]

theorem nearby_owner_standing (f : Facts) (h : f.formal = some true)
    (p : f.propertySpecific = some true) (o : f.nearbyRollOwner = some true) :
    standing f = some true := by simp [standing, h, p, o, both, either]

theorem no_assumed_scope (f : Facts) (h : f.formal ≠ some true) :
    standing f = none ∧ nearbyMailing f = none := by simp [standing, nearbyMailing, h]

theorem general_no_radius (f : Facts) (h : f.formal = some true) (g : f.propertySpecific = some false) :
    nearbyMailing f = some false := by simp [nearbyMailing, h, g]

def evaluate (f : Facts) : Lean.Json :=
  Lean.Json.mkObj [
    ("standing", Lean.toJson (standing f)),
    ("mailNearbyOwnersAndAddresses", Lean.toJson (nearbyMailing f)),
    ("citations", Lean.toJson #["Lebanon 16.25.010", "Lebanon 16.25.020(e)(1)", "Lebanon 16.25.030(a)(2)"]),
    ("source", Lean.toJson "https://www.lebanonoregon.gov/DocumentCenter/View/209/Chapter-1625-Code-Interpretations-PDF#page=3"),
    ("edition", Lean.toJson "2025-11-12"),
    ("warning", Lean.toJson "Initial interpretation decision only. Null means unknown or outside scope. Verify eligibility, property records, mailing requirements, latest amendments and appeal procedure separately.")]

end Metro.Lebanon
