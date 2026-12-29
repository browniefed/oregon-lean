import Oregon.Building.Garage

/-! 2023 ORSC M1904.1 and selected provisions of M1904.4.2–5, marked
    summary p. 176. One indoor ceramic kiln with a conventional canopy
    and gravity duct. Alternate materials, reduced clearances
    and the electric blower exception require separate review. -/
namespace Oregon.Building.Kiln
open Lean Equipment
open Garage (Reading)

inductive Check where
  | canopy | supports | height | area | ductArea | vertical | construction | shield | ductSupports | makeup
  | material | outlet | rise | separation
  deriving DecidableEq

structure Record where
  recordRef : Option String := none
  recordConfirmed : Option Bool := none
  inventoryConfirmed : Option Bool := none
  otherException : Option Bool := none
  ceramic : Option Bool := none
  listed : Option Bool := none
  interiorVolumeCm3 : Option Reading := none
  basis : Option String := none
  indoor : Option Bool := none
  blowerExceptionClaimed : Option Bool := none
  canopyDirectlyAbove : Option Bool := none
  noncombustibleSupports : Option Bool := none
  hoodGapUm : Option Reading := none
  kilnAreaMm2 : Option Reading := none
  hoodAreaMm2 : Option Reading := none
  ductAreaMm2 : Option Reading := none
  makeupFlowMlS : Option Reading := none
  exhaustFlowMlS : Option Reading := none
  galvanizedSteel : Option Bool := none
  sheetThicknessNm : Option Reading := none
  outletSeparationUm : Option Reading := none
  nearbyBuildingPart : Option Bool := none
  outletRiseUm : Option Reading := none
  fuelBurning : Option Bool := none
  combustibleGapUm : Option Reading := none
  verticalToOutside : Option Bool := none
  matchingConstruction : Option Bool := none
  rainShieldUnrestricted : Option Bool := none
  eachSectionSupported : Option Bool := none
  deriving FromJson, ToJson, Inhabited

/-- The reviewer's basis selects both the volume cap and the hood gap.
    The numerator is in hundred-thousandths of a cubic centimetre. -/
structure Limits where
  volumeNumerator : Nat
  minimumUm : Nat

def usVolumeNumerator := 56633693184
def volumeDenominator := 100000
def maximumUm := 762000

def limits : Option String → Option Limits
  | some "US" => some ⟨usVolumeNumerator, 304800⟩
  | some "SI" => some ⟨570000 * volumeDenominator, 305000⟩
  | _ => none

/-- One foot is 3048 hundredths of a centimetre. -/
theorem us_volume_exact :
    usVolumeNumerator * 100 ^ 3 = 20 * 3048 ^ 3 * volumeDenominator := by decide

def withinVolume (x : Reading) (n : Nat) : Option Bool :=
  if x.high * volumeDenominator ≤ n then some true
  else if x.low * volumeDenominator > n then some false
  else none

def height (gap : Reading) (minimumUm : Nat) : Finding :=
  if minimumUm ≤ gap.low ∧ gap.high ≤ maximumUm then
    .met "The full hood gap interval lies within the permitted range."
  else if gap.high < minimumUm ∨ maximumUm < gap.low then
    .failed "The full hood gap interval lies outside the permitted range."
  else .review "Resolve the hood gap uncertainty at the height limits."

/-- Compare opposite endpoints. Scaling the duct area by 15 avoids
    rounding a fractional square millimetre off the required area. -/
def minimum (actual reference : Reading) (factor : Nat) (label : String) : Finding :=
  if factor * actual.low ≥ reference.high then
    .met (label ++ " meets the minimum throughout the surveyed intervals.")
  else if factor * actual.high < reference.low then
    .failed (label ++ " falls short even at the most favorable endpoints.")
  else .review (label ++ " may fall on either side of the minimum. Resolve the measurement uncertainty.")

