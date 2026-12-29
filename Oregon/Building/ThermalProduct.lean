import Oregon.Building.Measurement

/-! 2026 ORSC N1104.4.1, N1112, N1114 and N1115, Chapter 11 pp. 11, 24–25, 29–30.
    A selected test or label route for one product and its installation group.
    An unsuccessful exception never decides the ordinary compliance path. -/
namespace Oregon.Building.ThermalProduct
open Lean Equipment
open Garage (Reading)

inductive Check where
  | volume | sunroom | smallArea | skyShare | tested | skyBuild | skyDefault
  | windowLabel | skyLabel | sunLabel | calculatedLabel | distribution
  deriving DecidableEq

structure Record where
  recordRef : Option String := none
  recordConfirmed : Option Bool := none
  inventoryConfirmed : Option Bool := none
  newOrAddition : Option Bool := none
  product : Option String := none
  /-- One manufacturer group including affiliates, Oregon installations, one calendar year. -/
  productionBasisConfirmed : Option Bool := none
  installedCount : Option Reading := none
  oneStory : Option Bool := none
  attachedToDwelling : Option Bool := none
  areaBasis : Option String := none
  skylightExemptionConfirmed : Option Bool := none
  glazingMm2 : Option Reading := none
  grossWallsRoofMm2 : Option Reading := none
  heatedFloorMm2 : Option Reading := none
  allGlazingMm2 : Option Reading := none
  decorativeOrUnique : Option Bool := none
  ordinaryManufactured : Option Bool := none
  nfrc100 : Option Bool := none
  nfrcLabel : Option Bool := none
  nfrcCertified : Option Bool := none
  frame : Option String := none
  tripleAcrylic : Option Bool := none
  lowEmissivity : Option Bool := none
  gapUm : Option Reading := none
  /-- A reviewed choice of route, independent from the qualification checks. -/
  labelRoute : Option String := none
  assignedMilliU : Option Reading := none
  componentsShown : Option Bool := none
  ratingShownCorrectly : Option Bool := none
  productionNumber : Option Reading := none
  certificationPrinted : Option Bool := none
  printed : Option Bool := none
  facesRoom : Option Bool := none
  retained : Option Bool := none
  specialNoticesConfirmed : Option Bool := none
  issuedDateShown : Option Bool := none
  unitBasis : Option String := none
  legendHeightUm : Option Reading := none
  allGlazedSurfaces : Option Bool := none
  singleLabel : Option Bool := none
  divisionDesign : Option Bool := none
  sellerAuthorized : Option Bool := none
  /-- One lot for a single product class, manufacturer and calendar year. -/
  salesBasisConfirmed : Option Bool := none
  soldCount : Option Reading := none
  deriving FromJson, ToJson, Inhabited

def maximum : String → Option Nat
  | "window" => some 750
  | "glazedDoor" => some 500
  | "skylight" => some 1000
  | "sunroom" => some 25
  | _ => none

/-- Area ratios are never rounded to a whole percentage. -/
def ratio (part whole : Reading) (percent : Nat) (above : Bool) : Finding :=
  if part.high * 100 ≤ whole.low * percent then
    if above then .failed "The glazing share does not exceed the strict threshold."
    else .met "The full area interval is within the selected allowance."
  else if whole.high * percent < part.low * 100 then
    if above then .met "The full glazing share exceeds the strict threshold."
    else .failed "Even the lowest possible area share exceeds the allowance."
  else .review "Resolve area uncertainty before using this classification."

theorem ratio_at_most (x y : Reading) (p a b : Nat) (ha : a ≤ x.high) (hb : y.low ≤ b)
    (h : (ratio x y p false).value = some 1) : a * 100 ≤ b * p := by
  unfold ratio at h
  split at h
  · exact Nat.le_trans (Nat.mul_le_mul_right 100 ha)
      (Nat.le_trans ‹_› (Nat.mul_le_mul_right p hb))
  · split at h <;> simp [Finding.value] at h

theorem ratio_strict (x y : Reading) (p a b : Nat) (ha : x.low ≤ a) (hb : b ≤ y.high)
    (h : (ratio x y p true).value = some 1) : b * p < a * 100 := by
  unfold ratio at h
  split at h
  · contradiction
  split at h
  · exact Nat.lt_of_le_of_lt (Nat.mul_le_mul_right p hb)
      (Nat.lt_of_lt_of_le ‹_› (Nat.mul_le_mul_right 100 ha))
  · contradiction

