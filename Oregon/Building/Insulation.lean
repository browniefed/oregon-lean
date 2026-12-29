import Oregon.Building.Garage
import Oregon.Building.Equipment

/-! 2026 ORSC N1104.2 and N1104.9, Chapter 11 pp. 10–11 and 14. Selected insulation
    installation decisions for one surveyed dwelling. The parent rule supplies
    the edition. Table values for the ceiling and the exterior door are taken
    from the reviewed record and are not looked up here. -/
namespace Oregon.Building.Insulation
open Lean Equipment
open Garage (Reading)

inductive Check where
  | attic | thickness | clearance | recessed | baffles | belowGrade
  | product | batt | exposure | service | vapor | ground
  | hatch | retention | verticalDoor | pullDown
  deriving DecidableEq

/-- Readings named `…Milli…` are thousandths of the unit named by the matching
    unit field. `markerCount` is a whole count. `slopeMilli` is thousandths of a
    unit of rise in twelve units of run. `stairMilliU` and `stairMilliR` are
    thousandths of the rating numbers as the stair is labelled, in the
    inch-pound system the limits are printed in. -/
structure Record where
  recordRef : Option String := none
  recordConfirmed : Option Bool := none
  inventoryConfirmed : Option Bool := none
  prescriptive : Option Bool := none
  listingMatched : Option Bool := none
  instructionsFollowed : Option Bool := none
  battsInstalled : Option Bool := none
  warmContactPracticable : Option Bool := none
  warmFaceFlush : Option Bool := none
  exteriorExposed : Option Bool := none
  physicalProtection : Option Bool := none
  solarProtection : Option Bool := none
  equipmentAccessRequired : Option Bool := none
  damageAvoided : Option Bool := none
  compressionAvoided : Option Bool := none
  vaporReviewApplies : Option Bool := none
  vaporInstallationVerified : Option Bool := none
  crawlSpace : Option Bool := none
  insulationInstalled : Option Bool := none
  groundCoverPresent : Option Bool := none
  coverInstallationVerified : Option Bool := none
  lengthUnit : Option String := none
  areaUnit : Option String := none
  flowUnit : Option String := none
  thermalUnit : Option String := none
  appliedFromAbove : Option Bool := none
  ventedAttic : Option Bool := none
  slopeMilli : Option Reading := none
  headroomMilli : Option Reading := none
  verifiableApplication : Option Bool := none
  fiberCeiling : Option Bool := none
  atticAreaMilli : Option Reading := none
  markerCount : Option Reading := none
  numeralMilli : Option Reading := none
  markersAffixed : Option Bool := none
  markersFaceAccess : Option Bool := none
  thicknessMarked : Option Bool := none
  sprayFoam : Option Bool := none
  foamThicknessCertified : Option Bool := none
  foamRCertified : Option Bool := none
  unlistedVent : Option Bool := none
  ventGapMilli : Option Reading := none
  sleevePermanent : Option Bool := none
  sleeveNoncombustible : Option Bool := none
  recessedInEnvelope : Option Bool := none
  icLabeled : Option Bool := none
  fixtureRoute : Option String := none
  housingUnpenetrated : Option Bool := none
  annularSealed : Option Bool := none
  leakageMilli : Option Reading := none
  leakageLabeled : Option Bool := none
  testVerified : Option Bool := none
  boxMaterial : Option String := none
  boxMilli : Option Reading := none
  boxSealed : Option Bool := none
  atticVents : Option Bool := none
  bafflesRigid : Option Bool := none
  bafflesDeflect : Option Bool := none
  ventsClear : Option Bool := none
  belowGradeExterior : Option Bool := none
  wetRated : Option Bool := none
  fullHeight : Option Bool := none
  elementProtected : Option Bool := none
  topDrains : Option Bool := none
  accessHatch : Option Bool := none
  hatchMilliR : Option Reading := none
  ceilingMilliR : Option Reading := none
  ceilingVerified : Option Bool := none
  hatchHorizontal : Option Bool := none
  hatchWeatherStripped : Option Bool := none
  looseFill : Option Bool := none
  damInstalled : Option Bool := none
  damPermanent : Option Bool := none
  verticalDoor : Option Bool := none
  doorMilliU : Option Reading := none
  requiredDoorMilliU : Option Reading := none
  doorVerified : Option Bool := none
  pullDownStair : Option Bool := none
  stairMilliU : Option Reading := none
  stairMilliR : Option Reading := none
  stairAreaMilli : Option Reading := none
  stairWeatherStripped : Option Bool := none
  deriving FromJson, ToJson, Inhabited

def lengthLimit (inch mm : Nat) : String → Option Nat
  | "in" => some inch
  | "mm" => some mm
  | _ => none

def areaLimit (ft2 m2 : Nat) : String → Option Nat
  | "ft2" => some ft2
  | "m2" => some m2
  | _ => none

def flowLimit (cfm ls : Nat) : String → Option Nat
  | "cfm" => some cfm
  | "L/s" => some ls
  | _ => none

