import Oregon.Building.Measurement

/-! 2026 ORSC Chapter 11, N1104.4.1–.2 (p. 11), N1104.4.4 and
    N1104.5–.7.1 (p. 12). One reviewed dwelling inventory. Each affirmative
    observation covers every applicable item. Extrema include absolute
    errors in the same units as the reading. Lengths use the US basis.

    Review establishes applicable groups, exceptions and permitted methods.
    The opening checks do not decide Part III certification, air leakage,
    eligibility for exemptions or competing compliance paths. -/
namespace Oregon.Building.EnvelopeOpenings
open Lean Equipment
open Garage (Reading)
open Measurement (Range)

inductive Check where
  | thermalLabel | solarium | alteration | headers | belowGrade | ceiling | perimeter | hydronic
  deriving DecidableEq

structure Record where
  recordRef : Option String := none
  recordConfirmed : Option Bool := none
  inventoryConfirmed : Option Bool := none
  prescriptive : Option Bool := none
  /-- Nonexempt fenestration after resolving N1115.1–.2 (p. 29). -/
  labelsRequired : Option Bool := none
  labelsPresent : Option Bool := none
  /-- Each label is NFRC certified or state approved for a low-volume product. -/
  nfrcOrApprovedLowVolume : Option Bool := none
  labelsImprinted : Option Bool := none
  partialLowVolumeWriting : Option Bool := none
  labelsFaceInside : Option Bool := none
  labelsShowU : Option Bool := none
  retainedThroughVerification : Option Bool := none
  solariumsPresent : Option Bool := none
  singleLabelPerSolarium : Option Bool := none
  allSurfacesDescribed : Option Bool := none
  /-- New, nonexempt windows in alterations. One confirmed basis for the
      whole group, after resolving N1102.5.1 (p. 4) and any trade-offs.
      "table" uses Table N1102.3(1) (p. 2). "architectural" requires a
      reviewed need to match retained windows under exception 2. -/
  alterationWindows : Option Bool := none
  alterationBasis : Option String := none
  maxWindowMilliU : Option Reading := none
  /-- Headers in walls claiming N1104.5.1 or .2 framing credit. The first
      group spans 1–2 inches inclusive, the second exceeds 2 inches. -/
  shallowHeaders : Option Bool := none
  minHeaderMilliRPerInch : Option Reading := none
  deepHeaders : Option Bool := none
  minDeepHeaderMilliR : Option Reading := none
  heatedBelowGradeWalls : Option Bool := none
  startsAtSubfloorBottom : Option Bool := none
  continuousToFinishedFloor : Option Bool := none
  advancedCeilingClaimed : Option Bool := none
  edgeMethodAccepted : Option Bool := none
  fullValueAtOuterEdge : Option Bool := none
  /-- Includes hatches, framing, permitted fixtures and penetrations. -/
  fullValueAcrossCeiling : Option Bool := none
  slabOnGrade : Option Bool := none
  perimeterContinuous : Option Bool := none
  startsAtSlabTop : Option Bool := none
  monolithic : Option Bool := none
  reachesThickenedEdgeBottom : Option Bool := none
  /-- Review verifies a vertical or qualifying turned path at each point.
      The minimum is over total runs, not separate minima of the legs. -/
  pathGeometryValid : Option Bool := none
  minRunMilliInch : Option Reading := none
  exteriorHorizontal : Option Bool := none
  minDepthBelowGradeMilliInch : Option Reading := none
  hydronicHeat : Option Bool := none
  entireUndersideCovered : Option Bool := none
  minUndersideMilliR : Option Reading := none
  deriving FromJson, ToJson, Inhabited

private def withoutMetrics (f : Finding) : Finding × Json := (f, Json.mkObj [])

/-- Each comparison is an independent constraint. A definite deficiency
    takes priority over uncertainty in another complete reading. -/