def areaTest (k : Check) (r : Record) : Option Finding := do
  let part ← r.glazingMm2
  let (whole,p,above,basis) ← match k with
    | .sunroom => pure (← r.grossWallsRoofMm2,40,true,"sunroomGlazing")
    | .smallArea => pure (← r.heatedFloorMm2,1,false,"allFeatures")
    | .skyShare => pure (← r.allGlazingMm2,10,false,"allSkylights")
    | _ => none
  guard (r.areaBasis == some basis)
  guard (part.low > 0 && whole.low > 0)
  if k != .smallArea && part.value > whole.value then
    return .review "Reconcile the glazing area with its containing area."
  return ratio part whole p above

def buildTest (r : Record) : Option Finding := do
  let frame ← r.frame
  if frame == "other" then return .failed "The frame does not qualify for this option."
  guard (["wood","thermallyBrokenAluminum","aluminumWithVinylBreak"].contains frame)
  if r.lowEmissivity != some true && r.tripleAcrylic != some true then
    guard (r.lowEmissivity.isSome && r.tripleAcrylic.isSome)
    return .failed "Neither glazing configuration qualifies."
  if r.tripleAcrylic == some true && !r.gapUm.any (fun g => g.low ≥ 12700) then
    return .review "Resolve spacing applicability for the acrylic configuration."
  let gap := (Measurement.Range.mk (← r.gapUm) "um" 12700 none).decideReading
  if gap.value == some 0 && r.tripleAcrylic.isNone then
    return .review "Check whether the alternate acrylic configuration applies."
  return gap

def countRange (x : Reading) (cap : Nat) : Option Measurement.Range := do
  guard (x.low > 0)
  return ⟨x, "count", 1, some cap⟩

def labelTest (k : Check) (r : Record) (cap : Nat) : Option Finding := do
  let number ← countRange (← r.productionNumber) cap
  let mut items := [(r.componentsShown,"component identification"),
    (r.ratingShownCorrectly,"rating and placement")]
  let mut result := number.decideReading
  match k with
  | .windowLabel =>
    if !(← r.printed) then return .review "Resolve the conflicting handwriting provisions."
    items := items ++ [(r.certificationPrinted,"certification"),(r.facesRoom,"orientation"),
      (r.retained,"retention through inspection")]
  | .skyLabel =>
    let minimum ← match ← r.unitBasis with
      | "US" => some 19050
      | "SI" => some 20000
      | _ => none
    let height ← r.legendHeightUm
    if minimum == 20000 && height.high ≥ 19050 && height.low < 20000 then
      return .review "Resolve the difference between the printed legend dimensions."
    let size := (Measurement.Range.mk height "um" minimum none).decideReading
    if size.value == some 0 || result.value == some 1 then result := size
    items := items ++ [(r.certificationPrinted,"certification"),(r.issuedDateShown,"issue date"),
      (r.specialNoticesConfirmed,"required notices and area statement")]
  | .sunLabel =>
    items := items ++ [(r.certificationPrinted,"certification"),(r.singleLabel,"single label"),
      (r.allGlazedSurfaces,"surface inventory")]
  | .calculatedLabel =>
    items := items ++ [(r.specialNoticesConfirmed,"calculated rating designation")]
  | _ => return .review "Confirm the selected label route."
  let inspected ← assess "The selected label fields and limits are documented." items
  if inspected.value == some 0 || result.value == some 1 then return inspected
  return result

