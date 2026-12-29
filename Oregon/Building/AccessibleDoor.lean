import Oregon.Building.Measurement

/-! DOJ 2010 ADA §§404.2.3, 404.2.5 and 404.2.7 through 404.2.9 with §§303.2, 303.3. A new, single-leaf,
    manually operated swinging door on an accessible route. Lengths and absolute
    errors are in µm. The record selects the published US or SI dimensions. -/
namespace Oregon.Building.AccessibleDoor
open Lean Equipment
open Garage (Reading)

inductive Check where
  | width | threshold | hardware | closer | spring | force
  deriving DecidableEq

structure Record where
  accessibleRoute : Option Bool := none
  userPassage : Option Bool := none
  manualSwinging : Option Bool := none
  singleLeaf : Option Bool := none
  newConstruction : Option Bool := none
  unitBasis : Option String := none
  /-- Width taken between the door face and the opposite stop with the leaf open 90°. -/
  openNinetyConfirmed : Option Bool := none
  clearWidthUm : Option Reading := none
  /-- Depth of the opening along the direction of travel. -/
  openingDepthUm : Option Reading := none
  /-- The measured width already reflects every projection below the upper
      projection zone, and nothing else needs a separate projection review. -/
  projectionsAccounted : Option Bool := none
  thresholdProvided : Option Bool := none
  thresholdHeightUm : Option Reading := none
  /-- The rise above the vertical allowance is beveled no steeper than 1:2. -/
  bevelConfirmed : Option Bool := none
  recordRef : Option String := none
  recordConfirmed : Option Bool := none
  operatingPointConfirmed : Option Bool := none
  hardwareHeightUm : Option Reading := none
  closerType : Option String := none
  testStartDegrees : Option Nat := none
  testEndDegrees : Option Nat := none
  closingMs : Option Reading := none
  interior : Option Bool := none
  fireDoor : Option Bool := none
  sustainedOnly : Option Bool := none
  forceUnit : Option String := none
  openingForce : Option Reading := none
  deriving FromJson, ToJson, Inhabited

structure Limits where
  depthTrigger : Nat
  width : Nat
  deepWidth : Nat
  vertical : Nat
  threshold : Nat

def limits (basis : String) : Option Limits :=
  if basis == "US" then some ⟨609600, 812800, 914400, 6350, 12700⟩
  else if basis == "SI" then some ⟨610000, 815000, 915000, 6400, 13000⟩
  else none

/-- Lowest and highest minimum width the depth interval can call for. -/
def requiredWidth (l : Limits) (depth : Reading) : Nat × Nat :=
  if depth.high ≤ l.depthTrigger then (l.width, l.width)
  else if depth.low > l.depthTrigger then (l.deepWidth, l.deepWidth)
  else (l.width, l.deepWidth)

def clearWidth (l : Limits) (depth width : Reading) : Finding :=
  if width.low ≥ (requiredWidth l depth).2 then .met "The lower bound meets the minimum clear width."
  else if width.high < (requiredWidth l depth).1 then .failed "The upper bound falls below the minimum clear width."
  else .review "Resolve the width or depth uncertainty near the limit."

/-- A met finding covers the deeper-opening minimum unless the whole depth
    interval sits at or below the trigger. -/
theorem clearWidth_sound (l : Limits) (depth width : Reading)
    (met : (clearWidth l depth width).value = some 1) :
    (depth.high ≤ l.depthTrigger → l.width ≤ width.low) ∧
    (l.depthTrigger < depth.high → l.deepWidth ≤ width.low) := by
  unfold clearWidth at met
  split at met
  · rename_i h
    unfold requiredWidth at h
    constructor <;> intro _ <;> (split at h <;> try split at h) <;> simp at h <;> omega
  · split at met <;> simp [Finding.value] at met

def thresholdHeight (l : Limits) (height : Reading) (bevel : Option Bool) : Option Finding :=
  if height.low > l.threshold then some (.failed "The lower bound exceeds the maximum height.")
  else if height.high ≤ l.vertical then some (.met "The height stays within the vertical allowance.")
  else if height.high ≤ l.threshold then
    match bevel with
    | some true => some (.met "The height stays within the maximum and the edge is beveled.")
    | some false =>
      if height.low > l.vertical then some (.failed "The edge above the vertical allowance lacks a bevel.")
      else some (.review "Resolve the height near the vertical allowance.")
    | none => none
  else some (.review "Resolve the height uncertainty near the maximum.")

