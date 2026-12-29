import Oregon.Building.Equipment

/-! 2026 ORSC N1105.4.1.3. A configuration review and an observation of
    supplemental operation answer separate questions about a heat pump. -/
namespace Oregon.Building.SupplementalHeat
open Lean Equipment

inductive Check where
  | lockout | event
  deriving DecidableEq

structure Record where
  recordRef : Option String := none
  recordConfirmed : Option Bool := none
  inventoryConfirmed : Option Bool := none
  prescriptive : Option Bool := none
  heatPump : Option Bool := none
  backup : Option String := none
  inhibitsWhenAdequate : Option Bool := none
  operating : Option Bool := none
  shortfall : Option Bool := none
  defrost : Option Bool := none
  cycleFault : Option Bool := none
  thermostatFault : Option Bool := none
  utilityResponse : Option Bool := none
  deriving FromJson, ToJson, Inhabited

def triggers (r : Record) :=
  [r.shortfall, r.defrost, r.cycleFault, r.thermostatFault, r.utilityResponse]

/-- One documented trigger suffices. A negative decision requires a complete log. -/
def eventResult (r : Record) : Option Finding := do
  if !(← r.operating) then return .outside "No supplemental heating event was observed."
  if (triggers r).contains (some true) then
    return .met "The observation identifies a qualifying trigger."
  if (triggers r).all (· == some false) then
    return .failed "Backup heat operated without a qualifying trigger."
  none

theorem event_without_trigger (r : Record) (s : String)
    (h : eventResult r = some (.failed s)) :
    (triggers r).all (· == some false) = true := by
  by_cases hn : (triggers r).all (· == some false) = true
  · exact hn
  cases hOp : r.operating with
  | none => simp [eventResult, hOp] at h
  | some b =>
    cases b <;> simp [eventResult, hOp, hn] at h <;> split at h <;> contradiction

def evaluate (k : Check) (r : Record) : Option Finding := do
  guard (r.recordConfirmed == some true && r.inventoryConfirmed == some true &&
    r.recordRef.any (fun ref => !ref.trimAscii.isEmpty))
  if !(← r.prescriptive) then return .review "Confirm requirements under the elected compliance path."
  if !(← r.heatPump) then return .outside "The reviewed system is not a heat pump."
  match ← r.backup with
  | "none" => return .outside "No supplemental heat is installed."
  | "resistance" | "fuelGas" | "liquidFuel" =>
    match k with
    | .lockout =>
      assess "The controls inhibit backup heat under adequate normal operation."
        [(r.inhibitsWhenAdequate, "supplemental heat lockout")]
    | .event => eventResult r
  | _ => return .review "Resolve the backup source classification."

theorem missing_record (k : Check) (r : Record) (h : r.recordConfirmed = none) :
    evaluate k r = none := by simp [evaluate, h, guard]

def metrics (k : Check) (r : Record) : Json :=
  if k == .lockout then Json.mkObj [("inhibitsWhenAdequate", toJson r.inhibitsWhenAdequate)]
  else Json.mkObj [("qualifyingTrigger", toJson ((triggers r).contains (some true)))]

private def sample : Record :=
  { recordRef := some "Reviewed", recordConfirmed := some true, inventoryConfirmed := some true,
    prescriptive := some true, heatPump := some true, backup := some "resistance",
    operating := some true, inhibitsWhenAdequate := some false }

#guard (evaluate .event sample).isNone
#guard (evaluate .lockout sample).bind Finding.value == some 0
#guard (evaluate .event { sample with defrost := some true }).bind Finding.value == some 1
#guard (evaluate .event { sample with
  shortfall := some true, utilityResponse := some true,
  backup := some "fuelGas" }).bind Finding.value == some 1
#guard (evaluate .event { sample with
  cycleFault := some false, thermostatFault := some false,
  shortfall := some false, defrost := some false, utilityResponse := some false,
  backup := some "liquidFuel" }).bind Finding.value == some 0
end Oregon.Building.SupplementalHeat