def evaluate (k : Check) (r : Record) : Option Finding := do
  guard (r.recordConfirmed == some true && r.inventoryConfirmed == some true &&
    r.recordRef.any (fun ref => !ref.trimAscii.isEmpty))
  if [Check.tested,.skyShare,.skyBuild,.skyDefault].contains k then
    if !(← r.newOrAddition) then return .review "Review the thermal rating scope of existing work."
  let product ← r.product
  let cap ← maximum product
  match k with
  | .volume =>
    guard (r.productionBasisConfirmed == some true)
    if product == "skylight" then guard (r.skylightExemptionConfirmed == some true)
    return (← countRange (← r.installedCount) cap).decideReading
  | .sunroom =>
    guard (product == "sunroom")
    if !(← r.oneStory) then return .failed "The structure has more than one story."
    if !(← r.attachedToDwelling) then return .failed "The structure is detached."
    areaTest k r
  | .smallArea =>
    if !(← r.decorativeOrUnique) then
      return .review "Resolve the narrower feature-glazing exception in N1104.4.1."
    areaTest k r
  | .skyShare =>
    guard (product == "skylight")
    areaTest k r
  | .tested =>
    if !(← r.ordinaryManufactured) then return .outside "Review the selected testing exception separately."
    if product == "sunroom" then return .outside "Review the sunroom exception."
    assess "The ordinary manufactured product has the reviewed rating and certification."
      [(r.nfrc100,"rating method"),(r.nfrcLabel,"label"),(r.nfrcCertified,"certification")]
  | .skyBuild =>
    guard (product == "skylight")
    buildTest r
  | .skyDefault =>
    guard (product == "skylight" && r.labelRoute == some "construction")
    let qualify ← buildTest r
    if qualify.value != some 1 then return .review "Establish the construction exception before using its default."
    return (Measurement.Range.mk (← r.assignedMilliU) "milli-U (IP)" 500 (some 500)).decideReading
  | .distribution =>
    let route ← r.labelRoute
    if route == "nfrc" then return .outside "Review ordinary certification separately."
    guard ((route == "lowVolume" && product != "sunroom") ||
      (product == "sunroom" && route == "sunroom") ||
      (product == "skylight" && ["calculated","construction"].contains route))
    guard (r.salesBasisConfirmed == some true)
    let sale ← countRange (← r.soldCount) cap
    let ok ← assess "The distribution record meets the selected conditions."
      [(r.divisionDesign,"label design"),(r.sellerAuthorized,"seller authorization")]
    if ok.value == some 0 || sale.decideReading.value == some 1 then return ok
    return sale.decideReading
  | _ =>
    let route ← r.labelRoute
    if !["lowVolume","construction","calculated","sunroom"].contains route then
      return .review "Verify the applicable label route."
    if !((k == .windowLabel && product != "sunroom" && route == "lowVolume") ||
         (k == .skyLabel && product == "skylight" && route == "construction") ||
         (k == .calculatedLabel && product == "skylight" && route == "calculated") ||
         (k == .sunLabel && product == "sunroom" && route == "sunroom")) then
      return .outside "This label survey uses a different route."
    labelTest k r cap

theorem missing_inventory (k : Check) (r : Record) (h : r.inventoryConfirmed ≠ some true) :
    evaluate k r = none := by simp [evaluate,guard,h]

def metrics (k : Check) (r : Record) : Json :=
  let cap := r.product.bind maximum
  match k with
  | .volume | .distribution => Json.mkObj [("maximumCount",toJson cap)]
  | .sunroom | .smallArea | .skyShare =>
    let (whole,p) := match k with
      | .sunroom => (r.grossWallsRoofMm2,40)
      | .smallArea => (r.heatedFloorMm2,1)
      | _ => (r.allGlazingMm2,10)
    Json.mkObj [("glazingMm2",toJson r.glazingMm2),("referenceAreaMm2",toJson whole),
      ("percent",toJson p),("strictMinimum",toJson (k == .sunroom))]
  | .skyDefault => Json.mkObj [("assignedMilliU",toJson r.assignedMilliU),("defaultMilliU",toJson 500)]
  | .skyBuild => Json.mkObj [("gapUm",toJson r.gapUm),("minimumLowEGapUm",toJson 12700)]
  | .tested => Json.mkObj []
  | _ =>
    let legend := if k == .skyLabel then r.legendHeightUm else none
    Json.mkObj [("maximumCount",toJson cap),
      ("legendHeightUm",toJson legend)]

section Tests

private def tag (k : Check) (r : Record) : String :=
  match evaluate k r with
  | some (.met _) => "met"
  | some (.failed _) => "failed"
  | some (.outside _) => "outside"
  | some (.review _) => "review"
  | none => "unknown"

private def base : Record where
  recordRef := some "survey"
  recordConfirmed := some true
  inventoryConfirmed := some true
  newOrAddition := some true
  product := some "skylight"
  productionBasisConfirmed := some true
  installedCount := some ⟨1000,0⟩
  skylightExemptionConfirmed := some true
  areaBasis := some "allSkylights"
  glazingMm2 := some ⟨100,0⟩
  allGlazingMm2 := some ⟨1000,0⟩
  heatedFloorMm2 := some ⟨10000,0⟩
  decorativeOrUnique := some true
  labelRoute := some "construction"
  frame := some "wood"
  tripleAcrylic := some false
  lowEmissivity := some true
  gapUm := some ⟨12700,0⟩
  assignedMilliU := some ⟨500,0⟩
  productionNumber := some ⟨1000,0⟩
  componentsShown := some true
  ratingShownCorrectly := some true
  certificationPrinted := some true
  issuedDateShown := some true
  specialNoticesConfirmed := some true
  unitBasis := some "US"
  legendHeightUm := some ⟨19050,0⟩