theorem thresholdHeight_sound (l : Limits) (height : Reading) (bevel : Option Bool)
    (ordered : l.vertical ≤ l.threshold) (f : Finding)
    (result : thresholdHeight l height bevel = some f) (met : f.value = some 1) :
    height.high ≤ l.threshold ∧ (l.vertical < height.high → bevel = some true) := by
  unfold thresholdHeight at result
  repeat' split at result
  all_goals first
    | contradiction
    | (injection result with h; subst h; simp [Finding.value] at met; done)
    | exact ⟨by omega, fun _ => by omega⟩
    | exact ⟨by assumption, fun _ => rfl⟩

/-- Inspection readings have independent absolute errors. Never infer a force
    unit or closing device from the length scale or IFC operation type. -/
def testRange (k : Check) (r : Record) : Option Measurement.Range := do
  guard (r.recordConfirmed == some true && r.recordRef.any (fun ref => !ref.trimAscii.isEmpty))
  let us := (← r.unitBasis) == "US"
  match k with
  | .hardware =>
    guard (r.operatingPointConfirmed == some true)
    return ⟨← r.hardwareHeightUm, "um", if us then 863600 else 865000,
            some (if us then 1219200 else 1220000)⟩
  | .closer | .spring =>
    let closer := k == .closer
    guard (r.closerType == some (if closer then "closer" else "spring"))
    guard (r.testStartDegrees == some (if closer then 90 else 70) &&
           r.testEndDegrees == some (if closer then 12 else 0))
    return ⟨← r.closingMs, "ms", if closer then 5000 else 1500, none⟩
  | .force =>
    guard (r.interior == some true && r.fireDoor == some false && r.sustainedOnly == some true)
    let unit := if us then "milliLbf" else "mN"
    guard (r.forceUnit == some unit)
    return ⟨← r.openingForce, unit, 0, some (if us then 5000 else 22200)⟩
  | _ => none

theorem missing_test_record (k : Check) (r : Record) (h : r.recordConfirmed ≠ some true) :
    testRange k r = none := by simp [testRange, guard, h]

def evaluate (k : Check) (r : Record) : Option Finding := do
  if !(← r.accessibleRoute) then return .outside "Review doors outside the federal accessible route separately."
  if !(← r.userPassage) then return .outside "Review openings without user passage separately."
  if !(← r.manualSwinging) then return .outside "Review automatic, sliding, folding or revolving doors separately."
  if !(← r.singleLeaf) then return .review "Survey the active leaf of the multiple-leaf doorway."
  if !(← r.newConstruction) then return .review "Review the existing or altered door and its exceptions."
  let some l := limits (← r.unitBasis) | return .review "Select the published dimensional basis."
  match k with
  | .width =>
    guard (r.openNinetyConfirmed == some true)
    let width ← r.clearWidthUm
    let depth ← r.openingDepthUm
    guard (width.low > 0)
    if !(← r.projectionsAccounted) then return .review "Review projections into the opening."
    return clearWidth l depth width
  | .threshold =>
    if !(← r.thresholdProvided) then return .met "The doorway has no threshold."
    thresholdHeight l (← r.thresholdHeightUm) r.bevelConfirmed

  | .hardware | .closer | .spring | .force =>
    if k == .force then
      if ← r.fireDoor then return .review "Confirm the fire door force with the authority."
      if !(← r.interior) then return .outside "This check covers interior hinged doors."
    if k == .closer || k == .spring then
      let device ← r.closerType
      if !["closer","spring","none"].contains device then return .review "Confirm the installed closing devices."
      if device != (if k == .closer then "closer" else "spring") then
        return .outside "This closing device was not recorded."
    return (← testRange k r).decideReading

