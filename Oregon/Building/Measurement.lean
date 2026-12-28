import Oregon.Building.Garage

/-! Closed intervals for measured quantities shared by the building checks. -/
namespace Oregon.Building.Measurement
open Lean Equipment
open Garage (Reading)

structure Range where
  reading : Reading
  unit : String
  minimum : Nat
  maximum : Option Nat
  deriving ToJson

def Range.decideReading (x : Range) : Finding :=
  if x.reading.high < x.minimum || x.maximum.any (· < x.reading.low) then
    .failed "The entire measured interval lies outside the permitted range."
  else if x.minimum ≤ x.reading.low && x.maximum.all (x.reading.high ≤ ·) then
    .met "The entire measured interval meets the selected limit."
  else .review "Resolve the measurement uncertainty at the limit."

theorem interval_sound (x : Range) (reason : String) (h : x.decideReading = .met reason)
    (n : Nat) (hl : x.reading.low ≤ n) (hh : n ≤ x.reading.high) :
    x.minimum ≤ n ∧ ∀ upper, x.maximum = some upper → n ≤ upper := by
  unfold Range.decideReading at h
  split at h
  · contradiction
  split at h
  · rename_i cond
    simp only [Bool.and_eq_true, decide_eq_true_eq] at cond
    refine ⟨Nat.le_trans cond.1 hl, ?_⟩
    intro upper hu
    have bound := cond.2
    simp [hu] at bound
    exact Nat.le_trans hh bound
  · contradiction

end Oregon.Building.Measurement
