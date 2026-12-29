import Oregon.Building.Measurement

/-! DOJ 2010 ADA §§608.2–608.8 and 610.3–610.4, PDF 178–188. Ordinary arrangements only.
    "Across" runs parallel to the open face, "inward" perpendicular to it.
    Lengths are µm and outlet temperatures are thousandths of °F (US) or °C (SI).
    The elected basis uses the published figures independently. -/
namespace Oregon.Building.AccessibleShower
open Lean Equipment
open Garage (Reading)
open Measurement (Range)

inductive Check where
  | transferSize | transferEntry | transferClearance
  | rollInSize | rollInEntry | rollInClearance
  | alternateSize | alternateEntry
  | transferControls | rollInControls | alternateControls
  | seatHeight | seatPosition | seatRectangle | seatLShape | seatStrength
  | showerBars | showerSeat | showerOperation
  | showerSpray | showerWater | showerThreshold | showerEnclosure
  deriving DecidableEq

structure Record where
  recordRef : Option String := none
  recordConfirmed : Option Bool := none
  inventoryConfirmed : Option Bool := none
  accessibleRequired : Option Bool := none
  exceptionOrAlternate : Option Bool := none
  centerpointsConfirmed : Option Bool := none
  entryOnFace : Option Bool := none
  entryAtEnd : Option Bool := none
  clearanceAdjacent : Option Bool := none
  fromControlWall : Option Bool := none
  lavatoryOverlap : Option Bool := none
  bars609 : Option Bool := none
  barLayoutVerified : Option Bool := none
  mobilityGuestRoom : Option Bool := none
  seatShape : Option String := none
  seatWallCorrect : Option Bool := none
  seatOriginCorrect : Option Bool := none
  seatLoadBasisConfirmed : Option Bool := none
  seatVerticalStressWithinLimit : Option Bool := none
  seatHorizontalStressWithinLimit : Option Bool := none
  seatHeightUm : Option Reading := none
  seatEntryGapUm : Option Reading := none
  seatRearUm : Option Reading := none
  seatFrontUm : Option Reading := none
  seatSideUm : Option Reading := none
  returnRearUm : Option Reading := none
  returnFrontUm : Option Reading := none
  returnEndUm : Option Reading := none
  seat610 : Option Bool := none
  controls3094 : Option Bool := none
  controlsSurveyed : Option Bool := none
  controlsTowardEntry : Option Bool := none
  controlsAboveBar : Option Bool := none
  controlWall : Option String := none
  controlLowestUm : Option Reading := none
  controlHighestUm : Option Reading := none
  controlOffsetUm : Option Reading := none
  fixedHeadException : Option Bool := none
  medicalCare : Option Bool := none
  longTermCare : Option Bool := none
  transientGuestRoom : Option Bool := none
  residentialDwelling : Option Bool := none
  slabException : Option Bool := none
  existingFacility : Option Bool := none
  reinforcementDisturbed : Option Bool := none
  enclosurePresent : Option Bool := none
  asBuilt : Option Bool := none
  fixedHeadHeightUm : Option Reading := none
  fixedAndHandheld : Option Bool := none
  nonPositiveShutoff : Option Bool := none
  adjustableVerticalBar : Option Bool := none
  barUseClear : Option Bool := none
  rollIn303 : Option Bool := none
  controlsUnobstructed : Option Bool := none
  transferUnobstructed : Option Bool := none
  unitBasis : Option String := none
  showerType : Option String := none
  seatType : Option String := none
  thresholdProfile : Option String := none
  acrossUm : Option Reading := none
  inwardUm : Option Reading := none
  entryUm : Option Reading := none
  clearanceAcrossUm : Option Reading := none
  clearanceInwardUm : Option Reading := none
  hoseUm : Option Reading := none
  waterMilliDegrees : Option Reading := none
  thresholdUm : Option Reading := none
  deriving FromJson, ToJson, Inhabited

