import Oregon.Building.Garage

/-! E301.5 of the 2025 Oregon energy amendments. One reviewed lighting
    system or one building-area entry per record. Flux in millilumens
    and power in milliwatts keep the efficacy comparisons integral. -/
namespace Oregon.Building.EnergyLighting
open Lean Equipment
open Garage (Reading)

inductive Check where
  | interiorPower | newSpace | interiorControls | exteriorPower | exteriorControls | siteAllowance
  | efficacy | dwellingArea
  deriving DecidableEq

structure Lamp where
  input : Reading
  flux : Reading
  deriving FromJson, ToJson, Inhabited

structure Fixture where
  input : Option Reading := none
  flux : Option Reading := none
  lamps : Option (List Lamp) := none
  permanent : Option Bool := none
  newOrReplacement : Option Bool := none
  functions : Option (List String) := none
  deriving FromJson, ToJson, Inhabited

structure Record where
  recordRef : Option String := none
  recordConfirmed : Option Bool := none
  inventoryConfirmed : Option Bool := none
  exterior : Option Bool := none
  dwelling : Option Bool := none
  work : Option String := none
  fixtures : Option (List Fixture) := none
  previousInput : Option Reading := none
  allowanceClaim : Option Bool := none
  allowanceVerified : Option Bool := none
  allowance : Option Reading := none
  usesBaseSite : Option Bool := none
  createsSpace : Option Bool := none
  spaceVerified : Option Bool := none
  changesControls : Option Bool := none
  controlsVerified : Option Bool := none
  existingFunctions : Option (List String) := none
  buildingAreaMethod : Option Bool := none
  included : Option Bool := none
  floorUm2 : Option Reading := none
  deriving FromJson, ToJson, Inhabited

def total (xs : List Fixture) : Option Reading := do
  guard (!xs.isEmpty)
  let readings ← xs.mapM Fixture.input
  guard (readings.all (·.low > 0))
  return ⟨(readings.map Reading.value).sum, (readings.map Reading.error).sum⟩

/-- Either independent upper bound suffices. Fail only above both
    bounds when a verified alternative is available. -/
def comparePower (proposed baseline : Reading) : Option Bool :=
  if proposed.high ≤ baseline.low then some true
  else if proposed.low > baseline.high then some false else none

theorem power_met (p b : Reading) (h : comparePower p b = some true)
    (x y : Nat) (hx : x ≤ p.high) (hy : b.low ≤ y) : x ≤ y := by
  unfold comparePower at h
  split at h
  · exact Nat.le_trans hx (Nat.le_trans (by assumption) hy)
  · split at h <;> contradiction

def power (r : Record) (outside : Bool) : Option Finding := do
  let before ← r.previousInput
  let after ← total (← r.fixtures)
  if before.low == 0 then return .review "Reconcile the existing system rating."
  let change := comparePower after before
  if change == some true then return .met "The new system input stays within the existing total."
  if ← r.allowanceClaim then
    guard (r.allowanceVerified == some true)
    if outside then
      if ← r.usesBaseSite then return .review "Obtain an area allowance excluding the general site amount."
    let alternative := comparePower after (← r.allowance)
    if alternative == some true then return .met "The verified area allowance covers the altered system."
    if alternative.isNone then return .review "Resolve uncertainty in the applicable area allowance."
  if change == some false then return .failed "The altered system exceeds the supported input limit."
  return .review "Resolve the uncertainty in the previous and altered ratings."

def rating (target : Nat) (input flux : Reading) : Option Bool :=
  if input.low == 0 then none
  else if target * input.high ≤ flux.low then some true
  else if flux.high < target * input.low then some false else none

theorem rating_met (n : Nat) (i f : Reading) (h : rating n i f = some true)
    (x y : Nat) (hx : x ≤ i.high) (hy : f.low ≤ y) : n * x ≤ y := by
  unfold rating at h
  split at h
  · contradiction
  split at h
  · exact Nat.le_trans (Nat.mul_le_mul_left n hx) (Nat.le_trans (by assumption) hy)
  · split at h <;> contradiction

theorem rating_failed (n : Nat) (i f : Reading) (h : rating n i f = some false)
    (x y : Nat) (hx : i.low ≤ x) (hy : y ≤ f.high) : y < n * x := by
  unfold rating at h
  split at h
  · contradiction
  split at h
  · contradiction
  split at h
  · exact Nat.lt_of_le_of_lt hy (Nat.lt_of_lt_of_le (by assumption) (Nat.mul_le_mul_left n hx))
  · contradiction

def fixtureResult (f : Fixture) : Option Finding := do
  let whole := f.input.bind fun i => f.flux.bind (rating 50 i)
  if whole == some true then return .met "The fixture rating qualifies."
  let lamps ← f.lamps
  let results := lamps.map fun l => rating 75 l.input l.flux
  if !lamps.isEmpty && results.all (· == some true) then
    return .met "All lamps in the fixture qualify."
  guard (f.input.isSome && f.flux.isSome)
  if whole == some false && (lamps.isEmpty || results.contains (some false)) then
    return .failed "Neither efficacy route qualifies for this fixture."
  return .review "Resolve the uncertainty in the fixture or lamp ratings."

