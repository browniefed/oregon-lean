import Oregon.Building.Measurement

/-! DOJ 2010 ADA §§606.2 through 606.5 with §§305.2, 305.3, 305.4, 305.6,
    305.7, 306.2, 306.3 and 309.4, PDF pp. 111–115, 120 and 174–175. One adult
    lavatory or sink that has to comply in new construction. Lengths and
    absolute errors are in µm, times in ms and forces in the unit named by
    the record. The record selects the published US or SI dimensions.
    Depths under the fixture run from its leading edge, leave out the dip of
    the overflow and belong to the one bowl offered for knee and toe space.
    The faucet check is partial: of §309 it covers only the operation limits
    of §309.4, not the clear floor space of §309.2 or the reach of §309.3. -/
namespace Oregon.Building.AccessibleBasin
open Lean Equipment
open Garage (Reading)

inductive Check where
  | floorSpace | alcove | knee | toe | cabinetry | height | faucet | metering | pipes
  deriving DecidableEq

structure Record where
  recordRef : Option String := none
  recordConfirmed : Option Bool := none
  inventoryConfirmed : Option Bool := none
  accessibleRequired : Option Bool := none
  newConstruction : Option Bool := none
  userGroup : Option String := none
  fixtureKind : Option String := none
  unitBasis : Option String := none
  privateOfficeOnly : Option Bool := none
  dwellingUnit : Option Bool := none
  approach : Option String := none
  /-- §606.2 exception 1: the space holds a cooktop or a conventional range.
      Either one rules out the parallel approach to a kitchen sink. -/
  cooktopInSpace : Option Bool := none
  floorWidthUm : Option Reading := none
  floorLengthUm : Option Reading := none
  surfaceConfirmed : Option Bool := none
  levelConfirmed : Option Bool := none
  /-- §305.6: one full unobstructed side of the clear floor space adjoins an
      accessible route or, as the alternative, another clear floor space. -/
  routeAdjoins : Option Bool := none
  confinedThreeSides : Option Bool := none
  alcoveDepthUm : Option Reading := none
  alcoveWidthUm : Option Reading := none
  multiBowl : Option Bool := none
  designatedBowl : Option Bool := none
  cabinetryBelow : Option Bool := none
  cabinetryCleared : Option Bool := none
  kneeDepthAtNineUm : Option Reading := none
  kneeDepthAtTwentySevenUm : Option Reading := none
  kneeWidthUm : Option Reading := none
  taperConfirmed : Option Bool := none
  toeDepthUm : Option Reading := none
  toeHeightUm : Option Reading := none
  toeWidthUm : Option Reading := none
  removableWithoutFixture : Option Bool := none
  floorExtends : Option Bool := none
  wallsFinished : Option Bool := none
  adjustable : Option Bool := none
  /-- §606.3: front of the higher of the rim or the counter surface, above the
      finish floor. The two adjustable readings measure the same point at the
      lowest and highest settings. -/
  rimHeightUm : Option Reading := none
  adjustableLowUm : Option Reading := none
  adjustableHighUm : Option Reading := none
  /-- §606.3 exception 2: rough-in plumbing permits supply and drain connections
      for a sink mounted at the prescribed 29 inches (735 mm), whatever the
      lowest setting of the installed sink is. -/
  roughInAtLimit : Option Bool := none
  faucetOperation : Option String := none
  oneHandOperable : Option Bool := none
  graspFree : Option Bool := none
  touchFreeConfirmed : Option Bool := none
  forceUnit : Option String := none
  activationForce : Option Reading := none
  metering : Option Bool := none
  openMs : Option Reading := none
  supplyProtection : Option String := none
  drainProtection : Option String := none
  surfacesSmooth : Option Bool := none
  deriving FromJson, ToJson, Inhabited

/-- Published pairs. `floorLengthUm` is the long side of the floor space
    outside the fixture. `kneeLower` and `kneeUpper` are the two survey heights. -/
structure Limits where
  clearWidth : Nat
  floorLength : Nat
  underDepth : Nat
  forwardTrigger : Nat
  forwardAlcove : Nat
  parallelTrigger : Nat
  parallelAlcove : Nat
  kneeLower : Nat
  kneeUpper : Nat
  kneeLow : Nat
  kneeHigh : Nat
  toeDepth : Nat
  toeBeyond : Nat
  rim : Nat
  adjustableLow : Nat
  adjustableHigh : Nat
  forceUnit : String
  force : Nat

def limits (basis : String) : Option Limits :=
  if basis == "US" then
    some ⟨762000, 1219200, 635000, 609600, 914400, 381000, 1524000, 228600, 685800,
          279400, 203200, 431800, 152400, 863600, 736600, 914400, "milliLbf", 5000⟩
  else if basis == "SI" then
    some ⟨760000, 1220000, 635000, 610000, 915000, 380000, 1525000, 230000, 685000,
          280000, 205000, 430000, 150000, 865000, 735000, 915000, "mN", 22200⟩
  else none

def openMinimumMs : Nat := 10000

def atLeast (x : Reading) (limit : Nat) : Option Bool :=
  if limit ≤ x.low then some true else if x.high < limit then some false else none

def atMost (x : Reading) (limit : Nat) : Option Bool :=
  if x.high ≤ limit then some true else if limit < x.low then some false else none

theorem atLeast_sound (x : Reading) (limit : Nat) (h : atLeast x limit = some true)
    (n : Nat) (hn : x.low ≤ n) : limit ≤ n := by
  unfold atLeast at h
  split at h
  · omega
  · split at h <;> contradiction

theorem atMost_sound (x : Reading) (limit : Nat) (h : atMost x limit = some true)
    (n : Nat) (hn : n ≤ x.high) : n ≤ limit := by
  unfold atMost at h
  split at h
  · omega
  · split at h <;> contradiction

/-- One deficiency fails, every part proven meets, anything else is unresolved. -/
def settle (success : String) (parts : List (Option Bool × String)) : Finding :=
  if parts.any (·.1 == some false) then
    .failed ("The survey falls outside the limit for " ++ String.intercalate ", "
      (parts.filterMap fun (v, label) => if v == some false then some label else none) ++ ".")
  else if parts.all (·.1 == some true) then .met success
  else .review "Resolve the measurement uncertainty at the limit."

theorem settle_met (success : String) (parts : List (Option Bool × String))
    (met : (settle success parts).value = some 1) : ∀ p ∈ parts, p.1 = some true := by
  unfold settle at met
  split at met
  · simp [Finding.value] at met
  · split at met
    · rename_i every
      intro p hp
      simpa using List.all_eq_true.mp every p hp
    · simp [Finding.value] at met

/-- §§305.4, 306.2.2 and 306.2.4: depth under the fixture that counts as clear
    floor space. It stops at the toe depth, at the maximum depth under an
    element and at the published distance past the knee depth at the lower
    survey height. -/
def underCredit (l : Limits) (toe knee : Nat) : Nat :=
  min toe (min l.underDepth (knee + l.toeBeyond))

