import Oregon.Building.Garage

/-! 2023 ORSC M1505.4.1–3. Use the mean for the balance comparison
    only. The outdoor air rate has independent supply evidence. -/
namespace Oregon.Building.HouseAir
open Lean Equipment
open Garage (Reading)

inductive Check where
  | balance | controls | distribution | runtime | rate
  deriving DecidableEq

structure Record where
  recordRef : Option String := none
  recordConfirmed : Option Bool := none
  inventoryConfirmed : Option Bool := none
  residentialScope : Option Bool := none
  newConstruction : Option Bool := none
  alternateOrException : Option Bool := none
  flowBasisConfirmed : Option Bool := none
  simultaneous : Option Bool := none
  supplyMilliCfm : Option Reading := none
  exhaustMilliCfm : Option Reading := none
  accessibleControls : Option Bool := none
  occupantOverride : Option Bool := none
  functionMarked : Option Bool := none
  creditClaimed : Option Bool := none
  ductedToBedrooms : Option Bool := none
  ductedToCommonRoom : Option Bool := none
  intermittent : Option Bool := none
  scheduleConfirmed : Option Bool := none
  leastSeconds : Option Reading := none
  factorConfirmed : Option Bool := none
  factorMilli : Option Nat := none
  areaMilliFt2 : Option Reading := none
  bedroomCount : Option Nat := none
  method : Option String := none
  tableConfirmed : Option Bool := none
  tableMilliCfm : Option Nat := none
  deriving FromJson, ToJson, Inhabited

def balance (s e : Reading) : Finding :=
  if 9 * s.high ≤ 11 * e.low && 9 * e.high ≤ 11 * s.low then
    .met "Both air streams stay within the allowed deviation from their mean."
  else if 9 * s.low > 11 * e.high || 9 * e.low > 11 * s.high then
    .failed "The air streams are outside the permitted balance range."
  else .review "Resolve flow uncertainty at the balance limit."

theorem balance_sound (s e : Reading) (a b : Nat)
    (ha : s.low ≤ a ∧ a ≤ s.high) (hb : e.low ≤ b ∧ b ≤ e.high) :
    ((balance s e).value = some 1 →
      9 * (a+b) ≤ 20*a ∧ 20*a ≤ 11 * (a+b) ∧
      9 * (a+b) ≤ 20*b ∧ 20*b ≤ 11 * (a+b)) ∧
    ((balance s e).value = some 0 → 9*a > 11*b ∨ 9*b > 11*a) := by
  unfold balance
  repeat' split
  all_goals simp_all [Finding.value] <;> omega

def run (x : Reading) : Finding :=
  if x.high > 14400 then .review "Check the four-hour window and timing uncertainty."
  else if x.low ≥ 3600 then .met "Every reviewed window meets the minimum operating time."
  else if x.high < 3600 then .failed "At least one reviewed window has too little operating time."
  else .review "Resolve timing uncertainty in the shortest operating window."

/-- Equation 15-1 scaled by 100, with area in thousandths of a square foot
    and flow in thousandths of a cubic foot per minute. -/
def equation (area bedrooms : Nat) := area + 750000 * (bedrooms + 1)

def rate (s : Reading) (lo hi multiplier : Nat) : Finding :=
  if s.low * 1000000 ≥ hi * multiplier then .met "The outdoor air supply meets the adjusted rate."
  else if s.high * 1000000 < lo * multiplier then .failed "Even the upper outdoor supply falls short."
  else .review "Resolve the survey uncertainty at the required ventilation rate."

theorem rate_sound (s : Reading) (lo hi m flow basis : Nat)
    (h : s.low ≤ flow ∧ flow ≤ s.high) (b : lo ≤ basis ∧ basis ≤ hi) :
    ((rate s lo hi m).value = some 1 → flow * 1000000 ≥ basis * m) ∧
    ((rate s lo hi m).value = some 0 → flow * 1000000 < basis * m) := by
  unfold rate
  split
  · rename_i h₁
    simp only [Finding.value, Option.some.injEq]
    exact ⟨fun _ => Nat.le_trans (Nat.mul_le_mul_right m b.2)
      (Nat.le_trans h₁ (Nat.mul_le_mul_right _ h.1)), fun h₀ => by contradiction⟩
  · split
    · rename_i h₁
      simp only [Finding.value, Option.some.injEq]
      exact ⟨fun h₀ => by contradiction, fun _ => Nat.lt_of_le_of_lt
        (Nat.mul_le_mul_right _ h.2) (Nat.lt_of_lt_of_le h₁ (Nat.mul_le_mul_right m b.1))⟩
    · simp [Finding.value]

def adjusted (r : Record) (s : Reading) : Option Finding := do
  let allBedrooms ← r.ductedToBedrooms
  let common ← r.ductedToCommonRoom
  let credit := allBedrooms && common
  if (← r.creditClaimed) != credit then return .review "Reconcile the selected credit with duct coverage."
  let mut factor := 1000
  if ← r.intermittent then
    guard (r.scheduleConfirmed == some true && r.factorConfirmed == some true)
    if (run (← r.leastSeconds)).value != some 1 then return .review "Resolve the intermittent schedule."
    factor ← r.factorMilli
    if factor < 1000 then return .review "Recheck the applicable intermittent factor."
  else if r.factorMilli.isSome then return .review "Remove the intermittent factor from a continuous design."
  let multiplier := factor * (if credit then 7 else 10)
  match ← r.method with
  | "equation" =>
    let area ← r.areaMilliFt2
    let count ← r.bedroomCount
    guard (area.low > 0)
    return rate s (equation area.low count) (equation area.high count) multiplier
  | "table" =>
    guard (r.tableConfirmed == some true)
    let v ← r.tableMilliCfm
    guard (v > 0)
    return rate s (100*v) (100*v) multiplier
  | _ => return .review "Verify the selected outdoor air rate method."

def evaluate (k : Check) (r : Record) : Option Finding := do
  guard (r.recordConfirmed == some true && r.inventoryConfirmed == some true &&
    r.recordRef.any (fun x => !x.trimAscii.isEmpty))
  if !(← r.residentialScope) then return .outside "Outside this residential ventilation screen."
  if !(← r.newConstruction) then return .review "Verify existing work requirements."
  if ← r.alternateOrException then return .review "Check the separate design or applicable exception."
  if k == .controls then
    assess "Control access, override and function identification were verified."
      [(r.accessibleControls,"accessible controls"),(r.occupantOverride,"occupant override"),
       (r.functionMarked,"control identification")]
  else
    if k == .distribution then
      if !(← r.creditClaimed) then return .outside "No distribution credit is claimed."
      return ← assess "The reviewed duct distribution serves the required rooms."
        [(r.ductedToBedrooms,"bedroom coverage"),(r.ductedToCommonRoom,"common room supply")]
    if k == .runtime then
      if !(← r.intermittent) then return .outside "No intermittent schedule is proposed."
      guard (r.scheduleConfirmed == some true)
      return run (← r.leastSeconds)
    guard (r.flowBasisConfirmed == some true)
    if !(← r.simultaneous) then
      if k == .balance then return .failed "The supply and exhaust do not operate simultaneously."
      return .review "Resolve simultaneous operation before judging the adjusted rate."
    let s ← r.supplyMilliCfm
    let e ← r.exhaustMilliCfm
    guard (s.value > 0 && e.value > 0)
    let result := balance s e
    if k == .balance then return result
    if result.value != some 1 then return .review "Resolve air balance before judging the adjusted rate."
    adjusted r s

def metrics (_ : Check) (_ : Record) : Json := Json.mkObj []

end Oregon.Building.HouseAir