/-- Survey distances use µm. Sheet thickness uses nm to keep 0.024 inches exact. -/
def dimension (k : Check) (r : Record) (lim : Limits) : Option (Reading × Nat × String) :=
  let us := r.basis == some "US"
  match k with
  | .material => r.sheetThicknessNm.map fun x =>
    (x, if us then 609600 else 610000, "Galvanized steel thickness")
  | .outlet => r.outletSeparationUm.map fun x =>
    (x, if us then 1219200 else 1219000, "Separation from openings and property lines")
  | .rise => r.outletRiseUm.map fun x => (x, lim.minimumUm, "Outlet rise")
  | .separation => r.combustibleGapUm.map fun x =>
    (x, if us then 457200 else 457000, "Hood and duct clearance")
  | _ => none

def evaluate (k : Check) (r : Record) : Option Finding := do
  guard (r.recordConfirmed == some true && r.inventoryConfirmed == some true &&
    r.recordRef.any (fun ref => !ref.trimAscii.isEmpty))
  if !(← r.ceramic) then return .outside "The kiln is outside the ceramic use scope."
  if ← r.listed then return .outside "The kiln is listed. Review its listing separately."
  if !(← r.indoor) then return .outside "Review exterior installations under M1904.5."
  if ← r.otherException then return .review "Review the claimed exception or alternate installation."
  if ← r.blowerExceptionClaimed then
    return .review "Verify the electric kiln, blower listing, suitability marking and installation instructions."
  let lim ← limits r.basis
  let v ← r.interiorVolumeCm3
  guard (v.low > 0)
  match withinVolume v lim.volumeNumerator with
  | none => return .review "Resolve the volume uncertainty at the small kiln limit."
  | some false => return .outside "The kiln exceeds the small kiln volume limit."
  | some true => pure ()
  match k with
  | .material | .outlet | .rise | .separation =>
    if k == .material then
      if !(← r.galvanizedSteel) then return .review "Verify the alternative hood material."
    if k == .rise then
      if !(← r.nearbyBuildingPart) then return .outside "No building portion lies in the surveyed radius."
    if k == .separation then
      if !(← r.fuelBurning) then return .outside "This check concerns fuel-burning kilns."
    let (x, n, label) ← dimension k r lim
    return minimum x ⟨n, 0⟩ 1 label
  | .canopy =>
    assess "The canopy hood is directly above the kiln."
      [(r.canopyDirectlyAbove, "canopy hood placement directly above the kiln")]
  | .supports =>
    assess "The hood has noncombustible supports."
      [(r.noncombustibleSupports, "noncombustible hood supports")]
  | .height => return height (← r.hoodGapUm) lim.minimumUm
  | .area =>
    let top ← r.kilnAreaMm2
    guard (top.low > 0)
    return minimum (← r.hoodAreaMm2) top 1 "Hood face opening area"
  | .ductArea =>
    let hood ← r.hoodAreaMm2
    guard (hood.low > 0)
    return minimum (← r.ductAreaMm2) hood 15 "Gravity duct cross-sectional area"
  | .vertical =>
    assess "The hood connects to a vertical gravity duct extending outdoors."
      [(r.verticalToOutside, "vertical gravity duct connection to the outdoors")]
  | .construction =>
    assess "The duct construction matches the hood."
      [(r.matchingConstruction, "duct construction matching the hood")]
  | .shield =>
    assess "The outlet excludes rain while preserving the full duct area."
      [(r.rainShieldUnrestricted, "rain protection without reducing duct area")]
  | .ductSupports =>
    assess "Each duct section has noncombustible supports."
      [(r.eachSectionSupported, "noncombustible supports at each duct section")]
  | .makeup =>
    let exhaust ← r.exhaustFlowMlS
    guard (exhaust.low > 0)
    return minimum (← r.makeupFlowMlS) exhaust 1 "Room makeup airflow"

