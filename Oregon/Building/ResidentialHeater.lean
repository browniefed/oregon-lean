import Oregon.Building.Equipment

/-! 2023 ORSC M2001.4, M2005.1 and M2006.1. One reviewed installation.
    The reviewer resolves jurisdiction, equipment classification and the
    applicable editions of referenced requirements before recording results. -/
namespace Oregon.Building.ResidentialHeater
open Lean Equipment

inductive Check where
  | flood | instructions | plumbing | attic | gas | electric | oil | solar | solid
  | poolInstructions | poolOil | poolElectric | heatPump
  deriving DecidableEq

/-- Use one service and one heating method. Leave unresolved conclusions
    absent, including ambiguous references and mixed equipment classifications.
    A negative standard result records a reviewed deficiency. -/
structure Record where
  recordRef : Option String := none
  recordConfirmed : Option Bool := none
  inventoryConfirmed : Option Bool := none
  otherException : Option Bool := none
  stateBoilerJurisdiction : Option Bool := none
  kind : Option String := none
  fuel : Option String := none
  /-- Includes portable residential exercise spas. -/
  portableResidentialSpa : Option Bool := none
  /-- Determination by the floodplain administrator. -/
  floodHazard : Option Bool := none
  heaterFloodCompliant : Option Bool := none
  controlsFloodCompliant : Option Bool := none
  instructionsFollowed : Option Bool := none
  plumbingCompliant : Option Bool := none
  /-- Applicable ORSC provisions beyond the separate checks here. -/
  otherOrscCompliant : Option Bool := none
  inAttic : Option Bool := none
  atticCompliant : Option Bool := none
  chapter24Compliant : Option Bool := none
  domestic : Option Bool := none
  ul174 : Option Bool := none
  ul732 : Option Bool := none
  chapter23Compliant : Option Bool := none
  srcc300 : Option Bool := none
  ul2523 : Option Bool := none
  ul726 : Option Bool := none
  ul1261 : Option Bool := none
  ul1995 : Option Bool := none
  csa236 : Option Bool := none
  deriving FromJson, ToJson, Inhabited

private def poolCheck : Check → Bool
  | .poolInstructions | .poolOil | .poolElectric | .heatPump => true
  | _ => false

/-- An affirmative review of either alternative suffices. Both routes
    must have a negative review to establish a deficiency. -/
private def pumpStandard (ul csa : Option Bool) : Option Finding := do
  if ul == some true || csa == some true then
    return .met "The reviewer confirmed UL 1995 or CSA C22.2 No. 236."
  guard (ul == some false && csa == some false)
  return .failed "The reviewer found deficiencies under both heat pump standards."

/-- Standard results belong to the reviewed service and heating method.
    A second route may indicate a combined system or a conflicting survey. -/
private def conflictingStandards (r : Record) (kind fuel : String) : Bool :=
  let water := kind == "water"
  (r.chapter24Compliant.isSome && !(water && fuel == "gas")) ||
  (r.ul174.isSome && !(water && fuel == "electric")) ||
  (r.ul732.isSome && !(water && fuel == "oil")) ||
  ((r.chapter23Compliant.isSome || r.srcc300.isSome) && !(water && fuel == "solar")) ||
  (r.ul2523.isSome && !(water && fuel == "solid")) ||
  (r.ul726.isSome && !(kind == "pool" && fuel == "oil")) ||
  (r.ul1261.isSome && (water || fuel != "electric")) ||
  ((r.ul1995.isSome || r.csa236.isSome) && (water || fuel != "heatPump"))

private def checkInstallation (k : Check) (r : Record) (kind fuel : String) : Option Finding := do
  if kind != "spa" && r.portableResidentialSpa == some true then
    return .review "Reconcile the heater service with the portable spa classification."
  if conflictingStandards r kind fuel then
    return .review "Reconcile the product reviews with the heater service and heating method."
  if poolCheck k then
    if kind == "water" then return .outside "This heater does not serve a pool or spa."
    if kind == "spa" then
      if ← r.portableResidentialSpa then
        return .review "Confirm the extent of the portable residential spa exception under M2006.1."
  else if kind != "water" then
    return .outside "Review pool and spa equipment separately from water heater service."
  match k with
  | .flood =>
    if !(← r.floodHazard) then
      if r.heaterFloodCompliant.isSome || r.controlsFloodCompliant.isSome then
        return .review "Reconcile the flood review with the administrator's hazard determination."
      return .outside "The administrator identified no applicable flood hazard."
    assess "The reviewer confirmed R322.1.6 protection for the heater and its controls."
      [(r.heaterFloodCompliant, "R322.1.6 heater protection"),
       (r.controlsFloodCompliant, "R322.1.6 control protection")]
  | .instructions | .poolInstructions =>
    assess "The reviewed installation follows the manufacturer's instructions."
      [(r.instructionsFollowed, "manufacturer installation requirements")]
  | .plumbing =>
    assess "The reviewer confirmed the plumbing and other applicable residential requirements."
      [(r.plumbingCompliant, "Plumbing Code review"), (r.otherOrscCompliant, "other applicable ORSC requirements")]
  | .attic =>
    if !(← r.inAttic) then
      if r.atticCompliant.isSome then return .review "Reconcile the attic review with the installation location."
      return .outside "The water heater is outside the attic."
    assess "The attic installation review confirms M1305.1.2."
      [(r.atticCompliant, "M1305.1.2 attic installation")]
  | .gas =>
    if fuel != "gas" then return .outside "This water heater uses a different heating method."
    assess "The reviewer confirmed Chapter 24 for this gas water heater."
      [(r.chapter24Compliant, "Chapter 24 gas requirements")]
  | .electric =>
    if fuel == "heatPump" then return .review "Resolve UL 174 applicability for the heat pump water heater."
    if fuel != "electric" then return .outside "This water heater uses a different heating method."
    if !(← r.domestic) then
      if r.ul174.isSome then return .review "Reconcile the UL 174 review with nondomestic service."
      return .outside "The electric water heater is outside domestic service."
    assess "The reviewer confirmed UL 174 for this domestic heater." [(r.ul174, "UL 174")]
  | .oil =>
    if fuel != "oil" then return .outside "This water heater uses a different heating method."
    assess "The reviewer confirmed UL 732 for this oil water heater." [(r.ul732, "UL 732")]
  | .solar =>
    if fuel != "solar" then return .outside "This water heater uses a different heating method."
    assess "The reviewer confirmed both solar thermal requirements."
      [(r.chapter23Compliant, "Chapter 23"), (r.srcc300, "SRCC 300")]
  | .solid =>
    if fuel != "solid" then return .outside "This water heater uses a different heating method."
    assess "The reviewer confirmed UL 2523 for this solid fuel heater." [(r.ul2523, "UL 2523")]
  | .poolOil =>
    if kind != "pool" || fuel != "oil" then return .outside "The UL 726 check is limited to oil pool heaters."
    assess "The reviewer confirmed UL 726 for this oil pool heater." [(r.ul726, "UL 726")]
  | .poolElectric =>
    if fuel == "heatPump" then return .review "Resolve UL 1261 applicability separately for a heat pump."
    if fuel != "electric" then return .outside "This pool or spa heater uses a different heating method."
    assess "The reviewer confirmed UL 1261 for this electric heater." [(r.ul1261, "UL 1261")]
  | .heatPump =>
    if fuel != "heatPump" then return .outside "The equipment is outside the pool and spa heat pump check."
    pumpStandard r.ul1995 r.csa236

