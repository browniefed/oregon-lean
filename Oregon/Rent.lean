import Oregon.Review

/-!
2025 ORS 90.323 and 90.324. The caller establishes statutory coverage,
calendar dates and all other applicability facts. See the Oregon DAS publication
https://www.oregon.gov/das/OEA/Pages/Rent-Stabilization.aspx .
-/
namespace Oregon.Rent
open Oregon.Review Lean

/-- Hundredths of a percent. Negative CPI observations remain signed. -/
def formula (largeFacility : Bool) (cpiBasisPoints : Int) : Int :=
  if largeFacility then 600 else min 1000 (700 + cpiBasisPoints)

theorem ceiling (large : Bool) (cpi : Int) : formula large cpi ≤ 1000 := by
  unfold formula
  split <;> omega

/-- ORS 90.324(1). Use a space count only for tenancies covered by 90.600(1). -/
def published (year : Nat) (facilitySpaces : Option Nat) : Option Nat :=
  if year != 2026 && year != 2027 || facilitySpaces == some 0 then none
  else if facilitySpaces.any (· > 30) then some 600
  else if year == 2026 then some 950 else some 1000

def within (oldRent newRent basisPoints : Nat) : Bool :=
  10000 * newRent ≤ (10000 + basisPoints) * oldRent

theorem cap_monotone (base lower upper cap : Nat) (h : lower ≤ upper)
    (ok : within base upper cap = true) : within base lower cap = true := by
  simp [within] at *
  omega

/-- A continuing, non-weekly tenancy governed by 90.323(2)(d).
Age is measured from the first occupancy certificate to the notice date. -/
structure Increase where
  year : Nat
  oldCents : Nat
  newCents : Nat
  coveredBy323_2 : Option Bool
  certificateUnder15Years : Option Bool
  regulatedAffordable : Option Bool
  tenantShareUnchangedOrLower : Option Bool
  requiredByProgramOrIncome : Option Bool
  deriving FromJson, ToJson

def exempt (p : Increase) : Option Bool :=
  if p.certificateUnder15Years == some true then some true
  else if p.regulatedAffordable == some true &&
      (p.tenantShareUnchangedOrLower == some true || p.requiredByProgramOrIncome == some true)
    then some true
  else if p.certificateUnder15Years == some false &&
      (p.regulatedAffordable == some false ||
        (p.tenantShareUnchangedOrLower == some false && p.requiredByProgramOrIncome == some false))
    then some false
  else none

def check (p : Increase) : Check :=
  let key := "ORS 90.323(2)(d), (5) and 90.324"
  if p.coveredBy323_2 != some true || p.oldCents == 0 || p.newCents ≤ p.oldCents then
    ⟨key, .requiresLegalReview, "Establish continuing nonweekly tenancy coverage and an increase."⟩
  else match published p.year none with
  | none => ⟨key, .insufficientInformation, "No published rate in this snapshot for that year."⟩
  | some pct =>
    if within p.oldCents p.newCents pct then
      ⟨key, .conditionallyPermitted, "Within the published percentage. Check timing, notice contents and local law."⟩
    else match exempt p with
      | some false => ⟨key, .prohibited, "Exceeds percentage with no subsection (5) exemption."⟩
      | some true => ⟨key, .requiresLegalReview, "Review exemption evidence and required notice disclosures."⟩
      | none => ⟨key, .insufficientInformation, "Exemption facts are incomplete."⟩

#guard published 2026 (some 30) == some 950
#guard published 2026 (some 31) == some 600
#guard published 2027 none == some 1000
#guard published 2028 none == none
#guard within 100000 109500 950
#guard !within 100000 109501 950
end Oregon.Rent