def metrics (k : Check) (r : Record) : Json := Id.run do
  let some lim := limits r.basis | return Json.mkObj []
  let scope := [("basis", toJson r.basis), ("interiorVolumeCm3", toJson r.interiorVolumeCm3),
    ("maximumVolumeCm3Numerator", toJson lim.volumeNumerator),
    ("maximumVolumeCm3Denominator", toJson volumeDenominator)]
  return Json.mkObj (scope ++ match k with
    | .height => [("hoodGapUm", toJson r.hoodGapUm), ("minimumUm", toJson lim.minimumUm),
        ("maximumUm", toJson maximumUm)]
    | .area => [("kilnAreaMm2", toJson r.kilnAreaMm2), ("hoodAreaMm2", toJson r.hoodAreaMm2)]
    | .ductArea => [("hoodAreaMm2", toJson r.hoodAreaMm2), ("ductAreaMm2", toJson r.ductAreaMm2),
        ("ductAreaMultiplier", toJson 15)]
    | .makeup => [("makeupFlowMlS", toJson r.makeupFlowMlS), ("exhaustFlowMlS", toJson r.exhaustFlowMlS)]
    | _ => match dimension k r lim with
      | some (x, n, _) => if k == .material then
          [("sheetThicknessNm", toJson x), ("minimumNm", toJson n)]
        else [("distanceUm", toJson x), ("minimumUm", toJson n)]
      | none => [])

theorem incomplete (k : Check) (r : Record) (h : r.inventoryConfirmed ≠ some true) :
    evaluate k r = none := by simp [evaluate, guard, h]

theorem volume_sound (x : Reading) (n v : Nat) (h : x.low ≤ v ∧ v ≤ x.high) :
    (withinVolume x n = some true → v * volumeDenominator ≤ n) ∧
    (withinVolume x n = some false → n < v * volumeDenominator) := by
  unfold withinVolume
  split
  · rename_i inside
    exact ⟨fun _ => Nat.le_trans (Nat.mul_le_mul_right _ h.2) inside, by simp⟩
  split
  · rename_i outside
    exact ⟨by simp, fun _ => Nat.lt_of_lt_of_le outside (Nat.mul_le_mul_right _ h.1)⟩
  simp

theorem height_sound (x : Reading) (n d : Nat) (h : x.low ≤ d ∧ d ≤ x.high) :
    ((height x n).value = some 1 → n ≤ d ∧ d ≤ maximumUm) ∧
    ((height x n).value = some 0 → d < n ∨ maximumUm < d) := by
  unfold height
  repeat' split
  all_goals simp_all [Finding.value] <;> omega

theorem minimum_sound (x y : Reading) (factor a b : Nat) (label : String)
    (hx : x.low ≤ a ∧ a ≤ x.high) (hy : y.low ≤ b ∧ b ≤ y.high) :
    ((minimum x y factor label).value = some 1 → factor * a ≥ b) ∧
    ((minimum x y factor label).value = some 0 → factor * a < b) := by
  have hlo := Nat.mul_le_mul_left factor hx.1
  have hhi := Nat.mul_le_mul_left factor hx.2
  unfold minimum
  repeat' split
  all_goals simp_all [Finding.value] <;> omega

section Tests

private def tag : Option Finding → String
  | some (.met _) => "met" | some (.failed _) => "failed"
  | some (.review _) => "review" | some (.outside _) => "outside" | none => "missing"

private def base : Record :=
  { recordRef := some "K-1", recordConfirmed := some true, inventoryConfirmed := some true,
    ceramic := some true, listed := some false, indoor := some true, otherException := some false,
    blowerExceptionClaimed := some false, basis := some "US", interiorVolumeCm3 := some ⟨566336,0⟩ }

private def complete : Record :=
  { base with
    canopyDirectlyAbove := some true, noncombustibleSupports := some true,
    hoodGapUm := some ⟨304801,1⟩, kilnAreaMm2 := some ⟨149998,1⟩, hoodAreaMm2 := some ⟨150000,1⟩,
    ductAreaMm2 := some ⟨10002,1⟩, verticalToOutside := some true, matchingConstruction := some true,
    rainShieldUnrestricted := some true, eachSectionSupported := some true,
    makeupFlowMlS := some ⟨50001,1⟩, exhaustFlowMlS := some ⟨49999,1⟩ }

