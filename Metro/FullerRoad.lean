import Lean

/-! A limited screen of Clackamas County ZDO 1005.09(F)(2).
Source: https://www.clackamas.us/planning/zdo1005
The caller verifies the edition and geography. Map 1005-1 is required to
exclude Sectors 1 and 2, which have separate rules under (F)(3). -/

namespace Metro.FullerRoad
open Lean

structure Facts where
  applicableEditionAndLocation : Option Bool
  sectorOneOrTwo : Option Bool
  curbToCurbInches : Option Nat
  crossSection : Option String
  nearestIntersectionInches : Option Nat
  alignmentSatisfiedOrInfeasible : Option Bool
  deriving FromJson

def trigger (length : Nat) : Bool := decide (length > 450 * 12)

def spacing (distance : Nat) : Bool := decide (distance ≥ 100 * 12)

theorem trigger_boundary : trigger 5400 = false ∧ trigger 5401 = true := by decide
theorem spacing_boundary : spacing 1199 = false ∧ spacing 1200 = true := by decide

def requirement (f : Facts) : Option Bool := do
  guard (f.applicableEditionAndLocation == some true && f.sectorOneOrTwo == some false)
  let n ← f.curbToCurbInches
  guard (n > 0)
  return trigger n

theorem sector_excluded (f : Facts) (h : f.sectorOneOrTwo = some true) :
    requirement f = none := by
  simp [requirement, h, guard]

def assess (f : Facts) : Json :=
  let required := requirement f
  let status := match required with
    | none => "review_scope_sector_or_length"
    | some false => "threshold_not_exceeded"
    | some true =>
      if f.crossSection.any (fun s => s != "D" && s != "E") ||
          f.nearestIntersectionInches.any (fun n => !(spacing n)) ||
          f.alignmentSatisfiedOrInfeasible == some false then "check_failed"
      else if f.crossSection.isNone || f.nearestIntersectionInches.isNone ||
          f.alignmentSatisfiedOrInfeasible.isNone then "missing_connection_facts"
      else "listed_checks_met"
  Json.mkObj [("citation", toJson "Clackamas ZDO 1005.09(F)(2)-(3)"),
    ("connectionRequiredUnderF2", toJson required), ("status", toJson status),
    ("warning", toJson "Check Map 1005-1, mapped streets, design standards and separate sector rules.")]

/-- Reading both limits in (L)(3)(a) as simultaneous constraints would fail.
The theorem leaves open whether the parenthetical substitutes a different limit. -/
theorem shrub_constraints_conflict (heightInches : Nat) :
    ¬ (3 * 12 ≤ heightInches ∧ heightInches ≤ 30) := by omega

end Metro.FullerRoad
