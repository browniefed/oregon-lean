import Oregon.Building.Measurement

/-! Selected criteria for an exemption claimed under 2025 ORS 480.525.
    A failed claim is not a safety finding. A met condition does not waive
    any permit, directed inspection, installation or construction requirement. -/
namespace Oregon.Building.Vessel
open Lean Equipment
open Garage (Reading)
open Measurement (Range)

inductive Check where
  | storage | instantaneous | small | assembly | lowPressure | farmBoiler | farmTank
  | beverageSmall | beverageLarge | beveragePortable
  deriving DecidableEq

structure Record where
  recordRef : Option String := none
  recordConfirmed : Option Bool := none
  inventoryConfirmed : Option Bool := none
  claimConfirmed : Option Bool := none
  equipment : Option String := none
  potableDesign : Option Bool := none
  waterOnly : Option Bool := none
  reliefApproved : Option Bool := none
  capacityMilliGal : Option Reading := none
  maxTempMilliF : Option Reading := none
  maxPressureMilliPsig : Option Reading := none
  inputBtuH : Option Reading := none
  onDemand : Option Bool := none
  noStorage : Option Bool := none
  volumeMilliFt3 : Option Reading := none
  operatingMilliPsig : Option Reading := none
  reliefDevice : Option Bool := none
  reliefValve : Option Bool := none
  asmeApproved : Option Bool := none
  maximumSettingMilliPsig : Option Reading := none
  publicAssembly : Option Bool := none
  boardAction : Option Bool := none
  singleDevice : Option Bool := none
  workingLimitMilliPsig : Option Reading := none
  reliefSetMilliPsig : Option Reading := none
  farm : Option Bool := none
  solelyAgricultural : Option Bool := none
  greenhouse : Option Bool := none
  beverageServiceTank : Option Bool := none
  portableBeverageTank : Option Bool := none
  productVolumeMilliFt3 : Option Reading := none
  deriving FromJson, ToJson, Inhabited

def ceiling (r : Reading) (unit : String) (n : Nat) : Range := ⟨r,unit,0,some n⟩

def screens (k : Check) (r : Record) : Option (List (String × Range)) := do
  match k with
  | .storage =>
    return [("capacity",ceiling (← r.capacityMilliGal) "milli-gal" 120000),
      ("water temperature",ceiling (← r.maxTempMilliF) "milli-F" 210000),
      ("gauge pressure",ceiling (← r.maxPressureMilliPsig) "milli-psig" 150000),
      ("heat input",ceiling (← r.inputBtuH) "Btu/h" 200000)]
  | .small | .assembly =>
    return [("volume",ceiling (← r.volumeMilliFt3) "milli-ft3" (if k == .assembly then 1500 else 5000)),
      ("operating pressure",ceiling (← r.operatingMilliPsig) "milli-psig" 150000),
      ("maximum setting",ceiling (← r.maximumSettingMilliPsig) "milli-psig" 150000)]
  | .farmBoiler => return [("operating pressure",ceiling (← r.operatingMilliPsig) "milli-psig" 15000)]
  | _ => return []

def checkLimits (k : Check) (r : Record) : Option Finding := do
  let limits ← screens k r
  for (label,x) in limits do
    if x.reading.low == 0 && label != "operating pressure" then return .review "Verify the equipment ratings and units."
    match x.decideReading with
    | .failed _ => return .failed s!"The {label} exceeds the claimed exemption criterion."
    | .met _ => pure ()
    | _ => return .review s!"Resolve uncertainty in the {label}."
  return .met "The listed criteria for this claim are documented. Confirm remaining duties separately."

/-- Subsection (3)(d). Operation is strictly below the threshold. The relief
    setting can equal the smaller ceiling. Use the least favorable bounds. -/
def low (op setting working : Reading) : Finding :=
  if working.low == 0 || setting.low == 0 then .review "Verify positive relief and working pressure ratings."
  else if op.low ≥ 15000 then .failed "Operating pressure is not below the exemption threshold."
  else if setting.low > min 15000 working.high then .failed "The relief setting exceeds a controlling ceiling."
  else if op.high < 15000 && setting.high ≤ min 15000 working.low then
    .met "The operating and relief pressure criteria are met. Installation duties remain."
  else .review "Resolve overlapping pressure intervals before relying on this claim."

theorem low_sound (op setting working : Reading) (why : String)
    (ok : low op setting working = .met why) :
    op.high < 15000 ∧ setting.high ≤ 15000 ∧ setting.high ≤ working.low := by
  unfold low at ok
  split at ok <;> try contradiction
  split at ok <;> try contradiction
  split at ok <;> try contradiction
  split at ok <;> try contradiction
  simp_all
  omega

/-- Subsection (4)(a) and (b) use product volume, independently of vessel
    volume. Only (a) includes equality at five cubic feet. -/
def beverageVolume (large : Bool) (product : Reading) : Finding :=
  if product.low == 0 then .review "Verify the positive product volume and its units."
  else if product.high ≤ 5000 then
    if large then .failed "Product volume is at most five cubic feet. The claim under (4)(b) fails."
    else .met "Product volume meets the five cubic foot limit in (4)(a)."
  else if product.low > 5000 then
    if large then .met "Product volume exceeds five cubic feet. Installation permits and installation inspections remain required under (4)(b)."
    else .failed "Product volume exceeds the five cubic foot limit for the claim under (4)(a)."
  else .review "Resolve product volume uncertainty at five cubic feet."