/-- Rise in twelve of run, thousandths. -/
def slopeFloor : Nat := 4000
def headroomFloor := lengthLimit 44000 1118000
def markerArea := areaLimit 300000 28000
def numeralFloor := lengthLimit 1000 25000
def ventGapFloor := lengthLimit 3000 76000
def leakageCeiling := flowLimit 2000 944
def boxFloor := lengthLimit 500 12700
def stairAreaCeiling := areaLimit 13500 1250
def stairUCeiling : Nat := 100
def stairRFloor : Nat := 10000

def atLeast (x : Reading) (limit : Nat) : Option Bool :=
  if limit ≤ x.low then some true
  else if x.high < limit then some false else none

def atMost (x : Reading) (limit : Nat) : Option Bool :=
  if x.high ≤ limit then some true
  else if limit < x.low then some false else none

/-- One reading no smaller than another. -/
def noLess (x y : Reading) : Option Bool :=
  if y.high ≤ x.low then some true
  else if x.high < y.low then some false else none

/-- Enough markers for the area, one for each started allotment. -/
def covers (count area : Reading) (per : Nat) : Option Bool :=
  if area.high ≤ count.low * per then some true
  else if count.high * per < area.low then some false else none

theorem atLeast_bound (x : Reading) (limit : Nat) (h : atLeast x limit = some true)
    (v : Nat) (hv : x.low ≤ v) : limit ≤ v := by
  unfold atLeast at h
  split at h
  · exact Nat.le_trans ‹_› hv
  · split at h <;> contradiction

theorem atMost_bound (x : Reading) (limit : Nat) (h : atMost x limit = some true)
    (v : Nat) (hv : v ≤ x.high) : v ≤ limit := by
  unfold atMost at h
  split at h
  · exact Nat.le_trans hv ‹_›
  · split at h <;> contradiction

theorem noLess_bound (x y : Reading) (h : noLess x y = some true)
    (a b : Nat) (ha : x.low ≤ a) (hb : b ≤ y.high) : b ≤ a := by
  unfold noLess at h
  split at h
  · exact Nat.le_trans hb (Nat.le_trans ‹_› ha)
  · split at h <;> contradiction

theorem covers_bound (count area : Reading) (per : Nat) (h : covers count area per = some true)
    (markers extent : Nat) (hm : count.low ≤ markers) (he : extent ≤ area.high) :
    extent ≤ markers * per := by
  unfold covers at h
  split at h
  · exact Nat.le_trans he (Nat.le_trans ‹_› (Nat.mul_le_mul_right _ hm))
  · split at h <;> contradiction

/-- A definite deficiency is reported even beside an unresolved measurement.
    An unresolved measurement otherwise holds the finding at review. -/
def judge (success : String) (measures fields : List (Option Bool × String)) : Option Finding := do
  let verdict ← assess success (measures.map (fun (v, label) => (some (v.getD true), label)) ++ fields)
  match verdict, measures.find? (·.1.isNone) with
  | .met _, some (_, label) => return .review s!"Resolve measurement uncertainty in {label}."
  | v, _ => return v

inductive Rated where
  | met | failed | uncertain | oneSided | missing
  deriving DecidableEq

/-- Either labelled rating suffices. One failing rating beside an absent one is one-sided. -/
def stairRating (u rv : Option Reading) : Rated :=
  match u.map (atMost · stairUCeiling), rv.map (atLeast · stairRFloor) with
  | none, none => .missing
  | some (some true), _ | _, some (some true) => .met
  | some (some false), some (some false) => .failed
  | some (some false), none | none, some (some false) => .oneSided
  | _, _ => .uncertain

