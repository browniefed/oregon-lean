import Oregon.Building.Garage

/-! 2023 ORSC M1504.3, items 1–2. One reviewed exhaust outlet and its
    complete set of potential conflicts. R303 review remains separate. -/
namespace Oregon.Building.ExhaustOpening
open Lean Equipment
open Garage (Reading)

inductive Check where
  | gravity | window | door | mechanical
  deriving DecidableEq

structure Opening where
  kind : Option String := none
  distanceUm : Option Reading := none
  aboveUm : Option Reading := none
  combination : Option Bool := none
  instructions : Option Bool := none
  livingSpace : Option Bool := none
  deriving FromJson, ToJson, Inhabited

structure Record where
  recordRef : Option String := none
  recordConfirmed : Option Bool := none
  inventoryConfirmed : Option Bool := none
  applicableOutlet : Option Bool := none
  exceptionClaimed : Option Bool := none
  basis : Option String := none
  /-- Lower bound on distance to any tagged opening outside this assignment. -/
  nearestOtherUm : Option Nat := none
  openings : Option (List Opening) := none
  deriving FromJson, ToJson, Inhabited

def category : Check → String
  | .gravity => "gravity"
  | .window => "window"
  | .door => "door"
  | .mechanical => "mechanical"

def minimum (r : Record) : Option Nat :=
  match r.basis with
  | some "SI" => some 914000
  | some "US" => some 914400
  | _ => none

def selected (k : Check) (r : Record) : Option (List Opening) := do
  guard (r.recordConfirmed == some true && r.inventoryConfirmed == some true &&
    r.recordRef.any (fun ref => !ref.trimAscii.isEmpty))
  let xs ← r.openings
  guard (xs.all fun x => x.kind.any (["gravity","window","door","mechanical"].contains ·))
  return xs.filter fun x => x.kind == some (category k)

def combo (o : Opening) : Option Bool := do
  if o.instructions == some false || o.livingSpace == some false then return false
  if !(← o.combination) then return false
  let manual ← o.instructions
  let living ← o.livingSpace
  return manual && living

def decide (k : Check) (n : Nat) (o : Opening) : Option Finding := do
  if k != .mechanical then
    let d ← o.distanceUm
    if d.low ≥ n then return .met "The opening clears the separation limit."
    if d.high < n then return .failed "The opening is too close to the outlet."
    return .review "Resolve the opening separation interval."
  if o.distanceUm.any (fun d => o.aboveUm.any (fun h => h.low > d.high)) then
    return .review "Reconcile elevation and separation."
  if o.distanceUm.any (fun d => d.low ≥ 3048000) then return .met "The intake clears the full distance."
  if combo o == some true then return .met "The verified combination fitting qualifies."
  let h ← o.aboveUm
  if h.low ≥ n then return .met "The exhaust clears the intake vertically."
  if combo o != some false then return ← none
  let d ← o.distanceUm
  if d.high < 3048000 && h.high < n then
    return .failed "The intake fails both distances and no combination allowance qualifies."
  return .review "Resolve the separation or elevation interval."

def evaluate (k : Check) (r : Record) : Option Finding := do
  let xs ← selected k r
  if !(← r.applicableOutlet) then return .outside "The outlet is outside the reviewed exhaust scope."
  if ← r.exceptionClaimed then return .review "Review the separate exception or alternate."
  let n ← minimum r
  let results := xs.map (decide k n)
  let known := results.filterMap id
  if let some issue := known.find? (fun x => x.value == some 0) then return issue
  if r.nearestOtherUm.any (· < 3048000) then
    return .review "Resolve nearby openings assigned to a different exhaust survey."
  if xs.isEmpty then return .outside "No opening of this kind was identified in the confirmed inventory."
  guard (known.length == results.length)
  if let some issue := known.find? (fun x => x.value.isNone) then return issue
  return .met "Every surveyed opening of this kind meets a reviewed clearance path."

def metrics (k : Check) (r : Record) : Json := Id.run do
  let some xs := selected k r | return Json.mkObj []
  let some n := minimum r | return Json.mkObj []
  let results := xs.map (decide k n)
  let failures := results.countP (fun x => (x.bind Finding.value) == some 0)
  return Json.mkObj ([("openingCount",toJson xs.length),("deficientOpenings",toJson failures)] ++
    if k == .mechanical then [("separationUm",toJson 3048000),("verticalAlternativeUm",toJson n)]
    else [("separationUm",toJson n)])

theorem no_inventory (k : Check) (r : Record) (h : r.inventoryConfirmed ≠ some true) :
    evaluate k r = none := by
  have hs : selected k r = none := by simp [selected, guard, h]
  simp [evaluate, hs]

theorem mechanical_failure (n : Nat) (o : Opening) (d h : Reading)
    (hd : o.distanceUm = some d) (hh : o.aboveUm = some h)
    (fail : (decide .mechanical n o).bind Finding.value = some 0) :
    d.high < 3048000 ∧ h.high < n ∧ combo o = some false := by
  cases hc : combo o with
  | none => simp [decide, hd, hh, hc] at fail; split at fail <;> simp_all [Finding.value] <;> grind [Finding.value]
  | some b =>
    cases b <;> simp [decide, hd, hh, hc] at fail ⊢ <;> grind [Finding.value]

private def test : Opening :=
  {kind := some "mechanical", distanceUm := some ⟨1000000, 0⟩, aboveUm := some ⟨0,0⟩}

#guard decide .mechanical 914000 test == none
#guard (decide .mechanical 914000 {test with combination := some false}).bind Finding.value == some 0
#guard (decide .mechanical 914000 {test with aboveUm := some ⟨914000,0⟩}).bind Finding.value == some 1
#guard (decide .mechanical 914000 {test with distanceUm := some ⟨3048000,0⟩}).bind Finding.value == some 1
#guard (decide .mechanical 914000 {test with combination := some true, instructions := some true, livingSpace := some true}).bind Finding.value == some 1

end Oregon.Building.ExhaustOpening
