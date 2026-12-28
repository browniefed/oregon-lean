import Lean

/-! Electrical passage surveys. A candidate describes one continuous, floor-based
rectangle available along a straight route. Never combine separate maxima. -/
namespace Oregon.Building.Passage
open Lean

structure Rectangle where
  widthUm : Nat
  heightUm : Nat
  deriving FromJson, ToJson

def width (si : Bool) := if si then 610000 else 609600
def height (si : Bool) := if si then 2000000 else 1981200

def fits (si : Bool) (err : Nat) (r : Rectangle) : Bool :=
  width si + err ≤ r.widthUm && height si + err ≤ r.heightUm

def possible (si : Bool) (err : Nat) (r : Rectangle) : Bool :=
  width si ≤ r.widthUm + err && height si ≤ r.heightUm + err

def count (test : Rectangle → Bool) (routes : List (List Rectangle)) : Nat :=
  (routes.filter (·.any test)).length

theorem common_strip (si : Bool) (err : Nat) (route : List Rectangle)
    (ok : route.any (fits si err)) :
    ∃ r ∈ route, width si + err ≤ r.widthUm ∧ height si + err ≤ r.heightUm := by
  simpa [List.any_eq_true, fits] using ok

theorem all_routes (si : Bool) (err : Nat) (routes : List (List Rectangle))
    (ok : routes.length ≤ count (fits si err) routes) :
    ∀ route ∈ routes, ∃ r ∈ route, width si + err ≤ r.widthUm ∧ height si + err ≤ r.heightUm := by
  intro route hr
  apply common_strip
  have eq := Nat.le_antisymm (List.length_filter_le (fun r : List Rectangle => r.any (fits si err)) routes) ok
  exact List.length_filter_eq_length_iff.mp eq route hr

inductive Size where
  | large | outside | review
  deriving DecidableEq

def largeEquipment (si : Bool) (amps w e : Nat) : Size :=
  let cutoff := if si then 1800000 else 1828800
  if amps < 1200 || w + e ≤ cutoff then .outside
  else if cutoff + e < w then .large else .review

theorem large_strict (si : Bool) (amps w e : Nat) :
    largeEquipment si amps w e = .large ↔
      1200 ≤ amps ∧ (if si then 1800000 else 1828800) + e < w := by
  cases si <;> simp [largeEquipment]
  all_goals repeat' split
  all_goals simp_all <;> omega

end Oregon.Building.Passage
