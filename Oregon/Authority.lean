import Oregon.Review

/-! Limited issue screens based on caller-established legal facts. -/
namespace Oregon.Authority
open Lean Oregon.Review

structure RentControl where
  localDwellingRentControl : Option Bool
  lowIncomeContract : Option Bool
  qualifyingConversion : Option Bool
  disasterLoss : Option Bool
  temporary : Option Bool
  supplyRestored : Option Bool
  deriving FromJson, ToJson

/-- 2025 ORS 91.225(2)–(7). Inputs include the full statutory conditions.
Do not apply the test to an unclassified housing regulation. -/
def rentControl (p : RentControl) : Check :=
  let key := "ORS 91.225(2)-(7)"
  if p.localDwellingRentControl != some true then
    ⟨key, .requiresLegalReview, "Classify the enactment and the terms under ORS 90.100."⟩
  else if p.lowIncomeContract == some true || p.qualifyingConversion == some true then
    ⟨key, .requiresLegalReview, "Review the contractual or condominium-conversion exception."⟩
  else if p.lowIncomeContract.isNone || p.qualifyingConversion.isNone then
    ⟨key, .insufficientInformation, "Check subsections (3) and (4)."⟩
  else if p.disasterLoss == some false || p.temporary == some false ||
      p.supplyRestored == some true then
    ⟨key, .prohibited, "State restriction applies to the described local rent control."⟩
  else if p.disasterLoss == some true && p.temporary == some true &&
      p.supplyRestored == some false then
    ⟨key, .conditionallyPermitted, "Temporary disaster exception only. Remove upon substantial restoration."⟩
  else ⟨key, .insufficientInformation, "Check loss, duration and restoration."⟩

theorem restoration_ends_disaster_exception (loss temporary : Option Bool) :
    (rentControl ⟨some true, some false, some false, loss, temporary, some true⟩).result =
      .prohibited := by simp [rentControl]

/-- Preconditions of a pending proposal, a superseded version or a protected prior use
must be established separately. No effectiveness is inferred from introduction. -/
structure Version where
  rule : Rule
  enacted : Option Bool
  grandfathered : Option Bool
  reliesOn : Array String
  deriving FromJson, ToJson

def assessed (v : Version) : Rule :=
  if v.enacted == some false || v.grandfathered == some true then
    {v.rule with applies := some false}
  else if v.enacted.isNone || v.grandfathered.isNone ||
      v.reliesOn.any (fun s => s.trimAscii.isEmpty || s == v.rule.citation) then
    {v.rule with precedenceChecked := false}
  else v.rule

def asOf (day : Nat) (versions : Array Version) : Outcome :=
  resolve day (versions.map assessed)

/-- The 2025 Act's approval and emergency commencement are distinct events.
Covers the statutory amendment only. Rates are a separate annual determination. -/
def facilityAmendment (date : Nat) : Check :=
  let key := "Or Laws 2025 c.387 §§1,5"
  if date < 20250901 then
    ⟨key, .requiresLegalReview, "This amendment had not yet taken effect. Look up the earlier version."⟩
  else ⟨key, .requiresLegalReview,
    "Emergency commencement reached. Review later acts, the applicable rate year and ORS 90.600 coverage."⟩

structure Window where
  citation : String
  earliest : Nat
  latest : Nat
  deriving FromJson, ToJson

/-- Inclusive numeric or filing windows in the same unit with a common origin. -/
def disjoint (a b : Window) : Bool :=
  incompatible (max a.earliest b.earliest) (min a.latest b.latest)

theorem no_common_value (a b : Window) (h : disjoint a b = true) :
    ¬ ∃ n : Nat, a.earliest ≤ n ∧ n ≤ a.latest ∧ b.earliest ≤ n ∧ n ≤ b.latest := by
  simp [disjoint, incompatible] at h
  omega

#guard !(disjoint ⟨"A",1,7⟩ ⟨"B",7,14⟩)
#guard disjoint ⟨"A",1,7⟩ ⟨"B",8,14⟩
/-- Documented external conditions for the single act. The caller establishes
the scope of the referenced source and whether the relationship is satisfied. -/
structure Link where
  relation : String
  citation : String
  satisfied : Option Bool
  deriving FromJson, ToJson

def supported (link : Link) : Bool :=
  ["delegation","incorporation","interpretation","definition","transition"].contains link.relation &&
    !link.citation.trimAscii.isEmpty && link.satisfied == some true

def dependent (day : Nat) (v : Version) (links : Array Link) : Outcome :=
  if screen day (assessed v) == .exclude then .insufficientInformation
  else if links.isEmpty || !(links.all supported) ||
          !(v.reliesOn.all fun cite => links.any (·.citation == cite)) then .requiresLegalReview
  else asOf day #[v]

theorem unchecked_link (day : Nat) (v : Version) (links : Array Link)
    (h : links.all supported = false) : dependent day v links ≠ .permitted := by
  simp [dependent, h]
  split <;> decide

/-- Prove the exact numeric instance before reporting incompatible constraints. -/
def certify (a b : Window) : Option (PLift (¬ ∃ n : Nat,
    a.earliest ≤ n ∧ n ≤ a.latest ∧ b.earliest ≤ n ∧ n ≤ b.latest)) :=
  if h : disjoint a b = true then some ⟨no_common_value a b h⟩ else none
end Oregon.Authority