theorem underCredit_mono (l : Limits) (toe toe' knee knee' : Nat)
    (ht : toe ≤ toe') (hk : knee ≤ knee') : underCredit l toe knee ≤ underCredit l toe' knee' := by
  unfold underCredit
  omega

/-- Floor length in front of the fixture plus the credited depth under it. -/
def creditedLength (l : Limits) (front toe knee : Reading) : Option Bool :=
  if l.floorLength ≤ front.low + underCredit l toe.low knee.low then some true
  else if front.high + underCredit l toe.high knee.high < l.floorLength then some false else none

theorem creditedLength_sound (l : Limits) (front toe knee : Reading)
    (h : creditedLength l front toe knee = some true) :
    l.floorLength ≤ front.low + toe.low ∧ l.floorLength ≤ front.low + l.underDepth ∧
    l.floorLength ≤ front.low + (knee.low + l.toeBeyond) := by
  unfold creditedLength underCredit at h
  split at h
  · omega
  · split at h <;> contradiction

/-- A met length holds for every true length inside the three readings. -/
theorem creditedLength_met (l : Limits) (front toe knee : Reading)
    (h : creditedLength l front toe knee = some true) (f t k : Nat)
    (hf : front.low ≤ f) (ht : toe.low ≤ t) (hk : knee.low ≤ k) :
    l.floorLength ≤ f + underCredit l t k := by
  have mono := underCredit_mono l toe.low t knee.low k ht hk
  unfold creditedLength at h
  split at h
  · omega
  · split at h <;> contradiction

/-- A failed length is short for every true length inside the three readings. -/
theorem creditedLength_failed (l : Limits) (front toe knee : Reading)
    (h : creditedLength l front toe knee = some false) (f t k : Nat)
    (hf : f ≤ front.high) (ht : t ≤ toe.high) (hk : k ≤ knee.high) :
    f + underCredit l t k < l.floorLength := by
  have mono := underCredit_mono l t toe.high k knee.high ht hk
  unfold creditedLength at h
  split at h
  · contradiction
  · split at h
    · omega
    · contradiction

/-- On both published bases the minimum knee depth credits exactly the minimum
    toe depth, so no credit above it comes without a deeper knee space. -/
theorem underCredit_at_minimum (basis : String) (l : Limits) (h : limits basis = some l)
    (toe : Nat) : underCredit l toe l.kneeLow ≤ l.toeDepth := by
  unfold limits at h
  split at h
  · injection h with h; subst h; unfold underCredit; simp only; omega
  · split at h
    · injection h with h; subst h; unfold underCredit; simp only; omega
    · contradiction

/-- Toe depth counts no farther than the published distance past the knee
    depth at the lower survey height. -/
def toeCredit (l : Limits) (toe knee : Reading) : Option Bool :=
  if l.toeDepth ≤ min toe.low (knee.low + l.toeBeyond) then some true
  else if min toe.high (knee.high + l.toeBeyond) < l.toeDepth then some false else none

theorem toeCredit_sound (l : Limits) (toe knee : Reading) (h : toeCredit l toe knee = some true) :
    l.toeDepth ≤ toe.low ∧ l.toeDepth ≤ knee.low + l.toeBeyond := by
  unfold toeCredit at h
  split at h
  · omega
  · split at h <;> contradiction

/-- Both published bases keep the toe minimum reachable from the knee minimum. -/
theorem toe_reachable (basis : String) (l : Limits) (h : limits basis = some l) :
    l.toeDepth = l.kneeLow + l.toeBeyond ∧ l.toeDepth ≤ l.underDepth := by
  unfold limits at h
  split at h
  · injection h with h; subst h; decide
  · split at h
    · injection h with h; subst h; decide
    · contradiction

/-- The wider alcove is owed only when the depth passes its trigger. -/
def alcove (trigger width : Nat) (depth clear : Reading) : Finding :=
  if depth.high ≤ trigger then .met "The alcove is no deeper than the depth that widens it."
  else if width ≤ clear.low then .met "The lower bound meets the minimum alcove width."
  else if clear.high < width && trigger < depth.low then
    .failed "The upper bound falls below the minimum alcove width."
  else .review "Resolve the alcove width or depth uncertainty near the limit."

theorem alcove_sound (trigger width : Nat) (depth clear : Reading)
    (met : (alcove trigger width depth clear).value = some 1) :
    trigger < depth.high → width ≤ clear.low := by
  intro deep
  unfold alcove at met
  repeat' split at met
  all_goals simp_all [Finding.value]
  all_goals omega

def kinds : List String := ["lavatory", "sink", "kitchenSink", "wetBar"]

def parallelPermitted (r : Record) : Option Bool := do
  match ← r.fixtureKind with
  | "wetBar" => return true
  | "kitchenSink" => return !(← r.cooktopInSpace)
  | _ => return false

/-- The fixed reason when this fixture needs no knee and toe space. -/
def waived (r : Record) : Option (Option String) := do
  if (← r.fixtureKind) == "lavatory" then
    if ← r.privateOfficeOnly then
      return some "The single-occupant private office lavatory needs no knee or toe space."
  if (← r.approach) == "parallel" then
    if ← parallelPermitted r then
      return some "The permitted parallel approach needs no knee or toe space."
  return none

/-- A finding that settles the knee or toe check before any measurement. -/
def underSpace (r : Record) : Option (Option Finding) := do
  match ← waived r with
  | some reason => return some (.outside reason)
  | none => pure ()
  if !["forward", "parallel"].contains (← r.approach) then
    return some (.review "Record a forward or parallel approach.")
  if ← r.multiBowl then
    if !(← r.designatedBowl) then
      return some (.review "Survey the bowl that provides the knee and toe space.")
  if ← r.cabinetryBelow then
    if !(← r.cabinetryCleared) then
      return some (.review "Survey the space with the removable cabinetry taken out.")
  return none

def floorSpace (l : Limits) (r : Record) : Option Finding := do
  let width ← r.floorWidthUm
  let front ← r.floorLengthUm
  let flags := [(some (← r.surfaceConfirmed), "floor surface"), (some (← r.levelConfirmed), "level floor"),
                (some (← r.routeAdjoins), "adjoining accessible route")]
  let length ← match ← r.approach with
    | "parallel" =>
      if !(← parallelPermitted r) then return .failed "This fixture needs a forward approach."
      pure (atLeast front l.floorLength)
    | "forward" =>
      if (← waived r).isSome then
        -- Space under the fixture is unsurveyed here, so a short front length stays open.
        pure (if atLeast front l.floorLength == some true then some true else none)
      else pure (creditedLength l front (← r.toeDepthUm) (← r.kneeDepthAtNineUm))
    | _ => return .review "Record a forward or parallel approach."
  return settle "The lower bounds meet the clear floor space."
    (flags ++ [(atLeast width l.clearWidth, "floor space width"), (length, "floor space length")])

