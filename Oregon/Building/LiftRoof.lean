import Oregon.Building.Garage

/-! 2024 Oregon Elevator Specialty Code, Table 2-L, p. 1, §2.7.3.2.2
    (Oregon amendment to ASME A17.1-2019).
    https://www.oregon.gov/bcd/codes-stand/Documents/24elevcode-table-2L-2024Jan.pdf
    Only screened roof access routes are evaluated here. The illumination
    duty is independent of the conditions that require a walkway. -/
namespace Oregon.Building.LiftRoof
open Lean Equipment
open Garage (Reading)

inductive Check where
  | width | construction | railings | illumination
  deriving DecidableEq

/-- One reviewed route. IFC supplies only the minimum walkway clear width
    and the greatest roof slope from horizontal along the passage. -/
structure Record where
  recordRef : Option String := none
  recordConfirmed : Option Bool := none
  inventoryConfirmed : Option Bool := none
  /-- Over-roof access to a machine room, machinery space, control room or control space. -/
  roofPassage : Option Bool := none
  appealOrAlternate : Option Bool := none
  /-- The reviewed printed basis, "si" or "customary". -/
  unitBasis : Option String := none
  clearWidthUm : Option Reading := none
  slopeMilliDegrees : Option Reading := none
  /-- A parapet or guardrail surrounds the roof or passageway, regardless of height. -/
  perimeterBarrier : Option Bool := none
  /-- Greatest minimum height among complete enclosing barriers. -/
  perimeterHeightUm : Option Reading := none
  permanent : Option Bool := none
  unobstructed : Option Bool := none
  substantial : Option Bool := none
  /-- Walkway extends from the roof-level exit door to the means of access. -/
  connectsExitToAccess : Option Bool := none
  /-- Each side requires a railing reviewed for conformance to §2.10.2. -/
  leftRailingConforms : Option Bool := none
  rightRailingConforms : Option Bool := none
  /-- Lighting clearly identifies the route to the elevator space. -/
  adequatelyIlluminated : Option Bool := none
  deriving FromJson, ToJson, Inhabited

structure Limits where
  widthUm : Nat
  heightUm : Nat

def limits : String → Option Limits
  | "si" => some ⟨600 * 1000, 1070 * 1000⟩
  | "customary" => some ⟨24 * 25400, 42 * 25400⟩
  | _ => none

def slopeLimitMilliDegrees : Nat := 15000

/-- Distinguish an interval crossing the cutoff from missing or unusable data. -/
inductive Evidence where
  | yes | no | uncertain | missing
  deriving DecidableEq

def steep (d : Reading) : Evidence :=
  if slopeLimitMilliDegrees < d.low then .yes
  else if d.high ≤ slopeLimitMilliDegrees then .no
  else .uncertain

def below (minimum : Nat) (d : Reading) : Evidence :=
  if d.high < minimum then .yes
  else if minimum ≤ d.low then .no
  else .uncertain

theorem steep_sound (d : Reading) (x : Nat) (hx : d.low ≤ x ∧ x ≤ d.high) :
    (steep d = .yes → 15000 < x) ∧ (steep d = .no → x ≤ 15000) ∧
    (d.low ≤ 15000 → 15000 < d.high → steep d = .uncertain) := by
  unfold steep slopeLimitMilliDegrees
  repeat' split
  all_goals simp_all <;> omega

theorem below_sound (minimum : Nat) (d : Reading) (x : Nat) (hx : d.low ≤ x ∧ x ≤ d.high) :
    (below minimum d = .yes → x < minimum) ∧ (below minimum d = .no → minimum ≤ x) ∧
    (d.low < minimum → minimum ≤ d.high → below minimum d = .uncertain) := by
  unfold below
  repeat' split
  all_goals simp_all <;> omega

def slopeTrigger (r : Record) : Evidence :=
  match r.slopeMilliDegrees with
  -- Roof slope is unsigned. Reading.low already clips the lower bound at zero.
  | some d => if d.value ≤ 90000 then steep d else .missing
  | none => .missing

def perimeterTrigger (heightUm : Nat) (r : Record) : Evidence :=
  match r.perimeterBarrier, r.perimeterHeightUm with
  | some false, _ => .yes
  | some true, some d => if d.error ≤ d.value then below heightUm d else .missing
  | _, _ => .missing

/-- Either trigger suffices. Only two definite negatives remove the duty. -/
def walkwayRequired : Evidence → Evidence → Evidence
  | .yes, _ | _, .yes => .yes
  | .no, .no => .no
  | .missing, _ | _, .missing => .missing
  | _, _ => .uncertain

theorem walkway_exact (s p : Evidence) :
    (walkwayRequired s p = .yes ↔ s = .yes ∨ p = .yes) ∧
    (walkwayRequired s p = .no ↔ s = .no ∧ p = .no) ∧
    (walkwayRequired s p = .missing ↔
      (s = .missing ∨ p = .missing) ∧ s ≠ .yes ∧ p ≠ .yes) := by
  cases s <;> cases p <;> decide

