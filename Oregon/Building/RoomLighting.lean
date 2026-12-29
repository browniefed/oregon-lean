import Oregon.Building.Garage

/-! Oregon BCD simplified worksheet, interior controls, pages 2–4.
    One reviewed room, or the entire covered area served by one garage device.
    Control settings come from the reviewed sequence, never from lamp geometry. -/
namespace Oregon.Building.RoomLighting
open Lean Equipment
open Garage (Reading)

inductive Check where
  | officeShutoff | officeManual | officeSensor | officeTravel | officeGarage
  | retailShutoff | retailSales | retailSensor | retailDaylight | retailTravel | retailGarage
  | schoolShutoff | schoolSensor | schoolTravel | schoolGarage
  deriving DecidableEq

structure Record where
  recordRef : Option String := none
  recordConfirmed : Option Bool := none
  inventoryConfirmed : Option Bool := none
  newBuilding : Option Bool := none
  methodConfirmed : Option Bool := none
  alternateOrException : Option Bool := none
  areaConfirmed : Option Bool := none
  useClass : Option String := none
  room : Option String := none
  fixtureCount : Option Nat := none
  areaMm2 : Option Reading := none
  inputMilliW : Option Reading := none
  automaticSpaceOff : Option Bool := none
  manualOff : Option Bool := none
  sensorMode : Option String := none
  reductionBps : Option Reading := none
  delaySeconds : Option Reading := none
  buildingVacancyOff : Option Bool := none
  singleDeviceConfirmed : Option Bool := none
  salesAutomatic : Option Bool := none
  otherLightingOff : Option Bool := none
  toplighting : Option Bool := none
  continuousDimming : Option Bool := none
  deriving FromJson, ToJson, Inhabited

def useFor : Check → String
  | .officeShutoff | .officeManual | .officeSensor | .officeTravel | .officeGarage => "office"
  | .retailShutoff | .retailSales | .retailSensor | .retailDaylight | .retailTravel
  | .retailGarage => "retail"
  | _ => "school"

def ordinary (use room : String) : Bool :=
  ["office","conference","meeting","storage","break","restroom"].contains room ||
  match use with
  | "office" => ["classroom","training"].contains room
  | "retail" => ["training","utility","stock","dressing","fitting","locker","sales"].contains room
  | "school" => ["classroom","library","gym","cafeteria"].contains room
  | _ => false

/-- One square foot is exactly 9290304 hundredths of a square millimetre.
    The low-load allowance discharges only the individual space shutoff check. -/
def lowLoad (p a : Reading) : Finding :=
  if 9290304 * p.high ≤ 2000 * a.low then .met "The low-load allowance covers space shutoff."
  else if 9290304 * p.low > 2000 * a.high then .failed "The load requires automatic space shutoff."
  else .review "Resolve uncertainty in the space shutoff allowance."

theorem low_load_sound (p a : Reading) (w f : Nat)
    (hp : p.low ≤ w ∧ w ≤ p.high) (ha : a.low ≤ f ∧ f ≤ a.high) :
    ((lowLoad p a).value = some 1 → 9290304*w ≤ 2000*f) ∧
    ((lowLoad p a).value = some 0 → 9290304*w > 2000*f) := by
  unfold lowLoad
  repeat' split
  all_goals simp_all [Finding.value] <;> omega

def reduction (r : Record) (minimum : Nat) : Option Finding := do
  let x ← r.reductionBps
  guard (x.high ≤ 10000 && x.error ≤ x.value)
  if x.low ≥ minimum then return .met "The reviewed control provides the required reduction."
  if x.high < minimum then return .failed "The control leaves too much power on."
  return .review "Resolve the reduction interval."

def sensor (use room : String) (area : Reading) (mode : String) : Finding :=
  if mode == "none" then .failed "The space lacks an occupant sensor."
  else if mode == "manual" then .met "The sensor requires a manual start."
  else if room == "restroom" || (use == "school" && ["gym","cafeteria"].contains room) ||
      (use == "retail" && ["stock","dressing","fitting","locker"].contains room) then
    .met "The sensor covers this room type."
  else if use == "office" && room == "office" && area.low > 13935456 then
    .met "The larger office allows automatic start."
  else if use == "office" && room == "office" && area.high > 13935456 then
    .review "Confirm which office area band applies."
  else .failed "This room requires a manual start."