def height (l : Limits) (kind : String) (r : Record) : Option Finding := do
  if kind == "lavatory" then
    if ← r.privateOfficeOnly then
      return .outside "The single-occupant private office lavatory has no height limit."
  if ← r.adjustable then
    let high ← r.adjustableHighUm
    guard (high.low > 0)
    if let some low := r.adjustableLowUm then
      if high.high < low.low then return .review "Reconcile the lowest and highest settings."
    -- The ordinary maximum comes first: under it no setting needs the exception or its rough-in.
    if high.high ≤ l.rim then return .met "Every setting stays within the maximum rim or counter height."
    if kind != "kitchenSink" then
      return .review "Settings above the maximum height are allowed only for dwelling unit kitchen sinks."
    if !(← r.dwellingUnit) then
      return .review "Settings above the maximum height are allowed only for dwelling unit kitchen sinks."
    let low ← r.adjustableLowUm
    let rough ← r.roughInAtLimit
    guard (low.low > 0)
    let allowance := settle "The adjustment range and rough-in meet the dwelling kitchen allowance."
      [(atLeast low l.adjustableLow, "lowest setting"), (atMost high l.adjustableHigh, "highest setting"),
       (some rough, "rough-in for a sink at the lowest permitted height")]
    -- Short of the allowance, the sink fails only when it certainly passes the ordinary maximum.
    if l.rim < high.low || allowance.value == some 1 then return allowance
    return .review "Resolve the highest setting against the maximum rim or counter height."
  let rim ← r.rimHeightUm
  guard (rim.low > 0)
  return settle "The upper bound meets the maximum rim or counter height."
    [(atMost rim l.rim, "rim or counter height")]

def protections : List String := ["insulated", "configured", "none"]

def evaluate (k : Check) (r : Record) : Option Finding := do
  guard (r.recordConfirmed == some true && r.inventoryConfirmed == some true &&
    r.recordRef.any (fun ref => !ref.trimAscii.isEmpty))
  if !(← r.accessibleRequired) then return .outside "This fixture is not required to be accessible."
  match ← r.userGroup with
  | "adult" => pure ()
  | "children6to12" | "children5under" => return .outside "Review fixtures for children separately."
  | _ => return .review "Confirm the primary user group."
  if !(← r.newConstruction) then return .review "Review the existing or altered fixture and its exceptions."
  let some l := limits (← r.unitBasis) | return .review "Select the published dimensional basis."
  let kind ← r.fixtureKind
  if !kinds.contains kind then return .review "Confirm the fixture kind."
  match k with
  | .floorSpace => floorSpace l r
  | .alcove =>
    if !(← r.confinedThreeSides) then return .outside "The clear floor space is not confined on three sides."
    let (trigger, width) ← match ← r.approach with
      | "forward" => pure (l.forwardTrigger, l.forwardAlcove)
      | "parallel" => pure (l.parallelTrigger, l.parallelAlcove)
      | _ => return .review "Record a forward or parallel approach."
    let depth ← r.alcoveDepthUm
    let clear ← r.alcoveWidthUm
    guard (clear.low > 0)
    return alcove trigger width depth clear
  | .knee =>
    match ← underSpace r with
    | some early => return early
    | none => pure ()
    let low ← r.kneeDepthAtNineUm
    let high ← r.kneeDepthAtTwentySevenUm
    let width ← r.kneeWidthUm
    let taper ← r.taperConfirmed
    return settle "The lower bounds meet the knee clearance."
      [(atLeast low l.kneeLow, "knee depth at the lower height"),
       (atLeast high l.kneeHigh, "knee depth at the upper height"),
       (atLeast width l.clearWidth, "knee width"), (some taper, "knee depth between the heights")]
  | .toe =>
    match ← underSpace r with
    | some early => return early
    | none => pure ()
    let depth ← r.toeDepthUm
    let clear ← r.toeHeightUm
    let width ← r.toeWidthUm
    let knee ← r.kneeDepthAtNineUm
    return settle "The lower bounds meet the toe clearance."
      [(toeCredit l depth knee, "toe depth"), (atLeast clear l.kneeLower, "toe height"),
       (atLeast width l.clearWidth, "toe width")]
  | .cabinetry =>
    if !(← r.cabinetryBelow) then return .outside "No cabinetry sits under the fixture."
    match ← waived r with
    | some reason => return .outside reason
    | none => pure ()
    if !((← r.dwellingUnit) && (kind == "lavatory" || kind == "kitchenSink")) then
      return .review "Cabinetry under this fixture lies outside the dwelling unit allowance."
    assess "The cabinetry under the fixture meets the dwelling unit allowance."
      [(r.removableWithoutFixture, "removal without disturbing the fixture"),
       (r.floorExtends, "finish floor under the cabinetry"),
       (r.wallsFinished, "finished walls behind the cabinetry")]
  | .height => height l kind r
  -- Partial: §309.4 operation only. §§309.2 and 309.3 are left to a separate review.
  | .faucet =>
    match ← r.faucetOperation with
    | "automatic" =>
      if ← r.touchFreeConfirmed then
        return .met "The automatic control needs no grasp or activating force. Reach is not checked here."
      return .review "Confirm how the automatic control is activated."
    | "manual" =>
      let oneHand ← r.oneHandOperable
      let grasp ← r.graspFree
      guard (r.forceUnit == some l.forceUnit)
      let force ← r.activationForce
      guard (force.value > 0)
      return settle "The control works one-handed within the maximum activating force. Reach is not checked here."
        [(some oneHand, "one-hand operation"), (some grasp, "grasping, pinching or twisting"),
         (atMost force l.force, "activating force")]
    | _ => return .review "Confirm how the faucet is operated."
  | .metering =>
    if !(← r.metering) then return .outside "The faucet is not a metering faucet."
    match ← r.faucetOperation with
    | "automatic" => return .outside "Only hand-operated metering faucets carry an open time."
    | "manual" =>
      return settle "The lower bound meets the minimum open time."
        [(atLeast (← r.openMs) openMinimumMs, "open time")]
    | _ => return .review "Confirm how the faucet is operated."
  | .pipes =>
    let supply ← r.supplyProtection
    let drain ← r.drainProtection
    let smooth ← r.surfacesSmooth
    if !(protections.contains supply && protections.contains drain) then
      return .review "Confirm how the pipes are protected."
    assess "The pipes are protected against contact and the surfaces are smooth."
      [(some (supply != "none"), "supply pipe protection"), (some (drain != "none"), "drain pipe protection"),
       (some smooth, "sharp or abrasive surfaces")]

theorem unconfirmed (k : Check) (r : Record) (h : r.recordConfirmed ≠ some true) :
    evaluate k r = none := by
  simp [evaluate, h, guard]

theorem uninventoried (k : Check) (r : Record) (h : r.inventoryConfirmed ≠ some true) :
    evaluate k r = none := by
  simp [evaluate, h, guard]

