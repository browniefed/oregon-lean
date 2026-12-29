import Oregon.Building.Garage

/-! OFC §§1003.3.2–3. Post overhang, suspended objects between posts
    and horizontal intrusion use distinct height intervals. -/
namespace Oregon.Building.EgressProjection
open Lean Equipment
open Garage (Reading)

inductive Check where
  | post | between | horizontal | rail
  deriving DecidableEq

structure Record where
  recordRef : Option String := none
  recordConfirmed : Option Bool := none
  inventoryConfirmed : Option Bool := none
  authorityConfirmed : Option Bool := none
  newConstruction : Option Bool := none
  residentialException : Option Bool := none
  alternateOrException : Option Bool := none
  configuration : Option String := none
  basis : Option String := none
  basisConfirmed : Option Bool := none
  spanUm : Option Reading := none
  edgeUm : Option Reading := none
  deriving FromJson, ToJson, Inhabited

def label : Check → String
  | .post => "post"
  | .between => "between"
  | .horizontal => "horizontal"
  | .rail => "rail"

def lower (post si : Bool) : Nat :=
  if si then (if post then 686000 else 685000) else 685800

/-- Inclusive highest height tested, to whole micrometres. -/
def upper (post si : Bool) : Nat :=
  if post then 2031999 else if si then 2030000 else 2032000

def limit (k : Check) (si : Bool) : Nat :=
  match k with
  | .between => if si then 305000 else 304800
  | .rail => if si then 114000 else 114300
  | _ => if si then 102000 else 101600

def band (edge : Reading) (lo hi : Nat) (result : Finding) : Finding :=
  if edge.high ≤ lo || edge.low > hi then .outside "The edge is outside the height band."
  else if edge.low ≤ lo || edge.high > hi then .review "Resolve the height band boundary."
  else result

def overhang (x : Reading) (n : Nat) : Finding :=
  if x.high ≤ n then .met "The horizontal extent fits the allowance."
  else if x.low > n then .failed "The entire horizontal extent interval exceeds the allowance."
  else .review "Resolve the measured projection extent."

def between (edge span : Reading) (lo hi n : Nat) : Finding :=
  if span.high ≤ n then .outside "The post spacing does not trigger this restriction."
  else if span.low ≤ n then .review "Resolve the clear spacing between posts."
  else if edge.high ≤ lo || edge.low > hi then .met "The suspended edge clears the restricted band."
  else if edge.low > lo && edge.high ≤ hi then .failed "The suspended edge lies inside the restricted band."
  else .review "Resolve the height of the suspended object."

theorem between_sound (e s : Reading) (a b lo hi n : Nat)
    (he : e.low ≤ a ∧ a ≤ e.high) (hs : s.low ≤ b ∧ b ≤ s.high) :
    ((between e s lo hi n).value = some 1 → b > n ∧ (a ≤ lo ∨ a > hi)) ∧
    ((between e s lo hi n).value = some 0 → b > n ∧ a > lo ∧ a ≤ hi) := by
  unfold between
  repeat' split
  all_goals simp_all [Finding.value] <;> omega

theorem overhang_sound (e s : Reading) (a b lo hi n : Nat)
    (he : e.low ≤ a ∧ a ≤ e.high) (hs : s.low ≤ b ∧ b ≤ s.high) :
    ((band e lo hi (overhang s n)).value = some 1 → a > lo ∧ a ≤ hi ∧ b ≤ n) ∧
    ((band e lo hi (overhang s n)).value = some 0 → a > lo ∧ a ≤ hi ∧ b > n) := by
  unfold band overhang
  repeat' split
  all_goals simp_all [Finding.value] <;> omega

def evaluate (k : Check) (r : Record) : Option Finding := do
  guard (r.recordConfirmed == some true && r.inventoryConfirmed == some true &&
    r.authorityConfirmed == some true && r.recordRef.any (fun ref => !ref.trimAscii.isEmpty))
  if !(← r.newConstruction) then return .review "Check existing egress and alteration requirements."
  if ← r.residentialException then return .outside "Use the residential egress provisions."
  if ← r.alternateOrException then return .review "Review the special projection or alternate."
  let configuration ← r.configuration
  if !["post","between","horizontal","rail"].contains configuration then
    return .review "Identify the projection configuration."
  if configuration != label k then return .outside "This check covers another configuration."
  guard (r.basisConfirmed == some true)
  let basis ← r.basis
  if !["US","SI"].contains basis then return .review "Confirm the governing unit basis."
  let edge ← r.edgeUm
  let span ← r.spanUm
  guard (edge.low > 0 && span.low > 0)
  let si := basis == "SI"
  if k == .between then return between edge span (lower true si) (upper true si) (limit k si)
  let post := k == .post
  return band edge (lower post si) (upper post si) (overhang span (limit k si))

def metrics (k : Check) (r : Record) : Json :=
  let si := r.basis == some "SI"
  let post := k == .post || k == .between
  Json.mkObj [("edgeUm",toJson r.edgeUm), ("spanUm",toJson r.spanUm),
    ("lowerExclusiveUm",toJson (lower post si)), ("upperInclusiveUm",toJson (upper post si)),
    ((if k == .between then "spacingTriggerUm" else "maximumUm"),toJson (limit k si))]

end Oregon.Building.EgressProjection