def applies (k : Check) (kind : String) : Bool :=
  match k with
  | .transferControls | .transferSize | .transferEntry | .transferClearance => kind == "transfer"
  | .rollInControls | .rollInSize | .rollInEntry | .rollInClearance => kind == "standardRollIn"
  | .alternateControls | .alternateSize | .alternateEntry => kind == "alternateRollIn"
  | _ => true

def dimension (us : Bool) (inches mm : Nat) : Nat :=
  if us then inches * 25400 else mm * 1000

/-- Only constant names, typed measurements and boolean inspections leave the evaluator. -/
structure Evidence where
  ranges : List (String × Range) := []
  inspections : List (String × Bool) := []

def dimensionName : String → String
  | "acrossUm" => "inside span across the opening"
  | "inwardUm" => "inside depth"
  | "entryUm" => "clear opening width"
  | "clearanceAcrossUm" => "floor clearance parallel to the opening"
  | "clearanceInwardUm" => "floor clearance perpendicular to the opening"
  | "controlLowestUm" => "the lowest control or fitting"
  | "controlHighestUm" => "the highest control or fitting"
  | "controlOffsetUm" => "the farthest horizontal reach"
  | "fixedHeadHeightUm" => "fixed head height above the shower finish floor"
  | "hoseUm" => "shower hose length"
  | "waterMilliDegrees" => "outlet temperature"
  | "seatHeightUm" => "seat top height"
  | "seatEntryGapUm" => "seat end gap at the entry"
  | "seatRearUm" => "main rear edge offset"
  | "seatFrontUm" => "main front edge offset"
  | "seatSideUm" => "side gap to the adjacent wall"
  | "returnRearUm" => "return rear edge offset"
  | "returnFrontUm" => "return front edge offset"
  | "returnEndUm" => "return end offset"
  | "thresholdUm" => "threshold height"
  | _ => "the selected dimension"

def Evidence.verdict (e : Evidence) : Finding :=
  if let some (name, _) := e.inspections.find? (fun x => !x.2) then
    .failed ("The inspection found a problem with " ++ name ++ ".")
  else if let some (name, _) := e.ranges.find? (fun x => x.2.decideReading.value == some 0) then
    .failed ("The measured interval misses the requirement for " ++ dimensionName name ++ ".")
  else if e.ranges.all (fun x => x.2.decideReading.value == some 1) then
    .met "The selected dimensions and inspection findings meet this check."
  else .review "Resolve the measurement interval at the selected limit."

theorem interval_sound (e : Evidence) (reason label : String) (x : Range)
    (met : e.verdict = .met reason) (member : (label, x) ∈ e.ranges)
    (n : Nat) (lo : x.reading.low ≤ n) (hi : n ≤ x.reading.high) :
    x.minimum ≤ n ∧ ∀ upper, x.maximum = some upper → n ≤ upper := by
  unfold Evidence.verdict at met
  split at met
  · contradiction
  split at met
  · contradiction
  split at met
  · rename_i h
    have good := List.all_eq_true.mp h (label, x) member
    cases hd : x.decideReading with
    | met _ => exact Measurement.interval_sound x _ hd n lo hi
    | _ => simp [hd, Finding.value] at good
  · contradiction

