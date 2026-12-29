import Oregon.Building.Garage
import Oregon.Building.Equipment

/-! 2026 ORSC N1104.8.1, N1104.8.2, N1104.8.2.1 and Table N1104.8, Chapter 11
    p. 13. Whole-building air barrier decisions for one dwelling from a
    reviewed inspection record. The parent rule supplies the edition.

    The table row for windows, skylights and doors, and the frame joints of
    each opening, are decided per occurrence in `Fenestration`.

    Blower door results and their absolute errors are thousandths of ACH50.
    Every other field is a typed observation. Nothing is inferred from
    geometry and no component is assumed present or absent. -/
namespace Oregon.Building.AirBarrier
open Lean Equipment
open Garage (Reading)

inductive Check where
  -- N1104.8.1
  | continuity | sealant
  -- N1104.8.2
  | joints | leakage | ductTesting
  -- N1104.8.2.1
  | topPlate
  -- Table N1104.8, one selector per component decision
  | general | ceiling | atticAccess | walls | kneeWalls | rim | floors | shafts
  | garage | recessedLighting | showerTub | boxes | registerBoots
  deriving DecidableEq

structure Record where
  recordRef : Option String := none
  recordConfirmed : Option Bool := none
  inventoryConfirmed : Option Bool := none
  /-- The dwelling elected prescriptive compliance. -/
  prescriptive : Option Bool := none
  /-- "table" or "blowerDoor". -/
  airBarrierPath : Option String := none
  /-- The presence or absence of each table component was verified on site. -/
  applicabilityVerified : Option Bool := none
  airPermeableInsulation : Option Bool := none
  /-- "none", "part" or "all": how much of the air-permeable insulation is
      covered by an impermeable insulation layer acting as the air barrier. -/
  impermeableLayer : Option String := none
  verticalCovered : Option Bool := none
  horizontalWarmSide : Option Bool := none
  barrierAligned : Option Bool := none
  /-- Air-permeable insulation serves as a sealing material somewhere. -/
  permeableAsSealant : Option Bool := none
  wallFoundationSealed : Option Bool := none
  wallRoofSealed : Option Bool := none
  wallPanels : Option Bool := none
  panelJointsSealed : Option Bool := none
  servicePenetrationsSealed : Option Bool := none
  otherOpeningsSealed : Option Bool := none
  sealingApproved : Option Bool := none
  newBuilding : Option Bool := none
  /-- The ducts rely on either dwelling-size exception to the duct location rule. -/
  ductException : Option Bool := none
  ductProtocolFollowed : Option Bool := none
  /-- The reading is the reported result of the reviewed dwelling test. -/
  blowerConfirmed : Option Bool := none
  blowerMilliAch50 : Option Reading := none
  ventedAtticWalls : Option Bool := none
  coveringSealedToPlate : Option Bool := none
  plateSealantApproved : Option Bool := none
  barrierContinuous : Option Bool := none
  breaksSealed : Option Bool := none
  droppedCeiling : Option Bool := none
  soffitAligned : Option Bool := none
  soffitGapsSealed : Option Bool := none
  atticAccess : Option Bool := none
  accessGasketed : Option Bool := none
  accessSealed : Option Bool := none
  sillSealed : Option Bool := none
  interiorPlateSealed : Option Bool := none
  platePenetrationsSealed : Option Bool := none
  kneeWalls : Option Bool := none
  kneeWallsSealed : Option Bool := none
  rimJoists : Option Bool := none
  rimInEnvelope : Option Bool := none
  rimBarrier : Option Bool := none
  insulatedFloorEdges : Option Bool := none
  floorEdgeBarrier : Option Bool := none
  shaftsToOutside : Option Bool := none
  shaftsSealed : Option Bool := none
  garageAdjoins : Option Bool := none
  garageSealed : Option Bool := none
  recessedLights : Option Bool := none
  lightsSealed : Option Bool := none
  tubOnExteriorWall : Option Bool := none
  tubBarrier : Option Bool := none
  exteriorWallBoxes : Option Bool := none
  barrierBehindBoxes : Option Bool := none
  airSealedBoxes : Option Bool := none
  registerBoots : Option Bool := none
  bootsSealed : Option Bool := none
  deriving FromJson, ToJson, Inhabited

