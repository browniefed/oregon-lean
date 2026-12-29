import Oregon.Building.Garage

/-! BCD simplified lighting form, Part I. Interior power for a reviewed
    single-use building. No exterior or garage wattage trading. -/
namespace Oregon.Building.SimpleLighting
open Lean Equipment
open Garage (Reading)

inductive Check where
  | interior
  deriving DecidableEq

structure Record where
  recordRef : Option String := none
  recordConfirmed : Option Bool := none
  inventoryConfirmed : Option Bool := none
  newBuilding : Option Bool := none
  methodConfirmed : Option Bool := none
  singleInteriorUseConfirmed : Option Bool := none
  noGarageOrExteriorConfirmed : Option Bool := none
  areaBasisConfirmed : Option Bool := none
  alternateOrException : Option Bool := none
  useClass : Option String := none
  fixtureCount : Option Nat := none
  grossMilliFt2 : Option Reading := none
  inputMilliW : Option Reading := none
  deriving FromJson, ToJson, Inhabited

def rate : String → Option Nat
  | "office" => some 560
  | "retail" => some 700
  | "school" => some 630
  | _ => none

/-- Use exact products. Equality fails the strict worksheet comparison. -/
def comparePower (power area : Reading) (density : Nat) : Finding :=
  if 1000 * power.high < density * area.low then
    .met "Total interior power stays below the selected worksheet limit."
  else if 1000 * power.low ≥ density * area.high then
    .failed "Even the lowest estimated power reaches or exceeds the worksheet limit."
  else .review "Resolve power and area uncertainty at the worksheet limit."

theorem density_sound (p a : Reading) (w f d : Nat)
    (hp : p.low ≤ w ∧ w ≤ p.high) (ha : a.low ≤ f ∧ f ≤ a.high) :
    ((comparePower p a d).value = some 1 → 1000*w < d*f) ∧
    ((comparePower p a d).value = some 0 → 1000*w ≥ d*f) := by
  have lo := Nat.mul_le_mul_left d ha.1
  have hi := Nat.mul_le_mul_left d ha.2
  unfold comparePower
  repeat' split
  all_goals simp_all [Finding.value] <;> omega

def evaluate (_ : Check) (r : Record) : Option Finding := do
  guard (r.recordConfirmed == some true && r.inventoryConfirmed == some true &&
    r.methodConfirmed == some true && r.singleInteriorUseConfirmed == some true &&
    r.noGarageOrExteriorConfirmed == some true && r.areaBasisConfirmed == some true &&
    r.recordRef.any (fun ref => !ref.trimAscii.isEmpty))
  if !(← r.newBuilding) then return .review "Review Oregon alteration or addition provisions separately."
  if ← r.alternateOrException then return .review "Check scope and alternative methods."
  let some d := rate (← r.useClass) | return .review "Confirm a single qualifying building use."
  let a ← r.grossMilliFt2
  let p ← r.inputMilliW
  guard ((← r.fixtureCount) > 0 && p.low > 0 && a.low > 0)
  if a.high ≥ 25000000 then return .review "Resolve gross area eligibility before using this method."
  return comparePower p a d

theorem missing_inventory (k : Check) (r : Record) (h : r.inventoryConfirmed ≠ some true) :
    evaluate k r = none := by simp [evaluate, guard, h]

def metrics (_ : Check) (r : Record) : Json :=
  Json.mkObj [("inputMilliW",toJson r.inputMilliW), ("grossMilliFt2",toJson r.grossMilliFt2),
    ("fixtureCount",toJson r.fixtureCount), ("exclusiveMilliWPerFt2",toJson (r.useClass.bind rate))]

end Oregon.Building.SimpleLighting
