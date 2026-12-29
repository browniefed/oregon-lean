import Oregon.Building.Measurement

/-! Selected 2026 OPSC installation conditions. BCD change summary, pages 33, 34, 39 and 48.
    Evidence is supplied per installed assembly, including its complete discharge path. -/
namespace Oregon.Building.PlumbingSafety
open Lean Equipment
open Garage (Reading)

inductive Check where
  | restraint | upper | lower | controls
  | strapMaterial | washers | woodPenetration | anchorLength
  | basin | depth | diameter | drain
  | bore | unobstructed | material | receiving | termination | endPoint | hazards
  | standpipe | trap | access | room
  deriving DecidableEq

structure Record where
  recordRef : Option String := none
  recordConfirmed : Option Bool := none
  inventoryConfirmed : Option Bool := none
  service : Option String := none
  unitBasis : Option String := none
  dwelling : Option String := none
  seismicCategory : Option String := none
  restraint : Option String := none
  bcdStrapMethod : Option Bool := none
  metalOrEquivalent : Option Bool := none
  washersVerified : Option Bool := none
  connector : Option String := none
  minPenetrationUm : Option Reading := none
  minAnchorLengthUm : Option Reading := none
  resistanceVerified : Option Bool := none
  tankHeightUm : Option Reading := none
  upperUm : Option Reading := none
  lowerUm : Option Reading := none
  controlsGapUm : Option Reading := none
  locationOrDamageTrigger : Option Bool := none
  replacement : Option Bool := none
  existingPanOrDrain : Option Bool := none
  bothExisting : Option Bool := none
  panUnderHeater : Option Bool := none
  watertight : Option Bool := none
  corrosionResistant : Option Bool := none
  panDepthUm : Option Reading := none
  drainDiameterUm : Option Reading := none
  approvedLocation : Option Bool := none
  readilyVisible : Option Bool := none
  ratedForHeater : Option Bool := none
  approvedLiquid : Option Bool := none
  /-- Compare nominal size designations on a common scale through the receiving flood level. -/
  sizesComparable : Option Bool := none
  outletSizeUm : Option Reading := none
  minimumSizeUm : Option Reading := none
  noValves : Option Bool := none
  noObstructions : Option Bool := none
  noIsolation : Option Bool := none
  asmeConforming : Option Bool := none
  temperatureAdequate : Option Bool := none
  useApproved : Option Bool := none
  independentGravity : Option Bool := none
  destination : Option String := none
  exteriorHeightUm : Option Reading := none
  down : Option Bool := none
  plainEnd : Option Bool := none
  observable : Option Bool := none
  injuryAvoided : Option Bool := none
  damageAvoided : Option Bool := none
  noTraps : Option Bool := none
  freezeProtected : Option Bool := none
  standpipeHeightUm : Option Reading := none
  trapHeightUm : Option Reading := none
  trapAboveFloor : Option Bool := none
  receptorApproved : Option Bool := none
  splashFloodProtected : Option Bool := none
  inspectionAndCleaning : Option Bool := none
  room : Option String := none
  washerInRoom : Option Bool := none
  inCabinet : Option Bool := none
  cabinetOpening : Option Bool := none
  deriving FromJson, ToJson, Inhabited

def limits (k : Check) (r : Record) : Option Measurement.Range := do
  let si ← match ← r.unitBasis with
    | "US" => some false
    | "SI" => some true
    | _ => none
  let value (us metric : Nat) := if si then metric * 1000 else us
  match k with
  | .controls => return ⟨← r.controlsGapUm,"um",value 101600 102,none⟩
  | .depth => return ⟨← r.panDepthUm,"um",value 38100 38,none⟩
  | .diameter => return ⟨← r.drainDiameterUm,"um",value 19050 20,none⟩
  | .termination => return ⟨← r.exteriorHeightUm,"um",value 152400 152,some (value 609600 610)⟩
  | .standpipe => return ⟨← r.standpipeHeightUm,"um",value 457200 457,some 762000⟩
  | .trap => return ⟨← r.trapHeightUm,"um",value 152400 152,some (value 457200 457)⟩
  | _ => none

/-- Retain thirds exactly, including where height is not divisible by three. -/
def third (upper : Bool) (h z : Reading) : Finding :=
  if z.error > z.value || z.high > h.low then .review "Reconcile the strap datum with the tank height."
  else if (if upper then 2*h.high ≤ 3*z.low else 3*z.high ≤ h.low) then
    .met "The strap elevation is within the selected third."
  else if (if upper then 3*z.high < 2*h.low else h.high < 3*z.low) then
    .failed "The strap elevation is outside the selected third."
  else .review "Resolve elevation uncertainty near the boundary of the selected third."

theorem upper_sound (h z : Reading) (height point : Nat) (hh : height ≤ h.high) (hz : z.low ≤ point)
    (ok : (third true h z).value = some 1) : 2 * height ≤ 3 * point := by
  simp only [third, ite_true] at ok
  split at ok
  · contradiction
  split at ok
  · omega
  split at ok <;> contradiction