def evidence (k : Check) (r : Record) (kind : String) (us : Bool) : Option Evidence := do
  let d := dimension us
  let minDim := fun x v => Range.mk x "um" v none
  let fixed := fun x v => Range.mk x "um" v (some v)
  match k with
  | .transferSize | .rollInSize | .alternateSize =>
    guard (← r.centerpointsConfirmed)
    let a ← r.acrossUm
    let i ← r.inwardUm
    let across := if k == .transferSize then fixed a (d 36 915) else minDim a (d 60 1525)
    let inward := if k == .rollInSize then minDim i (d 30 760) else fixed i (d 36 915)
    return { ranges := [("acrossUm", across), ("inwardUm", inward)] }
  | .transferEntry | .rollInEntry | .alternateEntry =>
    let limit := if k == .rollInEntry then d 60 1525 else d 36 915
    let face ← r.entryOnFace
    let extra ← if k == .alternateEntry then do
        pure [("end of long side", ← r.entryAtEnd)]
      else pure []
    return { ranges := [("entryUm", minDim (← r.entryUm) limit)]
             inspections := ("opening face", face) :: extra }
  | .transferClearance | .rollInClearance =>
    let transfer := k == .transferClearance
    if transfer then guard (← r.fromControlWall)
    let across := if transfer then d 48 1220 else d 60 1525
    let inward := if transfer then d 36 915 else d 30 760
    return { ranges := [("clearanceAcrossUm", minDim (← r.clearanceAcrossUm) across),
                        ("clearanceInwardUm", minDim (← r.clearanceInwardUm) inward)]
             inspections := [("adjacency to the opening", ← r.clearanceAdjacent)] }
  | .showerBars =>
    return { inspections := [("grab bar installation", ← r.bars609),
                             ("type-specific bar layout and alignment", ← r.barLayoutVerified)] }
  | .showerSeat =>
    let seat ← r.seatType
    if seat == "none" then
      let needed ← if kind == "transfer" then pure true else r.mobilityGuestRoom
      return { inspections := [("required seating", !needed)] }
    -- §608.4 determines presence. §610.3 governs a provided roll-in seat.
    if kind != "transfer" && seat != "folding" then
      return { inspections := [("folding seat in a roll-in shower", false)] }
    return { inspections := [("seat installation", ← r.seat610)] }
  | .seatHeight =>
    return { ranges := [("seatHeightUm", ⟨← r.seatHeightUm, "um", d 17 430, some (d 19 485)⟩)] }
  | .seatPosition =>
    let wall ← if kind == "transfer" then pure true else r.seatWallCorrect
    return { ranges := [("seatEntryGapUm", ⟨← r.seatEntryGapUm, "um", 0, some (d 3 75)⟩)],
             inspections := [("mounting wall", wall), ("starting wall", ← r.seatOriginCorrect)] }
  | .seatRectangle | .seatLShape =>
    let main : List (String × Range) :=
      [("seatRearUm", ⟨← r.seatRearUm, "um", 0, some (if us then 63500 else 64000)⟩),
       ("seatFrontUm", ⟨← r.seatFrontUm, "um", d 15 380, some (d 16 405)⟩)]
    let gap := if us then 38100 else 38000
    if k == .seatRectangle then
      return { ranges := main ++ [("seatSideUm", ⟨← r.seatSideUm, "um", 0, some gap⟩)] }
    return { ranges := main ++
      [("returnRearUm", ⟨← r.returnRearUm, "um", 0, some gap⟩),
       ("returnFrontUm", ⟨← r.returnFrontUm, "um", d 14 355, some (d 15 380)⟩),
       ("returnEndUm", ⟨← r.returnEndUm, "um", d 22 560, some (d 23 585)⟩)] }
  | .seatStrength =>
    guard (← r.seatLoadBasisConfirmed)
    return { inspections := [("vertical load stress", ← r.seatVerticalStressWithinLimit),
                             ("horizontal load stress", ← r.seatHorizontalStressWithinLimit)] }
  | .showerOperation =>
    return { inspections := [("operation of controls and fittings", ← r.controls3094)] }
  | .transferControls | .rollInControls | .alternateControls =>
    guard (← r.controlsSurveyed)
    let seat ← r.seatType
    guard (["none", "folding", "fixed"].contains seat)
    let wall ← r.controlWall
    let high ← r.controlHighestUm
    guard (high.low > 0)
    let cap := fun x v => Range.mk x "um" 0 (some v)
    let heights := [("controlHighestUm", cap high (d 48 1220))]
    if k == .transferControls then
      guard (seat != "none" && ["oppositeSide", "other"].contains wall)
      let low ← r.controlLowestUm
      guard (low.low > 0 && low.value ≤ high.value)
      let spans := ("controlLowestUm", minDim low (d 38 965)) :: heights
      if wall == "other" then
        return { ranges := spans, inspections := [("wall opposite the seat", false)] }
      return { ranges := ("controlOffsetUm", cap (← r.controlOffsetUm) (d 15 380)) :: spans
               inspections := [("position toward the opening", ← r.controlsTowardEntry)] }
    let flags := [("position above the grab bar", ← r.controlsAboveBar)]
    if seat == "none" then
      let whereWall := if k == .rollInControls then "anyWall" else "farSide"
      guard (wall == whereWall || wall == "other")
      return { ranges := heights
               inspections := ("wall for unseated controls", wall == whereWall) :: flags }
    if wall == "other" then
      return { ranges := heights, inspections := ("wall for seated controls", false) :: flags }
    if k == .rollInControls then guard (wall == "adjacentBack")
    else guard (wall == "adjacentSide" || wall == "oppositeBack")
    let offset := if wall == "oppositeBack" then d 15 380 else d 27 685
    return { ranges := ("controlOffsetUm", cap (← r.controlOffsetUm) offset) :: heights
             inspections := flags }
  | .showerSpray =>
    if r.fixedHeadException == some true then
      let height ← r.fixedHeadHeightUm
      guard (height.low > 0)
      return { ranges := [("fixedHeadHeightUm", ⟨height, "um", 0, some (d 48 1220)⟩)] }
    let bar ← if ← r.adjustableVerticalBar then do
        pure [("grab bar access", ← r.barUseClear)]
      else pure []
    return { ranges := [("hoseUm", minDim (← r.hoseUm) (d 59 1500))]
             inspections := [("fixed and handheld modes", ← r.fixedAndHandheld),
                             ("shutoff function", ← r.nonPositiveShutoff)] ++ bar }
  | .showerWater =>
    let x ← r.waterMilliDegrees
    guard (x.low > 0)
    let limit := if us then 120000 else 49000
    return { ranges := [("waterMilliDegrees", ⟨x, if us then "milliF" else "milliC", 0, some limit⟩)] }
  | .showerThreshold =>
    let x ← r.thresholdUm
    if r.slabException == some true then
      return { ranges := [("thresholdUm", ⟨x, "um", 0, some (d 2 51)⟩)] }
    let limit := if us then 12700 else 13000
    let checks ← if x.high == 0 then pure []
      else if kind == "transfer" then do
        let profile ← r.thresholdProfile
        guard (["beveled", "rounded", "vertical", "other"].contains profile)
        pure [("transfer threshold profile", profile != "other")]
      else do pure [("change of level", ← r.rollIn303)]
    return { ranges := [("thresholdUm", ⟨x, "um", 0, some limit⟩)]
             inspections := checks }
  | .showerEnclosure =>
    let access := [("access to controls and spray", ← r.controlsUnobstructed)]
    if kind != "transfer" && r.seatType == some "none" && r.mobilityGuestRoom == some false then
      return { inspections := access }
    return { inspections := access ++ [("seat transfer", ← r.transferUnobstructed)] }

