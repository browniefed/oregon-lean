import Lean

/-! 2025 OMSC §§306.2–306.4. Length is the complete passage centerline.
The two dimensions for a longer passage must hold over the same clear volume. -/
namespace Oregon.Building.Access

def width (room si : Bool) : Nat :=
  if room then (if si then 914000 else 914400)
  else if si then 559000 else 558800

def height (room : Bool) : Nat := if room then 2032000 else 762000

inductive Length where
  | ordinary | extended | unlimited | review
  deriving DecidableEq, Repr

/-- In §306.4 exception 2, the two printed height values disagree.
Require both to be met, or both to be ruled out, before resolving that exception. -/
def lengthClass (attic si : Bool) (w h error : Nat) : Length :=
  let minWidth := width false si
  let lower := if attic && si then 1829000 else 1828800
  let upper := if attic then lower else 1929000
  if w + error < minWidth || h + error < lower then .ordinary
  else if minWidth + error ≤ w && upper + error ≤ h then
    if attic then .extended else .unlimited
  else .review

theorem unlimitedRequiresBoth (si : Bool) (w h error : Nat)
    (ok : lengthClass false si w h error = .unlimited) :
    width false si + error ≤ w ∧ 1929000 + error ≤ h := by
  simp [lengthClass] at ok
  split at ok
  · contradiction
  · split at ok
    · assumption
    · contradiction

theorem conflictingHeights (si : Bool) (w h : Nat)
    (hw : width false si ≤ w) (lo : 1828800 ≤ h) (hi : h < 1929000) :
    lengthClass false si w h 0 = .review := by
  simp [lengthClass, Nat.not_lt.mpr hw, Nat.not_lt.mpr lo, Nat.not_le.mpr hi]

theorem extendedRequiresClearance (si : Bool) (w h error : Nat)
    (ok : lengthClass true si w h error = .extended) :
    width false si + error ≤ w ∧ (if si then 1829000 else 1828800) + error ≤ h := by
  cases si <;> simp [lengthClass] at ok ⊢
  all_goals split at ok
  all_goals try contradiction
  all_goals split at ok <;> first | assumption | contradiction

inductive Lining where
  | required | outside | review
  deriving DecidableEq

def lining (si : Bool) (depth error : Nat) : Lining :=
  let trigger := if si then 305000 else 304800
  if trigger + error < depth then .required
  else if depth + error ≤ trigger then .outside
  else .review

theorem liningStrict (si : Bool) (d e : Nat) :
    lining si d e = .required ↔ (if si then 305000 else 304800) + e < d := by
  cases si <;> simp [lining]
  all_goals repeat' split
  all_goals simp_all

/-! OMSC §§306.1, 306.3, 306.4. Each pair is a single rectangle on a
verified level floor, starting at the relevant appliance face. -/
open Lean

structure Footprint where
  widthUm : Nat
  depthUm : Nat
  deriving FromJson, ToJson

def square : List Footprint → Nat
  | [] => 0
  | r :: rs => max (min r.widthUm r.depthUm) (square rs)

theorem fits_one_footprint (rs : List Footprint) (side : Nat) (hs : 0 < side) :
    side ≤ square rs ↔ ∃ r ∈ rs, side ≤ r.widthUm ∧ side ≤ r.depthUm := by
  induction rs with
  | nil => simp [square, Nat.not_le.mpr hs]
  | cons r rs ih =>
    simp [square, ← ih]
    omega

theorem no_footprint (rs : List Footprint) (side error : Nat)
    (fail : square rs + error < side) :
    ∀ r ∈ rs, r.widthUm + error < side ∨ r.depthUm + error < side := by
  intro r hr
  by_cases hw : r.widthUm + error < side
  · exact Or.inl hw
  right
  apply Classical.byContradiction
  intro hd
  have : side - error ≤ square rs :=
    (fits_one_footprint rs _ (by omega)).mpr ⟨r, hr, by omega, by omega⟩
  omega

/-! 2025 OMSC §§304.3, 304.6–7, 304.10. Gap and survey errors are in µm.
Manufacturer minimum is a documented clearance above the same floor datum. -/
structure Mounting where
  kind : Option String := none
  datumConfirmed : Option Bool := none
  gapUm : Option Nat := none
  gapErrorUm : Option Nat := none
  vaporResistantListing : Option Bool := none
  sourcesConfirmed : Option Bool := none
  impactException : Option Bool := none
  vehicleBelow : Option Bool := none
  doorsConfirmed : Option Bool := none
  doorHeightsUm : Option (List Nat) := none
  doorErrorUm : Option Nat := none
  manufacturerMinimumUm : Option Nat := none
  instructionsConfirmed : Option Bool := none
  supportConfirmed : Option Bool := none
  materialConfirmed : Option Bool := none
  deriving FromJson, ToJson

def garageBase (si : Bool) : Nat := if si then 2438000 else 2438400
def doorMargin (si : Bool) : Nat := if si then 305000 else 304800

def overhead (si : Bool) (manufacturer : Nat) (doors : List Nat) : Nat :=
  max (garageBase si) (max manufacturer (doors.max?.getD 0 + doorMargin si))

theorem overhead_bounds (si : Bool) (m h err : Nat) (ds : List Nat)
    (ok : overhead si m ds + err ≤ h) :
    garageBase si + err ≤ h ∧ m + err ≤ h ∧ ∀ d ∈ ds, d + doorMargin si + err ≤ h := by
  unfold overhead at ok
  refine ⟨by omega, by omega, ?_⟩
  intro d hd
  have bound : d ≤ ds.max?.getD 0 := by
    exact List.le_max?_getD_of_mem hd
  omega

end Oregon.Building.Access