theorem lower_sound (h z : Reading) (height point : Nat) (hh : h.low ≤ height) (hz : point ≤ z.high)
    (ok : (third false h z).value = some 1) : 3 * point ≤ height := by
  simp only [third, Bool.false_eq_true, ite_false] at ok
  split at ok
  · contradiction
  split at ok
  · omega
  split at ok <;> contradiction

/-- BCD record 58. Its PDF says 15-03, while the index says 15-02.
    Compare only the selected installation detail, using the minimum over
    the entire attachment inventory. Other fasteners require separate review. -/
def strapReading (k : Check) (r : Record) : Option Measurement.Range := do
  let x ← match k with
    | .woodPenetration => r.minPenetrationUm
    | .anchorLength => r.minAnchorLengthUm
    | _ => none
  return ⟨x, "um", 38100, none⟩

def hardware (k : Check) (r : Record) : Option Finding := do
  if !(← r.bcdStrapMethod) then return .outside "Review the selected restraint detail separately."
  match k with
  | .strapMaterial =>
    assess "The strap material is documented as acceptable."
      [(r.metalOrEquivalent, "metal tape or equivalent restraint material")]
  | .washers =>
    assess "The inspection confirms washers throughout the connection inventory."
      [(r.washersVerified, "washers at strap connectors")]
  | .woodPenetration | .anchorLength =>
    let connector ← r.connector
    if connector != "woodScrew12" && connector != "concreteAnchorQuarter" then
      return .review "Verify this other or mixed attachment method separately."
    if (k == .woodPenetration) != (connector == "woodScrew12") then
      return .outside "This comparison belongs to the other attachment method."
    return (← strapReading k r).decideReading
  | _ => none

theorem missing_hardware_method (k : Check) (r : Record) (h : r.bcdStrapMethod = none) :
    hardware k r = none := by simp [hardware, h]

def tank (k : Check) (r : Record) : Option Finding := do
  let attachment := [Check.strapMaterial,.washers,.woodPenetration,.anchorLength].contains k
  if attachment || [Check.restraint,.upper,.lower,.controls].contains k then
    let dwelling ← r.dwelling
    let cat ← r.seismicCategory
    guard (["oneOrTwoFamily","townhouse","other"].contains dwelling)
    guard (["A","B","C","D","D0","D1","D2","E","F"].contains cat)
    if (dwelling == "oneOrTwoFamily" && ["B","C"].contains cat) ||
        (dwelling == "townhouse" && cat == "B") then
      return .outside "The stated dwelling and seismic category have a restraint exception."
    let mode ← r.restraint
    guard (["anchor","straps","none"].contains mode)
    if k == .restraint then
      if mode == "none" then return .failed "No seismic restraint is documented as installed."
      assess "The restraint and horizontal resistance are confirmed."
        [(r.resistanceVerified,"horizontal resistance")]
    else
      if mode == "none" then return .review "Resolve the missing restraint before checking the strap layout."
      if mode != "straps" then return .outside "Review the restraint method separately."
      if attachment then return ← hardware k r
      if k == .controls then return (← limits k r).decideReading
      let h ← r.tankHeightUm
      guard (h.value > 0)
      if h.low == 0 then return .review "Refine the heater height interval."
      let z ← if k == .upper then r.upperUm else r.lowerUm
      return third (k == .upper) h z
  else
    if r.locationOrDamageTrigger == some false then return .outside "No pan trigger was identified."
    if ← r.replacement then
      if !(← r.existingPanOrDrain) then
        if r.bothExisting == some true then return .review "Reconcile the pan and drain history."
        return .outside "The replacement exception applies."
      if r.bothExisting != some true then
        return .review "Resolve the replacement scope where the pan and drain history differs or is incomplete."
    guard (r.locationOrDamageTrigger == some true)
    match k with
    | .basin =>
      assess "The reviewed pan installation meets the selected conditions."
        [(r.panUnderHeater,"placement"),(r.watertight,"water retention"),
         (r.corrosionResistant,"corrosion resistance")]
    | .drain =>
      assess "The reviewed pan drain destination and material meet the selected conditions."
        [(r.approvedLocation,"destination"),(r.readilyVisible,"visibility"),
         (r.ratedForHeater,"temperature rating"),(r.approvedLiquid,"liquid compatibility")]
    | _ => return (← limits k r).decideReading