def evaluate (k : Check) (r : Record) : Option Finding := do
  guard (r.recordConfirmed == some true && r.inventoryConfirmed == some true &&
    r.recordRef.any (fun s => !s.trimAscii.isEmpty))
  if !(← r.accessibleRequired) then return .outside "This shower is outside the selected access scope."
  if ← r.exceptionOrAlternate then return .review "Review the exception or alternate arrangement."
  let kind ← r.showerType
  if !["transfer", "standardRollIn", "alternateRollIn"].contains kind then
    return .review "Confirm the shower configuration."
  if !applies k kind then return .outside "This dimension belongs to another shower configuration."
  let units ← r.unitBasis
  if !["US", "SI"].contains units then return .review "Select the published unit basis."
  if k == .showerEnclosure && r.enclosurePresent == some false then
    return .outside "No enclosure is installed."
  if k == .showerSpray && r.fixedHeadException == some true then
    if r.mobilityGuestRoom == some true || r.fixedAndHandheld == some true then
      return .review "Reconcile the room use and spray selection with the fixed head claim."
    let excluded := [← r.medicalCare, ← r.longTermCare, ← r.transientGuestRoom, ← r.residentialDwelling]
    if excluded.contains true then
      return .review "The fixed head exception is unavailable here. Review the ordinary spray requirements."
  if k == .showerThreshold && r.slabException == some true then
    if kind != "transfer" then return .review "The slab exception only concerns transfer showers."
    if !(← r.existingFacility) then return .review "Use the ordinary threshold check in a new facility."
    if !(← r.reinforcementDisturbed) then return .review "Verify the ordinary threshold and floor construction."
  if (k == .rollInControls || k == .alternateControls) &&
      r.seatType == some "none" && r.mobilityGuestRoom == some true then
    return .review "Resolve the missing required seat before selecting the control location."
  if k == .rollInClearance then
    if ← r.lavatoryOverlap then return .review "Verify any lavatory overlap and the surrounding layout."
  if [.seatHeight, .seatPosition, .seatRectangle, .seatLShape, .seatStrength].contains k then
    let seat ← r.seatType
    if seat == "none" then return .outside "No installed seat to assess. Verify seat presence separately."
    if !["folding", "fixed"].contains seat then return .review "Confirm the installed seat type."
    if k == .seatRectangle || k == .seatLShape then
      let shape ← r.seatShape
      if !["rectangle", "L"].contains shape then return .review "Confirm the seat shape."
      if (k == .seatRectangle) != (shape == "rectangle") then
        return .outside "Use the dimension check for the installed shape."
  if k == .showerSeat then
    let seat ← r.seatType
    if !["none", "folding", "fixed"].contains seat then return .review "Confirm the seat type."
    if kind != "transfer" && seat == "none" then
      if !(← r.mobilityGuestRoom) then return .outside "No seat is required by the selected shower seat check."
  let result := (← evidence k r kind (units == "US")).verdict
  if r.asBuilt == some true && (k == .transferSize || k == .alternateSize) &&
      result.value == some 0 then
    return .review "Evaluate applicable field tolerances before treating a nominal size deviation as a deficiency."
  return result

