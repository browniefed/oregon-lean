/-!
# Portland, Oregon — rent-increase relocation assistance

PCC §30.01.085 C and G, https://www.portland.gov/code/30/01/085

This branch assumes an otherwise covered, nonexempt tenancy, no prior retained
payment for this tenancy and unit, and a rent increase notice. It does not
assess whether the increase itself is lawful or decide any termination case.
-/

namespace Portland.Title30.Relocation

/-- Rent only. The caller has established the correct rolling 12-month baseline. -/
structure Increase where
  baseCents : Nat
  newCents : Nat
  positive : 0 < baseCents := by decide

/-- Avoid rounding. The new rent must reach 110% of the starting rent. -/
def reachesThreshold (r : Increase) : Bool :=
  decide (11 * r.baseCents ≤ 10 * r.newCents)

/-- Calendar days from the tenant's receipt of the increase notice to the
tenant providing a written request. None means no written request so far. -/
def triggersPayment (r : Increase) (writtenRequestDay : Option Nat) : Bool :=
  reachesThreshold r && writtenRequestDay.any (fun day => decide (day ≤ 45))

/-- Separate clock, measured from landlord receipt of the written request.
Use only for a payment that was triggered and actually made. -/
def paymentOnTime (daysSinceReceipt : Nat) : Bool :=
  decide (daysSinceReceipt ≤ 31)

/-- A lease for a single bedroom in a shared unit falls in the SRO category
under G. A lease for an entire one-bedroom unit has its own amount. -/
inductive UnitKind where
  | studioOrSRO | singleRoomLease | oneBedroom | twoBedrooms | threeOrMore
  deriving Repr, DecidableEq

/-- Gross schedule in dollars per dwelling unit for this branch of C. -/
def amountDollars : UnitKind → Nat
  | .studioOrSRO | .singleRoomLease => 2900
  | .oneBedroom => 3300
  | .twoBedrooms => 4200
  | .threeOrMore => 4500

def scheduledPayment (r : Increase) (writtenRequestDay : Option Nat)
    (unit : UnitKind) : Option Nat :=
  if triggersPayment r writtenRequestDay then some (amountDollars unit) else none

/-- A strict reading of the percentage loses exactly the equality case.
The right side compares the actual increase to one tenth of the base. -/
theorem strict_misses_iff (r : Increase) :
    (reachesThreshold r = true ∧ ¬ (11 * r.baseCents < 10 * r.newCents)) ↔
      10 * (r.newCents - r.baseCents) = r.baseCents := by
  have := r.positive
  simp only [reachesThreshold, decide_eq_true_eq]
  omega

/-- A 45-day payment window would incorrectly accept days 32 through 45. -/
theorem payment_window_difference (day : Nat) :
    (day ≤ 45 ∧ paymentOnTime day = false) ↔ 32 ≤ day ∧ day ≤ 45 := by
  simp [paymentOnTime]
  omega

/-- A payment is scheduled exactly when both the rent and request tests pass. -/
theorem scheduled_iff (r : Increase) (req : Option Nat) (unit : UnitKind) :
    scheduledPayment r req unit = some (amountDollars unit) ↔
      11 * r.baseCents ≤ 10 * r.newCents ∧ ∃ day, req = some day ∧ day ≤ 45 := by
  cases req <;> simp [scheduledPayment, triggersPayment, reachesThreshold]

end Portland.Title30.Relocation