/-- Leakage maximum in thousandths of ACH50. -/
def maximum : Nat := 3250

def atMost (x : Reading) (limit : Nat) : Option Bool :=
  if x.high ≤ limit then some true
  else if limit < x.low then some false else none

theorem leakage_bound (x : Reading) (limit : Nat) (h : atMost x limit = some true)
    (rate : Nat) (hr : rate ≤ x.high) : rate ≤ limit := by
  unfold atMost at h
  split at h
  · exact Nat.le_trans hr ‹_›
  · split at h <;> contradiction

theorem leakage_excess (x : Reading) (limit : Nat) (h : atMost x limit = some false)
    (rate : Nat) (hr : x.low ≤ rate) : limit < rate := by
  unfold atMost at h
  split at h
  · contradiction
  · split at h
    · exact Nat.lt_of_lt_of_le ‹_› hr
    · contradiction

/-- One confirmed alternative settles a two-way allowance. -/
def either (a b : Option Bool) : Option Bool :=
  if a == some true || b == some true then some true
  else if a.isSome && b.isSome then some false else none

/-- A table component: whether it is present, the passing explanation and the
    observations to assess. `none` for the selectors decided elsewhere. -/
def component (k : Check) (r : Record) : Option (Option Bool × String × List (Option Bool × String)) :=
  match k with
  | .general => some (some true, "The air barrier is continuous, aligned and sealed at its breaks.",
      [(r.barrierContinuous, "continuous air barrier"), (r.barrierAligned, "envelope alignment"), (r.breaksSealed, "sealed breaks and joints")])
  | .ceiling => some (r.droppedCeiling, "The dropped ceiling and soffit air barrier is aligned and sealed.",
      [(r.soffitAligned, "alignment with the insulation"), (r.soffitGapsSealed, "sealed gaps")])
  | .atticAccess => some (r.atticAccess, "The openings to unconditioned attic space are gasketed and sealed.",
      [(r.accessGasketed, "gaskets"), (r.accessSealed, "sealing")])
  | .walls => some (some true, "The sill, interior top plate and plate penetrations are sealed.",
      [(r.sillSealed, "foundation and sill plate junction"),
       (r.interiorPlateSealed, "top plate junction at interior walls"),
       (r.platePenetrationsSealed, "penetrations through the plates")])
  | .kneeWalls => some (r.kneeWalls, "The knee walls are sealed.", [(r.kneeWallsSealed, "knee wall sealing")])
  | .rim => some (r.rimJoists, "The rim joists lie in the thermal envelope behind a continuous air barrier.",
      [(r.rimInEnvelope, "inclusion in the thermal envelope"), (r.rimBarrier, "continuous air barrier")])
  | .floors => some (r.insulatedFloorEdges, "The exposed insulation edges of the floors carry the air barrier.",
      [(r.floorEdgeBarrier, "air barrier at exposed insulation edges")])
  | .shafts => some (r.shaftsToOutside, "The shafts and penetrations open to outside or unconditioned space are sealed.",
      [(r.shaftsSealed, "shaft and penetration sealing")])
  | .garage => some (r.garageAdjoins, "The garage is air sealed from conditioned space.",
      [(r.garageSealed, "garage separation sealing")])
  | .recessedLighting => some (r.recessedLights, "The recessed fixtures are sealed to the finished surface.",
      [(r.lightsSealed, "fixture sealing")])
  | .showerTub => some (r.tubOnExteriorWall, "The air barrier separates the exterior wall from the shower or tub.",
      [(r.tubBarrier, "air barrier behind the shower or tub")])
  | .boxes => some (r.exteriorWallBoxes, "The boxes on exterior walls are backed by the air barrier or air sealed.",
      [(either r.barrierBehindBoxes r.airSealedBoxes, "air barrier behind the boxes or air-sealed boxes")])
  | .registerBoots => some (r.registerBoots, "The register boots are sealed to the surface they penetrate.",
      [(r.bootsSealed, "boot sealing")])
  | _ => none