def evaluate (k : Check) (r : Record) : Option Finding := do
  guard (r.recordConfirmed == some true && r.inventoryConfirmed == some true &&
    r.recordRef.any (fun ref => !ref.trimAscii.isEmpty))
  if !(← r.prescriptive) then
    return .review "Confirm that the elected energy path applies the insulation installation section."
  match k with
  | .product =>
    assess "The surveyed installation follows its listing and instructions."
      [(r.listingMatched,"product listing"), (r.instructionsFollowed,"installation instructions")]
  | .batt =>
    if !(← r.battsInstalled) then return .outside "No batts were installed."
    if ← r.warmFaceFlush then return .met "The batts contact the warm face."
    if !(← r.warmContactPracticable) then return .review "Review the cavity constraints and available alternatives."
    return .failed "The batts miss practicable contact with the warm face."
  | .exposure =>
    if !(← r.exteriorExposed) then return .outside "No exterior exposure was identified."
    assess "The insulation is protected against both hazards."
      [(r.physicalProtection,"physical protection"), (r.solarProtection,"solar protection")]
  | .service =>
    if !(← r.equipmentAccessRequired) then return .outside "The surveyed area contains no equipment access path."
    assess "The equipment path preserves the insulation."
      [(r.damageAvoided,"access damage"), (r.compressionAvoided,"compression during access")]
  | .vapor =>
    if !(← r.vaporReviewApplies) then return .outside "No applicable vapor retarder was identified."
    assess "The separate vapor retarder inspection confirms installation."
      [(r.vaporInstallationVerified,"vapor retarder installation")]
  | .ground =>
    if !(← r.crawlSpace) then return .outside "The survey identifies no crawl space."
    if !(← r.insulationInstalled) then return .outside "This survey covers no insulation installation."
    if !(← r.groundCoverPresent) then return .failed "The crawl space lacks ground cover."
    assess "The survey confirms ground cover and its installation."
      [(r.coverInstallationVerified,"ground cover installation")]
  | .attic =>
    if !(← r.appliedFromAbove) then return .outside "No insulation was applied from above the ceiling."
    let verifiable ← r.verifiableApplication
    let steep := atLeast (← r.slopeMilli) slopeFloor
    let limit ← headroomFloor (← r.lengthUnit)
    let head ← r.headroomMilli
    let finding ← judge "The vented attic meets the slope or verified application condition and ridge headroom limit."
      [(if verifiable && steep == some false then some true else steep,"roof slope"),
       (atLeast head limit,"ridge headroom")] [(r.ventedAttic,"vented attic")]
    match verifiable, finding with
    | true, .failed _ => return .review "Confirm whether the verifiable application allowance reaches this roof."
    | _, v => return v
  | .thickness =>
    let fiber ← r.fiberCeiling
    let foam ← r.sprayFoam
    if !fiber && !foam then return .outside "No blown or sprayed ceiling insulation needs a thickness record."
    let foamFields := if foam then
      [(r.foamThicknessCertified,"certified foam thickness"),(r.foamRCertified,"certified foam R-value")] else []
    if !fiber then assess "The installer certificate states the foam thickness and R-value." foamFields
    else
      let per ← markerArea (← r.areaUnit)
      let height ← numeralFloor (← r.lengthUnit)
      let area ← r.atticAreaMilli
      guard (area.low > 0)
      judge "The attic thickness record is complete."
        [(covers (← r.markerCount) area per,"marker count"),(atLeast (← r.numeralMilli) height,"numeral height")]
        ([(r.markersAffixed,"marker attachment to framing"),(r.markersFaceAccess,"marker orientation"),
          (r.thicknessMarked,"marked initial thickness")] ++ foamFields)
  | .clearance =>
    if !(← r.unlistedVent) then
      return .outside "No metal chimney or gas vent lacks an insulation clearance listing."
    let limit ← ventGapFloor (← r.lengthUnit)
    judge "Insulation is held clear of the unlisted vent by a permanent sleeve."
      [(atLeast (← r.ventGapMilli) limit,"vent clearance")]
      [(r.sleevePermanent,"permanent sleeve"),(r.sleeveNoncombustible,"noncombustible sleeve")]
  | .recessed =>
    if !(← r.recessedInEnvelope) then return .outside "No recessed fixture sits in the thermal envelope."
    let contact := (r.icLabeled,"insulation contact rating")
    match ← r.fixtureRoute with
    | "sealed" =>
      assess "The fixtures are contact rated with closed housings and sealed cutouts."
        [contact,(r.housingUnpenetrated,"closed housing"),(r.annularSealed,"sealed ceiling cutout")]
    | "tested" =>
      let limit ← leakageCeiling (← r.flowUnit)
      judge "The fixtures are contact rated, labelled within the leakage ceiling and sealed at the cutout."
        [(atMost (← r.leakageMilli) limit,"fixture leakage")]
        [contact,(r.testVerified,"test standard and pressure"),(r.leakageLabeled,"leakage label"),
         (r.annularSealed,"sealed ceiling cutout")]
    | "boxed" =>
      match ← r.boxMaterial with
      | "gypsum" =>
        let limit ← boxFloor (← r.lengthUnit)
        judge "The fixtures are contact rated inside a sealed wallboard box."
          [(atLeast (← r.boxMilli) limit,"wallboard thickness")] [contact,(r.boxSealed,"sealed box")]
      | "manufactured" =>
        assess "The fixtures are contact rated inside a sealed manufactured enclosure."
          [contact,(r.boxSealed,"sealed box")]
      | _ => return .review "Identify the enclosure material."
    | _ => return .review "Identify which fixture option the dwelling uses."
  | .baffles =>
    if !(← r.atticVents) then return .outside "No attic ventilation opening adjoins the insulation."
    assess "Rigid baffles keep the attic vent openings clear and lift incoming air over the insulation."
      [(r.bafflesRigid,"durable rigid baffles"),(r.bafflesDeflect,"air deflection above the insulation"),
       (r.ventsClear,"unobstructed vent openings")]
  | .belowGrade =>
    if !(← r.belowGradeExterior) then return .outside "No exterior insulation is below grade."
    assess "The below-grade exterior insulation meets the listed conditions."
      [(r.wetRated,"approval for wet below-grade use"),(r.fullHeight,"footing to wall top coverage"),
       (r.elementProtected,"protection from sunlight and impact"),(r.topDrains,"drainage at the top edge")]
  | .hatch =>
    if !(← r.accessHatch) then return .outside "No access hatch opens to an unconditioned space."
    let unit ← r.thermalUnit
    guard (unit == "IP" || unit == "SI")
    let hatch ← r.hatchMilliR
    let ceiling ← r.ceilingMilliR
    guard (ceiling.low > 0)
    if !(← r.ceilingVerified) then return .review "Verify the ceiling R-value the table requires."
    let stripped := if ← r.hatchHorizontal then r.hatchWeatherStripped else some true
    judge "The hatch matches the required ceiling R-value and is weather-stripped where horizontal."
      [(noLess hatch ceiling,"hatch R-value")] [(stripped,"weather stripping")]
  | .retention =>
    if !(← r.looseFill) then return .outside "No loose-fill insulation is installed."
    assess "A permanent dam retains the loose-fill insulation."
      [(r.damInstalled,"loose-fill dam or retainer"),(r.damPermanent,"permanent retention")]
  | .verticalDoor =>
    if !(← r.verticalDoor) then return .outside "No vertical access door opens to an unconditioned space."
    let unit ← r.thermalUnit
    guard (unit == "IP" || unit == "SI")
    let door ← r.doorMilliU
    let required ← r.requiredDoorMilliU
    guard (required.low > 0 && door.low > 0)
    if !(← r.doorVerified) then return .review "Verify the exterior door U-factor the table requires."
    judge "The access door meets the exterior door U-factor." [(noLess required door,"door U-factor")] []
  | .pullDown =>
    if !(← r.pullDownStair) then return .outside "No pull-down stair opens to an unconditioned space."
    let limit ← stairAreaCeiling (← r.areaUnit)
    let area ← r.stairAreaMilli
    guard (area.low > 0 && r.stairMilliU.all (·.low > 0))
    let stripped ← r.stairWeatherStripped
    let thermal ← (match stairRating r.stairMilliU r.stairMilliR with
      | .missing => none
      | .met => some (some true)
      | .failed => some (some false)
      | _ => some none : Option (Option Bool))
    let partialOnly := stairRating r.stairMilliU r.stairMilliR == .oneSided
    let finding ← judge "The pull-down stair meets the thermal, opening area and weather stripping limits."
      [(if partialOnly then some true else thermal,"stair thermal rating"),(atMost area limit,"framed opening area")]
      [(some stripped,"perimeter weather stripping")]
    match partialOnly, finding with
    | true, .met _ => return .review "Obtain the other thermal rating of the pull-down stair."
    | _, v => return v

