import Lean

/-! 2025 OMSC §304.11. One exposed edge and one hatch or service component
per survey. Distance exactly on the proximity boundary goes to review. -/
namespace Oregon.Building.Guard
open Lean

structure Survey where
  kind : Option String := none
  work : Option String := none
  anchorage : Option Bool := none
  exceptionRef : Option String := none
  edgeConfirmed : Option Bool := none
  distanceUm : Option Nat := none
  distanceErrorUm : Option Nat := none
  dropUm : Option Nat := none
  dropErrorUm : Option Nat := none
  present : Option Bool := none
  guardConfirmed : Option Bool := none
  heightUm : Option Nat := none
  endsUm : Option (List Nat) := none
  openingsUm : Option (List Nat) := none
  errorUm : Option Nat := none
  deriving FromJson, ToJson

inductive Trigger where
  | applies | outside | review
  deriving DecidableEq

def proximity := 3048000
def dropLimit := 762000

def trigger (distance de drop e : Nat) : Trigger :=
  if proximity + de < distance || drop + e ≤ dropLimit then .outside
  else if distance + de < proximity && dropLimit + e < drop then .applies
  else .review

theorem applies_iff (x dx z dz : Nat) :
    trigger x dx z dz = .applies ↔ x + dx < proximity ∧ dropLimit + dz < z := by
  simp only [trigger]
  repeat' split
  all_goals simp_all <;> omega

theorem outside_iff (x dx z dz : Nat) :
    trigger x dx z dz = .outside ↔ proximity + dx < x ∨ z + dz ≤ dropLimit := by
  simp only [trigger]
  repeat' split
  all_goals simp_all <;> omega

def sphere (si : Bool) : Nat := if si then 533000 else 533400

/-- Encode the strict comparison in whole micrometres. -/
theorem sphere_strict (si : Bool) (gap err : Nat) :
    gap + err ≤ sphere si - 1 ↔ gap + err < sphere si := by
  cases si <;> simp [sphere] <;> omega

theorem excludes_sphere (si : Bool) (gs : List Nat) (largest err : Nat)
    (hm : gs.max? = some largest) (ok : largest + err ≤ sphere si - 1) :
    ∀ g ∈ gs, g + err < sphere si := by
  intro g hg
  have h : g ≤ gs.max?.getD 0 := List.le_max?_getD_of_mem hg
  rw [hm] at h
  exact (sphere_strict si g err).mp (Nat.le_trans (Nat.add_le_add_right h _) ok)

end Oregon.Building.Guard