def tested (r : Record) : Option Finding := do
  if !(← r.blowerConfirmed) then return .review "Obtain the confirmed result of the dwelling test."
  match atMost (← r.blowerMilliAch50) maximum with
  | some true => return .met "The upper bound on the dwelling test meets the leakage maximum."
  | some false => return .failed "The entire dwelling test interval exceeds the leakage maximum."
  | none => return .review "Resolve the test uncertainty at the leakage maximum."

def jointFields (r : Record) : Option (List (Option Bool × String)) := do
  let panels ← r.wallPanels
  return [(r.wallFoundationSealed, "wall and foundation joint"), (r.wallRoofSealed, "wall and roof joint"),
          (if panels then r.panelJointsSealed else some true, "wall panel joints"),
          (r.servicePenetrationsSealed, "penetrations and utility services"),
          (r.otherOpeningsSealed, "other envelope openings"),
          (r.sealingApproved, "approval of the sealing method")]

def continuityFields (r : Record) : List (Option Bool × String) :=
  [(r.barrierContinuous, "continuous air barrier"), (r.verticalCovered, "air barrier on vertical insulation"),
   (r.horizontalWarmSide, "air barrier on the warm side of horizontal insulation"),
   (r.barrierAligned, "alignment with the thermal envelope")]

def decide (k : Check) (r : Record) : Option Finding := do
  match component k r with
  | some (present, success, fields) =>
    let path ← r.airBarrierPath
    if path == "blowerDoor" then return .outside "The dwelling test path was elected in place of the table."
    if path != "table" then return .review "Confirm the air barrier compliance path."
    if !(← r.applicabilityVerified) then return .review "Verify on site which table components are present."
    if !(← present) then return .outside "The record confirms this component is absent."
    assess success fields
  | none =>
  match k with
  | .continuity | .sealant =>
    if !(← r.airPermeableInsulation) then return .outside "No air-permeable insulation is recorded."
    let layer ← r.impermeableLayer
    if layer == "all" then
      if k == .sealant then
        return .review "Confirm whether the impermeable layer exception reaches insulation used as sealant."
      return .outside "An impermeable insulation layer forms the air barrier throughout."
    if layer != "part" && layer != "none" then return .review "Verify the extent of the exception."
    if k == .sealant then
      return ← assess "No air-permeable insulation serves as a sealing material."
        [((← r.permeableAsSealant).not, "air-permeable insulation used as sealant")]
    if layer == "part" then return .review "Map where the impermeable layer exception ends."
    assess "A continuous aligned air barrier covers the air-permeable insulation." (continuityFields r)
  | .joints =>
    assess "The exterior envelope joints and openings are sealed in an approved manner." (← jointFields r)
  | .leakage =>
    let path ← r.airBarrierPath
    if path == "table" then return .outside "The table path was elected in place of the dwelling test."
    if path != "blowerDoor" then return .review "Confirm the air barrier compliance path."
    tested r
  | .ductTesting =>
    if !(← r.newBuilding) then return .outside "The mandatory test reaches new buildings only."
    if !(← r.ductException) then return .outside "The ducts do not rely on the tested location exceptions."
    if !(← r.ductProtocolFollowed) then
      return .review "Confirm the test followed the referenced duct testing section."
    tested r
  | .topPlate =>
    if !(← r.ventedAtticWalls) then return .outside "No wall meets a vented attic."
    assess "The wall covering is sealed to the top plate with an approved material."
      [(r.coveringSealedToPlate, "wall covering seal at the top plate"),
       (r.plateSealantApproved, "approved sealing material")]
  | _ => none

def evaluate (k : Check) (r : Record) : Option Finding := do
  guard (r.recordConfirmed == some true && r.inventoryConfirmed == some true &&
    r.recordRef.any (fun ref => !ref.trimAscii.isEmpty))
  if !(← r.prescriptive) then
    return .review "Confirm whether the elected compliance path carries the prescriptive envelope sections."
  decide k r