theorem unconfirmed (k : Check) (r : Record) (h : r.recordConfirmed = none) :
    evaluate k r = none := by
  simp [evaluate, h, guard]

/-- A unit or option label is reported only when it is one the evaluator accepts. -/
def fixed (allowed : List String) (s : Option String) : Json :=
  toJson (s.filter allowed.contains)

/-- Reviewed measurements, accepted unit labels and the limits they were held to. -/
def metrics (k : Check) (r : Record) : Json :=
  let length := ("lengthUnit", fixed ["in","mm"] r.lengthUnit)
  let area := ("areaUnit", fixed ["ft2","m2"] r.areaUnit)
  let thermal := ("thermalUnit", fixed ["IP","SI"] r.thermalUnit)
  match k with
  | .attic => Json.mkObj [length,("slopeMilli",toJson r.slopeMilli),("slopeFloorMilli",toJson slopeFloor),
      ("headroomMilli",toJson r.headroomMilli),("headroomFloorMilli",toJson (r.lengthUnit.bind headroomFloor))]
  | .thickness => Json.mkObj [length,area,("atticAreaMilli",toJson r.atticAreaMilli),
      ("markerCount",toJson r.markerCount),("markerAreaMilli",toJson (r.areaUnit.bind markerArea)),
      ("numeralMilli",toJson r.numeralMilli),("numeralFloorMilli",toJson (r.lengthUnit.bind numeralFloor))]
  | .clearance => Json.mkObj [length,("ventGapMilli",toJson r.ventGapMilli),
      ("ventGapFloorMilli",toJson (r.lengthUnit.bind ventGapFloor))]
  | .recessed => Json.mkObj [length,("flowUnit",fixed ["cfm","L/s"] r.flowUnit),
      ("fixtureRoute",fixed ["sealed","tested","boxed"] r.fixtureRoute),
      ("boxMaterial",fixed ["gypsum","manufactured"] r.boxMaterial),
      ("leakageMilli",toJson r.leakageMilli),("leakageCeilingMilli",toJson (r.flowUnit.bind leakageCeiling)),
      ("boxMilli",toJson r.boxMilli),("boxFloorMilli",toJson (r.lengthUnit.bind boxFloor))]
  | .hatch => Json.mkObj [thermal,("hatchMilliR",toJson r.hatchMilliR),("ceilingMilliR",toJson r.ceilingMilliR)]
  | .verticalDoor => Json.mkObj [thermal,("doorMilliU",toJson r.doorMilliU),
      ("requiredDoorMilliU",toJson r.requiredDoorMilliU)]
  | .pullDown => Json.mkObj [area,("stairMilliU",toJson r.stairMilliU),("stairUCeilingMilli",toJson stairUCeiling),
      ("stairMilliR",toJson r.stairMilliR),("stairRFloorMilli",toJson stairRFloor),
      ("stairAreaMilli",toJson r.stairAreaMilli),("stairAreaCeilingMilli",toJson (r.areaUnit.bind stairAreaCeiling))]
  | .product | .batt | .exposure | .service | .vapor | .ground => Json.mkObj []
  | .baffles | .belowGrade | .retention => Json.mkObj []

