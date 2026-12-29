import Oregon.Building.Garage

/-! 2023 ORSC M1804.3.2.1 items 2 and 3, Oregon BCD marked summary p. 175.
    All areas use mm². The caller verifies scope, appliance count and the
    inventory of connectors entering the chimney. -/
namespace Oregon.Building.ChimneyArea
open Lean Equipment
open Garage (Reading)

def largest (areas : List Nat) := areas.foldr max 0

/-- Count the largest connector twice and every other connector once.
    Keeping twice the minimum preserves half-square-millimetre thresholds. -/
def twiceMinimum (areas : List Nat) := areas.sum + largest areas

private def valid (passage : Reading) (connectors : List Reading) : Bool :=
  passage.low > 0 && !connectors.isEmpty && connectors.all (·.low > 0)

private def checkArea (upper : Bool) (passage : Reading) (lo hi : List Nat) : Finding :=
  if upper then
    if passage.high ≤ 4 * lo.sum then
      .met "The effective chimney area stays within four times the combined connector area."
    else if 4 * hi.sum < passage.low then
      .failed "The effective chimney area exceeds four times the combined connector area."
    else .review "Resolve the area uncertainty at the chimney maximum."
  else
    if twiceMinimum hi ≤ 2 * passage.low then
      .met "The effective chimney area meets the minimum throughout the measured intervals."
    else if 2 * passage.high < twiceMinimum lo then
      .failed "The effective chimney area falls short even at the most favorable endpoints."
    else .review "Resolve the area uncertainty at the chimney minimum."

def evaluate (upper : Bool) (passage : Reading) (connectors : List Reading) : Option Finding :=
  if valid passage connectors then
    some (checkArea upper passage (connectors.map Reading.low) (connectors.map Reading.high))
  else none

def metrics (upper : Bool) (passage : Reading) (connectors : List Reading) : Json := Id.run do
  unless valid passage connectors do return Json.mkObj []
  let lo := connectors.map Reading.low
  let hi := connectors.map Reading.high
  let inputs := [("passageAreaMm2", toJson passage), ("connectorAreasMm2", toJson connectors),
    ("connectorSumLowMm2", toJson lo.sum), ("connectorSumHighMm2", toJson hi.sum)]
  return Json.mkObj (inputs ++ if upper then
    [("maximumLowMm2", toJson (4 * lo.sum)), ("maximumHighMm2", toJson (4 * hi.sum))]
  else
    [("largestLowMm2", toJson (largest lo)), ("largestHighMm2", toJson (largest hi)),
     ("minimumLowMm2Numerator", toJson (twiceMinimum lo)),
     ("minimumHighMm2Numerator", toJson (twiceMinimum hi)), ("minimumMm2Denominator", toJson 2)])

theorem guards (upper : Bool) (passage : Reading) (connectors : List Reading) :
    (evaluate upper passage connectors).isSome = true ↔
      0 < passage.low ∧ connectors ≠ [] ∧ ∀ c ∈ connectors, 0 < c.low := by
  simp [evaluate, valid, and_assoc]

/-- Each connector has exactly one actual area in its own interval. -/
inductive Within : List Reading → List Nat → Prop where
  | nil : Within [] []
  | cons {x : Reading} {a : Nat} {xs : List Reading} {as : List Nat} :
      x.low ≤ a ∧ a ≤ x.high → Within xs as → Within (x :: xs) (a :: as)

/-- The largest connector can differ at the two endpoints. Both aggregates
    are bounded using the same list of actual areas. -/
theorem aggregate_bounds {xs : List Reading} {areas : List Nat} (h : Within xs areas) :
    (xs.map Reading.low).sum ≤ areas.sum ∧ areas.sum ≤ (xs.map Reading.high).sum ∧
    largest (xs.map Reading.low) ≤ largest areas ∧ largest areas ≤ largest (xs.map Reading.high) := by
  induction h with
  | nil => simp
  | cons hx _ ih =>
    simp only [List.map_cons, List.sum_cons, largest, List.foldr_cons] at ih ⊢
    omega

theorem upper_sound (passage : Reading) (xs : List Reading) (p : Nat) (areas : List Nat)
    (hp : passage.low ≤ p ∧ p ≤ passage.high) (h : Within xs areas) :
    ((evaluate true passage xs).bind Finding.value = some 1 → p ≤ 4 * areas.sum) ∧
    ((evaluate true passage xs).bind Finding.value = some 0 → 4 * areas.sum < p) := by
  have bounds := aggregate_bounds h
  simp only [evaluate, checkArea, ↓reduceIte]
  repeat' split
  all_goals simp [Finding.value] <;> omega

theorem lower_sound (passage : Reading) (xs : List Reading) (p : Nat) (areas : List Nat)
    (hp : passage.low ≤ p ∧ p ≤ passage.high) (h : Within xs areas) :
    ((evaluate false passage xs).bind Finding.value = some 1 → areas.sum + largest areas ≤ 2 * p) ∧
    ((evaluate false passage xs).bind Finding.value = some 0 → 2 * p < areas.sum + largest areas) := by
  have bounds := aggregate_bounds h
  simp only [evaluate, checkArea, Bool.false_eq_true, ↓reduceIte]
  repeat' split
  all_goals simp_all [Finding.value, twiceMinimum] <;> omega

section Tests

private def tag : Option Finding → String
  | some (.met _) => "met" | some (.failed _) => "failed"
  | some (.review _) => "review" | some (.outside _) => "outside" | none => "missing"

#guard [true, false].all fun upper =>
  tag (evaluate upper ⟨10,0⟩ []) == "missing" &&
  tag (evaluate upper ⟨10,10⟩ [⟨1,0⟩]) == "missing" &&
  tag (evaluate upper ⟨10,0⟩ [⟨1,0⟩, ⟨2,3⟩]) == "missing"

-- The maximum ranges from 80 to 120 mm² and the minimum from 16 to 23 mm².
private def crossing : List Reading := [⟨12,4⟩, ⟨13,1⟩]

#guard tag (evaluate true ⟨79,1⟩ crossing) == "met"
#guard tag (evaluate true ⟨121,1⟩ crossing) == "review"
#guard tag (evaluate true ⟨122,1⟩ crossing) == "failed"
#guard tag (evaluate false ⟨24,1⟩ crossing) == "met"
#guard tag (evaluate false ⟨22,0⟩ crossing) == "review"
#guard tag (evaluate false ⟨15,1⟩ crossing) == "review"
#guard tag (evaluate false ⟨14,1⟩ crossing) == "failed"

-- Appliance multiplicity is verified separately from connector count.
#guard tag (evaluate true ⟨40,0⟩ [⟨10,0⟩]) == "met"
#guard tag (evaluate false ⟨10,0⟩ [⟨10,0⟩]) == "met"

-- A tie counts only one largest connector at full weight.
#guard tag (evaluate false ⟨15,0⟩ [⟨10,0⟩, ⟨10,0⟩]) == "met"
#guard tag (evaluate false ⟨15,0⟩ [⟨10,0⟩, ⟨10,0⟩, ⟨1,0⟩]) == "failed"
#guard tag (evaluate false ⟨16,0⟩ [⟨10,0⟩, ⟨10,0⟩, ⟨1,0⟩]) == "met"

end Tests

end Oregon.Building.ChimneyArea