private def checkAll (success : String) (fields : List (Option Bool × String))
    (limits : List (String × Range) := []) : Option (Finding × Json) := do
  let observations ← assess success fields
  let issues := fields.filterMap fun (v, label) => if v == some false then some label else none
  let data := Json.mkObj (("issues", toJson issues) :: limits.map fun (key, x) => (key, toJson x))
  if !issues.isEmpty then return (observations, data)
  if let some (key, _) := limits.find? (fun (_, x) => x.decideReading.value == some 0) then
    return (.failed ("The measured interval is outside the limit for " ++ key ++ "."), data)
  if limits.any (fun (_, x) => x.decideReading.value == none) then
    return (.review "Resolve measurement uncertainty at the applicable limit.", data)
  return (observations, data)

private def screen (k : Check) (r : Record) : Option (Finding × Json) := do
  guard (r.recordConfirmed == some true && r.inventoryConfirmed == some true &&
    r.recordRef.any (fun ref => !ref.trimAscii.isEmpty))
  if !(← r.prescriptive) then
    return withoutMetrics (.review "Verify the elected energy compliance path.")
  match k with
  | .thermalLabel =>
    if !(← r.labelsRequired) then
      return withoutMetrics (.outside "The inventory has no required thermal labels.")
    if !(← r.labelsPresent) then
      return withoutMetrics (.failed "A required thermal label is missing.")
    let printed ← r.labelsImprinted
    -- N1115.2 and .2.1 on p. 29 also address handwritten portions.
    if !printed && r.partialLowVolumeWriting == some true then
      return withoutMetrics (.review "Resolve the low-volume handwriting exception for this label.")
    guard (printed || r.partialLowVolumeWriting == some false)
    checkAll "Required thermal labels meet the reviewed form, placement and retention checks."
      [(r.nfrcOrApprovedLowVolume, "label authorization"), (some printed, "printed labeling"),
       (r.labelsFaceInside, "interior orientation"), (r.labelsShowU, "U-factor disclosure"),
       (r.retainedThroughVerification, "retention through inspection and verification")]
  | .solarium =>
    if !(← r.solariumsPresent) then return withoutMetrics (.outside "No solarium is recorded.")
    checkAll "Each solarium has one label accounting for all its glazing."
      [(r.singleLabelPerSolarium, "one label per solarium"),
       (r.allSurfacesDescribed, "description of every glazed surface")]
  | .alteration =>
    if !(← r.alterationWindows) then
      return withoutMetrics (.outside "No new alteration windows require this comparison.")
    let basis ← r.alterationBasis
    if basis != "table" && basis != "architectural" then
      return withoutMetrics (.review "Resolve mixed or alternative window limits before comparing.")
    let x ← r.maxWindowMilliU
    guard (x.low > 0)
    let limit := if basis == "table" then 270 else 650
    checkAll "The highest window U-factor meets the confirmed alteration limit." []
      [("maximum window U-factor", ⟨x, "milliU", 0, some limit⟩)]
  | .headers =>
    let shallow ← r.shallowHeaders
    let deep ← r.deepHeaders
    if !(shallow || deep) then
      return withoutMetrics (.outside "No header voids in the two framing groups require comparison.")
    let first : List (String × Range) ← if shallow then do
      pure [("header R per inch", ⟨← r.minHeaderMilliRPerInch, "milliRPerInch", 4000, none⟩)]
      else pure []
    let second : List (String × Range) ← if deep then do
      pure [("deep header R", ⟨← r.minDeepHeaderMilliR, "milliR", 10000, none⟩)]
      else pure []
    checkAll "Header insulation meets the minimum for each recorded depth group." [] (first ++ second)
  | .belowGrade =>
    if !(← r.heatedBelowGradeWalls) then
      return withoutMetrics (.outside "No below-grade walls enclose heated space.")
    checkAll "Insulation spans the reviewed below-grade wall height."
      [(r.startsAtSubfloorBottom, "coverage at the underside of the above-grade subfloor"),
       (r.continuousToFinishedFloor, "continuous coverage down to the finished floor surface")]
  | .ceiling =>
    if !(← r.advancedCeilingClaimed) then
      return withoutMetrics (.outside "The design does not rely on advanced ceiling framing.")
    checkAll "The ceiling retains the required insulation at the edge and across its surface."
      [(r.edgeMethodAccepted, "permitted edge construction"),
       (r.fullValueAtOuterEdge, "insulation at the exterior wall face"),
       (r.fullValueAcrossCeiling, "insulation across the ceiling including openings")]
  | .perimeter =>
    if !(← r.slabOnGrade) then return withoutMetrics (.outside "No slab on grade is recorded.")
    let common := [(r.perimeterContinuous, "perimeter coverage"),
                   (r.startsAtSlabTop, "coverage from the slab top")]
    if ← r.monolithic then
      return ← checkAll "Perimeter insulation reaches the bottom of the thickened edge."
        (common ++ [(r.reachesThickenedEdgeBottom, "coverage to the thickened edge bottom")])
    let run ← r.minRunMilliInch
    let depth : List (String × Range) ← if ← r.exteriorHorizontal then do
      pure [("exterior burial depth", ⟨← r.minDepthBelowGradeMilliInch, "milliInch", 12000, none⟩)]
      else pure []
    checkAll "Perimeter insulation meets the path, extent and applicable burial checks."
      (common ++ [(r.pathGeometryValid, "perimeter path geometry")])
      (("perimeter run", ⟨run, "milliInch", 24000, none⟩) :: depth)
  | .hydronic =>
    if !(← r.slabOnGrade) then return withoutMetrics (.outside "No slab on grade is recorded.")
    if !(← r.hydronicHeat) then return withoutMetrics (.outside "No hydronic slab heating is recorded.")
    checkAll "The hydronic slab has full underside coverage at the required insulation level."
      [(r.entireUndersideCovered, "full underside coverage")]
      [("underside R", ⟨← r.minUndersideMilliR, "milliR", 10000, none⟩)]

