import Oregon.Building.Garage

/-! R324.6.8.1. Classify the fraction of the common attic roof projection
    covered by one rectangular array, including bounded dimensional errors. -/
namespace Oregon.Building.PvShare
open Garage (Reading)

def quarter (a b x y : Reading) : Option Bool := do
  guard (a.low > 0 && b.low > 0 && x.low > 0 && y.low > 0)
  guard (a.value ≤ x.value && b.value ≤ y.value)
  if 4 * a.high * b.high ≤ x.low * y.low then return true
  if 4 * a.low * b.low > x.high * y.high then return false
  none

theorem sound (a b x y : Reading) (w d u v : Nat)
    (ha : a.low ≤ w ∧ w ≤ a.high) (hb : b.low ≤ d ∧ d ≤ b.high)
    (hx : x.low ≤ u ∧ u ≤ x.high) (hy : y.low ≤ v ∧ v ≤ y.high) :
    (quarter a b x y = some true → 4 * w * d ≤ u * v) ∧
    (quarter a b x y = some false → 4 * w * d > u * v) := by
  have h₁ := Nat.mul_le_mul (Nat.mul_le_mul_left 4 ha.2) hb.2
  have h₂ := Nat.mul_le_mul (Nat.mul_le_mul_left 4 ha.1) hb.1
  have h₃ := Nat.mul_le_mul hx.1 hy.1
  have h₄ := Nat.mul_le_mul hx.2 hy.2
  simp [quarter, guard, failure, Alternative.failure]
  repeat' split
  all_goals simp_all <;> omega

end Oregon.Building.PvShare