def metrics (k : Check) (r : Record) : Json :=
  let l := r.unitBasis.bind limits
  let basis := ("unitBasis", toJson r.unitBasis)
  let width := ("minimumWidthUm", toJson (l.map (·.clearWidth)))
  match k with
  | .floorSpace => Json.mkObj [basis, width, ("approach", toJson r.approach),
      ("floorWidthUm", toJson r.floorWidthUm), ("floorLengthUm", toJson r.floorLengthUm),
      ("toeDepthUm", toJson r.toeDepthUm), ("kneeDepthAtNineUm", toJson r.kneeDepthAtNineUm),
      ("minimumLengthUm", toJson (l.map (·.floorLength))),
      ("maximumUnderDepthUm", toJson (l.map (·.underDepth))),
      ("maximumBeyondKneeUm", toJson (l.map (·.toeBeyond)))]
  | .alcove => Json.mkObj [basis, ("approach", toJson r.approach),
      ("alcoveDepthUm", toJson r.alcoveDepthUm), ("alcoveWidthUm", toJson r.alcoveWidthUm),
      ("depthTriggerUm", toJson (l.bind fun l => if r.approach == some "forward" then some l.forwardTrigger
        else if r.approach == some "parallel" then some l.parallelTrigger else none)),
      ("minimumAlcoveWidthUm", toJson (l.bind fun l => if r.approach == some "forward" then some l.forwardAlcove
        else if r.approach == some "parallel" then some l.parallelAlcove else none))]
  | .knee => Json.mkObj [basis, width, ("kneeDepthAtNineUm", toJson r.kneeDepthAtNineUm),
      ("kneeDepthAtTwentySevenUm", toJson r.kneeDepthAtTwentySevenUm), ("kneeWidthUm", toJson r.kneeWidthUm),
      ("lowerHeightUm", toJson (l.map (·.kneeLower))), ("upperHeightUm", toJson (l.map (·.kneeUpper))),
      ("minimumLowerDepthUm", toJson (l.map (·.kneeLow))), ("minimumUpperDepthUm", toJson (l.map (·.kneeHigh)))]
  | .toe => Json.mkObj [basis, width, ("toeDepthUm", toJson r.toeDepthUm), ("toeHeightUm", toJson r.toeHeightUm),
      ("toeWidthUm", toJson r.toeWidthUm), ("kneeDepthAtNineUm", toJson r.kneeDepthAtNineUm),
      ("minimumDepthUm", toJson (l.map (·.toeDepth))), ("minimumHeightUm", toJson (l.map (·.kneeLower))),
      ("maximumBeyondKneeUm", toJson (l.map (·.toeBeyond)))]
  | .cabinetry => Json.mkObj [("fixtureKind", toJson r.fixtureKind), ("dwellingUnit", toJson r.dwellingUnit)]
  | .height => Json.mkObj [basis, ("adjustable", toJson r.adjustable), ("rimHeightUm", toJson r.rimHeightUm),
      ("adjustableLowUm", toJson r.adjustableLowUm), ("adjustableHighUm", toJson r.adjustableHighUm),
      ("roughInAtLimit", toJson r.roughInAtLimit), ("maximumRimUm", toJson (l.map (·.rim))), ("minimumAdjustableUm", toJson (l.map (·.adjustableLow))),
      ("maximumAdjustableUm", toJson (l.map (·.adjustableHigh)))]
  | .faucet => Json.mkObj [basis, ("faucetOperation", toJson r.faucetOperation),
      ("forceUnit", toJson (if r.faucetOperation == some "manual" then l.map (·.forceUnit) else none)),
      ("activationForce", toJson (if r.faucetOperation == some "manual" then r.activationForce else none)),
      ("requiredForceUnit", toJson (l.map (·.forceUnit))), ("maximumForce", toJson (l.map (·.force)))]
  | .metering => Json.mkObj [("faucetOperation", toJson r.faucetOperation), ("openMs", toJson r.openMs),
      ("minimumOpenMs", toJson openMinimumMs)]
  | .pipes => Json.mkObj [("supplyProtection", toJson (r.supplyProtection.filter protections.contains)),
      ("drainProtection", toJson (r.drainProtection.filter protections.contains))]

section Tests

private def tag : Option Finding → String
  | some (.met _) => "met" | some (.failed _) => "failed"
  | some (.review _) => "review" | some (.outside _) => "outside" | none => "unknown"

private def all : List Check :=
  [.floorSpace, .alcove, .knee, .toe, .cabinetry, .height, .faucet, .metering, .pipes]

private def tags (r : Record) : List String := all.map fun k => tag (evaluate k r)

/-- Dwelling unit lavatory at every US limit. Mirrors fixture occurrence 20. -/
private def us : Record where
  recordRef := some "PRIVATE-20"
  recordConfirmed := some true
  inventoryConfirmed := some true
  accessibleRequired := some true
  newConstruction := some true
  userGroup := some "adult"
  fixtureKind := some "lavatory"
  unitBasis := some "US"
  privateOfficeOnly := some false
  dwellingUnit := some true
  approach := some "forward"
  floorWidthUm := some ⟨762000,0⟩
  floorLengthUm := some ⟨787400,0⟩
  surfaceConfirmed := some true
  levelConfirmed := some true
  routeAdjoins := some true
  confinedThreeSides := some true
  alcoveDepthUm := some ⟨700000,0⟩
  alcoveWidthUm := some ⟨914400,0⟩
  multiBowl := some false
  cabinetryBelow := some true
  cabinetryCleared := some true
  kneeDepthAtNineUm := some ⟨279400,0⟩
  kneeDepthAtTwentySevenUm := some ⟨203200,0⟩
  kneeWidthUm := some ⟨762000,0⟩
  taperConfirmed := some true
  toeDepthUm := some ⟨431800,0⟩
  toeHeightUm := some ⟨228600,0⟩
  toeWidthUm := some ⟨762000,0⟩
  removableWithoutFixture := some true
  floorExtends := some true
  wallsFinished := some true
  adjustable := some false
  rimHeightUm := some ⟨863600,0⟩
  faucetOperation := some "manual"
  oneHandOperable := some true
  graspFree := some true
  forceUnit := some "milliLbf"
  activationForce := some ⟨5000,0⟩
  metering := some true
  openMs := some ⟨10000,0⟩
  supplyProtection := some "insulated"
  drainProtection := some "configured"
  surfacesSmooth := some true

/-- The same fixture at every SI limit. -/
private def si : Record :=
  { us with unitBasis := some "SI", floorWidthUm := some ⟨760000,0⟩, floorLengthUm := some ⟨790000,0⟩,
            alcoveDepthUm := some ⟨610001,0⟩, alcoveWidthUm := some ⟨915000,0⟩,
            kneeDepthAtNineUm := some ⟨280000,0⟩, kneeDepthAtTwentySevenUm := some ⟨205000,0⟩,
            kneeWidthUm := some ⟨760000,0⟩, toeDepthUm := some ⟨430000,0⟩, toeHeightUm := some ⟨230000,0⟩,
            toeWidthUm := some ⟨760000,0⟩, rimHeightUm := some ⟨865000,0⟩, forceUnit := some "mN",
            activationForce := some ⟨22200,0⟩ }