def evaluate (k : Check) (r : Record) : Option Finding := (screen k r).map Prod.fst

def metrics (k : Check) (r : Record) : Json :=
  ((screen k r).map Prod.snd).getD (Json.mkObj [])

theorem unconfirmed (k : Check) (r : Record) (h : r.recordConfirmed ≠ some true) :
    evaluate k r = none := by simp [evaluate, screen, guard, h]

theorem no_inventory_metrics (k : Check) (r : Record) (h : r.inventoryConfirmed ≠ some true) :
    metrics k r = Json.mkObj [] := by
  have absent : screen k r = none := by simp [screen, guard, h]
  simp [metrics, absent]

theorem window_bound (x : Reading) (limit n : Nat) (hn : n ≤ x.high)
    (reason : String) (h : (Range.mk x "milliU" 0 (some limit)).decideReading = .met reason) :
    n ≤ limit := by
  have upper := (Measurement.interval_sound _ reason h x.high
    (by simp [Garage.Reading.low, Garage.Reading.high]; omega) (Nat.le_refl _)).2 limit rfl
  exact Nat.le_trans hn upper

theorem minimum_bound (x : Reading) (unit : String) (limit n : Nat) (hn : x.low ≤ n)
    (reason : String) (h : (Range.mk x unit limit none).decideReading = .met reason) :
    limit ≤ n := by
  have lower := (Measurement.interval_sound _ reason h x.low (Nat.le_refl _)
    (by simp [Garage.Reading.low, Garage.Reading.high]; omega)).1
  exact Nat.le_trans lower hn

section Tests

private def tag : Option Finding → String
  | some (.met _) => "met" | some (.failed _) => "failed"
  | some (.review _) => "review" | some (.outside _) => "outside" | none => "unknown"

