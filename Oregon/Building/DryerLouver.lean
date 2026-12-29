import Oregon.Building.Garage

/-! Portland PP&D, BOD 19-08, p. 1, A–F (revised 2024-05-20).
    The parent rule selects a 2025 OMSC permit. The reviewer confirms that
    Portland's determination applies to it. Each finding covers one condition
    only. Other OMSC requirements (G) and appeal decisions remain separate.
    https://www.portland.gov/ppd/code-policy/documents/bod-19-08-dryer-vent-screening/download -/
namespace Oregon.Building.DryerLouver
open Lean Equipment
open Garage (Reading)

inductive Check where
  | placement | fins | damper | separation | cleaning | screening
  deriving DecidableEq

/-- One reviewed exterior dryer outlet and its louver. The inventory includes
    every fin and all neighboring vents, whatever equipment they serve. -/
structure Record where
  recordRef : Option String := none
  recordConfirmed : Option Bool := none
  inventoryConfirmed : Option Bool := none
  portlandConfirmed : Option Bool := none
  determinationConfirmed : Option Bool := none
  clothesDryer : Option Bool := none
  louverAlternative : Option Bool := none
  appealOrAlternate : Option Bool := none
  exteriorFaceAligned : Option Bool := none
  /-- Distance from the duct end to the louver. -/
  recessUm : Option Reading := none
  /-- Smallest clear opening between fins. -/
  finSpacingUm : Option Reading := none
  /-- Largest absolute fin inclination relative to horizontal. -/
  finAngleMilliDeg : Option Reading := none
  backdraftDamper : Option Bool := none
  adjacentVents : Option Bool := none
  /-- Every partition extends continuously from the vent ends to the louver. -/
  separationContinuous : Option Bool := none
  separationMaterialMatches : Option Bool := none
  separationGaugeMatches : Option Bool := none
  cleaningAccessible : Option Bool := none
  cleanoutLocationShown : Option Bool := none
  cleanoutMethodShown : Option Bool := none
  /-- Includes perforated panels and any screening besides the louver. -/
  otherScreening : Option Bool := none
  deriving FromJson, ToJson, Inhabited

-- Exact conversions at 25,400 µm per inch.
def minRecessUm : Nat := 6 * 25400
def maxRecessUm : Nat := 18 * 25400
def minFinSpacingUm : Nat := 3 * 25400 / 2
def maxFinAngleMilliDeg : Nat := 45000

def placement (aligned : Bool) (d : Reading) : Finding :=
  if !aligned then .failed "The louver is offset from the exterior wall face."
  else if d.high < minRecessUm ∨ d.low > maxRecessUm then
    .failed "The duct end is outside the permitted recess range."
  else if minRecessUm ≤ d.low ∧ d.high ≤ maxRecessUm then
    .met "The louver is flush and the recess stays within the permitted range."
  else .review "Resolve the recess measurement at the placement limit."

theorem placement_sound (aligned : Bool) (d : Reading) (x : Nat)
    (hx : d.low ≤ x ∧ x ≤ d.high) :
    ((placement aligned d).value = some 1 → aligned = true ∧ 152400 ≤ x ∧ x ≤ 457200) ∧
    ((placement aligned d).value = some 0 → aligned = false ∨ x < 152400 ∨ x > 457200) := by
  unfold placement minRecessUm maxRecessUm
  repeat' split
  all_goals simp_all [Finding.value] <;> omega

def fins (spacing angle : Reading) : Finding :=
  if spacing.high < minFinSpacingUm then .failed "The narrowest fin gap is too small."
  else if angle.low > maxFinAngleMilliDeg then .failed "A fin is too steep."
  else if minFinSpacingUm ≤ spacing.low ∧ angle.high ≤ maxFinAngleMilliDeg then
    .met "Both the minimum clear gap and the steepest fin meet the limits."
  else .review "Resolve uncertainty in fin spacing or inclination."

theorem fins_sound (spacing angle : Reading) (s a : Nat)
    (hs : spacing.low ≤ s ∧ s ≤ spacing.high) (ha : angle.low ≤ a ∧ a ≤ angle.high) :
    ((fins spacing angle).value = some 1 → 38100 ≤ s ∧ a ≤ 45000) ∧
    ((fins spacing angle).value = some 0 → s < 38100 ∨ a > 45000) := by
  unfold fins minFinSpacingUm maxFinAngleMilliDeg
  repeat' split
  all_goals simp_all [Finding.value] <;> omega

