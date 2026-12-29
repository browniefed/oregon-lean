import Oregon.Building.Garage

/-! Portland BOD 97-01, page 1. The substitute barrier for separate
    electrical services requires an independently reviewed OSSC assembly.
    A fire wall and a barrier serve different review paths. -/
namespace Oregon.Building.ServiceBarrier
open Lean Equipment
open Garage (Reading)

inductive Check where
  | rating | continuity
  deriving DecidableEq

structure Record where
  recordRef : Option String := none
  recordConfirmed : Option Bool := none
  inventoryConfirmed : Option Bool := none
  portlandConfirmed : Option Bool := none
  determinationConfirmed : Option Bool := none
  multipleServices : Option Bool := none
  fireWallRequired : Option Bool := none
  separation : Option String := none
  otherApproval : Option Bool := none
  osscEditionConfirmed : Option Bool := none
  ratingConfirmed : Option Bool := none
  ratingMinutes : Option Nat := none
  fireBarrierDetailsVerified : Option Bool := none
  baseKind : Option String := none
  interfacesConfirmed : Option Bool := none
  uninterrupted : Option Bool := none
  /-- All elevations share a local datum below all measured faces. -/
  wallBottomUm : Option Reading := none
  wallTopUm : Option Reading := none
  baseTopUm : Option Reading := none
  sheathingBottomUm : Option Reading := none
  deriving FromJson, ToJson, Inhabited

def extent (b t lo hi : Reading) : Finding :=
  if b.low > lo.high || t.high < hi.low then .failed "There is a gap at the base or roof sheathing."
  else if b.high ≤ lo.low && t.low ≥ hi.high then .met "The reviewed barrier spans both interfaces."
  else .review "Resolve survey tolerance at the wall ends and verify contact."

theorem extent_sound (b t lo hi : Reading) (x y l h : Nat)
    (hb : b.low ≤ x ∧ x ≤ b.high) (ht : t.low ≤ y ∧ y ≤ t.high)
    (hl : lo.low ≤ l ∧ l ≤ lo.high) (hh : hi.low ≤ h ∧ h ≤ hi.high) :
    ((extent b t lo hi).value = some 1 → x ≤ l ∧ y ≥ h) ∧
    ((extent b t lo hi).value = some 0 → x > l ∨ y < h) := by
  unfold extent
  repeat' split
  all_goals simp_all [Finding.value] <;> omega

def evaluate (k : Check) (r : Record) : Option Finding := do
  guard (r.recordConfirmed == some true && r.inventoryConfirmed == some true &&
    r.recordRef.any (fun ref => !ref.trimAscii.isEmpty))
  if !(← r.portlandConfirmed) then return .outside "Outside Portland."
  if !(← r.multipleServices) then return .outside "No separate electrical services under review."
  if !(← r.fireWallRequired) then return .outside "No service separation by fire wall is required."
  if !(← r.determinationConfirmed) then return .review "Confirm applicability of the Portland determination."
  if ← r.otherApproval then return .review "Review other approvals or alternatives."
  let kind ← r.separation
  if kind == "fireWall" then return .outside "Review the fire wall under its own requirements."
  if kind != "barrier" then return .review "Identify the intended separation."
  guard (r.osscEditionConfirmed == some true)
  match k with
  | .rating =>
    guard (r.ratingConfirmed == some true)
    if (← r.ratingMinutes) < 120 then return .failed "The assembly rating is too short."
    if !(← r.fireBarrierDetailsVerified) then
      return .review "Verify the structural code fire barrier details independently."
    return .met "The verified assembly has sufficient fire resistance."
  | .continuity =>
    guard (r.interfacesConfirmed == some true)
    if !["foundation","onGradeSlab"].contains (← r.baseKind) then
      return .review "Verify the permitted base of the separation."
    if !(← r.uninterrupted) then return .failed "The vertical separation is interrupted."
    let b ← r.wallBottomUm
    let t ← r.wallTopUm
    let lo ← r.baseTopUm
    let hi ← r.sheathingBottomUm
    guard (b.high < t.low && lo.high < hi.low && [b,t,lo,hi].all (fun x => x.error ≤ x.value))
    return extent b t lo hi

theorem missing_inventory (k : Check) (r : Record) (h : r.inventoryConfirmed ≠ some true) :
    evaluate k r = none := by simp [evaluate, guard, h]

def metrics (_ : Check) (r : Record) : Json :=
  Json.mkObj [("ratingMinutes",toJson r.ratingMinutes), ("wallBottomUm",toJson r.wallBottomUm),
    ("wallTopUm",toJson r.wallTopUm), ("baseTopUm",toJson r.baseTopUm),
    ("sheathingBottomUm",toJson r.sheathingBottomUm)]

end Oregon.Building.ServiceBarrier
