import Oregon.Building.Garage

/-! 2023 ORSC G2407.4 and G2407.4.1. The reviewer resolves combustion
    scope and interference. Airflow is measured for one exhaust appliance
    and its matching supply under the same operating conditions. -/
namespace Oregon.Building.GasMakeup
open Lean Equipment
open Garage (Reading)

inductive Check where
  | interference | destination | quantity | duct
  deriving DecidableEq

structure Record where
  recordRef : Option String := none
  recordConfirmed : Option Bool := none
  inventoryConfirmed : Option Bool := none
  gasApplies : Option Bool := none
  otherException : Option Bool := none
  interferes : Option Bool := none
  makeupProvided : Option Bool := none
  servesArea : Option Bool := none
  qualifyingCombustion : Option Bool := none
  individualVerified : Option Bool := none
  basis : Option String := none
  roundDuct : Option Bool := none
  exhaustFlow : Option Reading := none
  supplyFlow : Option Reading := none
  diameterUm : Option Reading := none
  deriving FromJson, ToJson, Inhabited

/-- Published airflows in milli-CFM or mL/s, diameter in micrometres. -/
def limits (basis : Option String) : Option (Nat × Nat) :=
  match basis with
  | some "US" => some (350000, 152400)
  | some "SI" => some (165200, 152000)
  | _ => none

def sufficient (supply demand : Reading) : Finding :=
  if supply.low ≥ demand.high then .met "The supply covers the full exhaust interval."
  else if supply.high < demand.low then .failed "Even the highest supply is below the lowest exhaust."
  else .review "Resolve the overlapping supply and exhaust intervals."

theorem sufficient_sound (s d : Reading) (actual required : Nat)
    (hs : s.low ≤ actual ∧ actual ≤ s.high) (hd : d.low ≤ required ∧ required ≤ d.high) :
    ((sufficient s d).value = some 1 → required ≤ actual) ∧
    ((sufficient s d).value = some 0 → actual < required) := by
  unfold sufficient
  repeat' split
  all_goals simp [Finding.value] <;> omega

def evaluate (k : Check) (r : Record) : Option Finding := do
  guard (r.recordConfirmed == some true && r.inventoryConfirmed == some true &&
    r.recordRef.any (fun ref => !ref.trimAscii.isEmpty))
  if !(← r.gasApplies) then return .outside "The reviewer excluded the fuel gas provisions."
  if ← r.otherException then return .review "Review the claimed exception separately."
  if k == .interference then
    if !(← r.interferes) then return .outside "The reviewer excluded interference with appliance operation."
    return ← assess "Makeup air is provided for the recorded interference."
      [(r.makeupProvided, "makeup air for the affected appliance")]
  if !(← r.qualifyingCombustion) then return .outside "The combustion inventory excludes the special trigger."
  guard (r.individualVerified == some true)
  let (trigger, minimum) ← limits r.basis
  let x ← r.exhaustFlow
  if x.high ≤ trigger then return .outside "The individual exhaust does not exceed the special trigger."
  if x.low ≤ trigger then return .review "Resolve uncertainty at the individual exhaust trigger."
  if !(← r.makeupProvided) then
    if r.servesArea == some true || r.supplyFlow.any (fun f => f.low > 0) then
      return .review "Reconcile the supply evidence with the recorded absence of makeup air."
    if k == .destination then return .failed "The required area lacks makeup air."
    return .review "Resolve the missing supply before reviewing its capacity or dimensions."
  if k == .destination then
    return ← assess "The makeup air serves the ventilated area."
      [(r.servesArea, "delivery to the ventilated area")]
  if !(← r.servesArea) then return .review "Resolve the delivery location before assessing the supply."
  if k == .quantity then return sufficient (← r.supplyFlow) x
  if !(← r.roundDuct) then return .review "Review equivalent area for the alternative duct arrangement."
  let d ← r.diameterUm
  guard (d.value > 0)
  if d.low ≥ minimum then return .met "The round air passage meets the minimum throughout the interval."
  if d.high < minimum then return .failed "The entire clear diameter interval is below the minimum."
  return .review "Resolve uncertainty at the minimum duct diameter."

def metrics (k : Check) (r : Record) : Json :=
  match k, limits r.basis with
  | .interference, _ | _, none => Json.mkObj []
  | _, some (trigger, minimum) =>
    let data := [("basis", toJson r.basis), ("triggerFlow", toJson trigger),
                 ("exhaustFlow", toJson r.exhaustFlow)]
    Json.mkObj (data ++ match k with
    | .quantity => [("supplyFlow", toJson r.supplyFlow)]
    | .duct => [("minimumUm", toJson minimum), ("diameterUm", toJson r.diameterUm)]
    | _ => [])

theorem incomplete (k : Check) (r : Record) (h : r.inventoryConfirmed ≠ some true) :
    evaluate k r = none := by simp [evaluate, guard, h]

end Oregon.Building.GasMakeup
