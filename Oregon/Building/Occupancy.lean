import Oregon.Building.Garage

/-! 2025 OSSC §§303–306, sample pages 1–5 (printed 65–69). Each selector
    screens one printed quantity behind one reviewer-confirmed classification
    claim. A met screen supports that quantity alone. It never establishes the
    occupancy of a room, tenant space or building, and other chapters still
    govern. The code does not print a measure for alcohol content, so the
    adopted measure rests on the authority confirmation. -/
namespace Oregon.Building.Occupancy
open Lean Equipment
open Garage (Reading)

inductive Check where
  | tenantLoad | roomLoad | roomArea | worshipLoad | kitchenBusiness
  | lockupLoad | educationCount | worshipEducation | dayCareCount
  | dayCareSmall | kitchenFactory | beverageModerate | beverageLow
  deriving DecidableEq

structure Record where
  recordRef : Option String := none
  recordConfirmed : Option Bool := none
  inventoryConfirmed : Option Bool := none
  authorityConfirmed : Option Bool := none
  claim : Option String := none
  useConfirmed : Option Bool := none
  alternateOrException : Option Bool := none
  basis : Option String := none
  basisConfirmed : Option Bool := none
  areaMm2 : Option Reading := none
  occupantLoad : Option Reading := none
  headcount : Option Reading := none
  alcoholBasisConfirmed : Option Bool := none
  alcoholBp : Option Reading := none
  deriving FromJson, ToJson, Inhabited

def claim : Check → String
  | .tenantLoad => "tenantLoad"
  | .roomLoad => "roomLoad"
  | .roomArea => "roomArea"
  | .worshipLoad => "worshipLoad"
  | .kitchenBusiness => "kitchenBusiness"
  | .lockupLoad => "lockupLoad"
  | .educationCount => "educationCount"
  | .worshipEducation => "worshipEducation"
  | .dayCareCount => "dayCareCount"
  | .dayCareSmall => "dayCareSmall"
  | .kitchenFactory => "kitchenFactory"
  | .beverageModerate => "beverageModerate"
  | .beverageLow => "beverageLow"

def claims : List String :=
  [Check.tenantLoad, .roomLoad, .roomArea, .worshipLoad, .kitchenBusiness, .lockupLoad,
    .educationCount, .worshipEducation, .dayCareCount, .dayCareSmall, .kitchenFactory,
    .beverageModerate, .beverageLow].map claim

def isArea (k : Check) : Bool :=
  [Check.roomArea, .kitchenBusiness, .kitchenFactory].contains k

/-- `true` when the claim needs the quantity at or below `limit`, `false`
    when it needs the quantity at or above it. -/
def isMaximum (k : Check) : Bool :=
  ![Check.educationCount, .dayCareCount, .kitchenFactory, .beverageModerate].contains k

/-- Inclusive whole-unit bound. Printed strict limits are shifted by one
    unit. Areas are square millimetres, alcohol is hundredths of a percent. -/
def limit (k : Check) (si : Bool) : Nat :=
  let pair := fun m2 ft2 : Nat => if si then m2 * 1000000 else ft2 * 9290304 / 100
  match k with
  | .tenantLoad | .roomLoad => 49
  | .roomArea => pair 70 750 - 1
  | .worshipLoad | .worshipEducation => 99
  | .kitchenBusiness => pair 232 2500
  | .lockupLoad | .dayCareSmall => 5
  | .educationCount | .dayCareCount => 6
  | .kitchenFactory => pair 232 2500 + 1
  | .beverageModerate => 2001
  | .beverageLow => 2000

def survey (k : Check) (r : Record) : Option Reading :=
  match k with
  | .roomArea | .kitchenBusiness | .kitchenFactory => r.areaMm2
  | .educationCount | .dayCareCount | .dayCareSmall => r.headcount
  | .beverageModerate | .beverageLow => r.alcoholBp
  | _ => r.occupantLoad

def atMost (x : Reading) (n : Nat) : Finding :=
  if x.high ≤ n then .met "The full survey interval stays within the claimed threshold."
  else if x.low > n then .failed "Even the lower survey estimate exceeds the claimed threshold."
  else .review "Resolve survey uncertainty at the classification threshold."

def atLeast (x : Reading) (n : Nat) : Finding :=
  if x.low ≥ n then .met "The full survey interval reaches the claimed threshold."
  else if x.high < n then .failed "Even the upper survey estimate falls short of the claimed threshold."
  else .review "Resolve survey uncertainty at the classification threshold."

theorem maximum_sound (x : Reading) (n d : Nat) (h : x.low ≤ d ∧ d ≤ x.high) :
    ((atMost x n).value = some 1 → d ≤ n) ∧
    ((atMost x n).value = some 0 → d > n) := by
  unfold atMost
  repeat' split
  all_goals simp_all [Finding.value] <;> omega

theorem minimum_sound (x : Reading) (n d : Nat) (h : x.low ≤ d ∧ d ≤ x.high) :
    ((atLeast x n).value = some 1 → n ≤ d) ∧
    ((atLeast x n).value = some 0 → d < n) := by
  unfold atLeast
  repeat' split
  all_goals simp_all [Finding.value] <;> omega

def evaluate (k : Check) (r : Record) : Option Finding := do
  guard (r.recordConfirmed == some true && r.inventoryConfirmed == some true &&
    r.authorityConfirmed == some true && r.recordRef.any (fun ref => !ref.trimAscii.isEmpty))
  let c ← r.claim
  if !claims.contains c then return .review "Verify the classification claim."
  if c != claim k then return .outside "This screen concerns another classification claim."
  if ← r.alternateOrException then return .review "Resolve exceptions, special uses and alternate methods."
  if !(← r.useConfirmed) then return .review "Confirm the use and setting the claimed provision describes."
  if isArea k then
    guard (r.basisConfirmed == some true)
    if !["SI","US"].contains (← r.basis) then return .review "Select the governing published unit basis."
  let x ← survey k r
  if k == .beverageModerate || k == .beverageLow then
    guard (r.alcoholBasisConfirmed == some true)
    if x.high > 10000 then return .review "Verify the alcohol percentage and uncertainty."
  if x.value == 0 then return .review "Verify the zero survey quantity."
  let n := limit k (r.basis == some "SI")
  return if isMaximum k then atMost x n else atLeast x n

theorem incomplete (k : Check) (r : Record) (h : r.authorityConfirmed ≠ some true) :
    evaluate k r = none := by simp [evaluate, guard, h]

def unit : Check → String
  | .roomArea | .kitchenBusiness | .kitchenFactory => "Mm2"
  | .beverageModerate | .beverageLow => "Bp"
  | _ => "Count"

def metrics (k : Check) (r : Record) : Json :=
  Json.mkObj [("survey" ++ unit k, toJson (survey k r)),
    ((if isMaximum k then "maximum" else "minimum") ++ unit k, toJson (limit k (r.basis == some "SI")))]

end Oregon.Building.Occupancy