/-- Fixture occurrence 30: one step past each SI limit. -/
private def siShort : Record :=
  { si with recordRef := some "PRIVATE-30", floorWidthUm := some ⟨759999,0⟩, alcoveWidthUm := some ⟨914999,0⟩,
            kneeDepthAtNineUm := some ⟨279999,0⟩, toeDepthUm := some ⟨430000,0⟩,
            removableWithoutFixture := some false, rimHeightUm := some ⟨865001,0⟩,
            activationForce := some ⟨22201,0⟩, openMs := some ⟨9999,0⟩, drainProtection := some "none" }

/-- Fixture occurrence 40: dwelling kitchen sink on the alternate routes. -/
private def kitchen : Record :=
  { us with recordRef := some "PRIVATE-40", fixtureKind := some "kitchenSink", privateOfficeOnly := none,
            approach := some "parallel", cooktopInSpace := some false,
            floorLengthUm := some ⟨1219200,0⟩, alcoveDepthUm := some ⟨400000,0⟩,
            alcoveWidthUm := some ⟨1524000,0⟩, multiBowl := none, cabinetryCleared := none,
            kneeDepthAtNineUm := none, kneeDepthAtTwentySevenUm := none, kneeWidthUm := none,
            taperConfirmed := none, toeDepthUm := none, toeHeightUm := none, toeWidthUm := none,
            adjustable := some true, rimHeightUm := none, adjustableLowUm := some ⟨736600,0⟩,
            adjustableHighUm := some ⟨914400,0⟩, roughInAtLimit := some true,
            faucetOperation := some "automatic", touchFreeConfirmed := some true, oneHandOperable := none,
            graspFree := none, forceUnit := none, activationForce := none, openMs := none,
            supplyProtection := some "configured", drainProtection := some "insulated" }

/-- Fixture occurrence 50: SI kitchen sink failing the alternate routes. -/
private def kitchenShort : Record :=
  { kitchen with recordRef := some "PRIVATE-50", unitBasis := some "SI", cooktopInSpace := some true,
                 floorWidthUm := some ⟨760000,0⟩, floorLengthUm := some ⟨1220000,0⟩,
                 alcoveDepthUm := some ⟨380001,0⟩, alcoveWidthUm := some ⟨1524999,0⟩,
                 multiBowl := some true, designatedBowl := some true, cabinetryBelow := some false,
                 kneeDepthAtNineUm := some ⟨280000,0⟩, kneeDepthAtTwentySevenUm := some ⟨204999,0⟩,
                 kneeWidthUm := some ⟨760000,0⟩, taperConfirmed := some true,
                 toeDepthUm := some ⟨430000,0⟩, toeHeightUm := some ⟨229999,0⟩, toeWidthUm := some ⟨760000,0⟩,
                 adjustableHighUm := some ⟨915001,0⟩, adjustableLowUm := some ⟨735000,0⟩,
                 touchFreeConfirmed := some false, metering := some false, supplyProtection := some "none" }

/-- Fixture occurrence 60: single-occupant private office lavatory. -/
private def office : Record :=
  { us with recordRef := some "PRIVATE-60", privateOfficeOnly := some true, dwellingUnit := some false,
            floorLengthUm := some ⟨1219200,0⟩, confinedThreeSides := some false, alcoveDepthUm := none,
            alcoveWidthUm := none, multiBowl := none, cabinetryCleared := none, kneeDepthAtNineUm := none,
            kneeDepthAtTwentySevenUm := none, kneeWidthUm := none, taperConfirmed := none,
            toeDepthUm := none, toeHeightUm := none, toeWidthUm := none, rimHeightUm := none,
            adjustable := none, activationForce := some ⟨4990,20⟩, metering := some false, openMs := none }

/-- Fixture occurrence 70: SI common-use sink surveyed with uncertainty. -/
private def shared : Record :=
  { si with recordRef := some "PRIVATE-70", fixtureKind := some "sink", dwellingUnit := some false,
            privateOfficeOnly := none, floorWidthUm := some ⟨761000,1000⟩, floorLengthUm := some ⟨791000,1000⟩,
            alcoveDepthUm := some ⟨609000,1000⟩, alcoveWidthUm := some ⟨800000,1000⟩,
            multiBowl := some true, designatedBowl := some true, cabinetryBelow := some false,
            cabinetryCleared := none, removableWithoutFixture := none, floorExtends := none,
            wallsFinished := none, kneeDepthAtNineUm := some ⟨281000,1000⟩,
            kneeDepthAtTwentySevenUm := some ⟨206000,1000⟩, kneeWidthUm := some ⟨761000,1000⟩,
            toeDepthUm := some ⟨431000,1000⟩, toeHeightUm := some ⟨231000,1000⟩,
            toeWidthUm := some ⟨761000,1000⟩, rimHeightUm := some ⟨864000,1000⟩,
            activationForce := some ⟨22000,200⟩, openMs := some ⟨10100,100⟩ }

-- The six fixture occurrences, in selector order.
#guard tags us == ["met","met","met","met","met","met","met","met","met"]
#guard tags si == ["met","met","met","met","met","met","met","met","met"]
#guard tags siShort == ["failed","failed","failed","failed","failed","failed","failed","failed","failed"]
#guard tags kitchen == ["met","met","outside","outside","outside","met","met","outside","met"]
#guard tags kitchenShort == ["failed","failed","failed","failed","outside","failed","review","outside","failed"]
#guard tags office == ["met","outside","outside","outside","outside","outside","review","outside","met"]
#guard tags shared == ["met","met","met","met","outside","met","met","met","met"]

-- Floor space: each side of the US and SI limits, credit under the fixture, uncertainty.
#guard tag (evaluate .floorSpace { us with floorWidthUm := some ⟨761999,0⟩ }) == "failed"
#guard tag (evaluate .floorSpace { us with floorWidthUm := some ⟨762000,1⟩ }) == "review"
#guard tag (evaluate .floorSpace { us with floorLengthUm := some ⟨787399,0⟩ }) == "failed"
#guard tag (evaluate .floorSpace { us with floorLengthUm := some ⟨787400,1⟩ }) == "review"
#guard tag (evaluate .floorSpace { si with floorLengthUm := some ⟨789999,0⟩ }) == "failed"
#guard tag (evaluate .floorSpace { si with floorWidthUm := some ⟨760000,0⟩ }) == "met"
#guard tag (evaluate .floorSpace { us with toeDepthUm := none }) == "unknown"
#guard tag (evaluate .floorSpace { us with kneeDepthAtNineUm := none }) == "unknown"
-- Credit under the fixture stops at the toe depth, the maximum depth and the knee depth plus the
-- published distance. 23 inches in front with a 25 inch toe space over an 11 inch knee space is short.
#guard tag (evaluate .floorSpace { us with toeDepthUm := some ⟨635000,0⟩, floorLengthUm := some ⟨584200,0⟩ }) == "failed"
#guard tag (evaluate .floorSpace { us with toeDepthUm := some ⟨635000,0⟩, floorLengthUm := some ⟨787399,0⟩ }) == "failed"
#guard tag (evaluate .floorSpace { us with toeDepthUm := some ⟨635000,0⟩, floorLengthUm := some ⟨787400,0⟩ }) == "met"
#guard tag (evaluate .floorSpace { us with toeDepthUm := some ⟨635000,0⟩, kneeDepthAtNineUm := some ⟨482600,0⟩,
                                           floorLengthUm := some ⟨584200,0⟩ }) == "met"