#guard [Check.canopy, .supports, .height, .area, .ductArea, .vertical, .construction, .shield,
    .ductSupports, .makeup].all fun k =>
  tag (evaluate k base) == "missing" &&
  tag (evaluate k complete) == "met" &&
  tag (evaluate k { complete with recordRef := some " " }) == "missing" &&
  tag (evaluate k { complete with recordConfirmed := some false }) == "missing" &&
  tag (evaluate k { complete with listed := none }) == "missing" &&
  tag (evaluate k { complete with otherException := none }) == "missing" &&
  tag (evaluate k { complete with interiorVolumeCm3 := none }) == "missing" &&
  tag (evaluate k { complete with ceramic := some false }) == "outside" &&
  tag (evaluate k { complete with listed := some true }) == "outside" &&
  tag (evaluate k { complete with indoor := some false }) == "outside" &&
  tag (evaluate k { complete with otherException := some true }) == "review" &&
  tag (evaluate k { complete with blowerExceptionClaimed := some true }) == "review" &&
  tag (evaluate k { complete with blowerExceptionClaimed := none }) == "missing" &&
  tag (evaluate k { complete with basis := some "unknown" }) == "missing" &&
  tag (evaluate k { complete with interiorVolumeCm3 := some ⟨1,1⟩ }) == "missing" &&
  tag (evaluate k { complete with interiorVolumeCm3 := some ⟨566337,0⟩ }) == "outside" &&
  tag (evaluate k { complete with interiorVolumeCm3 := some ⟨566336,1⟩ }) == "review"

private def metric : Record :=
  { complete with basis := some "SI", interiorVolumeCm3 := some ⟨569999,1⟩ }

#guard tag (evaluate .height metric) == "failed"
#guard tag (evaluate .height { metric with hoodGapUm := some ⟨305000,0⟩ }) == "met"
#guard tag (evaluate .height { metric with hoodGapUm := some ⟨305000,1⟩ }) == "review"
#guard tag (evaluate .canopy { metric with interiorVolumeCm3 := some ⟨570001,1⟩ }) == "review"
#guard tag (evaluate .canopy { metric with interiorVolumeCm3 := some ⟨570001,0⟩ }) == "outside"
#guard tag (evaluate .height { complete with hoodGapUm := some ⟨304799,0⟩ }) == "failed"
#guard tag (evaluate .height { complete with hoodGapUm := some ⟨761999,1⟩ }) == "met"
#guard tag (evaluate .height { complete with hoodGapUm := some ⟨762001,1⟩ }) == "review"
#guard tag (evaluate .height { complete with hoodGapUm := some ⟨762001,0⟩ }) == "failed"

#guard tag (evaluate .area { complete with kilnAreaMm2 := some ⟨0,0⟩ }) == "missing"
#guard tag (evaluate .area { complete with kilnAreaMm2 := some ⟨150000,1⟩ }) == "review"
#guard tag (evaluate .area { complete with kilnAreaMm2 := some ⟨150002,0⟩ }) == "failed"
#guard tag (evaluate .ductArea { complete with hoodAreaMm2 := some ⟨1,1⟩ }) == "missing"
#guard tag (evaluate .ductArea { complete with ductAreaMm2 := some ⟨10000,0⟩ }) == "review"
#guard tag (evaluate .ductArea { complete with
  hoodAreaMm2 := some ⟨150000,0⟩, ductAreaMm2 := some ⟨10000,0⟩ }) == "met"
#guard tag (evaluate .ductArea { complete with
  hoodAreaMm2 := some ⟨150001,0⟩, ductAreaMm2 := some ⟨10000,0⟩ }) == "failed"
#guard tag (evaluate .makeup { complete with exhaustFlowMlS := some ⟨0,0⟩ }) == "missing"
#guard tag (evaluate .makeup { complete with makeupFlowMlS := some ⟨50000,1⟩ }) == "review"
#guard tag (evaluate .makeup { complete with makeupFlowMlS := some ⟨49997,0⟩ }) == "failed"

#guard tag (evaluate .canopy { complete with canopyDirectlyAbove := some false }) == "failed"
#guard tag (evaluate .supports { complete with noncombustibleSupports := some false }) == "failed"
#guard tag (evaluate .vertical { complete with verticalToOutside := some false }) == "failed"
#guard tag (evaluate .construction { complete with matchingConstruction := some false }) == "failed"
#guard tag (evaluate .shield { complete with rainShieldUnrestricted := some false }) == "failed"
#guard tag (evaluate .ductSupports { complete with eachSectionSupported := some false }) == "failed"

end Tests

end Oregon.Building.Kiln
