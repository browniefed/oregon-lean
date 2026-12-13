import Lean.Data.Json

/-!
Evidence screening for one precisely specified act. The caller supplies supported
facts and legal relationships. Dates are ordinal days on the same calendar.
An unknown fact cannot establish a permission. No priority is inferred from a
jurisdiction label, publication date or citation number.
-/
namespace Oregon.Review
open Lean

inductive Outcome where
  | permitted | prohibited | conditionallyPermitted | conflictingAuthorities
  | insufficientInformation | requiresLegalReview
  deriving Repr, DecidableEq, ToJson

structure Rule where
  citation : String
  authority : String
  effect : String
  firstDay : Option Nat
  /-- First day no longer operative, including repeal or sunset. -/
  endExclusive : Option Nat
  applies : Option Bool
  exceptionApplies : Option Bool
  /-- Verified legal displacement, including preemption or a controlling judgment. -/
  displacedBy : Option String
  precedenceChecked : Bool
  deriving Repr, FromJson, ToJson

inductive Use where
  | use | exclude | unresolved
  deriving Repr, DecidableEq, ToJson

def screen (day : Nat) (r : Rule) : Use :=
  if r.citation.trimAscii.isEmpty || r.authority.trimAscii.isEmpty then .unresolved
  else if (r.endExclusive.any fun e => r.firstDay.any (· ≥ e)) then .unresolved
  else if r.endExclusive.any (day ≥ ·) || r.firstDay.any (day < ·) ||
      r.applies == some false || r.exceptionApplies == some true then .exclude
  else if !r.precedenceChecked then .unresolved
  else if let some ref := r.displacedBy then
    if ref.trimAscii.isEmpty || ref == r.citation then .unresolved else .exclude
  else if r.firstDay.isNone || r.applies.isNone || r.exceptionApplies.isNone then .unresolved
  else .use

structure Check where
  citation : String
  result : Outcome
  reason : String
  deriving Repr, ToJson

def combine (allow deny conditional unknown review : Bool) : Outcome :=
  if deny && (allow || conditional) then .conflictingAuthorities
  else if review then .requiresLegalReview
  else if unknown then .insufficientInformation
  else if deny then .prohibited
  else if conditional then .conditionallyPermitted
  else if allow then .permitted
  else .insufficientInformation

def resolve (day : Nat) (rules : Array Rule) : Outcome :=
  let active := rules.filter (fun r => screen day r == .use)
  let has (s : String) := active.any (·.effect == s)
  combine (has "allow") (has "deny") (has "conditional")
    (rules.any fun r => screen day r == .unresolved)
    (active.any fun r => !["allow","deny","conditional"].contains r.effect)

theorem both_require_attention (c u r : Bool) :
    combine true true c u r = .conflictingAuthorities := by simp [combine]
#guard resolve 0 #[] == .insufficientInformation
theorem no_permission_from_uncertainty (a d c r : Bool) :
    combine a d c true r ≠ .permitted := by
  cases a <;> cases d <;> cases c <;> cases r <;> decide

/-- Comparable bounds in a common unit, for the same act, subject and period. -/
def incompatible (lower upper : Nat) : Bool := lower > upper

theorem contradiction (lo hi : Nat) (h : incompatible lo hi = true) :
    ¬ ∃ n : Nat, lo ≤ n ∧ n ≤ hi := by
  simp [incompatible] at h
  omega

/-- The 2025 ORS 90.323(1)–(2) notice, first-year and frequency tests only.
Calendar anniversaries and the rolling period must be evaluated by the caller. -/
def rentTiming (weekly firstYear earlierIncrease written : Bool) (days : Nat) : Check :=
  let ok := written && (if weekly then decide (7 ≤ days)
    else !firstYear && !earlierIncrease && decide (90 ≤ days))
  ⟨"ORS 90.323(1)-(2)", if ok then .conditionallyPermitted else .prohibited,
   "Timing only. Check the cap, exemptions, service, notice contents and local law."⟩

theorem annual_bar (prev written : Bool) (days : Nat) :
    (rentTiming false true prev written days).result = .prohibited := by
  simp [rentTiming]

/-- ORS 197A.425(1) and (2), 2025 edition. A positive classification is a
state minimum, subject to applicable local requirements. -/
def adu (city : Bool) (population : Nat) (insideGrowthBoundary detachedZone vacation : Bool) :
    Check :=
  let covered := insideGrowthBoundary && detachedZone &&
    (if city then decide (population > 2500) else decide (population > 15000))
  if !covered then
    ⟨"ORS 197A.425", .requiresLegalReview, "Outside this state minimum. Check local law."⟩
  else if vacation then
    ⟨"ORS 197A.425(2)", .requiresLegalReview, "Check vacation occupancy, parking and occupancy rules."⟩
  else
    ⟨"ORS 197A.425(1)", .conditionallyPermitted,
     "At least one ADU per detached single-unit dwelling, subject to reasonable siting and design."⟩

#guard (adu true 2500 true true false).result == .requiresLegalReview
#guard (adu true 2501 true true false).result == .conditionallyPermitted
#guard (adu false 15000 true true false).result == .requiresLegalReview
#guard (adu false 15001 true true true).result == .requiresLegalReview
#guard (rentTiming true true true true 7).result == .conditionallyPermitted
#guard (rentTiming false false false true 89).result == .prohibited
#guard (rentTiming false false false true 90).result == .conditionallyPermitted
/-- 42 USC 3615. Both predicates need independent legal support. This is
limited to the particular action and the conflicting portion of the local law. -/
def housingDisplacement (requiresOrPermits discriminatory : Option Bool) : Option Bool :=
  match requiresOrPermits, discriminatory with
  | some false, _ | _, some false => some false
  | some true, some true => some true
  | _, _ => none

theorem housing_scope (a b : Option Bool) :
    housingDisplacement a b = some true ↔ a = some true ∧ b = some true := by
  cases a <;> cases b <;> simp [housingDisplacement] <;>
    first | rfl | grind

/-- For rules with a common subject, act, units and controlling law.
The right endpoint is the first excluded day. -/
def overlaps (a b c d : Nat) : Bool := max a c < min b d

theorem overlap_witness (a b c d : Nat) :
    overlaps a b c d = true ↔ ∃ day, a ≤ day ∧ day < b ∧ c ≤ day ∧ day < d := by
  simp [overlaps]
  constructor
  · intro h
    exact ⟨max a c, by omega⟩
  · rintro ⟨day,h⟩
    omega

#guard !overlaps 1 10 10 20
#guard overlaps 1 11 10 20
end Oregon.Review