private def sun : Record :=
  { base with
    product := some "sunroom", areaBasis := some "sunroomGlazing", attachedToDwelling := some true,
    oneStory := some true, grossWallsRoofMm2 := some ⟨250,0⟩ }

#guard tag .sunroom sun == "failed"
#guard tag .sunroom { sun with glazingMm2 := some ⟨101,0⟩ } == "met"
#guard tag .sunroom { sun with glazingMm2 := some ⟨101,1⟩ } == "review"
#guard tag .sunroom { sun with oneStory := none } == "unknown"
#guard tag .skyShare base == "met"
#guard tag .skyShare { base with allGlazingMm2 := some ⟨999,0⟩ } == "failed"
#guard tag .skyShare { base with allGlazingMm2 := some ⟨1000,1⟩ } == "review"
#guard tag .skyShare { base with glazingMm2 := some ⟨1001,0⟩ } == "review"
private def feature : Record := { base with areaBasis := some "allFeatures" }
#guard tag .smallArea base == "unknown"
#guard tag .smallArea feature == "met"
#guard tag .smallArea { feature with decorativeOrUnique := some false } == "review"
#guard tag .smallArea { feature with heatedFloorMm2 := some ⟨9999,0⟩ } == "failed"
#guard tag .volume base == "met"
#guard tag .volume { base with installedCount := some ⟨1001,0⟩ } == "failed"
#guard tag .volume { base with installedCount := some ⟨1000,1⟩ } == "review"
#guard tag .volume { base with product := some "window", installedCount := some ⟨750,0⟩ } == "met"
#guard tag .volume { base with product := some "glazedDoor", installedCount := some ⟨501,0⟩ } == "failed"
#guard tag .volume { sun with installedCount := some ⟨25,0⟩ } == "met"
#guard tag .volume { base with productionBasisConfirmed := none } == "unknown"
#guard tag .skyBuild { base with gapUm := some ⟨12699,0⟩ } == "failed"
#guard tag .skyBuild { base with gapUm := some ⟨12700,1⟩ } == "review"
#guard tag .skyBuild { base with tripleAcrylic := some true, gapUm := none } == "review"
#guard tag .skyBuild { base with tripleAcrylic := none } == "met"
#guard tag .skyBuild { base with frame := some "other" } == "failed"
#guard tag .skyDefault base == "met"
#guard tag .skyDefault { base with assignedMilliU := some ⟨499,0⟩ } == "failed"
#guard tag .skyDefault { base with gapUm := some ⟨12699,0⟩ } == "review"
#guard tag .skyLabel base == "met"
#guard tag .skyLabel { base with unitBasis := some "SI" } == "review"
#guard tag .skyLabel { base with legendHeightUm := some ⟨19050,1⟩ } == "review"
#guard tag .windowLabel { base with
    product := some "window", labelRoute := some "lowVolume",
    printed := some false } == "review"
#guard tag .sunLabel { sun with
    labelRoute := some "sunroom", productionNumber := some ⟨25,0⟩,
    allGlazedSurfaces := some true, singleLabel := some false } == "failed"
#guard tag .calculatedLabel { base with labelRoute := some "calculated" } == "met"
#guard tag .distribution { base with
    salesBasisConfirmed := some true, soldCount := some ⟨1001,0⟩,
    divisionDesign := some true, sellerAuthorized := some true } == "failed"
#guard tag .tested { base with ordinaryManufactured := some false } == "outside"
#guard tag .tested { base with
    ordinaryManufactured := some true, nfrc100 := some true,
    nfrcLabel := some true, nfrcCertified := none } == "unknown"

#guard tag .volume { base with skylightExemptionConfirmed := none } == "unknown"
#guard tag .distribution { base with labelRoute := some "nfrc" } == "outside"
#guard tag .volume { base with newOrAddition := none } == "met"
#guard tag .skyShare { base with newOrAddition := none } == "unknown"
#guard tag .tested { sun with ordinaryManufactured := some true } == "outside"
#guard [Check.volume,.distribution,.windowLabel,.sunLabel,.skyLabel,.calculatedLabel].all
  (fun k => metrics k base == metrics k { base with
    recordRef := none, installedCount := none,
    soldCount := some ⟨47,0⟩, productionNumber := none, frame := none, labelRoute := none, unitBasis := none })

end Tests
end Oregon.Building.ThermalProduct
