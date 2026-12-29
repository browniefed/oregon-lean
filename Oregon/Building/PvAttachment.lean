import Oregon.Building.PvPath

/-! 2023 ORSC R324.4.1 prescriptive attachment comparisons. US customary
    basis as in BCD form 440-5952. One reviewed uniform clamp bay per record. -/
namespace Oregon.Building.PvAttachment
open Equipment
open Garage (Reading)

def closeSpacing := 609600
def ordinarySpacing := 1219200

/-- True means the higher spacing allowance is unavailable. An edge
    observation exactly at the boundary is reserved for interpretation. -/
def tight (snow wind edge : Reading) (exposure : String) : Option Bool := do
  guard (exposure == "B" || exposure == "C")
  let speed := if exposure == "B" then 120000 else 110000
  if snow.low > 36000 || wind.low > speed || edge.high < 914400 then return true
  if snow.high ≤ 36000 && wind.high ≤ speed && edge.low > 914400 then return false
  none

def direct (spacing : Reading) (trigger : Option Bool) : Finding :=
  match trigger with
  | some true => PvPath.maximum spacing closeSpacing
  | some false => PvPath.maximum spacing ordinarySpacing
  | none =>
    if spacing.high ≤ closeSpacing then .met "The layout satisfies even the closer attachment spacing."
    else if spacing.low > ordinarySpacing then .failed "The spacing exceeds even the ordinary attachment limit."
    else .review "Resolve edge distance, wind and snow evidence before selecting the attachment limit."

def clampRange (x : Reading) : Finding :=
  if x.low ≥ closeSpacing && x.high ≤ 1524000 then
    .met "The clamp interval is inside the allowed spacing range."
  else if x.high < closeSpacing || x.low > 1524000 then
    .failed "The clamp spacing falls outside the allowed interval."
  else .review "Resolve the clamp spacing uncertainty at the interval endpoint."

def clampArea (along across : Reading) : Finding :=
  if along.high * across.high ≤ 929030400000 then
    .met "The reviewed clamp bay meets the area limit."
  else if along.low * across.low > 929030400000 then
    .failed "The reviewed clamp bay exceeds the area limit."
  else .review "The clamp bay area overlaps the limit."

def uplift (along capacity : Reading) : Finding :=
  let lower := if along.low ≥ ordinarySpacing then 115000 else 75000
  let upper := if along.high ≥ ordinarySpacing then 115000 else 75000
  if capacity.low ≥ upper then .met "The clamp rating covers all plausible spacings."
  else if capacity.high < lower then .failed "The rating falls short at every plausible spacing."
  else .review "Resolve the spacing and rating uncertainty."

theorem area_sound (x y : Reading) (a b : Nat)
    (hx : x.low ≤ a ∧ a ≤ x.high) (hy : y.low ≤ b ∧ b ≤ y.high) :
    ((clampArea x y).value = some 1 → a * b ≤ 929030400000) ∧
    ((clampArea x y).value = some 0 → a * b > 929030400000) := by
  have h₁ := Nat.mul_le_mul hx.1 hy.1
  have h₂ := Nat.mul_le_mul hx.2 hy.2
  unfold clampArea
  repeat' split
  all_goals simp [Finding.value] <;> omega

theorem uplift_met (x y : Reading) (spacing capacity : Nat)
    (hs : spacing ≤ x.high) (hc : y.low ≤ capacity)
    (h : (uplift x y).value = some 1) :
    (if spacing ≥ ordinarySpacing then 115000 else 75000) ≤ capacity := by
  simp [uplift] at h
  repeat' split at h
  all_goals simp [Finding.value] at h
  all_goals split <;> omega

end Oregon.Building.PvAttachment