theorem unconfirmed (k : Check) (r : Record) (h : r.recordConfirmed ≠ some true) :
    evaluate k r = none := by
  simp [evaluate, guard, h]

/-- Under the elected test, no table component can pass or fail. -/
theorem test_displaces_table (k : Check) (r : Record) (h : (component k r).isSome)
    (hp : r.airBarrierPath = some "blowerDoor") :
    decide k r = some (.outside "The dwelling test path was elected in place of the table.") := by
  unfold decide
  split
  · simp [hp]
  · rename_i none; simp [none] at h

/-- The mandatory test does not depend on the elected path. -/
theorem mandatory_ignores_path (r : Record) (path : Option String) :
    evaluate .ductTesting { r with airBarrierPath := path } = evaluate .ductTesting r := rfl

def metrics (k : Check) (r : Record) : Json :=
  let issues (fields : List (Option Bool × String)) :=
    toJson (fields.filterMap fun (v, label) => if v == some false then some label else none)
  match k with
  | .leakage | .ductTesting =>
    Json.mkObj [("blowerMilliAch50", toJson r.blowerMilliAch50),
      ("maximumMilliAch50", toJson maximum)]
  | .continuity => Json.mkObj [("impermeableLayer", toJson r.impermeableLayer), ("issues", issues (continuityFields r))]
  | .sealant => Json.mkObj [("impermeableLayer", toJson r.impermeableLayer)]
  | .joints => Json.mkObj [("issues", issues ((jointFields r).getD []))]
  | .topPlate => Json.mkObj [("issues", issues [(r.coveringSealedToPlate, "wall covering seal at the top plate"),
      (r.plateSealantApproved, "approved sealing material")])]
  | _ =>
    Json.mkObj [("airBarrierPath", toJson r.airBarrierPath),
      ("issues", issues (((component k r).map (·.2.2)).getD []))]

section Tests

private def tag : Option Finding → String
  | some (.met _) => "met" | some (.failed _) => "failed"
  | some (.review _) => "review" | some (.outside _) => "outside" | none => "unknown"

private def components : List Check :=
  [.general, .ceiling, .atticAccess, .walls, .kneeWalls, .rim, .floors, .shafts,
   .garage, .recessedLighting, .showerTub, .boxes, .registerBoots]

private def others : List Check := [.continuity, .sealant, .joints, .leakage, .ductTesting, .topPlate]

private def base : Record :=
  { recordRef := some "Pset_AirBarrier", recordConfirmed := some true,
    inventoryConfirmed := some true, prescriptive := some true }

/-- Every component present and every observation favourable, on the table path. -/
private def good : Record :=
  { base with
    airBarrierPath := some "table", applicabilityVerified := some true,
    airPermeableInsulation := some true, impermeableLayer := some "none",
    verticalCovered := some true, horizontalWarmSide := some true, barrierAligned := some true,
    permeableAsSealant := some false,
    wallFoundationSealed := some true, wallRoofSealed := some true, wallPanels := some true,
    panelJointsSealed := some true, servicePenetrationsSealed := some true,
    otherOpeningsSealed := some true, sealingApproved := some true,
    newBuilding := some true, ductException := some true, ductProtocolFollowed := some true,
    blowerConfirmed := some true, blowerMilliAch50 := some ⟨3000, 100⟩,
    ventedAtticWalls := some true, coveringSealedToPlate := some true, plateSealantApproved := some true,
    barrierContinuous := some true, breaksSealed := some true,
    droppedCeiling := some true, soffitAligned := some true, soffitGapsSealed := some true,
    atticAccess := some true, accessGasketed := some true, accessSealed := some true,
    sillSealed := some true, interiorPlateSealed := some true, platePenetrationsSealed := some true,
    kneeWalls := some true, kneeWallsSealed := some true,
    rimJoists := some true, rimInEnvelope := some true, rimBarrier := some true,
    insulatedFloorEdges := some true, floorEdgeBarrier := some true,
    shaftsToOutside := some true, shaftsSealed := some true,
    garageAdjoins := some true, garageSealed := some true,
    recessedLights := some true, lightsSealed := some true,
    tubOnExteriorWall := some true, tubBarrier := some true,
    exteriorWallBoxes := some true, barrierBehindBoxes := some true, airSealedBoxes := some false,
    registerBoots := some true, bootsSealed := some true }

