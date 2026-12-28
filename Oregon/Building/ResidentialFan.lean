import Oregon.Building.Garage

/-! 2026 ORSC N1105.6–7. A listed operating point pairs concurrent
    flow and power. A complete list is needed to establish a shortfall. -/
namespace Oregon.Building.ResidentialFan
open Lean Equipment
open Garage (Reading)

inductive Check where
  | efficacy | supply
  deriving DecidableEq

structure Point where
  flowMilliCfm : Option Reading := none
  powerMilliW : Option Reading := none
  procedure : Option String := none
  listed : Option Bool := none
  outdoorTotal : Option Bool := none
  deriving FromJson, ToJson, Inhabited

structure Record where
  recordRef : Option String := none
  recordConfirmed : Option Bool := none
  inventoryConfirmed : Option Bool := none
  prescriptive : Option Bool := none
  service : Option String := none
  kind : Option String := none
  centralSupply : Option Bool := none
  points : Option (List Point) := none
  deriving FromJson, ToJson, Inhabited

def minimumTenths (kind : String) (flow : Nat) : Option Nat :=
  match kind with
  | "hrv" | "erv" => some 17
  | "balanced" => some 16
  | "inline" => some 38
  | "otherExhaust" => some (if flow < 90000 then 28 else if flow < 200000 then 35 else 40)
  | _ => none

structure Pair where
  flow : Reading
  power : Reading
  minimum : Nat

def Pair.result (x : Pair) : Finding :=
  if x.power.high * x.minimum ≤ x.flow.low * 10 then
    .met "A listed operating point meets the efficiency target."
  else if x.flow.high * 10 < x.power.low * x.minimum then
    .failed "The listed operating point falls short."
  else .review "Resolve the rating uncertainty near the efficiency target."

theorem pair_sound (x : Pair) (s : String) (ok : x.result = .met s)
    (flow power : Nat) (hf : x.flow.low ≤ flow) (hp : power ≤ x.power.high) :
    power * x.minimum ≤ flow * 10 := by
  unfold Pair.result at ok
  split at ok
  · rename_i h
    exact Nat.le_trans (Nat.mul_le_mul_right _ hp) (Nat.le_trans h (Nat.mul_le_mul_right _ hf))
  · split at ok <;> contradiction

def pointResult (kind : String) (p : Point) : Option Finding := do
  guard (p.listed == some true)
  let recovery := kind == "hrv" || kind == "erv"
  if recovery || kind == "balanced" then guard (p.outdoorTotal == some true)
  let expected := if recovery then "CSA C439" else "AMCA 210/ASHRAE 51"
  if (← p.procedure) != expected then return .review "Verify the rating procedure for this system type."
  let flow ← p.flowMilliCfm
  let power ← p.powerMilliW
  guard (flow.low > 0 && power.low > 0)
  let minimum ← minimumTenths kind flow.low
  if minimumTenths kind flow.high != some minimum then
    return .review "Resolve which airflow band applies to this point."
  return (Pair.mk flow power minimum).result

def evaluate (k : Check) (r : Record) : Option Finding := do
  guard (r.recordConfirmed == some true && r.inventoryConfirmed == some true &&
    r.recordRef.any (fun ref => !ref.trimAscii.isEmpty))
  if !(← r.prescriptive) then return .review "Verify the energy compliance path."
  let service ← r.service
  if !["bathroom","wholeHouse","both"].contains service then
    return .review "Confirm bathroom exhaust or whole-house service."
  if k == .supply then
    if service == "bathroom" then return .outside "Check whole-house ventilation supply separately."
    if ← r.centralSupply then
      return .failed "The ventilation supply relies on the central furnace or air handler."
    return .met "No central furnace or air handler supplies the reviewed whole-house ventilation."
  let kind ← r.kind
  if (minimumTenths kind 0).isNone then return .review "Classify the fan or balanced system."
  let points ← r.points
  guard (!points.isEmpty)
  let results := points.map (pointResult kind)
  if results.any (fun x => (x.bind Finding.value) == some 1) then
    return .met "A listed operating point meets the efficiency target."
  guard (!results.any Option.isNone)
  if results.all (fun x => (x.bind Finding.value) == some 0) then
    return .failed "Every listed rating falls short for its airflow and system type."
  return .review "Resolve the remaining rating points before judging the fan."

def metrics (k : Check) (r : Record) : Json :=
  if k == .supply then Json.mkObj []
  else
    let points := r.points.getD []
    Json.mkObj [("ratings", toJson (points.map fun p =>
      Json.mkObj [("flowMilliCfm", toJson p.flowMilliCfm), ("powerMilliW", toJson p.powerMilliW),
        ("meets", toJson ((r.kind.bind (pointResult · p)).bind Finding.value))]))]

end Oregon.Building.ResidentialFan