section Tests

private def tag : Option Finding → String
  | some (.met _) => "met" | some (.failed _) => "failed"
  | some (.review _) => "review" | some (.outside _) => "outside" | none => "unknown"

private def all : List Check :=
  [.attic, .thickness, .clearance, .recessed, .baffles, .belowGrade, .hatch, .retention,
   .verticalDoor, .pullDown, .product, .batt, .exposure, .service, .vapor, .ground]

/-- Every selector applies and passes, in inch-pound units. -/
private def good : Record :=
  { recordRef := some "Pset_Insulation", recordConfirmed := some true, inventoryConfirmed := some true,
    prescriptive := some true, lengthUnit := some "in", areaUnit := some "ft2", flowUnit := some "cfm",
    thermalUnit := some "IP",
    listingMatched := some true,
    instructionsFollowed := some true,
    battsInstalled := some true,
    warmContactPracticable := some true,
    warmFaceFlush := some true,
    exteriorExposed := some true,
    physicalProtection := some true,
    solarProtection := some true,
    equipmentAccessRequired := some true,
    damageAvoided := some true,
    compressionAvoided := some true,
    vaporReviewApplies := some true,
    vaporInstallationVerified := some true,
    crawlSpace := some true,
    insulationInstalled := some true,
    groundCoverPresent := some true,
    coverInstallationVerified := some true,
    appliedFromAbove := some true, ventedAttic := some true, slopeMilli := some ⟨4000,0⟩,
    headroomMilli := some ⟨44000,0⟩, verifiableApplication := some false,
    fiberCeiling := some true, atticAreaMilli := some ⟨1200000,0⟩, markerCount := some ⟨4,0⟩,
    numeralMilli := some ⟨1000,0⟩, markersAffixed := some true, markersFaceAccess := some true,
    thicknessMarked := some true, sprayFoam := some false,
    unlistedVent := some true, ventGapMilli := some ⟨3000,0⟩, sleevePermanent := some true,
    sleeveNoncombustible := some true,
    recessedInEnvelope := some true, icLabeled := some true, fixtureRoute := some "tested",
    annularSealed := some true, leakageMilli := some ⟨2000,0⟩, leakageLabeled := some true,
    testVerified := some true,
    atticVents := some true, bafflesRigid := some true, bafflesDeflect := some true, ventsClear := some true,
    belowGradeExterior := some true, wetRated := some true, fullHeight := some true,
    elementProtected := some true, topDrains := some true,
    accessHatch := some true, hatchMilliR := some ⟨49000,0⟩, ceilingMilliR := some ⟨49000,0⟩,
    ceilingVerified := some true, hatchHorizontal := some true, hatchWeatherStripped := some true,
    looseFill := some true, damInstalled := some true, damPermanent := some true,
    verticalDoor := some true, doorMilliU := some ⟨200,0⟩, requiredDoorMilliU := some ⟨200,0⟩,
    doorVerified := some true,
    pullDownStair := some true, stairMilliU := some ⟨100,0⟩, stairAreaMilli := some ⟨13500,0⟩,
    stairWeatherStripped := some true }

private def metric : Record := { good with lengthUnit := some "mm", areaUnit := some "m2", flowUnit := some "L/s" }

#guard tag (evaluate .batt { good with warmFaceFlush := some false, warmContactPracticable := some false }) == "review"
#guard tag (evaluate .batt { good with warmFaceFlush := some false, warmContactPracticable := none }) == "unknown"
#guard tag (evaluate .ground { good with groundCoverPresent := some false, coverInstallationVerified := none }) == "failed"
#guard tag (evaluate .ground { good with insulationInstalled := some false }) == "outside"
#guard tag (evaluate .ground { good with coverInstallationVerified := none }) == "unknown"
#guard tag (evaluate .service { good with damageAvoided := none }) == "unknown"
#guard tag (evaluate .exposure { good with solarProtection := some false }) == "failed"
#guard tag (evaluate .product { good with instructionsFollowed := none }) == "unknown"
#guard tag (evaluate .vapor { good with vaporInstallationVerified := none }) == "unknown"
#guard all.all fun k => tag (evaluate k good) == "met"