private def blown (value error : Nat) : Record :=
  { good with airBarrierPath := some "blowerDoor", blowerMilliAch50 := some ⟨value, error⟩ }

#guard components.length + others.length == 19
#guard components.all fun k => (component k good).isSome
#guard others.all fun k => (component k good).isNone

-- Table path: every component and the mandatory test are met, the elected test is outside.
#guard (components ++ others).all fun k =>
  tag (evaluate k good) == (if k == .leakage then "outside" else "met")

-- One contrary observation fails exactly its own selector.
private def failsOnly (k : Check) (r : Record) : Bool :=
  (components ++ others).all fun j =>
    tag (evaluate j r) == (if j == k then "failed" else if j == .leakage then "outside" else "met")

#guard tag (evaluate .general { good with barrierContinuous := some false }) == "failed"
#guard tag (evaluate .continuity { good with barrierContinuous := none }) == "unknown"
#guard failsOnly .general { good with breaksSealed := some false }
#guard failsOnly .ceiling { good with soffitAligned := some false }
#guard failsOnly .ceiling { good with soffitGapsSealed := some false }
#guard failsOnly .atticAccess { good with accessGasketed := some false }
#guard failsOnly .atticAccess { good with accessSealed := some false }
#guard failsOnly .walls { good with sillSealed := some false }
#guard failsOnly .walls { good with interiorPlateSealed := some false }
#guard failsOnly .walls { good with platePenetrationsSealed := some false }
#guard failsOnly .kneeWalls { good with kneeWallsSealed := some false }
#guard failsOnly .rim { good with rimInEnvelope := some false }
#guard failsOnly .rim { good with rimBarrier := some false }
#guard failsOnly .floors { good with floorEdgeBarrier := some false }
#guard failsOnly .shafts { good with shaftsSealed := some false }
#guard failsOnly .garage { good with garageSealed := some false }
#guard failsOnly .recessedLighting { good with lightsSealed := some false }
#guard failsOnly .showerTub { good with tubBarrier := some false }
#guard failsOnly .boxes { good with barrierBehindBoxes := some false }
#guard failsOnly .registerBoots { good with bootsSealed := some false }
#guard failsOnly .continuity { good with verticalCovered := some false }
#guard failsOnly .continuity { good with horizontalWarmSide := some false }
#guard tag (evaluate .continuity { good with barrierAligned := some false }) == "failed"
#guard tag (evaluate .general { good with barrierAligned := none }) == "unknown"
#guard failsOnly .sealant { good with permeableAsSealant := some true }
#guard failsOnly .joints { good with wallFoundationSealed := some false }
#guard failsOnly .joints { good with wallRoofSealed := some false }
#guard failsOnly .joints { good with panelJointsSealed := some false }
#guard failsOnly .joints { good with servicePenetrationsSealed := some false }
#guard failsOnly .joints { good with otherOpeningsSealed := some false }
#guard failsOnly .joints { good with sealingApproved := some false }
#guard failsOnly .topPlate { good with coveringSealedToPlate := some false }
#guard failsOnly .topPlate { good with plateSealantApproved := some false }
#guard failsOnly .ductTesting { good with blowerMilliAch50 := some ⟨3300, 49⟩ }

-- Either box treatment settles the box row.
#guard tag (evaluate .boxes { good with barrierBehindBoxes := some false, airSealedBoxes := some true }) == "met"
#guard tag (evaluate .boxes { good with barrierBehindBoxes := none, airSealedBoxes := some true }) == "met"
#guard tag (evaluate .boxes { good with barrierBehindBoxes := none }) == "unknown"