def evaluate (k : Check) (r : Record) : Option Finding := do
  guard (r.recordConfirmed == some true && r.inventoryConfirmed == some true &&
    r.recordRef.any (fun ref => !ref.trimAscii.isEmpty))
  if ← r.stateBoilerJurisdiction then
    return .review "Refer the installation to the state boiler and pressure vessel program."
  if ← r.otherException then return .review "Resolve the claimed exception or alternate method."
  let kind ← r.kind
  let fuel ← r.fuel
  guard (["water", "pool", "spa"].contains kind)
  guard (["gas", "oil", "electric", "solar", "solid", "heatPump"].contains fuel)
  checkInstallation k r kind fuel

def metrics (_ : Check) (_ : Record) : Json := Json.mkObj []

theorem incomplete (k : Check) (r : Record) (h : r.inventoryConfirmed ≠ some true) :
    evaluate k r = none := by simp [evaluate, guard, h]

theorem unconfirmed (k : Check) (r : Record) (h : r.recordConfirmed ≠ some true) :
    evaluate k r = none := by simp [evaluate, guard, h]

theorem missing_reference (k : Check) (r : Record)
    (h : r.recordRef.any (fun ref => !ref.trimAscii.isEmpty) = false) :
    evaluate k r = none := by simp [evaluate, guard, h]

theorem jurisdiction_required (k : Check) (r : Record) (h : r.stateBoilerJurisdiction ≠ some false) :
    (evaluate k r).bind Finding.value = none := by
  cases e : r.stateBoilerJurisdiction with
  | none => simp [evaluate, guard, e]
  | some b =>
    cases b
    · exact False.elim (h e)
    · simp only [evaluate, guard, e]
      split <;> rfl

private theorem pump_failure (ul csa : Option Bool) :
    (pumpStandard ul csa).bind Finding.value = some 0 ↔ ul = some false ∧ csa = some false := by
  cases ul <;> cases csa <;> repeat' (rename_i b; cases b)
  all_goals decide

private def sample : Record := {
  recordRef := some "test", recordConfirmed := some true, inventoryConfirmed := some true,
  stateBoilerJurisdiction := some false, otherException := some false, kind := some "water",
  fuel := some "gas", instructionsFollowed := some true }

#guard (evaluate .instructions sample).bind Finding.value == some 1
#guard (evaluate .instructions { sample with recordRef := some "  " }).isNone
#guard (evaluate .instructions { sample with stateBoilerJurisdiction := none }).isNone
#guard (evaluate .instructions { sample with otherException := some true }).bind Finding.value == none
#guard (evaluate .gas { sample with chapter24Compliant := some true, ul174 := some true }).bind Finding.value == none
#guard (evaluate .flood { sample with floodHazard := some true, heaterFloodCompliant := some true }).isNone
#guard (evaluate .flood { sample with
  floodHazard := some true, heaterFloodCompliant := some true,
  controlsFloodCompliant := some false }).bind Finding.value == some 0
#guard (evaluate .solar { sample with fuel := some "solar", srcc300 := some true }).isNone
#guard (evaluate .solar { sample with
  fuel := some "solar", srcc300 := some true,
  chapter23Compliant := some true }).bind Finding.value == some 1

private def spa : Record := { sample with
  kind := some "spa", fuel := some "heatPump",
  portableResidentialSpa := some false, csa236 := some true }

#guard (evaluate .heatPump spa).bind Finding.value == some 1
#guard (evaluate .heatPump { spa with portableResidentialSpa := none }).isNone
#guard (evaluate .heatPump { spa with portableResidentialSpa := some true }).bind Finding.value == none
#guard (evaluate .heatPump { spa with csa236 := some false }).isNone
#guard (evaluate .heatPump { spa with csa236 := some false, ul1995 := some false }).bind Finding.value == some 0
#guard (evaluate .heatPump { spa with csa236 := none, ul1995 := some true }).bind Finding.value == some 1

end Oregon.Building.ResidentialHeater