-- Attic slope and headroom, each side of the floor, and the low-slope allowance.
#guard tag (evaluate .attic { good with slopeMilli := some ⟨3999,0⟩ }) == "failed"
#guard tag (evaluate .attic { good with slopeMilli := some ⟨4000,1⟩ }) == "review"
#guard tag (evaluate .attic { good with headroomMilli := some ⟨43999,0⟩ }) == "failed"
#guard tag (evaluate .attic { good with headroomMilli := some ⟨44000,1⟩ }) == "review"
#guard tag (evaluate .attic { good with headroomMilli := some ⟨44001,1⟩ }) == "met"
#guard tag (evaluate .attic { metric with headroomMilli := some ⟨1118000,0⟩ }) == "met"
#guard tag (evaluate .attic { metric with headroomMilli := some ⟨1117999,0⟩ }) == "failed"
#guard tag (evaluate .attic { good with ventedAttic := some false }) == "failed"
#guard tag (evaluate .attic { good with ventedAttic := some false, headroomMilli := some ⟨44000,1⟩ }) == "failed"
#guard tag (evaluate .attic { good with ventedAttic := none }) == "unknown"
#guard tag (evaluate .attic { good with appliedFromAbove := some false }) == "outside"
#guard tag (evaluate .attic { good with slopeMilli := some ⟨2000,0⟩, verifiableApplication := some true,
                                        headroomMilli := none, ventedAttic := none }) == "unknown"
#guard tag (evaluate .attic { good with slopeMilli := some ⟨2000,0⟩, verifiableApplication := some true }) == "met"
#guard tag (evaluate .attic { good with slopeMilli := some ⟨2000,0⟩ }) == "failed"
#guard tag (evaluate .attic { good with verifiableApplication := some true,
                                        headroomMilli := some ⟨40000,0⟩ }) == "review"
#guard tag (evaluate .attic { good with verifiableApplication := some true }) == "met"
#guard tag (evaluate .attic { good with lengthUnit := some "ft" }) == "unknown"
#guard tag (evaluate .attic { good with slopeMilli := none }) == "unknown"

-- Depth markers by area and numeral height, and the foam certificate.
#guard tag (evaluate .thickness { good with atticAreaMilli := some ⟨1200001,0⟩ }) == "failed"
#guard tag (evaluate .thickness { good with atticAreaMilli := some ⟨1200000,1⟩ }) == "review"
#guard tag (evaluate .thickness { good with markerCount := some ⟨3,0⟩ }) == "failed"
#guard tag (evaluate .thickness { good with markerCount := some ⟨4,1⟩ }) == "review"
#guard tag (evaluate .thickness { good with atticAreaMilli := some ⟨1,0⟩, markerCount := some ⟨0,0⟩ }) == "failed"
#guard tag (evaluate .thickness { good with atticAreaMilli := some ⟨0,0⟩ }) == "unknown"
#guard tag (evaluate .thickness { good with numeralMilli := some ⟨999,0⟩ }) == "failed"
#guard tag (evaluate .thickness { metric with atticAreaMilli := some ⟨112000,0⟩, numeralMilli := some ⟨25000,0⟩ }) == "met"
#guard tag (evaluate .thickness { metric with atticAreaMilli := some ⟨112001,0⟩, numeralMilli := some ⟨25000,0⟩ }) == "failed"
#guard tag (evaluate .thickness { metric with atticAreaMilli := some ⟨112000,0⟩, numeralMilli := some ⟨24999,0⟩ }) == "failed"
#guard tag (evaluate .thickness { good with markersFaceAccess := some false }) == "failed"
#guard tag (evaluate .thickness { good with thicknessMarked := none }) == "unknown"
#guard tag (evaluate .thickness { good with fiberCeiling := some false }) == "outside"
#guard tag (evaluate .thickness { good with fiberCeiling := some false, sprayFoam := some true }) == "unknown"
#guard tag (evaluate .thickness { good with fiberCeiling := some false, sprayFoam := some true, foamThicknessCertified := some true, foamRCertified := some true, areaUnit := none }) == "met"
#guard tag (evaluate .thickness { good with fiberCeiling := some false, sprayFoam := some true, foamThicknessCertified := some true, foamRCertified := some false }) == "failed"
#guard tag (evaluate .thickness { good with sprayFoam := some true, foamThicknessCertified := some true, foamRCertified := some false }) == "failed"
#guard tag (evaluate .thickness { good with areaUnit := some "yd2" }) == "unknown"

-- Vent clearance.
#guard tag (evaluate .clearance { good with ventGapMilli := some ⟨2999,0⟩ }) == "failed"
#guard tag (evaluate .clearance { good with ventGapMilli := some ⟨3000,1⟩ }) == "review"
#guard tag (evaluate .clearance { metric with ventGapMilli := some ⟨76000,0⟩ }) == "met"
#guard tag (evaluate .clearance { metric with ventGapMilli := some ⟨75999,0⟩ }) == "failed"
#guard tag (evaluate .clearance { good with sleeveNoncombustible := some false }) == "failed"
#guard tag (evaluate .clearance { good with sleevePermanent := none }) == "unknown"
#guard tag (evaluate .clearance { good with unlistedVent := some false, ventGapMilli := none }) == "outside"
#guard tag (evaluate .clearance { good with ventGapMilli := none }) == "unknown"