private def whenRequired (r : Record) (check : Limits → Option Finding) : Option Finding := do
  let basis ← r.unitBasis
  guard (!basis.trimAscii.isEmpty)
  let some l := limits basis | return .review "Select the published SI or customary dimensions."
  match walkwayRequired (slopeTrigger r) (perimeterTrigger l.heightUm r) with
  | .missing => none
  | .uncertain => return .review "Resolve uncertainty in the roof slope or perimeter height."
  | .no => return .outside "The roof slope and perimeter protection do not require a walkway."
  | .yes => check l

def evaluate (k : Check) (r : Record) : Option Finding := do
  guard (r.recordConfirmed == some true && r.inventoryConfirmed == some true &&
    r.recordRef.any (fun ref => !ref.trimAscii.isEmpty))
  if ← r.appealOrAlternate then return .review "Review the separate appeal or alternate method."
  if !(← r.roofPassage) then return .outside "This route is outside the screened roof access scope."
  match k with
  | .illumination =>
    assess "Lighting clearly identifies the access route to the elevator space."
      [(r.adequatelyIlluminated, "access route illumination")]
  | .width => whenRequired r fun l => do
    let d ← r.clearWidthUm
    guard (d.error ≤ d.value)
    match below l.widthUm d with
    | .yes => return .failed "The walkway is narrower than the selected minimum."
    | .no => return .met "The walkway clear width meets the selected minimum."
    | .uncertain => return .review "Resolve uncertainty in the walkway width."
    | .missing => none
  | .construction => whenRequired r fun _ => do
    assess "A permanent, clear and substantial walkway connects the roof exit to the access point."
      [(r.permanent, "permanence"), (r.unobstructed, "freedom from obstructions"),
       (r.substantial, "substantial construction"), (r.connectsExitToAccess, "walkway extent")]
  | .railings => whenRequired r fun _ => do
    assess "Both walkway railings meet §2.10.2."
      [(r.leftRailingConforms, "left railing under §2.10.2"),
       (r.rightRailingConforms, "right railing under §2.10.2")]

theorem missing_inventory (k : Check) (r : Record) (h : r.inventoryConfirmed ≠ some true) :
    evaluate k r = none := by simp [evaluate, guard, h]

theorem missing_illumination (r : Record) (ha : r.appealOrAlternate = some false)
    (hr : r.roofPassage = some true) (hi : r.adequatelyIlluminated = none) :
    evaluate .illumination r = none := by
  simp [evaluate, ha, hr, hi, assess, guard]

theorem missing_triggers (heightUm : Nat) (r : Record)
    (hs : r.slopeMilliDegrees = none) (hp : r.perimeterBarrier = none) :
    walkwayRequired (slopeTrigger r) (perimeterTrigger heightUm r) = .missing := by
  simp [slopeTrigger, perimeterTrigger, hs, hp, walkwayRequired]

def metrics (k : Check) (r : Record) : Json :=
  let l := r.unitBasis.bind limits
  let triggers := [("slopeMilliDegrees", toJson r.slopeMilliDegrees),
    ("slopeLimitMilliDegrees", toJson slopeLimitMilliDegrees),
    ("perimeterBarrier", toJson r.perimeterBarrier), ("perimeterHeightUm", toJson r.perimeterHeightUm),
    ("minimumPerimeterHeightUm", toJson (l.map (·.heightUm)))]
  match k with
  | .width => Json.mkObj (triggers ++ [("clearWidthUm", toJson r.clearWidthUm),
      ("minimumWidthUm", toJson (l.map (·.widthUm)))])
  | .construction => Json.mkObj (triggers ++ [("permanent", toJson r.permanent),
      ("unobstructed", toJson r.unobstructed), ("substantial", toJson r.substantial),
      ("connectsExitToAccess", toJson r.connectsExitToAccess)])
  | .railings => Json.mkObj (triggers ++ [("leftRailingConforms", toJson r.leftRailingConforms),
      ("rightRailingConforms", toJson r.rightRailingConforms)])
  | .illumination => Json.mkObj [("adequatelyIlluminated", toJson r.adequatelyIlluminated)]

theorem metrics_ignore_ref (k : Check) (r : Record) (ref : Option String) :
    metrics k { r with recordRef := ref } = metrics k r := by rfl

theorem metrics_ignore_unknown_basis (k : Check) (r : Record) (basis : String)
    (h : limits basis = none) :
    metrics k { r with unitBasis := some basis } = metrics k { r with unitBasis := none } := by
  simp [metrics, h]

section Tests

private def tag : Option Finding → String
  | some (.met _) => "met" | some (.failed _) => "failed"
  | some (.review _) => "review" | some (.outside _) => "outside" | none => "missing"

private def scope : Record :=
  { recordRef := some "R-1", recordConfirmed := some true, inventoryConfirmed := some true,
    roofPassage := some true, appealOrAlternate := some false }

