import Oregon.Building.EnergyLighting

/-! 2026 ORSC N1103 and N1107, pp. 7 and 16–17. Keep residential
    source alternatives distinct from the commercial efficacy checks. -/
namespace Oregon.Building.HomeLight
open Lean Equipment
open Garage (Reading)

inductive Check where
  | interior | exterior | notice | vacancy | manual
  deriving DecidableEq

structure Source where
  kind : Option String := none
  linearT8OrSmaller : Option Bool := none
  input : Option Reading := none
  flux : Option Reading := none
  deriving FromJson, ToJson, Inhabited

structure Record where
  recordRef : Option String := none
  recordConfirmed : Option Bool := none
  inventoryConfirmed : Option Bool := none
  prescriptive : Option Bool := none
  exterior : Option Bool := none
  permanent : Option Bool := none
  attached : Option Bool := none
  integrated : Option Bool := none
  input : Option Reading := none
  flux : Option Reading := none
  lamps : Option (List Source) := none
  room : Option String := none
  dimmer : Option Bool := none
  manualSwitch : Option Bool := none
  automatic : Option Bool := none
  elapsedSeconds : Option Reading := none
  finalInspection : Option Bool := none
  writtenNotice : Option Bool := none
  deriving FromJson, ToJson, Inhabited

def rated (target : Nat) (input flux : Option Reading) : Option Bool := do
  let watts ← input
  let lumens ← flux
  guard (watts.low > 0)
  EnergyLighting.rating target watts lumens

def qualifies (lamp : Source) : Option Bool := do
  if rated 65 lamp.input lamp.flux == some true then return true
  let kind ← lamp.kind
  if ["LED","COMPACTFLUORESCENT"].contains kind then return true
  if kind == "FLUORESCENT" then
    if lamp.linearT8OrSmaller == some true then return true
  else if kind != "other" then return ← none
  let result := rated 65 lamp.input lamp.flux
  if kind == "FLUORESCENT" then guard lamp.linearT8OrSmaller.isSome
  result

def efficacy (r : Record) : Option Finding := do
  let whole := rated 45 r.input r.flux
  if r.integrated == some true || whole == some true then
    return .met "The integrated source or whole luminaire qualifies."
  let lamps ← r.lamps
  guard (!lamps.isEmpty)
  let results := lamps.map qualifies
  if results.all (· == some true) then return .met "Every installed lamp qualifies."
  guard (r.integrated == some false)
  if whole == some false && results.contains (some false) then
    return .failed "The source and luminaire alternatives both fall short."
  let watts ← r.input
  guard (watts.low > 0 && r.flux.isSome)
  for lamp in lamps do
    if (qualifies lamp).isNone then
      guard (lamp.kind == some "other" ||
        (lamp.kind == some "FLUORESCENT" && lamp.linearT8OrSmaller.isSome))
      guard ((← lamp.input).low > 0 && lamp.flux.isSome)
  return .review "Resolve uncertainty in the lamp or luminaire rating."

def evaluate (k : Check) (r : Record) : Option Finding := do
  guard (r.recordConfirmed == some true && r.inventoryConfirmed == some true &&
    r.recordRef.any (fun ref => !ref.trimAscii.isEmpty))
  if !(← r.prescriptive) then return .review "Confirm the residential energy path."
  if k == .notice then
    if !(← r.finalInspection) then return .review "Confirm delivery at final inspection."
    return ← assess "Written notice at final inspection is documented." [(r.writtenNotice,"notice")]
  let outside ← r.exterior
  if outside != (k == .exterior) then return .outside "Check the selected fixture location separately."
  if outside then
    if !(← r.attached) then return .outside "Review detached site lighting separately."
  else
    if !(← r.permanent) then return .outside "This fixture is not permanently installed."
  if k == .interior || k == .exterior then return ← efficacy r
  let room ← r.room
  if room == "other" then return .outside "The room is outside the specified lighting control group."
  if !["garage","unfinishedBasement","laundry","utility"].contains room then
    return .review "Verify the room classification."
  if k == .manual then
    return ← assess "Manual on and off control is documented." [(r.manualSwitch,"manual switching")]
  if r.dimmer == some true then return .met "A manual dimmer is available."
  if ← r.automatic then
    let delay ← r.elapsedSeconds
    if delay.high ≤ 1200 then return .met "Automatic shutoff is within the permitted time."
    if delay.low ≤ 1200 then return .review "Resolve the vacancy shutoff timing uncertainty."
  guard (r.dimmer == some false)
  return .failed "Neither lighting control option was met."

def metrics (k : Check) (r : Record) : Json :=
  if k == .vacancy && r.automatic == some true then
    Json.mkObj [("elapsedSeconds",toJson r.elapsedSeconds)]
  else if k == .interior || k == .exterior then
    Json.mkObj [("luminaireQualifies",toJson (rated 45 r.input r.flux)),
      ("lampResults",toJson (r.lamps.map (·.map qualifies)))]
  else Json.mkObj []

end Oregon.Building.HomeLight