def relief (k : Check) (r : Record) : Option Finding := do
  match k with
  | .bore =>
    guard (r.sizesComparable == some true)
    let outlet ← r.outletSizeUm
    let pipe ← r.minimumSizeUm
    guard (pipe.value > 0 && outlet.value > 0)
    if pipe.low == 0 || outlet.low == 0 then return .review "Refine the size measurement intervals."
    if pipe.low ≥ outlet.high then return .met "The minimum discharge size covers the outlet size."
    if pipe.high < outlet.low then return .failed "The discharge path narrows below the outlet size."
    return .review "Resolve overlapping size intervals."
  | .unobstructed =>
    assess "An uninterrupted path is documented."
      [(r.noValves,"valves"),(r.noObstructions,"obstructions"),(r.noIsolation,"isolation")]
  | .material =>
    if r.asmeConforming == some true then return .met "The alternative material standard is confirmed."
    if r.temperatureAdequate == some true && r.useApproved == some true then
      return .met "The operating temperature and approval are confirmed."
    guard (r.asmeConforming == some false)
    assess "The pipe material is suitable." [(r.temperatureAdequate,"temperature rating"),(r.useApproved,"approval")]
  | .receiving =>
    let target ← r.destination
    guard (["drainAirGap","onGradeConcreteGarage","exterior","heaterPan","other"].contains target)
    assess "The reviewed gravity discharge and receptor meet this condition."
      [(r.independentGravity,"independent gravity flow"),
       (some (!["heaterPan","other"].contains target),"destination")]
  | .termination =>
    let target ← r.destination
    guard (["drainAirGap","onGradeConcreteGarage","exterior","heaterPan","other"].contains target)
    if target != "exterior" then return .outside "This height applies only at an exterior outlet."
    return (← limits k r).decideReading
  | .endPoint =>
    assess "The outlet orientation, finish and visibility are confirmed."
      [(r.down,"outlet direction"),(r.plainEnd,"threads"),(r.observable,"visibility")]
  | .hazards =>
    assess "The discharge hazard review is complete."
      [(r.injuryAvoided,"injury protection"),(r.damageAvoided,"damage protection"),
       (r.noTraps,"trapping"),(r.freezeProtected,"freeze protection")]
  | _ => none

def washer (k : Check) (r : Record) : Option Finding := do
  match k with
  | .room =>
    let room ← r.room
    guard (["general","bath","toilet","closet","storeroom","restricted"].contains room)
    if ← r.inCabinet then
      if !(← r.cabinetOpening) then return .failed "Cabinet access is insufficient."
      if room != "general" then return .review "Resolve the room restriction and cabinet exception together."
    if room == "general" then return .met "The receptor is in the reviewed general-use area."
    if ["bath","toilet"].contains room then
      if ← r.washerInRoom then return .met "The washer shares the receptor room."
      if room == "bath" then return .review "Resolve the separate bathroom and toilet room classifications."
      return .failed "The washer is in another room."
    return .failed "The selected room does not qualify for this receptor."
  | .trap =>
    if !(← r.trapAboveFloor) then return .failed "The trap extends below the floor."
    return (← limits k r).decideReading
  | .access =>
    let access ← if ← r.inCabinet then r.cabinetOpening else r.inspectionAndCleaning
    assess "Receptor approval, capacity and cleaning access are confirmed."
      [(r.receptorApproved,"approval"),(r.splashFloodProtected,"shape and capacity"),
       (some access,"inspection and cleaning access")]
  | _ => return (← limits k r).decideReading

def evaluate (k : Check) (r : Record) : Option Finding := do
  guard (r.recordConfirmed == some true && r.inventoryConfirmed == some true &&
    r.recordRef.any (fun ref => !ref.trimAscii.isEmpty))
  let service ← r.service
  match k with
  | .standpipe | .trap | .access | .room =>
    guard (service == "washerStandpipe")
    washer k r
  | .bore | .unobstructed | .material | .receiving | .termination | .endPoint | .hazards =>
    guard (service == "reliefDischarge")
    relief k r
  | _ =>
    if service == "instantaneous" then return .outside "Review equipment-specific installation instructions."
    guard (service == "storageHeater")
    tank k r

theorem missing_inventory (k : Check) (r : Record) (h : r.inventoryConfirmed ≠ some true) :
    evaluate k r = none := by simp [evaluate,guard,h]

def metrics (k : Check) (r : Record) : Json :=
  match k with
  | .woodPenetration | .anchorLength => Json.mkObj [("comparison", toJson (strapReading k r))]
  | .upper | .lower => Json.mkObj [("tankHeightUm",toJson r.tankHeightUm),
      ("aboveBaseUm",toJson (if k == .upper then r.upperUm else r.lowerUm))]
  | .bore => Json.mkObj [("outletSizeUm",toJson r.outletSizeUm),("minimumSizeUm",toJson r.minimumSizeUm)]
  | _ => match limits k r with
    | some x => Json.mkObj [("readingUm",toJson x.reading),("minimumUm",toJson x.minimum),
        ("maximumUm",toJson x.maximum)]
    | none => Json.mkObj []

#guard (third true ⟨3,0⟩ ⟨2,0⟩).value == some 1
#guard (third false ⟨3,0⟩ ⟨1,0⟩).value == some 1
#guard (third true ⟨4,0⟩ ⟨2,0⟩).value == some 0
#guard (third false ⟨4,0⟩ ⟨2,0⟩).value == some 0
#guard (third true ⟨300,1⟩ ⟨200,0⟩).value == none
#guard (third false ⟨300,0⟩ ⟨100,1⟩).value == none

#guard (third false ⟨1500000,0⟩ ⟨100000,200000⟩).value == none

end Oregon.Building.PlumbingSafety