def efficacy (r : Record) : Option Finding := do
  if !(← r.dwelling) then return .outside "Check the lighting scope outside dwellings separately."
  let xs ← r.fixtures
  guard (!xs.isEmpty && xs.all (·.permanent.isSome))
  let fixed := xs.filter (·.permanent == some true)
  if fixed.isEmpty then return .outside "No permanent fixtures in this inventory."
  let results ← fixed.mapM fixtureResult
  if results.any (·.value == some 0) then return .failed "A permanent fixture fails both efficacy routes."
  if results.all (·.value == some 1) then return .met "Every permanent fixture meets an efficacy route."
  return .review "Verify every permanent fixture before concluding."

def validFunctions (names : List String) : Bool :=
  names.all (fun s => !s.trimAscii.isEmpty) && names.eraseDups.length == names.length

def exteriorControls (r : Record) : Option Finding := do
  let xs ← r.fixtures
  guard (!xs.isEmpty && xs.all (·.newOrReplacement.isSome))
  let changed := xs.filter (·.newOrReplacement == some true)
  if changed.isEmpty then return .outside "No new or replacement fixtures in this inventory."
  let required ← r.existingFunctions
  guard (validFunctions required)
  let groups ← changed.mapM Fixture.functions
  guard (groups.all validFunctions)
  if groups.all (fun names => required.all names.contains) then
    return .met "Every changed fixture retains the verified control functions."
  return .failed "A changed fixture lacks a previous control function."

def alteration (k : Check) (r : Record) : Option Finding := do
  let outside ← r.exterior
  let work ← r.work
  if work == "maintenance" then return .outside "The work only restores existing operation."
  if work != "system" && work != "luminaire" then return .review "Classify the lighting work."
  if outside != (k == .exteriorPower || k == .exteriorControls || k == .siteAllowance) then
    return .outside "Use the applicable interior or exterior check."
  if outside then
    if k == .siteAllowance then
      if !(← r.allowanceClaim) then return .outside "No exterior area allowance claim."
      if ← r.usesBaseSite then return .failed "The exterior calculation includes a general site allowance."
      return .met "The exterior calculation omits the general site allowance."
    if k == .exteriorControls then return ← exteriorControls r
    return ← power r true
  if work == "luminaire" then return .outside "The reviewed retrofit does not alter the interior system."
  if k == .interiorControls then
    if !(← r.changesControls) then return .outside "No interior control changes were identified."
    if ← r.controlsVerified then return .met "The separate interior control review is affirmative."
    return .failed "The applicable interior control review identified a deficiency."
  let creates ← r.createsSpace
  if k == .newSpace then
    if !creates then return .outside "No new space was created."
    if ← r.spaceVerified then return .met "The new space has an affirmative separate review."
    return .failed "The new space lighting review found a deficiency."
  if creates then return .outside "Review lighting under the new space provision."
  power r false

def evaluate (k : Check) (r : Record) : Option Finding := do
  guard (r.recordConfirmed == some true && r.inventoryConfirmed == some true &&
    r.recordRef.any (fun ref => !ref.trimAscii.isEmpty))
  match k with
  | .efficacy => efficacy r
  | .dwellingArea =>
    if !(← r.buildingAreaMethod) then return .outside "Verify the selected lighting method separately."
    if !(← r.dwelling) then return .outside "This entry is outside the dwelling exclusion."
    guard ((← r.floorUm2).low > 0)
    if ← r.included then return .failed "The lighting calculation includes dwelling floor area."
    return .met "The dwelling area is excluded from the lighting calculation."
  | _ => alteration k r

/-- Only expose numeric bounds and item positions in the designer report. -/
def metrics (k : Check) (r : Record) : Json := Id.run do
  let fixtures := r.fixtures.getD []
  match k with
  | .interiorPower | .exteriorPower =>
    let before := r.previousInput.getD ⟨0, 0⟩
    let usable := r.allowanceClaim == some true && r.allowanceVerified == some true &&
      (k == .interiorPower || r.usesBaseSite == some false)
    let limit := if usable then max before.low ((r.allowance.map Reading.low).getD 0) else before.low
    return Json.mkObj [("proposedMilliW", toJson (total fixtures)),
      ("previousMilliW", toJson before), ("maximumUpperMilliW", toJson limit)]
  | .efficacy =>
    let failed := fixtures.zipIdx.filterMap fun (f, i) =>
      if f.permanent == some true && (fixtureResult f).bind Finding.value == some 0
      then some (i + 1) else none
    return Json.mkObj [("failedFixtures", toJson failed),
      ("permanentFixtures", toJson (fixtures.filter (·.permanent == some true)).length)]
  | .dwellingArea => return Json.mkObj [("floorUm2", toJson r.floorUm2)]
  | _ => return Json.mkObj []

theorem missing_inventory (k : Check) (r : Record) (h : r.inventoryConfirmed ≠ some true) :
    evaluate k r = none := by simp [evaluate, h, guard]

end Oregon.Building.EnergyLighting
