import Oregon.Building.Garage

/-! Oregon Table 2-L (January 2024) amendment to ASME A17.1-2019 §2.2.3.1.
    Guards separating adjacent elevator pits. Oregon removes the level-difference
    trigger, so any adjacent pit is in scope. Lengths are micrometres. The SI and
    US figures are not exact equivalents, so each is compared in its own system. -/
namespace Oregon.Building.ElevatorPit
open Lean Equipment
open Garage (Reading)

inductive Check where
  | material | perforation | height
  deriving DecidableEq

structure Record where
  installationConfirmed : Option Bool := none
  adjacentPit : Option Bool := none
  recordConfirmed : Option Bool := none
  recordRef : Option String := none
  /-- "SI" or "US". Anything else counts as undeclared. -/
  unitBasis : Option String := none
  guardPresent : Option Bool := none
  guardMaterial : Option String := none
  perforated : Option Bool := none
  openingSurveyComplete : Option Bool := none
  /-- Largest sphere diameter that passes any opening in the guard. -/
  largestOpeningUm : Option Reading := none
  accessDoor : Option Bool := none
  doorSelfClosing : Option Bool := none
  higherFloorConfirmed : Option Bool := none
  lowestTopConfirmed : Option Bool := none
  /-- Lowest point of the guard top above the higher pit floor. -/
  topAboveHigherFloorUm : Option Reading := none
  deriving FromJson, ToJson, Inhabited

def siHeightUm := 2000000
def usHeightUm := 2006600
def siBallUm := 50000
def usBallUm := 50800

def atLeast (limit : Nat) (x : Reading) : Finding :=
  if x.low ≥ limit then .met "The lower bound of the guard height meets the minimum."
  else if x.high < limit then .failed "The upper bound of the guard height falls below the minimum."
  else .review "Resolve the guard height uncertainty around the minimum."

/-- An opening measured exactly at the ball diameter stays in review. -/
def below (limit : Nat) (x : Reading) : Finding :=
  if x.high < limit then .met "The largest opening is smaller than the test ball."
  else if x.low > limit then .failed "The largest opening passes the test ball."
  else .review "Resolve the opening size uncertainty around the test ball diameter."

/-- With no declared unit system, accept only an outcome both systems share. -/
def resolve (units : Option String) (si us : Finding) : Finding :=
  match units with
  | some "SI" => si
  | some "US" => us
  | _ => if si = us then si
         else .review "State the unit system used for the design. The SI and US limits differ."

def heightFinding (units : Option String) (x : Reading) : Finding :=
  resolve units (atLeast siHeightUm x) (atLeast usHeightUm x)

def openingFinding (units : Option String) (x : Reading) : Finding :=
  resolve units (below siBallUm x) (below usBallUm x)

def materialFinding : String → Finding
  | "metal" | "steel" | "stainlessSteel" | "aluminum" => .met "The recorded guard material is metal."
  | "wood" | "plastic" | "fabric" | "glass" | "gypsumBoard" =>
    .failed "The recorded guard material is not metal."
  | "masonry" | "concrete" =>
    .review "Check whether a wall separates the pits."
  | _ => .review "Confirm that the guard material is metal."

def evaluate (k : Check) (r : Record) : Option Finding := do
  guard (r.installationConfirmed == some true)
  if !(← r.adjacentPit) then return .outside "No adjacent pit is recorded."
  guard (r.recordConfirmed == some true && r.recordRef.any (fun ref => !ref.trimAscii.isEmpty))
  if !(← r.guardPresent) then
    return if k == .material then .failed "No guard separates the adjacent pits."
      else .outside "No guard is recorded. See the guard material finding."
  match k with
  | .material => return materialFinding (← r.guardMaterial)
  | .perforation =>
    guard (r.openingSurveyComplete == some true)
    if (← r.accessDoor) && r.doorSelfClosing != some true then
      return if r.doorSelfClosing == some false
        then .failed "The access door in the guard is not self-closing."
        else .review "Confirm that the access door in the guard is self-closing."
    if !(← r.perforated) then return .met "The guard is recorded without openings."
    let opening ← r.largestOpeningUm
    guard (opening.low > 0)
    return openingFinding r.unitBasis opening
  | .height =>
    guard (r.higherFloorConfirmed == some true && r.lowestTopConfirmed == some true)
    return heightFinding r.unitBasis (← r.topAboveHigherFloorUm)