private def dwelling : Record where
  recordRef := some "PRIVATE-OPENINGS-1"
  recordConfirmed := some true
  inventoryConfirmed := some true
  prescriptive := some true
  labelsRequired := some true
  labelsPresent := some true
  nfrcOrApprovedLowVolume := some true
  labelsImprinted := some true
  labelsFaceInside := some true
  labelsShowU := some true
  retainedThroughVerification := some true
  solariumsPresent := some true
  singleLabelPerSolarium := some true
  allSurfacesDescribed := some true
  alterationWindows := some true
  alterationBasis := some "table"
  maxWindowMilliU := some ⟨265,5⟩
  shallowHeaders := some true
  minHeaderMilliRPerInch := some ⟨4100,100⟩
  deepHeaders := some true
  minDeepHeaderMilliR := some ⟨10100,100⟩
  heatedBelowGradeWalls := some true
  startsAtSubfloorBottom := some true
  continuousToFinishedFloor := some true
  advancedCeilingClaimed := some true
  edgeMethodAccepted := some true
  fullValueAtOuterEdge := some true
  fullValueAcrossCeiling := some true
  slabOnGrade := some true
  perimeterContinuous := some true
  startsAtSlabTop := some true
  monolithic := some false
  pathGeometryValid := some true
  minRunMilliInch := some ⟨24250,250⟩
  exteriorHorizontal := some true
  minDepthBelowGradeMilliInch := some ⟨12250,250⟩
  hydronicHeat := some true
  entireUndersideCovered := some true
  minUndersideMilliR := some ⟨10100,100⟩

private def deficient : Record :=
  { dwelling with
    labelsShowU := some false, allSurfacesDescribed := some false,
    maxWindowMilliU := some ⟨280,5⟩, minDeepHeaderMilliR := some ⟨9500,100⟩,
    continuousToFinishedFloor := some false, fullValueAtOuterEdge := some false,
    minDepthBelowGradeMilliInch := some ⟨11500,250⟩, minUndersideMilliR := some ⟨9500,100⟩ }

private def checks := [Check.thermalLabel, .solarium, .alteration, .headers, .belowGrade,
  .ceiling, .perimeter, .hydronic]

#guard checks.all fun k =>
  tag (evaluate k dwelling) == "met" &&
  tag (evaluate k deficient) == "failed" &&
  tag (evaluate k { dwelling with recordRef := some "  " }) == "unknown" &&
  tag (evaluate k { dwelling with recordConfirmed := some false }) == "unknown" &&
  tag (evaluate k { dwelling with inventoryConfirmed := none }) == "unknown" &&
  tag (evaluate k { dwelling with prescriptive := none }) == "unknown" &&
  tag (evaluate k { dwelling with prescriptive := some false }) == "review" &&
  (metrics k { dwelling with inventoryConfirmed := some false }).compress == "{}"

#guard tag (evaluate .thermalLabel { dwelling with labelsRequired := some false }) == "outside"
#guard tag (evaluate .thermalLabel { dwelling with
  labelsPresent := some false,
  labelsImprinted := none }) == "failed"
#guard tag (evaluate .thermalLabel { dwelling with
  labelsImprinted := some false,
  partialLowVolumeWriting := some true }) == "review"
#guard tag (evaluate .thermalLabel { dwelling with
  labelsImprinted := some false,
  partialLowVolumeWriting := some false }) == "failed"
#guard tag (evaluate .thermalLabel { dwelling with labelsImprinted := some false }) == "unknown"
#guard tag (evaluate .thermalLabel { dwelling with retainedThroughVerification := none }) == "unknown"
#guard tag (evaluate .solarium { dwelling with solariumsPresent := some false }) == "outside"
#guard tag (evaluate .solarium { dwelling with singleLabelPerSolarium := some false }) == "failed"
#guard tag (evaluate .solarium { dwelling with allSurfacesDescribed := none }) == "unknown"

private def windows (basis : String) (x : Reading) : Record :=
  { dwelling with alterationBasis := some basis, maxWindowMilliU := some x }