private def route : Record :=
  { scope with
    unitBasis := some "si", slopeMilliDegrees := some ⟨15001, 0⟩,
    clearWidthUm := some ⟨600000, 0⟩, permanent := some true, unobstructed := some true,
    substantial := some true, connectsExitToAccess := some true, leftRailingConforms := some true,
    rightRailingConforms := some true, adequatelyIlluminated := some true }

private def protectedRoof : Record :=
  { route with
    slopeMilliDegrees := some ⟨15000, 0⟩, perimeterBarrier := some true,
    perimeterHeightUm := some ⟨1070000, 0⟩ }

#guard [Check.width, .construction, .railings, .illumination].all fun k =>
  tag (evaluate k route) == "met" &&
  tag (evaluate k scope) == "missing" &&
  tag (evaluate k { route with recordRef := some " " }) == "missing" &&
  tag (evaluate k { route with recordConfirmed := some false }) == "missing" &&
  tag (evaluate k { route with inventoryConfirmed := none }) == "missing" &&
  tag (evaluate k { route with appealOrAlternate := none }) == "missing" &&
  tag (evaluate k { route with appealOrAlternate := some true }) == "review" &&
  tag (evaluate k { route with roofPassage := none }) == "missing" &&
  tag (evaluate k { route with roofPassage := some false }) == "outside"

#guard [Check.width, .construction, .railings].all fun k =>
  tag (evaluate k protectedRoof) == "outside" &&
  tag (evaluate k { route with unitBasis := none }) == "missing" &&
  tag (evaluate k { route with unitBasis := some "unknown" }) == "review" &&
  tag (evaluate k { route with slopeMilliDegrees := none }) == "missing" &&
  tag (evaluate k { route with slopeMilliDegrees := some ⟨15000, 0⟩ }) == "missing" &&
  tag (evaluate k { protectedRoof with perimeterHeightUm := none }) == "missing" &&
  tag (evaluate k { protectedRoof with perimeterHeightUm := some ⟨1, 2⟩ }) == "missing" &&
  tag (evaluate k { protectedRoof with perimeterBarrier := none }) == "missing" &&
  tag (evaluate k { protectedRoof with slopeMilliDegrees := some ⟨14999, 1⟩ }) == "outside" &&
  tag (evaluate k { protectedRoof with slopeMilliDegrees := some ⟨15000, 1⟩ }) == "review" &&
  tag (evaluate k { protectedRoof with perimeterHeightUm := some ⟨1070000, 1⟩ }) == "review" &&
  tag (evaluate k { protectedRoof with perimeterHeightUm := some ⟨1069999, 0⟩ }) == "met" &&
  tag (evaluate k { route with slopeMilliDegrees := none, perimeterBarrier := some false }) == "met" &&
  tag (evaluate k { route with slopeMilliDegrees := some ⟨15000, 1⟩, perimeterBarrier := some false }) == "met" &&
  tag (evaluate k { route with perimeterBarrier := some true, perimeterHeightUm := some ⟨1070000, 1⟩ }) == "met"

private def customary : Record :=
  { protectedRoof with
    unitBasis := some "customary", perimeterHeightUm := some ⟨1066800, 0⟩,
    clearWidthUm := some ⟨609600, 0⟩ }

#guard tag (evaluate .width customary) == "outside"
#guard tag (evaluate .width { customary with perimeterHeightUm := some ⟨1066799, 0⟩ }) == "met"
#guard tag (evaluate .width { customary with
  perimeterBarrier := some false, clearWidthUm := some ⟨609599, 0⟩ }) == "failed"
#guard tag (evaluate .width { customary with
  perimeterBarrier := some false, clearWidthUm := some ⟨609600, 1⟩ }) == "review"
#guard tag (evaluate .width { route with unitBasis := some "customary" }) == "failed"
#guard tag (evaluate .width { route with clearWidthUm := some ⟨599999, 0⟩ }) == "failed"
#guard tag (evaluate .width { route with clearWidthUm := some ⟨600000, 1⟩ }) == "review"
#guard tag (evaluate .width { route with clearWidthUm := some ⟨1, 2⟩ }) == "missing"
#guard tag (evaluate .width { route with clearWidthUm := none }) == "missing"
#guard tag (evaluate .width { protectedRoof with slopeMilliDegrees := some ⟨90001, 0⟩ }) == "missing"
#guard tag (evaluate .construction { route with connectsExitToAccess := some false }) == "failed"
#guard tag (evaluate .construction { route with permanent := none }) == "missing"
#guard tag (evaluate .railings { route with leftRailingConforms := some false }) == "failed"
#guard tag (evaluate .railings { route with rightRailingConforms := none }) == "missing"
#guard tag (evaluate .illumination { scope with adequatelyIlluminated := some true }) == "met"
#guard tag (evaluate .illumination { protectedRoof with adequatelyIlluminated := some false }) == "failed"
#guard (fromJson? (α := Record) (toJson route)).toOption.map
  (fun r => tag (evaluate .width r)) == some "met"

end Tests
end Oregon.Building.LiftRoof
