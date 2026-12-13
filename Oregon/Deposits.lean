import States.OR.Code.T90.S0

/-!
ORS 90.300(12)–(15), 2025 edition. Day numbers are on a common calendar.
The caller establishes which regime applies and when a legal event happened.
This module calculates the final day. It does not decide whether a claim,
delivery method, accounting, waiver or disposition was legally sufficient.
-/
namespace Oregon.Deposits

inductive Trigger where
  | ordinary (termination possession : Option Nat)
  /-- Only for a qualifying abandoned tenant-owned manufactured dwelling or floating home. -/
  | abandoned (waiver removal disposition sale : Option Nat)
  deriving Repr, DecidableEq

def earliest : Option Nat → Option Nat → Option Nat
  | none, d | d, none => d
  | some a, some b => some (min a b)

def start : Trigger → Option Nat
  | .ordinary (some t) (some p) => some (max t p)
  | .ordinary _ _ => none
  | .abandoned a b c d => earliest (earliest a b) (earliest c d)

/-- Shared outside deadline for a required accounting and return of an unclaimed balance.
An unknown trigger gives no calculated date. -/
def deadline (events : Trigger) : Option Nat := (start events).map (· + 31)

theorem ordinary_deadline (t p : Nat) :
    deadline (.ordinary (some t) (some p)) = some (max t p + 31) := rfl

theorem both_events_required (t p : Option Nat) :
    deadline (.ordinary t p) = none ↔ t = none ∨ p = none := by
  cases t <;> cases p <;> simp [deadline, start]

theorem abandonment_deadline (a b c d : Nat) :
    deadline (.abandoned (some a) (some b) (some c) (some d)) =
      some (min (min a b) (min c d) + 31) := rfl

theorem ordinary_cutoff (t p day : Nat) :
    day ≤ max t p + 31 ↔ day ≤ t + 31 ∨ day ≤ p + 31 := by omega

theorem cited_paths :
    ["12", "13", "14", "15/a", "15/b", "15/c", "15/d"].all
      States.OR.Code.T90.«s90.300».has = true := by decide

end Oregon.Deposits
