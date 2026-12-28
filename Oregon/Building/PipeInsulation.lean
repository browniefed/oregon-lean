import Oregon.Building.Measurement

/-! 2026 ORSC N1106, Chapter 11 p. 16. One segment with a uniform
    surveyed insulation rating. Temperature inputs are signed. -/
namespace Oregon.Building.PipeInsulation
open Lean Equipment
open Garage (Reading)
open Measurement (Range)

inductive Check where
  | mechanical | water | heater | shield | tape
  deriving DecidableEq

structure Temperature where
  value : Int
  error : Nat
  deriving FromJson, ToJson, Inhabited

structure Record where
  recordRef : Option String := none
  recordConfirmed : Option Bool := none
  inventoryConfirmed : Option Bool := none
  prescriptive : Option Bool := none
  service : Option String := none
  basis : Option String := none
  lowMilli : Option Temperature := none
  highMilli : Option Temperature := none
  outsideConditioned : Option Bool := none
  recirculating : Option Bool := none
  connection : Option String := none
  connectionVerified : Option Bool := none
  startUm : Option Reading := none
  uniformConfirmed : Option Bool := none
  milliR : Option Reading := none
  weatherExposed : Option Bool := none
  damageProtected : Option Bool := none
  solarShield : Option Bool := none
  adhesiveTape : Option Bool := none
  deriving FromJson, ToJson, Inhabited

def limits (r : Record) : Option Range := do
  guard (r.uniformConfirmed == some true)
  return ⟨← r.milliR,"milli-R",3000,none⟩

def thermal (r : Record) : Option Finding := do
  let low ← r.lowMilli
  let high ← r.highMilli
  let (cold,hot) ← match r.basis with
    | some "US" => some ((55000 : Int),(105000 : Int))
    | some "SI" => some (13000,40500)
    | _ => none
  if low.value > high.value then return .review "Reconcile the design fluid temperatures."
  if low.value + low.error < cold || high.value - high.error > hot then
    return (← limits r).decideReading
  if low.value - low.error ≥ cold && high.value + high.error ≤ hot then
    return .outside "The temperature range does not trigger this insulation check."
  return .review "Verify the temperature extremes before deciding applicability."

def distance (r : Record) : Option Nat :=
  match r.basis with
  | some "US" => some 2438400
  | some "SI" => some 2438000
  | _ => none

def evaluate (k : Check) (r : Record) : Option Finding := do
  guard (r.recordConfirmed == some true && r.inventoryConfirmed == some true &&
    r.recordRef.any (fun ref => !ref.trimAscii.isEmpty))
  if !(← r.prescriptive) then return .review "Verify the applicable residential energy path."
  if k == .shield || k == .tape then
    if !(← r.weatherExposed) then return .outside "No weather-exposed insulation was identified."
    if k == .shield then
      return ← assess "Protection and solar shielding are verified."
        [(r.damageProtected,"damage protection"),(r.solarShield,"solar shielding")]
    return ← assess "The protection system avoids adhesive tape."
      [(r.adhesiveTape.map (!·),"protection material")]
  let service ← r.service
  if !["mechanical","domestic","service"].contains service then
    return .review "Classify this pipe before applying the insulation rule."
  if k == .mechanical then
    if service != "mechanical" then return .outside "Check hot water piping separately."
    return ← thermal r
  if service == "mechanical" then return .outside "This check covers domestic and service water piping."
  if k == .water then
    if r.outsideConditioned != some true && r.recirculating != some true then
      guard (r.outsideConditioned.isSome && r.recirculating.isSome)
      return .outside "Check the initial heater length separately."
  else
    guard (r.connectionVerified == some true)
    let side ← r.connection
    if side == "none" then return .outside "This section is outside the heater connection runs."
    guard (side == "inlet" || side == "outlet")
    let start ← r.startUm
    let required ← distance r
    if start.low ≥ required then return .outside "The section starts beyond the initial insulation length."
    if start.high ≥ required then return .review "Verify the start distance from the heater."
  return (← limits r).decideReading

def metrics (k : Check) (r : Record) : Json :=
  if k == .shield || k == .tape then Json.mkObj []
  else
    let obj := Json.mkObj [("comparison",toJson (limits r))]
    if k == .heater then obj.setObjVal! "startUm" (toJson r.startUm) else obj

end Oregon.Building.PipeInsulation