-- Recessed fixtures by option.
#guard tag (evaluate .recessed { good with leakageMilli := some ⟨2001,0⟩ }) == "failed"
#guard tag (evaluate .recessed { good with leakageMilli := some ⟨2000,1⟩ }) == "review"
#guard tag (evaluate .recessed { metric with leakageMilli := some ⟨944,0⟩ }) == "met"
#guard tag (evaluate .recessed { metric with leakageMilli := some ⟨945,0⟩ }) == "failed"
#guard tag (evaluate .recessed { good with icLabeled := some false }) == "failed"
#guard tag (evaluate .recessed { good with testVerified := some false }) == "failed"
#guard tag (evaluate .recessed { good with leakageLabeled := none }) == "unknown"
#guard tag (evaluate .recessed { good with flowUnit := some "m3/h" }) == "unknown"
#guard tag (evaluate .recessed { good with fixtureRoute := some "sealed" }) == "unknown"
#guard tag (evaluate .recessed { good with fixtureRoute := some "sealed", housingUnpenetrated := some true }) == "met"
#guard tag (evaluate .recessed { good with fixtureRoute := some "sealed", housingUnpenetrated := some true,
                                           annularSealed := some false }) == "failed"
#guard tag (evaluate .recessed { good with fixtureRoute := some "boxed", boxMaterial := some "gypsum", boxMilli := some ⟨500,0⟩, boxSealed := some true }) == "met"
#guard tag (evaluate .recessed { good with fixtureRoute := some "boxed", boxMaterial := some "gypsum", boxMilli := some ⟨499,0⟩, boxSealed := some true }) == "failed"
#guard tag (evaluate .recessed { metric with fixtureRoute := some "boxed", boxMaterial := some "gypsum", boxMilli := some ⟨12700,0⟩, boxSealed := some true }) == "met"
#guard tag (evaluate .recessed { metric with fixtureRoute := some "boxed", boxMaterial := some "gypsum", boxMilli := some ⟨12700,1⟩, boxSealed := some true }) == "review"
#guard tag (evaluate .recessed { good with fixtureRoute := some "boxed", boxMaterial := some "manufactured", boxSealed := some true }) == "met"
#guard tag (evaluate .recessed { good with fixtureRoute := some "boxed", boxMaterial := some "manufactured", boxSealed := some false }) == "failed"
#guard tag (evaluate .recessed { good with fixtureRoute := some "boxed", boxMaterial := some "plywood" }) == "review"
#guard tag (evaluate .recessed { good with fixtureRoute := some "other" }) == "review"
#guard tag (evaluate .recessed { good with fixtureRoute := none }) == "unknown"
#guard tag (evaluate .recessed { good with recessedInEnvelope := some false }) == "outside"

-- Baffles, below-grade insulation and loose-fill retention.
#guard tag (evaluate .baffles { good with ventsClear := some false }) == "failed"
#guard tag (evaluate .baffles { good with bafflesRigid := none }) == "unknown"
#guard tag (evaluate .baffles { good with atticVents := some false }) == "outside"
#guard tag (evaluate .belowGrade { good with topDrains := some false }) == "failed"
#guard tag (evaluate .belowGrade { good with fullHeight := some false }) == "failed"
#guard tag (evaluate .belowGrade { good with wetRated := none }) == "unknown"
#guard tag (evaluate .belowGrade { good with belowGradeExterior := some false }) == "outside"
#guard tag (evaluate .retention { good with damPermanent := some false }) == "failed"
#guard tag (evaluate .retention { good with damInstalled := none }) == "unknown"
#guard tag (evaluate .retention { good with looseFill := some false }) == "outside"

-- Access hatch against the recorded ceiling requirement.
#guard tag (evaluate .hatch { good with hatchMilliR := some ⟨48999,0⟩ }) == "failed"
#guard tag (evaluate .hatch { good with hatchMilliR := some ⟨49000,1⟩ }) == "review"
#guard tag (evaluate .hatch { good with ceilingMilliR := some ⟨49000,1⟩ }) == "review"
#guard tag (evaluate .hatch { good with hatchMilliR := some ⟨49002,1⟩, ceilingMilliR := some ⟨49000,1⟩ }) == "met"
#guard tag (evaluate .hatch { good with ceilingVerified := some false }) == "review"
#guard tag (evaluate .hatch { good with ceilingMilliR := some ⟨0,0⟩ }) == "unknown"
#guard tag (evaluate .hatch { good with hatchWeatherStripped := some false }) == "failed"
#guard tag (evaluate .hatch { good with hatchHorizontal := some false, hatchWeatherStripped := none }) == "met"
#guard tag (evaluate .hatch { good with hatchWeatherStripped := none }) == "unknown"
#guard tag (evaluate .hatch { good with thermalUnit := some "RSI" }) == "unknown"
#guard tag (evaluate .hatch { good with thermalUnit := some "SI", hatchMilliR := some ⟨8630,0⟩,
                                        ceilingMilliR := some ⟨8630,0⟩ }) == "met"
#guard tag (evaluate .hatch { good with accessHatch := some false }) == "outside"