#guard tag (evaluate .alteration { dwelling with alterationWindows := some false }) == "outside"
#guard tag (evaluate .alteration (windows "table" ⟨270,1⟩)) == "review"
#guard tag (evaluate .alteration (windows "table" ⟨271,0⟩)) == "failed"
#guard tag (evaluate .alteration (windows "architectural" ⟨650,0⟩)) == "met"
#guard tag (evaluate .alteration (windows "architectural" ⟨651,0⟩)) == "failed"
#guard tag (evaluate .alteration (windows "architectural" ⟨650,1⟩)) == "review"
#guard tag (evaluate .alteration (windows "table" ⟨0,0⟩)) == "unknown"
#guard tag (evaluate .alteration (windows "mixed" ⟨300,0⟩)) == "review"
#guard (metrics .alteration (windows "PRIVATE-OTHER" ⟨300,0⟩)).compress == "{}"

#guard tag (evaluate .headers { dwelling with
  shallowHeaders := some false,
  deepHeaders := some false }) == "outside"
#guard tag (evaluate .headers { dwelling with minHeaderMilliRPerInch := some ⟨3999,0⟩ }) == "failed"
#guard tag (evaluate .headers { dwelling with minHeaderMilliRPerInch := some ⟨4000,1⟩ }) == "review"
#guard tag (evaluate .headers { deficient with minHeaderMilliRPerInch := some ⟨4000,1⟩ }) == "failed"
#guard tag (evaluate .headers { dwelling with minDeepHeaderMilliR := none }) == "unknown"
#guard tag (evaluate .headers { dwelling with
  deepHeaders := some false,
  minDeepHeaderMilliR := none }) == "met"
#guard tag (evaluate .headers { dwelling with
  shallowHeaders := some false,
  minHeaderMilliRPerInch := none }) == "met"
#guard tag (evaluate .belowGrade { dwelling with heatedBelowGradeWalls := some false }) == "outside"
#guard tag (evaluate .belowGrade { dwelling with startsAtSubfloorBottom := none }) == "unknown"
#guard tag (evaluate .ceiling { dwelling with advancedCeilingClaimed := some false }) == "outside"
#guard tag (evaluate .ceiling { dwelling with fullValueAcrossCeiling := none }) == "unknown"
#guard tag (evaluate .ceiling { dwelling with edgeMethodAccepted := some false }) == "failed"

private def monolithicSlab : Record :=
  { dwelling with
    monolithic := some true, reachesThickenedEdgeBottom := some true,
    minRunMilliInch := none, pathGeometryValid := none, exteriorHorizontal := none,
    minDepthBelowGradeMilliInch := none }

#guard tag (evaluate .perimeter monolithicSlab) == "met"
#guard tag (evaluate .perimeter { monolithicSlab with reachesThickenedEdgeBottom := some false }) == "failed"
#guard tag (evaluate .perimeter { monolithicSlab with perimeterContinuous := some false }) == "failed"
#guard tag (evaluate .perimeter { dwelling with
  exteriorHorizontal := some false,
  minDepthBelowGradeMilliInch := none }) == "met"
#guard tag (evaluate .perimeter { dwelling with minDepthBelowGradeMilliInch := none }) == "unknown"
#guard tag (evaluate .perimeter { dwelling with minRunMilliInch := some ⟨23999,0⟩ }) == "failed"
#guard tag (evaluate .perimeter { dwelling with minRunMilliInch := some ⟨24000,1⟩ }) == "review"
#guard tag (evaluate .perimeter { dwelling with minDepthBelowGradeMilliInch := some ⟨12000,1⟩ }) == "review"
#guard tag (evaluate .perimeter { dwelling with slabOnGrade := some false }) == "outside"
#guard tag (evaluate .hydronic { dwelling with hydronicHeat := some false }) == "outside"
#guard tag (evaluate .hydronic { dwelling with slabOnGrade := some false }) == "outside"
#guard tag (evaluate .hydronic { dwelling with entireUndersideCovered := some false }) == "failed"
#guard tag (evaluate .hydronic { dwelling with minUndersideMilliR := some ⟨10000,1⟩ }) == "review"
#guard tag (evaluate .hydronic { dwelling with minUndersideMilliR := none }) == "unknown"
#guard (metrics .solarium deficient).compress == "{\"issues\":[\"description of every glazed surface\"]}"

end Tests

end Oregon.Building.EnvelopeOpenings