theorem unconfirmed (k : Check) (r : Record) (h : r.recordConfirmed ≠ some true) :
    evaluate k r = none := by simp [evaluate, guard, h]

def metrics (k : Check) (r : Record) : Json :=
  let units := r.unitBasis.filter (["US", "SI"].contains ·)
  let kind := r.showerType.filter (["transfer", "standardRollIn", "alternateRollIn"].contains ·)
  let data := do
    let t ← kind
    let u ← units
    evidence k r t (u == "US")
  let e := data.getD {}
  Json.mkObj [("unitBasis", toJson units), ("showerType", toJson kind),
    ("comparisons", Json.mkObj (e.ranges.map fun (name, x) => (name, toJson x))),
    ("inspection", Json.mkObj (e.inspections.map fun (name, x) => (name, toJson x)))]

private def exampleRollIn : Record :=
  { recordRef := some "example", recordConfirmed := some true, inventoryConfirmed := some true,
    accessibleRequired := some true, exceptionOrAlternate := some false,
    showerType := some "standardRollIn", unitBasis := some "SI",
    centerpointsConfirmed := some true, acrossUm := some ⟨1525000, 0⟩,
    inwardUm := some ⟨760000, 0⟩ }

#guard ((evaluate .rollInSize exampleRollIn).bind Finding.value) == some 1
#guard ((evaluate .rollInSize { exampleRollIn with inwardUm := some ⟨759999, 0⟩ }).bind
  Finding.value) == some 0
#guard (evaluate .rollInSize { exampleRollIn with inwardUm := some ⟨760000, 1⟩ }).any
  (fun f => match f with | .review _ => true | _ => false)
#guard (evaluate .rollInSize { exampleRollIn with centerpointsConfirmed := none }).isNone

end Oregon.Building.AccessibleShower