-- Vertical access door against the recorded exterior door requirement.
#guard (evaluate .verticalDoor { good with doorMilliU := some ⟨0,0⟩ }).isNone
#guard (evaluate .pullDown { good with stairMilliU := some ⟨0,0⟩ }).isNone
#guard (evaluate .pullDown { good with stairAreaMilli := some ⟨0,0⟩ }).isNone
#guard tag (evaluate .verticalDoor { good with doorMilliU := some ⟨201,0⟩ }) == "failed"
#guard tag (evaluate .verticalDoor { good with doorMilliU := some ⟨200,1⟩ }) == "review"
#guard tag (evaluate .verticalDoor { good with doorMilliU := some ⟨198,1⟩, requiredDoorMilliU := some ⟨200,1⟩ }) == "met"
#guard tag (evaluate .verticalDoor { good with doorVerified := some false }) == "review"
#guard tag (evaluate .verticalDoor { good with requiredDoorMilliU := none }) == "unknown"
#guard tag (evaluate .verticalDoor { good with verticalDoor := some false }) == "outside"

-- Pull-down stair: either rating, opening area and weather stripping.
#guard tag (evaluate .pullDown { good with stairMilliU := some ⟨101,0⟩ }) == "review"
#guard tag (evaluate .pullDown { good with stairMilliU := some ⟨101,0⟩, stairMilliR := some ⟨10000,0⟩ }) == "met"
#guard tag (evaluate .pullDown { good with stairMilliU := some ⟨101,0⟩, stairMilliR := some ⟨9999,0⟩ }) == "failed"
#guard tag (evaluate .pullDown { good with stairMilliU := none, stairMilliR := some ⟨10000,0⟩ }) == "met"
#guard tag (evaluate .pullDown { good with stairMilliU := none, stairMilliR := some ⟨9999,0⟩ }) == "review"
#guard tag (evaluate .pullDown { good with stairMilliU := none }) == "unknown"
#guard tag (evaluate .pullDown { good with stairMilliU := some ⟨100,1⟩ }) == "review"
#guard tag (evaluate .pullDown { good with stairMilliU := some ⟨100,1⟩, stairMilliR := some ⟨9000,0⟩ }) == "review"
#guard tag (evaluate .pullDown { good with stairMilliU := some ⟨101,0⟩, stairAreaMilli := some ⟨13501,0⟩ }) == "failed"
#guard tag (evaluate .pullDown { good with stairAreaMilli := some ⟨13501,0⟩ }) == "failed"
#guard tag (evaluate .pullDown { good with stairAreaMilli := some ⟨13500,1⟩ }) == "review"
#guard tag (evaluate .pullDown { metric with stairAreaMilli := some ⟨1250,0⟩ }) == "met"
#guard tag (evaluate .pullDown { metric with stairAreaMilli := some ⟨1251,0⟩ }) == "failed"
#guard tag (evaluate .pullDown { good with stairWeatherStripped := some false }) == "failed"
#guard tag (evaluate .pullDown { good with stairWeatherStripped := none }) == "unknown"
#guard tag (evaluate .pullDown { good with areaUnit := none }) == "unknown"
#guard tag (evaluate .pullDown { good with pullDownStair := some false }) == "outside"

-- Metrics carry readings, accepted labels and limits only.
#guard (metrics .clearance good).compress
  == "{\"lengthUnit\":\"in\",\"ventGapFloorMilli\":3000,\"ventGapMilli\":{\"error\":0,\"value\":3000}}"
#guard (metrics .clearance { good with lengthUnit := some "free text" }).compress
  == "{\"lengthUnit\":null,\"ventGapFloorMilli\":null,\"ventGapMilli\":{\"error\":0,\"value\":3000}}"
#guard (metrics .hatch { good with thermalUnit := some "note" }).compress
  == "{\"ceilingMilliR\":{\"error\":0,\"value\":49000},\"hatchMilliR\":{\"error\":0,\"value\":49000},\"thermalUnit\":null}"
#guard (metrics .recessed { good with fixtureRoute := some "see notes" }).compress
  == "{\"boxFloorMilli\":500,\"boxMaterial\":null,\"boxMilli\":null,\"fixtureRoute\":null,\"flowUnit\":\"cfm\",\"leakageCeilingMilli\":2000,\"leakageMilli\":{\"error\":0,\"value\":2000},\"lengthUnit\":\"in\"}"
#guard (metrics .baffles good).compress == "{}"

-- Record gate and prescriptive scope, for every selector.
#guard all.all fun k =>
  tag (evaluate k { good with prescriptive := some false }) == "review" &&
  tag (evaluate k { good with prescriptive := none }) == "unknown" &&
  tag (evaluate k { good with recordRef := some "  " }) == "unknown" &&
  tag (evaluate k { good with recordRef := none }) == "unknown" &&
  tag (evaluate k { good with recordConfirmed := some false }) == "unknown" &&
  tag (evaluate k { good with inventoryConfirmed := none }) == "unknown" &&
  tag (evaluate k {}) == "unknown"

end Tests

end Oregon.Building.Insulation
