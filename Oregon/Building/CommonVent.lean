import Oregon.Building.Garage

/-! 2023 ORSC M1804.3.2. The last two checks also implement the repeated
    gas and liquid fuel condition in M1804.3.2.1(4). -/
namespace Oregon.Building.CommonVent
open Lean Equipment
open Garage (Reading)

inductive Check where
  | floor | offset | pressure | mixed | smaller | pilot | entry
  deriving DecidableEq

structure Record where
  recordRef : Option String := none
  recordConfirmed : Option Bool := none
  inventoryConfirmed : Option Bool := none
  otherException : Option Bool := none
  commonNaturalDraft : Option Bool := none
  allListedLabeled : Option Bool := none
  applianceCount : Option Nat := none
  storeyCount : Option Nat := none
  engineered : Option Bool := none
  opposedInlets : Option Bool := none
  naturalToPositive : Option Bool := none
  solidWithOtherFuel : Option Bool := none
  listedForMix : Option Bool := none
  labeledForMix : Option Bool := none
  connectorOrder : Option String := none
  smallerHighestFeasible : Option Bool := none
  gasLiquidChimney : Option Bool := none
  automaticGas : Option Bool := none
  automaticPilots : Option Bool := none
  openings : Option String := none
  gasMinUm : Option Reading := none
  liquidMaxUm : Option Reading := none
  fittingSuitable : Option Bool := none
  fittingAtChimney : Option Bool := none
  deriving FromJson, ToJson, Inhabited

/-- Extremes over all gas and liquid entries relative to one lower benchmark. -/
def separate (gas liquid : Reading) : Finding :=
  if gas.low > liquid.high then .met "All gas entries are higher than the liquid fuel entries."
  else if gas.high ≤ liquid.low then .failed "A gas entry is level with or below a liquid fuel entry."
  else .review "Resolve the uncertainty in connector elevations."

def evaluate (k : Check) (r : Record) : Option Finding := do
  guard (r.recordConfirmed == some true && r.inventoryConfirmed == some true &&
    r.recordRef.any (fun ref => !ref.trimAscii.isEmpty))
  let count ← r.applianceCount
  guard (count > 0)
  if count < 2 then return .outside "A single appliance is outside the shared vent survey."
  if !(← r.commonNaturalDraft) then
    if ← r.gasLiquidChimney then
      return .review "Resolve the gas and liquid fuel connection under G2427.5.6.2 before applying the draft criteria."
    return .outside "Review this vent under the applicable draft provisions."
  if !(← r.allListedLabeled) then return .review "Resolve appliance listing and labeling before using this route."
  if ← r.otherException then return .review "Resolve the claimed alternative installation."
  match k with
  | .floor =>
    if ← r.engineered then return .outside "Review the engineered system under the floor exception."
    let n ← r.storeyCount
    guard (n > 0 && n ≤ count)
    if n == 1 then return .met "The appliance locations share a dwelling floor."
    return .failed "The appliance locations span multiple dwelling floors."
  | .offset =>
    if ← r.opposedInlets then return .failed "Portions of opposed inlets face each other."
    return .met "The survey rules out opposed inlet overlap."
  | .pressure =>
    if ← r.naturalToPositive then return .failed "A natural draft connector enters a positive pressure mechanical draft section."
    return .met "The survey excludes a connection to a positive pressure mechanical draft section."
  | .mixed =>
    if !(← r.solidWithOtherFuel) then return .outside "No solid fuel appliance shares a vent with other fuels."
    assess "The mixed connection has specific listing and labeling."
      [(r.listedForMix, "listing for mixed venting"), (r.labeledForMix, "labeling for mixed venting")]
  | .smaller =>
    match ← r.connectorOrder with
    | "single" | "equal" => return .outside "There is no smaller entering connector."
    | "unequal" =>
      assess "The smaller connector enters at the highest feasible level."
        [(r.smallerHighestFeasible, "smaller connector elevation considering headroom and combustible clearances")]
    | _ => none
  | .pilot | .entry =>
    if !(← r.gasLiquidChimney) then return .outside "The chimney does not serve both gas and liquid fuel."
    if k == .pilot then
      if !(← r.automaticGas) then return .outside "No gas appliance has automatic control."
      return ← assess "Automatic pilots are verified for all applicable gas appliances."
        [(r.automaticPilots, "automatic pilot protection")]
    match ← r.openings with
    | "separate" => return separate (← r.gasMinUm) (← r.liquidMaxUm)
    | "single" =>
      assess "A suitable fitting joins the connectors at the chimney."
        [(r.fittingSuitable, "suitable joining fitting"), (r.fittingAtChimney, "fitting location at the chimney")]
    | "other" => return .review "Review the connector arrangement for an alternative method."
    | _ => none

def metrics (k : Check) (r : Record) : Json :=
  match k with
  | .floor => Json.mkObj [("applianceCount",toJson r.applianceCount), ("storeyCount",toJson r.storeyCount)]
  | .entry => if r.openings == some "separate" then
      Json.mkObj [("gasMinUm",toJson r.gasMinUm), ("liquidMaxUm",toJson r.liquidMaxUm)]
    else Json.mkObj []
  | _ => Json.mkObj []

theorem incomplete (k : Check) (r : Record) (h : r.inventoryConfirmed ≠ some true) :
    evaluate k r = none := by simp [evaluate, guard, h]

theorem separate_sound (g l : Reading) (gas liquid : Nat)
    (hg : g.low ≤ gas ∧ gas ≤ g.high) (hl : l.low ≤ liquid ∧ liquid ≤ l.high) :
    ((separate g l).value = some 1 → gas > liquid) ∧
    ((separate g l).value = some 0 → gas ≤ liquid) := by
  unfold separate
  repeat' split
  all_goals simp_all [Finding.value] <;> omega

#guard (separate ⟨500,0⟩ ⟨500,0⟩).value == some 0
#guard (separate ⟨501,1⟩ ⟨500,0⟩).value == none
#guard (separate ⟨502,1⟩ ⟨500,0⟩).value == some 1

end Oregon.Building.CommonVent