-- Component presence is explicit and verified.
private def absent : Record :=
  { good with droppedCeiling := some false, atticAccess := some false, kneeWalls := some false,
              rimJoists := some false, insulatedFloorEdges := some false, shaftsToOutside := some false,
              garageAdjoins := some false, recessedLights := some false, tubOnExteriorWall := some false,
              exteriorWallBoxes := some false, registerBoots := some false }
private def unstated : Record :=
  { good with droppedCeiling := none, atticAccess := none, kneeWalls := none,
              rimJoists := none, insulatedFloorEdges := none, shaftsToOutside := none,
              garageAdjoins := none, recessedLights := none, tubOnExteriorWall := none,
              exteriorWallBoxes := none, registerBoots := none }
#guard components.all fun k =>
  tag (evaluate k absent) == (if k == .general || k == .walls then "met" else "outside") &&
  tag (evaluate k unstated) == (if k == .general || k == .walls then "met" else "unknown") &&
  tag (evaluate k { good with applicabilityVerified := some false }) == "review" &&
  tag (evaluate k { good with applicabilityVerified := none }) == "unknown"
#guard others.all fun k =>
  tag (evaluate k { good with applicabilityVerified := none }) == tag (evaluate k good)

-- Elected dwelling test: the table is displaced, the other sealing duties remain.
#guard components.all fun k =>
  tag (evaluate k (blown 3000 0)) == "outside" &&
  tag (evaluate k { blown 9000 0 with barrierContinuous := some false, sillSealed := some false }) == "outside" &&
  tag (evaluate k { good with airBarrierPath := some "other" }) == "review" &&
  tag (evaluate k { good with airBarrierPath := none }) == "unknown"
#guard [Check.continuity, .sealant, .joints, .topPlate].all fun k => tag (evaluate k (blown 9000 0)) == "met"
#guard tag (evaluate .joints { blown 3000 0 with sealingApproved := some false }) == "failed"
#guard tag (evaluate .leakage (blown 3250 0)) == "met"
#guard tag (evaluate .leakage (blown 3251 0)) == "failed"
#guard tag (evaluate .leakage (blown 3250 1)) == "review"
#guard tag (evaluate .leakage (blown 3249 1)) == "met"
#guard tag (evaluate .leakage (blown 3252 1)) == "failed"
#guard tag (evaluate .leakage (blown 3251 1)) == "review"
#guard tag (evaluate .leakage (blown 0 0)) == "met"
#guard tag (evaluate .leakage { blown 3000 0 with blowerConfirmed := some false }) == "review"
#guard tag (evaluate .leakage { blown 3000 0 with blowerConfirmed := none }) == "unknown"
#guard tag (evaluate .leakage { blown 3000 0 with blowerMilliAch50 := none }) == "unknown"
#guard tag (evaluate .leakage { blown 3000 0 with airBarrierPath := some "other" }) == "review"
#guard tag (evaluate .leakage { blown 3000 0 with airBarrierPath := none }) == "unknown"
-- The elected test needs no duct facts.
#guard tag (evaluate .leakage { blown 3000 0 with newBuilding := none, ductException := none,
                                                  ductProtocolFollowed := none }) == "met"

-- Mandatory test for the duct exceptions, on either path.
#guard ["table", "blowerDoor", "other"].all fun path =>
  tag (evaluate .ductTesting { good with airBarrierPath := some path, blowerMilliAch50 := some ⟨3250, 0⟩ }) == "met" &&
  tag (evaluate .ductTesting { good with airBarrierPath := some path, blowerMilliAch50 := some ⟨3251, 0⟩ }) == "failed"