def evaluate (k : Check) (r : Record) : Option Finding := do
  guard (r.recordConfirmed == some true && r.inventoryConfirmed == some true &&
    r.recordRef.any (fun ref => !ref.trimAscii.isEmpty))
  if !(← r.portlandConfirmed) then return .outside "This permit is outside Portland."
  if !(← r.clothesDryer) then return .outside "The outlet serves a different appliance."
  if ← r.appealOrAlternate then return .review "Review the appeal or alternate design separately."
  if !(← r.louverAlternative) then return .outside "The proposal does not use a dryer louver."
  if !(← r.determinationConfirmed) then
    return .review "Confirm that Portland BOD 19-08 applies to this permit."
  match k with
  | .placement =>
    let d ← r.recessUm
    guard (d.error ≤ d.value)
    return placement (← r.exteriorFaceAligned) d
  | .fins =>
    let s ← r.finSpacingUm
    let a ← r.finAngleMilliDeg
    guard (s.error ≤ s.value && a.error ≤ a.value && a.high ≤ 90000)
    return fins s a
  | .damper =>
    assess "The outlet has a backdraft damper." [(r.backdraftDamper, "backdraft protection")]
  | .separation =>
    if !(← r.adjacentVents) then return .outside "The reviewed outlet has no adjacent vents."
    assess "Continuous partitions match the vents in material and gauge."
      [(r.separationContinuous, "partition continuity"),
       (r.separationMaterialMatches, "partition material"),
       (r.separationGaugeMatches, "partition gauge")]
  | .cleaning =>
    assess "The outlet is accessible and the plans show where and how to clean it."
      [(r.cleaningAccessible, "access for cleaning"),
       (r.cleanoutLocationShown, "the cleanout location on the plans"),
       (r.cleanoutMethodShown, "the cleanout method on the plans")]
  | .screening =>
    if ← r.otherScreening then return .failed "The outlet has additional screening."
    return .met "The louver is the only covering at the outlet."

theorem missing_inventory (k : Check) (r : Record) (h : r.inventoryConfirmed ≠ some true) :
    evaluate k r = none := by simp [evaluate, guard, h]

def metrics (k : Check) (r : Record) : Json :=
  match k with
  | .placement => Json.mkObj [
      ("exteriorFaceAligned", toJson r.exteriorFaceAligned), ("recessUm", toJson r.recessUm),
      ("minRecessUm", toJson minRecessUm), ("maxRecessUm", toJson maxRecessUm)]
  | .fins => Json.mkObj [
      ("finSpacingUm", toJson r.finSpacingUm), ("finAngleMilliDeg", toJson r.finAngleMilliDeg),
      ("minFinSpacingUm", toJson minFinSpacingUm), ("maxFinAngleMilliDeg", toJson maxFinAngleMilliDeg)]
  | .damper => Json.mkObj [("backdraftDamper", toJson r.backdraftDamper)]
  | .separation => Json.mkObj [
      ("adjacentVents", toJson r.adjacentVents), ("separationContinuous", toJson r.separationContinuous),
      ("separationMaterialMatches", toJson r.separationMaterialMatches),
      ("separationGaugeMatches", toJson r.separationGaugeMatches)]
  | .cleaning => Json.mkObj [
      ("cleaningAccessible", toJson r.cleaningAccessible),
      ("cleanoutLocationShown", toJson r.cleanoutLocationShown),
      ("cleanoutMethodShown", toJson r.cleanoutMethodShown)]
  | .screening => Json.mkObj [("otherScreening", toJson r.otherScreening)]

section Tests

private def tag : Option Finding → String
  | some (.met _) => "met" | some (.failed _) => "failed"
  | some (.review _) => "review" | some (.outside _) => "outside" | none => "missing"

private def base : Record :=
  { recordRef := some "DL-1", recordConfirmed := some true, inventoryConfirmed := some true,
    portlandConfirmed := some true, determinationConfirmed := some true, clothesDryer := some true,
    louverAlternative := some true, appealOrAlternate := some false }

private def surveyed : Record :=
  { base with
    exteriorFaceAligned := some true, recessUm := some ⟨152400, 0⟩,
    finSpacingUm := some ⟨38100, 0⟩, finAngleMilliDeg := some ⟨45000, 0⟩,
    backdraftDamper := some true, adjacentVents := some true, separationContinuous := some true,
    separationMaterialMatches := some true, separationGaugeMatches := some true,
    cleaningAccessible := some true, cleanoutLocationShown := some true,
    cleanoutMethodShown := some true, otherScreening := some false }