def metrics (k : Check) (r : Record) : Json :=
  let l := r.unitBasis.bind limits
  match k with
  | .width => Json.mkObj [("clearWidthUm",toJson r.clearWidthUm), ("openingDepthUm",toJson r.openingDepthUm),
      ("minimumClearWidthUm",toJson (do
        let (least, most) := requiredWidth (← l) (← r.openingDepthUm)
        if least == most then some least else none)),
      ("depthTriggerUm",toJson (l.map (·.depthTrigger))), ("unitBasis",toJson r.unitBasis)]
  | .threshold => Json.mkObj [("thresholdHeightUm",toJson r.thresholdHeightUm),
      ("maximumThresholdUm",toJson (l.map (·.threshold))),
      ("verticalAllowanceUm",toJson (l.map (·.vertical))), ("unitBasis",toJson r.unitBasis)]

  | _ => Json.mkObj [("comparison", toJson (testRange k r))]

/-! Tests. -/
private def base : Record where
  accessibleRoute := some true
  userPassage := some true
  manualSwinging := some true
  singleLeaf := some true
  newConstruction := some true
  unitBasis := some "US"
  openNinetyConfirmed := some true
  clearWidthUm := some ⟨820000,2000⟩
  openingDepthUm := some ⟨150000,2000⟩
  projectionsAccounted := some true
  thresholdProvided := some true
  thresholdHeightUm := some ⟨6000,200⟩

private def value (k : Check) (r : Record) := (evaluate k r).bind (·.value)
private def isReview : Option Finding → Bool | some (.review _) => true | _ => false
private def isOutside : Option Finding → Bool | some (.outside _) => true | _ => false

private def inspected : Record :=
  { base with recordRef := some "A", recordConfirmed := some true, operatingPointConfirmed := some true,
              closerType := some "closer", testStartDegrees := some 90, testEndDegrees := some 12,
              interior := some true, fireDoor := some false, sustainedOnly := some true,
              forceUnit := some "milliLbf" }
#guard value .hardware { inspected with hardwareHeightUm := some ⟨863600,0⟩ } == some 1
#guard value .hardware { inspected with hardwareHeightUm := some ⟨1219201,0⟩ } == some 0
#guard isReview (evaluate .closer { inspected with closingMs := some ⟨5000,1⟩ })
#guard value .spring { inspected with closerType := some "spring", testStartDegrees := some 70,
                                      testEndDegrees := some 0, closingMs := some ⟨1499,0⟩ } == some 0
#guard value .force { inspected with openingForce := some ⟨5000,0⟩ } == some 1
#guard isReview (evaluate .force { inspected with fireDoor := some true })
#guard (evaluate .force { inspected with forceUnit := some "mN", openingForce := some ⟨1,0⟩ }).isNone