#guard tag (evaluate .ductTesting { good with airBarrierPath := none }) == "met"
#guard tag (evaluate .ductTesting { good with blowerMilliAch50 := some ⟨3250, 1⟩ }) == "review"
#guard tag (evaluate .ductTesting { good with blowerMilliAch50 := none }) == "unknown"
#guard tag (evaluate .ductTesting { good with blowerConfirmed := some false }) == "review"
#guard tag (evaluate .ductTesting { good with blowerConfirmed := none }) == "unknown"
#guard tag (evaluate .ductTesting { good with ductProtocolFollowed := some false }) == "review"
#guard tag (evaluate .ductTesting { good with ductProtocolFollowed := none }) == "unknown"
#guard tag (evaluate .ductTesting { good with ductException := some false, blowerMilliAch50 := none }) == "outside"
#guard tag (evaluate .ductTesting { good with ductException := none }) == "unknown"
#guard tag (evaluate .ductTesting { good with newBuilding := some false, ductException := none }) == "outside"
#guard tag (evaluate .ductTesting { good with newBuilding := none }) == "unknown"
-- A table election never clears a failed mandatory test.
#guard tag (evaluate .ductTesting { good with blowerMilliAch50 := some ⟨5000, 0⟩ }) == "failed"
#guard tag (evaluate .leakage { good with blowerMilliAch50 := some ⟨5000, 0⟩ }) == "outside"

-- Air-permeable insulation and the impermeable layer exception.
#guard [Check.continuity, .sealant].all fun k =>
  tag (evaluate k { good with airPermeableInsulation := some false, impermeableLayer := none }) == "outside" &&
  tag (evaluate k { good with airPermeableInsulation := none }) == "unknown" &&
  tag (evaluate k { good with impermeableLayer := none }) == "unknown"
#guard tag (evaluate .continuity { good with impermeableLayer := some "all", verticalCovered := some false }) == "outside"
#guard tag (evaluate .continuity { good with impermeableLayer := some "part" }) == "review"
#guard tag (evaluate .continuity { good with impermeableLayer := some "foam" }) == "review"
#guard tag (evaluate .continuity { good with barrierAligned := none }) == "unknown"
#guard tag (evaluate .sealant { good with impermeableLayer := some "all" }) == "review"
#guard tag (evaluate .sealant { good with impermeableLayer := some "part" }) == "met"
#guard tag (evaluate .sealant { good with impermeableLayer := some "part", permeableAsSealant := some true }) == "failed"
#guard tag (evaluate .sealant { good with permeableAsSealant := none }) == "unknown"

-- Joints and top plate.
#guard tag (evaluate .joints { good with wallPanels := some false, panelJointsSealed := none }) == "met"
#guard tag (evaluate .joints { good with panelJointsSealed := none }) == "unknown"
#guard tag (evaluate .joints { good with wallPanels := none }) == "unknown"
#guard tag (evaluate .joints { good with otherOpeningsSealed := none }) == "unknown"
#guard tag (evaluate .topPlate { good with ventedAtticWalls := some false, coveringSealedToPlate := none }) == "outside"
#guard tag (evaluate .topPlate { good with ventedAtticWalls := none }) == "unknown"
#guard tag (evaluate .topPlate { good with plateSealantApproved := none }) == "unknown"

#guard (metrics .walls { good with sillSealed := some false, platePenetrationsSealed := some false }).compress
  == "{\"airBarrierPath\":\"table\",\"issues\":[\"foundation and sill plate junction\",\"penetrations through the plates\"]}"
#guard (metrics .ductTesting good).compress
  == "{\"blowerMilliAch50\":{\"error\":100,\"value\":3000},\"maximumMilliAch50\":3250}"
#guard (metrics .joints { good with wallRoofSealed := some false }).compress == "{\"issues\":[\"wall and roof joint\"]}"

-- Record gate and prescriptive scope, for every selector.
#guard (components ++ others).all fun k =>
  tag (evaluate k { good with prescriptive := some false }) == "review" &&
  tag (evaluate k { good with prescriptive := none }) == "unknown" &&
  tag (evaluate k { good with recordRef := some "  " }) == "unknown" &&
  tag (evaluate k { good with recordRef := none }) == "unknown" &&
  tag (evaluate k { good with recordConfirmed := some false }) == "unknown" &&
  tag (evaluate k { good with inventoryConfirmed := none }) == "unknown" &&
  tag (evaluate k {}) == "unknown"

end Tests

end Oregon.Building.AirBarrier