theorem beverage_small_sound (product : Reading) :
    ((beverageVolume false product).value = some 1 → product.high ≤ 5000) ∧
    ((beverageVolume false product).value = some 0 → product.low > 5000) := by
  unfold beverageVolume
  repeat' split
  all_goals simp_all [Finding.value]

theorem beverage_large_sound (product : Reading) :
    ((beverageVolume true product).value = some 1 → product.low > 5000) ∧
    ((beverageVolume true product).value = some 0 → product.high ≤ 5000) := by
  unfold beverageVolume
  repeat' split
  all_goals simp_all [Finding.value]

def evaluate (k : Check) (r : Record) : Option Finding := do
  guard (r.recordConfirmed == some true && r.inventoryConfirmed == some true &&
    r.recordRef.any (fun s => !s.trimAscii.isEmpty))
  if !(← r.claimConfirmed) then return .outside "This exemption has not been claimed."
  let equipment ← r.equipment
  let expected := match k with
    | .storage | .instantaneous => "domesticHeater"
    | .farmBoiler => "boiler"
    | .farmTank => "airTank"
    | _ => "pressureVessel"
  if equipment != expected then return .review "Reconcile the equipment classification with the claim."
  -- A known subsection (2) determination follows the vessel across overlapping claims.
  if equipment == "pressureVessel" && r.boardAction == some true then
    return .review "Review the board's inspection determination under subsection (2)."
  if r.reliefDevice == some false && (r.reliefValve == some true || r.reliefApproved == some true) then
    return .review "Reconcile the relief equipment evidence with the reported absence of a device."
  match k with
  | .instantaneous =>
    assess "The reviewed unit is an on-demand domestic heater without storage."
      [(r.onDemand,"instantaneous operation"),(r.noStorage,"absence of a storage tank")]
  | .storage =>
    let conditions ← assess "Heater design conditions confirmed."
      [(r.potableDesign,"potable water design"),(r.waterOnly,"water-only contents"),
       (r.reliefApproved,"approved relief device")]
    if conditions.value != some 1 then return conditions
    checkLimits k r
  | .small | .assembly =>
    if k == .assembly then
      guard (r.boardAction == some false)
      if !(← r.publicAssembly) then return .failed "The claimed public assembly location is absent."
    let conditions ← assess "Vessel prerequisites confirmed."
      [(r.reliefValve,"relief valve"),(r.asmeApproved,"adopted ASME approval")]
    if conditions.value != some 1 then return conditions
    checkLimits k r
  | .lowPressure =>
    if !(← r.reliefDevice) then return .failed "The claim requires a pressure relief device."
    if !(← r.singleDevice) then return .review "Review the complete multi-device configuration."
    return low (← r.operatingMilliPsig) (← r.reliefSetMilliPsig) (← r.workingLimitMilliPsig)
  | .farmBoiler | .farmTank =>
    let conditions ← assess "Farm location and use verified."
      [(r.farm,"farm location"),(r.solelyAgricultural,"exclusive agricultural use")]
    if conditions.value != some 1 then return conditions
    if k == .farmBoiler then
      if ← r.greenhouse then return .failed "The boiler serves a greenhouse."
    checkLimits k r
  | .beverageSmall | .beverageLarge =>
    if !(← r.beverageServiceTank) then
      return .failed "The claimed exemption requires a beverage service tank."
    if k == .beverageLarge then
      if ← r.portableBeverageTank then
        return .failed "Portable beverage tanks fall under (4)(c). The claim under (4)(b) fails."
    return beverageVolume (k == .beverageLarge) (← r.productVolumeMilliFt3)
  | .beveragePortable =>
    if !(← r.portableBeverageTank) then
      return .failed "The claim under (4)(c) requires a portable beverage tank."
    return .met "The portable beverage tank qualifies under (4)(c) regardless of product volume."

theorem missing_claim (k : Check) (r : Record) (h : r.claimConfirmed = none) :
    evaluate k r = none := by
  unfold evaluate
  simp [h, guard]

def metrics (k : Check) (r : Record) : Json :=
  match k with
  | .beverageSmall | .beverageLarge =>
    Json.mkObj ([("beverageServiceTank", toJson r.beverageServiceTank),
      ("productVolumeMilliFt3", toJson r.productVolumeMilliFt3)] ++
      if k == .beverageLarge then [("portableBeverageTank", toJson r.portableBeverageTank)] else [])
  | .beveragePortable => Json.mkObj [("portableBeverageTank", toJson r.portableBeverageTank)]
  | .lowPressure =>
    Json.mkObj [("operatingMilliPsig",toJson r.operatingMilliPsig),
      ("reliefSetMilliPsig",toJson r.reliefSetMilliPsig),
      ("workingLimitMilliPsig",toJson r.workingLimitMilliPsig)]
  | _ => Json.mkObj [("ratings", Json.mkObj (((screens k r).getD []).map fun (n,v) => (n, toJson v)))]

end Oregon.Building.Vessel
