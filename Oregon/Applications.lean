import Oregon.Review

/-!
Limited screens for the 2025 printed edition. The caller establishes coverage,
dates, service, evidence and applicable exceptions. These functions do not decide
the right to evict, whether a fee is owed, or whether a permit must be granted.
Sources: https://www.oregonlegislature.gov/bills_laws/ors/ors090.html
and https://www.oregonlegislature.gov/bills_laws/ors/ors227.html
-/
namespace Oregon.Applications
open Lean Review

/-- ORS 90.260(2)(c). Count only eligible days from day five through the
current period while rent itself remains delinquent. -/
def blocks (days : Nat) := (days + 4) / 5

theorem block_bounds (days : Nat) :
    days ≤ blocks days * 5 ∧ blocks days * 5 < days + 5 := by
  unfold blocks
  omega

structure Fee where
  covered : Option Bool
  unpaidThroughDayFour : Option Bool
  agreementComplete : Option Bool
  method : String
  proposedCents : Nat
  marketFlatCents : Option Nat
  periodicRentCents : Option Nat
  eligibleDays : Nat
  alreadyChargedFlat : Bool
  deriving FromJson

/-- A daily proposal is the per-day amount. A periodic proposal is the
cumulative amount for the eligible days. Compare cents before division. -/
def ceiling (p : Fee) : Option Nat :=
  match p.method with
  | "flat" => if p.alreadyChargedFlat then some 0 else p.marketFlatCents
  | "daily" => p.marketFlatCents.map (fun cents => cents * 6 / 100)
  | "fiveDay" => p.periodicRentCents.map (fun cents => cents * 5 * blocks p.eligibleDays / 100)
  | _ => none

def fee (p : Fee) : Check :=
  let key := "ORS 90.260(1)-(2)"
  if p.covered != some true then
    ⟨key, .requiresLegalReview, "Confirm coverage and the applicable weekly or monthly period."⟩
  else if p.proposedCents == 0 || p.eligibleDays > 27 then
    ⟨key, .requiresLegalReview, "Supply a positive charge and eligible days within one period."⟩
  else if p.unpaidThroughDayFour == some false || p.agreementComplete == some false ||
      p.eligibleDays == 0 then
    ⟨key, .prohibited, "Timing or written agreement prerequisites failed."⟩
  else if p.unpaidThroughDayFour == none || p.agreementComplete == none then
    ⟨key, .insufficientInformation, "Confirm delinquency and the required written terms."⟩
  else match ceiling p with
  | none => ⟨key, .insufficientInformation, "Check the charge method and applicable rent or market amount."⟩
  | some n => ⟨key, if p.proposedCents ≤ n then .conditionallyPermitted else .prohibited,
      s!"Screened maximum {n} cents for this method. Check the contractual amount and due date separately."⟩

theorem daily_bound (custom : Nat) : (custom * 6 / 100) * 100 ≤ custom * 6 := by omega

structure Notice where
  covered : Option Bool
  weekly : Option Bool
  rentalDay : Nat
  noticePeriod : Nat
  unit : String
  writtenWithRequiredContents : Option Bool
  unpaidRent : Option Bool
  assistanceNotice : Option Bool
  deriving FromJson

/-- The first day rent is due counts as day one. Preserve statutory units. -/
def noticeTime (weekly : Bool) (day duration : Nat) : Bool :=
  if weekly then decide (day ≥ 5 ∧ duration ≥ 72)
  else decide ((day ≥ 8 ∧ duration ≥ 10) ∨ (day ≥ 5 ∧ duration ≥ 13))

theorem early_notice (weekly : Bool) (day duration : Nat) (h : day < 5) :
    noticeTime weekly day duration = false := by
  cases weekly <;> simp [noticeTime] <;> omega

def notice (p : Notice) : Check :=
  let key := "ORS 90.260(6), 90.394(1)-(3), 90.395(2)"
  if p.covered != some true then
    ⟨key, .requiresLegalReview, "Confirm the relevant edition and coverage of these provisions."⟩
  else if p.unpaidRent == some false then
    ⟨key, .prohibited, "This screen requires unpaid rent. A late charge alone is insufficient."⟩
  else if p.writtenWithRequiredContents == some false || p.assistanceNotice == some false then
    ⟨key, .prohibited, "A required notice or required contents are missing."⟩
  else if p.weekly == none || p.unpaidRent == none ||
      p.writtenWithRequiredContents == none || p.assistanceNotice == none then
    ⟨key, .insufficientInformation, "Supply tenancy, unpaid rent and notice facts."⟩
  else
    let weekly := p.weekly == some true
    if p.rentalDay == 0 || p.unit != (if weekly then "hours" else "days") then
      ⟨key, .requiresLegalReview, "Use a one-based rental day and the correct statutory unit."⟩
    else
      ⟨key, if noticeTime weekly p.rentalDay p.noticePeriod then .conditionallyPermitted else .prohibited,
        "Timing and stated contents only. Check delivery, added service time, cure, payment and defenses."⟩

structure Permit where
  ordinaryCityClockConfirmed : Option Bool
  expeditedDivision : Option Bool
  qualifyingAffordable : Option Bool
  approvedExtensionDays : Option Nat
  elapsedDays : Nat
  deriving FromJson

/-- ORS 227.178(1). Explicitly exclude special clocks before use. -/
def shortest (expedited affordable : Bool) : Nat :=
  if expedited then 63 else if affordable then 100 else 120

theorem expedited_controls (affordable : Bool) : shortest true affordable = 63 := by
  simp [shortest]

theorem base_bound (e a : Bool) : shortest e a ≤ 120 := by
  cases e <;> cases a <;> decide

def permit (p : Permit) : Json :=
  let key := "ORS 227.178(1), (5)"
  let unknown := fun (msg : String) => Json.mkObj
    [("citation", toJson key), ("days", .null), ("status", toJson msg)]
  if p.ordinaryCityClockConfirmed != some true then unknown "check_scope_or_special_clock"
  else if p.expeditedDivision == none ||
      (p.expeditedDivision == some false && p.qualifyingAffordable == none) ||
      p.approvedExtensionDays == none then unknown "missing_facts"
  else if p.approvedExtensionDays.getD 0 > 245 then unknown "review_extension_or_mediation"
  else
    let base := shortest (p.expeditedDivision == some true) (p.qualifyingAffordable == some true)
    let total := base + p.approvedExtensionDays.getD 0
    Json.mkObj [("citation", toJson key), ("baseDays", toJson base), ("days", toJson total),
      ("status", toJson (if p.elapsedDays > total then "past_window"
                          else if p.elapsedDays == total then "last_day" else "within_window"))]

#guard blocks 0 == 0 && blocks 5 == 1 && blocks 6 == 2
#guard !noticeTime true 5 71 && noticeTime true 5 72
#guard !noticeTime false 7 10 && noticeTime false 8 10
#guard !noticeTime false 5 12 && noticeTime false 5 13
#guard shortest false true == 100 && shortest true true == 63

end Oregon.Applications