#guard tag (evaluate .floorSpace { us with toeDepthUm := some ⟨635000,0⟩, kneeDepthAtNineUm := some ⟨482599,0⟩,
                                           floorLengthUm := some ⟨584200,0⟩ }) == "failed"
#guard tag (evaluate .floorSpace { us with toeDepthUm := some ⟨635000,0⟩, kneeDepthAtNineUm := some ⟨482600,1⟩,
                                           floorLengthUm := some ⟨584200,0⟩ }) == "review"
#guard tag (evaluate .floorSpace { us with toeDepthUm := some ⟨634999,0⟩, kneeDepthAtNineUm := some ⟨482600,0⟩,
                                           floorLengthUm := some ⟨584200,0⟩ }) == "failed"
#guard tag (evaluate .floorSpace { us with toeDepthUm := some ⟨635000,1⟩, kneeDepthAtNineUm := some ⟨482600,0⟩,
                                           floorLengthUm := some ⟨584200,0⟩ }) == "review"
#guard tag (evaluate .floorSpace { us with toeDepthUm := some ⟨700000,0⟩, kneeDepthAtNineUm := some ⟨700000,0⟩,
                                           floorLengthUm := some ⟨584199,0⟩ }) == "failed"
#guard tag (evaluate .floorSpace { us with toeDepthUm := some ⟨700000,0⟩, kneeDepthAtNineUm := some ⟨700000,0⟩,
                                           floorLengthUm := some ⟨584200,0⟩ }) == "met"
#guard tag (evaluate .floorSpace { us with kneeDepthAtNineUm := some ⟨279399,0⟩ }) == "failed"
#guard tag (evaluate .floorSpace { us with kneeDepthAtNineUm := some ⟨279400,1⟩ }) == "review"
-- The same edges in SI: 585 mm in front needs the full 635 mm, which takes a 485 mm knee depth.
#guard tag (evaluate .floorSpace { si with toeDepthUm := some ⟨635000,0⟩, floorLengthUm := some ⟨585000,0⟩ }) == "failed"
#guard tag (evaluate .floorSpace { si with toeDepthUm := some ⟨635000,0⟩, floorLengthUm := some ⟨789999,0⟩ }) == "failed"
#guard tag (evaluate .floorSpace { si with toeDepthUm := some ⟨635000,0⟩, floorLengthUm := some ⟨790000,0⟩ }) == "met"
#guard tag (evaluate .floorSpace { si with toeDepthUm := some ⟨635000,0⟩, kneeDepthAtNineUm := some ⟨485000,0⟩,
                                           floorLengthUm := some ⟨585000,0⟩ }) == "met"
#guard tag (evaluate .floorSpace { si with toeDepthUm := some ⟨635000,0⟩, kneeDepthAtNineUm := some ⟨484999,0⟩,
                                           floorLengthUm := some ⟨585000,0⟩ }) == "failed"
#guard tag (evaluate .floorSpace { si with toeDepthUm := some ⟨634999,0⟩, kneeDepthAtNineUm := some ⟨485000,0⟩,
                                           floorLengthUm := some ⟨585000,0⟩ }) == "failed"
#guard tag (evaluate .floorSpace { si with toeDepthUm := some ⟨700000,0⟩, kneeDepthAtNineUm := some ⟨700000,0⟩,
                                           floorLengthUm := some ⟨584999,0⟩ }) == "failed"
#guard tag (evaluate .floorSpace { si with toeDepthUm := some ⟨635000,0⟩, kneeDepthAtNineUm := some ⟨485000,1⟩,
                                           floorLengthUm := some ⟨585000,0⟩ }) == "review"
#guard tag (evaluate .floorSpace { si with kneeDepthAtNineUm := some ⟨279999,0⟩ }) == "failed"
#guard tag (evaluate .floorSpace { si with kneeDepthAtNineUm := some ⟨280000,1⟩ }) == "review"
#guard tag (evaluate .floorSpace { us with surfaceConfirmed := some false }) == "failed"
#guard tag (evaluate .floorSpace { us with levelConfirmed := some false }) == "failed"
#guard tag (evaluate .floorSpace { us with routeAdjoins := some false }) == "failed"
#guard tag (evaluate .floorSpace { us with routeAdjoins := none }) == "unknown"
#guard tag (evaluate .floorSpace { us with approach := some "side" }) == "review"
#guard tag (evaluate .floorSpace { us with approach := some "parallel" }) == "failed"
#guard tag (evaluate .floorSpace { us with fixtureKind := some "sink", approach := some "parallel" }) == "failed"
#guard tag (evaluate .floorSpace { kitchen with fixtureKind := some "wetBar", cooktopInSpace := none }) == "met"
#guard tag (evaluate .floorSpace { kitchen with cooktopInSpace := none }) == "unknown"
#guard tag (evaluate .floorSpace { kitchen with floorLengthUm := some ⟨1219199,0⟩ }) == "failed"
#guard tag (evaluate .floorSpace { office with floorLengthUm := some ⟨1219199,0⟩ }) == "review"
#guard tag (evaluate .floorSpace { office with floorWidthUm := some ⟨761999,0⟩ }) == "failed"

-- Alcove: forward and parallel triggers, both bases.
#guard tag (evaluate .alcove { us with alcoveDepthUm := some ⟨609600,0⟩, alcoveWidthUm := some ⟨800000,0⟩ }) == "met"
#guard tag (evaluate .alcove { us with alcoveDepthUm := some ⟨609601,0⟩, alcoveWidthUm := some ⟨914399,0⟩ }) == "failed"
#guard tag (evaluate .alcove { us with alcoveDepthUm := some ⟨609600,1⟩, alcoveWidthUm := some ⟨914399,0⟩ }) == "review"
#guard tag (evaluate .alcove { us with alcoveDepthUm := some ⟨609600,1⟩ }) == "met"
#guard tag (evaluate .alcove { us with alcoveWidthUm := some ⟨914400,1⟩ }) == "review"
#guard tag (evaluate .alcove { si with alcoveDepthUm := some ⟨610000,0⟩, alcoveWidthUm := some ⟨800000,0⟩ }) == "met"
#guard tag (evaluate .alcove { kitchen with alcoveDepthUm := some ⟨381000,0⟩, alcoveWidthUm := some ⟨900000,0⟩ }) == "met"
#guard tag (evaluate .alcove { kitchen with alcoveDepthUm := some ⟨381001,0⟩, alcoveWidthUm := some ⟨1523999,0⟩ }) == "failed"
#guard tag (evaluate .alcove { kitchenShort with alcoveWidthUm := some ⟨1525000,0⟩ }) == "met"
#guard tag (evaluate .alcove { us with alcoveWidthUm := none }) == "unknown"
#guard tag (evaluate .alcove { us with alcoveWidthUm := some ⟨0,0⟩, alcoveDepthUm := some ⟨1,0⟩ }) == "unknown"
#guard tag (evaluate .alcove { us with confinedThreeSides := none }) == "unknown"
#guard tag (evaluate .alcove { us with approach := some "side" }) == "review"