def metrics (k : Check) (r : Record) : Json :=
  let basis := r.unitBasis.filter (["SI", "US"].contains ·)
  match k with
  | .perforation => Json.mkObj [("largestOpeningUm",toJson r.largestOpeningUm),
      ("unitBasis",toJson basis),("siBallUm",toJson siBallUm),("usBallUm",toJson usBallUm)]
  | .height => Json.mkObj [("topAboveHigherFloorUm",toJson r.topAboveHigherFloorUm),
      ("unitBasis",toJson basis),("siMinimumUm",toJson siHeightUm),("usMinimumUm",toJson usHeightUm)]
  | .material => Json.mkObj [("guardMaterial",toJson r.guardMaterial)]

/-! Soundness. A met finding always clears the limit of the declared system,
    and clears both limits when no system is declared. -/

theorem atLeast_sound (limit : Nat) (x : Reading) (met : (atLeast limit x).value = some 1) :
    limit ≤ x.low := by
  unfold atLeast at met
  split at met
  · assumption
  · split at met <;> contradiction

theorem below_sound (limit : Nat) (x : Reading) (met : (below limit x).value = some 1) :
    x.high < limit := by
  unfold below at met
  split at met
  · assumption
  · split at met <;> contradiction

theorem resolve_sound (units : Option String) (si us : Finding)
    (met : (resolve units si us).value = some 1) :
    (units = some "SI" → si.value = some 1) ∧ (units = some "US" → us.value = some 1) ∧
    (units ≠ some "SI" → units ≠ some "US" → si.value = some 1 ∧ us.value = some 1) := by
  unfold resolve at met
  split at met
  · exact ⟨fun _ => met, fun h => by simp at h, fun h => absurd rfl h⟩
  · exact ⟨fun h => by simp at h, fun _ => met, fun _ h => absurd rfl h⟩
  · rename_i notSI notUS
    refine ⟨fun h => absurd h (by simpa using notSI), fun h => absurd h (by simpa using notUS), fun _ _ => ?_⟩
    split at met
    · rename_i same
      exact ⟨met, same ▸ met⟩
    · contradiction

/-- Every met height clears the SI minimum. The US minimum also holds unless SI is declared. -/
theorem height_sound (units : Option String) (x : Reading)
    (met : (heightFinding units x).value = some 1) :
    siHeightUm ≤ x.low ∧ (units ≠ some "SI" → usHeightUm ≤ x.low) := by
  have ⟨si, us, both⟩ := resolve_sound units _ _ met
  have usLow : units ≠ some "SI" → usHeightUm ≤ x.low := fun notSI =>
    if isUS : units = some "US" then atLeast_sound _ _ (us isUS)
    else atLeast_sound _ _ (both notSI isUS).2
  refine ⟨?_, usLow⟩
  by_cases isSI : units = some "SI"
  · exact atLeast_sound _ _ (si isSI)
  · exact Nat.le_trans (by decide) (usLow isSI)

/-- Every met opening is under the US ball. The SI ball also holds unless US is declared. -/
theorem opening_sound (units : Option String) (x : Reading)
    (met : (openingFinding units x).value = some 1) :
    x.high < usBallUm ∧ (units ≠ some "US" → x.high < siBallUm) := by
  have ⟨si, us, both⟩ := resolve_sound units _ _ met
  have siHigh : units ≠ some "US" → x.high < siBallUm := fun notUS =>
    if isSI : units = some "SI" then below_sound _ _ (si isSI)
    else below_sound _ _ (both isSI notUS).1
  refine ⟨?_, siHigh⟩
  by_cases isUS : units = some "US"
  · exact below_sound _ _ (us isUS)
  · exact Nat.lt_of_lt_of_le (siHigh isUS) (by decide)

/-! Tests. -/