-- Width: US and SI limits, exact boundaries, uncertainty.
#guard value .width base == some 1
#guard value .width { base with clearWidthUm := some ⟨812800,0⟩ } == some 1
#guard isReview (evaluate .width { base with clearWidthUm := some ⟨812800,1⟩ })
#guard value .width { base with clearWidthUm := some ⟨812000,799⟩ } == some 0
#guard isReview (evaluate .width { base with clearWidthUm := some ⟨812000,800⟩ })
#guard isReview (evaluate .width { base with unitBasis := some "SI", clearWidthUm := some ⟨814500,500⟩ })
#guard value .width { base with unitBasis := some "SI", clearWidthUm := some ⟨813000,1000⟩ } == some 0
#guard value .width { base with unitBasis := some "SI", clearWidthUm := some ⟨815000,0⟩ } == some 1
#guard value .width { base with unitBasis := some "SI", clearWidthUm := some ⟨814999,0⟩ } == some 0
-- Depth trigger applies only above the trigger depth.
#guard value .width { base with openingDepthUm := some ⟨609600,0⟩ } == some 1
#guard value .width { base with openingDepthUm := some ⟨609601,0⟩ } == some 0
#guard value .width { base with openingDepthUm := some ⟨700000,0⟩, clearWidthUm := some ⟨914400,0⟩ } == some 1
#guard value .width { base with openingDepthUm := some ⟨700000,0⟩, clearWidthUm := some ⟨914399,0⟩ } == some 0
#guard value .width { base with unitBasis := some "SI", openingDepthUm := some ⟨610000,0⟩, clearWidthUm := some ⟨815000,0⟩ } == some 1
#guard value .width { base with unitBasis := some "SI", openingDepthUm := some ⟨610001,0⟩, clearWidthUm := some ⟨914400,0⟩ } == some 0
-- Depth straddling the trigger: decisive only when both candidate minimums agree.
#guard isReview (evaluate .width { base with openingDepthUm := some ⟨609600,1000⟩ })
#guard value .width { base with openingDepthUm := some ⟨609600,1000⟩, clearWidthUm := some ⟨920000,1000⟩ } == some 1
#guard value .width { base with openingDepthUm := some ⟨609600,1000⟩, clearWidthUm := some ⟨800000,1000⟩ } == some 0
-- Scope and exceptions.
#guard isOutside (evaluate .width { base with accessibleRoute := some false })
#guard isOutside (evaluate .width { base with userPassage := some false })
#guard isOutside (evaluate .threshold { base with manualSwinging := some false })
#guard isReview (evaluate .width { base with singleLeaf := some false })
#guard isReview (evaluate .width { base with newConstruction := some false })
#guard isReview (evaluate .threshold { base with newConstruction := some false, thresholdHeightUm := some ⟨19000,0⟩ })
#guard isReview (evaluate .width { base with unitBasis := some "metric" })
#guard isReview (evaluate .width { base with projectionsAccounted := some false })
-- Missing facts give no finding.
#guard (evaluate .width {}).isNone
#guard (evaluate .threshold {}).isNone
#guard (evaluate .width { base with unitBasis := none }).isNone
#guard (evaluate .width { base with openNinetyConfirmed := none }).isNone
#guard (evaluate .width { base with openNinetyConfirmed := some false }).isNone
#guard (evaluate .width { base with clearWidthUm := none }).isNone
#guard (evaluate .width { base with clearWidthUm := some ⟨0,0⟩ }).isNone
#guard (evaluate .width { base with openingDepthUm := none }).isNone
#guard (evaluate .width { base with projectionsAccounted := none }).isNone
#guard (evaluate .threshold { base with thresholdProvided := none }).isNone
#guard (evaluate .threshold { base with thresholdHeightUm := none }).isNone
#guard (evaluate .threshold { base with thresholdHeightUm := some ⟨10000,0⟩ }).isNone
-- Threshold: vertical allowance, bevel, maximum, uncertainty.
#guard value .threshold base == some 1
#guard value .threshold { base with thresholdProvided := some false, thresholdHeightUm := none } == some 1
#guard value .threshold { base with thresholdHeightUm := some ⟨6350,0⟩ } == some 1
#guard value .threshold { base with thresholdHeightUm := some ⟨6351,0⟩, bevelConfirmed := some true } == some 1
#guard value .threshold { base with thresholdHeightUm := some ⟨6351,0⟩, bevelConfirmed := some false } == some 0
#guard isReview (evaluate .threshold { base with thresholdHeightUm := some ⟨6350,100⟩, bevelConfirmed := some false })
#guard value .threshold { base with thresholdHeightUm := some ⟨12700,0⟩, bevelConfirmed := some true } == some 1
#guard value .threshold { base with thresholdHeightUm := some ⟨12701,0⟩, bevelConfirmed := some true } == some 0
#guard isReview (evaluate .threshold { base with thresholdHeightUm := some ⟨12700,100⟩, bevelConfirmed := some true })
#guard value .threshold { base with thresholdHeightUm := some ⟨19000,0⟩, bevelConfirmed := some true } == some 0
#guard value .threshold { base with unitBasis := some "SI", thresholdHeightUm := some ⟨6400,0⟩ } == some 1
#guard value .threshold { base with unitBasis := some "SI", thresholdHeightUm := some ⟨13000,0⟩, bevelConfirmed := some true } == some 1
#guard value .threshold { base with unitBasis := some "SI", thresholdHeightUm := some ⟨13001,0⟩ } == some 0
-- JSON round trip and metrics.
#guard (fromJson? (α := Record) (toJson base)).toOption.map (value .width) == some (some 1)
#guard ((metrics .width base).getObjValAs? Nat "minimumClearWidthUm").toOption == some 812800
#guard ((metrics .threshold { base with unitBasis := some "SI" }).getObjValAs? Nat
  "maximumThresholdUm").toOption == some 13000

end Oregon.Building.AccessibleDoor
