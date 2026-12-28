import Lean

/-! Portland ordinance 192231, Exhibit B. Customary dimensions in micrometres.
These selectors require independent confirmation of the local amendment and
project-specific decisions. They do not select a jurisdiction from geometry. -/
namespace Oregon.Building.Fire
open Lean

structure Access where
  city : Option String := none
  adoptionConfirmed : Option Bool := none
  modification : Option String := none
  hydrantConfirmed : Option Bool := none
  deadEndConfirmed : Option Bool := none
  lengthUm : Option Nat := none
  lengthErrorUm : Option Nat := none
  roadWidthUm : Option Nat := none
  widthErrorUm : Option Nat := none
  signsConfirmed : Option Bool := none
  signedSides : Option Nat := none
  gateKind : Option String := none
  straightApproaches : Option Bool := none
  reductionConfirmed : Option Bool := none
  motion : Option String := none
  deriving FromJson, ToJson

def ft (n : Nat) := n * 304800

inductive Selection where
  | limit (n : Nat) | outside | review | missing
  deriving DecidableEq

/-- Only the runs above the textual trigger. Do not interpolate the gap
between the two table bands or silently resolve the shared endpoint. -/
def deadEnd (length err : Nat) : Selection :=
  if length + err < ft 300 then .outside
  else if ft 300 + err < length && length + err ≤ ft 500 then .limit (ft 20)
  else if ft 501 + err ≤ length && length + err ≤ ft 750 then .limit (ft 26)
  else .review

theorem deadEnd_bands (length err n : Nat) (h : deadEnd length err = .limit n) :
    (ft 300 + err < length ∧ length + err ≤ ft 500 ∧ n = ft 20) ∨
    (ft 501 + err ≤ length ∧ length + err ≤ ft 750 ∧ n = ft 26) := by
  unfold deadEnd at h
  split at h
  · contradiction
  · split at h
    · simp_all
    · split at h
      · simp_all
      · contradiction

/-- The two operative inequalities leave exactly 26 ft unresolved. -/
def sides (width err : Nat) : Selection :=
  if ft 20 + err ≤ width && width + err < ft 26 then .limit 2
  else if ft 26 + err < width && width + err < ft 32 then .limit 1
  else if ft 32 + err ≤ width then .outside
  else .review

theorem side_boundary (width err : Nat)
    (left : width ≤ ft 26 + err) (right : ft 26 ≤ width + err) :
    sides width err = .review := by
  have stop : ¬ ft 32 + err ≤ width := by
    unfold ft at *
    omega
  simp [sides, Nat.not_lt.mpr left, Nat.not_lt.mpr right, stop]

def gateWidth (a : Access) : Selection :=
  match a.gateKind with
  | some "dwelling" | some "divided" => .limit (ft 12)
  | some "single" =>
    match a.straightApproaches, a.reductionConfirmed with
    | some true, some true => .limit (ft 14)
    | some false, some true => .review
    | some false, _ => .limit (ft 20)
    | some true, some false => .limit (ft 20)
    | _, _ => .missing
  | none => .missing
  | _ => .review

theorem reduction_requires_evidence (a : Access)
    (h : gateWidth a = .limit (ft 14)) :
    a.gateKind = some "single" ∧ a.straightApproaches = some true ∧
    a.reductionConfirmed = some true := by
  unfold gateWidth at h
  split at h <;> try contradiction
  split at h <;> simp_all [ft]

def motionValue (motion : String) : Option Nat :=
  if ["swing", "slide"].contains motion then some 1
  else if ["lift", "pivotVertical", "rolling", "revolving", "folding"].contains motion then some 0
  else none

end Oregon.Building.Fire