private def base : Record :=
  { installationConfirmed := some true, adjacentPit := some true, recordConfirmed := some true,
    recordRef := some "A-501", unitBasis := some "SI", guardPresent := some true,
    guardMaterial := some "steel", perforated := some true, openingSurveyComplete := some true,
    largestOpeningUm := some ⟨25000,500⟩, accessDoor := some false,
    higherFloorConfirmed := some true, lowestTopConfirmed := some true,
    topAboveHigherFloorUm := some ⟨2100000,5000⟩ }

private def value (k : Check) (r : Record) := (evaluate k r).bind (·.value)
private def isReview (k : Check) (r : Record) :=
  match evaluate k r with | some (.review _) => true | _ => false
private def isOutside (k : Check) (r : Record) :=
  match evaluate k r with | some (.outside _) => true | _ => false

-- Compliant baseline.
#guard value .material base == some 1
#guard value .perforation base == some 1
#guard value .height base == some 1
-- Missing evidence yields no finding.
#guard (evaluate .height {}).isNone
#guard (evaluate .material { base with recordRef := some "  " }).isNone
#guard (evaluate .material { base with guardMaterial := none }).isNone
#guard (evaluate .perforation { base with openingSurveyComplete := none }).isNone
#guard (evaluate .perforation { base with accessDoor := none }).isNone
#guard (evaluate .perforation { base with largestOpeningUm := none }).isNone
#guard (evaluate .height { base with higherFloorConfirmed := some false }).isNone
#guard (evaluate .height { base with topAboveHigherFloorUm := none }).isNone
-- Scope. Equal pit floor levels do not matter, only adjacency.
#guard isOutside .height { base with adjacentPit := some false }
#guard value .material { base with guardPresent := some false } == some 0
#guard isOutside .height { base with guardPresent := some false }
-- Material.
#guard value .material { base with guardMaterial := some "wood" } == some 0
#guard isReview .material { base with guardMaterial := some "concrete" }
#guard isReview .material { base with guardMaterial := some "composite" }
-- Perforation.
#guard value .perforation { base with perforated := some false, largestOpeningUm := none } == some 1
#guard value .perforation { base with largestOpeningUm := some ⟨60000,0⟩ } == some 0
#guard isReview .perforation { base with largestOpeningUm := some ⟨50000,0⟩ }
#guard isReview .perforation { base with largestOpeningUm := some ⟨49800,500⟩ }
#guard value .perforation { base with largestOpeningUm := some ⟨50400,0⟩ } == some 0
#guard value .perforation { base with unitBasis := some "US", largestOpeningUm := some ⟨50400,0⟩ } == some 1
#guard isReview .perforation { base with unitBasis := none, largestOpeningUm := some ⟨50400,0⟩ }
#guard value .perforation { base with unitBasis := none } == some 1
#guard isReview .perforation { base with accessDoor := some true }
#guard value .perforation { base with accessDoor := some true, doorSelfClosing := some false } == some 0
#guard value .perforation { base with accessDoor := some true, doorSelfClosing := some true } == some 1
-- Height. 2 003 mm passes in SI and fails in US.
#guard value .height { base with topAboveHigherFloorUm := some ⟨2000000,0⟩ } == some 1
#guard value .height { base with topAboveHigherFloorUm := some ⟨1900000,5000⟩ } == some 0
#guard isReview .height { base with topAboveHigherFloorUm := some ⟨2001000,3000⟩ }
#guard value .height { base with unitBasis := some "US", topAboveHigherFloorUm := some ⟨2003000,0⟩ } == some 0
#guard value .height { base with unitBasis := some "US", topAboveHigherFloorUm := some ⟨2006600,0⟩ } == some 1
#guard isReview .height { base with unitBasis := none, topAboveHigherFloorUm := some ⟨2003000,0⟩ }
#guard isReview .height { base with unitBasis := some "metric", topAboveHigherFloorUm := some ⟨2003000,0⟩ }
#guard value .height { base with unitBasis := none, topAboveHigherFloorUm := some ⟨1900000,0⟩ } == some 0
-- JSON round trip.
#guard (fromJson? (toJson base) : Except String Record).toOption.map (value .height) == some (some 1)

end Oregon.Building.ElevatorPit