-- Knee clearance.
#guard tag (evaluate .knee { us with kneeDepthAtNineUm := some ⟨279399,0⟩ }) == "failed"
#guard tag (evaluate .knee { us with kneeDepthAtTwentySevenUm := some ⟨203199,0⟩ }) == "failed"
#guard tag (evaluate .knee { us with kneeWidthUm := some ⟨761999,0⟩ }) == "failed"
#guard tag (evaluate .knee { us with kneeWidthUm := some ⟨762000,1⟩ }) == "review"
#guard tag (evaluate .knee { us with taperConfirmed := some false }) == "failed"
#guard tag (evaluate .knee { us with taperConfirmed := none }) == "unknown"
#guard tag (evaluate .knee { si with kneeDepthAtTwentySevenUm := some ⟨204999,0⟩ }) == "failed"
#guard tag (evaluate .knee { us with multiBowl := some true }) == "unknown"
#guard tag (evaluate .knee { us with multiBowl := some true, designatedBowl := some false }) == "review"
#guard tag (evaluate .knee { us with multiBowl := some true, designatedBowl := some true }) == "met"
#guard tag (evaluate .knee { us with cabinetryCleared := some false }) == "review"
#guard tag (evaluate .knee { us with cabinetryCleared := none }) == "unknown"
#guard tag (evaluate .knee { us with cabinetryBelow := none }) == "unknown"
#guard tag (evaluate .knee { us with privateOfficeOnly := none }) == "unknown"
#guard tag (evaluate .knee { us with approach := some "side" }) == "review"
-- A parallel approach that is not permitted leaves the knee space owed.
#guard tag (evaluate .knee { us with approach := some "parallel" }) == "met"
#guard tag (evaluate .knee { us with fixtureKind := some "sink", privateOfficeOnly := some true }) == "met"

-- Toe clearance and the credit past the knee depth.
#guard tag (evaluate .toe { us with toeDepthUm := some ⟨431799,0⟩ }) == "failed"
#guard tag (evaluate .toe { us with toeDepthUm := some ⟨431800,1⟩ }) == "review"
#guard tag (evaluate .toe { us with toeHeightUm := some ⟨228599,0⟩ }) == "failed"
#guard tag (evaluate .toe { us with toeWidthUm := some ⟨761999,0⟩ }) == "failed"
#guard tag (evaluate .toe { us with toeDepthUm := some ⟨500000,0⟩, kneeDepthAtNineUm := some ⟨279399,0⟩ }) == "failed"
#guard tag (evaluate .toe { us with toeDepthUm := some ⟨500000,0⟩, kneeDepthAtNineUm := some ⟨279400,1⟩ }) == "review"
#guard tag (evaluate .toe { si with toeHeightUm := some ⟨229999,0⟩ }) == "failed"
#guard tag (evaluate .toe { us with kneeDepthAtNineUm := none }) == "unknown"
#guard tag (evaluate .toe { us with toeHeightUm := none }) == "unknown"

-- Cabinetry under the fixture.
#guard tag (evaluate .cabinetry { us with floorExtends := some false }) == "failed"
#guard tag (evaluate .cabinetry { us with wallsFinished := some false }) == "failed"
#guard tag (evaluate .cabinetry { us with wallsFinished := none }) == "unknown"
#guard tag (evaluate .cabinetry { us with dwellingUnit := some false }) == "review"
#guard tag (evaluate .cabinetry { us with dwellingUnit := none }) == "unknown"
#guard tag (evaluate .cabinetry { us with fixtureKind := some "sink" }) == "review"
#guard tag (evaluate .cabinetry { us with cabinetryBelow := none }) == "unknown"
#guard tag (evaluate .cabinetry { kitchen with approach := some "forward" }) == "met"

-- Height: fixed rim and the adjustable dwelling kitchen route.
#guard tag (evaluate .height { us with rimHeightUm := some ⟨863601,0⟩ }) == "failed"
#guard tag (evaluate .height { us with rimHeightUm := some ⟨863600,1⟩ }) == "review"
#guard tag (evaluate .height { us with rimHeightUm := some ⟨0,0⟩ }) == "unknown"
#guard tag (evaluate .height { us with rimHeightUm := none }) == "unknown"
#guard tag (evaluate .height { us with adjustable := none }) == "unknown"
#guard tag (evaluate .height { us with adjustable := some true }) == "unknown"
-- Settings wholly within the ordinary maximum need neither the exception nor its rough-in.
#guard tag (evaluate .height { us with adjustable := some true, adjustableHighUm := some ⟨863600,0⟩ }) == "met"
#guard tag (evaluate .height { us with adjustable := some true, adjustableHighUm := some ⟨863600,1⟩ }) == "review"
#guard tag (evaluate .height { us with adjustable := some true, adjustableHighUm := some ⟨863601,0⟩ }) == "review"
#guard tag (evaluate .height { us with adjustable := some true, adjustableHighUm := some ⟨0,0⟩ }) == "unknown"
#guard tag (evaluate .height { si with adjustable := some true, adjustableHighUm := some ⟨865000,0⟩ }) == "met"
#guard tag (evaluate .height { si with adjustable := some true, adjustableHighUm := some ⟨865001,0⟩ }) == "review"
#guard tag (evaluate .height { kitchen with adjustableHighUm := some ⟨863600,0⟩, adjustableLowUm := none,
                                            roughInAtLimit := none, dwellingUnit := none }) == "met"
#guard tag (evaluate .height { kitchen with adjustableHighUm := some ⟨863600,0⟩, adjustableLowUm := some ⟨700000,0⟩,
                                            roughInAtLimit := some false }) == "met"