def timed (r : Record) (garage : Bool) (a : Reading) : Option Finding := do
  if garage then
    guard (r.singleDeviceConfirmed == some true)
    if a.low > 334450944 then return .failed "The device controls too much covered garage area."
    if a.high > 334450944 then return .review "Resolve the device coverage boundary."
  let mode ← r.sensorMode
  if mode == "none" then return .failed "Occupant sensing is missing."
  if !garage then
    if !(← r.buildingVacancyOff) then return .failed "Building vacancy leaves circulation lighting on."
  let delay ← r.delaySeconds
  guard (delay.value ≥ delay.error)
  if delay.low > 900 then return .failed "The inactivity delay is too long."
  if delay.high > 900 then return .review "Resolve timing uncertainty."
  reduction r 5000

def evaluate (k : Check) (r : Record) : Option Finding := do
  guard (r.recordConfirmed == some true && r.inventoryConfirmed == some true &&
    r.methodConfirmed == some true && r.areaConfirmed == some true &&
    r.recordRef.any (fun ref => !ref.trimAscii.isEmpty))
  if !(← r.newBuilding) then return .review "Resolve existing building work separately."
  if ← r.alternateOrException then return .review "Review exceptions or other methods."
  let use ← r.useClass
  let room ← r.room
  if use != useFor k then return .review "Confirm the building use and worksheet."
  let regular := ordinary use room
  let travel := room == "stair" || room == "corridor"
  let garage := room == "coveredGarage"
  if !(regular || travel || garage) then return .review "Resolve this room type separately."
  let a ← r.areaMm2
  let p ← r.inputMilliW
  guard (a.low > 0 && p.low > 0 && (← r.fixtureCount) > 0)
  if r.sensorMode.any (fun m => !["manual","auto","none"].contains m) then
    return .review "Confirm the occupant sensor mode."
  let other := Finding.outside "A different room category uses this control."
  match k with
  | .officeShutoff | .retailShutoff | .schoolShutoff =>
    if garage then return other
    let allowance := lowLoad p a
    if allowance.value == some 1 then return allowance
    if ← r.automaticSpaceOff then return .met "Automatic shutoff covers the space."
    return allowance
  | .officeManual =>
    if !regular then return other
    if !(← r.manualOff) then return .failed "The occupant lacks manual shutoff."
    reduction r 5000
  | .officeSensor | .retailSensor | .schoolSensor =>
    if !regular || room == "sales" then return other
    return sensor use room a (← r.sensorMode)
  | .retailDaylight =>
    if !regular then return other
    if !(← r.toplighting) then return .outside "No toplighting in this retail space."
    if ← r.continuousDimming then return .met "Continuous daylight response is documented."
    return .failed "The toplit space lacks continuous daylight response."
  | .retailSales =>
    if room != "sales" then return other
    if !(← r.salesAutomatic) then return .failed "The general lighting reduction is not automatic."
    if !(← r.otherLightingOff) then return .failed "Other lighting stays on outside business hours."
    reduction r 7500
  | .officeTravel | .retailTravel | .schoolTravel =>
    if !travel then return other
    timed r false a
  | .officeGarage | .retailGarage | .schoolGarage =>
    if !garage then return other
    timed r true a

theorem missing_inventory (k : Check) (r : Record) (h : r.inventoryConfirmed ≠ some true) :
    evaluate k r = none := by simp [evaluate, guard, h]

def metrics (_ : Check) (r : Record) : Json :=
  Json.mkObj [("inputMilliW",toJson r.inputMilliW), ("areaMm2",toJson r.areaMm2),
    ("fixtureCount",toJson r.fixtureCount), ("reductionBps",toJson r.reductionBps),
    ("delaySeconds",toJson r.delaySeconds)]

end Oregon.Building.RoomLighting