#guard [Check.placement, .fins, .damper, .separation, .cleaning, .screening].all fun k =>
  tag (evaluate k surveyed) == "met" &&
  tag (evaluate k base) == "missing" &&
  tag (evaluate k { surveyed with recordRef := some "  " }) == "missing" &&
  tag (evaluate k { surveyed with recordConfirmed := some false }) == "missing" &&
  tag (evaluate k { surveyed with inventoryConfirmed := none }) == "missing" &&
  tag (evaluate k { surveyed with portlandConfirmed := none }) == "missing" &&
  tag (evaluate k { surveyed with portlandConfirmed := some false }) == "outside" &&
  tag (evaluate k { surveyed with determinationConfirmed := none }) == "missing" &&
  tag (evaluate k { surveyed with determinationConfirmed := some false }) == "review" &&
  tag (evaluate k { surveyed with clothesDryer := none }) == "missing" &&
  tag (evaluate k { surveyed with clothesDryer := some false }) == "outside" &&
  tag (evaluate k { surveyed with louverAlternative := none }) == "missing" &&
  tag (evaluate k { surveyed with louverAlternative := some false }) == "outside" &&
  tag (evaluate k { surveyed with appealOrAlternate := none }) == "missing" &&
  tag (evaluate k { surveyed with appealOrAlternate := some true }) == "review"

#guard tag (evaluate .placement { surveyed with exteriorFaceAligned := some false }) == "failed"
#guard tag (evaluate .placement { surveyed with recessUm := some ⟨152399, 0⟩ }) == "failed"
#guard tag (evaluate .placement { surveyed with recessUm := some ⟨152400, 1⟩ }) == "review"
#guard tag (evaluate .placement { surveyed with recessUm := some ⟨304800, 152400⟩ }) == "met"
#guard tag (evaluate .placement { surveyed with recessUm := some ⟨457200, 0⟩ }) == "met"
#guard tag (evaluate .placement { surveyed with recessUm := some ⟨457200, 1⟩ }) == "review"
#guard tag (evaluate .placement { surveyed with recessUm := some ⟨457201, 0⟩ }) == "failed"
#guard tag (evaluate .placement { surveyed with recessUm := some ⟨1, 2⟩ }) == "missing"
#guard tag (evaluate .fins { surveyed with finSpacingUm := some ⟨38099, 0⟩ }) == "failed"
#guard tag (evaluate .fins { surveyed with finSpacingUm := some ⟨38100, 1⟩ }) == "review"
#guard tag (evaluate .fins { surveyed with finAngleMilliDeg := some ⟨0, 0⟩ }) == "met"
#guard tag (evaluate .fins { surveyed with finAngleMilliDeg := some ⟨45000, 1⟩ }) == "review"
#guard tag (evaluate .fins { surveyed with finAngleMilliDeg := some ⟨45001, 0⟩ }) == "failed"
#guard tag (evaluate .fins { surveyed with finAngleMilliDeg := some ⟨90001, 0⟩ }) == "missing"
#guard tag (evaluate .fins { surveyed with
  finSpacingUm := some ⟨38101, 1⟩, finAngleMilliDeg := some ⟨44999, 1⟩ }) == "met"

#guard tag (evaluate .damper { surveyed with backdraftDamper := some false }) == "failed"
#guard tag (evaluate .separation { base with adjacentVents := some false }) == "outside"
#guard tag (evaluate .separation { base with adjacentVents := some true }) == "missing"
#guard tag (evaluate .separation { surveyed with separationContinuous := some false }) == "failed"
#guard tag (evaluate .separation { surveyed with separationMaterialMatches := some false }) == "failed"
#guard tag (evaluate .separation { surveyed with separationGaugeMatches := some false }) == "failed"
#guard tag (evaluate .cleaning { surveyed with cleaningAccessible := some false }) == "failed"
#guard tag (evaluate .cleaning { surveyed with cleanoutLocationShown := some false }) == "failed"
#guard tag (evaluate .cleaning { surveyed with cleanoutMethodShown := some false }) == "failed"
#guard tag (evaluate .screening { surveyed with otherScreening := some true }) == "failed"
#guard (fromJson? (α := Record) (toJson surveyed)).toOption.map
  (fun r => tag (evaluate .fins r)) == some "met"

end Tests
end Oregon.Building.DryerLouver