#guard tag (evaluate .height { kitchen with adjustableHighUm := some ⟨863601,0⟩, roughInAtLimit := none }) == "unknown"
#guard tag (evaluate .height { kitchen with adjustableHighUm := some ⟨863601,0⟩, adjustableLowUm := none }) == "unknown"
#guard tag (evaluate .height { kitchen with adjustableHighUm := some ⟨863601,0⟩, dwellingUnit := none }) == "unknown"
#guard tag (evaluate .height { kitchen with adjustableHighUm := some ⟨863601,0⟩ }) == "met"
#guard tag (evaluate .height { kitchen with dwellingUnit := some false }) == "review"
#guard tag (evaluate .height { kitchen with adjustableLowUm := some ⟨736599,0⟩ }) == "failed"
#guard tag (evaluate .height { kitchen with adjustableLowUm := some ⟨736600,1⟩ }) == "review"
#guard tag (evaluate .height { kitchen with adjustableHighUm := some ⟨914401,0⟩ }) == "failed"
#guard tag (evaluate .height { kitchen with adjustableHighUm := some ⟨914400,1⟩ }) == "review"
#guard tag (evaluate .height { kitchen with roughInAtLimit := some false }) == "failed"
#guard tag (evaluate .height { kitchen with roughInAtLimit := none }) == "unknown"
-- The rough-in is owed at the prescribed height even when the lowest setting sits above it.
#guard tag (evaluate .height { kitchen with adjustableLowUm := some ⟨800000,0⟩, roughInAtLimit := some false }) == "failed"
-- A highest setting that straddles the ordinary maximum is met only through the allowance.
#guard tag (evaluate .height { kitchen with adjustableHighUm := some ⟨863600,1⟩ }) == "met"
#guard tag (evaluate .height { kitchen with adjustableHighUm := some ⟨863600,1⟩, roughInAtLimit := some false }) == "review"
#guard tag (evaluate .height { kitchen with adjustableHighUm := some ⟨863600,1⟩, adjustableLowUm := some ⟨736599,0⟩ }) == "review"
#guard tag (evaluate .height { kitchen with adjustableHighUm := some ⟨700000,0⟩ }) == "review"
#guard tag (evaluate .height { kitchen with adjustable := some false, rimHeightUm := some ⟨863600,0⟩ }) == "met"
#guard tag (evaluate .height { kitchenShort with adjustableHighUm := some ⟨915000,0⟩ }) == "met"
#guard tag (evaluate .height { kitchenShort with adjustableHighUm := some ⟨915000,1⟩ }) == "review"
#guard tag (evaluate .height { kitchenShort with adjustableHighUm := some ⟨865000,0⟩, roughInAtLimit := some false }) == "met"
#guard tag (evaluate .height { kitchenShort with adjustableHighUm := some ⟨865001,0⟩, roughInAtLimit := some false }) == "failed"
#guard tag (evaluate .height { kitchenShort with adjustableHighUm := some ⟨865000,1⟩, roughInAtLimit := some false }) == "review"
#guard tag (evaluate .height { kitchenShort with adjustableHighUm := some ⟨915000,0⟩, adjustableLowUm := some ⟨734999,0⟩ }) == "failed"
#guard tag (evaluate .height { kitchenShort with adjustableHighUm := some ⟨915000,0⟩, adjustableLowUm := some ⟨735000,1⟩ }) == "review"

-- Faucet controls.
#guard tag (evaluate .faucet { us with activationForce := some ⟨5001,0⟩ }) == "failed"
#guard tag (evaluate .faucet { us with activationForce := some ⟨5000,1⟩ }) == "review"
#guard tag (evaluate .faucet { us with activationForce := some ⟨0,0⟩ }) == "unknown"
#guard tag (evaluate .faucet { us with forceUnit := some "mN" }) == "unknown"
#guard tag (evaluate .faucet { si with forceUnit := some "milliLbf", activationForce := some ⟨5000,0⟩ }) == "unknown"
#guard tag (evaluate .faucet { us with oneHandOperable := some false }) == "failed"
#guard tag (evaluate .faucet { us with graspFree := some false }) == "failed"
#guard tag (evaluate .faucet { us with graspFree := none }) == "unknown"
#guard tag (evaluate .faucet { us with faucetOperation := some "foot" }) == "review"
#guard tag (evaluate .faucet { us with faucetOperation := some "automatic" }) == "unknown"
#guard tag (evaluate .faucet { us with faucetOperation := none }) == "unknown"

-- Metering open time.
#guard tag (evaluate .metering { us with openMs := some ⟨10000,1⟩ }) == "review"
#guard tag (evaluate .metering { us with openMs := none }) == "unknown"
#guard tag (evaluate .metering { us with metering := none }) == "unknown"
#guard tag (evaluate .metering { us with metering := some false }) == "outside"
#guard tag (evaluate .metering { us with faucetOperation := some "foot" }) == "review"

-- Pipes and surfaces.
#guard tag (evaluate .pipes { us with supplyProtection := some "none" }) == "failed"
#guard tag (evaluate .pipes { us with surfacesSmooth := some false }) == "failed"
#guard tag (evaluate .pipes { us with surfacesSmooth := none }) == "unknown"
#guard tag (evaluate .pipes { us with drainProtection := some "wrapped" }) == "review"
#guard tag (evaluate .pipes { us with drainProtection := none }) == "unknown"

-- Scope and record gates, for every selector.
#guard all.all fun k =>
  tag (evaluate k { us with accessibleRequired := some false }) == "outside" &&
  tag (evaluate k { us with userGroup := some "children6to12" }) == "outside" &&
  tag (evaluate k { us with userGroup := some "children5under" }) == "outside" &&
  tag (evaluate k { us with userGroup := some "mixed" }) == "review" &&
  tag (evaluate k { us with newConstruction := some false }) == "review" &&
  tag (evaluate k { us with unitBasis := some "metric" }) == "review" &&
  tag (evaluate k { us with fixtureKind := some "mopSink" }) == "review" &&
  tag (evaluate k { us with accessibleRequired := none }) == "unknown" &&
  tag (evaluate k { us with userGroup := none }) == "unknown" &&
  tag (evaluate k { us with newConstruction := none }) == "unknown" &&
  tag (evaluate k { us with unitBasis := none }) == "unknown" &&
  tag (evaluate k { us with fixtureKind := none }) == "unknown" &&
  tag (evaluate k { us with recordRef := some "  " }) == "unknown" &&
  tag (evaluate k { us with recordRef := none }) == "unknown" &&
  tag (evaluate k { us with recordConfirmed := some false }) == "unknown" &&
  tag (evaluate k { us with inventoryConfirmed := none }) == "unknown" &&
  tag (evaluate k {}) == "unknown"

-- JSON round trip and metrics.
#guard (fromJson? (α := Record) (toJson si)).toOption.map tags == some (tags si)
#guard ((metrics .floorSpace us).getObjValAs? Nat "minimumLengthUm").toOption == some 1219200
#guard ((metrics .floorSpace si).getObjValAs? Nat "maximumBeyondKneeUm").toOption == some 150000
#guard ((metrics .height kitchen).getObjValAs? Bool "roughInAtLimit").toOption == some true
#guard ((metrics .alcove kitchenShort).getObjValAs? Nat "minimumAlcoveWidthUm").toOption == some 1525000
#guard ((metrics .knee si).getObjValAs? Nat "minimumUpperDepthUm").toOption == some 205000
#guard ((metrics .toe us).getObjValAs? Nat "maximumBeyondKneeUm").toOption == some 152400
#guard ((metrics .height si).getObjValAs? Nat "maximumRimUm").toOption == some 865000
#guard ((metrics .faucet si).getObjValAs? Nat "maximumForce").toOption == some 22200
#guard ((metrics .metering us).getObjValAs? Nat "minimumOpenMs").toOption == some 10000
#guard (metrics .pipes { us with drainProtection := some "wrapped" }).compress
  == "{\"drainProtection\":null,\"supplyProtection\":\"insulated\"}"
#guard (metrics .cabinetry us).compress == "{\"dwellingUnit\":true,\"fixtureKind\":\"lavatory\"}"

end Tests

end Oregon.Building.AccessibleBasin
